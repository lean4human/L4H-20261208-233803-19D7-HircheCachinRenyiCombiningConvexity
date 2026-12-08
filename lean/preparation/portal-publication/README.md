# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hirche's Conjecture IV.18 on Cachin Rényi information combining

## Original statement

    For the scalar combining function
    $$G_\alpha(x,y)=h_\alpha\bigl(h_\alpha^{-1}(x)\ast h_\alpha^{-1}(y)\bigr),$$
    prove that there exists a real order threshold $1<\widehat\alpha<1.3863$ such that both assertions hold.
    
    - For every real $0<\alpha<\widehat\alpha$ and every fixed $y\in[0,\log 2]$, the function $x\mapsto G_\alpha(x,y)$ is convex on $[0,\log 2]$.
    - For every real $\alpha\ge 2$ and every fixed $y\in[0,\log 2]$, the function $x\mapsto G_\alpha(x,y)$ is concave on $[0,\log 2]$.
    
    By symmetry these properties hold in each variable separately.

## Source or original work

    Christoph Hirche, Rényi Bounds on Information Combining, arXiv:2004.14408v1 (29 April 2020), DOI 10.48550/arXiv.2004.14408. Section IV-D, Conjecture IV.18, Eq. (88), printed and PDF p. 10, with Eq. (78) and the separate convexity premise in Theorems IV.14–15. This is the full existential conjecture, with the Shannon order as in Eq. (14).

## Definitions and assumptions

    Use natural logarithms and positive finite real Rényi orders $\alpha>0$. For $p\in[0,1]$ define the binary Rényi entropy by
    $$h_\alpha(p)=\begin{cases}
    -p\log p-(1-p)\log(1-p),&\alpha=1,\\
    \dfrac{\log(p^\alpha+(1-p)^\alpha)}{1-\alpha},&\alpha\ne1.
    \end{cases}$$
    The Shannon value uses the convention $0\log 0=0$. The inverse $h_\alpha^{-1}$ is taken on the increasing probability branch $[0,1/2]$, with entropy range $[0,\log 2]$. Binary convolution is $p\ast q=p(1-q)+(1-p)q$. Convexity and concavity include the endpoints of the entropy interval.
