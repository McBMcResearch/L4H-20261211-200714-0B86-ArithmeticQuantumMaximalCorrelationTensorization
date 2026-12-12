# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Arithmetic quantum maximal correlation tensorization conjecture

## Original statement

    Do there exist finite-dimensional complex Hilbert spaces $A,B,A',B'$ and bipartite quantum states $\rho_{AB}$ and $\sigma_{A'B'}$ such that
    $$
    \mu_{\mathrm{AM}}(AA':BB')_{\rho\otimes\sigma}
    \ne
    \max\bigl\{\mu_{\mathrm{AM}}(A:B)_\rho,\ \mu_{\mathrm{AM}}(A':B')_\sigma\bigr\}?
    $$
    In the product state, the first party holds $A\otimes A'$ and the second holds $B\otimes B'$.

## Source or original work

    Ian George and Marco Tomamichel, A Unified Approach to Quantum Contraction and Correlation Coefficients, arXiv version three dated 29 March 2026, Section Four, subsection C, page thirty, footnote eleven.

## Definitions and assumptions

    A quantum state is a positive semidefinite operator of trace one. For a bipartite state $\tau_{UV}$, write $\tau_U=\operatorname{Tr}_V(\tau_{UV})$ and $\tau_V=\operatorname{Tr}_U(\tau_{UV})$ for its partial traces. For a marginal state $\omega$, define the arithmetic mean map by
    $$
    J_{\mathrm{AM},\omega}(Z)=\tfrac12(\omega Z+Z\omega).
    $$
    The coefficient $\mu_{\mathrm{AM}}(U:V)_\tau$ is the supremum of $\bigl|\operatorname{Tr}((X\otimes Y^*)\tau_{UV})\bigr|$ over Hermitian $X$ on $U$ and $Y$ on $V$ satisfying
    $$
    \begin{aligned}
    \operatorname{Tr}(\tau_U X)&=\operatorname{Tr}(\tau_V Y)=0,\\
    \operatorname{Tr}\bigl(X^*J_{\mathrm{AM},\tau_U}(X)\bigr)
    &=\operatorname{Tr}\bigl(Y^*J_{\mathrm{AM},\tau_V}(Y)\bigr)=1.
    \end{aligned}
    $$
    The coefficient is zero when the feasible set is empty.

## Source attribution

Authors: Ian George, Marco Tomamichel

Location: Section Four, subsection C, page thirty, footnote eleven

Ian George and Marco Tomamichel posed the conjecture in the footnote. The same paper defines the arithmetic maximal correlation coefficient and proves tensorization for the linear coefficients from power functions, including the geometric coefficient.

Previous manuscript commit: `78912b271ade1e6e0d80e46f2ae564d801eda2fd`

## 中文题面

是否存在有限维复希尔伯特空间 $A,B,A',B'$ 及双体量子态 $\rho_{AB}$ 和 $\sigma_{A'B'}$，使下式成立？
$$
\mu_{\mathrm{AM}}(AA':BB')_{\rho\otimes\sigma}
\ne
\max\bigl\{\mu_{\mathrm{AM}}(A:B)_\rho,\ \mu_{\mathrm{AM}}(A':B')_\sigma\bigr\}
$$
在张量积态中，第一方持有 $A\otimes A'$，第二方持有 $B\otimes B'$。
