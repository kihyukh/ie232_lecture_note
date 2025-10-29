\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lecturenote}[custom lecture note class]
\LoadClass[twoside=false]{scrbook}
\RequirePackage{mathtools,amssymb,bm,bbold,enumerate}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{hyperref,cleveref}
\RequirePackage[svgnames]{xcolor}
\RequirePackage{framed}

\newcommand\myshade{90}
\colorlet{mylinkcolor}{NavyBlue}
\colorlet{mycitecolor}{Aquamarine}
\colorlet{myurlcolor}{Aquamarine}

\hypersetup{
  linkcolor  = mylinkcolor!\myshade!black,
  citecolor  = mycitecolor!\myshade!black,
  urlcolor   = myurlcolor!\myshade!black,
  colorlinks = true,
}


%--------------------------------------------------------------------
% Bibliography
\RequirePackage[]{natbib}
\bibliographystyle{chicago}

%--------------------------------------------------------------------
% Theorem
%=================================
% pre-defined theorem environments
% custom theorem boxes
\RequirePackage[framemethod=TikZ]{mdframed}
\RequirePackage{amsthm}
\RequirePackage{thmtools}
\RequirePackage{xparse}
\newtheorem{exercise}{Exercise}
\newtheorem*{remark}{Remark}
\newtheorem*{assumption}{Assumption}

% Colors (tweak to taste)
\definecolor{thmBlue}{RGB}{33,110,177}
\definecolor{thmBack}{RGB}{245,247,250}

% The box that will surround theorem bodies
\newmdenv[
  backgroundcolor=thmBack,
  linecolor=thmBlue!70!black,
  linewidth=0.9pt,
  roundcorner=2pt,
  skipabove=\baselineskip,
  skipbelow=\baselineskip,
  innertopmargin=6pt,
  innerbottommargin=6pt,
  innerleftmargin=10pt,
  innerrightmargin=10pt,
]{thmbox}

% A theorem head style that prints:
%   Theorem <number> — <optional name>
\newtheoremstyle{boxedhead}% <name>
  {0\baselineskip}% Space above
  {0\baselineskip}% Space below
  {}% Body font
  {}% Indent amount
  {\color{thmBlue}\bfseries}% Head font
  {}% Punctuation after head
  {0.5em}% Space after head
  {\thmname{#1}\ \thmnumber{#2}\ \thmnote{#3}}% Head spec

% Use amsthm for numbering; we wrap it with a boxed environment.
\theoremstyle{boxedhead}

\newtheorem{theoreminner}{Theorem}[chapter]
\NewDocumentEnvironment{theorem}{o}
  {\begin{thmbox}%
   \IfNoValueTF{#1}{\begin{theoreminner}}{\begin{theoreminner}[(#1)]}%
  }
  {\end{theoreminner}\end{thmbox}}
  
\newtheorem{exampleinner}{Example}[chapter]
\NewDocumentEnvironment{example}{o}
  {\begin{thmbox}%
   \IfNoValueTF{#1}{\begin{exampleinner}}{\begin{exampleinner}[(#1)]}%
  }
  {\end{exampleinner}\end{thmbox}}
  
\newtheorem{definitioninner}{Definition}[chapter]
\NewDocumentEnvironment{definition}{o}
  {\begin{thmbox}%
   \IfNoValueTF{#1}{\begin{definitioninner}}{\begin{definitioninner}[(#1)]}%
  }
  {\end{definitioninner}\end{thmbox}}
  
\newtheorem{corollaryinner}{Corollary}[chapter]
\NewDocumentEnvironment{corollary}{o}
  {\begin{thmbox}%
   \IfNoValueTF{#1}{\begin{corollaryinner}}{\begin{corollaryinner}[(#1)]}%
  }
  {\end{corollaryinner}\end{thmbox}}

% (Optional) matching boxed environments for lemmas, propositions, etc.
\newtheorem{leminner}[theoreminner]{Lemma}
\newenvironment{lemma}[1][]%
  {\begin{thmbox}\begin{leminner}[#1]}%
  {\end{leminner}\end{thmbox}}

\newtheorem{propinner}[theoreminner]{Proposition}
\newenvironment{proposition}[1][]%
  {\begin{thmbox}\begin{propinner}[#1]}%
  {\end{propinner}\end{thmbox}}


%=================================
% useful commands
\DeclareMathOperator*{\argmin}{arg\,min}
\DeclareMathOperator*{\argmax}{arg\,max}
\DeclareMathOperator*{\supp}{supp}

\def\vec#1{{\ensuremath{\bm{{#1}}}}}
\def\mat#1{\vec{#1}}
\def\bvec#1{\mathbf{#1}}

% Typography, change document font
\RequirePackage[tt=false, type1=true]{libertine}
\RequirePackage[varqu]{zi4}
\RequirePackage[libertine]{newtxmath}
\RequirePackage[T1]{fontenc}

\RequirePackage[protrusion=true,expansion=true]{microtype}

% Disable paragraph indentation, and increase gap
\RequirePackage{parskip}

%=================================
% header and footer
\RequirePackage{scrlayer-scrpage}
\pagestyle{scrheadings}
\deftriplepagestyle{pagestyle}
%   [0.5pt]
%   [0.3pt]
  {}
  {}
  {\headmark}
  {}
  {\pagemark}
  {}

\pagestyle{pagestyle}
\renewcommand{\chapterpagestyle}{pagestyle}


%=================================
% draw pictures
\RequirePackage{tikz}
\usetikzlibrary{arrows,positioning,calc} 
\tikzstyle{labeled}=[execute at begin node=$\scriptstyle,
   execute at end node=$]
\RequirePackage{graphicx}

%=================================
% title page
% define university 
\def\@university{no university}
\newcommand{\university}[1]{
  \def\@university{#1}
}
% define course id
\def\@courseid{CS 000}
\newcommand{\courseid}[1]{
  \def\@courseid{#1}
}
% define version
\def\@version{Great Year}
\newcommand{\version}[1]{
  \def\@version{#1}
}
% define instructor info
\def\@instructor{Instructor}
\newcommand{\instructor}[1]{
  \def\@instructor{#1}
}
% make title
\renewcommand{\maketitle}{
    \centering
    {\scshape{\Large  \@university, \@courseid} \par}
    \vspace{1.5cm}
    {\huge\bfseries{\@title} \par}
    \vspace{2cm}
    \@instructor
    \vspace{2cm}
    \vfill
    % Bottom of the page
    {\Large\itshape \@author \par}
    {\large \@version \par}
}

%=================================
% add current instructor info 
% on the right
\newcommand{\curinstructor}[1]{
    % instructor info
    \vfill
    \begin{flushright}
    Instructor: #1
    \end{flushright}
}
