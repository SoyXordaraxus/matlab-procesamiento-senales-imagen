# MATLAB — Procesamiento de señales e imagen, y Arduino

Código de prácticas de señales analógicas / procesamiento de señales e imagen en MATLAB, más una práctica de Arduino.

## Contenido

### `senales/` — Señales en MATLAB (`.m`)
- `Senoidal.m`, `Cuadrada.m`, `Cierra.m` (triangular manual), `todo.m`, `3 Señales.m` y `4 Señales.m`: generación y graficación de señales senoidal, cuadrada, triangular y diente de sierra. Nota: `3 Señales.m` y `4 Señales.m` tienen contenido idéntico en el equipo original; se conservan ambos con su nombre.
- `calcular el coeficiente de aproximación.m`, `Calcular.m` y `Calcular_Nico.m`: cálculo del coeficiente óptimo de aproximación C12 de una señal cuadrada con una senoidal (integración con `trapz`) y gráfica del error. `Calcular_Nico.m` es la variante guardada en la subcarpeta `Nico` del equipo original; difiere ligeramente de `Calcular.m`.
- `Funciones.m`: aproximación progresiva de la señal cuadrada sumando armónicos impares (1, 3, 5 y 7), con gráfica de error por etapa. La copia idéntica que estaba en la subcarpeta `Nico` no se duplicó aquí.

### `imagen/` — Procesamiento de imagen (`.m`)
- `Imagenes.m`: lectura de una imagen (`Fondo2.jpg`, no incluida), visualización con distintos mapas de color (`gray`, `jet`, `winter`) y ajuste de contraste con `imadjust`.

### `arduino/` — Theremin con sensores ultrasónicos
- `theremin.ino`: práctica de theremin con dos sensores ultrasónicos (HC-SR04): la mano derecha controla el tono/nota y la mano izquierda el volumen, con salida por bocina/buzzer. Originalmente guardado como `PRACTICA THEREMIN USANDO SENSORES.txt`; se renombró a `.ino` conservando el contenido.

### `compilador/`
- `Compilador.txt`: código en C++ de un compilador sencillo (análisis léxico, tabla de símbolos y palabras reservadas), trabajo en equipo guardado originalmente junto a los archivos de MATLAB. Se conserva su nombre y extensión originales.

## Proyectos MATLAB no incluidos (interfaces `.mlapp`)

Varios proyectos de la materia se hicieron con App Designer de MATLAB, cuya interfaz se guarda en archivos binarios `.mlapp`. Esos archivos no se subieron por este método (solo se sube código de texto UTF-8), pero los proyectos son:

- **Pantalla verde / chroma key**: sustitución de fondo verde en imagen/video.
- **Espectros**: análisis/visualización de espectros de señales.
- **Audio subliminal**: mezcla de audio con mensajes subliminales.
- **Transformación de imagen**: transformaciones geométricas/de intensidad sobre imágenes.
- **Imagen 3D**: visualización tridimensional de imágenes.
- **Distorsionador de voz**: modificación/distorsión de la voz grabada.
- **Operaciones de señales**: operaciones entre señales seno, coseno, triangular y cuadrada.
- **Calculadora de integrales**: cálculo de integrales desde una interfaz gráfica.

Tampoco se incluyeron archivos `.zip`, `.docx`, audios ni imágenes binarias del equipo original.
