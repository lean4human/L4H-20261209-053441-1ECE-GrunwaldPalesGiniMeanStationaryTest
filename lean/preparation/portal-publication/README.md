# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Grünwald–Páles Conjecture 2 on the stationary test for Gini means

## Original statement

    Let $I\subseteq(0,\infty)$ be a nonempty open interval with $\inf(I\cdot I^{-1})=0$, let $n\ge3$ be an integer, and let $r,s,p,q\in\mathbb{R}$. Write $((r,s),(p,q))\in\Gamma_n(I)$ when $G_{r,s}^{[n]}(x)\le G_{p,q}^{[n]}(x)$ for every $x\in I^n$. Is the following equivalence valid?
    
    $$((r,s),(p,q))\in\Gamma_n(I)$$
    if and only if, for every $u=(u_1,\ldots,u_n)\in(0,\infty)^n$ satisfying
    $$G_{r,s}^{[n]}(u)=1,\qquad
    \exists\rho\in\mathbb R\ \forall k\in\{1,\ldots,n\},\quad
    \chi'_{p,q}(u_k)+\rho\chi'_{r,s}(u_k)=0,$$
    one has
    $$1\le G_{p,q}^{[n]}(u).$$

## Source or original work

    Richárd Grünwald and Zsolt Páles, Comparison of Gini means with fixed number of variables, arXiv:2408.07658v1 (2024), §4, Conjecture 2, p. 10. The interval convention is in §1, and the characteristic function is defined in §2. The authors pose the equivalence as the limiting case of the bounded-interval characterization in Theorem 7.

## Definitions and assumptions

    The quotient set is $I\cdot I^{-1}=\{a/b\mid a,b\in I\}$. Its infimum is zero exactly when $\inf I=0$ or $I$ is unbounded above. For $x\in(0,\infty)^n$, the Gini mean is
    $$G_{p,q}^{[n]}(x)=
    \begin{cases}
    \left(\dfrac{\sum_{i=1}^n x_i^p}{\sum_{i=1}^n x_i^q}\right)^{1/(p-q)}, & p\ne q,\\
    \exp\!\left(\dfrac{\sum_{i=1}^n x_i^p\log x_i}{\sum_{i=1}^n x_i^p}\right), & p=q.
    \end{cases}$$
    For $t>0$, define the characteristic function by
    $$\chi_{p,q}(t)=
    \begin{cases}
    (t^p-t^q)/(p-q), & p\ne q,\\
    t^p\log t, & p=q.
    \end{cases}$$
    The prime in $\chi'_{p,q}$ denotes the ordinary derivative in $t$. For each tuple in the test, the same multiplier $\rho$ must work for every coordinate.
