# Anexo — Fuentes de datos y enlaces de descarga

**Fecha de verificación de enlaces:** 28 de abril de 2026.

Este anexo concentra todas las URLs oficiales para descargar las series del taller. El BCE rediseña su portal con cierta frecuencia; si alguno de los enlaces directos deja de funcionar, usar el portal raíz de la institución y navegar manualmente, o descargar la copia que el docente subió a Moodle como respaldo.

---

## 0. Reglas generales para descargar datos oficiales

1. **Renombrar siempre el archivo descargado** sin tildes ni espacios. Ejemplo: `Cuentas Nacionales Trimestrales (Mar-2025).xlsx` → `pib_trimestral_bce.xlsx`.
2. **Anotar la fecha de descarga** en el `README.md` de la carpeta. Las series se revisan periódicamente y los datos del trimestre más reciente pueden cambiar.
3. **Versionar el archivo crudo en Git**. Quien clone tu repositorio debe poder ejecutar tu script sin descargar nada adicional.
4. **No editar el archivo crudo en Excel**. Toda transformación se hace en R. El archivo descargado se queda intacto en `data/`.

---

## 1. PIB trimestral y anual — Banco Central del Ecuador

**Producto estadístico:** Cuentas Nacionales Trimestrales y Anuales (CNT y CNA).
**Año de referencia:** 2018 = 100, base móvil.
**Frecuencia:** trimestral (CNT) y anual (CNA).
**Cobertura útil para el taller:** 2000-Q1 en adelante (serie homogénea con la metodología actual).

### Página principal del producto

`https://contenido.bce.fin.ec/documentos/informacioneconomica/cuentasnacionales/ix_cuentasnacionalestrimestrales.html`

En esa página están los enlaces a las publicaciones por año (2023, 2024, 2025) y al "Visualizador" interactivo.

### Repositorio de Datos Abiertos del Ecuador (respaldo)

`https://datosabiertos.gob.ec/dataset/cuentas-nacionales-trimestrales`

Mantiene una copia del dataset en formato `.xlsx` con metadatos. Útil cuando el portal del BCE tiene cambios o caídas.

### Página de cuentas nacionales (anuales y trimestrales)

`https://www.bce.fin.ec/estadisticas-economicas/`

Portal raíz de estadísticas económicas. Si los enlaces directos cambian, llegar al producto desde aquí navegando *Sector Real → Cuentas Nacionales*.

### Variables clave que se usan en el taller

- PIB nominal (millones de USD corrientes) — trimestral y anual.
- PIB real volumen encadenado (millones de USD constantes de 2018) — trimestral y anual.
- Deflactor implícito del PIB (se construye en R, no se descarga).

---

## 2. Liquidez total (M2) y Especies Monetarias en Circulación — Banco Central del Ecuador

**Producto estadístico:** Información Estadística Mensual (IEM), capítulo 1: Sector Monetario y Financiero.
**Frecuencia:** mensual.
**Cobertura:** desde 2000 en formato actual.

### Página principal del producto

`https://contenido.bce.fin.ec/documentos/informacioneconomica/MonetarioFinanciero/ix_MonetariasFinancierasPrin.html`

### Información Estadística Mensual completa

`https://contenido.bce.fin.ec/home1/estadisticas/bolmensual/IEMensual.html`

Versión histórica de los boletines mensuales con todas las series.

### Variables clave para el integrante A

- Especies Monetarias en Circulación (EMC).
- Oferta Monetaria (M1).
- Cuasidinero.
- Liquidez Total (M2).
- Reservas Internacionales.

> **Nota metodológica importante para el integrante A:** en una economía dolarizada, la oferta monetaria no es controlable por el banco central. El M1 y M2 reflejan flujos externos (remesas, exportaciones, financiamiento). Esto debe ser parte central del análisis cíclico.

### Documento metodológico

`https://contenido.bce.fin.ec/documentos/PublicacionesNotas/Catalogo/IEMensual/metodologia/MetodologiaIEM5taed.pdf`

Define EMC, M1, M2, panorama financiero, etc. Lectura recomendada antes de redactar el análisis.

---

