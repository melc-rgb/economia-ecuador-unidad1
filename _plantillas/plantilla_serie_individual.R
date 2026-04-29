# =====================================================================
# Taller integrador — Unidad 1 — Tarea grupal individual
# Plantilla para análisis de una serie sectorial vs. PIB
# =====================================================================
# Esta plantilla está diseñada para que cada integrante del equipo la
# adapte a su serie asignada (liquidez, fiscal, comercio exterior o
# inflación). Las secciones marcadas con [AJUSTAR] requieren
# personalización.
#
# Estructura recomendada:
#   - Una subcarpeta por integrante en el repositorio del equipo
#   - Dentro: data/, scripts/, output/, README.md
# =====================================================================


# ---------------------------------------------------------------------
# PASO 0: Metadatos del análisis
# ---------------------------------------------------------------------

# [AJUSTAR] Nombre del integrante
autor <- "Nombre del integrante"

# [AJUSTAR] Serie analizada (ej: "Especies Monetarias en Circulación")
serie_nombre <- "Mi serie"

# [AJUSTAR] Institución que publica los datos
fuente <- "BCE / MEF / INEC"

# [AJUSTAR] Frecuencia: "mensual", "trimestral" o "anual"
frecuencia <- "mensual"


# ---------------------------------------------------------------------
# PASO 1: Cargar paquetes
# ---------------------------------------------------------------------
library(readxl)


# ---------------------------------------------------------------------
# PASO 2: Definir rutas de los archivos descargados
# ---------------------------------------------------------------------

# [AJUSTAR] Ruta al archivo de tu serie sectorial
ruta_serie <- "02_liquidez/data/serie_bce.xlsx"

# Ruta al archivo del PIB trimestral (compartido con el grupo)
ruta_pib <- "01_pib/data/pib_trimestral_bce.xlsx"


# ---------------------------------------------------------------------
# PASO 3: Leer y limpiar la serie sectorial
# ---------------------------------------------------------------------

# [AJUSTAR] Inspeccionar y elegir hoja/filas a saltar
excel_sheets(ruta_serie)

serie_raw <- read_excel(ruta_serie, sheet = 1, skip = 3)
head(serie_raw)

# [AJUSTAR] Estructura del data frame según las columnas de tu archivo
serie <- data.frame(
  fecha = serie_raw[[1]],
  valor = as.numeric(serie_raw[[2]])
)


# ---------------------------------------------------------------------
# PASO 4: Si la serie es mensual, agregarla a trimestral
# ---------------------------------------------------------------------
# Para comparar con el PIB trimestral, las series mensuales deben
# agregarse. La regla de agregación depende del tipo de variable:
#   - Variables stock (saldos al cierre del mes):     usar el último mes del trimestre
#   - Variables flujo (montos del mes):               sumar los tres meses
#   - Índices (IPC, etc.):                            promediar los tres meses

# [AJUSTAR] Elegir la lógica correcta para tu serie. Ejemplo para flujo:

# library(lubridate)
# serie$anio      <- year(serie$fecha)
# serie$trimestre <- quarter(serie$fecha)
# serie_trim <- aggregate(valor ~ anio + trimestre, data = serie, FUN = sum)
# serie_trim <- serie_trim[order(serie_trim$anio, serie_trim$trimestre), ]


# ---------------------------------------------------------------------
# PASO 5: Tasa de variación interanual de la serie sectorial
# ---------------------------------------------------------------------
# Para datos mensuales: comparar t vs t-12
# Para datos trimestrales: comparar t vs t-4

n <- nrow(serie)
rezago <- ifelse(frecuencia == "mensual", 12, 4)

serie$var_interanual <- NA_real_
for (i in (rezago + 1):n) {
  serie$var_interanual[i] <- (serie$valor[i] / serie$valor[i - rezago] - 1) * 100
}


# ---------------------------------------------------------------------
# PASO 6: Cargar la variación interanual del PIB ya calculada
# ---------------------------------------------------------------------
# El PIB trimestral fue calculado en el ejercicio guiado en clase.
# Cargamos directamente la tabla generada.

pib <- read.csv("01_pib/output/pib_trimestral_calculado.csv")


