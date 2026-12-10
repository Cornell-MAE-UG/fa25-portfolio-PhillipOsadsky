(() => {
  const root = document.getElementById('spacecraft-demo');
  if (!root) return;

  const configEl = root.querySelector('#sc-config');
  const scenarioEl = root.querySelector('#sc-scenario');
  const initialEl = root.querySelector('#sc-initial');
  const disturbanceEl = root.querySelector('#sc-disturbance');
  const initialOut = root.querySelector('#sc-initial-value');
  const disturbanceOut = root.querySelector('#sc-disturbance-value');
  const runBtn = root.querySelector('#sc-run');
  const errorCanvas = root.querySelector('#sc-error-chart');
  const torqueCanvas = root.querySelector('#sc-torque-chart');
  const summary = root.querySelector('#sc-summary');

  const colors = {
    open: '#1769aa',
    pi: '#c45000',
    pid: '#766000'
  };

  const labels = {
    open: 'Open loop',
    pi: 'PI',
    pid: 'PID'
  };

  const gains = { kp: 1.6, ki: 0.64, kd: 0.5 };
  const wref = [0, 0, 1];
  const duration = 25;
  const dt = 0.01;
  const sampleEvery = 4;

  function vecAdd(a, b, scale = 1) {
    return a.map((x, i) => x + scale * b[i]);
  }

  function norm(v) {
    return Math.hypot(...v);
  }

  function cross(a, b) {
    return [
      a[1] * b[2] - a[2] * b[1],
      a[2] * b[0] - a[0] * b[2],
      a[0] * b[1] - a[1] * b[0]
    ];
  }

  function inertiaVector() {
    return configEl.value === 'intermediate'
      ? [300, 600, 500]
      : [300, 500, 600];
  }

  function scenarioFlags() {
    const s = scenarioEl.value;
    return {
      initial: s === 'initial' || s === 'both',
      disturbance: s === 'disturbance' || s === 'both'
    };
  }

  function rhs(state, J, controller, disturbanceActive, disturbanceMag) {
    const w = state.slice(0, 3);
    const z = state.slice(3, 6);
    const e = wref.map((r, i) => r - w[i]);

    const kp = controller === 'open' ? 0 : gains.kp;
    const ki = controller === 'open' ? 0 : gains.ki;
    const kd = controller === 'pid' ? gains.kd : 0;

    const v = disturbanceActive
      ? [disturbanceMag, disturbanceMag, disturbanceMag]
      : [0, 0, 0];

    const Jw = J.map((Ji, i) => Ji * w[i]);
    const gyro = cross(w, Jw);

    const dw = w.map((_, i) =>
      (
        -gyro[i] / J[i] +
        v[i] / J[i] +
        kp * e[i] +
        ki * z[i]
      ) / (1 + kd)
    );

    return [...dw, ...e];
  }

  function torqueFromState(state, deriv, J, controller) {
    const w = state.slice(0, 3);
    const z = state.slice(3, 6);
    const dw = deriv.slice(0, 3);
    const e = wref.map((r, i) => r - w[i]);

    const kp = controller === 'open' ? 0 : gains.kp;
    const ki = controller === 'open' ? 0 : gains.ki;
    const kd = controller === 'pid' ? gains.kd : 0;

    return J.map((Ji, i) =>
      Ji * (kp * e[i] + ki * z[i] - kd * dw[i])
    );
  }

  function rk4Step(state, t, J, controller, flags, disturbanceMag) {
    // The 4.99–5.00 s interval uses the pre-step input at all four stages.
    const active = flags.disturbance && t >= 5;

    const k1 = rhs(state, J, controller, active, disturbanceMag);

    const k2 = rhs(
      vecAdd(state, k1, dt / 2),
      J,
      controller,
      active,
      disturbanceMag
    );

    const k3 = rhs(
      vecAdd(state, k2, dt / 2),
      J,
      controller,
      active,
      disturbanceMag
    );

    const k4 = rhs(
      vecAdd(state, k3, dt),
      J,
      controller,
      active,
      disturbanceMag
    );

    return state.map(
      (x, i) =>
        x +
        dt *
          (k1[i] + 2 * k2[i] + 2 * k3[i] + k4[i]) /
          6
    );
  }

  function simulate(controller) {
    const J = inertiaVector();
    const flags = scenarioFlags();
    const initialError = parseFloat(initialEl.value);
    const disturbanceMag = parseFloat(disturbanceEl.value);

    let state = [
      wref[0] + (flags.initial ? initialError : 0),
      wref[1],
      wref[2] + (flags.initial ? initialError : 0),
      0,
      0,
      0
    ];

    const times = [];
    const errors = [];
    const torques = [];

    const steps = Math.round(duration / dt);

    for (let n = 0; n <= steps; n++) {
      const t = n * dt;
      const disturbanceActive =
        flags.disturbance && t >= 5;

      const deriv = rhs(
        state,
        J,
        controller,
        disturbanceActive,
        disturbanceMag
      );

      if (n % sampleEvery === 0) {
        const w = state.slice(0, 3);
        const error = w.map(
          (wi, i) => wi - wref[i]
        );

        const torque = torqueFromState(
          state,
          deriv,
          J,
          controller
        );

        times.push(t);
        errors.push(norm(error));
        torques.push(norm(torque));
      }

      if (n < steps) {
        state = rk4Step(
          state,
          t,
          J,
          controller,
          flags,
          disturbanceMag
        );
      }
    }

    const startTime =
      flags.disturbance ? 5 : 0;

    const startIdx = times.findIndex(
      t => t >= startTime
    );

    const post = errors.slice(startIdx);
    const peak = Math.max(...post);
    const tol = Math.max(0.02 * peak, 1e-8);

    let lastOutside = -1;

    for (let i = 0; i < post.length; i++) {
      if (post[i] > tol) lastOutside = i;
    }

    const settling =
      lastOutside < 0
        ? 0
        : lastOutside === post.length - 1
        ? Infinity
        : times[startIdx + lastOutside + 1] -
          startTime;

    return {
      times,
      errors,
      torques,
      peakError: Math.max(...errors),
      finalError: errors[errors.length - 1],
      peakTorque: Math.max(...torques),
      settling
    };
  }

  function fitCanvas(canvas, aspect = 2.0) {
    const dpr = window.devicePixelRatio || 1;
    const width = canvas.clientWidth || 700;
    const height = Math.max(260, Math.round(width / aspect));

    canvas.width = Math.floor(width * dpr);
    canvas.height = Math.floor(height * dpr);
    canvas.style.height = `${height}px`;

    const ctx = canvas.getContext('2d');

    ctx.setTransform(
      dpr,
      0,
      0,
      dpr,
      0,
      0
    );

    return { ctx, width, height };
  }

  function drawChart(canvas, series, type) {
    const { ctx, width, height } =
      fitCanvas(canvas, 1.95);

    const pad = {
      left: 54,
      right: 18,
      top: 60,
      bottom: 42
    };

    const x0 = pad.left;
    const y0 = height - pad.bottom;
    const plotW =
      width - pad.left - pad.right;
    const plotH =
      height - pad.top - pad.bottom;

    ctx.clearRect(0, 0, width, height);
    ctx.fillStyle = '#fff';
    ctx.fillRect(0, 0, width, height);

    const allValues = series.flatMap(
      s =>
        type === 'error'
          ? s.data.errors
          : s.data.torques
    );

    let yMin;
    let yMax;

    if (type === 'error') {
      yMin = 1e-10;
      yMax = Math.max(1e-2, ...allValues);
      yMax = Math.pow(
        10,
        Math.ceil(Math.log10(yMax))
      );
    } else {
      yMin = 0;
      yMax =
        Math.max(1, ...allValues) * 1.12;
    }

    const xMap = t =>
      x0 + (t / duration) * plotW;

    const yMap = value => {
      if (type === 'error') {
        const lo = Math.log10(yMin);
        const hi = Math.log10(yMax);
        const v = Math.log10(
          Math.max(yMin, value)
        );

        return (
          pad.top +
          ((hi - v) / (hi - lo)) * plotH
        );
      }

      return (
        pad.top +
        ((yMax - value) /
          (yMax - yMin)) *
          plotH
      );
    };

    ctx.strokeStyle = '#e5e7eb';
    ctx.lineWidth = 1;
    ctx.font =
      '12px system-ui, sans-serif';
    ctx.fillStyle = '#4b5563';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'top';

    [0, 5, 10, 15, 20, 25].forEach(t => {
      const x = xMap(t);

      ctx.beginPath();
      ctx.moveTo(x, pad.top);
      ctx.lineTo(x, y0);
      ctx.stroke();

      ctx.fillText(`${t}`, x, y0 + 8);
    });

    const yTicks =
      type === 'error'
        ? [1e-10, 1e-8, 1e-6, 1e-4, 1e-2, 1, 10]
        : [
            0,
            yMax / 4,
            yMax / 2,
            (3 * yMax) / 4,
            yMax
          ];

    ctx.textAlign = 'right';
    ctx.textBaseline = 'middle';

    yTicks.forEach(v => {
      if (v < yMin || v > yMax) return;

      const y = yMap(v);

      ctx.beginPath();
      ctx.moveTo(x0, y);
      ctx.lineTo(x0 + plotW, y);
      ctx.stroke();

      ctx.fillText(
        type === 'error'
          ? v.toExponential(0)
          : v.toFixed(1),
        x0 - 8,
        y
      );
    });

    ctx.strokeStyle = '#6b7280';

    ctx.beginPath();
    ctx.moveTo(x0, pad.top);
    ctx.lineTo(x0, y0);
    ctx.lineTo(x0 + plotW, y0);
    ctx.stroke();

    series.forEach(s => {
      ctx.setLineDash(s.key === "pid" ? [6, 3] : []);
      ctx.strokeStyle = colors[s.key];
      ctx.lineWidth = 2.2;
      ctx.beginPath();

      const values =
        type === 'error'
          ? s.data.errors
          : s.data.torques;

      s.data.times.forEach((t, i) => {
        const x = xMap(t);
        const y = yMap(values[i]);

        if (i === 0) ctx.moveTo(x, y);
        else ctx.lineTo(x, y);
      });

      ctx.stroke();
    });

    ctx.setLineDash([]);
    ctx.fillStyle = '#111827';
    ctx.font =
      '600 13px system-ui, sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'bottom';

    ctx.fillText(
      type === 'error'
        ? 'Rate error norm (rad/s, log)'
        : 'Control torque norm (N·m)',
      width / 2, 21, width - 10
    );

    ctx.font =
      '12px system-ui, sans-serif';
    ctx.textBaseline = 'top';

    ctx.fillText(
      'Time (s)',
      x0 + plotW / 2,
      y0 + 25
    );

    // Reserve the legend row above the axes, including on narrow screens.
    const gap = Math.min(18, width * 0.04);
    const itemWidth = key => 24 + ctx.measureText(labels[key]).width;
    const total = series.reduce((sum, s) => sum + itemWidth(s.key), 0);
    let lx = (width - total - gap * (series.length - 1)) / 2;
    const ly = 30;

    series.forEach(s => {
      ctx.setLineDash(s.key === "pid" ? [6, 3] : []);
      ctx.strokeStyle = colors[s.key];
      ctx.lineWidth = 3;

      ctx.beginPath();
      ctx.moveTo(lx, ly + 6);
      ctx.lineTo(lx + 20, ly + 6);
      ctx.stroke();

      ctx.fillStyle = '#374151';
      ctx.font =
        '12px system-ui, sans-serif';
      ctx.textAlign = 'left';
      ctx.textBaseline = 'top';

      ctx.fillText(
        labels[s.key],
        lx + 25,
        ly
      );

      lx += itemWidth(s.key) + gap;
    });
  }

  function fmt(v, digits = 3) {
    if (!Number.isFinite(v)) return '∞';

    if (
      Math.abs(v) < 1e-4 &&
      v !== 0
    ) {
      return v.toExponential(2);
    }

    return v.toFixed(digits);
  }

  function render() {
    const flags = scenarioFlags();
    initialEl.disabled = !flags.initial;
    disturbanceEl.disabled = !flags.disturbance;
    initialOut.textContent =
      `${parseFloat(initialEl.value).toFixed(3)} rad/s`;

    disturbanceOut.textContent =
      `${parseFloat(disturbanceEl.value).toFixed(2)} N·m`;

    const series = [
      'open',
      'pi',
      'pid'
    ].map(key => ({
      key,
      data: simulate(key)
    }));

    drawChart(
      errorCanvas,
      series,
      'error'
    );

    drawChart(
      torqueCanvas,
      series,
      'torque'
    );

    const configName =
      configEl.value === 'intermediate'
        ? 'Intermediate-axis'
        : 'Maximum-axis';

    const openBehavior =
      configEl.value === 'intermediate'
        ? 'open loop is unstable'
        : 'open loop is marginally stable';

    const pi = series.find(
      s => s.key === 'pi'
    ).data;

    const pid = series.find(
      s => s.key === 'pid'
    ).data;

    const origin = flags.disturbance ? 't = 5 s' : 't = 0 s';
    const metrics = data => Number.isFinite(data.settling)
      ? data.settling.toFixed(2) + ' s'
      : 'unsettled at 25 s';
    const open = series[0].data;
    errorCanvas.setAttribute('aria-label',
      'Rate error norm in rad/s. Open-loop final error ' + fmt(open.finalError) +
      ', PI ' + fmt(pi.finalError) + ', PID ' + fmt(pid.finalError) + '.');
    torqueCanvas.setAttribute('aria-label',
      'Peak torque in newton-metres. Open loop 0, PI ' +
      pi.peakTorque.toFixed(4) + ', PID ' + pid.peakTorque.toFixed(4) + '.');
    summary.innerHTML = `
      <strong>${configName} rotation</strong> · ${openBehavior}.<br>
      Settling time from ${origin} · PI <strong>${metrics(pi)}</strong> · PID <strong>${metrics(pid)}</strong><br>
      Final rate error (rad/s) · PI ${fmt(pi.finalError)} · PID ${fmt(pid.finalError)}<br>
      Peak control torque (N·m) · PI ${pi.peakTorque.toFixed(4)} · PID ${pid.peakTorque.toFixed(4)}
    `;
  }

  [
    configEl,
    scenarioEl,
    initialEl,
    disturbanceEl
  ].forEach(el =>
    el.addEventListener(
      'input',
      render
    )
  );

  runBtn.addEventListener(
    'click',
    render
  );

  window.addEventListener(
    'resize',
    () =>
      window.requestAnimationFrame(
        render
      )
  );

  render();
})();
