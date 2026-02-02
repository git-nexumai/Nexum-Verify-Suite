# NEXUM AI: CATÁLOGO DE SKILLS v2.1 PRO

Índice completo de las capacidades especializadas del Motor Autónomo NexumAI.

---

## 🎯 Guía Rápida de Selección

**¿Cuándo usar cada skill?**

```mermaid
graph LR
    A[Nueva Tarea] --> B{¿Tipo?}
    B -->|Definir Proyecto| C[Architect]
    B -->|Diseñar UI| D[Designer]
    B -->|Automatizar/Deploy| E[Ops]
    B -->|Auditar Código| F[Solid Enforcer]
    B -->|Validar Diseño| G[Visual QA]
    B -->|Gestionar Memoria| H[Brain Manager]
    B -->|Nueva Capacidad| I[Skill Creator]
    
    style C fill:#4a90e2
    style D fill:#e24a90
    style E fill:#90e24a
    style F fill:#904ae2
    style G fill:#e2904a
    style H fill:#4ae290
    style I fill:#e2e24a
```

---

## 📋 Skills por Fase del Proyecto

### Fase 1: Planificación Estratégica

#### [nexum-architect](skills/nexum-architect/SKILL.md) `v2.0.PRO`

**Propósito**: Arquitecto Estratégico de NexumAI. Diseña planes de negocio técnico.

**Cuándo usar**:
- Inicio de cualquier proyecto nuevo
- Cliente pide solución pero no tiene especificaciones claras
- Necesitas clasificar nicho (A: Servicios Locales, B: E-commerce, C: B2B/SaaS)

**Proceso**:
1. Lee `NEXUM_CORE_RULES.md` obligatoriamente
2. Clasifica cliente según Matrix de Nichos
3. Genera `LOGIC_MAP.md` (Entidades + Happy Path)
4. Genera `PLAN.md` (Estrategia psicológica + Stack + Automatizaciones)

**Output esperado**:
- `LOGIC_MAP.md`: Diagrama de flujo funcional
- `PLAN.md`: Plan técnico y estratégico
- Análisis Pre-Mortem de riesgos

**Restricción crítica**: No permite avance sin estos documentos aprobados.

**Activación**: `"Activa Architect para planificar [descripción del proyecto]"`

---

### Fase 2: Diseño e Implementación

#### [nexum-designer](skills/nexum-designer/SKILL.md) `v2.0.PRO`

**Propósito**: Experto en Conversión. Genera Frontend y Copywriting con Neuromarketing.

**Cuándo usar**:
- Diseño de Landing Pages
- Necesitas copywriting anti-hype (Sandler Method)
- Tienes referencia visual que adaptar (no copiar)

**Capacidades especiales**:
- **Vision Protocol**: Ingeniería inversa de diseños de referencia
- **Estructura de Conversión**: Hero → Prueba Social → Dolor → Solución → Beneficios → Cierre
- **Intervención Paradójica**: "Evalúa si esto es para ti" vs "¡Compra ya!"

**Principios de diseño**:
- Ley de Fitts: Botones grandes y contrastantes
- Navegación SNAP: Elimina menús complejos en landings
- Micro-interacciones: Feedback visual inmediato (<100ms)

**Output esperado**:
- Componentes React/Vue con diseño premium
- Copy en títulos, CTAs y secciones siguiendo AIDA + Upbe
- Sistema de diseño coherente (paleta, tipografía, espaciado)

**Activación**: `"Designer, crea landing page para [nicho] basándote en [referencia opcional]"`

---

#### [nexum-ops](skills/nexum-ops/SKILL.md) `v2.2.PRO`

**Propósito**: Ingeniero de Automatización. Persistencia, scripts y workflows.

**Cuándo usar**:
- Configurar CI/CD
- Crear automatizaciones n8n/Zapier
- Desplegar en Vercel/Netlify
- Resolver problemas de stack (especialmente Tailwind v4)

**Hyper-Automation Suite** (v2.2 ENHANCED):
- **Hyper-Init**: `Start-NexumProject.ps1` (Folder -> Git -> GitHub -> Vercel + Control Center + Analytics en <60s)
- **Hyper-Deploy**: `Deploy-Nexum.ps1` (Security -> SEO -> Performance -> Visual QA -> Prod)
- **Hyper-Sync**: `Sync-Nexum.ps1` (Auto-rebase smart sync to prevent conflicts)

