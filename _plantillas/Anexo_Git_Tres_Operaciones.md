# Cartilla — Las tres operaciones de GitHub Desktop

**Imprime esta hoja y mantenla a la vista mientras trabajas durante el semestre.**

Estas son las **únicas tres rutinas** que necesitas dominar para trabajar sobre tu repositorio durante el resto del curso.

---

## ANTES DE EMPEZAR — Configuración de identidad (una sola vez)

Esto se hace **una vez por computador**, justo después de instalar GitHub Desktop:

1. Abre GitHub Desktop.
2. `File → Options → Git`.
3. Verifica:
   - **Name**: tu nombre completo (como aparece en GitHub).
   - **Email**: el mismo correo que usaste para crear la cuenta de GitHub.
4. Si no coincide, corrígelo y haz click en `Save`.

> Si tu correo no coincide, tus commits aparecerán como "autor desconocido" y la rúbrica los penaliza. Verifícalo siempre cuando trabajes en una máquina nueva.

---

## REGLA DE ORO — Dónde clonar el repositorio

**No clones el repositorio dentro de una carpeta sincronizada con OneDrive**. OneDrive intenta sincronizar los archivos internos de Git y corrompe el repo.

Buenas ubicaciones:
- Windows: `C:\trabajo\economia-ecuador\`.
- Mac: `~/economia-ecuador/`.
- Linux: `~/economia-ecuador/`.

OneDrive lo usas **solo para guardar copias de los `.xlsx` crudos** descargados del BCE/MEF/INEC, en una carpeta separada llamada `OneDrive/economia-ecuador-respaldo/`. No es la carpeta de trabajo.

---

## Operación 1 — CLONE (solo la primera vez en cada computador)

**Cuándo se usa:** la primera vez que abres tu repositorio de equipo en una máquina nueva.

**Pasos:**

1. Abre GitHub Desktop.
2. Si es la primera vez en esta máquina, autentícate: `File → Options → Accounts → Sign in to GitHub.com`.
3. `File → Clone repository`.
4. Aparece la lista de repositorios a los que tienes acceso, **incluyendo los repos del docente donde fuiste agregado como colaborador**. Selecciona el de tu equipo (`economia-ecuador-2026-1-equipo-XX`).
5. Elige una carpeta local **fuera de OneDrive** (ver regla de oro arriba).
6. Click en **Clone**.

**Resultado:** una carpeta local sincronizada con GitHub. Aquí trabajas con RStudio.

> Si ya hiciste clone antes en esta misma máquina, **no repitas este paso**. Pasa directo a la Operación 2.

---

## Operación 2 — PULL (al inicio de cada sesión de trabajo)

**Cuándo se usa:** **siempre que abres GitHub Desktop para empezar a trabajar**, sin excepción. Trae al computador local los cambios que tus compañeros hayan pusheado.

**Pasos:**

1. Abre GitHub Desktop.
2. Selecciona el repositorio del equipo (si tienes varios).
3. Click en **Fetch origin** (botón superior).
4. Si aparecen cambios remotos, el botón cambia a **Pull origin**. Click en él.

**Resultado:** tu carpeta local queda igual a la última versión del repositorio remoto.

> ¿Olvidaste hacer Pull y empezaste a trabajar? No pasa nada **siempre que estés trabajando dentro de tu carpeta**. Cuando intentes hacer push, GitHub Desktop te dirá `please pull first`. Haces pull, integra automáticamente, y luego pushea.

---

## Operación 3 — COMMIT + PUSH (al cerrar cada sesión de trabajo)

**Cuándo se usa:** al terminar de trabajar, antes de cerrar el computador. Es el equivalente a "guardar tu trabajo" pero en GitHub.

**Pasos:**

1. Abre GitHub Desktop.
2. En la pestaña **Changes** (izquierda) verás los archivos que modificaste. Verifica que **solo son archivos de tu carpeta** (`02_liquidez/`, `03_fiscal/`, `04_externo/` o `05_inflacion/` según tu rol).
3. En la parte inferior izquierda escribe:
   - **Summary**: una frase corta y descriptiva. Ejemplos: `Agrega cálculo de variación interanual de M2`, `Corrige escala del gráfico de balanza comercial`, `Redacta análisis cíclico inicial`.
   - *(Description, opcional)*: detalles adicionales si los necesitas.
4. Click en **Commit to main**.
5. En la barra superior aparece **Push origin** con un número (los commits sin pushear). Click en él.

**Resultado:** tus cambios viven en GitHub y son visibles para tus compañeros y para el docente.

---

## Reglas de oro

| Regla | Por qué |
|---|---|
| **Configura tu identidad antes del primer commit.** | Para que tus commits queden atribuidos a ti, no a un autor desconocido. |
| **Carpeta de trabajo fuera de OneDrive.** | OneDrive corrompe los archivos internos de Git. |
| **OneDrive es para los `.xlsx` crudos**, no para el repo. | Es respaldo, no carpeta de trabajo. |
| **Pull antes, Push después.** Siempre. | Mantiene tu carpeta local sincronizada y evita conflictos. |
| **Solo modifica archivos de TU carpeta numerada.** | Si todos respetan sus fronteras, nunca hay conflictos de merge. |
| **Mensaje de commit descriptivo, no genérico.** | El historial de commits es parte de la evaluación. |
| **Mínimo un commit por sesión de trabajo.** | El historial debe mostrar que trabajaste varias veces. |
| **Si aparece "merge conflict", pide ayuda al docente.** | Casi siempre significa que alguien cruzó una frontera de carpeta. |

---

## Diagnóstico rápido de errores

| GitHub Desktop dice... | Significa... | Solución |
|---|---|---|
| `Your branch is up to date` | No hay nada nuevo. | Trabaja tranquilo. |
| `Pull origin` (con número) | Tus compañeros pushearon algo. | Click en el botón. |
| `Push origin` (con número) | Tienes commits locales sin sincronizar. | Click en el botón. |
| `Cannot push, please pull first` | Alguien pusheó después de tu último pull. | `Fetch origin` → `Pull origin` → reintentar push. |
| `Merge conflict in X` | Dos personas tocaron el mismo archivo. | Avisa al docente. |
| `Index file is corrupt` | OneDrive sincronizó archivos de Git. | Reclona el repo en una carpeta fuera de OneDrive. |
| `Author: Unknown` en el historial | Tu correo de Git no coincide con el de GitHub. | `File → Options → Git` y corrige el correo. |

---

## Cuando trabajas en una máquina nueva

Llegas a un computador donde no habías trabajado antes (laboratorio, casa de un compañero, computador prestado). El protocolo:

1. Instalar **GitHub Desktop** (si no está): `https://desktop.github.com/`.
2. **Sign in** con tu cuenta.
3. **Configurar identidad**: `File → Options → Git`, verificar nombre y correo.
4. **Clone** el repositorio del equipo en una carpeta fuera de OneDrive.
5. Trabajar normalmente con Operaciones 2 y 3.

La carpeta local en esa máquina queda como una copia más del repositorio. Lo que importa es lo que está en GitHub.

---

## Al cierre del semestre — Fork al portafolio personal

Cuando termine el curso, tu docente te dará la indicación de hacer un **fork** del repo del equipo a tu cuenta personal. Esto crea una copia completa del repositorio en tu cuenta de GitHub, con todo el historial de commits (incluyendo los tuyos, atribuidos a ti). Es tu evidencia técnica para el portafolio.

El procedimiento detallado está en `Anexo_Fork_Cierre_Curso.md`.

---

*Cartilla del Taller integrador Unidad 1 — Economía del Ecuador (UTE 2026-1).*
