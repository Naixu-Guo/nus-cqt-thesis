\NeedsTeXFormat{LaTeX2e}[2021-06-01]
\ProvidesClass{nus-cqt}[2026/12/23 NUS CQT PhD thesis]
\LoadClass[12pt,a4paper,oneside,openany]{report}

\RequirePackage[T1]{fontenc}
\RequirePackage{amsmath}
\RequirePackage{newtxtext,newtxmath}
\RequirePackage[protrusion=false]{microtype}
\RequirePackage[hmargin=1.5in,top=1in,bottom=1.06in,includefoot]{geometry}
\RequirePackage{setspace}
\RequirePackage[font={normalsize,singlespacing},labelfont=bf]{caption}
\RequirePackage{titlesec}
\RequirePackage[nottoc]{tocbibind}
\RequirePackage{etoolbox}
\RequirePackage[hidelinks,pdfdisplaydoctitle,pdflang=en-SG]{hyperref}
\RequirePackage{bookmark}

\pagestyle{plain}
\raggedbottom
\doublespacing
\setlength{\parindent}{1.5em}
\renewcommand{\contentsname}{Table of Contents}
\titleformat{\chapter}[display]
  {\normalfont\raggedright\bfseries\setstretch{1}}
  {\normalsize\MakeUppercase{\chaptertitlename}\enspace\thechapter}
  {6pt}{\fontsize{22}{26}\selectfont}
\titlespacing*{\chapter}{0pt}{12pt}{24pt}
\titleformat{\section}{\large\bfseries}{\thesection}{0.7em}{}
\newcommand{\frontchapter}[1]{\chapter*{#1}\addcontentsline{toc}{chapter}{#1}}

% A wrapped entry is single-spaced. Add just the difference between the
% two baseline distances before the next entry, even across chapter breaks.
\newlength{\entrygap}
\setlength{\entrygap}{\baselineskip}
\begingroup\setstretch{1}
  \global\advance\entrygap by -\baselineskip
\endgroup
\newcommand{\floatlistentry}[2]{%
  \addvspace{\entrygap}%
  {\setstretch{1}\@dottedtocline{1}{0pt}{3em}{#1}{#2}}}
\let\l@table\floatlistentry
\let\l@figure\floatlistentry

\newif\iffinalsubmission
\newcommand{\requirefield}[1]{%
  \ifdefempty{#1}{\ClassError{nus-cqt}{Missing \string#1}
    {Fill in \string#1 in metadata.tex.}}{}}
\newcommand{\advisorblock}{%
  \ifdefempty{\CoAdvisors}
    {\textbf{Thesis Advisor}\par\Advisor\par}
    {\textbf{Thesis Advisors}\par\Advisor, Main Advisor\par\CoAdvisors\par}%
  \iffinalsubmission
    \requirefield{\Examiners}%
    \medskip\textbf{Examiners}\par\Examiners\par
  \fi}

% Measure the title material before distributing the spare space. Never
% silently shrink names or spill part of the committee onto the declaration.
\newsavebox{\thesistitlebox}
\renewcommand{\maketitle}{%
  \requirefield{\ThesisTitle}\requirefield{\Candidate}%
  \requirefield{\Qualifications}\requirefield{\FirstSubmissionYear}%
  \requirefield{\DeclarationDate}\requirefield{\Advisor}%
  \hypersetup{pdftitle={\ThesisTitle},pdfauthor={\Candidate}}%
  \thispagestyle{empty}%
  \pdfbookmark[0]{Title page}{titlepage}%
  \setbox\thesistitlebox=\vbox{%
    \hsize=\textwidth
    \centering\setstretch{1}
    \vskip 0pt plus 1fil
    {\fontsize{16}{20}\selectfont\bfseries\MakeUppercase{\ThesisTitle}\par}
    \vskip 16pt plus 2fil
    {\large\bfseries\MakeUppercase{\Candidate}\par}
    (\Qualifications)\par
    \vskip 16pt plus 3fil
    A THESIS SUBMITTED\par
    FOR THE DEGREE OF DOCTOR OF PHILOSOPHY\par
    \vskip 14pt plus 1fil
    CENTRE FOR QUANTUM TECHNOLOGIES\par
    NATIONAL UNIVERSITY OF SINGAPORE\par
    \FirstSubmissionYear\par
    \vskip 16pt plus 3fil
    \advisorblock
    \vskip 0pt plus 1fil}%
  \ifdim\dimexpr\ht\thesistitlebox+\dp\thesistitlebox\relax>\textheight
    \ClassError{nus-cqt}{Title page exceeds one page}
      {Check manual line breaks and the length of names and affiliations.}%
  \fi
  \vbox to \textheight{\unvbox\thesistitlebox}%
  \clearpage}
