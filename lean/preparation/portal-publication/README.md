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

## Source attribution

Authors: Martina Gschwendtner, Andreas Bluhm, Andreas Winter

Location: §5, Discussion, p. 21, first paragraph, the question beginning “We leave it as an open question”.

Gschwendtner, Bluhm, and Winter establish the optimum with general program states in Theorems 25 and 31 and give the affirmative answer for abelian commutants in Corollary 19 and §5. The pinned TrureTuring declaration refutes the finite-group affirmative assertion with a dihedral group of order eight and two-dimensional input, output, and program spaces. This example lies in the compact-group setting of the question.

Previous manuscript commit: `73cde9954960f318ce641b5da5fff1a4dbe0b1d6`

## 中文题面

设 $G$ 为紧群，$U$ 和 $V$ 分别是 $G$ 在有限维复希尔伯特空间 $\mathcal H_1$ 和 $\mathcal H_2$ 上的连续酉表示，并假设 $U$ 不可约。$UV$-协变量子信道 $T$ 满足
$$T(U_g A U_g^\dagger)=V_gT(A)V_g^\dagger \qquad (g\in G,\ A\in\mathcal B(\mathcal H_1)).$$
程序空间为 $\mathcal H_P$ 的精确处理器是从 $\mathcal H_1\otimes\mathcal H_P$ 到 $\mathcal H_2$ 的一个固定量子信道 $P$。对每个 $UV$-协变量子信道 $T$，都有一个程序态 $\pi_T$ 使得
$$P(A\otimes\pi_T)=T(A)\qquad(A\in\mathcal B(\mathcal H_1)).$$

允许以任意密度矩阵作程序时，定理 25 和 31 给出的最小程序维数是 $d_c=\sum_k n_k$，其中 $n_k$ 是 $\overline U\otimes V$ 中各个不同不可约分量的重数。论文第 5 节问，若要求程序为纯态 $\pi_T=|\psi_T\rangle\langle\psi_T|$，是否总能达到 $d_c$。

Lean 目标刻画这一提问在赋予离散拓扑的有限群上的肯定回答。对上述任意有限群 $G$ 及表示 $U,V$，若在某个维数 $d_P$ 上允许任意密度矩阵作程序时存在精确处理器，是否也存在一个程序维数同为 $d_P$、所有程序均为纯态的精确处理器？把原程序空间嵌入更大的寄存器，并对处理器作保迹延拓，即可提高其程序维数。因此在有限群情形，对每个可行 $d_P$ 的蕴含等价于纯程序能达到 $d_c$。
