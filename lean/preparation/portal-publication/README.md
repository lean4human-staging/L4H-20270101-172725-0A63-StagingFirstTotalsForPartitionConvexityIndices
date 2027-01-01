# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Staging test of the first integer partition total for each convexity index

## Original statement

    For every integer $k\ge 2$, test the positive totals $n\le 3k(6k^2+1)^{2k}$ in increasing order. For each partition $x$ of $n$ and each $1\le r\le k$, record $r$ if there are $r$ distinct other partitions $y_j$ of $n$ and positive integers $b_j$ with
    
    $$
    D=\sum_j b_j\le r!n^r,\qquad D x=\sum_j b_j y_j.
    $$
    
    Let $m(k)$ be the first tested total having some partition whose least recorded length is $k$. Prove that $m(6)=168$ and that for each $k\ge 2$ the rule yields a positive total with a partition of convexity index exactly $k$, while no smaller positive total admits such a partition.

## Source or original work

    Vladimir A. Shlyk. On the Vertex Growth Rate of Integer Partition Polytopes and Their Non-Vertex Structure. arXiv 2611.24835v1 (2026). Section 4, page 15, paragraph on the first total for each convexity index. The finite search rule and sixth value come from a subsequent computation and argument at https://github.com/lean4human/problems-problems/issues/32#issuecomment-8286652798

## Definitions and assumptions

    A partition of $n$ is a nonnegative integer multiplicity vector $x$ satisfying $\sum_{s=1}^n s x_s=n$. A representation of length $r$ uses pairwise distinct partitions $y_j$ of the same total, all different from $x$, and positive real coefficients $\lambda_j$ with $\sum_j\lambda_j=1$ and $x=\sum_j\lambda_j y_j$. The convexity index is the minimum length of such a representation, when one exists.
