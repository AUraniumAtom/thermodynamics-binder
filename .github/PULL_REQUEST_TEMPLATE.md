## Summary

Describe the change and the chapter or section it affects.

## Type of change

- [ ] Scientific content correction
- [ ] New worked example or explanation
- [ ] Build or tooling change
- [ ] Documentation only

## Content-preservation checklist

- [ ] I edited the canonical fragment under `chapters/`, `frontmatter/`, or
      `config/preamble.tex`, not the root document.
- [ ] I kept existing labels stable, or updated every reference to a renamed
      label.
- [ ] I preserved the sign convention `\Delta U = Q - W_{\text{by}}` and the
      existing SI/`siunitx` conventions.
- [ ] I did not reformat unrelated text or restyle tables and boxes.

## Verification

- [ ] Local build succeeds:
      `latexmk -pdf -file-line-error -halt-on-error -interaction=nonstopmode ThermodynamicsBinder.tex`
- [ ] `build/ThermodynamicsBinder.pdf` exists and the page count is stable.
- [ ] No `??` markers and no undefined references or citations.
- [ ] I reviewed the rendered pages I changed.
- [ ] No new warning categories or unexpected warning-count changes.

## Sources (content changes only)

List the verifiable sources for any factual correction.

## Notes

Anything reviewers should know, including pre-existing warnings left unchanged.
