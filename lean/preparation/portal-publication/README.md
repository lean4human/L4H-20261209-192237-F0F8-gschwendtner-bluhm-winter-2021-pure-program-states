# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gschwendtner–Bluhm–Winter’s pure-program dimension question for finite-group covariant channels

## Original statement

    Let $G$ be a compact group and let $U$ and $V$ be continuous unitary representations on finite-dimensional complex Hilbert spaces $\mathcal H_1$ and $\mathcal H_2$, respectively. Assume that $U$ is irreducible. A $UV$-covariant channel $T$ satisfies
    $$T(U_g A U_g^\dagger)=V_gT(A)V_g^\dagger \qquad (g\in G,\ A\in\mathcal B(\mathcal H_1)).$$
    An exact processor with program space $\mathcal H_P$ is a single channel $P$ from $\mathcal H_1\otimes\mathcal H_P$ to $\mathcal H_2$ such that every $UV$-covariant channel $T$ has a program state $\pi_T$ with
    $$P(A\otimes\pi_T)=T(A)\qquad(A\in\mathcal B(\mathcal H_1)).$$
    
    Theorems 25 and 31 give the minimum program dimension $d_c=\sum_k n_k$ when arbitrary density matrices are allowed as programs, where $n_k$ are the multiplicities of the distinct irreducible summands in $\overline U\otimes V$. Section 5 asks whether one can always achieve $d_c$ with pure programs $\pi_T=|\psi_T\rangle\langle\psi_T|$.
    
    The Lean target expresses the affirmative answer on finite groups with the discrete topology. For every $G,U,V$ as above with $G$ finite and every program dimension $d_P$ admitting an exact processor with arbitrary density matrices, does there exist an exact processor of dimension $d_P$ with all its programs pure? An exact processor can be extended to a larger program register by embedding the original register and choosing a trace-preserving extension of its action. Thus, in the finite-group setting, the implication for all feasible $d_P$ expresses attainment at $d_c$.

## Source or original work

    Martina Gschwendtner, Andreas Bluhm, and Andreas Winter, Programmability of covariant quantum channels, Quantum 5, 488 (2021), DOI 10.22331/q-2021-06-29-488, arXiv:2012.00717v2 (25 June 2021). §5, Discussion, p. 21, first paragraph, the question beginning “We leave it as an open question”.

## Definitions and assumptions

    Both $T$ and the processor are completely positive and trace-preserving. A general program is positive semidefinite with trace one. A pure program is $|\psi_T\rangle\langle\psi_T|$ for a unit vector $\psi_T$. Each processor is fixed across the whole channel family, and the pure-program processor may be chosen separately. The finite matrix model uses natural numbers for its matrix sizes.
