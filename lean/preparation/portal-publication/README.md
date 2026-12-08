# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp–Zhang Conjecture 5.2 for the Gamma-ratio series

## Original statement

    Let $(y_k)_{k\ge 0}$ be a log-concave sequence in the sense of Definition 1.1. For $\mu>0$, define the formal series
    $$
    \widehat y(\mu;x)=\sum_{k=0}^{\infty}y_k\frac{\Gamma(\mu+k)}{\Gamma(2\mu+k)\,k!}x^k.
    $$
    Is this series coefficientwise log-concave in $\mu$? That is, for every $\mu>0$, every pair of real shifts $\alpha,\beta\ge 0$, and every integer $m\ge 0$, is the coefficient of $x^m$ in
    $$
    \widehat y(\mu+\alpha;x)\widehat y(\mu+\beta;x)
    -\widehat y(\mu;x)\widehat y(\mu+\alpha+\beta;x)
    $$
    nonnegative?

## Source or original work

    Dmitrii Karp and Yi Zhang, Log-concavity and log-convexity of series containing multiple Pochhammer symbols, arXiv:2305.09029v3 (2023). DOI 10.1007/s13540-023-00238-0. §5, Conjecture 5.2, p. 12, the assertion for the Gamma series immediately preceding the conjecture. See also equation (2), p. 1, and Definition 1.1, p. 2.

## Definitions and assumptions

    The sequence $(y_k)_{k\ge 0}$ is real, nonnegative and nonzero. It satisfies $y_k^2\ge y_{k-1}y_{k+1}$ for each integer $k\ge 1$, and its support is an interval of integers. Equivalently, if $y_N=0$, then either $y_{N+i}=0$ for every integer $i\ge 0$ or $y_{N-i}=0$ for every integer $0\le i\le N$. The same sequence is used at all shifts. Each coefficient is a finite Cauchy sum, so the series may be treated formally.
