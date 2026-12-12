# Building and checking the uniform-weight paper

Start in the directory containing [uniform.tex](uniform.tex). The paper uses pdfLaTeX, the AMS article class, TikZ and the additional packages listed at the start of that file. I tested with TeX Live 2023. The bibliography and figures are included in the source. A build in a separate directory preserves the checked PDF.

```sh
mkdir -p build
for pass in 1 2 3 4
do
    pdflatex -halt-on-error -file-line-error -interaction=nonstopmode -output-directory=build uniform.tex || exit 1
done
pdfinfo build/uniform.pdf
pdftotext -layout uniform.pdf build/checked.txt
pdftotext -layout build/uniform.pdf build/rebuilt.txt
diff -u build/checked.txt build/rebuilt.txt
```

The last three commands use Poppler and diff. A change in the TeX distribution, fonts or PDF metadata can change the PDF hash. The reference output has 75 pages. The checked hashes and the order of source concatenation are at the end of [my whole-proof check](whole-proof-check.md#version-checked). In the project workspace run `python3 checks/dep78.py` from the project root to check the references and hashes.

The article itself is self-contained for nonzero slopes. The [review guide](STATUS.md) and checks also refer to earlier results by relative path in the project workspace. Those historical links and the separate verification of the specific direction $t_*$ use the sibling result folders. The example $d=1$ in the article needs no such folder.
