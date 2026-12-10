---
layout: project
title: MAE 3270 - Indicating Torque Wrench Design
description: Design, material selection, CAD modeling, and finite element analysis of a 600 in-lbf horizontally indicating torque wrench.
image: /assets/images/mae3270/torque-wrench-final-cad.png
wide: true
---

## Intro

As a part of MAE 3270 - Mechanical Property and Selection of Engineering Materials, I designed and analyzed a non-ratcheting, 3/8-inch drive horizontally indicating torque wrench rated for **600 in-lbf**.

The purpose of this project was to combine material selection, hand calculations, CAD, fracture mechanics, fatigue analysis, and finite element analysis into one complete design process.

The wrench uses elastic deformation of the handle to indicate the applied torque. Because of this, the design had to be flexible enough to provide a measurable deflection while still being strong enough to avoid yielding, fracture, and fatigue failure.

The main design requirements were:

| Requirement | Target |
| --- | ---: |
| Rated torque | 600 in-lbf |
| Minimum load-point deflection | 1.00 in |
| Static strength safety factor, X0 | ≥ 2.0 |
| Fracture safety factor, XK | ≥ 2.0 |
| Fatigue stress safety factor, XS | ≥ 1.5 |
| Fatigue loading | Fully reversed ±600 in-lbf |
| Required fatigue life | 10^5 cycles |
| Assumed crack depth | 0.04 in |
| Drive size | 3/8 in |

---

## Baseline Design

Before developing my own design, I analyzed the provided baseline torque wrench using both hand calculations and ANSYS.

The baseline design used **M42 tool steel** with a load distance of **16 in**.

### Baseline Hand Calculations

The provided hand-calculation results for the baseline design were:

| Result | Hand Calculation |
| --- | ---: |
| Maximum normal stress | **35.56 ksi** |
| Load-point deflection | **0.421 in** |
| Static strength safety factor | 10.4 |
| Fracture safety factor | 1.06 |
| Fatigue safety factor | 4.22 |
| Weight | 1.04 lb |
| Material cost | $6.26 |

The baseline design failed two major design requirements.

The load-point deflection of **0.421 in** was below the required 1.00 in, and the fracture safety factor of **1.06** was below the required value of 2.0.

### Baseline FEM Analysis

The baseline CAD geometry was imported into ANSYS Mechanical and analyzed using a Static Structural model.

For a rated torque of 600 in-lbf and a load distance of 16 in, the equivalent lateral force was:

**F = T / L**

**F = 600 / 16**

**F = 37.5 lbf**

The initial ANSYS mesh used:

| Mesh Setting | Value |
| --- | ---: |
| General element size | 0.25 in |
| Drive-region element size | 0.06 in |
| Mesh method | MultiZone |
| Nodes | 5,656 |
| Elements | 980 |

The initial FEM results were:

| Result | Initial FEM |
| --- | ---: |
| Maximum normal stress | **63.09 ksi** |
| Load-point deflection | **0.57334 in** |

The mesh was then refined by reducing the general element size to 0.125 in and the drive-region element size to 0.03 in.

The refined model contained:

| Refined Mesh | Value |
| --- | ---: |
| Nodes | 30,414 |
| Elements | 6,070 |
| Maximum normal stress | **85.73 ksi** |
| Load-point deflection | **0.57374 in** |

The displacement changed by only about **0.07%**, showing that the displacement was essentially mesh converged.

The local maximum stress increased significantly as the mesh was refined. This showed that the stress concentration around the square drive was much more sensitive to the local mesh than the overall displacement.

<figure style="text-align: center; margin: 30px auto;">
  <img src="{{ '/assets/images/mae3270/baseline-stress.png' | relative_url }}"
       alt="Baseline torque wrench ANSYS normal stress contour"
       style="width: 100%; max-width: 900px; height: auto;">
  <figcaption>
    Baseline ANSYS normal-stress contour showing the stress concentration around the drive.
  </figcaption>
</figure>

### Comparison of Baseline Hand and FEM Stress

The hand calculation predicted a maximum normal stress of **35.56 ksi**, while the original FEM model predicted **63.09 ksi**.

The FEM result was therefore approximately:

**(63.09 - 35.56) / 35.56 × 100 = 77.4% higher**

