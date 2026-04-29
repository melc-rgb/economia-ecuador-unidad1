# =====================================================================
# Taller integrador — Unidad 1 — Economía del Ecuador
# Ejercicio 1: PIB TRIMESTRAL DEL ECUADOR
# =====================================================================
# Objetivo:
#   Construir las tasas de variación interanual e intertrimestral del
#   PIB real del Ecuador a partir de los datos publicados por el Banco
#   Central del Ecuador (Boletín 134 - IV trimestre 2025).
#
# Insumo:
#   Archivo "tou_134_202504.xlsx" descargado del portal del BCE y
#   guardado en la carpeta 01_pib/data/ del proyecto.
#
# Estructura del archivo (verificada):
#   - Hoja "Dem_Corr_bru":  PIB a precios corrientes -> NOMINAL
#   - Hoja "Dem_Cad_bru":   PIB encadenado vol 2018 -> REAL
#   - Ambas: datos desde la fila 12 (trimestre en col 1, PIB en col 2)
#   - Período: 2000.I a 2025.IV (104 trimestres)
#   - Unidad: miles de USD
# =====================================================================


# ---------------------------------------------------------------------
# PASO 0: Instalar el paquete readxl (solo la primera vez en este equipo)
# ---------------------------------------------------------------------
# install.packages("readxl")


# ---------------------------------------------------------------------
# PASO 1: Cargar el paquete que permite leer archivos de Excel
# ---------------------------------------------------------------------
library(readxl)


# ---------------------------------------------------------------------
# PASO 2: Definir la ruta del archivo descargado
# ---------------------------------------------------------------------
# Ruta relativa al proyecto de RStudio. Si abriste el proyecto
# correctamente desde la raíz del repo, esta ruta funciona tal cual.

ruta <- "01_pib/data/tou_134_202504.xlsx"


# ---------------------------------------------------------------------
# PASO 3: Inspeccionar las hojas del archivo
# ---------------------------------------------------------------------
# El archivo del BCE tiene 14 hojas. Para este ejercicio usamos solo dos:
#   - "Dem_Corr_bru" para PIB nominal (precios corrientes)
#   - "Dem_Cad_bru" para PIB real (volumen encadenado base 2018)

excel_sheets(ruta)


# ---------------------------------------------------------------------
# PASO 4: Leer el PIB NOMINAL (hoja Dem_Corr_bru)
# ---------------------------------------------------------------------
# La tabla de datos empieza en la fila 12 del Excel (saltamos 11 filas
# de encabezado). Solo necesitamos las dos primeras columnas: trimestre
# y PIB total.

pib_nom_raw <- read_excel(
  ruta,
  sheet     = "Dem_Corr_bru",
  skip      = 11,
  col_names = c("trimestre", "pib_nominal"),
  range     = cell_cols("A:B")
)

head(pib_nom_raw)
tail(pib_nom_raw, 3)


# ---------------------------------------------------------------------
# PASO 5: Leer el PIB REAL (hoja Dem_Cad_bru)
# ---------------------------------------------------------------------
# Mismo formato. PIB real en miles de USD constantes con base 2018.

pib_real_raw <- read_excel(
  ruta,
  sheet     = "Dem_Cad_bru",
  skip      = 11,
  col_names = c("trimestre", "pib_real"),
  range     = cell_cols("A:B")
)

head(pib_real_raw)


# ---------------------------------------------------------------------
# PASO 6: Combinar ambas series y limpiar filas vacías
# ---------------------------------------------------------------------
# Las hojas terminan con filas de notas metodológicas (NA). Filtramos
# para quedarnos solo con los trimestres válidos.

pib <- merge(pib_nom_raw, pib_real_raw, by = "trimestre", sort = FALSE)
pib <- pib[!is.na(pib$pib_nominal) & !is.na(pib$pib_real), ]

# Convertir a numérico explícito por si llegan como texto
pib$pib_nominal <- as.numeric(pib$pib_nominal)
pib$pib_real    <- as.numeric(pib$pib_real)

cat("Total de trimestres:", nrow(pib), "\n")
head(pib)
tail(pib)


# ---------------------------------------------------------------------
# PASO 7: Calcular el deflactor implícito del PIB
# ---------------------------------------------------------------------
# Deflactor = (PIB nominal / PIB real) * 100
# Es el índice de precios más amplio de la economía. En el año base
# (2018), el deflactor debe estar muy cerca de 100.

