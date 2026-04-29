# Rúbrica de evaluación — Taller integrador Unidad 1

**Calificación total:** 10 puntos.
**Distribución:** 7 puntos componente individual + 3 puntos componente grupal.
**Alineación con sílabo:** RAA1, RAA2 y RAA3 — mecanismos EACD y EAA.

---

## A. Componente individual (7 puntos)

### A.1 Reproducibilidad técnica y flujo de Git (2 pts)

| Nivel | Puntaje | Criterio |
|---|---|---|
| Excelente | 1.5 – 2.0 | El script `.R` corre sin modificaciones cuando otra persona clona el repositorio y lo ejecuta. Las rutas son relativas, los datos crudos están versionados en `data/`, la estructura de carpetas (`data/`, `scripts/`, `output/`) es consistente. El integrante figura como autor de **al menos tres commits propios** distribuidos en al menos dos sesiones distintas. Los mensajes de commit son descriptivos. |
| Aceptable | 0.7 – 1.4 | El script corre con ajustes menores. Hay alguna ruta absoluta o algún archivo faltante. Hay commits propios pero los mensajes son genéricos ("update", "fix"), o el integrante hizo todos sus commits en una sola sesión final. |
| Insuficiente | 0 – 0.6 | El script no corre o requiere reescribir partes. El integrante no figura como autor de ningún commit, o sus commits afectan carpetas que no le corresponden. |

### A.2 Construcción correcta de la serie (2 pts)

| Nivel | Puntaje | Criterio |
|---|---|---|
| Excelente | 1.5 – 2.0 | Las tasas de variación están calculadas correctamente (interanual y al menos otra adicional según la frecuencia). Los gráficos tienen título, ejes etiquetados con unidades, y son visualmente legibles. La serie está alineada en frecuencia con el PIB para la comparación. |
| Aceptable | 0.7 – 1.4 | Los cálculos son correctos pero los gráficos son básicos o tienen etiquetas incompletas. La alineación con el PIB se hizo de manera aproximada. |
| Insuficiente | 0 – 0.6 | Hay errores conceptuales en los cálculos (confusión entre nominal y real, comparación con rezago incorrecto, no-agregación de mensual a trimestral cuando corresponde). |

### A.3 Análisis cíclico fundamentado (2 pts)

| Nivel | Puntaje | Criterio |
|---|---|---|
| Excelente | 1.5 – 2.0 | Identifica correctamente la naturaleza cíclica (procíclica / contracíclica / acíclica). Sustenta el diagnóstico con al menos un episodio histórico concreto (1999, 2009, 2015–2016, 2020). Vincula el patrón observado a un mecanismo económico **específico del Ecuador** (dolarización, dependencia petrolera, sesgo cíclico de la política fiscal, informalidad, etc.). |
| Aceptable | 0.7 – 1.4 | Identifica la naturaleza cíclica pero la justificación es genérica o reproduce explicaciones de manual sin aterrizarlas en el caso ecuatoriano. |
| Insuficiente | 0 – 0.6 | El análisis es puramente descriptivo (lee el gráfico) sin interpretación causal o sin contextualización ecuatoriana. |

### A.4 Comunicación escrita (1 pt)

| Nivel | Puntaje | Criterio |
|---|---|---|
| Excelente | 0.8 – 1.0 | Redacción universitaria, precisa, sin redundancias. Citas correctas a las fuentes oficiales (BCE, MEF, INEC) con el dato exacto que se utilizó. Si se usó IA, hay declaración explícita conforme al sílabo. |
| Aceptable | 0.4 – 0.7 | Redacción aceptable con imprecisiones menores. Citas presentes pero incompletas. |
| Insuficiente | 0 – 0.3 | Redacción descuidada, errores conceptuales, ausencia de citas o de declaración de uso de IA cuando corresponde. |

---

## B. Componente grupal (3 puntos)

### B.1 Estructura del repositorio y trazabilidad de commits (1 pt)

