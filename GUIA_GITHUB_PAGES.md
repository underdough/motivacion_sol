# 🚀 Guía para publicar en GitHub Pages

## Paso 1: Crear repositorio en GitHub

1. Ve a https://github.com
2. Haz clic en el botón **"New"** (o el ícono +)
3. Nombre del repositorio: `para-sol` (o el que prefieras)
4. Descripción: "Sitio web personalizado para Sol"
5. Selecciona **"Public"** (para que GitHub Pages funcione gratis)
6. **NO** marques "Add a README file" (ya tenemos uno)
7. Haz clic en **"Create repository"**

## Paso 2: Subir el código desde tu computadora

Abre PowerShell o CMD en esta carpeta y ejecuta estos comandos:

```bash
# 1. Inicializar repositorio git
git init

# 2. Agregar todos los archivos
git add .

# 3. Hacer el primer commit
git commit -m "Primer commit: Sitio web para Sol"

# 4. Conectar con GitHub (REEMPLAZA con tu URL)
git remote add origin https://github.com/TU-USUARIO/para-sol.git

# 5. Cambiar a rama main
git branch -M main

# 6. Subir el código
git push -u origin main
```

**IMPORTANTE:** Reemplaza `TU-USUARIO` con tu nombre de usuario de GitHub.

## Paso 3: Activar GitHub Pages

1. Ve a tu repositorio en GitHub
2. Haz clic en **"Settings"** (Configuración)
3. En el menú lateral, haz clic en **"Pages"**
4. En **"Source"**, selecciona:
   - Branch: **main**
   - Folder: **/ (root)**
5. Haz clic en **"Save"**
6. Espera 1-2 minutos

## Paso 4: Ver tu sitio

Tu sitio estará disponible en:
```
https://TU-USUARIO.github.io/para-sol/
```

## 🎵 ¿Funcionará la música?

✅ **SÍ** - GitHub Pages usa HTTPS, por lo que YouTube API funcionará perfectamente.

## 🔄 Para actualizar el sitio después

Cada vez que hagas cambios:

```bash
git add .
git commit -m "Descripción de los cambios"
git push
```

Los cambios aparecerán en 1-2 minutos.

## ❓ Problemas comunes

### "Permission denied"
Necesitas autenticarte con GitHub. Usa un Personal Access Token:
1. GitHub → Settings → Developer settings → Personal access tokens
2. Generate new token (classic)
3. Marca "repo"
4. Copia el token y úsalo como contraseña

### "Repository not found"
Verifica que la URL del repositorio sea correcta.

### La música no funciona
- Verifica que estés accediendo por HTTPS (no HTTP)
- Abre la consola del navegador (F12) para ver errores
- Algunos videos pueden tener restricciones regionales

## 📝 Actualizar canciones

Edita `front/canciones.js`, luego:
```bash
git add front/canciones.js
git commit -m "Actualizar canciones"
git push
```
