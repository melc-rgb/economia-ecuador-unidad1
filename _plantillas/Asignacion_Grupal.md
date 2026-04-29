# Asignación grupal — Taller integrador Unidad 1

**Plazo:** dos semanas calendario desde la fecha del taller.
**Modo de entrega:** repositorio público de GitHub del equipo (alojado bajo la cuenta del docente). La fecha del último commit antes del plazo es la fecha de entrega oficial.
**Forma de evaluación:** rúbrica individual (7 pts) + rúbrica grupal (3 pts) = 10 pts.

---

## 1. Conformación del equipo

Equipos de **cuatro integrantes**. Cada integrante recibe una de las siguientes series, que cubren los cuatro sectores trabajados en la Unidad 1. El PIB ya fue procesado durante el taller presencial y se utiliza como referencia común.

| Integrante | Serie | Fuente | Carpeta de trabajo |
|---|---|---|---|
| A | Liquidez total (M2) o Especies Monetarias en Circulación (EMC) | BCE | `02_liquidez/` |
| B | Ingresos y gastos del SPNF | MEF | `03_fiscal/` |
| C | Exportaciones, importaciones y balanza comercial | BCE | `04_externo/` |
| D | Índice de Precios al Consumidor (IPC) | INEC | `05_inflacion/` |

URLs específicas para cada serie: ver `Anexo_Datos_Respaldo.md`.

---

## 2. Reglas operativas

### 2.1 Sobre el repositorio

El equipo trabaja sobre **un único repositorio compartido**, alojado bajo la cuenta de GitHub del docente. Los cuatro integrantes son colaboradores con permiso de escritura, lo que les permite hacer commit y push como autores acreditados.

Al cierre del semestre, cada integrante hace su **fork** del repo a su cuenta personal de GitHub. El procedimiento se documenta en `Anexo_Fork_Cierre_Curso.md`.

### 2.2 Sobre la carpeta de trabajo local

**No trabajar dentro de OneDrive**. La sincronización de OneDrive interfiere con los archivos internos de Git (`.git/`) y corrompe el repositorio local. La carpeta de trabajo es una carpeta normal del computador, fuera de OneDrive.