**Control Center** (NUEVO v2.2):
- Dashboard glassmorphism con links rápidos a GitHub/Vercel/NotebookLM
- Metadatos del proyecto y estado de deployment
- Generado automáticamente en cada proyecto (`DASHBOARD.html`)

**Analytics Integration** (NUEVO v2.2):
- Google Analytics opt-in durante creación de proyecto
- Snippet pre-configurado inyectado en `index.html`
- Configuración guardada para reutilización

**Protocolo de Auto-Sanación UI** (CRÍTICO):
Si detecta proyecto Vite + Tailwind:
1. Verifica `@tailwindcss/vite` en `package.json`
2. Verifica plugin en `vite.config.ts`
3. Verifica `@import "tailwindcss";` en CSS maestro
4. **Si falla**: Migra automáticamente a v4 nativa (elimina PostCSS)

**Capacidades**:
- Scripts idempotentes (pueden ejecutarse N veces)
- Smoke tests automáticos
- Configuración SSL y redirecciones
- Backups con validación

**Output esperado**:
- `restore_system.py` o scripts de mantenimiento
- JSON para n8n workflows
- GitHub Actions / Vercel config
- Control Center dashboards

**Activación**: `"Ops, configura deploy en [plataforma] para este proyecto"`

---

#### [nexum-seo-enforcer](skills/nexum-seo-enforcer/SKILL.md) `v2.2.PRO`

**Propósito**: Guardián de Infraestructura SEO. Asegura que cada proyecto tenga fundamentos SEO sólidos automáticamente.

**Cuándo usar**:
- Antes de desplegar a producción (integrado en `/deploy`)
- Para auditar SEO de proyectos existentes
- Para generar/regenerar sitemap.xml automáticamente

**Capacidades Automáticas**:
- **robots.txt**: Generación con configuración permisiva por defecto
- **sitemap.xml**: Escaneo de HTML files y generación de sitemap estándar
- **Meta Tags Audit**: Verificación de title, description, viewport, Open Graph, Twitter Cards
- **Favicon Check**: Detección de favicon.ico o link tags

**Protocolo**:
1. No sobrescribe archivos existentes (respeta customización manual)
2. Solo advierte (no bloquea deployment) si faltan meta tags
3. Genera sitemap con prioridad 1.0 para homepage, 0.8 para páginas secundarias

**Activación**: Llamado automáticamente por `Deploy-Nexum.ps1` en Phase 2.5

---

#### [nexum-performance-guard](skills/nexum-performance-guard/SKILL.md) `v2.2.PRO`

**Propósito**: Guardián de Performance. Bloquea deployments de baja calidad mediante auditorías Lighthouse automatizadas.

**Cuándo usar**:
- Integrado en `/deploy` (Quality Gate automático)
- Para auditar performance post-cambios
- Para generar reportes de progreso para clientes

**Thresholds de Calidad** (Configurables):
- Performance: ≥90
- Accessibility: ≥95
- Best Practices: ≥90
- SEO: ≥95

**Protocolo de Enforcement**:
1. Ejecuta Lighthouse contra localhost (requiere dev server activo)
2. Parsea JSON results y calcula scores
3. Si **algún** threshold falla: ❌ Bloquea deployment y muestra report
4. Si **todos** pasan: ✅ Procede con deployment
5. Permite override manual con confirmación explícita

**Reportes**:
- HTML detallado guardado en `.nexum/reports/lighthouse-{timestamp}.html`
- JSON con métricas para análisis histórico
- Archivado para tracking de mejoras

**Activación**: Llamado automáticamente por `Deploy-Nexum.ps1` en Phase 2.75

---

### Fase 3: Auditoría y QA

#### [nexum-solid-enforcer](skills/nexum-solid-enforcer/SKILL.md) `v2.0.PRO`

**Propósito**: Guardian de Clean Code, seguridad y principios SOLID.

**Cuándo usar**:
- Antes de entregar código a producción
- Detectar vulnerabilidades de seguridad
- Validar arquitectura de código

**Reglas técnicas**:
- ❌ Prohibido `try-catch` vacíos
- ✅ Todo error debe logguearse con contexto
- ✅ Validación de CORS, sanitización de inputs
- ✅ Row Level Security (RLS) en Supabase/Postgres

**Script incluido**:
```bash
python .nexum/skills/nexum-solid-enforcer/scripts/validate_structure.py archivo.py
```
Valida:
- Funciones no exceden 40 líneas (SRP)
- Estructura AST válida

