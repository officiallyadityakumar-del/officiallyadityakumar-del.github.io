---
title: The π-Tango Conjecture
date: 2026-12-10 00:00:00 +0530
description: The definition and statement of the π-Tango Conjecture.
categories:
  - Number Theory
tags:
  - π-Tango
  - Conjectures
---

# The π-Tango Conjecture

Let \\(\\pi(n)\\) denote the number of primes less than or equal to the positive integer \\(n\\). Define the map \\(T:\\mathbb{N}\\to\\mathbb{N}\\) by

\\[
T(n)=
\\begin{cases}
\\dfrac{n}{2}, & n \\text{ is even},\\\\[5pt]
n+\\pi(n), & n \\text{ is odd}.
\\end{cases}
\\]

The conjecture states that every positive integer, under repeated application of \\(T\\), eventually enters one of exactly four periodic orbits:

\\[
C_1=(1),
\\]

\\[
C_2=(9,13,19,27,36,18),
\\]

\\[
C_3=(55,71,91,115,145,179,220,110),
\\]

\\[
C_4=(79,101,127,158).
\\]

Equivalently, for every \\(n\\in\\mathbb{N}\\), there exists an integer \\(k\\geq 0\\) such that

\\[
T^k(n)\\in C_1\\cup C_2\\cup C_3\\cup C_4.
\\]

The conjecture also asserts that no other periodic orbits exist.

**The π-Tango Conjecture is open. Neither the assertion that every orbit enters one of these four cycles nor the claim that no other cycles exist has been proved.**
