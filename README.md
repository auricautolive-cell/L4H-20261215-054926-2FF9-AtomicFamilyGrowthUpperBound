# Growth bound for atomic families

## Original statement

As $k\to\infty$, $t_d(k)\le k^{dk}\exp((1-\log((d+1)!)+\eta+o(1))k)$.

## Source or original work

Oren Dubin and Yuval Peled, arXiv 2612.01128v1, Lemma A.1.

## Definitions and assumptions

Fix $d\ge2$. On $d+1$ vertices the only atomic family consists of the full set. On larger sets it is a union of two atomic families on proper subsets covering the set and intersecting in $d$ vertices. On $[k]$ let $t_d(k)$ count atomic families and $a_d(k)$ those with each vertex in at least two members. For $0<\beta<1/2$ put $h(u)=(d-1)\frac{u}{1-u}\log u-2\log(1-u)$, $\eta=\max\{h(\beta),h(2\beta)\}$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

On the structure of minimally weakly saturated graphs for cliques

https://arxiv.org/pdf/2612.01128v1

File SHA-256: 51c21ee4707a66bd6eb135613aa00a86d2664fbfb0854def745dc75ebb2b794b

p. 20, Lemma A.1

Lemma A.1. For every fixed 0 <β <1/2,
td(k) ≤kdkexp (1−log((d+ 1)!) + ηd(β) + o(1))k .