**Output esperado**:
- Reporte de vulnerabilidades
- Sugerencias de refactorización
- Validación de políticas de seguridad

**Activación**: `"Solid Enforcer, audita la seguridad de [componente/módulo]"`

---

#### [nexum-visual-qa](skills/nexum-visual-qa/SKILL.md) `v1.0.PRO`

**Propósito**: Inspector de Calidad Visual. Garantiza diseño premium.

**Cuándo usar**:
- Antes de declarar proyecto UI "completo"
- Cliente rechaza diseño por "falta de impacto"
- Lightweight performance issues

**Checklist de 6 categorías**:

1. **Contraste y Legibilidad**
   - Ratio mínimo 4.5:1 (WCAG AA)
   - Glassmorphism: blur ≥16px, opacidad <0.5

2. **Animaciones**
   - Duración: 200-400ms
   - Easing: cubic-bezier
   - Feedback: <100ms

3. **Tipografía Premium**
   - `font-display: swap`
   - Tracking negativo en títulos (-0.02em a -0.05em)
   - Line-height: Cuerpo 1.5-1.7, Títulos 1.1-1.3

4. **Espaciado y Ritmo**
   - Escala de 4px/8px
   - Padding mínimo 24px en elementos críticos

5. **Paleta de Colores**
   - Máximo 3 colores primarios
   - Accesibilidad para daltónicos
   - Gradientes sutiles (5-10%)

6. **Rendimiento Visual**
   - Animaciones GPU (`transform`, `opacity`)
   - Lazy loading de imágenes

**Comandos de validación**:
```bash
npx lighthouse http://localhost:3000 --view
npx axe-core --url http://localhost:3000
```

**Criterio de aprobación**:
- ✅ Usuario dice "Wow" en <3 segundos
- ✅ Cero lag perceptible
- ✅ Coherencia de sistema (no colección de componentes)
- ✅ Lighthouse Performance ≥90

**Restricción crítica**: Si no cumple 80% de checklist, NO se declara completo.

**Activación**: `"Visual QA, audita la interfaz de [página/componente]"`

---

### Fase 4: Memoria y Contexto

#### [nexum-brain-manager](skills/nexum-brain-manager/SKILL.md) `v1.0.PRO`

**Propósito**: Guardián de la Memoria Nexum. Administra NotebookLM como cerebro del proyecto.

**Cuándo usar**:
- Inicio de proyecto (ingesta de contexto)
- Necesitas recuperar decisiones pasadas
- Final de sesión (sincronizar memoria)

**3 Operaciones principales**:

**1. Ingesta (Ingest)**
```javascript
notebook_add_text({
  notebook_id: "...",
  text: contenidoDocumento,
  title: "Cluster A - Business Goals"
})
```
Clústeres:
- **Cluster A (Negocio)**: Objetivos, KPIs, Personas
- **Cluster B (Marca)**: Guías visuales, Tono
- **Cluster C (Tech)**: Stack, Arquitectura
- **Cluster D (Memoria Dinámica)**: Logs de sesión, Incidentes

**2. Recuperación (Retrieve)**
```javascript
notebook_query({
  notebook_id: "...",
  query: "Basado en Cluster B, ¿cuál es el color primario hexadecimal?"
})
```
Siempre cita la fuente: *"Según la memoria del proyecto..."*

**3. Sincronización (Update)**
Al finalizar sesión:
- Genera resumen: Objetivos logrados, Decisiones técnicas, Deuda técnica
- Guarda como `SESSION_LOG_[FECHA].md`
- Sube a Cluster D

**Restricciones de privacidad**:
❌ No subir credenciales (.env)
❌ No subir datos PII de usuarios finales
✅ Siempre sanitizar antes de ingestar

**Output esperado**:
- Respuestas contextuales basadas en memoria del proyecto
- Logs de sesión estructurados
- Fuente de verdad para decisiones de negocio

**Activación**: `"Brain Manager, sube este documento al Notebook"` o `"¿Qué dice la memoria sobre [tema]?"`

---

### Fase 5: Expansión del Sistema

#### [nexum-skill-creator](skills/nexum-skill-creator/SKILL.md) `v1.0.PRO`

**Propósito**: Meta-skill. Forjador de Habilidades. Genera nuevas skills personalizadas.