# ---------------------------------------------------------------------
# PASO 7: Gráfico de la serie sectorial en niveles
# ---------------------------------------------------------------------

plot(serie$valor,
     type = "l",
     col  = "#0F6E56",
     lwd  = 2,
     main = paste("Serie:", serie_nombre, "—", fuente),
     xlab = paste("Período (", frecuencia, ")", sep = ""),
     ylab = "Valor en su unidad original")


# ---------------------------------------------------------------------
# PASO 8: Gráfico comparativo — variación interanual de la serie
#         vs variación interanual del PIB real
# ---------------------------------------------------------------------
# Si la serie es mensual, conviene primero agregarla a trimestral
# (paso 4). Si las longitudes no calzan, alinear por fecha antes de
# graficar superpuesto.

# [AJUSTAR] Esto es un esquema base. Adaptar al data frame de tu serie.

# par(mfrow = c(2, 1), mar = c(4, 4, 2, 1))
# plot(pib$var_interanual, type = "l", col = "#1F4E79", lwd = 2,
#      main = "PIB real — variación interanual",
#      xlab = "Trimestre", ylab = "%")
# abline(h = 0, lty = 2, col = "gray50")
#
# plot(serie$var_interanual, type = "l", col = "#A32D2D", lwd = 2,
#      main = paste(serie_nombre, "— variación interanual"),
#      xlab = "Período", ylab = "%")
# abline(h = 0, lty = 2, col = "gray50")


# ---------------------------------------------------------------------
# PASO 9: Correlación cíclica con el PIB
# ---------------------------------------------------------------------
# Una métrica simple de comovimiento es el coeficiente de correlación
# entre la variación interanual de la serie y la del PIB. Para que sea
# válida, ambas deben estar a la misma frecuencia y alineadas en el
# tiempo.
#
# Interpretación gruesa:
#   - Correlación positiva alta (>0.5)  → procíclica
#   - Correlación cercana a cero        → acíclica
#   - Correlación negativa alta (<-0.5) → contracíclica

# [AJUSTAR] Tras alinear las series, calcular:

# correlacion <- cor(pib$var_interanual, serie_alineada$var_interanual,
#                    use = "complete.obs")
# cat("Correlación de", serie_nombre, "con PIB:", round(correlacion, 3), "\n")


# ---------------------------------------------------------------------
# PASO 10: Guardar resultados
# ---------------------------------------------------------------------

# [AJUSTAR] Cambiar la ruta a la subcarpeta del integrante
carpeta_output <- "02_liquidez/output"

if (!dir.exists(carpeta_output)) dir.create(carpeta_output, recursive = TRUE)

# Guardar tabla con cálculos
write.csv(serie,
          file.path(carpeta_output, "serie_calculada.csv"),
          row.names = FALSE)

# Guardar gráfico (ejemplo)
png(file.path(carpeta_output, "01_serie_nivel.png"),
    width = 900, height = 500, res = 100)
plot(serie$valor, type = "l", col = "#0F6E56", lwd = 2,
     main = paste("Serie:", serie_nombre),
     xlab = paste("Período (", frecuencia, ")", sep = ""),
     ylab = "Valor")
dev.off()


# ---------------------------------------------------------------------
# PREGUNTAS QUE TU README DEBE RESPONDER
# ---------------------------------------------------------------------
# 1. ¿Qué mide exactamente tu serie y en qué unidad?
#    ¿Quién la publica y con qué frecuencia?
#
# 2. ¿La serie es procíclica, contracíclica o acíclica respecto del
#    PIB real? Sustenta con el gráfico comparativo y el coeficiente
#    de correlación.
#
# 3. Identifica el comportamiento de tu serie en al menos uno de estos
#    episodios: recesión 2009, caída 2015-2016, recesión COVID 2020.
#    ¿Se comportó como esperabas? ¿Por qué?
#
# 4. ¿Qué mecanismo económico específico del Ecuador (dolarización,
#    dependencia petrolera, informalidad, dependencia de remesas,
#    sesgo cíclico de la política fiscal) explica el patrón observado?
#
# 5. ¿Qué limita la lectura de esta serie? Menciona al menos dos
#    distorsiones o sesgos.
# =====================================================================