pib$deflactor <- (pib$pib_nominal / pib$pib_real) * 100

# Verificación: deflactor en 2018 debe rondar 100
pib_2018 <- pib[grepl("^2018", pib$trimestre), ]
print(pib_2018)


# ---------------------------------------------------------------------
# PASO 8: Tasa de variación INTERANUAL del PIB real (t vs t-4)
# ---------------------------------------------------------------------
# Compara cada trimestre con el mismo trimestre del año anterior.
# Neutraliza la estacionalidad sin necesidad de desestacionalizar.

n <- nrow(pib)
pib$var_interanual <- NA_real_

for (i in 5:n) {
  pib$var_interanual[i] <- (pib$pib_real[i] / pib$pib_real[i - 4] - 1) * 100
}


# ---------------------------------------------------------------------
# PASO 9: Tasa de variación INTERTRIMESTRAL (t vs t-1)
# ---------------------------------------------------------------------
# Más sensible al ciclo de corto plazo pero contaminada por
# estacionalidad. Para análisis riguroso requiere desestacionalización.

pib$var_trimestral <- NA_real_

for (i in 2:n) {
  pib$var_trimestral[i] <- (pib$pib_real[i] / pib$pib_real[i - 1] - 1) * 100
}

# Mostrar los últimos 8 trimestres con todos los cálculos
tail(pib, 8)


# ---------------------------------------------------------------------
# PASO 10: Gráfico 1 — Nivel del PIB real
# ---------------------------------------------------------------------

plot(pib$pib_real / 1000,
     type = "l",
     col  = "#1F4E79",
     lwd  = 2,
     main = "PIB real trimestral del Ecuador (constante 2018)",
     xlab = "Trimestre (índice; 1 = 2000.I, 104 = 2025.IV)",
     ylab = "Millones de USD de 2018")


# ---------------------------------------------------------------------
# PASO 11: Gráfico 2 — Tasa de variación interanual
# ---------------------------------------------------------------------
# Identificar visualmente las recesiones:
#   - 2009: crisis financiera global
#   - 2015-2016: caída del precio del petróleo
#   - 2020: pandemia COVID-19

plot(pib$var_interanual,
     type = "l",
     col  = "#A32D2D",
     lwd  = 2,
     main = "Variación interanual del PIB real (Ecuador)",
     xlab = "Trimestre (índice)",
     ylab = "Variación interanual (%)")
abline(h = 0, lty = 2, col = "gray40")


# ---------------------------------------------------------------------
# PASO 12: Guardar resultados en la carpeta output/
# ---------------------------------------------------------------------

if (!dir.exists("01_pib/output")) dir.create("01_pib/output", recursive = TRUE)

# Gráfico de nivel
png("01_pib/output/01_pib_real_nivel.png", width = 900, height = 500, res = 100)
plot(pib$pib_real / 1000, type = "l", col = "#1F4E79", lwd = 2,
     main = "PIB real trimestral del Ecuador (constante 2018)",
     xlab = "Trimestre (índice; 1 = 2000.I)",
     ylab = "Millones de USD de 2018")
dev.off()

# Gráfico de variación interanual
png("01_pib/output/02_pib_var_interanual.png", width = 900, height = 500, res = 100)
plot(pib$var_interanual, type = "l", col = "#A32D2D", lwd = 2,
     main = "Variación interanual del PIB real (Ecuador)",
     xlab = "Trimestre (índice)",
     ylab = "Variación interanual (%)")
abline(h = 0, lty = 2, col = "gray40")
dev.off()

# Tabla con todos los cálculos
write.csv(pib, "01_pib/output/pib_trimestral_calculado.csv", row.names = FALSE)

cat("\nArchivos guardados en 01_pib/output/\n")


# ---------------------------------------------------------------------
# PREGUNTAS DE DISCUSIÓN (responder en el README del repositorio)
# ---------------------------------------------------------------------
# 1. ¿Por qué el deflactor de 2018 está cerca de 100 pero no es
#    exactamente 100 en cada trimestre? ¿Qué información captura el
#    deflactor que no captura el IPC?
#
# 2. Identifica en el gráfico de variación interanual los tres
#    episodios de contracción más severos. ¿Qué evento económico
#    nacional o internacional explica cada uno?
#
# 3. ¿Por qué se utiliza la variación interanual (t vs t-4) y no la
#    intertrimestral (t vs t-1) para leer el ciclo? Argumenta
#    considerando la estacionalidad.
# =====================================================================