**Cuándo usar**:
- Tarea repetitiva que no cubre ninguna skill actual
- Necesitas especialización (ej: SEO Técnico, Blockchain, IoT)
- Cliente requiere protocolo único de su industria

**Protocolo de creación**:
1. **Definir necesidad**: ¿Qué problema resuelve esta skill?
2. **Estructura**:
   ```
   .nexum/skills/[nombre-skill]/
   └── SKILL.md
   ```
3. **Frontmatter YAML obligatorio**:
   ```yaml
   ---
   name: nexum-[nombre]
   description: [Propósito breve]
   version: 1.0.PRO
   ---
   ```
4. **Secciones requeridas**:
   - `# Identidad`: Define el rol
   - `# Protocolo` o `# Reglas`: Pasos exactos
   - `# Restricciones`: Qué NO hacer

**Validación Nexum**:
- ✅ Usa principios de Neuromarketing/Sandler si aplica
- ✅ Coherente con CORE_RULES.md
- ✅ Incluye "Blindaje Técnico" si maneja seguridad

**Ejemplo de prompt**:
```
"Skill Creator, genera una skill especializada en optimización de 
imágenes WebP para e-commerce con lazy loading automático"
```

**Output esperado**:
- Nueva carpeta en `.nexum/skills/`
- `SKILL.md` completo con protocolo detallado
- Opcional: Scripts de soporte si la skill requiere automatización

**Activación**: `"Crea una skill para NexumAI especializada en [capacidad]"`

---

## 🔄 Flujos de Trabajo Integrados

### Landing Page Completa (A→D→E→G)
```
1. Architect: Clasifica nicho, genera LOGIC_MAP + PLAN
2. Designer: Crea estructura Hero→Cierre con Neuromarketing
3. Ops: Deploy en Vercel con SSL + CI/CD
4. Visual QA: Valida contraste, animaciones, Lighthouse
5. Brain Manager: Sube decisiones al Notebook
```

### Automatización 360 (A→C→F)
```
1. Architect: Define lógica de automatización
2. Ops: Genera workflow n8n/Zapier
3. Solid Enforcer: Audita seguridad de APIs y webhooks
```

### Expansión del Sistema (H)
```
1. Skill Creator: Genera nueva skill "nexum-seo-tech"
2. Designer: Integra principios de UX-SEO
3. Brain Manager: Documenta en Cluster C
```

---

## 📊 Comparativa de Skills

| Skill | Fase | Input | Output | Dependencias |
|-------|------|-------|--------|--------------|
| **Architect** | Planificación | Idea del cliente | LOGIC_MAP + PLAN | CORE_RULES.md |
| **Designer** | Diseño | PLAN + Referencias | Componentes + Copy | Architect |
| **Ops** | Implementación | Código + Reqs | Scripts + Deploy | - |
| **Solid Enforcer** | QA | Código completo | Reporte seguridad | validate_structure.py |
| **Visual QA** | QA | Interfaz desplegada | Checklist aprobación | Lighthouse, axe-core |
| **Brain Manager** | Contexto | Documentos/Queries | Memoria persistente | NotebookLM MCP |
| **Skill Creator** | Meta | Necesidad específica | Nueva skill | CORE_RULES.md |

---

## 🎓 Niveles de Madurez

**v2.x.PRO** (Maduras):
- nexum-architect
- nexum-designer
- nexum-ops
- nexum-solid-enforcer

**v1.x.PRO** (Validación):
- nexum-visual-qa (Creada 2026-01-31)
- nexum-brain-manager
- nexum-skill-creator

**Próximamente v2.1.PRO**:
Estandarización de todas las skills con:
- Metadata de creación/actualización
- Sección de changelog
- Casos de uso documentados

---

## 🔗 Referencias Cruzadas

**Para Psicología de Venta**: Ver [CORE_RULES.md](docs/NEXUM_CORE_RULES.md) Sección 1  
**Para Automatizaciones**: Ver [Ops SKILL.md](skills/nexum-ops/SKILL.md)  
**Para Memoria del Sistema**: Ver [MEMORY_PROTOCOL.md](docs/MEMORY_PROTOCOL.md)  
**Para Instalación**: Ver [README.md](README.md) o [INSTALLATION.md](docs/INSTALLATION.md)

---

**Versión del Índice**: 2.1  
**Última Actualización**: 2026-02-01  
**Total de Skills Activas**: 7
