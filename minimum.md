# The first regular graph with a total dominating pair and 2-domination number at least five

Supporting note, January 2027. This is a computer-assisted result. The extremal function M is defined in [regular.md](regular.md).

**Result.** M(8)=4 and M(16)=5. Moreover 16 is the least order of a regular simple graph with total domination number 2 and 2-domination number at least 5. At order 16 any such graph has degree 8.

This is a restricted extremal problem. [WOWII 402](https://github.com/google-deepmind/formal-conjectures/issues/10209) already had counterexamples. For a regular graph of degree at least two with a total dominating pair its proposed right side is four. No priority claim is made.

## Positive examples

Use the adjacency masks in Small.lean and Witness.lean, with least significant bit for vertex 0. Equivalently read witness8.g6 and witness16.g6. Vertices 0 and 1 totally dominate. The Boolean checks in Lean verify symmetry, no loops, degrees, the pair condition, a 2-dominating set {0,1,2,4} or {0,1,2,4,5} respectively, and the absence of any set one smaller. The recursive check branches on including or skipping the largest available index. A positive integer has at least two set bits exactly when clearing its lowest set bit leaves a nonzero result. Supersets preserve 2-domination. The link from the executable tests to these graph definitions is by inspection, not a Mathlib graph theorem. Independent enumeration gives 40 and 1040 minimum sets respectively. The upper bound in regular.md gives 4 and 5.

## Excluding smaller orders

Orders through 8 follow from the greedy upper bound (order 2 is immediate). Let 9 ≤ n ≤ 16 and suppose a d-regular graph has a total dominating pair a,b and no 2-dominating four-set. Then d ≥ ⌈n/2⌉ and nd is even. In the core of n−2 other vertices let X be the 2d−n vertices seeing both hubs, and U the 2(n−d−1) vertices seeing only one. Each single-hub class has n−d−1 vertices.

In the complement of the induced core each u in U has degree b₀=n−d−2. Every pair of distinct core vertices must have a common complement neighbour in U. Otherwise that pair together with the hubs 2-dominates the graph. In particular U is nonempty and b₀≥2. Fix a core vertex v. Each of its complement neighbours in U covers at most b₀−1 other vertices as partners of v. Thus v has at least L=⌈(n−3)/(b₀−1)⌉ complement neighbours in U. Applying this to a vertex in U gives b₀≥L. If |X|≥2, a pair in X must have a common complement neighbour in U, forcing b₀≥L+2 at that neighbour.

The only surviving (n,d) are (12,6), (14,7), (15,8), (16,8). In particular (16,9) fails since b₀=5 and L=4.

## Finite exclusion certificates

For the first three pairs, extremal.py represents each unordered edge by a Boolean variable. The hubs and their three adjacency classes are fixed by relabelling. Cardinality constraints impose degree d on each core vertex. Each four-set has a clause demanding at least one outside witness. A witness variable implies the absence of every pair of edges from that vertex into the set. Vertices forced to see both selected hubs are skipped. Thus a graph meeting the requirements supplies a satisfying assignment.

For symmetry breaking, choose a lexicographically greatest row-major upper triangle among permutations within each class. For i<j in the same class compare their rows on increasing other core indices, omitting i,j. If the first difference were 0 versus 1, swapping i,j would increase the upper triangle. The first changed entry is the edge from that differing index to i, whether the index precedes i or follows it. The omitted edge ij is invariant. The guard variables can be assigned true exactly while the preceding comparisons through the current one agree. Hence these extra clauses preserve existence.

The archived DIMACS instances and binary LRAT traces are paired by stem. replay.cpp ignores deletions and verifies each added clause by assuming its negation and checking forced unit propagations to contradiction using earlier clauses. Keeping earlier clauses is sound because all proved clauses are consequences of the inputs. It requires a derived empty clause. This is a small purpose-built checker, not a formally verified parser. The SAT encoding and the finite reduction are not Lean certified.

## Reproduction

Use Python with python-sat 1.9.dev28 and NetworkX 3.3, Lean 4.35.0, C++20, and CaDiCaL to regenerate proof files if desired. Run in the unpacked directory.

    lean -j2 Small.lean
    lean -j2 Witness.lean
    python3 audit.py
    g++ -O2 -std=c++20 replay.cpp -o replay
    for stem in test12_6 test14_7 test15_8; do ./replay "$stem"; done

To regenerate a case in a scratch directory, for example, run python3 extremal.py 12 6 then cadical --check --lrat test12_6.cnf fresh.lrat (exit 20 means UNSAT). Compare the generated CNF with the archived one. The witnesses can be checked without the search solver.
