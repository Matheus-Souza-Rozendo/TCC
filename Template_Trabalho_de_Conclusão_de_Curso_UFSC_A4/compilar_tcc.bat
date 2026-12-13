@echo off
rem Recompila o TCC (pdflatex + biber + pdflatex) e gera o main.pdf nesta pasta.
rem Usa o MiKTeX instalado no sistema.
cd /d "%~dp0"
set "PATH=%LOCALAPPDATA%\Programs\MiKTeX\miktex\bin\x64;%PATH%"

where pdflatex >nul 2>nul
if errorlevel 1 (
    echo ERRO: MiKTeX ^(pdflatex^) nao encontrado no sistema.
    goto fim
)

echo [1/4] Primeira compilacao com pdflatex...
pdflatex -interaction=nonstopmode main.tex >nul
if errorlevel 1 goto erro

echo [2/4] Processando referencias bibliograficas ^(biber^)...
biber main >nul

echo [3/4] Segunda compilacao com pdflatex...
pdflatex -interaction=nonstopmode main.tex >nul
if errorlevel 1 goto erro

echo [4/4] Compilacao final com pdflatex...
pdflatex -interaction=nonstopmode main.tex >nul
if errorlevel 1 goto erro

echo.
echo Pronto: main.pdf atualizado com sucesso!
goto fim

:erro
echo.
echo A compilacao falhou. Veja os erros no main.log ^(linhas que comecam com "!"^):
echo.
findstr /b /c:"!" main.log

:fim
pause
