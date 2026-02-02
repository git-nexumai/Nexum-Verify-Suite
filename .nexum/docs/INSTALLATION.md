# GUÍA DE INSTALACIÓN NEXUM AI v2.1 PRO

Instrucciones detalladas para desplegar el Cerebro Autónomo en nuevos proyectos.

---

## Requisitos Previos

### 1. NotebookLM MCP Server (Obligatorio)

El sistema NexumAI requiere NotebookLM como sistema de memoria persistente.

**Instalación**:
```bash
npm install -g notebooklm-mcp
```

**Autenticación**:
```bash
notebooklm-mcp-auth
```

Este comando:
- Abre Chrome con tu cuenta de Google
- Extrae cookies y tokens CSRF
- Guarda credenciales en `~/.notebooklm-mcp/auth.json`

**Registro en Cliente de IA**:

Para **Gemini CLI**:
```bash
gemini mcp add notebooklm notebooklm-mcp
```

Para **Claude Desktop** (settings.json):
```json
{
  "mcpServers": {
    "notebooklm-mcp": {
      "command": "notebooklm-mcp"
    }
  }
}
```

**Verificación**:
```bash
# Desde tu cliente de IA, ejecuta:
"Lista mis notebooks de NotebookLM"
```
Deberías ver tus notebooks existentes.

---

## Método de Instalación

Elige según la estructura de tu proyecto:

### Opción A: Proyecto Nuevo (Clonación Directa)

```bash
cd /ruta/a/tu/proyecto
git clone https://github.com/git-nexumai/Skills-NexumAI.git .nexum
```

### Opción B: Proyecto Existente con Git (Submódulo)

**Ventajas**:
- Actualizaciones automáticas del sistema NexumAI
- Sin conflictos con tu repositorio principal

```bash
cd /ruta/a/tu/proyecto
git submodule add https://github.com/git-nexumai/Skills-NexumAI.git .nexum
git submodule update --init --recursive
```

**Actualizar submódulo**:
```bash
cd .nexum
git pull origin main
cd ..
git add .nexum
git commit -m "Actualizar Nexum AI Brain"
```

### Opción C: Proyecto Sin Control de Versiones

```bash
# Descarga ZIP y extrae
curl -L https://github.com/git-nexumai/Skills-NexumAI/archive/refs/heads/main.zip -o nexum.zip
unzip nexum.zip
mv Skills-NexumAI-main .nexum
rm nexum.zip
```

---

## Configuración del Proyecto

### 1. Copiar Reglas de Inicialización

```bash
cp .nexum/.cursorrules .cursorrules
```

Este archivo contiene:
- Protocolo de arranque (verificación de `.nexum/`)
- Activación obligatoria de CORE_RULES.md
- Validación de HEALTH_CHECK

### 2. Ignorar Archivos Sensibles

Asegúrate de que tu `.gitignore` incluya:
```gitignore
# Tokens de NotebookLM (si los guardas localmente)
.notebooklm-mcp/

# Variables de entorno
.env
.env.local
.env.production

# Logs de sesión (si generas localmente)
.nexum/docs/SESSION_LOG_*.md
```

---

## Verificación de Salud

Ejecuta el protocolo HEALTH_CHECK al iniciar sesión:

### Nivel 1: Arquitectura Base

```bash
# Verificar estructura
ls .nexum/docs/NEXUM_CORE_RULES.md
ls .nexum/skills/nexum-architect/
ls .nexum/skills/nexum-designer/
ls .nexum/skills/nexum-ops/
ls .nexum/skills/nexum-solid-enforcer/
ls .nexum/skills/nexum-visual-qa/
ls .nexum/skills/nexum-brain-manager/
ls .nexum/skills/nexum-skill-creator/
```

**Resultado esperado**: Todos los archivos existen.

### Nivel 2: Conectividad MCP

Desde tu cliente de IA:
```
"Lista mis notebooks de NotebookLM"
```

**Resultado esperado**: Lista de notebooks activos (o "0 notebooks" si es primera vez).

**Si falla con "Authentication expired"**:
```bash
notebooklm-mcp-auth
# Luego desde el cliente de IA:
"Refresh NotebookLM auth"
```

### Nivel 3: Dependencias de Stack (Solo para Frontend)

Si tu proyecto usa Vite + Tailwind:
```bash
# Verificar package.json
cat package.json | grep "@tailwindcss/vite"
cat package.json | grep "tailwindcss"

# Verificar vite.config.ts
cat vite.config.ts | grep "tailwindcss()"

# Verificar CSS maestro
cat src/index.css | grep "@import \"tailwindcss\""
```

**Si algo falla**, el skill `nexum-ops` ejecutará **auto-sanación** al detectar el proyecto.

---

## Primer Uso

### 1. Inicializar Notebook del Proyecto

