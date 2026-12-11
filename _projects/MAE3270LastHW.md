---
layout: project
title: Indicating Torque Wrench
description: I used beam theory, Granta material data and ANSYS to design a 600 in-lbf indicating wrench and evaluate the fatigue margin at its drive.
image: /assets/images/torque-wrench-final-cad.png
wide: true
---

<div class="case-lead">
  <div class="case-tag">MAE 3270 · Mechanical design · ANSYS</div>
  <p>An indicating wrench has to bend enough to read the torque. My challenge was to get at least an inch of travel while keeping stress down at the square drive.</p>
  <p>I changed the handle geometry and material, widened the head and blended the drive into it. The 7075-T6 design reached <strong>1.34 in of simulated travel</strong>. Fatigue at the drive remains the limiting check.</p>
  <nav class="case-links" aria-label="Wrench study"><a href="#baseline">Baseline calculations ↓</a><a href="#design">CAD and material ↓</a><a href="#results">Results and limits ↓</a></nav>
</div>

<h2 id="baseline">Steel baseline</h2>

I started with a non-ratcheting, 3/8 in square drive and a **600 in-lbf** torque target. The horizontal deflection of the handle serves as the indicator. For fully reversed loading, the design needs to withstand ±600 in-lbf for 100,000 cycles.

### Hand calculations

I modeled the M42 steel handle as a cantilever with a perpendicular end load. Its load arm <i>L</i> is 16 in. The rectangular section is 0.45 in deep in the bending direction (<i>h</i>) and 0.50 in thick (<i>b</i>). I used a steel modulus <i>E</i> of 32 million psi.

<details class="wrench-math" open>
<summary>From applied torque to indicator travel</summary>
<dl>
<dt>Handle force</dt>
<dd><math aria-label="Force equals torque divided by arm length"><mi>F</mi><mo>=</mo><mfrac><mi>T</mi><mi>L</mi></mfrac></math><span>600 in·lbf / 16 in = <strong>37.5 lbf</strong></span></dd>
<dt>Second moment of area</dt>
<dd><math aria-label="Second moment of area equals b h cubed over twelve"><mi>I</mi><mo>=</mo><mfrac><mrow><mi>b</mi><msup><mi>h</mi><mn>3</mn></msup></mrow><mn>12</mn></mfrac></math><span>0.50 × 0.45³ / 12 = <strong>0.003797 in⁴</strong></span></dd>
<dt>Root bending stress</dt>
<dd><math aria-label="Nominal stress equals moment times outer fiber distance divided by second moment of area"><mi>σ</mi><mo>=</mo><mfrac><mrow><mi>M</mi><mi>c</mi></mrow><mi>I</mi></mfrac></math><span>With <i>M</i> = <i>FL</i> and <i>c</i> = <i>h</i>/2, (600 × 0.225) / 0.003797 ≈ 35,560 psi = <strong>35.56 ksi</strong>.</span></dd>
<dt>Indicator travel</dt>
<dd><math aria-label="Tip displacement equals force times arm length cubed over three E I"><mi>δ</mi><mo>=</mo><mfrac><mrow><mi>F</mi><msup><mi>L</mi><mn>3</mn></msup></mrow><mrow><mn>3</mn><mi>E</mi><mi>I</mi></mrow></mfrac></math><span>37.5 × 16³ / (3 × 32 × 10⁶ × 0.003797) ≈ <strong>0.421 in</strong></span></dd>
</dl>
</details>
<style>
.wrench-math { margin:1.2rem 0 1.8rem; padding:1rem 1.25rem; border:1px solid var(--stroke); border-radius:12px; background:var(--panel); }
.wrench-math summary { color:var(--aqua); font-weight:650; cursor:pointer; }
.wrench-math dl { margin:1rem 0 0; }
.wrench-math dt { margin-top:.9rem; font-weight:650; }
.wrench-math dd { display:flex; align-items:center; flex-wrap:wrap; gap:.55rem 1.4rem; margin:.3rem 0 .85rem; }
.wrench-math math { font-size:1.2rem; math-style:normal; }
.wrench-math dd span { flex:1 1 270px; }
</style>

At fixed torque, substituting <i>F = T/L</i> into the travel equation gives <b>δ = TL²/(3EI)</b>. That explains why I explored a longer arm and a lower-modulus material. Both increase indicator travel, while the drive geometry still needs its own local stress check.

