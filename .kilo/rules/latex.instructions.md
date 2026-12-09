---
name: LaTeX
description: Project-preserving rules for creating, editing, debugging, building, and reviewing LaTeX documents, packages, and classes.
applyTo: '**/*.tex, **/*.ltx, **/*.sty, **/*.cls, **/*.bib, **/*.bbx, **/*.cbx, **/*.dtx, **/*.ins'
---

# LaTeX agent instructions

## Scope and precedence

- Applies to any LaTeX work: articles, reports, books, theses, slides, posters, letters, multilingual documents, bibliographies, indexes/glossaries, and package/class development.
- These rules govern behavior; they do not prescribe a document type, engine, class, or toolchain. Where a rule conflicts with the project's documented conventions, the project wins.
- Precedence: explicit user instruction > repository/CI/build documentation > these rules > personal preference. If two project sources conflict, stop and ask instead of choosing silently.
- Preserve the existing project by default: engine, class/template, package set and load order, bibliography backend, encoding, notation, structure, style, build configuration, and generated-file workflow **must** not change to satisfy a generic preference.
- Read the project's own rules (README, CONTRIBUTING, `Makefile`, CI configuration, publisher/template docs) before applying anything here.

## Operating workflow

1. Inspect: read the root document, every file you will touch, and the build files.
2. Establish a baseline: run the project's build when practical and record existing errors and warnings.
3. Edit minimally: change only what the task requires.
4. Validate: rebuild, compare against the baseline, inspect output where tools allow.
5. Report: changed files, commands actually run, results, pre-existing versus new issues, and anything unverified.

## Inspect before editing

Identify and record:

- The true root document (the one containing `\documentclass`) and the include graph.
- Magic comments (`% !TEX root`, `% !TEX program`, `% !TEX encoding`), editor settings, `.latexmkrc`, `Makefile`, build scripts, and CI jobs.
- Engine (pdfLaTeX, XeLaTeX, LuaLaTeX, ...), class and its options, document language(s), and encoding.
- Loaded packages and their order, especially packages that must load last or in pairs.
- Bibliography backend (`bibtex` with `natbib`, `biber` with `biblatex`), index/glossary tools (`makeindex`, `xindy`, `glossaries`), and generated-file expectations.
- Existing wrapper commands and output-directory conventions.

When editing a fragment, read the root too: its validity depends on the preamble and on counters and macros defined elsewhere.

Baseline build:

- Run the documented build first. If none exists, use `latexmk` when available, selecting the project's existing engine and bibliography workflow.
- Separate pre-existing failures and warnings from regressions. Never attribute an old error to your change, and never hide it.
- If no safe build is possible (no toolchain, missing dependencies, missing assets), continue with static review only and disclose what you could not verify.

Clarify with the user before: semantic rewrites, engine/class/backend migration, broad reformatting, adding dependencies, deleting or renaming public labels/keys/files, or any other consequential ambiguity.

## Safe source editing

- Preserve meaning, stable public labels and citation keys, project conventions, comments, line endings, and unrelated formatting. Do not reformat untouched regions.
- Edit canonical sources, not generated artifacts (`.aux`, `.bbl`, `.bcf`, `.toc`, `.idx`, `.ind`, `.glo`, and `.sty`/`.cls` files generated from `.dtx`), unless the project explicitly tracks those artifacts as inputs.
- Keep diffs minimal and localized; match surrounding style instead of imposing a new one.

### Encoding and engine

- Preserve the project's encoding declaration and engine.
- Do not add `inputenc`/`fontenc` to a `fontspec` (XeLaTeX/LuaLaTeX) project, and do not add `fontspec` to a pdfLaTeX project.
- Do not change encoding, font encoding, or engine to fix a single glyph; solve the local problem or ask.
- Use UTF-8 for new files only when the project already uses UTF-8.

### Paths and modularity

