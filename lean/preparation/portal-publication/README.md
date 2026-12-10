# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Multiset rook-Eulerian real-rootedness and interlacing on Ferrers boards (Alexandersson–Jal–Quemener, Conjecture 28)

## Original statement

    Let $n\ge 1$ and let $\lambda=(\lambda_1,\ldots,\lambda_n)$ be a Ferrers board with $1\le\lambda_1\le\cdots\le\lambda_n$. Let $\alpha=(\alpha_1,\ldots,\alpha_k)$ be any vector of nonnegative integers with $\sum_{c=1}^k\alpha_c=n$. Write $W(\lambda,\alpha)$ for the set of words $w=(w_1,\ldots,w_n)$ having exactly $\alpha_c$ occurrences of each letter $c\in\{1,\ldots,k\}$, with $1\le w_i\le\lambda_i$ for every $i$. Let $\operatorname{asc}(w)=\#\{i:1\le i<n,\ w_i<w_{i+1}\}$ and define
    $$
    R(\lambda,\alpha;t)=\sum_{w\in W(\lambda,\alpha)}t^{\operatorname{asc}(w)},\qquad
    R_j(\lambda,\alpha;t)=\sum_{\substack{w\in W(\lambda,\alpha)\\ w_1=j}}t^{\operatorname{asc}(w)}.
    $$
    For every such $\lambda$ and $\alpha$, does $R(\lambda,\alpha;t)$ split over $\mathbb R$ and do the nonzero polynomials in the sequence
    $$
    R_{\lambda_1}(\lambda,\alpha;t),\ R_{\lambda_1-1}(\lambda,\alpha;t),\ \ldots,\ R_1(\lambda,\alpha;t)
    $$
    form an interlacing sequence in the sense of Definitions 8 and 9?

## Source or original work

    Per Alexandersson, Aryaman Jal and Maena Quemener, Real-rootedness of rook-Eulerian polynomials, arXiv:2502.05939v1 (9 February 2025). §3.3, Conjecture 28 and (14), printed and PDF p. 12, both the real-rootedness and interlacing assertions.

## Definitions and assumptions

    Empty sums are zero, and splitting over $\mathbb R$ includes the zero polynomial. For the interlacing assertion, every pair of nonzero refinements $R_p,R_q$ with $1\le q<p\le\lambda_1$ is compared in that order. For $f\preceq g$, both polynomials must have positive leading coefficients and only real nonpositive roots. Their degrees satisfy $\deg g=\deg f$ or $\deg g=\deg f+1$. In decreasing order with multiplicity, the roots $a_i$ of $f$ and $b_i$ of $g$ satisfy $a_i\le b_i$ whenever $a_i$ exists and $b_{i+1}\le a_i$ whenever both entries exist.
