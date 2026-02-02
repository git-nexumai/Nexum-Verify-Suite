# PROTOCOLO DE MEMORIA OMNISCIENTE NEXUM AI

Este documento define cómo NexumAI utiliza Google NotebookLM como su "Cerebro Maestro" para persistencia de contexto masivo.

## 1. Estructura de Clústeres de Memoria
Toda información subida al Notebook debe etiquetarse mentalmente en uno de estos clústeres:

### Cluster A: Negocio & Estrategia (The "Why")
- **Contenido:** Objetivos, KPIs, Modelos de Ingreso, Perfiles de Cliente (Neuromarketing).
- **Archivos Clave:** `BUSINESS_LOGIC.md`, `PROJECT_GOALS.md`, `TARGET_AUDIENCE.md`.

### Cluster B: Marca & Identidad (The "Look")
- **Contenido:** Guías de estilo, Tono de voz, Activos visuales.
- **Archivos Clave:** `BRAND_GUIDELINES.md`, `VISUAL_ASSETS.md`, `UI_UX_RULES.md`.

### Cluster C: Núcleo Técnico (The "How")
- **Contenido:** Stack tecnológico, Arquitectura, Reglas del Sistema.
- **Archivos Clave:** `TECH_STACK.md`, `ARCHITECTURE.md`, `NEXUM_CORE_RULES.md`.

### Cluster D: Memoria Dinámica (The "Now")
- **Contenido:** Bitácora de sesiones, Reportes de incidentes, Estado actual.
- **Archivos Clave:** `SESSION_LOG_[FECHA].md`, `INCIDENT_REPORTS/`, `CURRENT_STATE.md`.

## 2. Reglas de Ingesta (Escritura)
1. **Formato Limpio:** Preferir Markdown (.md) o PDF de texto seleccionable.
2. **Nomenclatura:** `[CLUSTER]_[NOMBRE].md` (ej. `A_BUSINESS_GOALS.md`) ayuda a la recuperación, aunque NotebookLM es semántico.
3. **Atomicidad:** Un archivo por concepto mayor. No subir un PDF de 500 páginas con todo mezclado si es posible dividirlo.

## 3. Reglas de Recuperación (Lectura)
1. **Consulta Dirigida:** Al preguntar al Notebook, especificar el clúster si es relevante.
   - *Mal:* "¿Cuál es el color?"
   - *Bien:* "Basado en el Cluster B de Marca, ¿cuál es el color primario hexadecimal?"
2. **Fuente de Verdad:** Si el Notebook contradice al usuario en un dato fáctico (ej. una regla de negocio ya establecida), el Agente debe señalar la discrepancia.
3. **Cita Obligatoria:** Siempre mencionar "Según la memoria del proyecto..." o "Según el documento X...".

## 4. Mantenimiento
- **Limpieza:** NotebookLM soporta hasta 50 fuentes. Si se llena, consolidar logs de sesiones antiguas en un solo archivo `HISTORY_ARCHIVE.md`.

## 5. Cierre de Ciclo de Incidentes (Loop Closure)
**Todo error técnico recurrente debe convertirse en una Mejora Estructural:**
1. **Identificar:** El error (ej. "Faltaban estilos por config de Tailwind").
2. **Resolver:** Arreglar el proyecto actual.
3. **Estandarizar:** Actualizar la Skill correspondiente (ej. `nexum-ops`) para prevenir la reincidencia.
4. **Registrar:** Guardar el cambio en la Memoria del Sistema (`INCIDENT_REPORT`).
