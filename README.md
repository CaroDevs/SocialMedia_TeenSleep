# Redes sociales y sueño en adolescentes
Análisis de la relación entre el uso de redes sociales y el sueño en adolescentes de 13 a 19 años, con Python (Google Colab), SQL y Power BI. 
**Contexto:** simulado (escenario escolar hipotético). **Datos:** dataset público de Kaggle, sin identificadores personales; no se sabe si son reales o sintéticos.

## Pregunta y usuario
¿Se relaciona el uso de redes sociales con dormir menos de 7 horas en adolescentes de 13 a 19 años?

- **Usuario:** Una persona de bienestar u orientación escolar que diseña una campaña de hábitos de sueño.
- **Decisión:** Datos que se pueden presentar para ver el comportamiento de hábitos del sueño en jovenes, enfocado en limitar las redes sociales o plantearse de forma general para todos.

## Fuentes
| Archivo | Qué representa una fila | Periodo | Origen y permiso |
|---|---|---|---|
| `datos/original/Teen_Mental_Health_Dataset.csv` | Un adolescente de 13 a 19 años  | Sin fecha (periodo no disponible) | Kaggle, usuario argonnxx: <https://www.kaggle.com/datasets/argonnxx/teen-mental-health>.|
| `datos/limpios/teen_mental_health_limpio.csv` | Un adolescente (1200 filas, 16 columnas: 13 originales + 3 creadas) | Sin fecha | Generado por el cuaderno a partir del original |

## Estructura

```
SocialMedia_TeenSleep/
├── README.md                       
├── datos/
│   ├── original/                    
│   └── limpios/                     
├── sql/Consultas_SQL.sql
├── notebooks/sueno_y_redes_sociales_en_jovenes.ipynb
├── tablero/Tablero_Redes_Sueno.pbix
└── docs/                            ← ficha de alcance y diccionario, ficha de indicadores,
                                       hallazgos y recomendaciones, tabla de reconciliación
```

La bitácora de limpieza está dentro del cuaderno, en la sección de la limpieza.

## Cómo reproducirlo
1. Abre `notebooks/sueno_y_redes_sociales_en_jovenes.ipynb` en Google Colab. Sube `Teen_Mental_Health_Dataset.csv` a la carpeta `/content` y usa **Entorno de ejecución › Reiniciar y ejecutar todo**. El cuaderno descarga `teen_mental_health_limpio.csv` y `tabla_reconciliacion.csv`.
2. En DB Browser for SQLite, importa `datos/limpios/teen_mental_health_limpio.csv` como la tabla `teen_mental_health_limpio` y ejecuta `sql/Consultas_SQL.sql`.
3. En Power BI Desktop, abre `tablero/Tablero_Redes_Sueno.pbix`. 

## Cifra de control

**1200 jóvenes**, sueño promedio **6.45 h**, **60.1 %** duerme menos de 7 horas (721 de 1200) y **58.6 %** con uso alto de redes (197 de 336). El cuaderno lo comprueba con un ✅ («Indicadores 1 a 4 comprobados por dos caminos»), la consulta 1 del SQL da 1200 y 6.45, y las tarjetas de Power BI muestran los mismos valores.

## Indicadores

| Indicador | Valor |
|---|---|
| Sueño promedio | 6.45 horas por noche |
| Jóvenes que duermen menos de 7 h | 60.1 % (721 de 1200) |
| Menos de 7 h con uso alto de redes (más de 6 h al día) | 58.6 % (197 de 336) |
| Sueño promedio con uso bajo / medio / alto | 6.54 / 6.37 / 6.49 horas |

Rangos de uso de redes: bajo (hasta 3 h), medio (3 a 6 h) y alto (más de 6 h). Cifras comprobadas en Python, SQL y Power BI.

## Decisiones importantes
- Se usa el **dataset completo** (1200 filas). Primero se trabajó con un recorte de 199 filas y se cambió al completo para tener grupos más grandes.
- El original no se toca. La limpieza no descartó filas: 1200 originales = 1200 en la base limpia + 0 en revisión + 0 copias.
- «Duerme poco» significa dormir **menos de 7 horas**, y los rangos de uso de 3 y 6 horas son decisiones del proyecto.
- Los promedios por grupo se calculan con totales, no promediando promedios.
- `depression_label` tiene solo 31 casos con valor 1 (2.6 %). Se explora de forma descriptiva en el cuaderno y no se usa para las conclusiones.

## Hallazgos, recomendaciones y límites

**Hallazgos**
1. Más de la mitad de los jóvenes duerme menos de 7 horas (60.1 %, promedio 6.45 h).
2. No se observa relación entre las horas de redes sociales y las horas de sueño (correlación -0.009; con la pantalla antes de dormir, 0.010).
3. El sueño corto aparece en todos los niveles de uso (57.9 %, 62.5 % y 58.6 %) y las diferencias entre grupos son pequeñas y sin patrón.

**Recomendaciones**
1. Plantear la campaña de hábitos de sueño para todos los estudiantes de 13 a 19 años, y no solo para quienes usan más las redes sociales.
2. Recoger datos propios del colegio, con fecha y método conocidos, antes de decidir si limitar las redes debe ser el foco.

**Límites:** dataset de Kaggle sin fecha ni método de recolección conocido y posiblemente simulado; no hay identificador, así que no se puede comprobar que cada fila sea una persona distinta. Los resultados muestran asociación, no una causa.

## Próximos pasos (plan de mejora)

- Recoger datos propios del colegio, con fecha, método y autorización de estudiantes y familias.
- Incluir factores que este dataset no mide: horario de entrada al colegio y hora de acostarse.
- Medir el sueño antes y después de la campaña para ver si cambia.

## Aportes y uso de IA

- **Autora:** Diana Carolina Montoya Cardona.
- **Uso de IA:** se usó Claude como apoyo para ajustar el código de Colab y SQL, y apoyo en redacción de las fichas. Las cifras se verificaron ejecutando el cuaderno, las consultas SQL y el tablero de Power BI.

## Versiones

- **1.0 (15 dic 2026):** versión final con el dataset completo.
- **0.2:** la pregunta pasó de «influye» a «se relaciona», porque los datos muestran asociación; se agregó la exploración de `depression_label`.
- **0.1:** primera versión con un recorte de 199 filas.