The main reason for this difference is that the hand calculation treats the wrench as an ideal beam and predicts the nominal bending stress.

The ANSYS model includes the actual three-dimensional head and square-drive geometry. Because of this, ANSYS is able to capture local stress concentrations around the drive that are not included in the simple beam model.

The refined FEM model produced an even higher local peak stress of **85.73 ksi**, showing that the exact local maximum was also strongly influenced by mesh refinement.

### Comparison of Baseline Hand and FEM Displacement

The hand-calculated load-point displacement was:

**0.421 in**

The refined FEM displacement was:

**0.57374 in**

The FEM displacement was approximately:

**(0.57374 - 0.421) / 0.421 × 100 = 36.3% higher**

The hand calculation assumes an ideal uniform cantilever beam and a perfectly rigid support.

The FEM model includes the actual three-dimensional geometry of the wrench head and drive, including additional local compliance. This causes the FEM model to behave somewhat more flexibly than the ideal beam model.

Unlike the local maximum stress, the FEM displacement changed by almost nothing during mesh refinement, giving much more confidence in the displacement result.

---

## Final Torque Wrench Design

After analyzing the baseline wrench, I iterated the material, handle dimensions, wrench-head geometry, drive geometry, and fillets.

The FEM results showed that the highest stresses occurred around the drive-to-head transition rather than in the long uniform section of the handle.

Because of this, much of the final design process focused on reducing the local stress concentration around the drive while maintaining enough flexibility to obtain at least 1 in of deflection.

The final design used **7075-T6 aluminum** and a **29 in drive-to-load distance**.

---

## Final CAD Model

The final model was created in Autodesk Fusion.

The design consists of a long rectangular handle, a widened section around the wrench head, an enlarged drive boss, and smooth fillets around the drive.

Earlier versions of the model used separate bodies around the drive. These were eventually combined into a single continuous solid so that the load could transfer smoothly through the head without artificial bonded interfaces in the highest-stress region.

The final design dimensions include:

| Dimension | Final Value |
| --- | ---: |
| Drive-to-load distance, L | **29.0 in** |
| Handle thickness | **0.50 in** |
| Square drive | **0.375 × 0.375 in** |
| Upper drive height | **0.40 in** |
| Drive-root fillet | **approximately 0.15 in** |

<!-- Replace the image below with your actual final CAD image -->

<figure style="text-align: center; margin: 30px auto;">
  <img src="{{ '/assets/images/mae3270/torque-wrench-final-cad.png' | relative_url }}"
       alt="Final torque wrench CAD model"
       style="width: 100%; max-width: 950px; height: auto;">
  <figcaption>
    Final torque wrench CAD model created in Autodesk Fusion.
  </figcaption>
</figure>

<!-- Dimensioned CAD image -->

<figure style="text-align: center; margin: 30px auto;">
  <img src="{{ '/assets/images/mae3270/torque-wrench-dimensions.png' | relative_url }}"
       alt="Dimensioned final torque wrench CAD model"
       style="width: 100%; max-width: 950px; height: auto;">
  <figcaption>
    Final CAD geometry showing the major dimensions used in the design.
  </figcaption>
</figure>

<!-- Close-up of drive and fillets -->

<figure style="text-align: center; margin: 30px auto;">
  <img src="{{ '/assets/images/mae3270/drive-fillet-closeup.png' | relative_url }}"
       alt="Close-up of the drive and fillet geometry"
       style="width: 100%; max-width: 700px; height: auto;">
  <figcaption>
    Close-up of the drive, boss, and fillet geometry used to reduce local stress concentrations.
  </figcaption>
</figure>

---

## Material Selection

The final material selected for the wrench was **7075-T6 aluminum**.

7075-T6 provides a strong combination of high yield strength, good fatigue performance, good fracture toughness, low density, and good machinability.

Its relatively low elastic modulus compared with steel is also useful for this design because the wrench needs to deflect enough for the applied torque to be easily indicated.

The material properties obtained from Granta were:

