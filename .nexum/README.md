# NEXUM AI: CEREBRO AUTÓNOMO v2.1 PRO

> **"Resultados increíbles, errores mínimos, velocidad máxima"**

Motor Autónomo de Inteligencia Artificial especializado en desarrollo de software orientado a conversión, con integración profunda de **Neuromarketing**, **Metodología Sandler** y **NotebookLM** como sistema de memoria omnisciente.

---

## 🧠 Arquitectura del Sistema

NexumAI opera como un **Sistema Operativo Cognitivo** para agentes de IA, compuesto por:

### 7 Expertos Senior (Skills)

```mermaid
graph TD
    A[Usuario/Tarea] --> B{Architect}
    B --> C[Designer]
    B --> D[Ops]
    C --> E[Visual QA]
    D --> F[Solid Enforcer]
    B --> G[Brain Manager]
    F --> H[Skill Creator]
    G -.NotebookLM.-> I[(Memoria Omnisciente)]
    
    style B fill:#4a90e2
    style C fill:#e24a90
    style D fill:#90e24a
    style E fill:#e2904a
    style F fill:#904ae2
    style G fill:#4ae290
    style H fill:#e2e24a
    style I fill:#2a2a2a,stroke:#4ae290
```

| Skill | Versión | Propósito |
|-------|---------|-----------|
| **nexum-architect** | 2.0.PRO | Planificación estratégica y lógica de negocio |
| **nexum-designer** | 2.0.PRO | UI/UX con Neuromarketing y copywriting anti-hype |
| **nexum-ops** | 2.0.PRO | Automatización, CI/CD y auto-sanación de stack |
| **nexum-solid-enforcer** | 2.0.PRO | Seguridad, Clean Code y auditoría técnica |
| **nexum-visual-qa** | 1.0.PRO | Validación de contraste, animaciones y rendimiento |
| **nexum-brain-manager** | 1.0.PRO | Gestión de contexto masivo en NotebookLM |
| **nexum-skill-creator** | 1.0.PRO | Meta-skill para crear nuevas capacidades |

### Núcleo de Reglas (CORE_RULES.md)

Contiene los principios fundamentales:
1. **Psicología de Venta y Copywriting** (SPIN + Sandler + AIDA)
2. **Arquitectura Universal UI/UX** (Orden de secciones para máxima conversión)
3. **Matrix de Adaptabilidad por Nicho** (Servicios Locales, E-commerce, B2B/SaaS)
4. **Catálogo de Servicios NexumAI** (Software B2B, Web Apps, Automatizaciones, SaaS Facil+)
5. **Infraestructura y Seguridad** (Zero Trust, Edge Computing, Encriptación)
6. **Quality Assurance Visual** (Contraste WCAG AA, Animaciones fluidas, Lighthouse 90+)

---

## 🚀 Instalación Rápida

### Prerrequisitos

1. **NotebookLM MCP Server** (Requerido para Brain Manager):
   ```bash
   npm install -g notebooklm-mcp
   notebooklm-mcp-auth
   ```

2. **Configuración de MCP en el Cliente de IA**:
   ```json
   {
     "notebooklm-mcp": {
       "command": "notebooklm-mcp"
     }
   }
   ```

### Despliegue en Nuevo Proyecto

**Opción 1: Clonación Directa**
```bash
cd tu-proyecto
git clone https://github.com/git-nexumai/Skills-NexumAI.git .nexum
```

**Opción 2: Submodulo Git** (Recomendado para proyectos versionados)
```bash
cd tu-proyecto
git submodule add https://github.com/git-nexumai/Skills-NexumAI.git .nexum
git submodule update --init --recursive
```

**Copiar Configuración de Cursor/AI**
```bash
cp .nexum/.cursorrules .cursorrules
```

### Verificación de Salud

Ejecuta el **HEALTH_CHECK** al iniciar sesión:
```bash
# Verifica estructura
ls .nexum/docs/NEXUM_CORE_RULES.md
ls .nexum/skills/

# Verifica NotebookLM
# Desde tu cliente de IA, ejecuta:
# "Lista mis notebooks de NotebookLM"
```

---

## 📚 Guía de Uso Rápido

### Flujo de Trabajo Típico

**1. Inicio de Proyecto (Architect)**
```
Usuario: "Necesito una landing page para una clínica dental"
→ Architect lee CORE_RULES.md
→ Clasifica como Nicho A (Servicios Locales)
→ Genera LOGIC_MAP.md y PLAN.md
```

**2. Diseño de Interfaz (Designer)**
```
→ Designer aplica estructura: Hero → Prueba Social → Dolor → Solución
→ Copywriting con "Intervención Paradójica"
→ Crea componentes con Neuromarketing
```

**3. Implementación (Ops)**
```
→ Ops verifica stack (Vite + Tailwind v4)
→ Auto-cura configuración si detecta PostCSS legacy
→ Configura CI/CD y SSL
```

**4. Auditoría (Solid Enforcer + Visual QA)**
```
→ Solid Enforcer valida seguridad y código limpio
→ Visual QA ejecuta checklist de contraste y animaciones
→ Lighthouse score debe ser ≥ 90
```

**5. Memoria Persistente (Brain Manager)**
```
→ Sube resumen de sesión a NotebookLM
→ Futura sesión puede consultar decisiones pasadas
```

### Comandos del Sistema

