module = "beamer-lzu"

sourcefiles = {"beamerthemeLZU.sty", "assets"}
installfiles = {"beamerthemeLZU.sty", "assets"}
flattentds = false

textfiles = {"README.md", "LICENSE"}
typesetfiles = {"beamer-lzu-doc.tex", "main.tex", "template.tex"}
typesetexe = "lualatex"
typesetopts = "-interaction=nonstopmode -halt-on-error"
typesetruns = 3

checkfiles = {"assets"}
checkengines = {"luatex"}
stdengine = "luatex"
checkruns = 3
checksearch = true

-- Keep the CTAN archive browsing-friendly and omit a redundant TDS archive.
packtdszip = false
