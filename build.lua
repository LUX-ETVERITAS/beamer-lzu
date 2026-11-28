module = "beamerthemeLZU"

sourcefiles = {"beamerthemeLZU.sty", "assets"}
installfiles = {"*.sty", "assets/*.png", "assets/*.pdf"}
flattentds = false
cleanfiles = {"main.pdf", "template.pdf"}

typesetfiles = {"main.tex", "template.tex"}
typesetexe = "lualatex"
typesetopts = "-interaction=nonstopmode -halt-on-error"
typesetruns = 3

checkfiles = {"assets"}
checkengines = {"luatex"}
stdengine = "luatex"
checkruns = 3
checksearch = true
