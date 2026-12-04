# Práctica calificada: Sistematización y métodos estadísticos

## 1. Propósito
Explorar si existe asociación lineal entre las horas semanales de práctica con R y el puntaje obtenido en una evaluación de estadística, utilizando estadística descriptiva y la correlación de Pearson.

## 2. Procedencia de los datos
Los datos son **simulados** y fueron proporcionados en la consigna de la práctica calificada de la asignatura Sistematización y Métodos Estadísticos (semestre 2026-II). No representan mediciones de estudiantes reales.

## 3. Estructura del proyecto

```text
practica_estadistica/
├── Practica_Estadistica.Rproj
├── analisis.R
├── README.md
├── .gitignore
├── datos/
│   └── practica.csv
└── resultados/             # Se crea al ejecutar el script; está ignorada por Git
```

## 4. Variables
- `id`: identificador único del registro.
- `horas`: horas semanales de práctica con R.
- `puntaje`: calificación de la evaluación, sobre 20 puntos.

El archivo original se conserva sin modificaciones en `datos/practica.csv`.

## 5. Manejo de datos faltantes y validación
Se reciben 11 registros. El registro E11 tiene `puntaje = NA`, por lo que no forma un par completo para la correlación. Se excluye únicamente E11 del análisis por pares completos. Por tanto, se analizan 10 estudiantes.

El script comprueba que existan las columnas requeridas, que los identificadores no estén duplicados, que las horas sean iguales o mayores que cero y que los puntajes estén entre 0 y 20. Los valores faltantes no se reemplazan ni se imputan.

## 6. Resultados descriptivos

| Variable | n | Media | Desviación estándar muestral |
|---|---:|---:|---:|
| Horas semanales | 10 | 5.50 | 3.03 |
| Puntaje | 10 | 15.30 | 2.75 |

Las desviaciones estándar son muestrales (función `sd()` de R, con divisor n − 1).

## 7. Correlación de Pearson
- Número de pares completos: **n = 10**.
- Coeficiente de Pearson: **r = 0.9406**.
- Valor p bilateral: **p = 0.0000508** (aproximadamente).
- Intervalo de confianza del 95 % para r: **[0.7625; 0.9862]**.
- Nivel de significancia: **α = 0.05**.

### Interpretación
La correlación es positiva y de magnitud muy fuerte: en estos datos, un mayor número de horas semanales de práctica tiende a acompañarse de un mayor puntaje. Como el valor p es menor que 0.05, se rechaza la hipótesis nula de ausencia de correlación lineal poblacional. El intervalo de confianza del 95 % también se encuentra por encima de cero, lo que es compatible con una asociación positiva.

Sin embargo, el tamaño de muestra es pequeño (10 pares) y los datos son simulados. El resultado describe una asociación lineal en este conjunto, pero no demuestra que practicar más horas cause un mayor puntaje. Tampoco debe generalizarse a todos los estudiantes sin una muestra real y un diseño apropiado.

## 8. Requisitos
- R instalado.
- RStudio instalado.
- Git instalado y reconocido por RStudio.
- Cuenta de GitHub y acceso al repositorio privado del equipo.
- No se requieren paquetes externos: el script utiliza funciones de R base.

## 9. Pasos para reproducir el análisis
1. Clonar el repositorio desde GitHub o descargar una copia.
2. Abrir `Practica_Estadistica.Rproj` en RStudio.
3. Confirmar que el directorio de trabajo corresponde a la raíz del proyecto.
4. Ejecutar en la consola:

   ```r
   source("analisis.R")
   ```

5. Comprobar que se generan `resultados/resumen.csv`, `resultados/dispersion.png`, `resultados/correlacion.txt` y `resultados/sesion.txt`.
6. Revisar que la consola reporte 11 registros recibidos, 10 pares completos analizados y E11 excluido; verificar también n = 10 y r ≈ 0.9406.

La carpeta `resultados/` está incluida en `.gitignore` porque los archivos se regeneran desde el script. `datos/practica.csv`, `analisis.R`, `README.md`, `.gitignore` y el archivo `.Rproj` sí deben estar versionados.

## 10. Activación de Git en RStudio
Cada integrante debe realizar estos pasos en su propio equipo:
1. Instalar Git si aún no está instalado.
2. En RStudio, abrir **Tools > Global Options > Git/SVN** y activar la interfaz de control de versiones.
3. Verificar que RStudio detecta el ejecutable de Git. Si no lo detecta, indicar la ruta de Git, reiniciar RStudio y comprobar `git --version` en la pestaña Terminal.
4. Configurar la identidad propia en la Terminal:

   ```bash
   git config --global user.name "Nombre Apellido"
   git config --global user.email "correo asociado a GitHub"
   ```

5. Crear un repositorio privado en GitHub, agregar un README inicial e invitar al segundo integrante y al docente. Cada invitado debe aceptar la invitación.
6. Clonar el repositorio desde **File > New Project > Version Control > Git**.
7. Confirmar que aparece la pestaña Git y documentar en este README quién verificó la activación y cómo lo hizo. Adjuntar una captura por integrante donde se vea el panel Git y la rama activa, sin mostrar contraseñas, tokens ni credenciales.