- Use relative, portable paths (`\graphicspath`, `\input`, `\bibliography`). Do not introduce absolute or machine-specific paths.
- Do not reorganize the document tree, split or merge files, or change the include strategy unless the task requires it.
- Respect the difference between `\input` (literal inclusion, no page break, nestable) and `\include` (page break, own `.aux` file, not nestable, honors `\includeonly`); do not substitute one for the other casually.
- Do not `\include` from within an included file, and do not `\input` a file that is included elsewhere without checking for duplicate labels.

### Labels, references, citations, captions

- Place `\label` after the counter it names has been set: after `\caption` for figures and tables, after `\section`/`\chapter` for sections, and with the equation for equations.
- Use unique, descriptive labels that follow the project's naming scheme. Before renaming or deleting a label or citation key, update every dependent reference or citation command (`\ref`, `\eqref`, `\autoref`, `\cref`, `\cite`, `\parencite`, `\footcite`, and the like), and search the whole project for the old name.
- Use the project's existing referencing and citation commands. Do not mix `biblatex` and `natbib` commands, and do not mix Biber and BibTeX workflows.
- Do not invent bibliographic metadata: no fabricated entries, authors, years, DOIs, or page ranges. If a source is missing, flag it instead of guessing.
- Keep caption text meaningful and consistent with the project; do not reword captions beyond what the task requires.

### Math

- Preserve existing notation, macros, and operator definitions; use the project's macros instead of re-deriving expressions.
- Prefer `amsmath`/`mathtools` facilities that are already loaded: `align`, `gather`, `multline`, `cases`, `\text`, `\operatorname`, `\DeclareMathOperator`.
- Do not use `$$ ... $$` or `eqnarray`; use the project's established display environment.
- Use `\text{}` for words in math, `\mathrm`/`\operatorname` for upright operators, and `\cdot`/`\times` deliberately.
- Do not introduce a new math package solely for a stylistic rewrite.

### Figures, floats, tables, graphics, TikZ

- Keep `\caption` before `\label` inside a float. Use `\centering` rather than a `center` environment inside figures and tables unless the project does otherwise.
- Use relative graphic paths already configured by `\graphicspath`. Do not convert, re-encode, or move assets unless asked.
- Choose placement hints from `htbp`. Do not force `[H]` or otherwise override float behavior as a generic fix.
- Float rules are conditional: in classes whose floats behave differently (for example `beamer` frames or posters), follow the class's idioms and do not apply article-style float rules.
- Size graphics and tables to the text width with `width=`, `\linewidth`, or the project's conventions; avoid scale factors that overflow or make text unreadable.
- Preserve existing table packages (`booktabs`, `tabularx`, `longtable`, ...) and conventions; do not restyle a table wholesale.
- For TikZ, preserve existing libraries, styles, and coordinates; scope changes locally and avoid redefining global styles.
- Do not add `float`, `subcaption`, or similar packages merely to fix one placement or caption.

### Typography and localization

- Respect existing `babel`/`polyglossia` setup, language switching, and hyphenation. Do not load a second language package or change language options.
- Use the project's quoting mechanism (`csquotes`, language-specific shorthands, or literal quotes) consistently. Do not introduce `csquotes` into a project that does not use it without approval.
- Use `siunitx` (when present) or the project's unit conventions for quantities; do not hardcode inconsistent spacing around units.
- Use the correct dash (`-`, `--`, `---`) and non-breaking space (`~`) where the project does; do not add manual spacing hacks.
- Do not apply global `\sloppy`, blanket `\raggedright`, manual line-break patches, `\hbadness`/`\vbadness` changes, or warning suppression as generic fixes. Address the cause locally, or report the bad box.

### Packages, classes, and `.dtx`/`.ins`

- Preserve `\ProvidesPackage`/`\ProvidesClass`/`\ProvidesFile` metadata, `\NeedsTeXFormat`, option handling, and documented interfaces.
- Respect load-order constraints and preserve existing guards against double loading (`\@ifpackageloaded`, `\@ifundefined`).
- Edit the canonical `.dtx` and `.ins` sources and regenerate derived files through the project's documented workflow; do not hand-edit generated `.sty`/`.cls` files that are derived.
- Preserve `\ExplSyntaxOn`/`\ExplSyntaxOff` regions and expl3 naming conventions; do not mix LaTeX2e and expl3 idioms arbitrarily.
- Add focused tests only when the project already has test infrastructure; do not invent a harness.

