# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős–Surányi Problem 709 on an improved lower bound for matching distinct multiples in integer intervals

## Original statement

    Prove that for every $\varepsilon>0$ there exists an integer $N\ge 3$ such that for every integer $n\ge N$,
    $$\exp\!\left(\left(\frac{\log 2}{2}-\varepsilon\right)\frac{\log n}{\log\log n}\right)\le f(n).$$
    All logarithms are natural.

## Source or original work

    Paul Erdős and János Surányi posed Problem 709 in Matematikai Lapok in 1959, Section 10. Erdős asked to improve the bounds in Hardy-Ramanujan Journal in 1992, Section 1, just after equation (2). Theorem 1.3 of Chen and Korsky’s 2026 preprint supplies the lower estimate for consecutive divisors. Korsky states the resulting bound for Problem 709 in post 9031.

## Definitions and assumptions

    For an integer $n\ge 1$, let $A$ range over all sets of $n$ distinct integers from $\{2,3,\ldots\}$ and put $M=\max A$. For every integer $m$ and every nonnegative integer $L$, define $I(m,L)=(m,m+L]\cap\mathbb Z=\{m+1,\ldots,m+L\}$. A real number $c$ is admissible for $n$ if for every such $A$, $m$, and $L$ with $L\ge cM$, there is an injective map $x\colon A\to I(m,L)$ satisfying $a\mid x(a)$ for every $a\in A$. Define $f(n)$ as the infimum of the admissible real numbers.
