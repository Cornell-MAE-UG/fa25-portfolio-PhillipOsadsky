---
layout: project
title: Actuator Lift Design
description: I modeled the geometry of a pin-connected lift and sized a carbon-fiber tube for a 28 mm deflection limit.
image: /assets/images/Deflection.png
order: 3
---

<div class="case-lead">
  <div class="case-tag">Statics · Beam sizing</div>
  <p>I designed a lift to fit a 1.50 m × 0.50 m envelope. The rigid mechanism gave me the motion I wanted, but my first beam estimate left just <strong>0.2 mm</strong> between predicted tip deflection and the design limit.</p>
</div>

## How much can the mechanism lift?

I sketched a 1.40 m bar with three pin connections, two at ground level. I used moment equilibrium about the pivot to relate actuator thrust to the load at the tip. As the bar rotates, the angle between the actuator and the bar changes. That changes the moment arm even if the actuator delivers the same thrust.

I checked actuator length at both ends of travel against the catalog stroke. My initial sketch uses the catalog thrust limit and gives an estimated 105 kN tip load at the sketched position. That estimate applies to the ideal rigid linkage at one angle.

## How stiff does the bar need to be?

I then modeled the bar as a flexible beam. For a 1.40 m length, the 2% deflection limit is **28 mm**. I chose a hollow carbon-fiber reinforced polymer tube to put material farther from the neutral axis.

| Preliminary sizing | Value |
| --- | --- |
| Outside diameter and wall | 103 mm · 2 mm |
| Assumed longitudinal modulus | 70 GPa |
| Second moment of area | ≈ 8.0 × 10⁻⁷ m⁴ |
| Estimated mass | ≈ 1.4 kg |
| Original tip deflection estimate | 27.8 mm |

<div class="case-pair">
  <figure class="case-figure">
    <a href="{{ '/assets/images/Adobe%20Scan%20Oct%2010,%202025.png' | relative_url }}"><img src="{{ '/assets/images/Adobe%20Scan%20Oct%2010,%202025.png' | relative_url }}" alt="Lift sketch, actuator stroke calculation and moment balance"></a>
    <figcaption>Rigid linkage geometry and actuator selection.</figcaption>
  </figure>
  <figure class="case-figure">
    <a href="{{ '/assets/images/Deflection.png' | relative_url }}"><img src="{{ '/assets/images/Deflection.png' | relative_url }}" alt="Beam deflection calculation and load locations"></a>
    <figcaption>Beam sizing with the actuator attached 0.60 m from the root.</figcaption>
  </figure>
</div>

### What I would verify next

My beam calculation needs a consistent load case. The original write-up used 2,240 N downward at the tip and 105 N upward at the actuator, while the handwritten deflection sheet labels F as 105 kN. I would resolve the force labels and units, project both forces perpendicular to the bar at the same angle and check the support conditions before relying on the 27.8 mm estimate. The lift capacity remains unverified.
