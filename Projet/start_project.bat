@echo off
echo ================================================
echo   Configuration du Projet Bibliotheque Django
echo ================================================
echo.

REM Verifier si Django est installe
python -c "import django" 2>nul
if errorlevel 1 (
    echo [ETAPE 1/6] Installation des dependances...
    pip install django pillow
    echo.
) else (
    echo [ETAPE 1/6] Django deja installe - OK
    echo.
)

echo [ETAPE 2/6] Creation des migrations...
python manage.py makemigrations
echo.

echo [ETAPE 3/6] Application des migrations...
python manage.py migrate
echo.

echo [ETAPE 4/6] Creation des dossiers media...
if not exist "media" mkdir media
if not exist "media\book_covers" mkdir media\book_covers
echo Dossiers media crees - OK
echo.

echo [ETAPE 5/6] Verification du projet...
python manage.py check
echo.

echo ================================================
echo   Configuration terminee avec succes!
echo ================================================
echo.
echo Pour creer un superutilisateur admin:
echo   python manage.py createsuperuser
echo.
echo Pour lancer le serveur:
echo   python manage.py runserver
echo.
echo Ensuite, acces:
echo   - Site: http://127.0.0.1:8000/
echo   - Admin: http://127.0.0.1:8000/admin/
echo.
pause