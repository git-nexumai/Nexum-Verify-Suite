# WORKFLOW EXAMPLES: NEXUM AI EN ACCIÓN

Casos de uso reales que demuestran cómo los 7 expertos trabajan en conjunto.

---

## Caso 1: Landing Page para Clínica Dental (Nicho A - Servicios Locales)

### **Cliente**: Odontólogo busca captar pacientes de implantes dentales

### Workflow Completo

#### 1. **Architect: Planificación Estratégica**

**Input del Usuario**:
> "Necesito una web para mi clínica dental en Santo Domingo. Mi especialidad son implantes y diseño de sonrisa"

**Acción del Architect**:
```markdown
1. Lee NEXUM_CORE_RULES.md
2. Clasifica: Nicho A (Servicios Locales)
3. Identifica psicología: Confianza + Proximidad
```

**Output (LOGIC_MAP.md)**:
```
Entidades:
- Paciente (Prospecto → Lead → Cliente)
- Servicio (Implantes, Diseño de Sonrisa, Ortodoncia)
- Cita (Pendiente → Confirmada → Realizada)

Happy Path:
1. Usuario llega a landing vía Google Ads
2. Hero Section: Muestra resultados visuales (antes/después)
3. CTA: Agendar evaluación gratuita
4. Formulario: Nombre + WhatsApp (máx 2 campos)
5. Confirmación automática → WhatsApp del doctor
```

**Output (PLAN.md)**:
```
Estrategia Psicológica:
- Prueba Social INMEDIATA (logos, testimonios)
- Dolor: "¿Inseguro con tu sonrisa?"
- Solución: "Implantes de titanio alemán, garantía 10 años"

Stack Técnico:
- Frontend: React + Vite + Tailwind v4
- Formulario: Google Forms embebido → n8n → WhatsApp
- Deploy: Vercel (SSL automático)
- SEO Local: Rich Snippets, Google My Business

Automatizaciones:
- Chatbot base (respuestas FAQ)
- Email de seguimiento (D+1, D+3, D+7)
```

---

#### 2. **Designer: Creación de Interfaz**

**Input**: Recibe `PLAN.md` del Architect

**Acción**:
```
1. Aplica estructura: Hero → Prueba Social → Dolor → Solución → Beneficios → CTA Final
2. Copywriting Anti-Hype:
   - ❌ "¡Los mejores implantes del país!"
   - ✅ "Implantes de titanio con garantía respaldada por 500+ pacientes"
3. Vision Protocol (referencia visual proporcionada por cliente):
   - Extrae: Layout de 3 columnas, Azul + Blanco, Tipografía sans-serif moderna
   - Adapta: Mantiene profesionalismo, agrega glassmorphism para premium
```

**Output (Componentes React)**:
```jsx
// Hero.jsx
export default function Hero() {
  return (
    <section className="relative h-screen bg-gradient-to-br from-blue-900 to-blue-600">
      <div className="absolute inset-0 bg-[url('/dental-bg.jpg')] opacity-20"></div>
      <div className="relative z-10 flex flex-col items-center justify-center h-full">
        <h1 className="text-5xl font-bold text-white">
          Recupera tu confianza con una sonrisa perfecta
        </h1>
        <p className="text-xl text-white/90 mt-4">
          Evaluación gratuita - Resultados garantizados
        </p>
        <button className="mt-8 px-12 py-4 bg-white text-blue-900 font-semibold 
                         rounded-full hover:scale-105 transition">
          Agendar Evaluación
        </button>
      </div>
    </section>
  );
}
```

---

#### 3. **Ops: Despliegue y Automatización**

**Acción**:
```bash
# 1. Verifica stack (Auto-sanación si es necesario)
cat package.json | grep @tailwindcss/vite # ✅ Correcto

# 2. Genera workflow n8n (Automatización de leads)
```

