"""Join the edited sections into one LaTeX source, with no local dependencies."""
import pathlib
import sys
root=pathlib.Path(__file__).resolve().parents[1]/"manuscript"/"evolution"
sections=sorted((root/"sections").glob("*.tex"))
manuscript="\n\n".join(s.read_text().strip() for s in sections)+"\n"
if "\\end{document}" not in manuscript:
    manuscript+="\\end{document}\n"
(root/"evolution.tex").write_text(manuscript)
print("Sections",*(s.stem for s in sections),"words",len(manuscript.split()))
