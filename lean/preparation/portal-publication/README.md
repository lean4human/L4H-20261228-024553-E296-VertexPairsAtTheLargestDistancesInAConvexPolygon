# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counting vertex pairs at the largest distances in a convex polygon

## Original statement

    Let $P$ consist of $n$ points in convex position in the Euclidean plane. Write $d_1>\cdots>d_s$ for the distinct distances between different points of $P$. For every integer $1\le k\le s$, at most $kn$ unordered pairs of distinct points of $P$ have distance at least $d_k$.

## Source or original work

    Paul Erdős, László Lovász and Katalin Vesztergombi posed the edge bound in their paper on the graph of large distances. Filip Morić and David Pritchard restate it as Conjecture 1.2 and prove partial bounds. Felix Christian Clemen, Adrian Dumitrescu and Dingyuan Liu study the existence of a distance of low multiplicity. Ziyu Neroli studies a separate coloring conjecture in higher dimensions.

## Definitions and assumptions

    Each point of $P$ lies outside the convex hull of the other points. Each distance has one rank, regardless of how often it occurs. If $m_i$ counts the unordered pairs at distance $d_i$, the count in the claim is $m_{\le k}=\sum_{i=1}^k m_i$. All pairs at the cutoff distance count.