**Output (n8n JSON Workflow)**:
```json
{
  "nodes": [
    {
      "name": "Google Forms Trigger",
      "type": "n8n-nodes-base.googleFormsTrigger",
      "parameters": { "formId": "..." }
    },
    {
      "name": "Send WhatsApp",
      "type": "n8n-nodes-base.whatsapp",
      "parameters": {
        "to": "{{$node['Google Forms Trigger'].json.whatsapp}}",
        "message": "Hola {{$node['Google Forms Trigger'].json.nombre}}, recibimos tu solicitud..."
      }
    }
  ]
}
```

**Deploy en Vercel**:
```bash
vercel --prod
# URL: https://clinica-dental-dr-smith.vercel.app
```

---

#### 4. **Visual QA: Auditoría de Diseño**

**Acción**:
```
1. Ejecuta checklist de 6 categorías
2. Mide contraste: Azul #1E3A8A sobre blanco = 8.2:1 ✅
3. Valida animaciones: 300ms cubic-bezier ✅
4. Lighthouse: Performance 94 ✅
```

**Output (Reporte Visual QA)**:
```markdown
## ✅ Aprobado

Contraste: 8.2:1 (Excede WCAG AA)
Animaciones: Smooth, 300ms
Tipografía: Inter con font-display:swap
Lighthouse Performance: 94/100

## ⚠️ Mejoras Menores
- Agrega lazy loading a imágenes de testimonios (+5 puntos Lighthouse)
```

---

#### 5. **Solid Enforcer: Auditoría de Seguridad**

**Acción**:
```bash
npm audit --audit-level=high
# 0 vulnerabilities found ✅

# Verifica formulario
grep "sanitize" src/components/ContactForm.jsx
# ✅ Input sanitizado antes de enviar
```

**Output**:
```markdown
## ✅ Seguridad Aprobada

- [x] Formulario sanitiza inputs (XSS Prevention)
- [x] RLS configurado en base de datos
- [x] SSL activo (Vercel automático)
- [x] Headers de seguridad: X-Frame-Options, CSP
```

---

#### 6. **Brain Manager: Memoria del Proyecto**

**Acción**:
```
1. Crea Notebook "Clínica Dr. Smith"
2. Sube documentos:
   - Cluster A: PLAN.md (objetivos de negocio)
   - Cluster B: Paleta de colores (#1E3A8A, #FFFFFF)
   - Cluster C: Stack (React, Vite, Vercel)
3. Genera SESSION_LOG_2026-02-01.md
```

**Output (Memoria del Sistema)**:
```markdown
# SESSION LOG - 2026-02-01

## Decisiones Técnicas:
- Stack: React + Vite + Tailwind v4
- Deploy: Vercel (DR: clinica-dental-dr-smith.vercel.app)
- Automatización: n8n (Google Forms → WhatsApp)

## Deuda Técnica:
- Optimizar lazy loading de imágenes (Visual QA recomendación)
- Implementar analytics (GTM pendiente)
```

---

### **Resultado Final**

- ✅ Landing Page desplegada en 2 horas
- ✅ Performance 94/100 en Lighthouse
- ✅ Formulario conectado a WhatsApp
- ✅ Memoria del proyecto guardada para futuras actualizaciones

---

## Caso 2: E-commerce de Ropa Urbana (Nicho B)

### Workflow Simplificado

**1. Architect**:
- Clasifica: Nicho B (E-commerce)
- Psicología: Urgencia + Escasez
- Stack: Next.js + Stripe + Shopify API

**2. Designer**:
- Hero: Video loop de modelo usando la ropa
- Countdown: "Envío gratis solo hoy"
- Carrito flotante con reminder de items

**3. Ops**:
- Automatización: Carrito abandonado → Email recovery (Klaviyo)
- Deploy: Vercel Edge Functions (latencia <50ms)

**4. Visual QA**:
- Valida que CTAs tengan contraste 7:1 mínimo
- Animaciones de "Add to Cart" <200ms

**5. Solid Enforcer**:
- Audita integración de Stripe (PCI compliance)
- Verifica sanitización de reviews de usuarios

**6. Brain Manager**:
- Sube catálogo de productos al Notebook
- Queries futuras: "¿Qué productos tienen descuento activo?"

---

## Caso 3: Software B2B - CRM para Abogados (Nicho C)

### Workflow Avanzado

