# Carpintería · muestra del sistema

Versión de muestra para clientes, publicada con GitHub Pages:

**https://hernanjvillarino.github.io/carpinteria-gestion-demo/**

Siempre se ve la última versión en ese mismo link. Cada versión nueva pisa `index.html`.

## Publicar una versión nueva

1. Armar la muestra (en el proyecto: `muestra-cliente/fuente/`, `python3 build.py`).
2. Desde este repo:

```bash
./publicar.sh ruta/a/muestra-sistema-carpinteria.html "qué cambió"
```

El script copia el archivo como `index.html`, hace commit y push a `main`. Pages tarda uno o dos minutos en actualizarse.

Sin script: en GitHub, *Add file → Upload files*, subir el HTML con el nombre `index.html` y confirmar.
