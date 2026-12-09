# Contributing

This binder is an educational reference. Changes are welcome when they preserve
the document's structure, notation, and build behavior.

## Content preservation

- Do not reflow paragraphs, normalize notation, rename labels, or restyle tables
  and boxes as part of an unrelated change. Keep diffs minimal and localized.
- Preserve the physics sign convention `\Delta U = Q - W_{\text{by}}` used
  throughout the binder. If a problem defines work on the system, convert it
  explicitly and keep subscripts on every `W`.
- Preserve SI units and the existing `siunitx` usage. Use `\si{...}` and
  `\SI{...}{...}` rather than hardcoded unit text or degree symbols.
- Keep stable public labels (`chap:*`, `sec:*`, `fig:*`, `tab:*`, `eq:*`,
  `ex:*`, `app:*`). If you must rename a label, update every reference in the
  same change.
- Edit canonical sources under `chapters/`, `frontmatter/`, or
  `config/preamble.tex`. Do not move content back into the root document.
- Do not edit generated files (`.aux`, `.toc`, `.idx`, `.ind`, `.log`, `.pdf`,
  `.synctex.gz`, and other build outputs). They are ignored and reproducible.

## Scientific corrections

Factual corrections need a verifiable source, not memory or a hunch.

- Cite the source in the pull request: textbook, standards document, or a
  reputable technical reference, with enough detail to check the claim.
- Do not invent authors, years, constants, page ranges, or historical dates.
- If a correction changes a worked example, show the corrected arithmetic and
  the affected final answer.
- If you cannot verify a claim, open a content-correction issue instead of
  guessing.

## Build requirements

- No shell escape. Do not add `-shell-escape`, `\write18`, piped input, or
  package behavior that executes external code.
- Do not change the engine, class options, package load order, or index
  workflow.
- Build locally before opening a pull request:

  ```bash
  latexmk -pdf -file-line-error -halt-on-error -interaction=nonstopmode ThermodynamicsBinder.tex
  ```

- Confirm `build/ThermodynamicsBinder.pdf` exists, the page count is stable, the
  table of contents and subject index are intact, and there are no `??` markers
  or undefined references/citations.
- Review the rendered PDF pages you changed, plus the title page, table of
  contents, and any affected chapter opening.

## Baseline warnings

The build intentionally preserves these pre-existing warnings:

- One `siunitx` notice about the `physics` package and `\qty`.
- Underfull and overfull box warnings from the existing layout.
- A font-shape substitution warning for bold small caps.

Do not suppress these globally or rewrite content to remove them in an
unrelated change. Report any new warning category or a meaningful count change
in the pull request.
