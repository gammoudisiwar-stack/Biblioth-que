@echo off
echo ====================================================
echo   Application du Theme Feminin Sdia_Girls_Library
echo ====================================================
echo.

echo [ETAPE 1/3] Collecte des fichiers statiques...
python manage.py collectstatic --noinput
echo.

echo [ETAPE 2/3] Verification du projet...
python manage.py check
echo.

echo ====================================================
echo   Theme Feminin Applique avec Succes!
echo ====================================================
echo.
echo IMPORTANT: Videz le cache de votre navigateur!
echo   - Chrome/Edge: Ctrl + Shift + Delete
echo   - Ou simplement: Ctrl + Shift + R dans l'admin
echo.
echo [ETAPE 3/3] Lancement du serveur...
echo Acces: http://127.0.0.1:8000/admin/
echo.
python manage.py runserver