| Property | 7075-T6 |
| --- | ---: |
| Young's modulus at 73.4°F | **10.6 Msi** |
| Poisson's ratio | **0.325 - 0.335** |
| Yield strength at 73.4°F | **72.3 ksi** |
| Fracture toughness | **24.2 - 24.4 ksi√in** |
| Fatigue strength at 10^5 cycles, R = -1 | **30 - 36.6 ksi** |
| Representative fatigue strength used | **33.3 ksi** |
| Fatigue strength at 10^7 cycles | **22 - 24.4 ksi** |
| Density | **0.100 - 0.102 lb/in^3** |
| Price | **$2.57 - $2.87/lb** |
| Machining speed | **250 sfm** |
| Fresh-water durability | **Excellent** |
| Salt-water durability | **Acceptable** |
| Recyclable | **Yes** |
| Recycled fraction in current supply | **34%** |
| Weldability | **Poor** |

7075-T6 is a good material for this application because its high strength allows the wrench to remain lightweight while still providing enough flexibility for torque indication.

One limitation is that the material has poor weldability and can be susceptible to stress-corrosion cracking. Because of this, the wrench would preferably be machined rather than welded.

---

## Final FEM Setup

The final Fusion model was imported into ANSYS Mechanical and analyzed using a Static Structural model.

The final drive-to-load distance was:

**L = 29 in**

The lateral force corresponding to a torque of 600 in-lbf was:

**F = T / L**

**F = 600 / 29**

**F = 20.69 lbf**

The force was applied at the far end of the wrench in the lateral X direction.

The flat top face of the 3/8-inch drive was given a Fixed Support boundary condition to represent the socket constraining the drive.

The handle was primarily aligned with the ANSYS Z axis.

Because of this:

- **X-directional deformation** was used to measure the load-point displacement.
- **Z-normal stress** was used to evaluate the longitudinal bending stress.

<!-- Boundary condition screenshot -->

<figure style="text-align: center; margin: 30px auto;">
  <img src="{{ '/assets/images/mae3270/final-boundary-conditions.png' | relative_url }}"
       alt="ANSYS loading and boundary conditions"
       style="width: 100%; max-width: 950px; height: auto;">
  <figcaption>
    Final ANSYS loading and boundary conditions. The drive is constrained while a 20.69-lbf lateral force is applied at the end of the handle.
  </figcaption>
</figure>

---

## Mesh Refinement

Mesh refinement was especially important around the drive because this was the location of the highest stress.

Earlier models showed that the load-point displacement converged relatively quickly, while the local maximum stress around the drive required a much finer mesh.

Local face sizing was therefore applied around the drive and fillet geometry.

One of the final refinement studies reduced the local element size from approximately **0.015 in to 0.0075 in**.

The peak normal stress changed from approximately:

**27.49 ksi to 27.57 ksi**

This is a difference of only about:

**0.3%**

which indicated that the local stress result was essentially mesh converged.

<!-- Mesh image -->

<figure style="text-align: center; margin: 30px auto;">
  <img src="{{ '/assets/images/mae3270/final-mesh.png' | relative_url }}"
       alt="Final refined ANSYS mesh"
       style="width: 100%; max-width: 850px; height: auto;">
  <figcaption>
    Refined mesh around the drive and fillet region where the highest stresses occurred.
  </figcaption>
</figure>

---

## Final FEM Results

The final ANSYS model using 7075-T6 aluminum produced the following results:

| FEM Result | Final Value |
| --- | ---: |
| Maximum X-direction deflection | **1.3437 in** |
| Maximum tensile Z-normal stress | **+19.049 ksi** |
| Maximum compressive Z-normal stress | **-21.057 ksi** |
| Governing absolute normal stress | **21.057 ksi** |

The minimum required deflection was:

**1.00 in**

The final model produced:

**1.3437 in**

which is approximately:

**34.4% greater than the minimum required deflection**

This provides enough deformation for the wrench to function as an indicating torque wrench.

<!-- Final deformation screenshot -->

<figure style="text-align: center; margin: 30px auto;">
  <img src="{{ '/assets/images/mae3270/final-deflection.png' | relative_url }}"
       alt="Final ANSYS X-directional deformation"
       style="width: 100%; max-width: 950px; height: auto;">
  <figcaption>
    Final X-directional deformation. Maximum load-point displacement is 1.3437 in.
  </figcaption>
</figure>

<!-- Final stress screenshot -->

<figure style="text-align: center; margin: 30px auto;">
  <img src="{{ '/assets/images/mae3270/final-normal-stress.png' | relative_url }}"
       alt="Final ANSYS normal stress result"
       style="width: 100%; max-width: 950px; height: auto;">
  <figcaption>
    Final Z-normal stress contour. The governing absolute normal stress is 21.057 ksi near the drive.
  </figcaption>
