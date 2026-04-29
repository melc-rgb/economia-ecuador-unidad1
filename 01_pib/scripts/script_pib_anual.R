# =====================================================================
# Taller integrador — Unidad 1 — Economía del Ecuador
# Ejercicio 2: PIB ANUAL DEL ECUADOR
# =====================================================================
# Objetivo:
#   Construir la tasa de crecimiento anual del PIB real del Ecuador,
#   leer el ciclo de mediano plazo (2000-2025) y comparar tres
#   subperíodos: post-dolarización, boom petrolero y estancamiento.
#
# Insumo:
#   Mismo archivo "tou_134_202504.xlsx" usado en el ejercicio
#   trimestral. La serie anual la construimos AGREGANDO las
#   observaciones trimestrales por suma (cuatro trimestres = un año).
#
# Nota metodológica:
#   El PIB anual oficial del BCE = suma de los cuatro trimestres del
#   año. Al sumar, el último año puede estar incompleto si el archivo
#   no cubre los cuatro trimestres. El script filtra solo años
#   completos.
# =====================================================================


# ---------------------------------------------------------------------
# PASO 1: Cargar el paquete (ya instalado en el ejercicio anterior)
# ---------------------------------------------------------------------
library(readxl)


# ---------------------------------------------------------------------
# PASO 2: Definir la ruta del archivo
# ---------------------------------------------------------------------
ruta <- "01_pib/data/tou_134_202504.xlsx"


# ---------------------------------------------------------------------
# PASO 3: Leer las dos hojas trimestrales
# ---------------------------------------------------------------------
# Mismo procedimiento del ejercicio 1.

pib_nom_raw <- read_excel(
  ruta, sheet = "Dem_Corr_bru", skip = 11,
  col_names = c("trimestre", "pib_nominal"),
  range = cell_cols("A:B")
)

pib_real_raw <- read_excel(
  ruta, sheet = "Dem_Cad_bru", skip = 11,
  col_names = c("trimestre", "pib_real"),
  range = cell_cols("A:B")
)

# Combinar y limpiar
pib_trim <- merge(pib_nom_raw, pib_real_raw, by = "trimestre", sort = FALSE)
pib_trim <- pib_trim[!is.na(pib_trim$pib_nominal) & !is.na(pib_trim$pib_real), ]
pib_trim$pib_nominal <- as.numeric(pib_trim$pib_nominal)
pib_trim$pib_real    <- as.numeric(pib_trim$pib_real)


# ---------------------------------------------------------------------
# PASO 4: Extraer el año del campo "trimestre"
# ---------------------------------------------------------------------
# El BCE codifica los trimestres como "2000.I", "2000.II", etc.
# Extraemos solo la parte del año (los cuatro caracteres iniciales).

pib_trim$anio <- as.integer(substr(pib_trim$trimestre, 1, 4))

head(pib_trim)


# ---------------------------------------------------------------------
# PASO 5: Agregar a frecuencia anual
# ---------------------------------------------------------------------
# El PIB anual es la suma de los cuatro trimestres del año, tanto en
# nominal como en real (encadenado).

pib_anual <- aggregate(
  cbind(pib_nominal, pib_real) ~ anio,
  data = pib_trim,
  FUN  = sum
)

# Contar cuántos trimestres tiene cada año (para detectar años incompletos)
trimestres_por_anio <- aggregate(trimestre ~ anio, data = pib_trim, FUN = length)
names(trimestres_por_anio)[2] <- "n_trimestres"

pib_anual <- merge(pib_anual, trimestres_por_anio, by = "anio")

# Mantener solo años con los 4 trimestres completos
pib_anual <- pib_anual[pib_anual$n_trimestres == 4, ]
pib_anual$n_trimestres <- NULL

cat("Años completos en la serie:", nrow(pib_anual), "\n")
cat("Rango:", min(pib_anual$anio), "-", max(pib_anual$anio), "\n")
head(pib_anual)
tail(pib_anual)


# ---------------------------------------------------------------------
# PASO 6: Calcular el deflactor implícito anual
# ---------------------------------------------------------------------
pib_anual$deflactor <- (pib_anual$pib_nominal / pib_anual$pib_real) * 100


# ---------------------------------------------------------------------
# PASO 7: Tasa de crecimiento anual del PIB real
# ---------------------------------------------------------------------
n <- nrow(pib_anual)
pib_anual$crecimiento <- NA_real_