Desde tu cliente de IA:
```
"Brain Manager, crea un Notebook para este proyecto llamado '[Nombre del Proyecto]'"
```

### 2. Ingestar Contexto Inicial

```
"Brain Manager, sube estos documentos al Notebook:
- Cluster A (Negocio): Objetivos del proyecto, KPIs
- Cluster B (Marca): Guía de estilo, paleta de colores
- Cluster C (Tech): Stack tecnológico, arquitectura
"
```

### 3. Planificar con Architect

```
"Architect, planifica este proyecto: [Descripción del cliente]"
```

El Architect generará:
- `LOGIC_MAP.md`: Flujo lógico funcional
- `PLAN.md`: Estrategia técnica y psicológica

---

## Personalización

### Agregar Nuevas Skills

Usa `nexum-skill-creator`:
```
"Skill Creator, crea una skill para NexumAI especializada en 
optimización de imágenes WebP para e-commerce con lazy loading automático"
```

### Modificar CORE_RULES

Si tu industria requiere reglas específicas:
1. Edita `.nexum/docs/NEXUM_CORE_RULES.md`
2. Agrega sección `## 7. REGLAS PERSONALIZADAS`
3. Documenta cambios en `.nexum/docs/INCIDENT_REPORT_CUSTOM.md`

### Integrar con CI/CD

**GitHub Actions** (ejemplo):
```yaml
name: Nexum QA
on: [push, pull_request]

jobs:
  audit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
        with:
          submodules: true  # Si usas submódulo
          
      - name: Install dependencies
        run: npm install
        
      - name: Solid Enforcer Audit
        run: |
          npm audit --audit-level=high
          npm run lint
          npm test -- --coverage
          
      - name: Visual QA
        run: |
          npm run build
          npx lighthouse http://localhost:3000 --output=json --quiet
```

---

## Solución de Problemas

### Error: "Arquitectura no detectada"

**Causa**: El directorio `.nexum/` no existe o está vacío.

**Solución**:
```bash
# Verifica ubicación
pwd
ls -la | grep nexum

# Si no existe, ejecuta instalación
git clone https://github.com/git-nexumai/Skills-NexumAI.git .nexum
```

### Error: "NotebookLM authentication expired"

**Causa**: Tokens caducados o sesión de Google cerrada.

**Solución**:
```bash
notebooklm-mcp-auth
```
Luego reinicia tu cliente de IA.

### Error: "Estilos CSS no cargan (pantalla negra)"

**Causa**: Configuración de Tailwind v4 incorrecta.

**Solución** (Auto-sanación de Ops):
```
"Ops, ejecuta auto-sanación de stack visual"
```

O manualmente:
```bash
npm install @tailwindcss/vite tailwindcss --save-dev

# Edita vite.config.ts
import tailwindcss from '@tailwindcss/vite'

export default {
  plugins: [tailwindcss()]
}

# Edita src/index.css
@import "tailwindcss";
```

### Error: "Skill [nombre] no responde"

**Causa**: Archivo SKILL.md corrupto o faltante.

**Solución**:
```bash
# Re-clonar solo esa skill
cd .nexum/skills
rm -rf nexum-[nombre]
git checkout nexum-[nombre]/
```

---

## Actualización del Sistema

### Submódulo Git

```bash
cd .nexum
git pull origin main
cd ..
git add .nexum
git commit -m "Update Nexum AI to v2.1.1"
```

### Clonación Directa

```bash
cd .nexum
git pull origin main
```

### Sin Git

```bash
# Descargar nueva versión
curl -L https://github.com/git-nexumai/Skills-NexumAI/archive/refs/heads/main.zip -o nexum-update.zip
unzip nexum-update.zip

# Backup
mv .nexum .nexum-backup

# Reemplazar
mv Skills-NexumAI-main .nexum

# Restaurar personalizaciones
cp .nexum-backup/docs/CUSTOM_RULES.md .nexum/docs/
```

---

## Desinstalación

```bash
# Remover arquitectura
rm -rf .nexum
rm .cursorrules

# Si usaste submódulo
git submodule deinit -f .nexum
git rm -f .nexum
rm -rf .git/modules/.nexum

# Desinstalar MCP Server (opcional)
npm uninstall -g notebooklm-mcp
rm -rf ~/.notebooklm-mcp
```

---

## Soporte y Recursos

- **Repositorio Oficial**: https://github.com/git-nexumai/Skills-NexumAI
- **Issues**: Reporta bugs y solicita features
- **Documentación**: [README.md](../README.md), [SKILLS_INDEX.md](../SKILLS_INDEX.md)
- **Ejemplos**: [WORKFLOW_EXAMPLES.md](WORKFLOW_EXAMPLES.md)

---

**Versión de Guía**: 2.1  
**Última Actualización**: 2026-02-01  
**Compatible con**: NexumAI Brain v2.1 PRO