</figure>

---

## Static Strength

7075-T6 is a ductile material, so yielding was used as the static failure criterion.

The room-temperature yield strength was:

**σy = 72.3 ksi**

The governing FEM normal stress was:

**σmax = 21.057 ksi**

The static safety factor is therefore:

**X0 = σy / σmax**

**X0 = 72.3 / 21.057**

**X0 = 3.43**

The required static safety factor was:

**X0 ≥ 2.0**

Therefore:

**X0 = 3.43 → PASS**

---

## Fracture

The assumed crack depth was:

**a = 0.04 in**

The mode-I stress intensity factor was calculated using:

**KI = Yσ√(πa)**

where:

**Y = 1.12**

**σ = 21.057 ksi**

**a = 0.04 in**

Therefore:

**KI = 1.12(21.057)√(π × 0.04)**

**KI = 8.36 ksi√in**

Using the lower end of the Granta fracture-toughness range:

**KIC = 24.2 ksi√in**

the fracture safety factor is:

**XK = KIC / KI**

**XK = 24.2 / 8.36**

**XK = 2.89**

The required fracture safety factor was:

**XK ≥ 2.0**

Therefore:

**XK = 2.89 → PASS**

---

## Fatigue

The wrench is required to withstand fully reversed loading of:

**T = ±600 in-lbf**

for:

**10^5 cycles**

with a stress ratio of:

**R = -1**

Granta gives the 7075-T6 fatigue-strength model at 10^5 cycles as approximately:

**30 - 36.6 ksi**

Because the database gives a range rather than one exact value, I used the midpoint of the range as the representative fatigue strength:

**Sfatigue = (30 + 36.6) / 2**

**Sfatigue = 33.3 ksi**

For fully reversed loading, the maximum FEM stress was treated as the alternating stress amplitude.

The fatigue safety factor is therefore:

**XS = Sfatigue / σa**

**XS = 33.3 / 21.057**

**XS = 1.58**

The required fatigue safety factor was:

**XS ≥ 1.5**

Therefore:

**XS = 1.58 → PASS**

Because Granta reports the fatigue property as a range, using the lower bound of 30 ksi would produce a more conservative safety factor of approximately 1.42.

The representative midpoint value was used for the final design calculation.

---

## Final Requirement Summary

| Requirement | Final Result | Required | Status |
| --- | ---: | ---: | --- |
| Deflection | **1.3437 in** | ≥ 1.00 in | **PASS** |
| Static safety factor, X0 | **3.43** | ≥ 2.0 | **PASS** |
| Fracture safety factor, XK | **2.89** | ≥ 2.0 | **PASS** |
| Fatigue safety factor, XS | **1.58** | ≥ 1.5 | **PASS** |

---

## Weight, Cost, and Environmental Considerations

The density of 7075-T6 aluminum from Granta is approximately:

**0.100 - 0.102 lb/in^3**

The final wrench weight was estimated to be approximately:

**1.17 lb**

Granta reports a 7075-T6 raw-material price of:

**$2.57 - $2.87/lb**

Using the midpoint of this range:

**Average price = $2.72/lb**

The estimated material cost is:

**Material cost = 1.17 lb × $2.72/lb**

**Material cost ≈ $3.18**

The approximate possible cost range is:

**$3.01 - $3.36**

This represents only raw-material cost.

A real manufactured wrench would also include costs for machining, tooling, labor, inspection, finishing, material waste, packaging, and overhead.

| Consideration | Final Design |
| --- | --- |
| Estimated weight | **1.17 lb** |
| Material price | **$2.57 - $2.87/lb** |
| Estimated raw-material cost | **$3.18** |
| Recyclable | **Yes** |
| Recycled fraction in current supply | **34%** |
| Fresh-water corrosion resistance | **Excellent** |
| Salt-water corrosion resistance | **Acceptable** |
| Machining speed | **250 sfm** |
| Weldability | **Poor** |

Overall, 7075-T6 provides a good combination of low weight, high strength, machinability, recyclability, and corrosion resistance for this application.

---

## Design Iteration

The final design changed significantly from the initial hand-calculation model.

