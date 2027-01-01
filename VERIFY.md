# Reproducing the minimum-order result

Read regular-domination.pdf first. This is a research preprint. No claim of priority or complete formal verification is made.

On Linux run `nice -n 15 bash verify.sh` from the extracted directory. This uses g++ with C++20, sha256sum, Python 3.10 or later with NetworkX 3.3 and python-sat 1.9.dev28, Kissat 4.0.5, and elan with Lean 4.35.0 installed. Do not use Python optimization flags. The script needs no network access if these dependencies are installed.

The script verifies file hashes, regenerates the three formulas byte for byte, and checks each binary proof with replay.cpp. It then solves a separate encoding with Kissat. The primary formulas use PySAT degree constraints, maximal row comparisons and one indicator per possible witness. The alternate formulas forbid oversized neighbour and non-neighbour subsets directly, use minimum row comparisons, and express failure by choosing an outside vertex and three absent edges to the four-set. Both reductions use the same mathematical case split. Their agreement does not certify the case split itself.

The Python audit compares graph6 files to masks in the Lean sources and enumerates subsets. The Lean checks cover the finite examples and arithmetic reductions, with no Mathlib dependency. The full graph-theoretic proof is in the paper. The original traces came from CaDiCaL 3.1.1 with --check --lrat. They can be checked without installing CaDiCaL.

For the infinite family read regular.md. Optional checks in Lower.lean use the Mathlib revision indicated there. The scripts regular.py, check.py, and sat.py are supplementary. They require OR-Tools 9.15.6755 for check.py. They are not required to establish the finite exclusions. Run optional generators in a copy to preserve the manifest.

Build the paper by running `pdflatex -halt-on-error regular-domination.tex` twice with Latin Modern, geometry, amsmath, amsthm, amssymb, booktabs, xcolor, fancyhdr and hyperref installed.
