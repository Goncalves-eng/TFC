\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{istmdee}[2025/10/21 Classe ISTM TFC]

% Carregar classe-base do LaTeX
\LoadClass[a4paper,12pt,oneside]{book}

\newcommand{\LogoFicheiro}{}

%Uma flag para a versão final
\newif\iffinalversion
\finalversionfalse


\DeclareOption{final}{
	\def\@istm@versao{final}
	\finalversiontrue
	\renewcommand{\LogoFicheiro}{figuras/logoColorido.png}
	}
	
\DeclareOption{trabalho}{
	\def\@istm@versao{trabalho}
	\finalversionfalse
	\renewcommand{\LogoFicheiro}{figuras/logoPretoBranco.png}
	}
\DeclareOption{revisão}{\def\@istm@versao{revisão}}

\ExecuteOptions{trabalho} % opção padrão: trabalho
\ProcessOptions\relax

\RequirePackage{ifthen}
\RequirePackage{iftex}
\ifPDFTeX
\ClassError{istm-tfc}{%
	Esta classe requer XeLaTeX ou LuaLaTeX.\MessageBreak
	Compile com `xelatex` ou `lualatex`.%
}{}
\else
\RequirePackage{fontspec}      % Necessário para XeLaTeX/LuaLaTeX
\RequirePackage{polyglossia}   % Idiomas
\setdefaultlanguage{portuguese}
\fi

% ===================================================
% Pacotes essenciais
% ===================================================
\RequirePackage{etoolbox}
\RequirePackage{geometry}
\RequirePackage{amsmath, amssymb}
\RequirePackage{amsfonts}
\RequirePackage{graphicx, subfig, subfloat, caption}     % imagens
\newcommand{\BaseImagePath}{figuras/}
\graphicspath{{\BaseImagePath}}

\RequirePackage{tikz}   
\usetikzlibrary{calc, positioning, shadows, backgrounds}

