---
layout: project
title: How to Train Your Spacecraft
description: MAE 3260 final group project modeling nonlinear spacecraft attitude dynamics, transfer functions, stability, and PI/PID feedback control.
image: /assets/images/mae3260-spacecraft/spacecraft-simulator.png
wide: true
permalink: /projects/SystemsFinalGroupWork/
show_in_projects: true
---

<style>
.spacecraft-page { --sc-accent:#8b1e3f; --sc-ink:#1f2937; --sc-muted:#5f6b7a; --sc-line:#d9dee7; }
.spacecraft-page .hero-note { font-size:1.08rem; color:var(--sc-muted); max-width:920px; margin:0 auto 1.5rem; }
.spacecraft-page .project-grid { display:grid; grid-template-columns:repeat(4,minmax(0,1fr)); gap:14px; margin:1.2rem 0 2rem; }
.spacecraft-page .project-card { border:1px solid var(--sc-line); border-radius:14px; padding:16px 17px; background:#fff; box-shadow:0 4px 14px rgba(20,30,50,.05); }
.spacecraft-page .project-card strong { display:block; font-size:.78rem; text-transform:uppercase; letter-spacing:.06em; color:var(--sc-accent); margin-bottom:5px; }
.spacecraft-page .project-card span { color:var(--sc-ink); line-height:1.35; }
.spacecraft-page .metric-grid { display:grid; grid-template-columns:repeat(4,minmax(0,1fr)); gap:12px; margin:1rem 0 2rem; }
.spacecraft-page .metric { border-radius:12px; background:#f6f7f9; padding:15px; text-align:center; border:1px solid #e5e7eb; }
.spacecraft-page .metric .big { display:block; font-size:1.55rem; font-weight:750; color:#111827; }
.spacecraft-page .metric .label { display:block; margin-top:4px; font-size:.84rem; color:var(--sc-muted); }
.spacecraft-page figure { margin:1.6rem auto 2rem; text-align:center; }
.spacecraft-page figure img { width:100%; max-width:980px; height:auto; border-radius:14px; border:1px solid #e5e7eb; box-shadow:0 6px 20px rgba(20,30,50,.08); }
.spacecraft-page figcaption { max-width:900px; margin:.55rem auto 0; font-size:.9rem; color:var(--sc-muted); line-height:1.45; }
.spacecraft-page .equation { max-width:920px; margin:.65rem auto; padding:11px 14px; border-left:4px solid var(--sc-accent); background:#f7f7f9; border-radius:0 8px 8px 0; font-family:ui-monospace,SFMono-Regular,Menlo,Consolas,monospace; overflow-x:auto; }
.spacecraft-page .two-col { display:grid; grid-template-columns:1fr 1fr; gap:18px; align-items:start; }
.spacecraft-page table { width:100%; border-collapse:collapse; margin:1rem 0 1.7rem; font-size:.94rem; }
.spacecraft-page th, .spacecraft-page td { border:1px solid #d9dee7; padding:10px 12px; text-align:left; vertical-align:top; }
.spacecraft-page th { background:#f3f4f6; }
.spacecraft-page .callout { border:1px solid #ead7de; background:#fbf7f8; border-radius:14px; padding:17px 18px; margin:1.2rem 0 1.8rem; }
.spacecraft-page .button-row { display:flex; flex-wrap:wrap; gap:10px; margin:1rem 0 1.6rem; }
.spacecraft-page .project-button { display:inline-block; padding:10px 14px; border-radius:9px; text-decoration:none !important; border:1px solid var(--sc-accent); color:var(--sc-accent) !important; font-weight:650; background:white; }
.spacecraft-page .project-button:hover { background:var(--sc-accent); color:white !important; }
.spacecraft-page .credit { font-size:.93rem; color:var(--sc-muted); }
.spacecraft-page .code-details { border:1px solid var(--sc-line); border-radius:12px; padding:0; overflow:hidden; margin:1rem 0 2rem; }
.spacecraft-page .code-details summary { cursor:pointer; padding:12px 15px; background:#f5f6f8; font-weight:650; }
.spacecraft-page .code-details > div { padding:0 14px 14px; }
.spacecraft-page .spacecraft-demo { border:1px solid var(--sc-line); border-radius:16px; padding:18px; background:#fbfbfc; margin:1.2rem 0 2rem; }
.spacecraft-page .demo-controls { display:grid; grid-template-columns:repeat(2,minmax(0,1fr)); gap:14px 18px; }
.spacecraft-page .demo-controls label { display:block; font-size:.86rem; color:var(--sc-muted); }
.spacecraft-page .demo-controls select, .spacecraft-page .demo-controls input[type=range] { width:100%; margin-top:5px; }
.spacecraft-page .demo-value { font-weight:650; color:var(--sc-ink); }
.spacecraft-page .demo-run { margin-top:19px; padding:9px 15px; border-radius:8px; border:0; background:var(--sc-accent); color:white; font-weight:700; cursor:pointer; }
.spacecraft-page .demo-summary { margin:16px 0 12px; padding:12px 14px; border-radius:10px; background:white; border:1px solid #e5e7eb; line-height:1.5; }
.spacecraft-page .chart-grid { display:grid; grid-template-columns:1fr 1fr; gap:14px; }
.spacecraft-page canvas { width:100%; border:1px solid #e5e7eb; border-radius:10px; background:white; }
.spacecraft-page .references { font-size:.93rem; }
@media (max-width:850px) {
  .spacecraft-page .project-grid, .spacecraft-page .metric-grid { grid-template-columns:repeat(2,minmax(0,1fr)); }
  .spacecraft-page .two-col, .spacecraft-page .chart-grid, .spacecraft-page .demo-controls { grid-template-columns:1fr; }
}
@media (max-width:520px) {
  .spacecraft-page .project-grid, .spacecraft-page .metric-grid { grid-template-columns:1fr; }
}
</style>

<div class="spacecraft-page">

<p class="hero-note">
For my MAE 3260 final group project, I studied the rotational stability of a spin-stabilized spacecraft and how feedback control changes its behavior. The project started with the nonlinear Euler rotational equations, then moved through linearization, transfer functions, pole analysis, and nonlinear MATLAB simulation. My individual focus was deriving the transfer functions, connecting pole locations to the time-domain response, and comparing the stable maximum-axis case with the unstable intermediate-axis case.
</p>

<div class="project-grid">
  <div class="project-card"><strong>System</strong><span>Three-axis rigid spacecraft with gyroscopic coupling</span></div>
  <div class="project-card"><strong>My role</strong><span>Transfer functions, stability analysis, and time-domain response</span></div>
  <div class="project-card"><strong>Tools</strong><span>MATLAB, state space, nonlinear ODE simulation, PI/PID control</span></div>
  <div class="project-card"><strong>Team outcome</strong><span>Feedback stabilized the intermediate-axis case and rejected constant disturbances</span></div>
</div>

<div class="metric-grid">
  <div class="metric"><span class="big">+0.3333 s⁻¹</span><span class="label">unstable open-loop pole, intermediate axis</span></div>
  <div class="metric"><span class="big">6.68 s</span><span class="label">PI settling time, intermediate-axis initial-error case</span></div>
  <div class="metric"><span class="big">7.04 s</span><span class="label">PI settling time, maximum-axis initial-error case</span></div>
  <div class="metric"><span class="big">3 models</span><span class="label">open loop, PI, and PID compared in the simulator</span></div>
</div>

## Project Overview

The spacecraft was modeled as a rigid body rotating about three body-fixed principal axes with principal moments of inertia J₁, J₂, and J₃. Control torques and external disturbance torques act independently about each axis, while the nonlinear Euler equations introduce gyroscopic coupling between the rotational rates.

We studied two inertia configurations while maintaining a nominal spin of ω₃,₀ = 1 rad/s:

| Configuration | \(J_1\) (kg·m²) | \(J_2\) (kg·m²) | \(J_3\) (kg·m²) | Open-loop behavior |
|---|---:|---:|---:|---|
| Maximum-axis rotation | 300 | 500 | 600 | Marginally stable |
| Intermediate-axis rotation | 300 | 600 | 500 | Unstable |

<figure>
  <img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-system-model.png' | relative_url }}" alt="Spacecraft model, Euler rotational equations, and linearized state-space model">
  <figcaption>Starting model: nonlinear Euler rotational dynamics and the linearized perturbation model about spin on the third principal axis.</figcaption>
</figure>

The key linearized coupling terms are

<div class="equation">a = [(J₂ − J₃)/J₁]ω₃,₀ &nbsp;&nbsp;&nbsp; b = [(J₃ − J₁)/J₂]ω₃,₀</div>

so the first and second axes remain coupled while the third-axis perturbation behaves as an independent integrator.

## My Contribution

### 1. Transfer Functions

I converted the linearized state-space equations into transfer functions to show how a torque on one axis can create angular-velocity motion on another axis. The coupled first- and second-axis equations share the denominator s² − ab:

| Input-output pair | Open-loop transfer function |
|---|---|
| Ω₁/T₁ | s/[J₁(s²−ab)] |
| Ω₁/T₂ | a/[J₂(s²−ab)] |
| Ω₂/T₁ | b/[J₁(s²−ab)] |
| Ω₂/T₂ | s/[J₂(s²−ab)] |
| Ω₃/T₃ | 1/(J₃s) |

The off-diagonal terms are the important part: they show that the spacecraft is not three independent rotational systems. A torque about axis 1 can generate an angular-velocity response about axis 2, and vice versa.

<details class="code-details">
<summary>Numerical transfer functions for the two configurations</summary>
<div markdown="1">

**Maximum-axis rotation** (J₁, J₂, J₃) = (300, 500, 600)

<div class="equation">Ω₁/T₁ = s / [300(s² + 0.2)]</div>
<div class="equation">Ω₁/T₂ = −1 / [1500(s² + 0.2)]</div>
<div class="equation">Ω₂/T₁ = 1 / [500(s² + 0.2)]</div>
<div class="equation">Ω₂/T₂ = s / [500(s² + 0.2)]</div>
<div class="equation">Ω₃/T₃ = 1 / (600s)</div>

**Intermediate-axis rotation** (J₁, J₂, J₃) = (300, 600, 500)

<div class="equation">Ω₁/T₁ = s / [300(s² − 1/9)]</div>
<div class="equation">Ω₁/T₂ = 1 / [1800(s² − 1/9)]</div>
<div class="equation">Ω₂/T₁ = 1 / [900(s² − 1/9)]</div>
<div class="equation">Ω₂/T₂ = s / [600(s² − 1/9)]</div>
<div class="equation">Ω₃/T₃ = 1 / (500s)</div>

</div>
</details>

### 2. Stability Analysis

The open-loop characteristic equation is

<div class="equation">det(sI − A) = s(s² − ab) = 0 &nbsp;&nbsp; → &nbsp;&nbsp; s₁ = 0, &nbsp; s₂,₃ = ±√(ab)</div>

This makes the physical difference between the two inertia configurations very clear. For maximum-axis rotation, ab = −0.2, so the coupled poles are imaginary and the perturbation remains bounded but does not decay. For intermediate-axis rotation, ab = 0.1111, producing a positive real pole at +0.3333 s⁻¹. That right-half-plane pole predicts exponential growth of a small rotational disturbance.

<figure>
  <img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-poles.png' | relative_url }}" alt="Open-loop pole locations for maximum-axis and intermediate-axis spacecraft rotation">
  <figcaption>Open-loop pole comparison. Maximum-axis rotation is marginally stable, while the intermediate-axis configuration has a right-half-plane pole and is unstable.</figcaption>
</figure>

### 3. Time-Domain Response

I then checked whether the nonlinear simulation matched the pole-based prediction. With external disturbance torque removed and an initial angular-velocity perturbation of 0.01 rad/s, the maximum-axis open-loop response stayed bounded and oscillatory. The intermediate-axis open-loop response grew rapidly, reaching about 2.01 rad/s error by the end of the 25 s simulation.

Both PI and PID feedback drove the error toward zero in both inertia configurations:

| Initial-error test | PI | PID |
|---|---:|---:|
| Maximum-axis settling time | 7.04 s | 8.28 s |
| Maximum-axis final error | 2.0×10⁻⁷ rad/s | 8.2×10⁻⁷ rad/s |
| Intermediate-axis settling time | 6.68 s | 7.76 s |
| Intermediate-axis final error | 6.9×10⁻⁸ rad/s | 2.0×10⁻⁷ rad/s |

<figure>
  <img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-time-response.png' | relative_url }}" alt="Angular velocity error versus time for open-loop, PI, and PID spacecraft models">
  <figcaption>Nonlinear time-domain comparison with an initial angular-velocity perturbation. The unstable intermediate-axis open-loop response grows, while both feedback controllers converge toward the commanded spin state.</figcaption>
</figure>

<div class="callout">
<strong>Connection between the math and the simulation:</strong> the pole analysis predicted the qualitative time response before the nonlinear solver was run. Imaginary-axis poles produced sustained motion in the maximum-axis case, while the positive real pole in the intermediate-axis case produced exponential growth. This was one of the most useful connections between the analytical and numerical parts of the project.
</div>

## Controller Design and Disturbance Rejection

This was a group project. Aaron developed the mathematical model and PI/PID controller design, while I focused on the transfer functions, stability, and time-domain analysis. The final controller gains were kₚ = 1.6, kᵢ = 0.64, and k_d = 0.5 for the PID case.

To test disturbance rejection, a constant disturbance torque was introduced at t = 5 s. Both controllers stabilized both spacecraft configurations and drove the final angular-velocity error to approximately the 10⁻⁶–10⁻⁷ rad/s range.

| Performance under constant disturbance | Max-axis PI | Max-axis PID | Intermediate PI | Intermediate PID |
|---|---:|---:|---:|---:|
| Settling time (s) | 11.36 | 12.60 | 8.64 | 10.84 |
| Peak error (rad/s) | 0.0020 | 0.0019 | 0.0021 | 0.0020 |
| Peak torque (N·m) | 2.1620 | 2.1031 | 2.2323 | 2.1601 |
| RMS torque (N·m) | 1.6009 | 1.5963 | 1.6003 | 1.5956 |

For these selected gains, PI recovered more quickly, while PID slightly reduced peak error and control effort in some cases. The comparison made the control-design tradeoff visible rather than treating one controller as universally “better.”

## MATLAB Simulator

We built an interactive MATLAB simulator around the full nonlinear Euler equations. It lets the user change the principal moments of inertia, spin rate, PI/PID gains, initial error, and disturbance torque, then compares open-loop, PI, and PID behavior. The interface also animates the spacecraft orientation, plots angular-velocity error and control torque, displays local poles, and calculates controller-performance metrics.

<figure>
  <img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-simulator.png' | relative_url }}" alt="MATLAB spacecraft attitude simulator interface comparing open-loop, PI, and PID models">
  <figcaption>The MATLAB simulator compares three models simultaneously and exposes the parameters used in the stability and disturbance studies.</figcaption>
</figure>

<div class="button-row">
  <a class="project-button" href="{{ '/assets/code/spacecraft_3D_simulator_light.m' | relative_url }}">View / Download MATLAB Source</a>
  <a class="project-button" href="{{ '/assets/files/MAE3260_Final_Group_Work_Report.pdf' | relative_url }}">Open Full Group Report</a>
</div>

<details class="code-details">
<summary>View the core nonlinear dynamics used in MATLAB</summary>
<div markdown="1">

```matlab
function dy = rhs(y,J,wref,kp,ki,kd,v)
w = y(1:3);
z = y(4:6);
q = y(7:10);
e = wref-w;

dw = (-cross(w,J.*w)./J + v./J + kp*e + ki*z)/(1+kd);

% Scalar-first body-to-inertial quaternion:
% qdot = 0.5*q*[0;w]
dq = .5*[-dot(q(2:4),w); q(1)*w + cross(q(2:4),w)];

dy = [dw;e;dq];
end
```

The complete standalone simulator is linked above.
</div>
</details>

## Interactive Web Version

The original simulator is a MATLAB desktop application, so it cannot run directly inside a static GitHub Pages site. The demo below is a lightweight browser recreation using the same nonlinear angular-velocity equations and the same controller gains. It is intended as an interactive portfolio visualization; the MATLAB file above remains the full project simulator.

<div class="spacecraft-demo" id="spacecraft-demo">
  <div class="demo-controls">
    <label>Inertia configuration
      <select id="sc-config">
        <option value="maximum">Maximum axis — J = [300, 500, 600]</option>
        <option value="intermediate">Intermediate axis — J = [300, 600, 500]</option>
      </select>
    </label>
    <label>Scenario
      <select id="sc-scenario">
        <option value="initial">Initial error only</option>
        <option value="disturbance">Disturbance at 5 s</option>
        <option value="both">Initial error + disturbance</option>
      </select>
    </label>
    <label>Initial angular-velocity error
      <span class="demo-value" id="sc-initial-value"></span>
      <input id="sc-initial" type="range" min="0" max="0.05" step="0.005" value="0.01">
    </label>
    <label>Disturbance torque
      <span class="demo-value" id="sc-disturbance-value"></span>
      <input id="sc-disturbance" type="range" min="0" max="3" step="0.25" value="1">
    </label>
  </div>
  <button class="demo-run" id="sc-run" type="button">Run / Refresh Simulation</button>
  <div class="demo-summary" id="sc-summary"></div>
  <div class="chart-grid">
    <canvas id="sc-error-chart" aria-label="Angular velocity error chart"></canvas>
    <canvas id="sc-torque-chart" aria-label="Control torque chart"></canvas>
  </div>
</div>

<script src="{{ '/assets/js/spacecraft-demo.js' | relative_url }}"></script>

## What I Learned

This project was a good example of why I like system dynamics: the same physical system can look very different depending on how it is represented. The nonlinear Euler equations showed the actual rotational coupling, the transfer functions made the input-output relationships explicit, the poles predicted stability, and the time-domain simulation showed what those poles meant physically.

The biggest takeaway for me was the intermediate-axis case. A single positive real pole was enough to predict that a small perturbation would grow, and the nonlinear simulation reproduced that behavior directly. Adding feedback then moved the system from an unstable response to a converging one. Seeing the analytical and numerical models agree made the control-system concepts much more intuitive than treating each method separately.

## References & Credits

<div class="references">

- R. Stengel, [“Spacecraft Attitude Control”](http://www.stengel.mycpanel.princeton.edu/MAE342Lecture12.pdf), Princeton University MAE 342 lecture.
- M. Campbell, spacecraft dynamics examples / Problem #6, Cornell course material used as the starting model for the tumbling-spacecraft problem.
- S. R. Starin, [“Attitude Determination and Control Systems”](https://ntrs.nasa.gov/citations/20110007876), NASA Technical Reports Server.
- [“Attitude Control,” Wikipedia](https://en.wikipedia.org/wiki/Attitude_control), used as general spacecraft-attitude background.
- Cornell MAE 4060 course material, used by the group as additional spacecraft dynamics background.
- OpenAI ChatGPT was used as an implementation aid while developing parts of the MATLAB simulation and the browser presentation; the governing equations and reported project results were checked against the course model and group analysis.

</div>

</div>
