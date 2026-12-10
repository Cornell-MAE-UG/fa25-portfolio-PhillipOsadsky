---
layout: project
title: Heat Exchanger Analysis for MAE 2210
description: Comparing water temperature changes in parallel flow and counterflow using a two-pump heat exchanger.
image: /assets/images/counterflow.png
order: 2
---

<style>
.image-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1.2rem;
  margin: 1.25rem 0 2rem 0;
}

.image-grid img,
.feature-image {
  width: 100%;
  border-radius: 12px;
  box-shadow: 0 4px 14px rgba(0,0,0,0.12);
}

.feature-image {
  max-width: 900px;
  display: block;
  margin: 1.5rem auto;
}

.caption {
  text-align: center;
  font-size: 0.95rem;
  margin-top: 0.4rem;
  color: #555;
}

.comparison-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1.5rem;
  margin: 1.25rem 0 2rem 0;
}

.data-card {
  background: #fafafa;
  border: 1px solid #ddd;
  border-radius: 14px;
  padding: 1rem;
  box-shadow: 0 3px 10px rgba(0,0,0,0.08);
}

.data-card img {
  width: 100%;
  border-radius: 12px;
  margin-bottom: 0.75rem;
}

.equation-box {
  background: #fafafa;
  border-left: 4px solid #8b1e3f;
  border-radius: 10px;
  padding: 1rem 1.2rem;
  margin: 1rem 0;
}

@media (max-width: 700px) {
  .image-grid,
  .comparison-grid {
    grid-template-columns: 1fr;
  }
}
</style>

<div class="case-lead">
  <div class="case-tag">MAE 2210 · Thermodynamics lab</div>
  <p>My partner and I reversed the direction of one water stream in a heat exchanger. The cold water warmed by <strong>20.7 °C in counterflow</strong> and <strong>14.5 °C in parallel flow</strong>.</p>
  <nav class="case-links" aria-label="Lab sections"><a href="#data">Compare readings ↓</a><a href="#analysis-and-calculations">See calculations ↓</a></nav>
</div>

## Setup

<div class="image-grid">
  <img src="{{ '/assets/images/exchanger.png' | relative_url }}"
       alt="Heat exchanger used in the experiment">

  <img src="{{ '/assets/images/setup.png' | relative_url }}"
       alt="Experimental heat exchanger setup">

  <img src="{{ '/assets/images/cross-section-1.png' | relative_url }}"
       alt="Heat exchanger cross-section view 1">

  <img src="{{ '/assets/images/cross-section-2.png' | relative_url }}"
       alt="Heat exchanger cross-section view 2">
</div>

<p class="caption">
Experimental setup, heat exchanger body, and internal cross-section views.
</p>

The experimental supplies consisted of:
* A compact water-to-water heat exchanger
* Two submersible water pumps
* Four water reservoirs (in our case, buckets)
* An immersion heater (hot reservoir)
* Ice and insulation (cold reservoir)
* Thermometers and a thermocouple
* Food dye for flow visualization

The hot reservoir temperature was controlled using the immersion heater, while the cold reservoir temperature was lowered using ice and insulation. Each reservoir was initially filled completely to allow sufficient runtime for near steady-state operation.

The four ports of the heat exchanger were configured to allow operation in either parallel flow or counterflow, with no mixing between the hot and cold streams. Temperatures were measured at all inlets and outlets once steady operation was reached.

There were several assumptions that we made in this process. The heat exchanger was modeled as a steady-flow control volume enclosing both fluid streams.<br/>

**Assumptions**: 
* Steady-state operation 
* Incompressible liquid water 
* Constant specific heat capacity, c<sub>p</sub>= 4.182 kJ/(kg*K) 
* Negligible kinetic and potential energy changes 
* No shaft work interaction 
* Equal mass flow rates for hot and cold streams 
* Heat exchange with ambient air at the exchanger surface

These assumptions are reasonable given the low flow velocities, small elevation changes, and the experimental setup.

---

## Governing Equations

