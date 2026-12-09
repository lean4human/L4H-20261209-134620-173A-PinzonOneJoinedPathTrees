# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pinzon et al.’s classification question for trees formed by 1-joining paths

## Original statement

    Give a classification, up to graph isomorphism, of the finite trees that can be formed by 1-joining paths. Prove that such a presentation of $G$ exists if and only if there is a simple path in $G$ and a subset $C$ of its edges with the following properties. Write $d(v)$ for the degree in $G$ and $c(v)$ for the number of edges of $C$ incident to $v$.
    
    - For minimum block order $m=1$, require $d(v)-c(v)\le 2$ for every $v$, with $c(v)=2$ allowed only when $d(v)=2$.
    - For minimum block order $m=2$, require $c(v)\le 1$ and $1\le d(v)-c(v)\le 2$ for every $v$.
    
    If a join is required, also require $C\ne\varnothing$. If a single block is allowed, $C$ may be empty. The equivalence is to hold for both minimum block orders and both conventions on requiring a join.

## Source or original work

    Daniel Pinzon, Daniel Pragel, Joshua Roberts, Zack Marshall, and Olivia Strain. Monoid Representation of the Determinants of the Adjacency Matrices of 1-joined Path Graphs. arXiv:2611.34794v1 (2026). §6, p. 9, “Which trees can be formed by one-joining paths? Can we classify those trees?” The attachment rule is in §1, p. 2.

## Definitions and assumptions

    Let $G$ be a finite nonempty simple tree. A presentation partitions its vertices into an ordered chain of $k+1$ induced paths for some $k\ge 0$. Each block has order at least $m$ and an arbitrary bijection from its vertices to the consecutive labels starting at $1$. Between consecutive blocks there is exactly one edge, from the largest label of the earlier block to label $1$ of the next. These are all the interblock edges. Requiring an actual join means $k>0$.