| Baseline check | Calculation | Target |
| --- | --- | --- |
| Bending stress | Mc/I = 35.56 ksi | — |
| Deflection | FL³/(3EI) = 0.421 in | ≥ 1.00 in |
| Static factor | 370/35.56 = 10.4 | ≥ 2.0 |
| Fracture factor | 15 / (1.12 × 35.56 × √(π × 0.04)) = 1.06 | ≥ 2.0 |
| Fatigue factor | 150/35.56 = 4.22 | ≥ 1.5 |
| Weight and material cost | 1.04 lb · $6.26 | — |

The steel handle was too stiff and had too little fracture margin for a 0.04 in edge crack. Increasing its cross section would lower bending stress but make the indicator even harder to read.

### Finite element model

I fixed the drive and applied the lateral force at the handle. The X reaction was −37.5 lbf, balancing the applied load. I started with a MultiZone mesh at 0.25 in globally and 0.06 in near the drive, then halved both sizes.

| ANSYS result | Initial | Refined |
| --- | ---: | ---: |
| Nodes | 5,656 | 30,414 |
| Elements | 980 | 6,070 |
| Peak tension | +63.091 ksi | +85.728 ksi |
| Peak compression | −60.675 ksi | −82.922 ksi |
| X displacement | 0.57334 in | 0.57374 in |

<figure class="case-figure"><a href="{{ '/assets/images/baseline-stress.png' | relative_url }}"><img loading="lazy" src="{{ '/assets/images/baseline-stress.png' | relative_url }}" alt="Refined M42 stress contour"></a><figcaption>Refined M42 stress contour. The highest tensile stress occurs near the drive transition.</figcaption></figure>

**Stress comparison.** Peak tension was 77.4% above the hand result on the first mesh and 141.1% above it on the second. The hand calculation assumes a uniform rectangular section. The 3D model resolves the sharp change in geometry near the restraint. Refinement raised the local peak by 35.9%, so I would keep refining that region before using the peak as a design limit.

**Displacement comparison.** The refined displacement was 36.3% above the beam estimate. The head and drive can flex in the solid model, whereas the ideal beam has a perfectly fixed root. Halving element size changed displacement by just 0.07%. Both estimates still fell short of one inch.

<h2 id="design">Redesigning the load path</h2>

I separated the two jobs of the wrench. A longer, more flexible handle provides the travel. A wider head and larger boss spread the load into the drive. I combined the separate bodies into one solid and enlarged the drive-root fillets.

<figure class="case-figure"><a href="{{ '/assets/images/torque-wrench-final-cad.png' | relative_url }}"><img loading="lazy" src="{{ '/assets/images/torque-wrench-final-cad.png' | relative_url }}" alt="My final CAD model with the handle, head and square drive modeled as a single part."></a><figcaption>My final CAD model with the handle, head and square drive modeled as a single part.</figcaption></figure>

<figure class="case-figure"><a href="{{ '/assets/images/torque-wrench-dimensions-full.svg' | relative_url }}"><img loading="lazy" src="{{ '/assets/images/torque-wrench-dimensions-full.svg' | relative_url }}" alt="Dimensioned drawing in inches"></a><figcaption>Dimensioned drawing in inches. The 29 in dimension spans the overall length. Select the drawing to inspect the smaller dimensions.</figcaption></figure>

<div class="case-pair">
<figure class="case-figure"><a href="{{ '/assets/images/final-mesh.png' | relative_url }}"><img loading="lazy" src="{{ '/assets/images/final-mesh.png' | relative_url }}" alt="Earlier two-body concept"></a><figcaption>Earlier two-body concept. This stress contour helped identify the drive transition as a redesign priority.</figcaption></figure>
<figure class="case-figure"><a href="{{ '/assets/images/drive-fillet-closeup.png' | relative_url }}"><img loading="lazy" src="{{ '/assets/images/drive-fillet-closeup.png' | relative_url }}" alt="Revised drive detail"></a><figcaption>Revised drive detail. The boss and fillets smooth the transition into the head.</figcaption></figure>
</div>

### Why I chose 7075-T6 aluminum

Its elastic modulus is about one third that of M42, which helps produce readable travel. Its higher fracture toughness also improves the crack tolerance of the design. I used the following Granta data for the material checks.

| Property | 7075-T6 |
| --- | --- |
| Elastic modulus and Poisson’s ratio | 10.6 Msi at 73.4 °F · ν = 0.33 (0.325–0.335) |
| Yield strength | 72.3 ksi at 73.4 °F · range 66.7–76.9 ksi |
| Fracture toughness | 24.2–24.4 ksi√in |
| Fatigue amplitude at 100,000 cycles, R = −1 | 30.0–36.6 ksi |
| Fatigue strength at 10⁷ cycles | 22.0–24.4 ksi |
| Density | 0.100–0.102 lb/in³ |

