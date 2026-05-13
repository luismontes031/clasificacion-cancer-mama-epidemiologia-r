# clasificacion-cancer-mama-epidemiologia-r
Proyecto de apoyo analítico para investigación epidemiológica utilizando R, regresión logística y Support Vector Machine (SVM) para clasificación predictiva de tumores benignos y malignos.

# Clasificación de Cáncer de Mama con Machine Learning en R

## Descripción

Proyecto de clasificación supervisada desarrollado en R utilizando una base de datos de cáncer de mama. El objetivo es construir modelos capaces de clasificar tumores como benignos o malignos a partir de características morfológicas del tumor.

Este proyecto combina análisis exploratorio, selección de variables, regresión logística y Support Vector Machine (SVM), con interpretación estadística y clínica de los resultados.

## Objetivo

Construir y evaluar modelos de clasificación para predecir si un tumor de mama es benigno o maligno utilizando variables promedio relacionadas con tamaño, textura, irregularidad y simetría tumoral.

## Base de datos

La base contiene 569 observaciones y 32 variables.

La variable objetivo es:

- `diagnosis`: diagnóstico del tumor.
  - `B`: Benigno
  - `M`: Maligno

Posteriormente fue transformada a factor:

- `Benigno`
- `Maligno`

## Estructura de variables

Las variables del dataset se organizan principalmente en tres grupos:

- Variables terminadas en `_mean`: valores promedio.
- Variables terminadas en `_se`: error estándar o variabilidad.
- Variables terminadas en `_worst`: peor valor observado.

Para este primer modelo se trabajó únicamente con variables `_mean`, con el fin de construir un modelo más interpretable.

## Análisis exploratorio

Se revisaron valores atípicos mediante boxplots en variables relevantes como:

- `radius_mean`
- `perimeter_mean`
- `area_mean`
- `concavity_mean`
- `symmetry_mean`

Se observaron valores extremos superiores en algunas variables, especialmente en medidas de tamaño e irregularidad tumoral. Sin embargo, estos valores no fueron eliminados, ya que pueden representar tumores malignos reales y aportar información relevante al modelo.

## Análisis de correlación

Se identificó alta correlación entre variables relacionadas con tamaño tumoral:

| Variables | Correlación |
|---|---|
| radius_mean - perimeter_mean | 1.00 |
| radius_mean - area_mean | 0.99 |
| perimeter_mean - area_mean | 0.99 |

Esto indica que estas variables contienen información muy similar. Por esta razón, se decidió conservar `area_mean` como representante del tamaño tumoral.

También se observó alta correlación entre variables de irregularidad tumoral, como `compactness_mean`, `concavity_mean` y `concave points_mean`.

## Selección de variables

Para construir un modelo interpretable se seleccionaron las siguientes variables:

| Variable | Interpretación |
|---|---|
| area_mean | Tamaño promedio del tumor |
| texture_mean | Heterogeneidad o textura del tumor |
| concavity_mean | Irregularidad del borde tumoral |
| symmetry_mean | Simetría del tumor |

Inicialmente se incluyó `fractal_dimension_mean`, pero fue retirada porque no resultó significativa en la regresión logística.

## División de datos

La base fue dividida en:

- 80% entrenamiento
- 20% prueba

Resultados:

| Conjunto | Observaciones | Variables |
|---|---:|---:|
| Train | 456 | 6 |
| Test | 113 | 6 |

## Modelo 1: Regresión logística

Se construyó un modelo de regresión logística para clasificar tumores benignos y malignos.

### Modelo inicial

El modelo inicial incluyó:

- `area_mean`
- `texture_mean`
- `concavity_mean`
- `symmetry_mean`
- `fractal_dimension_mean`

La variable `fractal_dimension_mean` no fue significativa, por lo que se construyó un segundo modelo más simple.

### Modelo final

Variables del modelo final:

- `area_mean`
- `texture_mean`
- `concavity_mean`
- `symmetry_mean`

Todas las variables resultaron estadísticamente significativas.

### Interpretación

Los resultados indican que el aumento en el área, la textura, la concavidad y la alteración de la simetría se asocian con mayor probabilidad de malignidad.

El modelo final obtuvo un AIC menor que el modelo inicial, indicando mejor equilibrio entre ajuste y simplicidad.

## Resultados: Regresión logística

Matriz de confusión:

| Predicción | Real Benigno | Real Maligno |
|---|---:|---:|
| Benigno | 64 | 3 |
| Maligno | 7 | 39 |

Métricas principales:

| Métrica | Resultado |
|---|---:|
| Accuracy | 91.15% |
| Sensitivity | 90.14% |
| Specificity | 92.86% |
| Balanced Accuracy | 91.50% |
| Kappa | 0.8141 |

## Modelo 2: Support Vector Machine

Se construyó un modelo SVM lineal utilizando las mismas variables seleccionadas.

Antes de entrenar el modelo, las variables predictoras fueron escaladas, ya que SVM depende de distancias matemáticas y las variables tienen diferentes magnitudes.

## Resultados: SVM lineal

El modelo SVM obtuvo los mismos resultados que la regresión logística:

| Métrica | Resultado |
|---|---:|
| Accuracy | 91.15% |
| Sensitivity | 90.14% |
| Specificity | 92.86% |
| Balanced Accuracy | 91.50% |
| Kappa | 0.8141 |

## Comparación de modelos

| Modelo | Accuracy | Balanced Accuracy | Kappa |
|---|---:|---:|---:|
| Regresión logística | 91.15% | 91.50% | 0.8141 |
| SVM lineal | 91.15% | 91.50% | 0.8141 |

Ambos modelos presentaron el mismo desempeño, lo cual sugiere que las variables seleccionadas permiten una separación relativamente lineal entre tumores benignos y malignos.

## Conclusiones

Los modelos desarrollados mostraron buen desempeño para clasificar tumores benignos y malignos.

La regresión logística permitió una interpretación estadística clara de las variables asociadas a malignidad.

El modelo SVM lineal obtuvo un desempeño equivalente al modelo logístico, lo que sugiere que el problema puede ser adecuadamente abordado mediante modelos lineales con las variables seleccionadas.

Las variables relacionadas con tamaño, textura, concavidad y simetría tumoral fueron relevantes para la clasificación.

Este proyecto demuestra un flujo básico de Machine Learning aplicado a salud: limpieza, análisis exploratorio, selección de variables, modelado, evaluación e interpretación.

## Herramientas utilizadas

- R
- readxl
- caret
- e1071
- Machine Learning supervisado
- Regresión logística
- Support Vector Machine

## Autor

Luis Alberto Sánchez Montes
