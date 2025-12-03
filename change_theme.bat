@echo off
echo ========================================
echo    CHANGEMENT DE THEME - BIBLIOTHEQUE
echo ========================================
echo.
echo Themes disponibles:
echo 1. Bleu moderne (professionnel)
echo 2. Vert nature (apaisant)  
echo 3. Orange energique (dynamique)
echo 4. Violet original (actuel)
echo.
set /p choice="Choisissez un theme (1-4): "

if "%choice%"=="1" (
    copy "static\admin\css\blue_theme.css" "static\admin\css\custom_admin.css"
    echo Theme BLEU applique avec succes!
) else if "%choice%"=="2" (
    copy "static\admin\css\green_theme.css" "static\admin\css\custom_admin.css"
    echo Theme VERT applique avec succes!
) else if "%choice%"=="3" (
    copy "static\admin\css\orange_theme.css" "static\admin\css\custom_admin.css"
    echo Theme ORANGE applique avec succes!
) else if "%choice%"=="4" (
    echo Theme VIOLET deja actif!
) else (
    echo Choix invalide!
    goto :eof
)

echo.
echo Redemarrez le serveur Django pour voir les changements:
echo python manage.py runserver
echo.
pause