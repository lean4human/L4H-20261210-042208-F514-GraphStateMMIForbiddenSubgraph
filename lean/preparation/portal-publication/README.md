# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Forbidden-Subgraph Conjecture for Monogamy of Mutual Information in Graph States

## Original statement

    Let $G$ be a finite simple undirected graph whose graph state $\lvert G\rangle$ violates monogamy of mutual information (MMI). The conjecture asserts that a finite sequence of local complementations transforms $G$ into a graph $H$ containing an induced four-vertex star $K_{1,3}$, and that $H$ is a generalized star for some partition of its vertex set.
    
    In the partition described by the authors, the three leaves of the induced star form the three singleton outer parts, and all other vertices form the central part.

## Source or original work

    Jesus Fuentes, Cynthia Keeler, William Munizzi and Jason Pollack, “Monogamy of Mutual Information in Graph States,” arXiv:2511.19585v1 (24 November 2025), DOI 10.48550/arXiv.2511.19585. §4.4, Conjecture 1 (Forbidden-Subgraph), printed p. 30 (PDF p. 32). See §2.2, Eq. (2.5), §2.4, Eqs. (2.18)–(2.20), §4.2 for generalized stars, and §4.3.2, Eq. (4.17) and the next paragraph for the induced star and its partition.

## Definitions and assumptions

    For each $A\subseteq V(G)$, the entropy $S_G(A)$ of that qubit subsystem is the rank over $\mathbb{F}_2$ of the adjacency submatrix with rows in $A$ and columns in $V(G)\setminus A$.
    
    A violation of MMI means there exist pairwise disjoint $I,J,K\subseteq V(G)$ for which
    
    $$S_G(I\cup J)+S_G(I\cup K)+S_G(J\cup K)< S_G(I)+S_G(J)+S_G(K)+S_G(I\cup J\cup K).$$
    
    Local complementation at a vertex toggles adjacency for each pair of distinct neighbors of that vertex. In an induced four-vertex star, the center is adjacent to three distinct leaves, which are pairwise nonadjacent.
    
    In a generalized-star partition, the central part and the nonempty outer parts partition the vertex set. No edge joins different outer parts, and each outer part has an edge to the central part.
