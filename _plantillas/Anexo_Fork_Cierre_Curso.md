# Anexo — Fork al portafolio personal (cierre del semestre)

**Cuándo se hace:** durante la última clase del semestre, después de que el docente haya cerrado las calificaciones del taller.

**Por qué se hace:** el repositorio del equipo está alojado bajo la cuenta del docente durante el semestre por razones administrativas (control, continuidad, recuperación de errores). Al cierre, cada estudiante debe quedarse con una copia del trabajo bajo su propia cuenta de GitHub para que figure en su portafolio profesional. El **fork** es la herramienta de GitHub que hace exactamente eso: crea una copia completa del repo en tu cuenta, con todo el historial de commits intacto (incluyendo los tuyos atribuidos a tu usuario).

---

## ¿Qué es un fork y qué guarda?

Un fork es una copia del repositorio del docente bajo tu cuenta personal. Mantiene:

- Todo el código y archivos en su versión final.
- **Todo el historial de commits**, con la atribución correcta de cada autor (incluyendo los tuyos, con tu usuario y correo).
- La estructura de carpetas tal como quedó al final del taller.
- Los archivos de datos crudos (`.xlsx`) y los gráficos generados.

Lo que **no** guarda automáticamente:
- Los colaboradores. Tú serás el único dueño de tu fork.
- Los issues, pull requests u otras funcionalidades de gestión (en este taller no las usamos, así que no afecta).

---

## Procedimiento — paso a paso

### Paso 1 — Verifica tu cuenta de GitHub

Asegúrate de estar logueado en GitHub web (`https://github.com/`) con la cuenta que usaste durante el semestre. Tu nombre de usuario debe coincidir con el que aparece como autor de tus commits en el repo del equipo.

### Paso 2 — Navega al repositorio del equipo

URL del formato: `https://github.com/[usuario_del_docente]/economia-ecuador-2026-1-equipo-XX`

El docente te dará el enlace exacto en clase. También aparecerá en la pantalla del proyector durante la sesión de cierre.

### Paso 3 — Click en el botón "Fork"

En la esquina superior derecha del repositorio, junto a "Star" y "Watch", hay un botón llamado **Fork**. Click ahí.

### Paso 4 — Configura el fork

GitHub mostrará una pantalla de configuración:

- **Owner**: tu cuenta personal (debe estar seleccionada por defecto).
- **Repository name**: puedes dejar el nombre original o renombrarlo. Sugerencia: `economia-ecuador-equipo-XX-2026` (más limpio para tu portafolio, sin el identificador interno del curso).
- **Description**: opcional, pero recomendable. Sugerencia: *"Análisis cíclico de series macroeconómicas del Ecuador (PIB, liquidez, fiscal, externo, IPC) usando R. Taller universitario, segundo nivel."*
- **Copy the main branch only**: dejar marcado (es lo único que necesitas).
- Click en **Create fork**.

GitHub procesa unos segundos y te lleva a tu nuevo repo.

### Paso 5 — Personaliza el README (opcional pero recomendado)

Tu nuevo repo tiene el README del equipo. Para tu portafolio, conviene editarlo para que destaque tu contribución específica. Sugerencias:

- Agrega una sección al inicio: **"Mi contribución"**, donde describes qué serie trabajaste tú y qué hallazgo principal encontraste (2–3 oraciones).
- Mantén la lista de los otros integrantes con sus usuarios de GitHub: muestra que sabes trabajar en equipo y da crédito.
- Agrega una mención al curso y al docente al final.

Esto se hace editando el `README.md` desde la web (icono del lápiz en GitHub). Al guardar, automáticamente se crea un commit en tu fork.

### Paso 6 — Verifica que tu autoría está intacta

En tu nuevo repo, ve a la pestaña **Commits** (en la parte superior, junto a Code). Verás el historial completo. Tus commits deben aparecer con tu nombre de usuario y avatar. Si todo se ve bien, has terminado.

### Paso 7 — Comparte el enlace

El URL de tu fork es ahora `https://github.com/[tu_usuario]/[nombre_del_fork]`. Este es el enlace que puedes:

- Agregar a tu CV.
- Mencionar en tu perfil de LinkedIn (sección "Projects" o "Featured").
- Compartir cuando postules a prácticas, becas o programas que valoren manejo de datos.

---

## ¿Qué pasa con el repo original?

El repo del docente queda intacto. Otros integrantes de tu equipo pueden hacer su propio fork (cada uno tendrá una copia bajo su cuenta). Los forks no afectan al repositorio original ni se afectan entre sí.

El docente puede archivar el repo original al cierre del semestre, lo que lo deja en modo de solo lectura. Esto no afecta los forks: tu copia sigue siendo editable bajo tu cuenta.

---

## Buenas prácticas para tu portafolio en GitHub

Aprovechando que ya tienes tu primer repo "real" en tu cuenta:

1. **Completa tu perfil de GitHub**: foto, bio breve mencionando que estudias Economía en UTE, ubicación. Un perfil completo pesa más que diez repos vacíos.
2. **Fija el repo en tu perfil**: en tu página de GitHub, ve a `Customize your pins` y selecciona este repo para que aparezca en la sección destacada.
3. **Mantén el README de tu fork actualizado**: si tomas otros cursos donde sigues usando GitHub, vuelve a actualizar el README cuando aprendas algo nuevo aplicable.
4. **No borres el repo original ni el fork**: aunque quieras "limpiar" tu cuenta más adelante. Es evidencia técnica útil incluso años después.

---

## Solución de problemas

| Problema | Solución |
|---|---|
| El botón "Fork" está deshabilitado o gris | El docente todavía no abrió el fork al público o el repo está temporalmente privado. Esperar la indicación del docente. |
| Mis commits aparecen como "autor desconocido" en el fork | El correo de Git no coincidió con el de GitHub durante el semestre. Esto ya no se puede corregir retroactivamente; los commits quedan así. Lección aprendida para próximos proyectos. |
| Quiero seguir trabajando en el fork después del curso | Adelante, es tuyo. Puedes hacer cuantos commits y cambios quieras. |
| Quiero hacer cambios y que se reflejen en el repo del docente | Eso requiere un *pull request* y depende del docente aceptarlo. No es necesario para el cierre del curso. |

---

*Anexo del Taller integrador Unidad 1 — Economía del Ecuador (UTE 2026-1).*
