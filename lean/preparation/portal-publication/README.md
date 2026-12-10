# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barturén–Oliveira–Trevisan Conjecture 7.3 on the last midrange crossing of a tree

## Original statement

    Prove that for every $\delta>0$, uniformly over finite trees $T$ with $p\le k_n-1$ and $\theta_{j(T)}(F_2)\le-\delta$,
    $$
    1-\alpha_0(T)=\frac{2}{2-n\,\theta_{j(T)}(F_2)}+o(1/n)
    \qquad(n\to\infty).
    $$
    Equivalently, for every $\delta>0$ and $\varepsilon>0$ there is a single $N$ such that every such tree of order $n\ge N$ satisfies
    $$
    \left|(1-\alpha_0(T))-\frac{2}{2-n\,\theta_{j(T)}(F_2)}\right|\le\frac{\varepsilon}{n}.
    $$

## Source or original work

    Elvia P. Barturén, Elismar R. Oliveira, and Vilmar Trevisan, The midrange Aα-eigenvalue of a tree: a sharp threshold beyond α = 1/2, arXiv:2611.36281v1 (26 November 2026), §7, Conjecture 7.3 (First-order law), printed and PDF p. 25.

## Definitions and assumptions

    Let $T$ be a finite simple undirected tree of order $n\ge2$ with $p$ leaves, so $p$ counts vertices of degree one. Put $k_n=\lceil n/2\rceil$ and $j(T)=k_n-p$. Let $V_2=\{v\in V(T):\deg_T(v)=2\}$ and $F_2=T[V_2]$, retaining every edge of $T$ between two vertices in $V_2$. The eigenvalue $\theta_j(F_2)$ is the $j$th smallest eigenvalue of the real adjacency matrix of $F_2$, counted with multiplicity. Lemma 3.9 gives $1\le j(T)\le |V_2|$ for $n\ge3$ and $p\le k_n-1$.
    
    Let $A(T)$ and $D(T)$ be the real adjacency and diagonal degree matrices. For $A_\alpha(T)=(1-\alpha)A(T)+\alpha D(T)$, let $\widehat\lambda_\alpha(T)$ be its $k_n$th smallest eigenvalue, counted with multiplicity, and write $d_\alpha=\operatorname{tr}(A_\alpha(T))/n=\alpha(2-2/n)$. Define
    $$
    S(T)=\{\alpha\in[1/2,1]:\widehat\lambda_\alpha(T)\le d_\alpha\},
    \qquad \alpha_0(T)=\max S(T).
    $$
    The order threshold $N$ may depend on $\delta$ and $\varepsilon$.