## 3. Estadísticas Fiscales del SPNF — Ministerio de Economía y Finanzas

**Producto estadístico:** Estadísticas de Finanzas Públicas — Sector Público no Financiero (SPNF).
**Frecuencia:** mensual / acumulada anual (la presentación varía).
**Cobertura útil:** desde 1999, con cambio de metodología en 2013.

### Página principal del producto (MEF)

`https://www.finanzas.gob.ec/estadisticas-fiscales/`

En esta página están los enlaces a los archivos de "Estadística Nueva Metodología 2013–2024" (la metodología vigente).

### Resumen del SPNF en BCE (espejo)

`https://contenido.bce.fin.ec/documentos/informacioneconomica/SectorFiscal/ix_EstadisticasFiscalesPrin.html`

El BCE mantiene un espejo de las estadísticas fiscales con definiciones operativas claras. Útil para entender qué incluye cada partida.

### Variables clave para el integrante B

- Total Ingresos del SPNF (descomponer en petroleros y no petroleros).
- Total Erogaciones del SPNF (corrientes vs. capital).
- Resultado global del SPNF.
- Resultado primario del SPNF (resultado global excluyendo intereses).

> **Nota metodológica importante para el integrante B:** los ingresos petroleros del SPNF son altamente volátiles porque dependen del precio internacional del crudo. La pregunta clave del análisis cíclico es si el gasto público responde a los ingresos (política fiscal procíclica) o si actúa contra el ciclo (política contracíclica).

### Documento metodológico

`https://www.finanzas.gob.ec/wp-content/uploads/downloads/2022/05/1.-Gui%CC%81a-de-compilacio%CC%81n-de-estadisticas-fiscales-Ecuador_Publicacio%CC%81n.pdf`

Guía de compilación de las EFP (elaborada con apoyo del FMI). Define todas las partidas que se versionarán.

---

## 4. Comercio exterior y balanza comercial — Banco Central del Ecuador

**Producto estadístico:** Estadísticas de Comercio Exterior de Bienes (Sector Externo).
**Frecuencia:** mensual.
**Cobertura útil:** desde 2000 en formato comparable.

### Página principal del producto

`https://contenido.bce.fin.ec/documentos/informacioneconomica/SectorExterno/ix_ComercioExterior.html`

En esa página están los enlaces a:
- Balanza Comercial por productos.
- Balanza Comercial por países.
- Boletín Analítico Trimestral de Comercio Exterior.

### Página del sector externo (más amplia)

`https://contenido.bce.fin.ec/documentos/informacioneconomica/SectorExterno/ix_SectorExternoPrin.html`

Incluye también balanza de pagos, remesas, riesgo país e ITCER. Para el taller solo se necesita la sección de comercio.

### Boletines analíticos trimestrales (formato `.pdf`, con datos)

`https://contenido.bce.fin.ec/documentos/Estadisticas/SectorExterno/ComercioExterior/informes/`

Indice de boletines por trimestre. El más reciente al momento de la verificación: `ResultCE_042025.pdf` (cuarto trimestre 2025).

### Variables clave para el integrante C

- Exportaciones totales (FOB, en millones de USD).
- Exportaciones petroleras vs. no petroleras.
- Exportaciones tradicionales vs. no tradicionales.
- Importaciones totales (FOB, en millones de USD).
- Importaciones por CUODE: bienes de consumo, materias primas, bienes de capital, combustibles.
- Saldo balanza comercial total, petrolera y no petrolera.

> **Nota metodológica importante para el integrante C:** la balanza comercial petrolera y la no petrolera tienen dinámicas opuestas. La petrolera responde al precio internacional del crudo y suele tener saldo positivo; la no petrolera estructuralmente tiene saldo negativo. Ese contraste es el núcleo del análisis cíclico.

---

## 5. Índice de Precios al Consumidor (IPC) — INEC

**Producto estadístico:** IPC nacional, con desagregación por divisiones de gasto y por ciudades.
**Frecuencia:** mensual.
**Cobertura útil:** desde 2005 en metodología actual.

### Página principal del producto (datos históricos)

`https://www.ecuadorencifras.gob.ec/historicos-ipc/`

