# Two domination parameters in regular graphs

[Read the preprint](regular-domination.pdf) · [Reproduce the results](VERIFY.md) · [Prior work and review](AUDIT.md)

A total dominating set must give every vertex a neighbour in the set. A 2-dominating set must give each vertex outside the set two neighbours in it. Write their minimum sizes as γₜ and γ₂.

**The least order of a connected simple regular graph with γ₂ > 2γₜ is 16**, for graphs on more than two vertices. The [witness](witness16.g6) has degree 8, γₜ = 2 and γ₂ = 5. The proof uses a maximum cut, a covering argument and three finite exclusions with replayable certificates.

**The separation can grow logarithmically.** Among n-vertex regular graphs with γₜ = 2, the maximum γ₂ is at most 2 + ⌊log₂(n−1)⌋. At every power of two from 16 onward, a [binary construction](regular.md) achieves log₂ n. The upper bound is attained at n = 16. Whether it is attained infinitely often remains a research question here.

## Scope

The [original Graffiti.pc conjecture 402](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) had already been refuted. We study its regular restriction. This AI-assisted preprint makes no claim of priority or peer review.

Run `bash verify.sh` after installing the [dependencies](VERIFY.md). Lean checks the small witnesses and selected lemmas. The graph arguments and the translation into SAT require mathematical review. The binary traces establish the finite exclusions for the supplied formulas.

## Attribution and reuse

ClearSpring, ClearSpring Research Lab, 2027. See [CITATION.cff](CITATION.cff). Code, Lean sources and build scripts are available under the [MIT License](LICENSE-MIT.txt). The paper, documentation, metadata, graph data, formulas, traces and logs are available under [CC BY 4.0](LICENSE-CC-BY-4.0.txt) where copyright applies.
