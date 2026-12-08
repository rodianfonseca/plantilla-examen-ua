# Plantilla de Examen Universitario para Quarto (`examen-ua`)

Extensión de formato personalizado en PDF para **Quarto** diseñada para crear exámenes universitarios de manera rápida, limpia y modular utilizando únicamente un encabezado **YAML** y sintaxis **Markdown**. 

Encapsula toda la complejidad de LaTeX en una plantilla instalable que maximiza el aprovechamiento del espacio en hoja tamaño carta (*letterpaper*) mediante un diseño compacto de dos columnas.

## Características principales

* **Separación total de contenido y diseño:** Redacta las preguntas, opciones y tablas en Markdown puro sin escribir código estructural de LaTeX.
* **Optimización máxima del espacio:** Márgenes estrechos, encabezado compacto, línea única de identificación del estudiante (`Nombre`, `Fila`, `Puesto` y `Fecha`) y listas ajustadas mediante `enumitem`.
* **Tablas fluidas en dos columnas:** Incluye un filtro Lua (`columnas.lua`) que convierte automáticamente las tablas de Markdown en entornos `tabularx` adaptados al ancho de cada columna, evitando los errores habituales de `longtable` en diseños multicolumna.
* **Macros integradas:** Atajos listos para usar en preguntas de emparejamiento o falso/verdadero (`( )`) y líneas de respuesta (`\linea{}`).

---

## Instalación

Asegúrate de tener instalado **Quarto** ($\ge 1.4.0$) y una distribución de LaTeX (como TinyTeX, TeX Live o MiKTeX).

### Opción 1: Crear un proyecto nuevo desde cero (Recomendado)
Este comando descarga la extensión y crea automáticamente un archivo `.qmd` base listo para editar:

```bash
quarto use template rodianfonseca/plantilla-examen-ua
```


### Opción 2: Instalar en un proyecto existente
Si ya tienes una carpeta con tus archivos, instala únicamente la extensión con:

```bash
quarto add rodianfonseca/plantilla-examen-ua
```

---

## Uso y configuración

### 1. Encabezado YAML

En tu archivo `.qmd`, invoca el formato `examen-ua-pdf` y define los metadatos del examen:

```yaml
---
format: examen-ua-pdf
asignatura: Botánica II
periodo: 2025-1
grupo: "G1"
programa: Biología
facultad: Ciencias Básicas
tipo-examen: Examen parcial
temas: Evolución de las semillas y Gimnospermas
date: 2026-10-14
logo: ua.png
# Opciones adicionales de diseño (opcionales):
columnas: 2
font-size: 9pt
---
```

#### Parámetros disponibles

| Parámetro | Descripción | Valor por defecto |
| :--- | :--- | :--- |
| `asignatura` | Nombre de la materia o curso. | *Requerido* |
| `periodo` | Semestre o período académico (ej. `2025-1`). | Opcional |
| `grupo` | Código o número de grupo (ej. `G1`). | Opcional |
| `programa` | Programa académico o carrera. | *Requerido* |
| `facultad` | Nombre de la facultad. | *Requerido* |
| `tipo-examen` | Tipo de evaluación (Parcial, Quiz, Final, Taller). | `Examen parcial` |
| `temas` | Temática evaluada en el examen. | Opcional |
| `date` | Fecha de aplicación del examen (YYYY-MM-DD). | Opcional |
| `logo` | Ruta a la imagen del logotipo institucional. | Opcional |
| `columnas` | Número de columnas del cuerpo del examen. | `2` |
| `font-size` | Tamaño base de la fuente del documento. | `9pt` |

---

### 2. Redacción de preguntas en Markdown

#### Preguntas de selección múltiple
Utiliza listas anidadas estándar. El primer nivel se numera automáticamente (`1.`, `2.`) y los niveles internos adoptan el formato `a)`, `b)`, `c)`, `d)`:

```markdown
1. Elija la respuesta correcta. Sólo puede escoger una opción.

   a. ¿Qué grupo de gimnospermas vivientes posee elementos de los vasos en su xilema?
      a. Cycadophyta
      b. Ginkgophyta
      c. Coniferophyta
      d. Gnetophyta
```

#### Preguntas de emparejamiento (Tablas)
Escribe una tabla estándar en Markdown. Si colocas paréntesis vacíos `( )` al inicio de la celda de descripción, la plantilla los convertirá automáticamente en un espacio uniforme para responder:

```markdown
2. Empareje los términos con la descripción o función.

   | Término | Descripción/Función |
   |---|---|
   | A. Grano de polen | ( ) Microgametofito masculino inmaduro. |
   | B. Nucela | ( ) Megasporangio carnoso de las plantas con semilla. |
```

#### Imágenes y líneas para completar
Puedes insertar imágenes ajustando su ancho relativo a la columna y crear cuadrículas sin encabezado para que el estudiante complete nombres:

```markdown
3. Identifique las estructuras señaladas en la figura.

   ![](esquema.png){width=75% fig-align="center"}

   | | |
   |---|---|
   | **a.** \linea{2.7cm} | **b.** \linea{2.7cm} |
   | **c.** \linea{2.7cm} | **d.** \linea{2.7cm} |
```

#### Salto manual de columna
Para forzar que una pregunta pase a la siguiente columna, utiliza el bloque `columnbreak`:

```markdown
::: {.columnbreak}
:::
```

---

## Compilación

Para generar el archivo PDF final, ejecuta en tu terminal:

```bash
quarto render examen.qmd
```
