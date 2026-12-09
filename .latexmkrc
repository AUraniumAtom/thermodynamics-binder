# Build the binder with pdfLaTeX and keep all generated files under build/.
# Invoke from the repository root:
#   latexmk -pdf -file-line-error -halt-on-error -interaction=nonstopmode ThermodynamicsBinder.tex
$pdf_mode = 1;
$out_dir = 'build';
$aux_dir = 'build';
