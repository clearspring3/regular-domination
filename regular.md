# Two total dominators and logarithmic 2-domination in regular graphs

Supporting note, January 1, 2027. Priority unresolved. The proof below is mathematical prose and has not been formally verified.

A total dominating set meets every open neighbourhood. A 2-dominating set D must give each vertex **outside** D at least two neighbours in D. Write their minimum sizes as γₜ and γ₂. Let M(n) maximize γ₂ over simple regular n-vertex graphs with γₜ = 2, for n ≥ 3.

**Theorem.** M(n) ≤ 2 + ⌊log₂(n−1)⌋. For every integer m ≥ 3 there is a connected regular graph of order n = 2^(m+1) and degree n/2 with γₜ = 2 and γ₂ = m+1. Thus at these orders M(n) is either log₂ n or log₂ n + 1. See [the order-16 proof](minimum.md) for attainment of the larger value. In particular limsup M(n)/log₂ n = 1.

## Universal bound

Take a total dominating pair a,b. They are adjacent and their open neighbourhoods cover the graph, so the degree d is at least n/2. In the induced core C obtained by deleting the pair, each closed neighbourhood has size at least d−1. This exceeds |C|/2 unless d=n/2, in which case the two open neighbourhoods are disjoint and each core vertex has exactly one hub neighbour. Then the closed core neighbourhood size is d, again strictly over half.

For a nonempty residual U in C, average the number of members of U covered by a uniformly chosen closed core neighbourhood. By symmetry of adjacency the mean exceeds |U|/2. Choose a maximizer and remove its covered vertices. With u vertices before and u' after, u'+1 ≤ (u+1)/2 by integrality. Starting at n−2, after at most ⌊log₂(n−1)⌋ choices the residual plus one is strictly below two. Add both hubs to the chosen vertices. Each remaining vertex sees a hub and a core choice, as required.

## Construction

Put N=2^m. For even m on the binary vector space of dimension m take the form

    B(x,y) = Σ_i (x_{2i−1} y_{2i} + x_{2i} y_{2i−1}) mod 2

with i from 1 to m/2. Its matrix swaps paired coordinates, hence is invertible, symmetric and has B(x,x)=0. For odd m take the ordinary binary dot product instead. Both forms are symmetric and invertible, with a permutation matrix in the standard basis.

Make two layers L,R each containing every nonzero vector once. Connect distinct core vertices whose labels pair to one, regardless of layer. Each label has N/2 partners in each layer by nondegeneracy. Excluding loops gives core degree N−1 when B(x,x)=1 and N otherwise. Add adjacent hubs a,b with a joined to L and b to R. Each hub has degree N. To regularize we need to delete a cross-layer perfect matching on the labels with B(x,x)=0, preserving all cross edges between standard basis labels.

**Even m.** Every label is eligible. Discard the forbidden edges temporarily in the bipartite cross graph. Each side has 2k+1 vertices for k=N/2−1. The m basis vertices on each side have degree k and all others k+1. As m≤k, every left set of size k+1 contains a vertex of degree k+1. Smaller nonempty sets have ≥k neighbours and larger sets meet the neighbourhood of every right vertex. Hall's theorem applies.

**Odd m.** The eligible labels are the nonzero even-weight vectors. Their subspace before removing zero has orthogonal complement spanned by the all-ones vector, of odd weight. Thus the restricted dot product is nondegenerate. The cross graph on eligible labels is N/4-regular, so it has a perfect matching by Hall's theorem (count incident edges). No standard basis label is eligible.

Only the matching is deleted from the original graph.

The resulting graph is connected, N-regular and totally dominated by a,b. A singleton cannot totally dominate itself.

## Exact value

Choose b and the m standard basis labels in L. A nonbasis label in L sees as many selected basis vertices as its Hamming weight, at least two. In R a basis label retains its one basis partner and a nonbasis label retains at least one after deletion. Both also see b. Hub a sees b and the selected basis vertices. This gives γ₂ ≤ m+1.

For any 2-dominating set D, let S be the distinct selected core labels and T the labels selected in both layers. Write s=|S| and t=|T|. There are s+t selected core vertices. Map each binary vector x to the list of B(x,y) over y in S. Every nonzero vector in the kernel must lie in T, since neither copy sees a selected core vertex and each sees only one hub. Consequently

    2^(m−s) ≤ |kernel| ≤ 1+t     when s ≤ m.

If s+t ≤ m, put k=m−s. Then k+1 ≤ 2^k ≤ 1+t ≤ 1+k. All inequalities are equalities, so k=t is zero or one, the map is onto by counting its image, and T consists exactly of the nonzero kernel elements. In particular s+t=m.

Suppose now that |D| ≤ m. There are no selected hubs. Since m≥3, s>t, so choose a singly selected label. By surjectivity some x has pairing one with that label and zero with every other selected label. Both copies see at most one selected vertex, forcing x into T despite its nonzero image. This contradiction proves γ₂=m+1.

**Cost of requiring the distinguished pair.** The kernel estimate alone shows s+t≥m, even when both hubs are selected. Thus the minimum under that constraint is m+2, attained by adding a to the displayed witness. This rules out improving the general bound by always including the given pair. It does not settle the unrestricted maximum M(n).

## Formal checks

Lower.lean verifies the two abstract counting inequalities and the greedy stopping recurrence in Lean 4.35.0 with Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679. Run `lake env lean -j2 /absolute/path/to/Lower.lean` in that Mathlib environment. See lean.log for axiom output. The graph construction, matching existence, derivation of the forced-label hypotheses, and averaging step are still prose.

## Scope and provenance

[WOWII 402](https://github.com/google-deepmind/formal-conjectures/issues/10209) already has counterexamples. See also [Palomar](https://delphi.science/r/palomar/PALOMAR-2026-12-15-000005). In our graphs the two correction counts vanish because every vertex has the same degree greater than one. The proposed right side is 4, so the excess is m−3. The research question here concerns the maximum under regularity and γₜ=2. The binary symplectic graph, Hall's theorem and greedy covering are standard ingredients. A search for prior work on the combination is incomplete. No claim of priority is made.

## Reproduction

From this directory with Python 3, NetworkX and OR-Tools installed, run without optimization flags.

    nice -n 15 python3 regular.py
    nice -n 15 python3 check.py

The first script builds graph6 files at orders 16 through 512 in powers of two. It exhausts 560 triples, 35,960 four-subsets and 7,624,512 five-subsets at orders 16, 32 and 64 respectively. Supersets preserve 2-domination. The second reloads those files and checks degrees, total domination and explicit witnesses. For the first two orders it independently minimizes the sum of Boolean vertex variables subject to 2x_v + Σ_{u adjacent v} x_u ≥ 2. Matching choices and optimal witnesses may vary.

For an independent test run `nice -n 15 python3 sat.py` with python-sat 1.9.dev28. For every vertex v and each neighbour w the clause requires v or a neighbour other than w. Since degrees are positive, all clauses hold precisely for 2-dominating sets. CaDiCaL checks feasibility at m+1 and infeasibility at m for m=3,4,5. See sat.log and quick.log. These solver outputs are cross-checks, with no archived UNSAT certificates.
