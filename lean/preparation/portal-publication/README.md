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
