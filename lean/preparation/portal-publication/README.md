# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Multiplicity of minus one for Eulerian polynomials of oriented complete multipartite graphs

## Original statement

    Let $D$ be any orientation of a finite complete multipartite graph, and let $r$ be the number of parts of odd size. Show that
    $$
    \operatorname{mult}(A_D(t),-1)=\left\lfloor\frac{r}{2}\right\rfloor.
    $$

## Source or original work

    Kyle Celano, Nicholas Sieger and Sam Spiro, Eulerian Polynomials for Digraphs, arXiv:2309.07240v2, Section 6, Conjecture 6.4, p. 34. DOI 10.5070/C65165026.

## Definitions and assumptions

    Let $V$ be the vertex set and let $n=|V|$. A complete multipartite graph has a partition of $V$ into nonempty parts, with an edge between every two vertices in different parts and no edges within a part. An orientation $D=(V,E)$ gives each edge exactly one direction. Let $[n]=\{1,\ldots,n\}$. For each bijection $\sigma\colon V\to[n]$, let $\operatorname{des}_D(\sigma)$ count the arcs $u\to v$ with $\sigma(u)>\sigma(v)$. Define
    $$
    A_D(t)=\sum_{\sigma\colon V\overset{\sim}{\to}[n]} t^{\operatorname{des}_D(\sigma)}.
    $$
    Here $\operatorname{mult}(A_D(t),-1)$ is the multiplicity of $-1$ as a root of $A_D(t)$, with value zero if $A_D(-1)\ne 0$.
