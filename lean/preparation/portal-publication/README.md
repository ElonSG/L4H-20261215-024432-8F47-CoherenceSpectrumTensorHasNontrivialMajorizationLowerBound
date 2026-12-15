# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A nontrivial common majorization lower bound for the coherence–spectrum tensor product

## Original statement

    For each fixed dimension $d\ge2$, does there exist a decreasing probability vector $b$ of length $d^2$ such that for every density matrix $\rho$ in that dimension,
    
    $$u_{d^2}\prec b\preceq \bigl(\nu(\rho)\otimes\lambda(\rho)\bigr)^\downarrow\,?$$
    
    Here $u_{d^2}$ is uniform, with all entries $1/d^2$. The vector $b$ is common to all states in the fixed dimension.

## Source or original work

    Yanet Alvarez, Marcelo Losada, Mariela Portesi and Gustavo M Bosyk, “Complementarity between quantum coherence and mixedness: a majorization approach,” Communications in Theoretical Physics 75(5), 055102 (2023), DOI 10.1088/1572-9494/acc92f. Journal p. 5, Section 3.2, after Eq. (15), Proposition 3 and Eqs. (16)–(17).

## Definitions and assumptions

    Fix an orthonormal reference basis in dimension $d$. A state $\rho$ is a complex positive semidefinite matrix of trace one, and $\lambda(\rho)$ is its decreasingly ordered eigenvalue vector.
    
    For every finite pure-state decomposition $\rho=\sum_j p_j\psi_j\psi_j^\dagger$ with $p_j\ge 0$, $\sum_j p_j=1$, and $\|\psi_j\|=1$, sort each vector of squared basis amplitudes in decreasing order before taking its weighted average. The coherence vector $\nu(\rho)$ is the least majorization upper bound of these averages among decreasing probability vectors.
    
    The tensor product contains all coordinate products $\nu_i(\rho)\lambda_j(\rho)$. For decreasing probability vectors $x,y$ of the same length, $x\preceq y$ means that each prefix sum of $x$ is at most the corresponding prefix sum of $y$. Write $x\prec y$ when $x\preceq y$ and $x\ne y$. The superscript $\downarrow$ denotes decreasing rearrangement.