**Registro por completar por el equipo:**
- Integrante 1: [nombre] — verificación de Git: [describir comprobación] — evidencia: [archivo/captura].
- Integrante 2: [nombre] — verificación de Git: [describir comprobación] — evidencia: [archivo/captura].
- Docente invitado: [confirmar invitación aceptada].

## 11. Colaboración verificable con GitHub
Realicen el flujo en el repositorio real del equipo. Ejemplo de organización:

- Rama `main`: versión integrada y evaluable.
- Rama `analisis`: cambios en `analisis.R` y resultados del análisis documentados.
- Rama `documentacion`: cambios en `README.md` y documentación.

Cada integrante debe crear al menos un commit sustantivo, con un mensaje descriptivo, y subir su rama. Ejemplos de mensajes:

```bash
git switch -c analisis
git add analisis.R datos/practica.csv
git commit -m "Agrega script reproducible y valida datos"
git push -u origin analisis
```

Para el segundo integrante:

```bash
git switch main
git pull origin main
git switch -c documentacion
git add README.md .gitignore Practica_Estadistica.Rproj
git commit -m "Documenta metodologia y reproduccion del proyecto"
git push -u origin documentacion
```

Después, cada integrante abre un pull request (PR) desde su rama hacia `main`. La otra persona revisa el PR y deja un comentario técnico útil. Ejemplo de observación: “El script debe ejecutarse desde la raíz del proyecto; conviene detenerlo con un mensaje claro si no encuentra `datos/practica.csv`”. El autor responde y realiza un commit correctivo si corresponde. Antes de integrar, actualicen la rama que lo necesite con los cambios de `main` y resuelvan conflictos. La entrega final debe quedar en `main`.

**Registro real obligatorio (no inventar):**
- PR de `analisis`: [URL] — revisor: [nombre] — observación y solución: [describir].
- PR de `documentacion`: [URL] — revisor: [nombre] — observación y solución: [describir].
- Commit reproducido en `main` (hash completo): [pegar hash].
- Commit final entregado en `main` (hash completo): [pegar hash].
- Verificación desde clon nuevo y sesión limpia: [fecha, integrante y resultado].

## 12. Respuestas individuales

### Integrante 1 — [nombre]
**1. ¿Qué información permite repetir el análisis con los mismos datos y qué habría que hacer para estudiar la misma pregunta con datos nuevos?**

Para repetir el análisis con los mismos datos se necesita el archivo original `datos/practica.csv`, el script `analisis.R`, la estructura del proyecto, los requisitos de software y las instrucciones de ejecución documentadas en el README. También es importante conservar la versión del código mediante Git, identificando el commit exacto. Para estudiar la misma pregunta con datos nuevos, se debe recolectar una nueva muestra de estudiantes, registrar las horas semanales de práctica y sus puntajes con las mismas definiciones y criterios, actualizar una copia del CSV y ejecutar el mismo procedimiento. Se debe documentar la fecha, población, método de selección y cualquier cambio en la medición.

### Integrante 2 — [nombre]
**1. ¿Qué información permite repetir el análisis con los mismos datos y qué habría que hacer para estudiar la misma pregunta con datos nuevos?**

Para reproducir los resultados se requieren los datos originales, el código de análisis, la organización de carpetas y las instrucciones y versiones del entorno documentadas. El historial de Git permite identificar qué versión del código se ejecutó. Para responder la pregunta con datos nuevos, se recopilarían observaciones nuevas de horas de práctica y puntajes, manteniendo las mismas variables y criterios, y luego se volvería a ejecutar el script. Los datos nuevos deben conservarse como una versión identificable y documentarse sus características.

### Respuesta de cada integrante a la pregunta 2
**¿Qué diferencia hay entre un commit y un pull request, y cómo ayuda la revisión a detectar un problema concreto de reproducibilidad?**

Un commit es un registro de cambios guardado en el historial de Git, acompañado de un mensaje que explica qué se modificó. Un pull request es una solicitud para incorporar los cambios de una rama a otra, por ejemplo, de `analisis` a `main`; permite revisar el código y conversar sobre posibles mejoras antes de integrarlo. La revisión puede detectar problemas que impidan reproducir el análisis. Por ejemplo, un revisor puede advertir que el script utiliza una ruta absoluta del computador de quien lo creó, en lugar de la ruta relativa `datos/practica.csv`. Esa ruta fallaría al clonar el repositorio en otro equipo. Al corregirla y probar `source("analisis.R")` desde un clon nuevo, se mejora la reproducibilidad.

> Cada integrante debe adaptar las respuestas individuales con su propia redacción y completar su nombre.

## 13. Evidencia final de entrega
Antes de entregar, completar:
- [ ] URL del repositorio privado con acceso para el docente.
- [ ] Dos pull requests enlazados y revisados.
- [ ] Hash completo del commit reproducido en `main`.
- [ ] Hash del commit final entregado, si es distinto.
- [ ] Captura del panel Git y rama activa de cada integrante.
- [ ] Evidencia de ejecución desde un clon nuevo y una sesión limpia.
- [ ] Confirmación de que se regeneran los cuatro archivos de `resultados/`.