Acceso a series históricas del IPC, canasta familiar básica, IPC por divisiones de gasto.

### Página principal del INEC (portal raíz)

`https://www.ecuadorencifras.gob.ec/`

Si los enlaces directos cambian, llegar al producto desde aquí navegando *Estadísticas → Económicas → IPC*.

### Variables clave para el integrante D

- Variación mensual del IPC (inflación mensual).
- Variación anual del IPC (inflación anual / interanual).
- IPC nacional general (índice base 2014 = 100, o el más reciente).
- Inflación subyacente (excluye alimentos y energía) — opcional pero recomendable.

> **Nota metodológica importante para el integrante D:** la inflación ecuatoriana es estructuralmente baja (frecuentemente cercana a cero o negativa) por la dolarización. Esto la hace **menos cíclica** que en economías con tipo de cambio flexible. La pregunta del análisis es: ¿qué fracción de la variación del IPC responde a precios internacionales (commodities, tipo de cambio efectivo) versus dinámica doméstica (demanda agregada)?

---

## 6. Procedimiento de respaldo si una fuente no está accesible

Orden de prioridad cuando un enlace no funciona:

1. **Página raíz de la institución**. Navegar manualmente desde `bce.fin.ec`, `finanzas.gob.ec` o `ecuadorencifras.gob.ec`.
2. **Datos Abiertos Ecuador**: `https://datosabiertos.gob.ec/`. Tiene espejos del BCE e INEC con metadatos.
3. **Espejo en Moodle del docente**. El curso mantiene una copia de cada serie descargada en una fecha conocida, como respaldo.
4. **Documentar la incidencia en el `README.md`** de la subcarpeta correspondiente (qué enlace falló, qué fuente alternativa se usó, fecha).

> **No usar fuentes de terceros (blogs, prensa, datasets de Kaggle no auditados).** Solo BCE, MEF, INEC y, en último caso, el espejo de Datos Abiertos Ecuador.

---

## 7. Hoja de descarga rápida (resumen para el día del taller)

| Integrante | Serie | URL primaria | URL respaldo |
|---|---|---|---|
| Líder de descarga | PIB trimestral y anual | `https://contenido.bce.fin.ec/documentos/informacioneconomica/cuentasnacionales/ix_cuentasnacionalestrimestrales.html` | `https://datosabiertos.gob.ec/dataset/cuentas-nacionales-trimestrales` |
| A | Liquidez (M2 / EMC) | `https://contenido.bce.fin.ec/documentos/informacioneconomica/MonetarioFinanciero/ix_MonetariasFinancierasPrin.html` | `https://contenido.bce.fin.ec/home1/estadisticas/bolmensual/IEMensual.html` |
| B | SPNF (ingresos / gastos) | `https://www.finanzas.gob.ec/estadisticas-fiscales/` | `https://contenido.bce.fin.ec/documentos/informacioneconomica/SectorFiscal/ix_EstadisticasFiscalesPrin.html` |
| C | Comercio exterior | `https://contenido.bce.fin.ec/documentos/informacioneconomica/SectorExterno/ix_ComercioExterior.html` | `https://contenido.bce.fin.ec/documentos/informacioneconomica/SectorExterno/ix_SectorExternoPrin.html` |
| D | IPC | `https://www.ecuadorencifras.gob.ec/historicos-ipc/` | `https://www.ecuadorencifras.gob.ec/` (navegar a Económicas → IPC) |

---

## 8. Referencias bibliográficas obligatorias para contextualizar el análisis

- Banco Central del Ecuador (2025). *Informe de evolución de la economía ecuatoriana en 2024 y perspectivas 2025*.
- Banco Central del Ecuador (2025, abril). *Programación macroeconómica sector real 2025–2028*.
- Acosta, A. (2012). *Breve historia económica del Ecuador* (3.ª ed.). Corporación Editora Nacional. Capítulo sobre dolarización.
- Falconí, F. (2004). *Dolarización y desdolarización: elementos para el debate*. Revista Íconos, (19), 58–68.

---

*Anexo del Taller integrador Unidad 1 — Economía del Ecuador (UTE 2026-1).*
