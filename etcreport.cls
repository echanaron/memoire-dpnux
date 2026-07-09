%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% Classe de document du mémoire
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\ProvidesClass{etcreport}

\LoadClass[12pt,a4paper]{report}

\RequirePackage[english,french]{babel}

\RequirePackage[
	top=3.5cm,
	bottom=3cm,
	left=2.5cm,
	right=2.5cm,
]{geometry} % Marges

\RequirePackage[titletoc]{appendix}
\RequirePackage{awesomebox} % Boîtes (info, attention…)
\RequirePackage{changepage} % Changement de l'agencement des pages
\RequirePackage{csquotes}
\RequirePackage{graphicx}
\RequirePackage{ifthen}
\RequirePackage{eso-pic} % Ajout d'éléments graphiques sur toutes les pages
%\RequirePackage{hologo} % Logos

% Palette
% ======================================================================
\definecolor{dominantcolor}{RGB}{255,102,0}
\definecolor{secondarycolor}{RGB}{173,216,230}
\definecolor{linkcolor}{RGB}{255,102,0}
\definecolor{lightgrey}{RGB}{220,220,220}

% En-têtes et pieds de page
% ======================================================================
\RequirePackage{fancyhdr}
\setlength{\headheight}{15.1pt}
\pagestyle{fancy}

% Style global
\fancyhf{}
\fancyhead[L]{\textcolor{dominantcolor}{\sffamily\nouppercase{\leftmark}}}
\fancyhead[R]{\textcolor{dominantcolor}{\sffamily\thepage}}
\renewcommand{\headrulewidth}{0.5pt} % Affichage d'une ligne horizontale

% Style des pages pleines (première de couverture…)
\fancypagestyle{plain}{
	\fancyhf{}
	\renewcommand{\headrule}{}
	\renewcommand{\footrule}{}
}

% Style des chapitres, sections…
% ======================================================================
\RequirePackage{titlesec}

\titleformat{\chapter}
	{\fontsize{38}{38}}
	{\sffamily\fontsize{38}{38}\color{dominantcolor}\thechapter.}
	{0.6em}
	{\sffamily\fontsize{38}{38}\raggedleft\hspace*{\fill}}
	[\hrule]
\titlespacing*{\chapter}{0pt}{0pt}{25pt}

\titleformat{\section}
	{}{\sffamily\huge\thesection.}{0.6em}{\sffamily\huge}
\titleformat{\subsection}
	{}{\sffamily\Large\thesubsection.}{0.6em}{\sffamily\Large}
\titleformat{\subsubsection}
	{}{\sffamily\large\thesubsubsection.}{0.6em}{\sffamily\large}

% Style de la table des matières
% ======================================================================
\RequirePackage{titletoc}
\setcounter{tocdepth}{1}

% Fontes
% ======================================================================
\RequirePackage{fontspec}
\RequirePackage{microtype}

\setmainfont[
	Path=etcreport/fonts/Montserrat/,
	Extension=.ttf,
	UprightFont=*-Regular,
	BoldFont=*-SemiBold,
	ItalicFont=*-Italic,
	BoldItalicFont=*-SemiBoldItalic,
]{Montserrat}

\setsansfont[
	Path=etcreport/fonts/Barlow Condensed/,
	Extension=.ttf,
	UprightFont=*-Medium,
	BoldFont=*-Bold,
	ItalicFont=*-MediumItalic,
	BoldItalicFont=*-BoldItalic,
]{BarlowCondensed}

\setmonofont[
	Path=etcreport/fonts/Cousine/,
	Extension=.ttf,
	UprightFont=*-regular,
	BoldFont=*-bold,
]{Cousine}

% Formules mathématiques
% ======================================================================
%\RequirePackage{amsmath}
%\RequirePackage{mathtools}

% Images et tableaux
% ======================================================================
\RequirePackage{float}
\RequirePackage{tabularx}
\newcolumntype{C}{
	>{\centering\arraybackslash}X
	}
\RequirePackage{booktabs}
\RequirePackage{caption}
\RequirePackage{subcaption}

