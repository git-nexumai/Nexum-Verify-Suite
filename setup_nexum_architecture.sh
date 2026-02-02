#!/bin/bash
# NEXUM AI: ARCHITECTURE SETUP SCRIPT v2.1 PRO (Unix)
# "Resultados increíbles, errores mínimos, velocidad máxima"

echo -e "\033[0;36m🚀 Iniciando Instalación de Arquitectura Nexum AI PRO...\033[0m"

# 1. Verificar Estructura Base
if [ -d ".nexum" ]; then
    echo -e "\033[0;32m✅ Carpeta .nexum detectada.\033[0m"
else
    echo -e "\033[0;31m❌ Error: No se encuentra la carpeta .nexum.\033[0m"
    exit 1
fi

# 2. Sincronizar Reglas de Sistema (.cursorrules)
echo -e "\033[0;33m📂 Sincronizando Reglas de Sistema (.cursorrules)...\033[0m"
if [ -f ".nexum/.cursorrules" ]; then
    cp ".nexum/.cursorrules" "./.cursorrules"
    echo -e "\033[0;32m✅ .cursorrules actualizado en la raíz del proyecto.\033[0m"
else
    echo -e "\033[0;33m⚠️ Advertencia: No se encontró .nexum/.cursorrules.\033[0m"
fi

# 3. Verificar Skills Senior
skills_count=$(ls -1 .nexum/skills | wc -l)
echo -e "\033[0;36m🛠️ Cargando $skills_count Skills Senior...\033[0m"

# 4. Verificación de Salud
if [ -f ".nexum/docs/HEALTH_CHECK.md" ]; then
    echo -e "\033[0;32m✅ Protocolo HEALTH_CHECK cargado.\033[0m"
fi

# 5. Verificación de NotebookLM
if command -v notebooklm-mcp &> /dev/null; then
    echo -e "\033[0;32m✅ NotebookLM MCP detectado globalmente.\033[0m"
else
    echo -e "\033[0;33m⚠️ Nota: notebooklm-mcp no detectado en el PATH.\033[0m"
fi

echo -e "\n\033[0;36m========================================\033[0m"
echo -e "\033[0;32m🎯 CEREBRO NEXUM ACTIVADO EXITOSAMENTE\033[0m"
echo -e "\033[0;36m========================================\033[0m"
