# Economía del Ecuador — Taller integrador Unidad 1

**Asignatura:** Economía del Ecuador (BASI02037)
**Período:** 2026-1 — Universidad UTE
**Docente:** Carlos González Regalado
**Equipo:** [Número del equipo]

> Este repositorio está alojado bajo la cuenta del docente durante el período académico 2026-1. Al cierre del curso, cada integrante hará un **fork** a su cuenta personal de GitHub para conservarlo en su portafolio (ver `Anexo_Fork_Cierre_Curso.md`).

---

## Integrantes y series asignadas

| Integrante | Usuario GitHub | Serie | Carpeta | Sector |
|---|---|---|---|---|
| [Nombre A] | @usuario_a | Liquidez (M2 / EMC) | `02_liquidez/` | Monetario |
| [Nombre B] | @usuario_b | Ingresos y gastos del SPNF | `03_fiscal/` | Fiscal |
| [Nombre C] | @usuario_c | Comercio exterior y balanza | `04_externo/` | Externo |
| [Nombre D] | @usuario_d | IPC — variación anual | `05_inflacion/` | Real (precios) |

**Líder de descarga del PIB:** [Nombre]
**Coordinador de síntesis:** [Nombre]

---

## Estructura del repositorio

```
.
├── README.md                          (este archivo)
├── 01_pib/                            (ejercicio guiado en clase — versión consensuada)
│   ├── data/
│   ├── scripts/
│   └── output/
├── 02_liquidez/                       (responsabilidad: integrante A)
│   ├── data/
│   ├── scripts/
│   ├── output/
│   └── README.md                      (análisis individual)
├── 03_fiscal/                         (responsabilidad: integrante B)
├── 04_externo/                        (responsabilidad: integrante C)
├── 05_inflacion/                      (responsabilidad: integrante D)
└── 06_sintesis/                       (lámina y conclusión grupal)
    ├── grafico_sintesis.png
    └── README.md
```

**Regla de fronteras:** cada integrante modifica únicamente archivos dentro de su carpeta numerada. Las carpetas `01_pib/` y `06_sintesis/` son responsabilidades coordinadas del líder de descarga y del coordinador de síntesis respectivamente.

---

## Flujo de trabajo

**Carpeta de trabajo viva**: una carpeta normal del computador (sugerencia: `Documentos/economia-ecuador/` o equivalente). **No usar carpetas sincronizadas con OneDrive** porque Git y OneDrive no se llevan bien.

**OneDrive**: solo como respaldo personal de los archivos `.xlsx` crudos descargados del BCE/MEF/INEC. Crear `OneDrive/economia-ecuador-respaldo/` y copiar ahí los archivos después de descargarlos. No editar nada en esa carpeta.

**Rutina de cada sesión de trabajo:**
1. Antes de trabajar: `Fetch origin` → `Pull origin` en GitHub Desktop.
2. Trabajar en RStudio sobre la carpeta clonada localmente.
3. Al cerrar: `Commit to main` con mensaje descriptivo → `Push origin`.

---

## Síntesis del equipo

[Esta sección la completa el equipo al final, una vez que las cuatro series están procesadas. Debe contener:]

1. **Lámina síntesis** (en `06_sintesis/grafico_sintesis.png`): gráfico que superponga las cuatro series transformadas a tasa de variación interanual junto con la del PIB real.

2. **Interpretación integrada (200–250 palabras)**: ¿qué tan integrada está la economía ecuatoriana? ¿Las cuatro series se mueven al unísono con el PIB o cada sector tiene su propia dinámica?

3. **Hipótesis verificable**: hipótesis contrastable con datos adicionales en futuros trabajos del curso.

---

## Declaración de uso de IA

[Si el equipo utilizó herramientas de IA en la elaboración del trabajo:]

*Durante la preparación de este trabajo hemos utilizado [nombre de la herramienta] para [uso específico]. Después de utilizar esta herramienta revisamos y editamos el contenido según fue necesario y asumimos toda la responsabilidad por el contenido presentado.*

---

## Fuentes

- Banco Central del Ecuador — Cuentas Nacionales Trimestrales y Anuales.
- Banco Central del Ecuador — Información Estadística Mensual (sector monetario y financiero).
- Banco Central del Ecuador — Estadísticas del Sector Externo (comercio exterior).
- Ministerio de Economía y Finanzas — Estadísticas Fiscales del SPNF.
- Instituto Nacional de Estadística y Censos — Índice de Precios al Consumidor.

URLs específicas y fechas de descarga: ver el README de cada subcarpeta.

---

*Repositorio elaborado como parte del Taller integrador de la Unidad 1 — Economía del Ecuador.*