<div style="display:grid; gap:1rem; margin-top:1rem;">

  <div style="background:#fafafa; border-left:4px solid #8b1e3f; padding:1rem 1.2rem; border-radius:10px;">
    <strong>Mass Balance</strong><br>
    <span style="font-size:1.05rem;">
      m˙<sub>h,i</sub> = m˙<sub>h,e</sub> = m˙<sub>c,i</sub> = m˙<sub>c,e</sub> = m˙
    </span>
    <div style="font-size:0.9rem; color:#555; margin-top:0.3rem;">
      Steady flow in each circuit. We also assumed equal flow rates across circuits.
    </div>
  </div>

  <div style="background:#fafafa; border-left:4px solid #8b1e3f; padding:1rem 1.2rem; border-radius:10px;">
    <strong>Energy Balance</strong><br>
    <span style="font-size:1.05rem;">
      Q˙<sub>in</sub> = m˙c<sub>p</sub>((T<sub>c,e</sub> − T<sub>c,i</sub>) + (T<sub>h,e</sub> − T<sub>h,i</sub>))
    </span>
    <div style="font-size:0.9rem; color:#555; margin-top:0.3rem;">
      Heat transfer is positive into the exchanger. We neglected work and changes in kinetic and potential energy.
    </div>
  </div>

  <div style="background:#fafafa; border-left:4px solid #8b1e3f; padding:1rem 1.2rem; border-radius:10px;">
    <strong>Entropy Balance</strong><br>
    <span style="font-size:1.05rem;">
      S˙<sub>gen</sub> = m˙(c<sub>p</sub>ln(T<sub>c,e</sub>/T<sub>c,i</sub>) + c<sub>p</sub>ln(T<sub>h,e</sub>/T<sub>h,i</sub>)) − Q˙<sub>in</sub>/T<sub>amb</sub>
    </span>
    <div style="font-size:0.9rem; color:#555; margin-top:0.3rem;">
      Accounts for irreversibilities and heat loss
    </div>
  </div>

</div>

The calculations corresponding to these equations are shown in the image below.

We considered changing and monitoring the effect of the operation of the exchanger in parallel flow vs counter flow.

---

## Data

<div class="comparison-grid">

  <div class="data-card">
    <img src="{{ '/assets/images/Parallel.png' | relative_url }}"
         alt="Parallel flow heat exchanger setup">

    <h3>Parallel Flow</h3>

    <p><strong>Parallel</strong>:</p>
    <ul>
      <li>We found the initial temperature of the water in the cold reservoir to be <strong>6 °C</strong> and the warm reservoir to be <strong>40 °C</strong>.</li>
      <li>The initial temperature of the exchanger was <strong>20.7 °C</strong>.</li>
      <li>During the process, the exchanger was at <strong>20 °C</strong>.</li>
      <li>The temperature of the water from the cold reservoir after going through the exchanger was <strong>20.5 °C</strong> and the water from the warm reservoir was <strong>23.8 °C</strong>.</li>
    </ul>
  </div>

  <div class="data-card">
    <img src="{{ '/assets/images/counterflow.png' | relative_url }}"
         alt="Counterflow heat exchanger setup">

    <h3>Counterflow</h3>

    <p><strong>Counter-flow</strong>:</p>
    <ul>
      <li>We found the initial temperature of the water in the cold reservoir to be <strong>5 °C</strong> and the warm reservoir to be <strong>40 °C</strong>.</li>
      <li>The initial temperature of the exchanger was <strong>20.8 °C</strong>.</li>
      <li>During the process, the exchanger was at <strong>18 °C</strong>.</li>
      <li>The temperature of the water from the cold reservoir after going through the exchanger was <strong>25.7 °C</strong> and the water from the warm reservoir was <strong>18.8 °C</strong>.</li>
    </ul>
  </div>

</div>

---

## Analysis and Calculations

<img src="{{ '/assets/images/work3.png' | relative_url }}"
     alt="Written heat exchanger analysis and calculations"
     class="feature-image">

<p class="caption">
Written calculations using mass, energy, and entropy balances.
</p>

### Why the outlet temperatures crossed

In counterflow, the cold water left at **25.7 °C** and the hot water left at **18.8 °C**. Those outlets sit at opposite ends. At one end, the incoming 40 °C water heated the outgoing 25.7 °C stream. At the other end, the outgoing 18.8 °C water was still warmer than the incoming 5 °C stream. Heat flowed from hot to cold at both ends.

### What the energy balance tells us

With equal water flow rates and constant specific heat, we can compare temperature changes directly. In parallel flow the hot stream cooled by 16.2 °C while the cold stream gained 14.5 °C, a difference of **1.7 °C**. In counterflow that difference fell to **0.5 °C** (21.2 °C versus 20.7 °C).

Those gaps are consistent with heat loss under our assumptions. To separate ambient losses from flow mismatch and sensor uncertainty, I would measure each mass flow rate independently and repeat both runs at matched inlet temperatures. For an application that needs a higher cold outlet temperature, I would start with counterflow based on these tests.
