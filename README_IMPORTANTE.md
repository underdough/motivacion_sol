# 🎵 Reproductor de Música para Sol

## ⚠️ PROBLEMA ACTUAL

El reproductor de YouTube **NO funciona** cuando abres `index.html` directamente haciendo doble clic.

**Razón:** YouTube API requiere que el sitio se ejecute desde un servidor web (http://), no desde archivos locales (file://).

## ✅ SOLUCIÓN MÁS FÁCIL

### Windows (Doble clic):

1. **Haz doble clic en `INICIAR_SERVIDOR.bat`**
2. Se abrirá una ventana negra (¡NO LA CIERRES!)
3. Tu navegador se abrirá automáticamente en http://localhost:8000
4. ¡Listo! El reproductor funcionará

### Si no funciona el .bat:

1. Abre PowerShell o CMD en esta carpeta
2. Ejecuta: `python -m http.server 8000`
3. Abre tu navegador en: http://localhost:8000

## 🎼 ALTERNATIVA SIN SERVIDOR

Si no quieres usar servidor, puedo cambiar el código para usar:

1. **Spotify embebido** - Funciona sin servidor
2. **SoundCloud embebido** - Funciona sin servidor  
3. **Archivos de audio locales** - Descarga las canciones como MP3

¿Cuál prefieres? Dime y lo cambio inmediatamente.

## 📝 Canciones actuales

Las canciones están en `front/canciones.js`. Los IDs son correctos pero necesitan servidor para funcionar.

## ❓ ¿Necesitas ayuda?

Dime qué método prefieres:
- ✅ Usar el servidor (más fácil, solo doble clic en el .bat)
- 🎵 Cambiar a Spotify
- 🎵 Cambiar a SoundCloud
- 📁 Usar archivos MP3 locales
