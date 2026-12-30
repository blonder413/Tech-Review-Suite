# Tech-Review-Suite

Banco de exámenes técnicos de **code review** y detección de _code smells_.  
Cada examen es un proyecto pequeño y **funcional** que contiene problemas intencionales (variables sin usar, imports muertos, condicionales anidados, métodos no utilizados, alta complejidad cognitiva, entre otros) para evaluar el criterio técnico del candidato sin depender únicamente de escribir código desde cero.

## Stacks y niveles

Cada stack cuenta con 3 niveles de dificultad: **básico**, **intermedio** y **avanzado**.

- **Laravel** (PHP) — `exams/laravel/`
- **NestJS** (TypeScript) — `exams/nestjs/`
- **React** (TypeScript/JavaScript) — `exams/react/`
- **FastAPI** (Python) — `exams/python/`

## Estructura del repositorio

- `exams/<stack>/<nivel>/`: Proyecto base funcional que se entrega al candidato.
- `answer-keys/<stack>/<nivel>.findings.yml`: Lista privada de hallazgos ocultos, ubicación exacta y puntaje asignado a cada uno.
- `scoring/levels.yml`: Reglas y porcentajes para clasificar el resultado en _básico_, _intermedio_ o _avanzado_.
- `docs/`: Instrucciones para candidatos y guía de corrección para evaluadores.

> **Importante:** Nunca compartas la carpeta `answer-keys/` ni `scoring/` con el candidato. Para cada prueba, entrega únicamente una copia o repositorio separado del directorio `exams/<stack>/<nivel>/` correspondiente.

## Cómo funciona la evaluación

1. **Preparar el examen:** Elige el stack y nivel en `exams/<stack>/<nivel>/` y compártelo con el candidato junto con las instrucciones de `docs/candidate-instructions.md`.
2. **Revisión:** El candidato analiza el proyecto (el código funciona, no requiere arreglar bugs críticos) y entrega un reporte indicando qué problemas o mejoras encontró, o realiza los cambios en una rama aparte.
3. **Calificación:** El evaluador contrasta el reporte contra `answer-keys/<stack>/<nivel>.findings.yml` y suma los puntos obtenidos:
    - Ejemplo: import sin usar (`1 pt`), variable declarada sin usar (`1 pt`), `if` anidados fusionables (`2 pts`), método muerto en clase (`2 pts`).
4. **Asignación de nivel:** Con el porcentaje obtenido frente al `max_points` del examen, se consulta `scoring/levels.yml` para determinar el nivel final.

## Convención de `*.findings.yml`

Cada solucionario sigue una estructura uniforme:

```yaml
exam: laravel-tasks-basico
max_points: 10

findings:
    - id: F-01
      category: unused_import
      file: app/Services/TaskService.php
      line: 6
      points: 1
      description: "Import no utilizado."
```
