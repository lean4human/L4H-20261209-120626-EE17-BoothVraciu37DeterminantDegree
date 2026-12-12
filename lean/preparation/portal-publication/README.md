# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Booth–Vraciu Conjecture 3.7 on the Degree of a Determinant Polynomial

## Original statement

    Let $\delta=L-K$. For each fixed $\varepsilon\in\{0,1\}$ and every triple satisfying the assumptions below, is the degree of the determinant polynomial given by the following equality?
    
    $$
    \deg_t\!\bigl(\det A^{(\varepsilon)}(t)\bigr)
    = L^2-a_3\delta+\max\{0,\delta-K+2a_3-3\}.
    $$

## Source or original work

    Matthew Davidson Booth and Adela Vraciu, A family of matrices detecting the weak Lefschetz property for monomial almost complete intersections in three variables, arXiv:2612.00554v1, 30 November 2026. §3, p. 20, Conjecture 3.7. The domain is equation (12) on p. 8. The matrix is defined by equations (10) and (11) on p. 7, and the binomial convention is on p. 3.

## Definitions and assumptions

    $K,L,a_3$ are integers with $K,a_3\ge 1$ and $K+a_3\le L\le 2K$. Work over a field $F$ of characteristic zero. For a polynomial argument $u$, put $B(u,k)=u(u-1)\cdots(u-k+1)/k!$ for $k\ge 0$, with $B(u,0)=1$, and put $B(u,k)=0$ for $k<0$.
    
    In the $2L\times2L$ matrix $A^{(\varepsilon)}(t)$, index the rows and columns from $1$ through $2L$. For $j>2L-a_3$ set $\ell=j-(2L-a_3+1)$. The entries are
    
    $$
    A^{(\varepsilon)}_{ij}(t)=
    \begin{cases}
    B(t,i-j+K) & j\le 2L-a_3,\ i\le L,\\
    B(t,j-i+L-K) & j\le 2L-a_3,\ i>L,\\
    (-1)^{L-K+i-\ell}B(t+L-i+\ell,a_3-1) & j>2L-a_3,\ i\le L,\\
    (-1)^{i-K-\ell+\varepsilon}B(2L-i+\ell,a_3-1) & j>2L-a_3,\ i>L .
    \end{cases}
    $$
    
    Here $t$ is the indeterminate and $\varepsilon$ is fixed in the polynomial. All coefficients are rational and their images in every characteristic-zero field have the same zero or nonzero status, so the degree may be computed over $\mathbb Q$.

## Source attribution

Authors: Matthew Davidson Booth, Adela Vraciu

Location: §3, p. 20, Conjecture 3.7. The domain is equation (12) on p. 8. The matrix is defined by equations (10) and (11) on p. 7, and the binomial convention is on p. 3.

Booth and Vraciu prove nonvanishing across the full parameter range and prove the predicted degree when the third parameter is one. Trureturing certifies a counterexample with first and third parameters five, middle parameter ten, and even parity.

Previous manuscript commit: `f252bfb019b112593f0563ef19864f47e5354152`

## 中文题面

令 $\delta=L-K$。对每个固定的 $\varepsilon\in\{0,1\}$ 和每个满足下列假设的三元组，行列式多项式的次数是否满足下式？

$$
\deg_t\!\bigl(\det A^{(\varepsilon)}(t)\bigr)
= L^2-a_3\delta+\max\{0,\delta-K+2a_3-3\}.
$$
