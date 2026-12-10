# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alkan’s first-occurrence conjecture for powers of two in OEIS A335901

## Original statement

    Let $a$ be the self-referential doubling sequence A335901, whose positive-index terms are given by $a(1)=1$ and
    $$
    a(n)=2a\left(\left\lfloor\frac{n-1}{a(n-1)}\right\rfloor\right)
    \qquad(n\ge2).
    $$
    Use $a(0)=1$ to define the recurrence on all natural-number indices. Write $T$ for A117261 with
    $$
    T(0)=1,\qquad T(r+1)=2^rT(r)+1\quad(r\ge0).
    $$
    
    The conjecture asserts that for every integer $r\ge0$, the first positive index $k$ for which $a(k)=2^r$ is $T(r)$. Equivalently,
    $$
    a(T(r))=2^r,\qquad
    \forall k\ge1,\quad a(k)=2^r\ \Longrightarrow\ T(r)\le k.
    $$

## Source or original work

    Altug Alkan, The On-Line Encyclopedia of Integer Sequences, entry A335901 (entry dated 29 June 2020), bibkey alkan2020a335901. COMMENTS (%C), “Least k such that a(k) = 2^n are 1, 2, 5, 21, 169, 2705, ... (Conjecture: This sequence is A117261).” The sequence is defined in NAME (%N), with positive indexing in OFFSET (%O).

## Definitions and assumptions

    All sequence values and indices are natural numbers.