\DeclareCaptionFormat{caption-report}{#1#2~\small #3}
\DeclareCaptionLabelFormat{caption-report}{\textbf{#1 #2}}
\DeclareCaptionLabelSeparator{caption-report}{.}

\captionsetup{
	format=caption-report,
	labelformat=caption-report,
	labelsep=caption-report,
}

% Configuration des espaces
% ======================================================================
\setlength{\parskip}{1em}
\linespread{1.2}
\setlength{\parindent}{0pt}

% Configuration du PDF
% ======================================================================
\RequirePackage{hyperref}
%\pdfminorversion=7
\hypersetup{
	pdfauthor={Étienne Chanaron},
	pdftitle={Mémoire de fin d'études},
	pdfsubject={La valeur méthodologique de l’entretien semi-directif},
	pdfkeywords={utilisateur, recherche, entretien, semi-directif, méthodologie},
	pdfcreator={\LaTeX},
	pdfproducer={},
	breaklinks=true,
	linktoc=all,
	plainpages=false,
	unicode=true,
	colorlinks=true,
	linkcolor={linkcolor}
}

% Bibliographie
% ======================================================================
\RequirePackage[backend=biber,
	maxnames=5,
	sortlocale=fr_FR,
	style=numeric
]{biblatex}

% Page de garde
% ======================================================================
\RequirePackage[export]{adjustbox}
\makeatletter		 
\renewcommand\maketitle{{
	\sffamily
	\thispagestyle{empty}

	% Barre latérale et fond
%	\definecolor{couverturecolor}{RGB}{250, 251, 253}
%	\pagecolor{couverturecolor}
	\AddToShipoutPicture*{%
		\AtPageLowerLeft{%
			\makebox[1\paperwidth][r]{%
				\includegraphics[width=0.9\paperwidth]{etcreport/logos/désert-aquarelle.jpg}
			}%
		}
		\put(0,0){%
			\colorbox{dominantcolor}{%
				\parbox[b][\paperheight]{2cm}{\vfill\hfill}
			}%
		}
	}

	% Texte
	\begin{adjustwidth}{1.5cm}{}

	\begin{center}
	\includegraphics[width=3cm]{etcreport/logos/logo-gobelins.png}
	\end{center}

	{\fontsize{38}{38}\selectfont\@title\par}

	\vfill
	{\Large\@author\par}
	{\large le \today\par}
	
	\end{adjustwidth}
	\normalfont
	\normalsize
}}
\makeatother

% Remerciements
% ======================================================================
\makeatletter
\newcommand{\acknowledgements}[1]{\gdef\@acknowledgements{#1}}
\newcommand{\@acknowledgements}{}
\newcommand\makeacknowledgements{{
	\ifthenelse{\equal{\@acknowledgements}{}}{}{
		\clearpage
		\thispagestyle{empty}
		\chapter*{Remerciements}
		\@acknowledgements
	}
}}
\makeatother

% Résumé (abstract) en anglais et en français
% ======================================================================
\makeatletter
\renewcommand{\abstract}[2]{
	\ifthenelse{\equal{#1}{french}}{\gdef\@abstractfr{#2}}{}
	\ifthenelse{\equal{#1}{english}}{\gdef\@abstracten{#2}}{}
}
\newcommand{\keywords}[2]{
	\ifthenelse{\equal{#1}{french}}{\gdef\@keywordsfr{#2}}{}
	\ifthenelse{\equal{#1}{english}}{\gdef\@keywordsen{#2}}{}
}

\newcommand\makeresume{{
	\clearpage
	\thispagestyle{empty}

	\chapter*{Résumé}
	\@abstractfr

	\textbf{Mots-clefs}: \@keywordsfr
}}

\newcommand\makeabstract{{
	\clearpage
	\thispagestyle{empty}

	\begin{otherlanguage}{english}
	\chapter*{Abstract}
	\@abstracten

	\textbf{Keywords}: \@keywordsen
	\end{otherlanguage}
}}

% Index
% ======================================================================
\RequirePackage{imakeidx}
\makeindex

% Elements du début du document
% ======================================================================
\AtBeginDocument{
	\maketitle
%	\makelicense
	\makeacknowledgements
	\makeresume
	\makeabstract

	\tableofcontents
}

% Elements de la fin du document
% ======================================================================
\AtEndDocument{
	\printbibliography
	\typeout{Index}
	\printindex
}

\endinput