| Nivel | Puntaje | Criterio |
|---|---|---|
| Excelente | 0.8 – 1.0 | El `README.md` raíz es claro y orienta a quien llega al repositorio por primera vez. La estructura de carpetas es consistente entre los cuatro integrantes. El historial de commits muestra contribuciones de los cuatro integrantes con mensajes descriptivos. **Cada integrante respetó su frontera de carpeta** (no hay commits de un integrante modificando archivos en la carpeta de otro). |
| Aceptable | 0.4 – 0.7 | Estructura aceptable con inconsistencias menores entre subcarpetas. Algún integrante no aparece en commits propios o cruzó fronteras de carpeta sin justificación. |
| Insuficiente | 0 – 0.3 | Repositorio desordenado, archivos sueltos, README raíz vacío o ausente. Múltiples integrantes sin commits propios. |

### B.2 Lámina síntesis (1 pt)

| Nivel | Puntaje | Criterio |
|---|---|---|
| Excelente | 0.8 – 1.0 | Gráfico integrado correcto, leíble, con leyenda que identifica las cuatro series y el PIB. La interpretación articula efectivamente las cuatro series, no las describe por separado. |
| Aceptable | 0.4 – 0.7 | Gráfico correcto pero la interpretación trata cada serie como un caso aislado sin construir una lectura conjunta. |
| Insuficiente | 0 – 0.3 | Gráfico mal construido o ausente. Interpretación trivial. |

### B.3 Conclusión grupal con hipótesis verificable (1 pt)

| Nivel | Puntaje | Criterio |
|---|---|---|
| Excelente | 0.8 – 1.0 | Responde directamente a la pregunta sobre integración de la economía ecuatoriana, con argumentación apoyada en la evidencia construida. Plantea al menos una hipótesis verificable con datos adicionales y precisa cómo se podría contrastar. |
| Aceptable | 0.4 – 0.7 | Responde a la pregunta de manera general sin sustento específico. La hipótesis es vaga o no es verificable. |
| Insuficiente | 0 – 0.3 | No responde a la pregunta o responde tangencialmente. No hay hipótesis. |

---

## C. Factor de participación presencial (multiplicador)

Aplicado al criterio A.1 (Reproducibilidad técnica) según observación durante el taller presencial:

- **Participación activa** (preguntas relevantes, ayuda a compañeros, manejo fluido del IDE y de GitHub Desktop al final del taller): factor **1.10**.
- **Participación regular** (sigue el ritmo de la clase, completa los ejercicios, no genera fricción): factor **1.00**.
- **Participación pasiva** (no completa los ejercicios en el taller, requiere asistencia continua, llega tarde o sale temprano): factor **0.90**.

> El factor multiplicador permite que la rúbrica capture el aprendizaje en contacto con el docente (EACD) sin alterar la lógica de la calificación.

---

## D. Penalizaciones automáticas

- **Repositorio privado:** no se evalúa hasta que se haga público. Si el plazo pasa sin que el repo sea público, calificación = 0.
- **Plagio entre equipos** (mismo script copiado, mismo análisis textual): calificación = 0 para ambos equipos. Según política del sílabo.
- **Uso no declarado de IA:** calificación = 0. Según política del sílabo.
- **Entrega fuera de plazo:** descuento de 1 punto por cada 24 horas de retraso. La hora del último commit es la referencia.
- **Cero contribuciones propias** del integrante (ningún commit hecho por su usuario): calificación individual = 0, sin afectar al resto del equipo.

---

## E. Anclaje con resultados de aprendizaje del sílabo

| RAA del sílabo | Cómo se evalúa en este taller |
|---|---|
| **RAA1** — Describe estructura, instituciones y sectores dominantes | Criterio A.3 (análisis cíclico vincula a mecanismos institucionales) y B.3 (conclusión grupal sobre integración sectorial). |
| **RAA2** — Reúne, organiza, interpreta y presenta datos y hechos | Criterios A.1, A.2 y B.1 (todo el componente técnico de manejo de datos oficiales y versionado). |
| **RAA3** — Relaciona conceptos económicos abstractos con experiencias y con la economía del Ecuador | Criterios A.3 (mecanismos económicos ecuatorianos) y B.2 (lámina síntesis con lectura integrada del país). |
