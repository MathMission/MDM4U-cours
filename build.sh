#!/bin/bash
# Compile une unité : diapositives, notes de cours (élève + enseignante), devoirs et révision, puis le zip de l'unité.
# Les fichiers N.N_lecon.tex donnent À LA FOIS les diapositives et les notes de cours (contenu identique).
# Usage : ./build.sh unite1      (ou ./build.sh pour toutes les unités)
set -e
C=MDM4U
units=${1:-$(ls -d unite*/ | tr -d /)}
[ "$1" = examen ] && units=""
run() { # run JOB SOURCE FICHIER
  for i in 1 2; do
    TEXINPUTS=.:./$U: xelatex -interaction=nonstopmode -halt-on-error -output-directory=build -jobname="$1" "$2" > build/$1.stdout 2>&1 \
      || { echo "ERREUR dans $3 ($1)"; grep -A8 '^!' build/$1.log | head -20; exit 1; }
  done
  cp build/$1.pdf $OUT/
}
for U in $units; do
  OUT=pdf/$U; mkdir -p $OUT build dist
  for f in $U/*.tex; do
    b=$(basename $f .tex); num=${b%%_*}; kind=${b#*_}
    case $kind in
      lecon)
        meta=$(grep -E '^\\(lecon|titrelecon|credit)' $f | tr -d '\n')
        run "${C}_${num}_Diapos" "\documentclass[aspectratio=169,11pt]{beamer}\input{mmeb-diapos}${meta}\begin{document}\input{$f}\end{document}" $f
        for v in eleve enseignante; do
          pre=""; [ $v = enseignante ] && pre="\def\ENSEIGNANT{}"
          run "${C}_${num}_Notes_de_cours_${v}" "${pre}\documentclass{mmebernatchez}\input{mmeb-notes}\typedoc{Notes de cours}${meta}\begin{document}\input{$f}\end{document}" $f
        done;;
      devoir|revision)
        [ $kind = devoir ] && T=Devoir || T=Revision
        for v in eleve enseignante; do
          pre=""; [ $v = enseignante ] && pre="\def\ENSEIGNANT{}"
          run "${C}_${num}_${T}_${v}" "${pre}\input{$f}" $f
        done;;
    esac
  done
  n=${U#unite}
  rm -f dist/${C}_Unite$n.zip
  (cd $OUT && zip -q ../../dist/${C}_Unite$n.zip *.pdf)
  echo "$U : $(ls $OUT | wc -l) PDF, dist/${C}_Unite$n.zip"
done
# Révision d'examen et examen blanc (dossier examen/)
if [ -z "$1" ] || [ "$1" = examen ]; then
  U=examen; OUT=pdf/examen; mkdir -p $OUT build dist
  for f in examen/*.tex; do
    b=$(basename $f .tex); kind=${b#*_}
    for v in eleve enseignante; do
      pre=""; [ $v = enseignante ] && pre="\def\ENSEIGNANT{}"
      if [ $kind = examenblanc ]; then job="${C}_Examen_blanc_${v}"; else job="${C}_Revision_examen_${v}"; fi
      run "$job" "${pre}\input{$f}" $f
    done
  done
  rm -f dist/${C}_Revision_examen.zip; (cd $OUT && zip -q ../../dist/${C}_Revision_examen.zip *.pdf)
  echo "Examen : dist/${C}_Revision_examen.zip"
fi
# Projet d'envergure : la foire des données (dossier projet/)
OUT=pdf/projet; mkdir -p $OUT
for f in projet/[0-9]_*.tex; do
  b=$(basename $f .tex); name=${b#*_}
  run "${C}_Projet_${name^}" "\\input{$f}" $f
done
rm -f dist/${C}_Projet_envergure.zip; (cd $OUT && zip -q ../../dist/${C}_Projet_envergure.zip *.pdf)
echo "Projet : dist/${C}_Projet_envergure.zip"
zip -q -FS -r dist/${C}_Cours_complet.zip pdf/unite* pdf/projet $(ls -d pdf/examen 2>/dev/null)

# Volet facultatif : fiches du portfolio numérique (dossier portfolio/), à part du cours
for f in portfolio/unite*/*.tex; do
  [ -f "$f" ] || continue
  U=$(basename $(dirname $f)); OUT=pdf/portfolio/$U; mkdir -p $OUT
  b=$(basename $f .tex); num=${b%%_*}
  [ "$num" = 0 ] && job="${C}_Portfolio_Demarrage" || job="${C}_${num}_Portfolio"
  run "$job" "\input{$f}" $f
done
if ls pdf/portfolio/unite*/*.pdf >/dev/null 2>&1; then
  zip -q -FS -r dist/${C}_Portfolio.zip pdf/portfolio portfolio/gabarits
  echo "Portfolio : dist/${C}_Portfolio.zip"
fi
echo "Cours complet : dist/${C}_Cours_complet.zip"
