# Scope and audit record

The [University of Houston–Downtown registry](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/conjectures.json) lists entry 402 as closed by counterexample. Its [comments](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/comments.json) record Jiaxiang Du and Benjamin Senk. See [Du's graph](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/ce402.png) and [Senk's 11-vertex example and unbounded family](https://github.com/benjaminsenk/conjectures/tree/main/graph-theory/chapter-01-wowii-402). The unrestricted disproof and unbounded separation in general graphs predate this work.

A search by conjecture number and by the two domination parameters found no earlier matching regular minimum-order theorem. Equivalent formulations, non-indexed work and unpublished submissions could have been missed.

The paper treats connected simple regular graphs of order greater than two. Each vertex then has at least two neighbours and both correction terms in the original statement vanish. The [finite calculation](minimum.md) handles a total dominating pair. Section 2 of the paper covers larger total dominating sets.

| Order | Degree | Primary CNF clauses | Alternate CNF clauses | Replayed additions |
|---:|---:|---:|---:|---:|
| 12 | 6 | 25,956 | 50,616 | 5,989 |
| 14 | 7 | 64,002 | 131,550 | 75,241 |
| 15 | 8 | 94,572 | 201,174 | 144,465 |

The primary traces derive an empty clause in each case. Kissat independently reports UNSAT for the alternate encoding. Both share the mathematical reduction. An error in that reduction would not be detected by agreement of the solvers. The Lean witness tests and Python enumeration both exclude every four-set at order 16. The order-16 example in the infinite family is a different graph with γ₂ = 4.

These checks were run during preparation of the manuscript. They do not constitute an external referee report.
