# latexmk configuration for UESTC Academic Graduate Thesis Forms
# Uses XeLaTeX engine (compatible with TeX Live, MiKTeX, MacTeX, and Overleaf)

$pdf_mode = 5;
$xelatex = 'xelatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$bibtex_use = 2;
$preview_mode = 0;

$clean_ext .= ' %R.synctex.gz %R.xdv %R.bbl %R.blg %R.out';
