---
title: The π-Tango Conjecture
date: 2026-12-10 00:00:00 +0530
description: >-
  A simple Collatz-inspired iteration governed by the prime-counting function. A
  few unexpected periodic orbits, some interesting arithmetic, and one question:
  does every positive integer eventually settle into one of them?
categories:
  - Number Theory
  - Discrete Mathematics
  - Mathematical conjectures
  - Integer Sequences
tags:
  - π-Tango
  - Collatz-type Problems
  - Prime-Counting Function
  - Periodic Orbits
  - Integer Dynamics
  - Open Problems
---

# The π-Tango Conjecture

I've been playing around with a Collatz-type integer iteration, but instead of using a fixed multiplier, I wanted to use something related to the distribution of prime numbers.

The basic idea was quite simple. What if the next value of an integer depended on how many primes existed below it?

This led me to the following function.

## The definition

Let \\(\pi(n)\\) denote the number of primes less than or equal to (n).

For example,

\\[
\\pi(10)=4,\\qquad \\pi(20)=8.  
\\]

Define

\\[
\\boxed{  
T(n)=  
\\begin{cases}  
\\dfrac n2,&amp;n\\text{ is even},\\\[6pt\]  
n+\\pi(n),&amp;n\\text{ is odd}.  
\\end{cases}  
}  
\\]

So the rule is just this: divide even numbers by two, and for odd numbers add the number of primes up to that integer. Then repeat.

I wanted to see what kind of sequences this would produce.

## A few examples

Starting with 9, we get

\\[
\\begin{aligned}  
9&amp;\\to13\\to19\\to27\\  
&amp;\\to36\\to18\\to9.  
\\end{aligned}  
\\]

For reference, the prime-counting values involved are

\\[
\\pi(9)=4,\\quad  
\\pi(13)=6,\\quad  
\\pi(19)=8,\\quad  
\\pi(27)=9.  
\\]

We eventually return to 9, so the sequence repeats. This gives a cycle of length six:

\\[
\\boxed{9\\to13\\to19\\to27\\to36\\to18\\to9.}  
\\]

I also found the following cycles:

\\[
\\boxed{  
55\\to71\\to91\\to115\\to145  
\\to179\\to220\\to110\\to55  
}  
\\]

and

\\[
\\boxed{79\\to101\\to127\\to158\\to79.}  
\\]

There is also the fixed point

\\[
1\\to1.  
\\]

These are four periodic orbits that can be verified directly from the definition.

## The conjecture

This led me to formulate what I'm calling the **π-Tango Conjecture**.

Every positive integer, under repeated application of \\(T\\), eventually enters one of exactly four periodic orbits:

\\[
C\_1=(1),  
\\]

\\[
C\_2=(9,13,19,27,36,18),  
\\]

\\[
C\_3=(55,71,91,115,145,179,220,110),  
\\]

\\[
C\_4=(79,101,127,158).  
\\]

In other words, for every positive integer \\(n\\), there should exist some \\(k\\geq0\\) such that

\\[
\\boxed{  
T^k(n)\\in C\_1\\cup C\_2\\cup C\_3\\cup C\_4.  
}  
\\]

This is the actual claim, and it is considerably stronger than simply saying that the sequences eventually become periodic. It also asserts that no other periodic orbits exist.

Neither part has been proved.

## What makes this interesting?

The first thing worth looking at is the parity of the prime-counting function.

For odd \\(n\\),

\\[
T(n)=n+\\pi(n),  
\\]

so modulo two,

\\[
T(n)\\equiv1+\\pi(n)\\pmod2.  
\\]

This means that the parity of \\(\pi(n)\\) determines whether the next integer is odd or even.

If \\(\pi(n)\\) is even, we get another odd integer and apply the prime-counting operation again.

If \\(\pi(n)\\) is odd, the next integer is even, and we start dividing by two.

This is important because the behaviour of the sequence depends not only on the size of \\(\pi(n)\\), but also on its exact parity.

We know from the Prime Number Theorem that

\\[
\\pi(n)\\sim\\frac{n}{\\log n}.  
\\]

This gives us an asymptotic estimate for the size of the increment. However, it doesn't tell us the parity of (\\pi(n)) at the particular integers visited by an orbit.

That seems to be one of the main difficulties.

## Some questions

There are a few things I'd like to understand before making any stronger claims about this system.

**1. Are these the only periodic orbits?**

We have four explicitly verified cycles, but there is no argument yet ruling out additional ones.

**2. Are all orbits bounded?**

Can we show that, for every positive integer \\(n\\),

\\[
\\sup\_{k\\geq0}T^k(n)&lt;\\infty?  
\\]

If every orbit is bounded, eventual periodicity follows because the sequence consists of integers and therefore can only visit finitely many values.

**3. Can an orbit escape to infinity?**

Is there an integer (n\_0) for which

\\[
\\sup\_{k\\geq0}T^k(n\_0)=\\infty?  
\\]

A single example would disprove the conjecture.

**4. Can we say anything useful about the parity of \\(\pi(n)\\) along an orbit?**

I suspect this is one of the more useful directions to investigate. The exact parity of the prime-counting function determines the structure of the iteration, so understanding its behaviour along successive iterates might give us some restrictions on possible trajectories.

## Where I am with this

At this stage, I have a definition, four explicitly verified periodic orbits, and a conjecture about the eventual behaviour of all positive integers.

I don't have a proof, and the fact that these four cycles exist does not establish that they are the only ones.

I also don't think simply extending numerical computations indefinitely is going to answer the mathematical question. Computation can help us find patterns, test ideas and look for counterexamples, but eventually we need an argument that works for arbitrary positive integers.

For now, the main question is whether every orbit really does end up in one of these four cycles.

That's what I'd like to investigate.