%\newcommand{\FullPageBackground}[2]{red}{
%	\begin{tikzpicture}[remember picture, overlay, on background layer]
%		\fill[#1, opacity=#2]
%		(current page.south west) rectangle (current page.north east);
%	\end{tikzpicture}
%}

\RequirePackage[dvipsnames,table]{xcolor} % cores
\RequirePackage{pagecolor}    % para mudar a cor do fundo
\RequirePackage{xparse}
\RequirePackage{etoolbox}

\AtEndOfClass{
	\@ifpackageloaded{hyperref}{}{
		\RequirePackage{hyperref}
	}

%Variavel que armazena o path do logotipo do ISTM
\newcommand{\logo}[1]{\def\@logo{#1.}} 

\makeatletter
	\ifdefstring{\@istm@versao}{final}{%
		\hypersetup{colorlinks=false, hidelinks=true}%
		\AtBeginDocument{\nopagecolor
		\definecolor{PRIMEIRACOR}{RGB}{207,79,16}
		\definecolor{SEGUNDACOR}{RGB}{90,90,90}
		\definecolor{TERCEIRACOR}{RGB}{235,235,235}
		}%
	}{%
		\hypersetup{colorlinks=true, linkcolor=blue, urlcolor=cyan, citecolor=magenta}
		\AtBeginDocument{%\pagecolor{gray!10}
		\definecolor{PRIMEIRACOR}{RGB}{0,0,0}
		\definecolor{SEGUNDACOR}{RGB}{0,0,0}
		\definecolor{TERCEIRACOR}{RGB}{0,0,0}
		}
	}%
\makeatother
}


% ===================================================
% Comandos de metadados
% ===================================================
\renewcommand{\contentsname}{Índice General}
\newcommand{\maiusculas}[1]{\MakeUppercase{#1}} % letras miusculas
\newcommand{\autor}[1]{\def\@autor{#1}}
\newcommand{\titulo}[1]{\def\@titulo{\textcolor{PRIMEIRACOR}{#1}}}
\newcommand{\dataentrega}[1]{\def\@dataentrega{#1}}
\newcommand{\departamento}[1]{\def\@departamento{#1}}
\newcommand{\investigacao}[1]{\def\@investigacao{#1}}
\newcommand{\tutor}[1]{\def\@tutor{#1}}
\newcommand{\cotutor}[1]{\def\@cotutor{#1}}
\newcommand{\presidente}[1]{\def\@presidente{#1}}
\newcommand{\arguente}[1]{\def\@argunte{#1}}
\newcommand{\local}[1]{\def\@local{#1}}
\newcommand{\palavraschaves}[1]{\def\@palavraschave{#1.}}
\newcommand{\keywords}[1]{\def\@keywords{#1.}}

% ---------------------------------------------------------
% Cabeçalhos e rodapés com TikZ
% ---------------------------------------------------------
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}     % customização de títulos
\RequirePackage{setspace}     % espaçamento
\RequirePackage{longtable, array, booktabs, multirow, threeparttable, lipsum}
\RequirePackage{background}   % marca d'água
\RequirePackage[nottoc]{tocbibind} % incluir lista de figuras/tabelas no índice
\RequirePackage{footnote}     % notas de rodapé
\RequirePackage[backend=biber,style=ieee,language=portuguese,sorting=none,hyperref=true,natbib=true]{biblatex}
%\RequirePackage{cleveref}    % referências inteligentes
\RequirePackage[many]{tcolorbox}    	% for COLORED BOXES (tikz and xcolor included)
\RequirePackage{multicol}
% ===================================================
% Margens e configurações gerais
% ===================================================
\geometry{
	top=3cm,
	bottom=2.5cm,
	left=3cm,
	right=2.5cm
}
\setlength{\headheight}{15pt}

% ===================================================
% Fonte principal
% ===================================================
%\setmainfont{NewsGotT.ttf}[Path=./fontes/]
\setmainfont{Trebuchet MS}

%% To Do Notes Package
\RequirePackage[spanish,
colorinlistoftodos,
size=footnotesize,
figwidth=8cm,
color=greenfill,
bordercolor=greenborder,
linecolor=greenborder
]{todonotes}
% Para que el ancho de la nota ocupe el margen realmente
\setlength{\marginparwidth}{2.4cm}

% ===================================================
% Comandos para a revisão
% ===================================================
\newcommand{\revisar}[1]{\todo[color=red,bordercolor=red,linecolor=red]{#1}}
% Comandos para controlar a alteração
\newcommand{\revisao}[1]{{\color{blue}{}#1}} % Para escrever o novo texto da revisão
\newcommand{\eliminar}[1]{{\color{red}\sout{#1}}} % Para marcar como eliminado el texto actual


% ===================================================
% Títulos
% ===================================================
\titleformat{\chapter}[display]
{\sffamily\bfseries\Huge\color{PRIMEIRACOR}}
{\vspace{-2em}\rule{\textwidth}{1pt}\\[4pt]\fontsize{60}{72}\setmainfont{Trebuchet MS}\thechapter}
{10pt}
{\filcenter}
[\vspace{4pt}\rule{\textwidth}{1pt}\vspace{2em}]
\setmainfont{Trebuchet MS}\titlespacing*{\chapter}{0pt}{0pt}{30pt}


\titleformat{\section}
{\sffamily\bfseries\Large\color{PRIMEIRACOR}}
{\thesection}{1em}{}
\titlespacing*{\section}{0pt}{16pt}{8pt}

\titleformat{\subsection}
{\sffamily\bfseries\normalsize\color{SEGUNDACOR}}
{\thesubsection}{1em}{}
\titlespacing*{\subsection}{0pt}{10pt}{5pt}

% ---------------------------------------------------------
% Cabeçalhos e rodapés com TikZ
% ---------------------------------------------------------

% Estilo para páginas de início de capítulo (plain)
\fancypagestyle{plain}{%
	\fancyhf{} % limpa cabeçalho e rodapé
	\renewcommand{\headrulewidth}{0pt} % remove linha do cabeçalho
	% rodapé com número decorativo
	\fancyfoot[C]{%
		\begin{tikzpicture}[remember picture,overlay]
			\fill[PRIMEIRACOR] (0,0) rectangle (\textwidth,0.45cm);
			\node[circle,draw=PRIMEIRACOR,fill=white,text=black,thick,
			minimum size=0.75cm,font=\bfseries\sffamily\small]
			at (\textwidth/2,0.22cm) {\thepage};
		\end{tikzpicture}%
	}
}

% Estilo principal para o documento
\pagestyle{fancy}
\fancyhf{} % limpa cabeçalho e rodapé

% Cabeçalho: título do capítulo à esquerda com quebra automática
\fancyhead[L]{%
	\textcolor{SEGUNDACOR}{\small\parbox[t]{0.65\textwidth}{\leftmark}}%
}

% Cabeçalho: nome da instituição à direita
\fancyhead[R]{\textcolor{SEGUNDACOR}{\small Instituto Superior Técnico Militar}}

% Remove a linha do cabeçalho padrão
\renewcommand{\headrulewidth}{0.4pt} % linha fina normal nas páginas internas

% Rodapé: barra inferior com número de página central
\fancyfoot[C]{%
	\begin{tikzpicture}[remember picture,overlay]
		\fill[PRIMEIRACOR] (0,0) rectangle (\textwidth,0.45cm);
		\node[circle,draw=PRIMEIRACOR,fill=white,text=black,thick,
		minimum size=0.75cm,font=\bfseries\sffamily\small]
		at (\textwidth/2,0.22cm) {\thepage};
	\end{tikzpicture}%
}

% ===================================================
% Glossários e acrônimos
% ===================================================
\RequirePackage[acronyms,
nohypertypes={acronym,notacion,simbolos,glosario},
nogroupskip,
nopostdot
]{glossaries}
\RequirePackage{glossaries-extra}
\newglossary[glg]{glosario}{gls}{glo}{Glosario}
\setabbreviationstyle[acronym]{long-short-user}

\makeglossaries

\renewcommand*{\glsnamefont}[1]{\sffamily\bfseries\color{PRIMEIRACOR}{#1}}
\renewcommand*{\glossarysection}[2][]{%
	\chapter*{#1}%
	\addcontentsline{toc}{chapter}{#1}%
}

\newcommand{\listofacronyms}{%
	\printglossary[type=\acronymtype, title={Lista de Abreviaturas e Siglas}]
}

\newcommand{\glossario}{%
	
	\addcontentsline{toc}{chapter}{Glossário de Termos}
	\printglossary[type=glosario, title={Glossário de Termos}]
}

% ===================================================
% Marca d'água
% ===================================================
\backgroundsetup{
	scale=1,
	color=black!2,
	opacity=1,
	angle=0,
	position=current page.center,
	contents={}
}


\newtcolorbox{boxL}{
	fontupper = \color{black},
	width = 10cm,
	rounded corners,
	arc = 6pt,
	%colback = sub, 
	colframe = black!50, 
	boxrule = 0pt, 
	bottomrule = 4.5pt 
}

\renewcommand{\maketitle}{
	\thispagestyle{empty}
	\pagenumbering{roman}
	\setcounter{page}{1}
	
	\newcommand{\gap}{12mm}
	\newcommand{\innergap}{4mm}
	\newcommand{\rulewouter}{2pt}
	\newcommand{\rulewinner}{1pt}
	\newcommand{\shadowoff}{4pt}
	
	\begin{tikzpicture}[remember picture, overlay]
		
		\fill[PRIMEIRACOR, fill opacity=0.03, draw opacity=0]
		($(current page.south west)+(\gap-\shadowoff, \gap-\shadowoff)$) rectangle
		($(current page.north east)-(\gap-\shadowoff,\gap-\shadowoff)$);
		
		\draw[line width=\rulewouter, color=SEGUNDACOR]
		($(current page.south west)+(\gap,\gap)$) rectangle
		($(current page.north east)-(\gap,\gap)$);
		
		\draw[line width=\rulewinner, color=PRIMEIRACOR]
		($(current page.south west)+(\gap+\innergap,\gap+\innergap)$) rectangle
		($(current page.north east)-(\gap+\innergap,\gap+\innergap)$);
	\end{tikzpicture}
	
	\begin{center}

	\begin{figure}
		\centering
		\includegraphics[scale=0.3]{\LogoFicheiro}\\
		INSTITUTO SUPERIOR TÉCNICO MILITAR\\
		DIRECÇÃO PARA OS ASSUNTOS ACADÉMICOS\\
		\maiusculas{\@departamento}\\
	\end{figure}
	
	\vfill
	{\Large\bfseries\maiusculas{\@titulo}}\\[2cm]
	\vfill
	\textbf{\maiusculas{\@autor}}\\[0.3cm]
	\vfill
	\local, \@dataentrega
	
			% === Barras decorativas no canto inferior direito ===
	%		\begin{tikzpicture}[remember picture,overlay]
	%				% Primeira barra (maior)
	%				\fill[PRIMEIRACOR]
	%				([xshift=-3cm,yshift=1cm]current page.south east)
	%				-- ++(0,0.3cm) -- ++(2.5cm,0) -- ++(0,-0.3cm) -- cycle;
	%				% Segunda barra (menor, acima da outra)
	%				\fill[PRIMEIRACOR!70!black]
	%				([xshift=-2cm,yshift=1.6cm]current page.south east)
	%				-- ++(0,0.3cm) -- ++(1.5cm,0) -- ++(0,-0.3cm) -- cycle;
	%			\end{tikzpicture}	
\end{center}
}		

\newcommand{\folhaderosto}{
	\newpage
	\thispagestyle{empty}
	\pagenumbering{roman}
	\setcounter{page}{2}

	\vspace*{-2cm}
	\begin{center}
		\includegraphics[scale=0.4]{\LogoFicheiro}\\
		INSTITUTO SUPERIOR TÉCNICO MILITAR\\
		DIRECÇÃO PARA OS ASSUNTOS ACADÉMICOS\\
		\maiusculas{\@departamento}
	\end{center}
	\vfill

	\begin{center}
		{\Large\textbf{\maiusculas{\@titulo}}}\\
		\vfill
		\begin{flushright}

			\begin{boxL}
				Este Trabalho de Fim de Curso foi apresentado ao Instituto Superior Técnico Militar, como parte dos requisitos para a obtenção do grau de Licenciado em Engenharia Electrotécnica.
			\end{boxL}
			
		\end{flushright}
		\vfill
		\begin{flushleft}
			\textbf{Nome do Autor:} \@autor\\[0.5cm]
			\textbf{Linha de Investigação:} \@investigacao\\[0.5cm]
			\textbf{Orientador:} \@tutor
		\end{flushleft}
		\vfill
		\local, \@dataentrega
	\end{center}
	\clearpage
}


\newcommand{\folhadeaprovacao}{
	\iffinalversion
	\thispagestyle{empty}
	\pagenumbering{roman}

	\begin{center}
		\includegraphics[scale=0.4]{\LogoFicheiro}\\
		INSTITUTO SUPERIOR TÉCNICO MILITAR\\
		DIRECÇÃO PARA OS ASSUNTOS ACADÉMICOS\\
		\maiusculas{\@departamento}
	\end{center}

%	\vfill
%	\begin{center}
%		\textbf{\Large FOLHA DE APROVAÇÃO} \\[2cm]
%	\end{center}
%
%	\begin{flushleft}
%		\vspace{0.5cm}
%		\noindent\textbf{Título do Trabalho:} \@titulo \\
%		\vspace{0.4cm}
%		\noindent\textbf{Autor:} \@autor \\
%		\vspace{0.4cm}
%		\noindent\textbf{Linha de Investigação:} \@investigacao \\
%	\end{flushleft}
%
%	\vspace{0.6cm}
%	\noindent
%	Este Trabalho de Fim de Curso foi apresentado ao Instituto Superior Técnico Militar, como parte dos requisitos para a obtenção do grau de Licenciado em Engenharia Electrotécnica, e foi aprovado pela banca examinadora composta pelos docentes abaixo assinados.
%
%	\vspace{2cm}
%	\begin{flushleft}
%		\begin{tabular}{p{10cm} l}
%			\rule{10cm}{0.4pt} & Orientador \\
%			\@tutor & \\[1.5cm]
%
%			\rule{10cm}{0.4pt} & Presidente do Júri \\
%			\@presidente & \\[1.5cm]
%
%			\rule{10cm}{0.4pt} & Arguente \\
%			\@arguente & \\
%		\end{tabular}
%	\end{flushleft}
%
%	\vfill
%	\begin{center}
%		\local, \@dataentrega
%	\end{center}

	\clearpage
	\fi
}


% ===================================================
% Ambientes especiais
% ===================================================
\newenvironment{resumo}{
	\chapter*{Resumo}
	\addcontentsline{toc}{chapter}{Resumo}
	\vspace{-1em}
	\begin{spacing}{1.2}
		\normalfont
	}{
	\end{spacing}
	\vspace{1cm}
	\noindent\textbf{Palavras-chave:} \@palavraschave

}


\newenvironment{foreignabstract}{
	\chapter*{Abstract}
	\vspace{-1em}
	\begin{spacing}{1.2}
		\normalfont
	}{
	\end{spacing}
	\vspace{1cm}
	\noindent\textbf{Keywords:} \@palavraschave
}


\newenvironment{agradecimentos}{
	\chapter*{Agradecimentos}
	\addcontentsline{toc}{chapter}{Agradecimentos}
	\vspace{-1em}
	\begin{spacing}{1.2}
		\normalfont
	}{
	\end{spacing}
	\vspace{1em}
}


\newenvironment{dedicatoria}{
	\chapter*{Dedicatória}
	\addcontentsline{toc}{chapter}{Dedicatória}
	\vspace{-1em}
	\begin{spacing}{1.2}
		\normalfont
	}{
	\end{spacing}
	\vspace{1em}
}

% ===================================================
% Anexos e Apéndices
% ===================================================
\newcommand{\anexos}{%
	\cleardoublepage
	\chapter*{Anexos}
	\addcontentsline{toc}{chapter}{Anexos}
	\renewcommand{\thesection}{\Alph{section}}
	\setcounter{section}{0}
}


\newcommand{\apendices}{%
	\cleardoublepage
	\chapter*{Apéndices}
	\addcontentsline{toc}{chapter}{Apéndices}
	\renewcommand{\thesection}{\Alph{section}}
	\setcounter{section}{0}
}


\newcommand\epigrafe[2]{
	\gdef\@epig{#1}
	\gdef\@epigs{#2}
	\cleardoublepage
	\begin{flushright}
		\begin{minipage}{60mm}
			\begin{flushright}
				\textit{\@epig}
				\vspace{0.5cm}

				\@epigs
			\end{flushright}
		\end{minipage}
	\end{flushright}
}



\endinput
