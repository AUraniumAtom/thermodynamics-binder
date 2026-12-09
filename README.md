# Thermodynamics Binder

A complete Science Olympiad Division C Thermodynamics reference binder for the
2026--2027 season. The document covers theory, exact mathematical formulations,
State/National extensions, worked examples, historical context, reference data,
competition traps, a diagnostic practice test, and a two-page quick equation
sheet.

The binder is built with pdfLaTeX from a single root document that includes a
modular source tree. Generated files never live in version control.

## Prerequisites

- A LaTeX distribution: [MiKTeX](https://miktex.org/) or
  [TeX Live](https://tug.org/texlive/) (TeX Live 2026 or newer recommended).
- `latexmk` and `makeindex` (both ship with the distributions above).
- The LaTeX packages loaded by `config/preamble.tex` (MiKTeX installs missing
  packages on demand).

## Build

From the repository root:

```bash
latexmk -pdf -file-line-error -halt-on-error -interaction=nonstopmode ThermodynamicsBinder.tex
```

`.latexmkrc` selects pdfLaTeX and writes every generated file to `build/`.
`latexmk` runs `makeindex` automatically through the `imakeidx` index.

Output: `build/ThermodynamicsBinder.pdf`.

To clean only the generated build tree:

```bash
latexmk -C
```

## Source map

| Path | Purpose |
| --- | --- |
| `ThermodynamicsBinder.tex` | Root document: class, document order, and index only. |
| `config/preamble.tex` | Packages, colors, callout boxes, layout, and math macros. |
| `frontmatter/title-page.tex` | Title page. |
| `frontmatter/how-to-use.tex` | Usage guide and rules summary. |
| `chapters/01-foundations.tex` | Systems, properties, temperature scales, units. |
| `chapters/02-pure-substances.tex` | Phase transitions, phase diagrams, gas laws. |
| `chapters/03-heat-transfer.tex` | Conduction, convection, resistance networks, calorimetry. |
| `chapters/04-processes-and-work.tex` | Boundary work, ideal-gas processes, polytropic paths. |
| `chapters/05-laws-of-thermodynamics.tex` | First through Third Laws, Maxwell relations. |
| `chapters/06-cycles-and-engines.tex` | Efficiency, COP, Carnot and engineering cycles. |
| `chapters/07-radiation.tex` | Planck, Wien, Stefan--Boltzmann, Kirchhoff. |
| `chapters/08-history.tex` | Historical figures and priority. |
| `chapters/09-mathematical-methods.tex` | Scaling, geometry, calculus extensions. |
| `chapters/10-worked-examples.tex` | Extended competition problems. |
| `chapters/11-reference-data.tex` | Constants and material properties. |
| `chapters/12-competition-traps.tex` | High-frequency errors and tips. |
| `chapters/13-practice-test.tex` | Diagnostic test with full solutions. |
| `chapters/14-quick-equation-sheet.tex` | Two-page quick reference. |

The root uses `\input` for every fragment so inclusion stays literal: no extra
page breaks and no per-file auxiliary files. Chapter order, labels, index
entries, and generated-file behavior are preserved from the original binder.

## Editing chapters

- Edit the relevant file under `chapters/`; do not paste content back into the
  root document.
- Keep labels stable. References such as `\cref{chap:cycles}` and
  `\ref{tab:processes_master}` are used across chapters.
- Use the existing macros (`\celsiusdeg`, `\fahrenheitdeg`, `\kelvin`,
  `\si{...}`, `\SI{...}{...}`) instead of hardcoding units or degree symbols.
- Preserve the physics sign convention `\Delta U = Q - W_{\text{by}}` unless a
  passage explicitly states otherwise.
- Run the local build and review the rendered PDF before opening a pull
  request. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Continuous integration

`.github/workflows/build.yml` builds the binder on every pull request, every
push to `main`, manual dispatch, and `v*` tags.

- The build job uses TeX Live 2026 with the same pdfLaTeX/`latexmk` arguments as
  the local build and shell escape disabled.
- It fails if compilation fails, the PDF is missing, or the log reports
  undefined references or citations.
- The PDF is uploaded as the `thermodynamics-binder-pdf` artifact with 30-day
  retention.
- Pre-existing layout and package warnings (underfull/overfull boxes, the
  `siunitx`/`physics` notice, and font-shape substitution) are accepted
  baseline warnings and are not treated as new failures.

## Releases

Pushing an annotated tag that matches `v*` starts a build and then a release
job. The release job downloads the artifact produced by that same build and
publishes a GitHub Release with generated notes and the validated
`ThermodynamicsBinder.pdf` attached.

```bash
git tag -a v2026.1.0 -m "Thermodynamics Binder 2026.1"
git push origin v2026.1.0
```

Never create a release from an unbuilt working tree: the PDF attached to a
release must come from the CI artifact of the tagged commit.
