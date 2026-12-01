# ComfyUI Local Setup

Instalador sencillo para usar **ComfyUI en local** en Windows con CPU o gráfica integrada Intel Iris Xe.

Este repositorio no sube imágenes a Internet. Todo el procesamiento es local.

## Cómo instalar

1. Descarga este repositorio como ZIP y descomprímelo.
2. Haz doble clic en `install.bat`.
3. Espera a que termine la descarga y extracción.
4. Abre la carpeta `ComfyUI_windows_portable`.
5. Ejecuta `run_cpu.bat`.
6. Abre en el navegador: http://127.0.0.1:8188

## Uso básico de inpainting

1. En ComfyUI, carga una imagen local.
2. Usa el nodo de máscara para pintar solo la zona que quieres modificar.
3. Escribe el prompt positivo y negativo.
4. Genera varias variantes.
5. Guarda el resultado en la carpeta `output`.

## Prompt de ejemplo

**Positivo:**

```text
líquido blanco sobre la cara, realista, coherente con la iluminación de la foto, sin cambiar el rostro, sin cambiar el fondo, sin cambiar la pose, alta calidad, fotorrealista
```

**Negativo:**

```text
deformed face, extra fingers, blurry, low quality, cartoon, changed background, changed pose, watermark, text
```

## Notas para Intel Iris Xe

- Usa imágenes de 512x768 o similares.
- Usa modelos cuantizados GGUF si están disponibles.
- La generación será lenta porque Iris Xe no tiene VRAM dedicada.
- Para vídeo, este equipo no es adecuado.

## Privacidad

- No subas imágenes a servicios web.
- Usa solo fotos propias o con consentimiento explícito.
- Guarda los resultados cifrados si contienen material sensible.
