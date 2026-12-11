# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Shallow ReLU Intrinsic-Dimension Lower Bound in Small Input Dimensions

## Original statement

    Let $D\in\{1,2,3\}$ and let $R,M$ be positive integers with $M\ge R$. For $x\in\mathbb R^D$, let
    $$h_\star(x)=\sum_{r=1}^R a_{\star,r}\,\sigma(\langle w_{\star,r},x\rangle+b_{\star,r}),\qquad
    h_\theta(x)=\sum_{m=1}^M a_m\,\sigma(\langle w_m,x\rangle+b_m),\qquad
    \sigma(t)=\max\{0,t\}.$$
    The teacher has nonzero output coefficients $a_{\star,r}$ and nonzero, pairwise linearly independent input weights $w_{\star,r}$, with arbitrary biases $b_{\star,r}$. All student parameters are free. Let $p=(D+2)M$, identify $\theta=(a_m,b_m,w_m)_{m=1}^M$ with a point of $\mathbb R^p$, and let $\Theta=\{\theta:h_\theta(x)=h_\star(x)\text{ for all }x\in\mathbb R^D\}$.
    
    Does the lower bound
    $$d_{\mathrm{int}}(\Theta)\ \ge\ R(D-2)+M$$
    hold for every such choice of dimensions, widths and teacher?
    
    The footnote to Theorem 9 raises the possibility of relaxing the dimension restriction. The estimate in its proof also gives the bound in dimension four, leaving the three input dimensions in this question.

## Source or original work

    Ernesto Araya, Gitta Kutyniok, Weilin Li, Johannes Maly, and Manjot Singh. Formalizing the Intrinsic Dimension of Objective Landscapes by a Generalized Notion of Co-dimension. arXiv:2610.39674v1 (2026). Footnote 3 to Theorem 9 on page 10 raises the extension. Definitions 1 and 2 on page 5 and the proof of Lemma 12 on page 38 specify the random plane and solution set.

## Definitions and assumptions

    In the population formulation, $X\sim\mathcal N(0,I_D)$ and $Y=h_\star(X)$. The loss $\ell:\mathbb R\times\mathbb R\to\mathbb R$ attains its global minimum exactly when its two arguments agree. With the expected loss in equation (6), Appendix A.2 identifies the set of population minimizers with $\Theta$ above.
    
    For an integer $0\le d\le p$, let $V_d=U+\pi_{U^\perp}g$, where $U$ is Haar-uniform on the Grassmannian $\operatorname{Gr}(d,p)$ and $g\sim\mathcal N(0,I_p)$ is independent of $U$. One may generate $U$ as the span of $d$ independent standard Gaussian columns and use the same independent $g$ as the offset. Set $V_p=\mathbb R^p$. The intrinsic dimension is
    $$d_{\mathrm{int}}(\Theta)=\inf\bigl\{d\in\{0,\ldots,p\}:\mathbb P(V_d\cap\Theta\ne\varnothing)=1\bigr\}.$$
    The empty infimum is $+\infty$.
