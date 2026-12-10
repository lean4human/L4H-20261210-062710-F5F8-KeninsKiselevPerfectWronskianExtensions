# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ķēniņš–Kiselev Open Problem 1 on perfect Wronskian extensions

## Original statement

    For each of the two fields $K$ and every pair $(d,k)$ in the stated range, determine whether a nonzero homogeneous polynomial $p$ of degree $k+1$ makes $A_p$ perfect. Prove that such a polynomial exists if and only if $k=1$.

## Source or original work

    Markuss G. Ķēniņš and Arthemy V. Kiselev, Explicit class of finite-dimensional polynomial algebras with Wronskians over ℝᵈ as N-ary Lie brackets: beyond sl(2), arXiv:2605.27305v2, 10 July 2026. DOI 10.48550/arXiv.2605.27305. §2.2, Open Problem 1, pp. 22–23 (printed and PDF).

## Definitions and assumptions

    Let $K$ be either $\mathbb{R}$ or $\mathbb{C}$, and let $d\ge 2$ and $k\ge 1$ be integers. Write $P=K[x_1,\ldots,x_d]$ and let $P_{\le k}$ be the subspace of polynomials of total degree at most $k$. Set
    $$
    I_{d,k}=\{\alpha\in\mathbb{N}_0^d:\ |\alpha|\le k\},\qquad
    |\alpha|=\sum_{i=1}^d\alpha_i,\qquad
    N=|I_{d,k}|=\binom{d+k}{d}.
    $$
    For an $I_{d,k}$-indexed family $(f_\beta)$ in $P$, the complete generalized Wronskian is the $N$-ary bracket
    $$
    W_d^k((f_\beta)_{\beta\in I_{d,k}})
       =\det\bigl(\partial^\alpha f_\beta\bigr)_{\alpha,\beta\in I_{d,k}},
    \qquad
    \partial^\alpha=\partial_{x_1}^{\alpha_1}\cdots\partial_{x_d}^{\alpha_d}.
    $$
    Use the same ordering of $I_{d,k}$ for rows and columns. The derivatives are ordinary iterated partial derivatives, and $\partial^0$ is the identity.
    
    For a nonzero homogeneous $p\in P$ of degree $k+1$, set $A_p=P_{\le k}\oplus Kp$. It is perfect for this bracket when
    $$
    \operatorname{span}_K\bigl\{W_d^k((f_\beta)_{\beta\in I_{d,k}}):
       f_\beta\in A_p\text{ for every }\beta\in I_{d,k}\bigr\}=A_p.
    $$
