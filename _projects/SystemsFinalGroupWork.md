---
layout: project
title: How to Train Your Spacecraft
description: MAE 3260 final group project modeling nonlinear spacecraft attitude dynamics, transfer functions, stability, and PI/PID feedback control.
image: /assets/images/mae3260-spacecraft/spacecraft-simulator-full.svg
imagealt: MATLAB spacecraft simulator comparing open-loop, PI and PID responses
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
.spacecraft-page figure img { width:100%; height:auto; }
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
/* The shared layout caps main at 600px. Only this project needs wider plots. */
main.container:has(> .spacecraft-page) { width:100%; max-width:1000px; box-sizing:border-box; }
.spacecraft-page { color:var(--sc-ink); line-height:1.6; overflow-wrap:anywhere; }
.spacecraft-page h2 { clear:both; margin:2rem 0 .8rem; line-height:1.25; }
.spacecraft-page h3 { margin:1.5rem 0 .6rem; line-height:1.3; }
.spacecraft-page .project-grid { clear:both; }
.spacecraft-page .table-wrap { overflow-x:auto; margin:1rem 0 1.4rem; }
.spacecraft-page .table-wrap table { margin:0; background:white; overflow-wrap:normal; font-variant-numeric:tabular-nums; }
.spacecraft-page .table-wrap th[scope=row] { background:#fafafb; font-weight:600; }
.spacecraft-page .table-wrap td { white-space:nowrap; }
.spacecraft-page .table-wrap:focus-visible { outline:2px solid var(--sc-accent); outline-offset:2px; }
.spacecraft-page .references li { margin:.55rem 0; }
.spacecraft-page .references a { color:var(--sc-accent); text-decoration:underline; }
.spacecraft-page .code-details pre { padding:12px; overflow-x:auto; white-space:pre; }
.spacecraft-page .code-details > div { padding-top:12px; }
.spacecraft-page .chart-grid { grid-template-columns:repeat(auto-fit,minmax(min(100%,360px),1fr)); }
.spacecraft-page canvas { min-width:0; display:block; box-sizing:border-box; }
.spacecraft-page .demo-controls select { min-width:0; max-width:100%; font-size:1rem; padding:5px; }
.spacecraft-page .demo-controls label { min-width:0; }
.spacecraft-page .equation { white-space:nowrap; overflow-wrap:normal; font-size:clamp(.8rem,2.1vw,1rem); }
.spacecraft-page .equation span { display:inline-block; margin-right:1em; }
.spacecraft-page .equation.split { white-space:normal; }
.spacecraft-page .equation.split span { white-space:nowrap; }
@media (max-width:580px) {

  .spacecraft-page .spacecraft-demo { padding:10px; }
  .spacecraft-page th, .spacecraft-page td { padding:8px; }
  .spacecraft-page .table-wrap table { font-size:.86rem; }
  .spacecraft-page .table-wrap th:first-child { position:sticky; left:0; min-width:7rem; max-width:9rem; }
  .spacecraft-page .table-wrap th:not(:first-child) { min-width:5rem; }
  .spacecraft-page .table-wrap[aria-label="Disturbance results"] table { min-width:33rem; }
  .spacecraft-page .table-wrap[aria-label="Inertia configurations"] table { min-width:29rem; }
  .spacecraft-page .demo-controls select { font-size:.9rem; }
  .spacecraft-page .equation { padding:9px 6px; }
}
/* Use the complete figures embedded in the team report. */
main.container:has(> .spacecraft-page) .project-image { width:38%; max-width:360px; height:auto; margin-top:0; }
.spacecraft-page .model-pair { display:grid; grid-template-columns: 1fr 1.31fr; gap:1rem; align-items:center; }
.spacecraft-page figure a { display:block; background:white; border-radius:12px; overflow:hidden; border:1px solid #d9dee7; }
.spacecraft-page figure a img { display:block; max-width:100%; }
.spacecraft-page .comparison span { display:block; overflow:hidden; }
.spacecraft-page .comparison span + span { display:none; }
.spacecraft-page .pole-plot { max-width:912px; }
@media (max-width:760px) {
  .spacecraft-page .model-pair { grid-template-columns:1fr; }
  .spacecraft-page .comparison span + span { display:block; border-top:1px solid #d9dee7; }
  .spacecraft-page .comparison span img { width:200%; max-width:none; }
  .spacecraft-page .comparison span + span img { margin-left:-100%; }
}
@media (max-width:580px) {
  main.container:has(> .spacecraft-page) .project-image { float:none; display:block; margin:0 auto 1rem; width:100%; max-width:100%; }
}
</style>

<div class="spacecraft-page">

<p class="hero-note">
For my MAE 3260 final group project, I studied the rotational stability of a spin-stabilized spacecraft and how feedback control changes its behavior. The project started with the nonlinear Euler rotational equations, then moved through linearization, transfer functions, pole analysis, and nonlinear MATLAB simulation. My individual focus was deriving the transfer functions, connecting pole locations to the time-domain response, and comparing the marginally stable maximum-axis case with the unstable intermediate-axis case.
</p>

<nav class="case-links" aria-label="Spacecraft project sections">
  <a href="#flight-simulator">Run the simulator ↓</a>
  <a href="#individual-work">My contribution ↓</a>
  <a href="#matlab-files">Report and MATLAB source ↓</a>
</nav>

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

<h2>Project Overview</h2>

<p>The spacecraft was modeled as a rigid body rotating about three body-fixed principal axes with principal moments of inertia J₁, J₂, and J₃. Control torques and external disturbance torques act independently about each axis, while the nonlinear Euler equations introduce gyroscopic coupling between the rotational rates.</p>

<p>We studied two inertia configurations while maintaining a nominal spin of ω₃,₀ = 1 rad/s:</p>

<div class="table-wrap" role="region" aria-label="Inertia configurations" tabindex="0">
  <table aria-label="Inertia configurations">
    <thead><tr><th scope="col">Configuration</th><th scope="col">J₁ (kg·m²)</th><th scope="col">J₂ (kg·m²)</th><th scope="col">J₃ (kg·m²)</th><th scope="col">Open-loop behavior</th></tr></thead>
    <tbody>
    <tr><th scope="row">Maximum-axis rotation</th><td>300</td><td>500</td><td>600</td><td>Marginally stable</td></tr>
    <tr><th scope="row">Intermediate-axis rotation</th><td>300</td><td>600</td><td>500</td><td>Unstable</td></tr>
    </tbody>
  </table>
</div>

<figure>
  <div class="model-pair">
    <a href="{{ '/assets/images/mae3260-spacecraft/spacecraft-body-axes-full.svg' | relative_url }}"><img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-body-axes-full.svg' | relative_url }}" alt="Spacecraft body axes and nominal spin about axis 3" width="1141" height="926" loading="lazy"></a>
    <a href="{{ '/assets/images/mae3260-spacecraft/spacecraft-euler-equations-full.svg' | relative_url }}"><img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-euler-equations-full.svg' | relative_url }}" alt="Nonlinear Euler equations for the three body rates with control and disturbance torques" width="1603" height="994" loading="lazy"></a>
  </div>
  <figcaption>The body axes and nonlinear Euler equations we used to model rotation. We linearized these equations about a spin of 1 rad/s on axis 3.</figcaption>
</figure>

<p>We linearized the Euler equations about the nominal spin to get two coupling terms.</p>

<div class="equation split"><span>a = [(J₂ − J₃)/J₁]ω₃,₀</span> <span>b = [(J₃ − J₁)/J₂]ω₃,₀</span></div>

<p>In this linearization, axes 1 and 2 remain coupled. Axis 3 acts as an integrator, so a constant torque on that axis produces a ramp in angular velocity. Our controllers regulate angular velocity. The model assumes noiseless rate measurements and independent torques on all three axes.</p>

<h2 id="individual-work">My Contribution</h2>

<h3>1. Transfer Functions</h3>

<p>I converted the linearized state-space equations into transfer functions to show how a torque on one axis can create angular-velocity motion on another axis. With zero initial conditions, Ωᵢ(s) represents the Laplace transform of the rate perturbation on axis i. The coupled responses share the denominator s² − ab.</p>

<div class="table-wrap" role="region" aria-label="Torque-to-rate transfer functions" tabindex="0">
  <table aria-label="Torque-to-rate transfer functions">
    <thead><tr><th scope="col">Input-output pair</th><th scope="col">Open-loop transfer function</th></tr></thead>
    <tbody>
    <tr><th scope="row">Ω₁/T₁</th><td>s/[J₁(s²−ab)]</td></tr>
    <tr><th scope="row">Ω₁/T₂</th><td>a/[J₂(s²−ab)]</td></tr>
    <tr><th scope="row">Ω₂/T₁</th><td>b/[J₁(s²−ab)]</td></tr>
    <tr><th scope="row">Ω₂/T₂</th><td>s/[J₂(s²−ab)]</td></tr>
    <tr><th scope="row">Ω₃/T₃</th><td>1/(J₃s)</td></tr>
    </tbody>
  </table>
</div>

<p>The off-diagonal terms are the important part: they show that the spacecraft is not three independent rotational systems. A torque about axis 1 can generate an angular-velocity response about axis 2, and vice versa.</p>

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

<h3>2. Stability Analysis</h3>

<p>The open-loop characteristic equation is</p>

<div class="equation split"><span>det(sI − A) = s(s² − ab) = 0</span> <span>→ s₁ = 0, &nbsp; s₂,₃ = ±√(ab)</span></div>

<p>This makes the physical difference between the two inertia configurations very clear. For maximum-axis rotation, ab = −0.2, so the coupled poles are imaginary and the perturbation remains bounded but does not decay. For intermediate-axis rotation, ab = 0.1111, producing a positive real pole at +0.3333 s⁻¹. That right-half-plane pole predicts exponential growth of a small rotational disturbance.</p>

<figure class="comparison pole-plot">
  <a href="{{ '/assets/images/mae3260-spacecraft/spacecraft-poles-full.svg' | relative_url }}">
    <span><img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-poles-full.svg' | relative_url }}" alt="Open-loop pole locations for maximum-axis and intermediate-axis spacecraft rotation" width="912" height="374" loading="lazy"></span>
    <span aria-hidden="true"><img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-poles-full.svg' | relative_url }}" alt="" width="912" height="374" loading="lazy"></span>
  </a>
  <figcaption>Open-loop pole comparison. Maximum-axis rotation is marginally stable, while the intermediate-axis configuration has a right-half-plane pole and is unstable.</figcaption>
</figure>

<h3>3. Time-Domain Response</h3>

<p>I then checked whether the nonlinear simulation matched the pole-based prediction. With external disturbance torque removed and an initial perturbation of [0.01, 0, 0.01] rad/s (norm ≈ 0.01414 rad/s), the maximum-axis open-loop response stayed bounded and oscillatory. The intermediate-axis open-loop response grew rapidly, reaching about 2.01 rad/s error by the end of the 25 s simulation.</p>

<p>Both PI and PID feedback drove the error toward zero in both inertia configurations:</p>

<div class="table-wrap" role="region" aria-label="Initial-error results" tabindex="0">
  <table aria-label="Initial-error results">
    <thead><tr><th scope="col">Initial-error test</th><th scope="col">PI</th><th scope="col">PID</th></tr></thead>
    <tbody>
    <tr><th scope="row">Maximum-axis settling time</th><td>7.04 s</td><td>8.28 s</td></tr>
    <tr><th scope="row">Maximum-axis final error</th><td>2.0×10⁻⁷ rad/s</td><td>8.2×10⁻⁷ rad/s</td></tr>
    <tr><th scope="row">Intermediate-axis settling time</th><td>6.68 s</td><td>7.76 s</td></tr>
    <tr><th scope="row">Intermediate-axis final error</th><td>6.9×10⁻⁸ rad/s</td><td>2.0×10⁻⁷ rad/s</td></tr>
    </tbody>
  </table>
</div>

<figure class="comparison">
  <a href="{{ '/assets/images/mae3260-spacecraft/spacecraft-time-response-full.svg' | relative_url }}">
    <span><img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-time-response-full.svg' | relative_url }}" alt="Angular velocity error versus time for open-loop, PI, and PID spacecraft models" width="1036" height="266" loading="lazy"></span>
    <span aria-hidden="true"><img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-time-response-full.svg' | relative_url }}" alt="" width="1036" height="266" loading="lazy"></span>
  </a>
  <figcaption>Nonlinear time-domain comparison with an initial angular-velocity perturbation. The unstable intermediate-axis open-loop response grows, while both feedback controllers converge toward the commanded spin state.</figcaption>
</figure>

<div class="callout">
<strong>Connection between the math and the simulation:</strong> the pole analysis predicted the qualitative time response before the nonlinear solver was run. Imaginary-axis poles produced sustained motion in the maximum-axis case, while the positive real pole in the intermediate-axis case produced exponential growth. This was one of the most useful connections between the analytical and numerical parts of the project.
</div>

<h2>Controller Design and Disturbance Rejection</h2>

<p>This was a group project. Aaron developed the mathematical model, designed the PI/PID controllers, and analyzed disturbance rejection, while I focused on the transfer functions, stability, and time-domain analysis. The final controller gains were k<sub>p</sub> = 1.6 s⁻¹, k<sub>i</sub> = 0.64 s⁻², and k<sub>d</sub> = 0.5 for the PID case.</p>

<p>To test disturbance rejection, we started with zero rate error and applied a constant 1 N·m torque to each axis at t = 5 s. Both controllers stabilized both spacecraft configurations and drove the final angular-velocity error to approximately the 10⁻⁶–10⁻⁷ rad/s range.</p>

<div class="table-wrap" role="region" aria-label="Disturbance results" tabindex="0">
  <table aria-label="Disturbance results">
    <thead><tr><th scope="col">Performance under constant disturbance</th><th scope="col">Max-axis PI</th><th scope="col">Max-axis PID</th><th scope="col">Intermediate PI</th><th scope="col">Intermediate PID</th></tr></thead>
    <tbody>
    <tr><th scope="row">Settling time (s)</th><td>11.36</td><td>12.60</td><td>8.64</td><td>10.84</td></tr>
    <tr><th scope="row">Peak error (rad/s)</th><td>0.0020</td><td>0.0019</td><td>0.0021</td><td>0.0020</td></tr>
    <tr><th scope="row">Peak torque (N·m)</th><td>2.1620</td><td>2.1031</td><td>2.2323</td><td>2.1601</td></tr>
    <tr><th scope="row">RMS torque (N·m)</th><td>1.6009</td><td>1.5963</td><td>1.6003</td><td>1.5956</td></tr>
    </tbody>
  </table>
</div>

<p class="credit">The report lists 2.2323 N·m for both intermediate-axis controllers on page 8. Evaluating the MATLAB control law at 0.04 s intervals gives 2.2323 N·m for PI and 2.1601 N·m for PID.</p>

<p>For these selected gains, PI recovered more quickly, while PID slightly reduced peak error and control effort in some cases. The comparison made the control-design tradeoff visible rather than treating one controller as universally “better.”</p>

<h2 id="matlab-files">MATLAB Simulator</h2>

<p>We built an interactive MATLAB simulator around the full nonlinear Euler equations. It lets the user change the principal moments of inertia, spin rate, PI/PID gains, initial error, and disturbance torque, then compares open-loop, PI, and PID behavior. The interface also animates the spacecraft orientation, plots angular-velocity error and control torque, displays local poles, and calculates controller-performance metrics.</p>

<figure>
  <a href="{{ '/assets/images/mae3260-spacecraft/spacecraft-simulator-full.svg' | relative_url }}"><img src="{{ '/assets/images/mae3260-spacecraft/spacecraft-simulator-full.svg' | relative_url }}" alt="MATLAB simulator showing intermediate-axis rotation, the 5 s disturbance and all three controller responses" width="2048" height="1294" loading="lazy"></a>
  <figcaption>The MATLAB simulator compares three models simultaneously and exposes the parameters used in the stability and disturbance studies.</figcaption>
</figure>

<div class="button-row">
  <a class="project-button" href="{{ '/assets/code/spacecraft_3D_simulator_light.m' | relative_url }}" download="spacecraft_3D_simulator_light.m">Download MATLAB Source</a>
  <a class="project-button" href="https://github.com/Cornell-MAE-UG/fa25-portfolio-PhillipOsadsky/blob/main/assets/code/spacecraft_3D_simulator_light.m">View MATLAB on GitHub</a>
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

<h2 id="flight-simulator">Interactive spacecraft simulator</h2>

<p>The original simulator is a MATLAB desktop application, so it cannot run directly inside a static GitHub Pages site. The demo below is a lightweight browser recreation using the same nonlinear angular-velocity equations and the same controller gains. It is intended as an interactive portfolio visualization; the MATLAB file above remains the full project simulator.</p>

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
    <label>Initial error on axes 1 and 3
      <span class="demo-value" id="sc-initial-value"></span>
      <input id="sc-initial" type="range" min="0" max="0.05" step="0.005" value="0.01">
    </label>
    <label>Disturbance per axis
      <span class="demo-value" id="sc-disturbance-value"></span>
      <input id="sc-disturbance" type="range" min="0" max="3" step="0.25" value="1">
    </label>
  </div>
  <button class="demo-run" id="sc-run" type="button">Run / Refresh Simulation</button>
  <div class="demo-summary" id="sc-summary" role="status" aria-atomic="true"></div>
  <p class="credit">Settling time starts at 0 s for initial error alone and at 5 s for either disturbance scenario. The rate error must stay within 2% of its peak from that point through 25 s, with a minimum tolerance of 10⁻⁸ rad/s. The log plot displays values below 10⁻¹⁰ rad/s at its lower edge.</p>
  <div class="chart-grid">
    <canvas role="img" id="sc-error-chart" aria-label="Angular velocity error chart"></canvas>
    <canvas role="img" id="sc-torque-chart" aria-label="Control torque chart"></canvas>
  </div>
</div>

<script src="{{ '/assets/js/spacecraft-demo.js' | relative_url }}?v=537faf4"></script>

<h2>What I Learned</h2>

<p>This project was a good example of why I like system dynamics: the same physical system can look very different depending on how it is represented. The nonlinear Euler equations showed the actual rotational coupling, the transfer functions made the input-output relationships explicit, the poles predicted stability, and the time-domain simulation showed what those poles meant physically.</p>

<p>The biggest takeaway for me was the intermediate-axis case. A single positive real pole was enough to predict that a small perturbation would grow, and the nonlinear simulation reproduced that behavior directly. Adding feedback then moved the system from an unstable response to a converging one. Seeing the analytical and numerical models agree made the control-system concepts much more intuitive than treating each method separately.</p>

<h2>References &amp; Credits</h2>

<div class="references">
<ul>

  <li>R. Stengel, “Spacecraft Attitude Control,” lecture 12, Princeton University MAE 342 lecture.</li>
  <li>M. Campbell, spacecraft dynamics examples / Problem #6, Cornell course material used as the starting model for the tumbling-spacecraft problem.</li>
  <li>S. R. Starin, <a href="https://ntrs.nasa.gov/citations/20110007876">“Attitude Determination and Control Systems”</a>, NASA Technical Reports Server.</li>
  <li><a href="https://en.wikipedia.org/wiki/Attitude_control">“Attitude Control,” Wikipedia</a>, used as general spacecraft-attitude background.</li>
  <li>Cornell MAE 4060 course material, used by the group as additional spacecraft dynamics background.</li>
  <li>OpenAI ChatGPT was used as an implementation aid while developing parts of the MATLAB simulation and the browser presentation; the governing equations and reported project results were checked against the course model and group analysis.</li>
</ul>

</div>

</div>
