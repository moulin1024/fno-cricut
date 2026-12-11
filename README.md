# Complexity Barrier of Fixed-Depth Fourier Neural Operators on High-Contrast Elliptic PDEs (ICML LaTeX Repo)

## Repository Structure

- `main.tex` — Top-level ICML 2026 manuscript (`\usepackage{icml2026}` for anonymous review; switch to `[preprint]` or `[accepted]` as needed).
- `sections/` — Modular section files:
  - `00_abstract.tex`
  - `01_introduction.tex`
  - `02_preliminaries.tex`
  - `03_complexity_barriers.tex`
  - `04_numerical_experiments.tex`
  - `05_discussion_conclusion.tex`
  - `06_appendix.tex` (Appendices A–D)
- `references.bib` — Complete BibTeX bibliography.
- `figures/` — Vector PDF figures synced from `../experiments/figures/`.
- `Makefile` — One-command build using MPCDF `texlive/2026`.

## Building the PDF on Raven

```bash
module load texlive/2026
make sync-figs
make
```
