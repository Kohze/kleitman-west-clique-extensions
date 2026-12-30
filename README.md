# Optimal clique extensions in Johnson graphs

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.1.0](https://github.com/Kohze/kleitman-west-clique-extensions/releases/tag/v1.1.0) · [Correspondence](mailto:robin@vaionex.com)

[PDF](https://github.com/Kohze/kleitman-west-clique-extensions/releases/download/v1.1.0/Optimal-Clique-Extensions-in-Johnson-Graphs.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-clique-extensions/blob/v1.1.0/Optimal-Clique-Extensions-in-Johnson-Graphs.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-clique-extensions/blob/v1.1.0/Optimal-Clique-Extensions-in-Johnson-Graphs.bib) · [Download all files](https://github.com/Kohze/kleitman-west-clique-extensions/releases/download/v1.1.0/Optimal-Clique-Extensions-in-Johnson-Graphs-source.zip)

An exact finite extension formula for shifted families and an improved frontier bound for every shifted optimum at fixed rank.

The finite extension and deletion criteria are independent. The asymptotic part uses the companion decomposition with an ineffective starting dimension.

## Changes in v1.1.0

Adds signed extension and deletion tests and a versioned link to the companion search paper. [Previous edition](https://github.com/Kohze/kleitman-west-clique-extensions/releases/tag/v1.0.0).

## Formal checks

The checks cover contact counts, two comparison identities and algebra for limiting costs. The combinatorial maps and asymptotic arguments remain on paper.

[CliqueLines.lean](https://github.com/Kohze/kleitman-west-clique-extensions/blob/v1.1.0/lean/CliqueLines.lean) (18)

The [Lean log](https://github.com/Kohze/kleitman-west-clique-extensions/blob/v1.1.0/evidence/lean.txt) records 18 axiom reports, module source hashes and the kernel replay. The formalized declarations cover selected steps.

## Reproduce the checks

First check the unmodified source archive from its top-level directory with `python -B verify.py`. This verifies the manifest and the recorded reports. Use a fresh copy for the remaining commands because some regenerate files. Use Python 3.11 with assertions enabled. The original numerical checks use only the standard library.

```text
python -B checks/clique_lines.py
```

The program constructs every allowed record description in the stated test range and compares extensions and deletions with exhaustive searches on the smallest grounds.

To repeat the kernel replay, use Lean 4.34.1 with a [built Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) including dependencies in .lake/packages. The optional argument `--prefix` accepts the Lean installation directory containing bin.

```text
python -B checks/replay.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Additional checks in v1.1.0

Run from the [audit directory](https://github.com/Kohze/kleitman-west-clique-extensions/tree/v1.1.0/audit) of a fresh source copy using Python 3.11 with assertions enabled. The output files are supplied. Some commands regenerate them.

The extra calculations use the versions in [requirements.txt](https://github.com/Kohze/kleitman-west-clique-extensions/blob/v1.1.0/requirements.txt). The finite comparisons test centered scores by direct incidence counts. They do not prove the asymptotic statements.

```text
python -B residuals.py
```

## Build the paper

Run the following command three times with a TeX installation including newtx and microtype.

```text
pdflatex -interaction=nonstopmode -halt-on-error Optimal-Clique-Extensions-in-Johnson-Graphs.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
