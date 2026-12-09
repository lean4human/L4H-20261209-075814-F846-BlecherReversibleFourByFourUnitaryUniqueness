# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Blecher’s Example 5.2 conjecture on unitary uniqueness of noncommutative reversible $4\times4$ matrix algebras

## Original statement

    Let $e_{ij}$ denote the one-based matrix units of $M_4(\mathbb C)$. Put $U=e_{13}+e_{24}$, $V=e_{12}-e_{34}$ and $A=\operatorname{span}_{\mathbb C}\{U,V,UV\}$. Is every noncommutative reversible complex matrix subalgebra $B\subseteq M_4(\mathbb C)$ unitarily equivalent to $A$? That is, must there be a unitary $Q\in M_4(\mathbb C)$ such that $Q^* BQ=A$?

## Source or original work

    David P. Blecher, Commutativity of operator algebras, arXiv:2509.17673v2 (21 November 2025). Section 5, Example 5.2, pp. 12–13. The conjecture is in the last paragraph of the example on p. 13.

## Definitions and assumptions

    $B$ is a complex linear subspace closed under matrix multiplication. No identity is required. Noncommutativity means that $XY\ne YX$ for some $X,Y\in B$. Reversibility means that the reversed product, with the original matrix norms, is completely isometrically representable as an operator algebra. In the Lean target take a positive integer $m$ and a complex-linear map $\rho:M_4(\mathbb C)\to M_m(\mathbb C)$ whose restriction to $B$ satisfies $\rho(YX)=\rho(X)\rho(Y)$ for all $X,Y\in B$. For every $n\ge1$ and every block matrix $[X_{ij}]\in M_n(B)$ require $\|[\rho(X_{ij})]\|_{\mathrm{op}}=\|[X_{ij}]\|_{\mathrm{op}}$, with the Euclidean operator norms on the flattened block matrices.
