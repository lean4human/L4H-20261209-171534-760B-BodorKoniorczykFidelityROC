# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fuchs–Caves fidelity measurement and the optimal receiver operating characteristic curve for positive-definite states

## Original statement

    Take any orthonormal eigenbasis $(a_0,\ldots,a_{d-1})$ of $M$. Write $q_i=\operatorname{Re}(a_i^\dagger\rho a_i)$ and $p_i=\operatorname{Re}(a_i^\dagger\sigma a_i)$ for the outcome probabilities, and require the ratios $p_i/q_i$ to be nonincreasing. For $0\le k\le d$ let
    $$
    Q_k=\sum_{i=0}^{k-1}q_i,\qquad P_k=\sum_{i=0}^{k-1}p_i,
    $$
    with the empty sums equal to zero. These are the false-positive and true-positive rates when the first $k$ outcomes are classified as positive.
    
    For every such pair of states, every ordered eigenbasis and every $k$, does $(Q_k,P_k)$ lie on the optimal receiver operating characteristic (ROC) curve? Equivalently, must every binary measurement effect $0\le F\le I$ in the positive semidefinite order satisfy
    $$
    \operatorname{Re}\operatorname{tr}(F\rho)=Q_k
    \quad\Longrightarrow\quad
    \operatorname{Re}\operatorname{tr}(F\sigma)\le P_k?
    $$

## Source or original work

    A. Bodor and M. Koniorczyk, arXiv:1603.06801v1, §3.5, p. 15, Eq. (44) and the question immediately following it.

## Definitions and assumptions

    Let $d$ be a natural number. Let $\rho$ and $\sigma$ be positive-definite complex $d\times d$ density matrices of trace $1$, representing the negative and positive states respectively. Use the positive matrix square roots in the Fuchs–Caves fidelity observable
    $$
    M=(\sqrt{\rho})^{-1}\sqrt{\sqrt{\rho}\,\sigma\sqrt{\rho}}\,(\sqrt{\rho})^{-1}.
    $$
