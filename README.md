<p align="center">
  <img src="assets/splash/logo.png" width="200" alt="Recuerdos logo">
</p>

# Recuerdos foto legado

App familiar Flutter para compartir el legado fotográfico. Las fotos viven en una carpeta de Google Drive compartida y los metadatos colaborativos en Firestore.

**Stack:** Flutter + Riverpod + Firebase Auth (anónimo) + Firestore + Google Drive API + CachedNetworkImage

<p align="center">
    <img src="assets/screenshots/screenshots.jpg" alt="Screenshots">
</p>

## Features V1

- Grid de fotos con caché en disco
- Creación y edición de metadatos para cada imagen
- Visualización de fotos completa y con zoom x4
- Descarga de fotos en galería
- Búsqueda por nombre/descripción/lugar/año/tags
- Detalle con Lugar/Año/Descripción editable
- Tags con chip y añadir/borrar
- Comentarios con avatar diferenciados por color e iniciales del nombre y borrado de comentarios solo posible por el autor
- Nombre de usuario con SharedPreferences y diálogo al inicio para completar esa info
- Tema oscuro #121212 + seed yellow #D4B878

## Setup

1. Clonar
```bash
git clone https://github.com/A-Cuellar/recuerdos-foto-legado.git
cd recuerdos-foto-legado
flutter pub get