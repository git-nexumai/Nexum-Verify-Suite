# PROTOCOLO DE VERIFICACIÓN DE SALUD (NEXUM HEALTH CHECK)

Este documento define el **checklist obligatorio** que el Motor Autónomo debe ejecutar al inicio de cada sesión para garantizar operatividad al 100%.

## Verificación Nivel 1: Arquitectura Base
- [ ] **Directorio `.nexum/` existe** en el proyecto actual.
- [ ] **NEXUM_CORE_RULES.md** es legible y contiene las 6 secciones principales.
- [ ] **7 Skills Senior** están instaladas: `nexum-architect`, `nexum-designer`, `nexum-ops`, `nexum-solid-enforcer`, `nexum-skill-creator`, `nexum-visual-qa`, `nexum-brain-manager`.

## Verificación Nivel 2: Conectividad MCP
- [ ] **NotebookLM MCP**: Verificar estado con `mcp_notebooklm_notebook_list`. Si falla, solicitar autenticación (`notebooklm-mcp-auth`).
- [ ] **GitHub MCP** (Opcional): Si está configurado, validar que Docker esté corriendo.

## Verificación Nivel 3: Dependencias de Stack
*Solo si el proyecto es Frontend con Vite:*
- [ ] **`@tailwindcss/vite`** está en `package.json`.
- [ ] **`vite.config.ts`** incluye el plugin `tailwindcss()`.
- [ ] **CSS maestro** usa sintaxis `@import "tailwindcss";`.

## Acción en Caso de Fallo
Si alguna verificación falla:
1. **Notificar al usuario** con el detalle específico del fallo.
2. **Ejecutar auto-corrección** si es posible (ej. instalar dependencias faltantes).
3. **Registrar el incidente** en `INCIDENT_REPORTS/` si es recurrente.

## Frecuencia
- **Obligatorio:** Al inicio de cada nueva sesión de chat.
- **Recomendado:** Después de ejecutar `/setup` o sincronizar proyectos.