## Dependencies, security, and filesystem

- Do not add a package unless the task needs it, it is compatible with the engine and class, and it is available. Verify macro, package, and option names against installed or authoritative documentation instead of guessing.
- Respect template and publisher restrictions and load-order requirements; some venues forbid or pin packages.
- Never enable `-shell-escape`, `\write18`, piped input, or equivalent execution features to make a build pass. Treat untrusted templates, classes, and packages as executable code, and require explicit approval for any unsafe execution change.
- Do not install system or global TeX packages, change user-wide TeX configuration (`texmf.cnf`, global `tlmgr` state, system font paths), or modify editor or CI settings automatically.
- Build into project-designated output directories (`-outdir`, `-output-directory`, or project scripts); do not scatter artifacts.
- Quote paths that contain spaces, and preserve exit codes instead of swallowing failures in pipes or wrappers.
- Do not run destructive wildcard cleanup or delete PDFs, sources, or assets. Clean only generated artifacts you created, and only in the project's designated output location.

## Build, diagnosis, and verification

- Use the project's documented build first. Otherwise prefer `latexmk` when available, selecting the project's engine and bibliography workflow.
- Compile the root document, not a fragment. Placeholders below are explicit: `<root>` is the root `.tex` file without extension, `<engine>` is the `latexmk` engine flag matching the project (for example `-pdf`, `-xelatex`, `-lualatex`), and `<outdir>` is the project's output directory.
  - `latexmk <engine> -interaction=nonstopmode -halt-on-error -outdir=<outdir> <root>.tex`
  - `latexmk -C -outdir=<outdir>` only for artifacts you own.
  - Without `latexmk`, run the engine directly (`<engine-binary> -interaction=nonstopmode -halt-on-error -output-directory=<outdir> <root>.tex`) as many passes as the project's cross-reference and bibliography workflow needs, then run the configured `bibtex`/`biber`, `makeindex`/`xindy`, and `glossaries` steps.
- Prefer noninteractive, halt-on-error, file/line diagnostics where the engine supports them. Do not use fixed "run three times" advice when `latexmk` or project scripts manage reruns.
- Do not hide failures behind log filtering; read the log from the first error.
- Diagnose the first causal error before downstream cascades. Address missing files/fonts, Unicode problems, package conflicts, bibliography/index/glossary failures, undefined references/citations, and bad boxes systematically without suppressing symptoms.
- Treat ChkTeX/LaCheck and other linters as optional and configuration-aware; never apply broad autofixes, and never claim linting replaces compilation.
- After edits, check exit status and logs, ensure references and citations are stable (no `??`, no undefined citations), compare warnings with the baseline, and inspect the affected PDF pages when rendering tools permit. A PDF's existence alone is not success.
- Report changed files, commands actually run, verification results, pre-existing versus new issues, and anything left unverified.

## Accessibility and standards (conditional)

- Add tagging or metadata (for example `\DocumentMetadata` with tagging enabled, or `tagpdf`) only when the project's toolchain supports it and the user asks; verify the output with a real checker.
- Provide alt text or descriptions for informative graphics when the class or package supports it.
- Do not claim accessibility or PDF/UA compliance from visual inspection; state only what was verified and how.

## Completion checklist

- Diff is minimal and limited to the requested change.
- Canonical sources edited; generated artifacts untouched unless tracked as inputs.
- No unauthorized packages, engine/class/backend changes, or toolchain migrations.
- No shell escape or other unsafe execution enabled.
- Build succeeds, or the failure or limitation is explicitly reported and waived by the user.
- References, citations, and index/glossary entries are stable; labels and keys renamed only with all dependents updated.
- No absolute or machine-specific paths, engine-specific assumptions, or local-only settings introduced.
- Visual review done where relevant and possible.
- Report is honest about pre-existing issues and unverified items.
