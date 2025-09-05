@echo off
setlocal enabledelayedexpansion

REM === Dossier contenant les fichiers .sed ===
set "INPUT_DIR=.\luz_fauche1"

REM === Dossier de sortie pour les fichiers .txt ===
set "OUTPUT_DIR=.\converted_luz1_txt"

REM === Crée le dossier de sortie s’il n’existe pas ===
if not exist "%OUTPUT_DIR%" (
    mkdir "%OUTPUT_DIR%"
)

echo Conversion des fichiers .sed en .txt...

REM === Boucle sur chaque fichier .sed ===
for %%F in ("%INPUT_DIR%\*.sed") do (
    set "filename=%%~nF"
    echo Traitement de %%~nxF...
    type "%%F" > "%OUTPUT_DIR%\!filename!.txt"
)

echo Terminé ! Fichiers créés dans : %OUTPUT_DIR%
pause