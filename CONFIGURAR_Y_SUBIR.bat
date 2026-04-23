@echo off
chcp 65001 >nul
cls
echo ============================================================
echo 🚀 Configuración y subida a GitHub Pages
echo ============================================================
echo.

REM Verificar si git está instalado
where git >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Git no está instalado
    echo 📥 Descárgalo desde: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo ✓ Git encontrado
echo.

REM Configurar usuario de Git
echo 📝 Configurando Git...
echo.
set /p EMAIL="Ingresa tu email de GitHub: "
set /p NOMBRE="Ingresa tu nombre: "

git config --global user.email "%EMAIL%"
git config --global user.name "%NOMBRE%"

echo.
echo ✓ Git configurado
echo.

REM Crear repositorio en GitHub
echo ============================================================
echo 📌 PASO 1: Crear repositorio en GitHub
echo ============================================================
echo.
echo 1. Ve a: https://github.com/new
echo 2. Nombre del repositorio: para-sol
echo 3. Descripción: Sitio web personalizado para Sol
echo 4. Selecciona "Public"
echo 5. NO marques "Add a README file"
echo 6. Haz clic en "Create repository"
echo.
pause
echo.

REM Obtener URL del repositorio
set /p REPO_URL="Pega la URL de tu repositorio (ej: https://github.com/usuario/para-sol.git): "

echo.
echo ============================================================
echo 📤 Subiendo código a GitHub...
echo ============================================================
echo.

REM Hacer commit
git commit -m "Primer commit: Sitio web para Sol"

REM Agregar remote
git remote add origin %REPO_URL%

REM Cambiar a rama main
git branch -M main

REM Subir código
git push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ============================================================
    echo ✅ ¡Código subido exitosamente!
    echo ============================================================
    echo.
    echo 📌 PASO 2: Activar GitHub Pages
    echo.
    echo 1. Ve a tu repositorio en GitHub
    echo 2. Haz clic en "Settings"
    echo 3. En el menú lateral, haz clic en "Pages"
    echo 4. En "Source", selecciona:
    echo    - Branch: main
    echo    - Folder: / (root^)
    echo 5. Haz clic en "Save"
    echo 6. Espera 1-2 minutos
    echo.
    echo 🌐 Tu sitio estará en:
    echo    https://TU-USUARIO.github.io/para-sol/
    echo.
) else (
    echo.
    echo ❌ Error al subir el código
    echo.
    echo Posibles soluciones:
    echo 1. Verifica que la URL del repositorio sea correcta
    echo 2. Asegúrate de tener permisos en el repositorio
    echo 3. Puede que necesites un Personal Access Token
    echo.
)

pause