### Load and boundary conditions

I fixed the top face of the drive and applied **+20.69 lbf in X** at the handle. I calculated the force using a nominal 29 in arm. The CAD drawing gives overall length, so I still need to check the perpendicular distance from the drive axis to the force line and verify the ANSYS reaction moment against 600 in-lbf.

<figure class="case-figure"><a href="{{ '/assets/images/final-boundary-conditions.png' | relative_url }}"><img loading="lazy" src="{{ '/assets/images/final-boundary-conditions.png' | relative_url }}" alt="ANSYS setup showing the drive restraint and lateral handle load."></a><figcaption>ANSYS setup showing the drive restraint and lateral handle load.</figcaption></figure>

**Mesh sensitivity.** On an earlier geometry, reducing local element size from 0.015 to 0.0075 in changed peak stress from 27.49 to 27.57 ksi (0.3%). I would repeat that study on the final fillets before treating the final peak stress as converged.

<h2 id="results">What the final simulation showed</h2>

<figure class="case-figure"><a href="{{ '/assets/images/final-normal-stress.png' | relative_url }}"><img loading="lazy" src="{{ '/assets/images/final-normal-stress.png' | relative_url }}" alt="Final Z-normal stress"></a><figcaption>Final Z-normal stress. Peak tension was +19.049 ksi and peak compression was −21.057 ksi.</figcaption></figure>

<figure class="case-figure"><a href="{{ '/assets/images/final-deflection.png' | relative_url }}"><img loading="lazy" src="{{ '/assets/images/final-deflection.png' | relative_url }}" alt="Final X displacement at the load point was 1.3437 in, 34.4% above the minimum travel."></a><figcaption>Final X displacement at the load point was 1.3437 in, 34.4% above the minimum travel.</figcaption></figure>

I used the larger absolute Z-normal stress, **21.057 ksi**, for a preliminary local check under load reversal. These factors describe the modeled load case. They are separate from the nominal hand checks above.

| Check | Result | Design target |
| --- | --- | --- |
| Travel | 1.3437 in | ≥ 1.00 in |
| Static factor | 72.3 / 21.057 = 3.43 | ≥ 2.0 |
| Fracture factor | 24.2 / 8.36 = 2.89 | ≥ 2.0 |
| Fatigue factor | 1.42–1.74 | ≥ 1.5 |

**Yield and fracture.** For ductile yielding I would verify the von Mises stress before signing off on strength. For the assumed edge crack, I used K<sub>I</sub> = 1.12 × 21.057 × √(π × 0.04) = **8.36 ksi√in**, assuming the critical location sees tension on reversal.

**Fatigue drives the decision.** The midpoint strength of 33.3 ksi gives a factor of 1.58, but the lower bound gives only 1.42. I need at least **31.59 ksi** at 100,000 cycles to meet the target at this stress. If I design for the 30 ksi lower bound, I need to bring the alternating stress down to **20.0 ksi** or less. I would try a larger fillet first and check its effect on both stress and travel.

### Weight, cost and manufacturing

I estimate **1.17 lb and $3.18 in material** at $2.72/lb ($3.01–$3.36 across the quoted price range). The longer design adds 0.13 lb over the baseline while roughly halving raw material cost. I would confirm the mass from CAD volume and include stock waste, machining and inspection before quoting a part.

The material data list a machining speed of 250 surface ft/min, excellent freshwater resistance and acceptable saltwater resistance. Poor weldability favors the one-piece design. The alloy is recyclable, with a reported 34% recycled fraction in the current supply.

### Reflection

**1. What would change for production?** I would test grip comfort, scale readability and calibration after repeated use. A drop test and corrosion exposure would help me decide whether the drive needs a protective finish or a replaceable wear surface.

**2. What knowledge is still missing?** I need tolerances for the drive fit, a calibration procedure and fatigue data for the actual surface finish. A shop quote would also tell me how much the single-piece geometry costs to machine.

**3. How would I get that information?** I would review torque-tool calibration standards with a metrology engineer, walk through the drawings with a machinist and compare instrumented prototype tests against the ANSYS predictions.

**4. Why keep learning?** The first mesh gave me a stable-looking displacement while the local stress was still changing. On future designs I’ll track each critical result separately and use test data to decide which modeling assumptions to revisit.
