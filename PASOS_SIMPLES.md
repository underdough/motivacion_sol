# 🚀 Pasos Simples para Publicar

## Opción 1: Usando el script automático (MÁS FÁCIL)

1. **Haz doble clic en `CONFIGURAR_Y_SUBIR.bat`**
2. Sigue las instrucciones en pantalla
3. ¡Listo!

## Opción 2: Manual

### PASO 1: Crear repositorio en GitHub

1. Ve a https://github.com/new
2. Nombre: `para-sol`
3. Público ✓
4. Click en "Create repository"

### PASO 2: Configurar Git (solo la primera vez)

Abre PowerShell aquí y ejecuta:

```powershell
git config --global user.email "tu-email@ejemplo.com"
git config --global user.name "Tu Nombre"
```

### PASO 3: Subir el código

```powershell
# Ya hicimos: git init y git add .
# Solo falta:

git commit -m "Sitio web para Sol"
git remote add origin https://github.com/TU-USUARIO/para-sol.git
git branch -M main
git push -u origin main
```

**IMPORTANTE:** Reemplaza `TU-USUARIO` con tu usuario de GitHub.

### PASO 4: Activar GitHub Pages

1. Ve a tu repositorio en GitHub
2. Settings → Pages
3. Source: **main** branch, **/ (root)** folder
4. Save
5. Espera 1-2 minutos

### PASO 5: ¡Ver tu sitio!

```
https://TU-USUARIO.github.io/para-sol/
```

## 🎵 La música funcionará automáticamente

GitHub Pages usa HTTPS, así que YouTube API funcionará sin problemas.

## 🔄 Para actualizar después

```powershell
git add .
git commit -m "Actualización"
git push
```

## ❓ ¿Necesitas ayuda?

Si tienes problemas, dime qué error ves y te ayudo.
