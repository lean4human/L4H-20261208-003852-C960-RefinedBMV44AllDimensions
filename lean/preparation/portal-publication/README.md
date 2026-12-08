# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The refined Bessis–Moussa–Villani conjecture: lower bound at (4,4) in all finite dimensions

## Original statement

    Let $d$ be any positive integer and let $H,K\in M_d(\mathbb C)$ be Hermitian. Let $\mathcal W_{4,4}$ consist of the $\binom84=70$ ordered words of length eight containing exactly four occurrences of each of two letters. For $w\in\mathcal W_{4,4}$, write $w(e^H,e^K)$ for its ordered matrix product. Prove that
    
    $$\frac1{70}\sum_{w\in\mathcal W_{4,4}}\operatorname{Re}\operatorname{Tr}w(e^H,e^K)\ \ge\ \operatorname{Re}\operatorname{Tr}\exp(4H+4K).$$
    
    Here $\operatorname{Tr}$ is the ordinary unnormalized matrix trace. The word average is real because word reversal pairs conjugate traces of Hermitian factors. The exponential on the right is Hermitian, so its trace is real as well. This is $L_{4,4}$, the lower inequality of equation (1) in arbitrary finite dimension.

## Source or original work

    Daniel Hägele, On the lower bound of the refined Bessis–Moussa–Villani conjecture: proof of the cases S₆,₃ and S₇,₃ for 3 × 3 matrices, arXiv:2611.00129v1 (29 October 2026), DOI 10.48550/arXiv.2611.00129. Section 1, equation (1) and (Lₙ,ₘ), Theorem 1, Lemma 2 and §7(iii), page 8. The conjecture is also stated as Problem 40 of Open Quantum Problems, which attributes it to Daniel Hägele.

## Definitions and assumptions

    Arbitrary finite complex square matrices of the same size d, with H and K Hermitian. Four copies of exp(H) and four copies of exp(K) in each word, each ordered word counted once. The Lean formulation also includes the empty dimension, where both traces vanish. Real parts express the real-valued trace comparison.
