# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Positivity after subtracting a Hadamard map when the greatest common divisor is two

## Original statement

    For every pair $n,k$ satisfying the stated hypotheses, the map
    
    $$
    X\longmapsto \tau_{n,k}(X)-(n-k)H_{v_1}(X)
    $$
    
    is positive. By the first fact of the introduction, it is then also optimal. Subtracting any nonzero completely positive linear map from it destroys positivity.

## Source or original work

    Anindita Bera, Gniewomir Sarbicki and Dariusz Chruściński, 2023 preprint, first arXiv version. Page Two, Conjecture One, with the first fact of the introduction and Equation Nine. The maps are defined in Equations Three through Six on Pages One and Two.

## Definitions and assumptions

    Let $n,k$ be integers with $1\le k<n$ and $\gcd(n,k)=2$. Work in $M_n(\mathbb C)$ and index the standard basis $e_0,\ldots,e_{n-1}$ from zero. Let $\varepsilon$ be the diagonal projection, so $\varepsilon(X)=\operatorname{diag}(X_{00},\ldots,X_{n-1,n-1})$, and let $Se_j=e_{(j+1)\bmod n}$. Define
    
    $$
    \tau_{n,k}(X)=(n-k)\varepsilon(X)+\sum_{i=1}^{k}\varepsilon\!\bigl(S^i X(S^i)^*\bigr)-X.
    $$
    
    Here $A^*$ is the conjugate transpose. For the unit vector $v_1$ with $(v_1)_j=(-1)^j/\sqrt n$, define $H_{v_1}(X)=(v_1v_1^*)\circ X$, where $\circ$ denotes entrywise multiplication. A map is positive if it sends every positive semidefinite matrix to a positive semidefinite matrix.