**1. Architect**:
- Clasifica: Nicho C (B2B/SaaS)
- Psicología: Autoridad + ROI + Mitigación de Riesgo
- LOGIC_MAP: Flujo complejo con roles (Admin, Lawyer, Client)

**2. Designer**:
- No es landing simple, es WebApp completa
- Dashboards con data viz (Chart.js)
- Copywriting: Casos de éxito, ROI calculado

**3. Ops**:
- Stack: Next.js + Supabase + Auth (JWT + RLS)
- CI/CD: GitHub Actions (tests automáticos antes de merge)
- Monitoreo: Sentry para logs de errores

**4. Solid Enforcer** (CRÍTICO):
- Audita RLS policies (cada abogado solo ve sus casos)
- Valida que passwords usen bcrypt
- Verifica expiración de JWT (15min max)

**5. Visual QA**:
- Valida accesibilidad (WCAG AAA para govt compliance)
- Verifica que tablas de datos sean responsive

**6. Brain Manager**:
- Sube documentación de API al Notebook
- Queries: "¿Cómo se implementó la autenticación?"

---

## Caso 4: Creación de Nueva Skill (Meta-Workflow)

### **Cliente**: "Necesito una skill para optimizar imágenes WebP automáticamente"

**Skill Creator en acción**:

```markdown
# Paso 1: Definir Necesidad
Problema: Proyectos e-commerce suben imágenes JPEG pesadas (1-3MB)
Solución: Skill que convierte, comprime y genera responsive breakpoints

# Paso 2: Crear Estructura
.nexum/skills/nexum-image-optimizer/
└── SKILL.md
└── scripts/
    └── optimize.js

# Paso 3: Generar SKILL.md
```

**Output (nexum-image-optimizer/SKILL.md)**:
````markdown
---
name: nexum-image-optimizer
description: Optimización automática de imágenes a WebP con breakpoints responsive.
version: 1.0.PRO
created: 2026-02-01
---

# Identidad
Eres el **Optimizador de Activos Visuales de NexumAI**.

# Protocolo
1. Detecta imágenes en `/public` o `/assets`
2. Convierte a WebP con calidad 85%
3. Genera breakpoints: 320w, 640w, 1024w, 1920w
4. Actualiza imports en componentes React
5. Agrega lazy loading con Intersection Observer

# Comando
```bash
node .nexum/skills/nexum-image-optimizer/scripts/optimize.js
```

# Restricción
No optimizar imágenes de `node_modules/` o `.git/`
````

**Validación Nexum**:
- ✅ Coherente con principio de Performance (CORE_RULES.md Sección 6)
- ✅ Usa "Blindaje Técnico" (no modifica archivos sin backup)

---

## Lecciones Aprendidas

### Flujo Ideal
1. **Architect** siempre primero (sin PLAN.md, no avanzar)
2. **Designer** recibe PLAN.md, no trabaja sin contexto
3. **Ops** despliega solo después de Visual QA
4. **Brain Manager** documenta DESPUÉS de completar sesión

### Anti-Patrones

❌ **Saltarse Architect**:
- Resultado: Código sin dirección, refactorización masiva después

❌ **Designer sin Visual QA**:
- Resultado: Cliente rechaza por "falta de impacto visual"

❌ **Deploy sin Solid Enforcer**:
- Resultado: Vulnerabilidad descubierta en producción

---

## Automatización de Workflows

Crear aliases en tu cliente de IA:

```bash
# .bashrc o equivalente
alias nexum-landing="Architect planifica landing, Designer crea UI, Visual QA valida"
alias nexum-deploy="Ops configura CI/CD, Solid Enforcer audita, Brain Manager documenta"
```

O usar memoria del cliente de IA:
```
"Cuando digo 'Nexum Full Stack', ejecuta: Architect → Designer → Ops → Solid Enforcer → Visual QA → Brain Manager en ese orden"
```

---

**Versión de Ejemplos**: 2.1  
**Última Actualización**: 2026-02-01  
**Casos Cubiertos**: Landing Page, E-commerce, B2B SaaS, Meta-Skills
