---
layout: project
title: Inside a Honda String Trimmer
description: I removed the flywheel from a Honda HHT25 and helped explain how the engine moves cooling air and draws fuel into the carburetor.
image: /assets/images/flywheel-bench-full.svg
imagealt: Phillip working on the engine at the teardown bench
wide: true
---

<div class="case-lead case-pair">
  <div>
    <div class="case-tag">MAE 3230 · Fluid mechanics</div>
    <p>I removed the flywheel from a Honda HHT25 string trimmer. The detail that caught my attention was the row of fins. The same part that smooths out engine speed also drives cooling air over the engine.</p>
    <p>Gabriel Anagnoson and I worked on the general analysis, wrote the script and put together the team video.</p>
    <nav class="case-links" aria-label="Project sections"><a href="#teardown">Watch the teardown ↓</a><a href="#airflow">Explore the airflow ↓</a></nav>
  </div>
  <img src="{{ '/assets/images/flywheel-bench-full.svg' | relative_url }}" width="550" height="825" alt="Working on the flywheel assembly at the lab bench">
</div>

<h2 id="teardown">Removing the flywheel</h2>

<div class="case-pair">
  <video class="case-film" style="max-width:310px;margin:auto;aspect-ratio:9/16" id="stripdown" controls playsinline preload="metadata" width="360" height="640" aria-label="Team teardown of the Honda string trimmer">
    <source src="{{ '/assets/FMD%20Teardown%20Video.mp4' | relative_url }}#t=0.5" type="video/mp4">
  </video>
  <div>
    <figure class="case-figure">
      <img loading="lazy" src="{{ '/assets/images/flywheel-detail-full.svg' | relative_url }}" width="510" height="450" alt="Close view of my gloved hands holding the engine and working a screwdriver">
      <figcaption>My part of the teardown, working on the flywheel assembly after the team separated the main components.</figcaption>
    </figure>
    <div class="case-links"><button type="button" data-film="stripdown" data-time="65">▶ 1:05 · Flywheel</button><button type="button" data-film="stripdown" data-time="85">▶ 1:25 · Carburetor</button></div>
  </div>
</div>

<h2 id="airflow">Two ways to move air</h2>

**Flywheel cooling.** The spinning fins act like a centrifugal fan. Air enters near the center, picks up speed as the blades turn and exits toward the rim. The housing guides that air across the engine. Blade tip speed gives us a useful reference, but estimating actual cooling flow would also require the resistance of the passages around the engine.

**Carburetor.** Here the passage narrows. Air speeds up through the throat and static pressure drops, helping draw fuel into the airstream. Our team estimated the effect using a 25 cm³ four-stroke engine at 7,000 rpm and 80% volumetric efficiency.

| Team model | Estimate |
| --- | --- |
| Inlet → throat diameter | 12 mm → 9 mm |
| Flow area remaining | (9/12)² = 56.25% |
| Air speed at inlet → throat | 10.3 → 18.3 m/s |
| Ideal static pressure drop | About 141 Pa |

The narrow section has **44% less area**, so continuity predicts **78% higher air speed** at the same volumetric flow. The pressure estimate uses Bernoulli’s equation with an air density of 1.225 kg/m³. We used approximate replacement-carburetor dimensions. Measuring the throat and pressure difference on the actual unit would be the next check.

<video class="case-film" id="analysis-film" controls playsinline preload="metadata" width="1920" height="1080" aria-label="Team analysis of flywheel cooling and carburetor flow">
  <source src="{{ '/assets/Team%20BOMB,%20weedwacker%20Fluid%20Mechanical%20Dissection.mp4' | relative_url }}#t=0.5" type="video/mp4">
</video>
<div class="case-links"><button type="button" data-film="analysis-film" data-time="39">▶ 0:39 · Cooling</button><button type="button" data-film="analysis-film" data-time="117">▶ 1:57 · Venturi</button><button type="button" data-film="analysis-film" data-time="255">▶ 4:15 · Calculations</button></div>

### Team contributions

Ari Ben-Zvi separated the main assembly, Aaron Grgurovic removed the clutch and I removed the flywheel. Findley Hartzell and Gabriel Anagnoson disassembled the starter and remaining components. Aaron, Ari and Findley performed the flywheel and carburetor calculations. Gabriel and I connected those results to the teardown in our script and video.

<script>
document.querySelectorAll('[data-film]').forEach(button => {
  button.addEventListener('click', () => {
    const film = document.getElementById(button.dataset.film);
    document.querySelectorAll('video').forEach(other => { if (other !== film) other.pause(); });
    film.currentTime = Number(button.dataset.time);
    film.scrollIntoView({block:'center'});
    film.play().catch(() => film.focus());
  });
});
</script>
