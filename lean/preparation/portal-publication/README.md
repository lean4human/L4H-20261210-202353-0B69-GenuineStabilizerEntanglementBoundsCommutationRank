# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Makuta–Kuzaka–Augusiak Conjecture 1 on the commutation rank of stabilizers

## Original statement

    Let $\mathbb S=\langle G_1,\dots,G_k\rangle$ be a stabilizer on $N$ parties of the same prime local dimension $d$, and let $V$ be its stabilizer subspace. If $V$ is genuinely multipartite entangled, prove that
    
    $$\dim_{\mathbb F_d} K(\mathbb S)\geq \left\lceil\frac{N-1}{d-1}\right\rceil.$$

## Source or original work

    Owidiusz Makuta, Błażej Kuzaka, and Remigiusz Augusiak, Fully non-positive-partial-transpose genuinely entangled subspaces, arXiv:2203.16902v2 (1 February 2023), Quantum 7, 915 (2023), DOI 10.22331/q-2023-02-09-915. Section 3, page 5, Conjecture 1, equation (37).

## Definitions and assumptions

    Let $N\geq 1$, let $d$ be prime, and write $\mathbb F_d=\mathbb Z/d\mathbb Z$ and $\omega=\exp(2\pi\mathrm i/d)$. In the standard basis indexed by $\mathbb F_d$, the shift and clock act by $X|t\rangle=|t+1\rangle$ and $Z|t\rangle=\omega^t|t\rangle$.
    
    A Pauli word on $N$ parties has the form $\omega^r\bigotimes_{n=1}^N X^{x_n}Z^{z_n}$ with $r,x_n,z_n\in\mathbb F_d$. A stabilizer is an abelian subgroup of these Pauli words whose only scalar matrix is the identity. Its stabilizer subspace $V$ is the common fixed space of the generators. The subspace is genuinely multipartite entangled if every nonzero vector in it is entangled across every bipartition with two nonempty sides.
    
    For each pair $G_i,G_j$ and each party $n$, define $c_{ij}(n)\in\mathbb F_d$ by $G_{i,n}G_{j,n}=\omega^{c_{ij}(n)}G_{j,n}G_{i,n}$, where $G_{i,n}$ and $G_{j,n}$ are their local factors. The commutation space $K(\mathbb S)$ is the $\mathbb F_d$-linear span of the vectors $c_{ij}\in\mathbb F_d^N$.
