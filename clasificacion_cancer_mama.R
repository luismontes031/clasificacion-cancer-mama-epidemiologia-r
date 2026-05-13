# =========================================================
# CLASIFICACIÓN DE CÁNCER DE MAMA CON MACHINE LEARNING EN R
# Autor: Luis Alberto Sánchez Montes
# =========================================================


# =========================================================
# 1. CARGAR LIBRERÍAS
# =========================================================

library(readxl)
library(caret)
library(e1071)


# =========================================================
# 2. IMPORTAR BASE DE DATOS
# =========================================================

# Ajustar la ruta según ubicación del archivo
cancer_mama <- read_excel("datos/breast-cancer.xlsx")


# Revisar estructura inicial
str(cancer_mama)
summary(cancer_mama)


# =========================================================
# 3. CONVERTIR VARIABLE OBJETIVO A FACTOR
# =========================================================

# B = Benigno
# M = Maligno

cancer_mama$diagnosis <- factor(
  cancer_mama$diagnosis,
  levels = c("B", "M"),
  labels = c("Benigno", "Maligno")
)


# Verificar conversión
class(cancer_mama$diagnosis)
table(cancer_mama$diagnosis)


# =========================================================
# 4. ANÁLISIS EXPLORATORIO: BOXPLOTS
# =========================================================

par(mfrow = c(2, 3))

boxplot(cancer_mama$radius_mean,
        main = "radius_mean")

boxplot(cancer_mama$perimeter_mean,
        main = "perimeter_mean")

boxplot(cancer_mama$area_mean,
        main = "area_mean")

boxplot(cancer_mama$concavity_mean,
        main = "concavity_mean")

boxplot(cancer_mama$symmetry_mean,
        main = "symmetry_mean")


# Restaurar visualización
par(mfrow = c(1, 1))


# =========================================================
# 5. MATRIZ DE CORRELACIÓN
# =========================================================

# Seleccionar solo variables numéricas
numericas <- cancer_mama[, sapply(cancer_mama, is.numeric)]

# Calcular matriz de correlación
correlaciones <- cor(numericas)

# Visualizar matriz redondeada
round(correlaciones, 2)


# =========================================================
# 6. SELECCIÓN DE VARIABLES
# =========================================================

# Se seleccionan variables mean representativas:
# area_mean: tamaño tumoral
# texture_mean: textura / heterogeneidad
# concavity_mean: irregularidad
# symmetry_mean: simetría

modelo_cancer <- cancer_mama[, c(
  "diagnosis",
  "area_mean",
  "texture_mean",
  "concavity_mean",
  "symmetry_mean",
  "fractal_dimension_mean"
)]


# Revisar base seleccionada
str(modelo_cancer)
summary(modelo_cancer)


# =========================================================
# 7. DIVISIÓN TRAIN / TEST
# =========================================================

set.seed(123)

indice <- createDataPartition(
  modelo_cancer$diagnosis,
  p = 0.80,
  list = FALSE
)

train <- modelo_cancer[indice, ]
test <- modelo_cancer[-indice, ]


# Revisar tamaños
dim(train)
dim(test)


# =========================================================
# 8. MODELO DE REGRESIÓN LOGÍSTICA INICIAL
# =========================================================

modelo_logistico <- glm(
  diagnosis ~ .,
  data = train,
  family = binomial
)

summary(modelo_logistico)


# =========================================================
# 9. MODELO LOGÍSTICO FINAL
# =========================================================

# Se retira fractal_dimension_mean porque no fue significativa

modelo_logistico2 <- glm(
  diagnosis ~ area_mean +
    texture_mean +
    concavity_mean +
    symmetry_mean,
  data = train,
  family = binomial
)

summary(modelo_logistico2)


# =========================================================
# 10. PREDICCIONES REGRESIÓN LOGÍSTICA
# =========================================================

probabilidades <- predict(
  modelo_logistico2,
  newdata = test,
  type = "response"
)

predicciones_log <- ifelse(
  probabilidades > 0.5,
  "Maligno",
  "Benigno"
)

predicciones_log <- factor(
  predicciones_log,
  levels = c("Benigno", "Maligno")
)


# Matriz de confusión regresión logística
confusionMatrix(
  predicciones_log,
  test$diagnosis
)


# =========================================================
# 11. PREPROCESAMIENTO PARA SVM
# =========================================================

# SVM requiere escalamiento porque trabaja con distancias

preproceso <- preProcess(
  train[, -1],
  method = c("center", "scale")
)

train_scaled <- predict(
  preproceso,
  train[, -1]
)

train_scaled$diagnosis <- train$diagnosis


test_scaled <- predict(
  preproceso,
  test[, -1]
)

test_scaled$diagnosis <- test$diagnosis


# =========================================================
# 12. MODELO SVM LINEAL
# =========================================================

modelo_svm <- svm(
  diagnosis ~ .,
  data = train_scaled,
  kernel = "linear"
)


# Predicciones SVM
pred_svm <- predict(
  modelo_svm,
  newdata = test_scaled
)


# Matriz de confusión SVM
confusionMatrix(
  pred_svm,
  test_scaled$diagnosis
)


# =========================================================
# 13. COMPARACIÓN GENERAL
# =========================================================

# Regresión logística:
# Accuracy = 91.15%
# Balanced Accuracy = 91.50%
# Kappa = 0.8141

# SVM lineal:
# Accuracy = 91.15%
# Balanced Accuracy = 91.50%
# Kappa = 0.8141

# Ambos modelos mostraron desempeño equivalente.
