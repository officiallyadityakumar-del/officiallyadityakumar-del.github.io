---
layout: page
permalink: /research/radical-squares-of-consecutive-integers/
title: Radical Squares of Consecutive Integers
date: 2026-11-22
status: Working manuscript
category: Research
description: >-
  A study of when the radicals of two consecutive integers sum to a perfect
  square.
abstract: >-
  I study positive integers n for which rad(n) + rad(n + 1) is a square, using
  two complementary parametrisations: one fixes the coprime cofactor pair, while
  the other fixes the squarefree radical pair.
progress_summary: >-
  The manuscript constructs explicit polynomial solution families and
  establishes a square-root-order lower bound together with an unconditional
  upper bound A(x) ≪ε x^(2/3+ε). It also gives sharper estimates in a restricted
  low-cofactor-radical range.
open_question: >-
  An unrestricted square-root upper bound and an asymptotic formula for A(x)
  remain open.
computation_note: >-
  The manuscript records a finite consistency scan through n ≤ 500,000. This is
  a reproducibility check, not a proof.
pdf_file: /assets/uploads/documents/the-heavy-tail-conjecture.pdf
---

<div class="research-brief">
  <p class="research-lede">{{ page.description | escape }}</p>

  <div class="research-meta">
    <span class="research-status">Working manuscript</span>
    <span>Updated {{ page.date | date: "%d %B %Y" }}</span>
  </div>

  <div class="research-equation">
    \(\operatorname{rad}(n)+\operatorname{rad}(n+1)=m^2\)
  </div>

  <h2>Overview</h2>
  <p>{{ page.abstract | escape }}</p>

  <h2>Progress</h2>
  <p>{{ page.progress_summary | escape }}</p>

  <h2>Open direction</h2>
  <p>{{ page.open_question | escape }}</p>

  <p class="research-computation">{{ page.computation_note | escape }}</p>

  <section class="research-manuscript">
    <div>
      <h2>Working manuscript</h2>
      <p>The full technical development, parametrisations, estimates, and proofs are in the manuscript.</p>
    </div>
    <a class="research-pdf-button" href="{{ page.pdf_file | relative_url }}" target="_blank" rel="noopener noreferrer">
      Read manuscript PDF <span aria-hidden="true">↗</span>
    </a>
  </section>
</div>
