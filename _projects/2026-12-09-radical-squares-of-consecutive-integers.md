---
layout: page
title: Radical Squares of Consecutive Integers
date: 2026-12-09
category: Research
description: Cofactor structure, Pell orbits, and fixed-radical rigidity.
status: Working manuscript
permalink: /research/radical-squares-of-consecutive-integers/
pdf_file:
---

## Problem

This project studies the Diophantine equation
\\[
\operatorname{rad}(n)+\operatorname{rad}(n+1)=m^2,
\\]
where \\(\operatorname{rad}(n)\\) is the product of the distinct prime divisors of \\(n\\).

## Abstract

The manuscript studies solutions through two complementary parametrizations: one fixes the coprime cofactor pair, while the other fixes the coprime squarefree radical pair. It constructs explicit polynomial families, develops an exhaustive cofactor parametrization, and studies the fixed-radical progression using a determinant identity and an \\(S\\)-unit multiplicity bound.

The stated results include a lower bound of square-root order for the counting function, an unconditional upper bound of order \\(x^{2/3+\varepsilon}\\), a square-root upper bound in a restricted low-cofactor-radical range, and a prime-parameter construction giving a square-root-over-logarithm lower bound for the prime-square subproblem.

## Main quantitative results stated in the manuscript

Let \\(A(x)\\) count positive integers \\(n\le x\\) for which \\(\operatorname{rad}(n)+\operatorname{rad}(n+1)\\) is a square. The manuscript states
\\[
A(x)\ge 0.157458375507\sqrt{x}-O\!\left(\sqrt{\frac{x}{\log x}}\right),
\\]
and, for every \\(\varepsilon>0\\),
\\[
A(x)\ll_{\varepsilon}x^{2/3+\varepsilon}.
\\]
For fixed \\(0<\theta<1/4\\), the restricted low-cofactor-radical count satisfies a square-root upper bound. The prime-parameter construction gives
\\[
A_{\mathrm{pr}}(x)\gg \frac{\sqrt{x}}{\log x}.
\\]

The fixed-radical parametrization writes \\(a=\operatorname{rad}(n)\\), \\(b=\operatorname{rad}(n+1)\\), \\(s=n/a\\), and \\(t=(n+1)/b\\), giving \\(bt-as=1\\). The manuscript does not claim an unrestricted square-root upper bound or an asymptotic formula for \\(A(x)\\); these remain open in its conclusion.

The PDF records a finite consistency scan through \\(n\le500{,}000\\), described as a reproducibility check rather than part of a proof.

## Manuscript

{% if page.pdf_file %}[Download the complete manuscript (PDF)]({{ page.pdf_file | relative_url }}).{% else %}The full typeset manuscript PDF is not attached yet. It can be added through the website's document library.{% endif %}

**Classification:** Working manuscript. No journal, submission, or peer-review status is asserted here.