Sugerencias por sistema operativo:
- Windows: `C:\trabajo\economia-ecuador\` o `Documentos\economia-ecuador\` **siempre que `Documentos` no esté sincronizado con OneDrive**.
- Mac: `~/economia-ecuador/`.
- Linux: `~/economia-ecuador/`.

### 2.3 Sobre OneDrive como respaldo

OneDrive se usa **solo como respaldo personal de los archivos `.xlsx` crudos** descargados del BCE/MEF/INEC. La convención:

1. Después de descargar un `.xlsx` desde la fuente oficial, copiar el archivo a `OneDrive/economia-ecuador-respaldo/`.
2. **No editar** nada dentro de esa carpeta. Es solo lectura/respaldo.
3. La sincronización es automática.

Esto da una capa extra de seguridad: si el computador falla, los datos crudos quedan en la nube.

### 2.4 Sobre la frontera de carpetas

Cada integrante modifica únicamente archivos dentro de su carpeta numerada (`02_`, `03_`, `04_` o `05_`). No tocar las carpetas de los otros integrantes ni la carpeta `01_pib/`. Esta regla evita conflictos de merge: si todos respetan sus fronteras, los cuatro pueden trabajar en paralelo sin pisarse.

### 2.5 Sobre los commits

- **Pull antes, push después**: antes de empezar, `Fetch origin` → `Pull origin`. Al cerrar, `Commit to main` → `Push origin`.
- **Mínimo un commit por sesión de trabajo**. El historial debe mostrar al menos tres sesiones distintas por integrante a lo largo de las dos semanas.
- **Mensajes descriptivos**: nada de "update", "fix", "cambio". Mensajes válidos: `Agrega cálculo de variación interanual de M2`, `Corrige escala del gráfico de balanza comercial`, `Redacta análisis cíclico inicial`.
- **Atribución correcta**: el correo configurado en GitHub Desktop debe coincidir con el correo de la cuenta de GitHub. Si no, los commits aparecen como "autor desconocido" y la rúbrica los penaliza.

---

## 3. Lo que debe hacer cada integrante

1. **Descargar** el archivo crudo desde la fuente oficial. Renombrarlo sin tildes ni espacios.
2. **Copiar** el archivo descargado a `OneDrive/economia-ecuador-respaldo/` (respaldo personal).
3. **Versionar** el archivo crudo en su subcarpeta `data/` del repositorio.
4. **Programar** un script `.R` que lea el archivo, construya las tasas de variación correspondientes y genere los gráficos. Usar como base `plantilla_serie_individual.R`.
5. **Generar** al menos dos gráficos en `output/`:
   - La serie en niveles.
   - La variación interanual de la serie comparada visualmente con la del PIB real.
6. **Calcular** un coeficiente de correlación simple entre la variación interanual de su serie y la del PIB real.
7. **Redactar** un `README.md` dentro de su subcarpeta con:
   - Descripción de la serie (3–4 oraciones).
   - Análisis cíclico (250–350 palabras): naturaleza procíclica, contracíclica o acíclica, sustento empírico y mecanismo económico ecuatoriano.
   - Limitaciones de la serie (2–3 oraciones).

---

## 4. Lo que debe hacer el equipo

Una sesión de integración (presencial o por videollamada). Un solo integrante maneja teclado y pantalla. Los cuatro juntos producen, dentro de `06_sintesis/`:

1. La **lámina síntesis**: un gráfico que superponga las variaciones interanuales de las cuatro series y del PIB. Las series con escalas muy distintas pueden normalizarse.
2. Una **interpretación integrada** de 200–250 palabras: *"¿Qué tan integrada está la economía ecuatoriana?"*
3. Una **hipótesis verificable** que pueda contrastarse con datos adicionales.
4. El `README.md` raíz consolidado, siguiendo la plantilla provista.

Quien maneja el teclado en esa sesión hace el commit final con mensaje `Síntesis grupal final` y `Push origin`. Ese commit cierra el ciclo del trabajo grupal.

---

## 5. Preguntas guía para el análisis individual

**Para la serie de liquidez (Integrante A):**
- ¿La liquidez en el Ecuador responde a decisiones de política monetaria internas o a flujos externos (remesas, exportaciones, IED)?
- En una economía dolarizada, ¿quién determina la oferta monetaria?
- ¿Qué pasó con la liquidez durante el cierre bancario de 1999 y el inicio de la dolarización? ¿Y durante la pandemia?

**Para la serie fiscal (Integrante B):**
- ¿Cuál es la elasticidad de los ingresos petroleros respecto al precio internacional del crudo?
- ¿La política fiscal ecuatoriana es procíclica o contracíclica? ¿Por qué?
- ¿Qué restricción especial impone la dolarización al manejo del déficit fiscal?

**Para la serie de comercio exterior (Integrante C):**
- ¿Cuáles son los tres principales productos de exportación del Ecuador y qué porcentaje del total representan?
- ¿La balanza comercial mejora o empeora cuando la economía crece? ¿Por qué?
- ¿Cómo afectó la apreciación del dólar (2014–2016) a la balanza comercial ecuatoriana?

**Para la serie de IPC (Integrante D):**
- ¿Por qué la inflación en el Ecuador es estructuralmente más baja que la del resto de América Latina?
- ¿La inflación ecuatoriana responde más a factores internos o a precios internacionales?
- ¿Qué implicaciones tiene una inflación cercana a cero o negativa para los hogares deudores y para el sector productivo?

---

## 6. Criterios de evaluación

Ver rúbrica completa en `Rubrica_Evaluacion.md`. Resumen:

- **Componente individual (7 pts):**
  - Reproducibilidad técnica del script y del flujo de Git (2 pts)
  - Construcción correcta de la serie (2 pts)
  - Análisis cíclico fundamentado (2 pts)
  - Comunicación escrita (1 pt)

- **Componente grupal (3 pts):**
  - Estructura del repositorio y trazabilidad de commits (1 pt)
  - Lámina síntesis (1 pt)
  - Conclusión grupal con hipótesis verificable (1 pt)

---

## 7. Recordatorios operativos

- **Cada integrante debe aparecer al menos tres veces como autor de un commit propio** dentro de su carpeta numerada, en al menos dos sesiones distintas.
- Si se utiliza IA, declararlo según política del sílabo. Omitirlo es deshonestidad académica.
- **OneDrive solo guarda datos crudos. El análisis vive en GitHub.**
- En caso de problema técnico, avisar al docente antes de actuar (revertir commits, mover archivos entre carpetas).

---

## 8. Checklist final antes de entregar

- [ ] El repositorio está actualizado con el último push antes del plazo.
- [ ] Las cuatro carpetas de las series tienen `data/`, `scripts/`, `output/` y `README.md`.
- [ ] Cada `README.md` individual responde las preguntas del análisis cíclico.
- [ ] La carpeta `06_sintesis/` tiene la lámina y el README grupal.
- [ ] El `README.md` raíz lista a los cuatro integrantes con su usuario de GitHub correctamente atribuido.
- [ ] El historial de commits muestra contribuciones de los cuatro integrantes con autoría correcta.
- [ ] Los `.xlsx` crudos están respaldados en OneDrive personal de cada integrante.
- [ ] Si se usó IA, está la declaración correspondiente.
