% mmebernatchez.cls — Gabarit « Mme Bernatchez » pour Notes de cours et Devoirs
% Compiler avec XeLaTeX.
%   Version élève       : xelatex fichier.tex
%   Version enseignante : xelatex "\def\ENSEIGNANT{}\input{fichier}"
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mmebernatchez}[2026/12/19 Gabarit Mme Bernatchez]
\LoadClass[12pt]{article}

\RequirePackage[letterpaper,margin=0.75in,top=1.45in,headheight=0.9in,headsep=0.25in,footskip=0.45in]{geometry}
\RequirePackage{fontspec}
\RequirePackage{amsmath,amssymb}
\RequirePackage[math-style=ISO,bold-style=ISO]{unicode-math}
\RequirePackage{polyglossia}
\setdefaultlanguage{french}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\RequirePackage{tikz}
\RequirePackage{pgfplots}
\pgfplotsset{compat=1.18}
\usetikzlibrary{calc,arrows.meta}
\RequirePackage[most]{tcolorbox}
\RequirePackage{enumitem}
\RequirePackage{array}
\RequirePackage{multicol}
\RequirePackage{etoolbox}
\RequirePackage{needspace}

% ---------- Polices de la marque ----------
\def\fontdir{\detokenize{./fonts/}}
\setmainfont{AtkinsonHyperlegible}[
  Path=./fonts/, Extension=.ttf,
  UprightFont=*-Regular, BoldFont=*-Bold,
  ItalicFont=*-Italic, BoldItalicFont=*-BoldItalic]
\setsansfont{SpaceGrotesk}[
  Path=./fonts/, Extension=.ttf,
  UprightFont=*-Medium, BoldFont=*-Bold]
\setmathfont{FiraMath-Regular.otf}[Path=./fonts/]
\newfontfamily\titrefont{SpaceGrotesk}[Path=./fonts/, Extension=.ttf, UprightFont=*-Bold]

% ---------- Couleurs ----------
\definecolor{sarcelle}{HTML}{0D7377}
\definecolor{encre}{HTML}{111416}
\definecolor{bleu}{HTML}{1F5FA8}
\definecolor{soleil}{HTML}{F2B233}
\definecolor{papier}{HTML}{E8F4F3}
\definecolor{reponse}{HTML}{C62828}
\definecolor{indigo}{HTML}{3B3F8F}
\definecolor{grille}{HTML}{D5DEDD}
\color{encre}

% ---------- Version élève / enseignante ----------
\newif\ifenseignant
\ifdefined\ENSEIGNANT \enseignanttrue \else \enseignantfalse \fi
\newcommand{\versionnom}{\ifenseignant Version enseignante\else Version élève\fi}