for (i in 2:n) {
  pib_anual$crecimiento[i] <- (pib_anual$pib_real[i] / pib_anual$pib_real[i - 1] - 1) * 100
}

print(pib_anual)


# ---------------------------------------------------------------------
# PASO 8: Crecimientos promedio por subperíodo
# ---------------------------------------------------------------------
# Subperíodos significativos para la economía ecuatoriana:
#   - Post-dolarización: 2001-2008 (consolidación)
#   - Boom petrolero:    2009-2014 (precios del crudo altos)
#   - Estancamiento:     2015 en adelante (caída del crudo + COVID)

subperiodo_1 <- mean(pib_anual$crecimiento[pib_anual$anio >= 2001 & pib_anual$anio <= 2008], na.rm = TRUE)
subperiodo_2 <- mean(pib_anual$crecimiento[pib_anual$anio >= 2009 & pib_anual$anio <= 2014], na.rm = TRUE)
subperiodo_3 <- mean(pib_anual$crecimiento[pib_anual$anio >= 2015], na.rm = TRUE)

cat("\n--- Crecimiento promedio del PIB real ---\n")
cat("2001-2008 (post-dolarización):", round(subperiodo_1, 2), "%\n")
cat("2009-2014 (boom petrolero):   ", round(subperiodo_2, 2), "%\n")
cat("2015-último año:              ", round(subperiodo_3, 2), "%\n")


# ---------------------------------------------------------------------
# PASO 9: Gráfico — Tasa de crecimiento anual con líneas de subperíodos
# ---------------------------------------------------------------------

plot(pib_anual$anio, pib_anual$crecimiento,
     type = "b",
     pch  = 19,
     col  = "#0F6E56",
     lwd  = 2,
     main = "Tasa de crecimiento anual del PIB real — Ecuador",
     xlab = "Año",
     ylab = "Crecimiento (%)")
abline(h = 0,            lty = 2, col = "gray40")
abline(h = subperiodo_1, lty = 3, col = "#1F4E79")
abline(h = subperiodo_2, lty = 3, col = "#A32D2D")
abline(h = subperiodo_3, lty = 3, col = "#854F0B")
legend("bottomleft",
       legend = c("Promedio 2001-2008", "Promedio 2009-2014", "Promedio 2015-"),
       col    = c("#1F4E79", "#A32D2D", "#854F0B"),
       lty    = 3, bty = "n", cex = 0.8)


# ---------------------------------------------------------------------
# PASO 10: Guardar resultados
# ---------------------------------------------------------------------

if (!dir.exists("01_pib/output")) dir.create("01_pib/output", recursive = TRUE)

png("01_pib/output/03_pib_crecimiento_anual.png", width = 900, height = 500, res = 100)
plot(pib_anual$anio, pib_anual$crecimiento, type = "b", pch = 19,
     col = "#0F6E56", lwd = 2,
     main = "Tasa de crecimiento anual del PIB real — Ecuador",
     xlab = "Año", ylab = "Crecimiento (%)")
abline(h = 0, lty = 2, col = "gray40")
abline(h = subperiodo_1, lty = 3, col = "#1F4E79")
abline(h = subperiodo_2, lty = 3, col = "#A32D2D")
abline(h = subperiodo_3, lty = 3, col = "#854F0B")
legend("bottomleft",
       legend = c("Promedio 2001-2008", "Promedio 2009-2014", "Promedio 2015-"),
       col    = c("#1F4E79", "#A32D2D", "#854F0B"),
       lty = 3, bty = "n", cex = 0.8)
dev.off()

write.csv(pib_anual, "01_pib/output/pib_anual_calculado.csv", row.names = FALSE)

cat("\nArchivos guardados en 01_pib/output/\n")


# ---------------------------------------------------------------------
# PREGUNTAS DE DISCUSIÓN (responder en el README del repositorio)
# ---------------------------------------------------------------------
# 1. Compara los tres promedios de crecimiento. ¿Qué fenómeno
#    estructural explica que el período 2009-2014 haya tenido el
#    crecimiento promedio más alto?
#
# 2. ¿Qué relación tiene el crecimiento del Ecuador con el precio
#    internacional del petróleo? Plantea una hipótesis verificable.
#
# 3. La serie anual oculta volatilidad que la trimestral revela.
#    ¿Para qué tipo de pregunta de política pública usarías cada una?
# =====================================================================
