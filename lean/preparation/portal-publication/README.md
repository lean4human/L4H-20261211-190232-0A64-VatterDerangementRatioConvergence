# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vatter’s question on convergence of derangement proportions

## Original statement

    For a permutation class $C$, let $C_n$ be its set of permutations of length $n$ and $C_n^\circ$ the subset of derangements. Does the ratio
    $$r_C(n)=\frac{|C_n^\circ|}{|C_n|}$$
    converge as $n\to\infty$ for every permutation class $C$?

## Source or original work

    Vincent Vatter, An Assortment of Problems in Permutation Patterns: Unimodality, Equivalence, Derangements, and Sorting. arXiv version two, Section Four, Question Four point Three, page sixteen.

## Definitions and assumptions

    A permutation class is closed under taking patterns, that is, taking subsequences and replacing their entries by their relative ranks. A derangement has no fixed points. The quotient is taken in $\mathbb R$. The Lean target uses the convention $r_C(n)=0$ when $C_n$ is empty. Every infinite class has a member at each length. Under this convention the ratio sequence of a finite class is eventually zero.
