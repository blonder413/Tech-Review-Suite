#!/usr/bin/env bash
set -euo pipefail

PROJECT="code-smell-dojo"
STACKS=("laravel" "nestjs" "react" "python")
LEVELS=("basico" "intermedio" "avanzado")

echo "Creando estructura de $PROJECT..."

mkdir -p "$PROJECT/scoring" "$PROJECT/docs"

for stack in "${STACKS[@]}"; do
  for level in "${LEVELS[@]}"; do
    mkdir -p "$PROJECT/exams/$stack/$level"
    mkdir -p "$PROJECT/answer-keys/$stack"

    # Crear archivo .gitkeep en las carpetas de examen para mantenerlas en Git
    touch "$PROJECT/exams/$stack/$level/.gitkeep"

    # Plantilla de solucionario por stack y nivel
    cat > "$PROJECT/answer-keys/$stack/$level.findings.yml" <<EOF
exam: ${stack}-${level}
max_points: 0

findings:
  # - id: F-01
  #   category: unused_import
  #   file: ruta/al/archivo
  #   line: 1
  #   points: 1
  #   description: "Import no utilizado."
EOF
  done
done

# Archivo de niveles
cat > "$PROJECT/scoring/levels.yml" <<'EOF'
thresholds_percent:
  basico: [0, 49]
  intermedio: [50, 79]
  avanzado: [80, 100]
EOF

# .gitignore básico
cat > "$PROJECT/.gitignore" <<'EOF'
.DS_Store
.env
vendor/
node_modules/
__pycache__/
.venv/
EOF

# README.md inicial
cat > "$PROJECT/README.md" <<'EOF'
# code-smell-dojo

Banco de exámenes técnicos de **code review** y detección de *code smells*.
Cada examen es un proyecto pequeño y **funcional** que contiene problemas intencionales (variables sin usar, imports muertos, condicionales anidados, métodos no utilizados, alta complejidad cognitiva, entre otros).

## Stacks y niveles

- **Laravel** (PHP) — `exams/laravel/`
- **NestJS** (TypeScript) — `exams/nestjs/`
- **React** (TypeScript/JavaScript) — `exams/react/`
- **Python** — `exams/python/`

Cada stack tiene 3 niveles: `basico`, `intermedio` y `avanzado`.

## Estructura

- `exams/<stack>/<nivel>/`: Proyecto funcional que se entrega al candidato.
- `answer-keys/<stack>/<nivel>.findings.yml`: Lista privada de hallazgos y puntos.
- `scoring/levels.yml`: Umbrales de porcentaje para asignar nivel.
- `docs/`: Instrucciones para candidatos y guía de revisión.

> **Importante:** Nunca compartas `answer-keys/` ni `scoring/` con el candidato.
EOF

# Plantillas de documentación
cat > "$PROJECT/docs/candidate-instructions.md" <<'EOF'
# Instrucciones del Examen

El proyecto que recibes **funciona correctamente**. Tu objetivo es realizar una revisión de código (*code review*) e identificar:

- Errores potenciales o malas prácticas.
- Código innecesario o no utilizado (imports, variables, métodos).
- Oportunidades de simplificación o mejora de legibilidad.

Entrega un listado indicando **archivo**, **línea aproximada**, **problema encontrado** y **propuesta de mejora**.
EOF

cat > "$PROJECT/docs/reviewer-guide.md" <<'EOF'
# Guía para Evaluadores

1. Contrasta el reporte del candidato con `answer-keys/<stack>/<nivel>.findings.yml`.
2. Suma los `points` de cada hallazgo detectado correctamente.
3. Calcula el porcentaje: `(puntos_obtenidos / max_points) * 100`.
4. Asigna el nivel según `scoring/levels.yml`.
5. Si el candidato encuentra una mejora válida no listada, anótala como observación adicional sin alterar `max_points`.
EOF

echo "Listo. Estructura creada en ./$PROJECT"