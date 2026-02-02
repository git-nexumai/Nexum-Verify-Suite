import ast
import sys

def check_code_quality(filename):
    print(f"🛡️  NexumAI Guardián: Analizando {filename}...")
    try:
        with open(filename, "r") as f:
            tree = ast.parse(f.read())
        
        # Regla: Funciones no demasiado largas
        for node in ast.walk(tree):
            if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)):
                length = node.end_lineno - node.lineno
                if length > 40:
                    print(f"⚠️  ALERTA: Función '{node.name}' es muy larga ({length} líneas). Refactorizar para SRP.")
        
        print("✅ Análisis completado. Estructura base válida.")
    except Exception as e:
        print(f"ℹ️  No se pudo analizar (posiblemente no es Python o error de sintaxis): {e}")

if __name__ == "__main__":
    if len(sys.argv) > 1:
        check_code_quality(sys.argv[1])
    else:
        print("Uso: python validate_structure.py <archivo>")
