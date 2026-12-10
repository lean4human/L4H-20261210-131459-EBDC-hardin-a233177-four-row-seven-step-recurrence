# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s order-seven recurrence for four-row six-colour arrays (OEIS A233177)

## Original statement

    For each positive integer $n$, let $a(n)$ count the $4\times n$ arrays $x$ with entries in $\{0,1,2,3,4,5\}$. Index the rows and columns from $0$. The arrays must satisfy these conditions.
    
    - The top-left entry $x_{0,0}$ is $0$.
    - For every pair of cells $(r,j)$ and $(s,j+1)$ with $\lvert r-s\rvert\le 1$, the two entries are unequal and their sum is not $5$.
    - In row-major order, every occurrence of $2$, $3$, or $4$ has an earlier $1$, and every occurrence of $3$ has an earlier $2$.
    
    Is it true that for every integer $n>8$,
    $$
    \begin{aligned}
    a(n) ={}& 64a(n-1)+3328a(n-2)-77824a(n-3)\\
    &-1441792a(n-4)+28311552a(n-5)\\
    &+33554432a(n-6)-1073741824a(n-7).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233177 (author line dated 5 December 2013). The FORMULA field labels the order-seven recurrence empirical. The NAME and OFFSET fields specify the count and its starting index.

## Definitions and assumptions

    A colour may be absent. The recurrence is an equality in $\mathbb{Z}$.