% ---------- Métadonnées ----------
\newcommand{\cours}[1]{\def\@cours{#1}}
\newcommand{\lecon}[1]{\def\@lecon{#1}}
\newcommand{\titrelecon}[1]{\def\@titrelecon{#1}}
\newcommand{\typedoc}[1]{\def\@typedoc{#1}}
\cours{MDM4U}\lecon{X.X}\titrelecon{Titre}\typedoc{Notes de cours}

% ---------- Nom du cours et titres des unités (en-tête) ----------
\newcommand{\nomcours}[1]{\def\@nomcours{#1}}
\newcommand{\nomunite}[2]{\@namedef{unite@#1}{Unité #1 : #2}\@namedef{unite@Unité #1}{Unité #1 : #2}}
\nomcours{Gestion des données}
\nomunite{1}{Les données}
\nomunite{2}{Statistiques à une et à deux variables}
\nomunite{3}{Probabilités}
\nomunite{4}{Dénombrement, permutations et combinaisons}
\nomunite{5}{Distributions de probabilité discrètes}
\def\@avantpoint#1.#2\@nil{#1}
\def\@nomunite{}
\newcommand{\trouveunite}{\edef\@cleunite{\expandafter\@avantpoint\@lecon.\@nil}%
  \@ifundefined{unite@\@cleunite}{\def\@nomunite{}}{\expandafter\let\expandafter\@nomunite\csname unite@\@cleunite\endcsname}}

% ---------- En-tête : bande sarcelle ----------
\newcommand{\bande}{\trouveunite%
  \begin{tikzpicture}[remember picture,overlay]
    % En-tête économe en encre : pas de bande pleine, seulement une ligne sarcelle
    \node[anchor=west] (logo) at ([xshift=0.75in,yshift=-0.45in]current page.north west)
      {\includegraphics[height=0.42in]{logo-trait.png}};
    \node[anchor=base west,text=sarcelle,font=\titrefont\fontsize{13}{15}\selectfont] (marque) at ([xshift=4pt,yshift=3pt]logo.east) {\@nomcours};
    \node[anchor=base west,text=encre,font=\sffamily\small] at ([xshift=4pt,yshift=-12pt]logo.east) {\ifx\@nomunite\@empty\@typedoc\else\@nomunite\fi};
    \node[anchor=west,draw=indigo,text=indigo,line width=0.8pt,rounded corners=3pt,inner sep=3pt,font=\sffamily\bfseries\footnotesize]
      (tag) at ([xshift=8pt]marque.east) {\@cours};
    \ifx\@nomunite\@empty\else\node[anchor=west,text=encre,font=\sffamily\small] at ([xshift=6pt]tag.east) {\@typedoc};\fi
    \ifenseignant
    \node[anchor=east,draw=reponse,text=reponse,line width=0.8pt,rounded corners=3pt,inner sep=4pt,font=\sffamily\bfseries\footnotesize]
      at ([xshift=-0.75in,yshift=-0.45in]current page.north east) {Version enseignante};
    \fi
    \draw[sarcelle,line width=1.2pt] ([xshift=0.75in,yshift=-0.8in]current page.north west) -- ([xshift=-0.75in,yshift=-0.8in]current page.north east);
  \end{tikzpicture}}

\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\fancyhead[C]{\bande}
\newcommand{\credit}[1]{\def\@credit{#1}}\credit{}
\fancyfoot[C]{\fontsize{10}{12}\selectfont\color{encre!70}mmebernatchez.ca \enspace·\enspace \@cours \enspace·\enspace \@lecon\ \@titrelecon \enspace·\enspace page \thepage\ de \pageref*{LastPage}\ifx\@credit\@empty\else\\[1pt]{\fontsize{8.5}{10}\selectfont Séquence inspirée de \@credit}\fi}
\fancypagestyle{plain}{}

\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt}
\setlist{itemsep=2pt,topsep=3pt}

% ---------- Titre ----------
\newcommand{\entete}{%
  {\raggedright\hyphenpenalty=10000\exhyphenpenalty=10000\fontsize{21}{25}\selectfont\titrefont{\color{sarcelle}\@lecon}\quad \@titrelecon\par}
  \vspace{8pt}
  {\normalsize Nom :\ \rule{0.45\linewidth}{0.4pt}\hfill Date :\ \rule{0.25\linewidth}{0.4pt}}\par
  \vspace{6pt}}

% ---------- Sections « Partie A — … » ----------
\newif\ifapresPartie
\newcommand{\partie}[2]{\par\Needspace{6\baselineskip}\vspace{8pt}{\fontsize{15}{18}\selectfont\titrefont\color{sarcelle}Partie #1 — #2}\par\nobreak\vspace{2pt}\nobreak\global\apresPartietrue}
\newcommand{\avantboite}[1]{\par\ifapresPartie\nobreak\vspace{#1}\nobreak\else\vspace{#1}\fi\global\apresPartiefalse}

% ---------- Boîtes ----------
% À retenir : fond papier teinté, onglet jaune
\newtcolorbox{aretenir}[1][À retenir]{enhanced,colback=papier,colframe=sarcelle,boxrule=0.8pt,arc=2pt,
  left=8pt,right=8pt,top=12pt,bottom=6pt,before={\avantboite{10pt}},after={\par\vspace{8pt}},
  overlay unbroken and first={\node[anchor=west,fill=soleil,text=encre,font=\sffamily\bfseries\small,inner sep=3pt,
     rounded corners=1pt] at ([xshift=10pt]frame.north west) {#1};}}
% Exemple : cadre fin, étiquette bleue
\newcounter{exemple}
\newtcolorbox{exemple}[1][]{enhanced,breakable,colback=white,colframe=encre!45,boxrule=0.6pt,arc=2pt,
  left=8pt,right=8pt,top=12pt,bottom=6pt,before={\avantboite{12pt}},after={\par\vspace{8pt}},
  code={\stepcounter{exemple}},
  overlay unbroken and first={\node[anchor=west,fill=white,text=bleu,font=\sffamily\bfseries\small,inner sep=3pt]
     at ([xshift=10pt]frame.north west) {Exemple \theexemple\ifstrempty{#1}{}{ — #1}};}}

% ---------- Réponses ----------
% \rep{hauteur}{réponse} : même espace dans les deux versions ; réponse en rouge dans la version enseignante.
\newcommand{\rep}[2]{\par\vspace{2pt}\begin{minipage}[t][#1][t]{\linewidth}\ifenseignant\color{reponse}#2\fi\end{minipage}\par}
% \repgrille{hauteur}{réponse} : idem, sur papier quadrillé
\newcommand{\repgrille}[2]{\par\vspace{2pt}\begin{tikzpicture}
  \draw[grille,step=0.5cm,line width=0.3pt] (0,0) grid (\linewidth,#1);
  \node[anchor=north west,text width=\linewidth-8pt,inner sep=4pt] at (0,#1) {\ifenseignant\color{reponse}#2\fi};
  \end{tikzpicture}\par}
% \blanc{largeur}{réponse} : ligne à compléter dans le texte
\newcommand{\blanc}[2]{\setbox0\hbox{#2}\makebox[#1][c]{\ifenseignant\textcolor{reponse}{#2}\else\phantom{#2}\fi}\llap{\rule[-\dimexpr\dp0+2pt\relax]{#1}{0.4pt}}}
% \rouge{...} : texte visible seulement dans la version enseignante (même espace réservé)
\newcommand{\rouge}[1]{\ifenseignant\textcolor{reponse}{#1}\else\phantom{#1}\fi}

% Questions de feuille de travail
\newcounter{question}
\newcommand{\q}{\stepcounter{question}{\sffamily\bfseries\color{sarcelle}\thequestion.}\enspace}
% Une question et son espace de réponse restent sur la même page
\newenvironment{question}{\par\vspace{8pt}\noindent\begin{minipage}{\linewidth}\setlength{\parskip}{5pt}\q}{\end{minipage}\par}

% Boîte « Réponses » (réponses finales seulement) à la fin d'une feuille de travail
\newtcolorbox{boitereponses}{enhanced,breakable,colback=white,colframe=sarcelle,boxrule=0.8pt,arc=2pt,
  left=8pt,right=8pt,top=12pt,bottom=6pt,before={\par\vspace{14pt}},after={\par},
  overlay unbroken and first={\node[anchor=west,fill=sarcelle,text=white,font=\sffamily\bfseries\small,inner sep=3pt,
     rounded corners=1pt] at ([xshift=10pt]frame.north west) {Réponses};}}
\newenvironment{reponses}{\begin{boitereponses}\small\setlength{\columnsep}{18pt}\begin{multicols}{2}\raggedright
  \begin{enumerate}[label={\sffamily\bfseries\color{sarcelle}\arabic*.},leftmargin=18pt,itemsep=3pt]}
  {\end{enumerate}\end{multicols}\end{boitereponses}}

% Graphiques quadrillés
\pgfplotsset{mmeb/.style={axis lines=middle,grid=both,grid style={grille,line width=0.3pt},
  major grid style={grille!80!black,line width=0.4pt},
  xlabel={$x$},ylabel={$y$},ticklabel style={font=\footnotesize},
  every axis plot/.append style={bleu,line width=1.2pt},
  axis line style={-{Stealth[length=5pt]}}, clip=true, clip mode=individual}}
% Graphique-réponse : grille vide (élève) ; courbe en rouge (enseignante)
\newcommand{\grillegraphe}[2]{\begin{center}\begin{tikzpicture}\begin{axis}[mmeb,clip=true,clip mode=individual,#1]\ifenseignant #2\fi\end{axis}\end{tikzpicture}\end{center}}
\newcommand{\pointrep}[1]{\fill[reponse] #1 circle (2.4pt);}
\AtBeginDocument{\providecommand{\checkmark}{}\renewcommand{\checkmark}{\ensuremath{\,}\tikz[baseline=-0.15ex,x=1ex,y=1ex]\draw[line width=0.7pt,line cap=round,line join=round] (0,0.55)--(0.35,0.15)--(1,1.05);}}
\newcommand{\pointplein}[1]{\fill[bleu] #1 circle (2.6pt);}
\newcommand{\pointvide}[1]{\filldraw[draw=bleu,fill=white,line width=1pt] #1 circle (2.6pt);}

\AtBeginDocument{\entete}
\RequirePackage{polynom}
\polyset{vars=x}
% Division longue / synthétique : affichée en couleur dans la version enseignante, espace vide pour l'élève
\newcommand{\divlongue}[3]{\par\begin{center}\ifenseignant{\color{reponse}\polylongdiv{#1}{#2}}\else\vspace*{#3}\fi\end{center}\par}
\newcommand{\horner}[3]{\par\begin{center}\ifenseignant{\color{reponse}\polyhornerscheme[x=#1]{#2}}\else\vspace*{#3}\fi\end{center}\par}
\endinput