The hand calculations were useful for selecting an initial material and determining reasonable dimensions, but ANSYS showed that the critical stresses were not located in the long uniform section of the handle.

Instead, the highest stresses occurred around the square drive and the transition between the drive and wrench head.

Several changes were made throughout the design process:

1. The wrench head was widened around the drive.
2. A larger drive boss was added to distribute load into the wrench head.
3. The separate drive and wrench bodies were combined into one continuous solid.
4. Fillets were added around the drive and boss to reduce stress concentrations.
5. The drive-root fillets were increased as the design was refined.
6. The ANSYS mesh was progressively refined around the critical drive region.
7. The load distance was increased to **29 in**.
8. The final material was changed to **7075-T6 aluminum**.

One of the most important lessons from the FEM iterations was that simply increasing the dimensions of the long handle did not necessarily reduce the maximum stress.

Once the nominal bending stress became low enough, the design became controlled by the three-dimensional stress concentration around the drive.

---

## Reflection

### 1. What other environmental, economic, safety, or aesthetic factors would I consider in a design that I was going to manufacture and sell?

If this wrench were actually going to be manufactured and sold, there would be many more factors to consider beyond meeting the basic stress and deflection requirements.

From a safety standpoint, I would want to understand what happens if the wrench is overloaded, dropped, damaged, or used for significantly more than 10^5 cycles.

I would also consider grip comfort, sharp edges, surface finish, corrosion from sweat or chemicals, and whether the wrench remains accurately calibrated over time.

Economic factors would include machining time, tooling cost, tolerances, inspection, material waste, production volume, finishing, packaging, and assembly.

The appearance and ergonomics would also need more work before the design looked and felt like a professional commercial tool.

### 2. What additional information, knowledge, and skills would I need to fully design, cost, and manufacture this torque wrench?

I would need a deeper understanding of machining processes, manufacturing tolerances, heat treatment, surface finishing, fatigue testing, calibration, quality control, and design for manufacturing.

I would also need to design the actual indicator and scale that converts handle displacement into a readable torque value.

This would require additional consideration of accuracy, calibration, repeatability, and long-term dimensional stability.

For manufacturing cost, I would need actual quotes for material, machining, tooling, finishing, inspection, labor, and production quantities rather than only considering the raw-material cost.

### 3. Beyond Google searching and AI queries, and if my job depended on it, how would I acquire the required knowledge and skills?

I would use engineering handbooks, standards, material databases, textbooks, manufacturer documentation, and peer-reviewed technical papers.

I would also speak directly with experienced machinists, manufacturing engineers, materials engineers, test engineers, and engineers who have designed similar tools.

Most importantly, I would manufacture prototypes and perform physical static, fatigue, fracture, and calibration testing.

I could then compare the experimental results with my hand calculations and FEM predictions and use any differences to improve the design and analysis.

### 4. Why is lifelong learning essential for engineers, and how do I envision approaching continuous learning throughout my career?

This project showed that even a relatively simple-looking product involves many different areas of engineering.

Material selection, fatigue, fracture, CAD, FEM, manufacturing, cost, corrosion, and human factors all affect the final design.

Engineering tools, materials, manufacturing processes, and software will continue to change throughout my career.

Because of this, an engineer cannot rely only on what they learned in college.

I plan to continue learning through technical projects, working with more experienced engineers, reading technical literature, learning new software and analysis methods when necessary, and using each engineering project as an opportunity to learn something new.

---

## Final Takeaway

This project showed the importance of combining analytical calculations with numerical modeling.

The hand calculations provided a useful first estimate of the material and dimensions required for the wrench, but the FEM analysis revealed significant local stress concentrations around the drive that were not captured by simple beam theory.

Through repeated iterations of the CAD geometry, fillets, mesh, and material selection, I developed a final **7075-T6 aluminum torque wrench** that produced:

**1.3437 in of deflection at 600 in-lbf**

with a governing FEM normal stress of:

**21.057 ksi**

Using the selected material properties, the final design achieved:

**Static safety factor = 3.43**

**Fracture safety factor = 2.89**

**Fatigue safety factor = 1.58**

The project also demonstrated that FEM results cannot simply be accepted without checking the mesh, geometry, boundary conditions, and material assumptions.

These factors significantly affected the results throughout the design process and were an important part of developing the final wrench.