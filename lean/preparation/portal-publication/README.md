# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A partition type ruled out for quadratic APN maps in dimension eight

## Original statement

    Let $X=\mathbb F_2^8$. Show that there is a collection of fifteen two-dimensional subspaces and fourteen four-dimensional subspaces of $X$ such that each nonzero vector of $X$ belongs to exactly one member of the collection. This is a vector space partition of type $[2^{15},4^{14}]$.
    
    Show that no quadratic almost perfect nonlinear (APN) map $F:X\to X$ has this partition type. For each nonzero output linear functional $b\in X^*$, let $R_b$ be the radical of the polarized component $b\circ F$. The type is realized if exactly fifteen nonzero $b$ have $\dim R_b=2$, exactly fourteen have $\dim R_b=4$, and every remaining nonzero $b$ has $\dim R_b=0$.

## Source or original work

    Sophie Hannah Bénéteau, Nicolas Goluboff, Lukas Kölsch, and Divyesh Vaghasiya. On the Walsh spectra of quadratic APN functions. arXiv:2510.12008v3, 17 May 2026. DOI 10.48550/arXiv.2510.12008. §VI, Open Problem VI.3, p. 14 (PDF p. 14).

## Definitions and assumptions

    A map $F:X\to X$ is quadratic if its coordinate functions have Boolean degree at most two. Equivalently, its polarization $B(x,y)=F(x+y)+F(x)+F(y)+F(0)$ is bilinear over $\mathbb F_2$. The APN condition requires that for every $a\in X\setminus\{0\}$ and every $z\in X$, the equation $F(x+a)+F(x)=z$ have at most two solutions $x\in X$. For $b\in X^*\setminus\{0\}$, the radical is $R_b=\{x\in X\mid \forall y\in X,\ b(B(x,y))=0\}$.