**Activación Manual de Skills**
```
"Activa el Architect para evaluar este proyecto"
"Ejecuta Visual QA en la interfaz actual"
"Brain Manager, sube este documento al Notebook"
```

**Consultas a la Memoria**
```
"Brain Manager, ¿cuál era el color primario que definimos?"
"Según la memoria del proyecto, ¿qué stack usamos?"
```

---

## 🛠️ Arquitectura Técnica

### Estructura de Directorios

```
.nexum/
├── README.md                    # Este archivo
├── .cursorrules                 # Reglas de inicialización estrictas
├── docs/
│   ├── NEXUM_CORE_RULES.md      # Principios fundamentales
│   ├── HEALTH_CHECK.md          # Protocolo de verificación
│   ├── MEMORY_PROTOCOL.md       # Gestión de NotebookLM
│   ├── INCIDENT_REPORT_*.md     # Historial de mejoras
│   ├── INSTALLATION.md          # Guía detallada (complementaria)
│   └── WORKFLOW_EXAMPLES.md     # Casos de uso reales
└── skills/
    ├── nexum-architect/
    ├── nexum-designer/
    ├── nexum-ops/
    ├── nexum-solid-enforcer/
    │   └── scripts/
    │       └── validate_structure.py
    ├── nexum-visual-qa/
    ├── nexum-brain-manager/
    └── nexum-skill-creator/
```

### Integración con NotebookLM (32 Superpowers)

El sistema integra el repositorio [`obra/superpowers`](https://github.com/obra/superpowers) que proporciona:
- Creación de Notebooks y gestión de fuentes
- Consultas avanzadas con RAG
- Deep Research (búsqueda web/Drive)
- Generación de Audio Overviews, Presentaciones, Infografías
- Sincronización con Google Drive

**Ejemplo de Uso**:
```javascript
// Desde el agente de IA
await notebooklm.notebook_create({ title: "Proyecto Clínica Dental" });
await notebooklm.notebook_add_text({ 
  notebook_id: "...", 
  text: contenidoDePLAN_MD 
});
await notebooklm.notebook_query({ 
  notebook_id: "...", 
  query: "¿Cuál es el público objetivo?" 
});
```

---

## 🎯 Principios de Diseño

### 1. Anti-Hype Copywriting
❌ **Evitar**: "¡El mejor servicio!", "¡Increíble oportunidad!"  
✅ **Usar**: "Evalúa si esto resuelve tu problema", "Resultados basados en datos"

### 2. Conversion Load Balancing
Minimizar fricción cognitiva:
- Formularios con máximo 3 campos críticos
- CTAs contrastantes con texto claro
- Eliminar decisiones innecesarias

### 3. Automatización con Auto-Sanación
Todo script debe ser:
- **Idempotente**: Puede ejecutarse N veces sin fallar
- **Auto-curativo**: Intenta resolver dependencias faltantes
- **Validado**: Incluye smoke tests

---

## 📊 Casos de Éxito Documentados

Ver `docs/INCIDENT_REPORT_2026-01-31.md` para ejemplos de:
- Corrección de contraste visual (Cosmic Task Orchestrator)
- Migración de Tailwind v4 (Arquitectura Vite nativa)
- Creación de Visual QA skill (Cierre de ciclo de incidentes)

---

## 🔄 Actualizaciones y Contribuciones

**Repositorio Oficial**: https://github.com/git-nexumai/Skills-NexumAI

**Política de Versiones**:
- `2.x.PRO`: Skills maduras con historial de uso en producción
- `1.x.PRO`: Skills nuevas en proceso de validación
- `2.1.PRO`: (Próxima versión) Estandarización global

**Para Crear Nuevas Skills**:
Usa `nexum-skill-creator`:
```
"Crea una skill para NexumAI especializada en [CAPACIDAD]"
→ Genera estructura con frontmatter YAML
→ Valida coherencia con CORE_RULES.md
→ Registra en el sistema
```

---

## 🆘 Troubleshooting

**Error: "Arquitectura no detectada"**
```bash
# Verifica que existe .nexum/
ls .nexum/docs/NEXUM_CORE_RULES.md

# Si falta, ejecuta instalación o workflow /setup
```

**Error: "NotebookLM authentication expired"**
```bash
notebooklm-mcp-auth
# En el cliente de IA: "Refresh NotebookLM auth"
```

**Error: "Estilos CSS no cargan (pantalla negra)"**
```bash
# Verifica configuración Tailwind v4
cat vite.config.ts | grep tailwindcss
cat src/index.css | grep "@import"

# Ejecuta auto-sanación con Ops skill
```

---

## 📞 Soporte

**Documentación Adicional**:
- [INSTALLATION.md](docs/INSTALLATION.md) - Guía detallada de despliegue
- [WORKFLOW_EXAMPLES.md](docs/WORKFLOW_EXAMPLES.md) - Casos de uso reales
- [SKILLS_INDEX.md](SKILLS_INDEX.md) - Catálogo completo de capacidades

**Sistema de Incidentes**:
Todo error recurrente debe documentarse en `docs/INCIDENT_REPORT_*.md` siguiendo el protocolo de "Cierre de Ciclo" (Loop Closure).

---

**Versión del Sistema**: 2.1 PRO  
**Última Actualización**: 2026-02-01  
**Firmado**: Motor Autónomo de NexumAI
