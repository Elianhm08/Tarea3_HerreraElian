# Tarea 3 — Herramientas de Ciencia de Datos I

**Universidad de Costa Rica — CA-0204, II Ciclo 2026**

**Estudiante:** Elián Herrera  
**Carné:** C4G042

## Descripción

Proyecto individual desarrollado en R, Quarto y Excel, utilizando Git para el control de versiones.

Se desarrollan tres ejercicios:

1. **Alertas por ventana móvil:** identificación de días con cantidades anormales de transacciones.
2. **Ley de Benford:** análisis de los primeros dígitos de los montos por cantón y canal.
3. **Valor acumulado:** cálculo del valor futuro de depósitos mensuales mediante una tasa efectiva anual.

Los resultados se calculan mediante funciones de R y fórmulas parametrizadas de Excel.

## Estructura del proyecto

- `base/`: repositorio original del docente.
- `cod/`: scripts y funciones de R.
- `data/`: bases de datos generadas.
- `config/`: parámetros personalizados.
- `excel/`: libro de Excel de la tarea.
- `info/figuras/`: gráficos generados con ggplot2.
- `Tarea3_HerreraElian.qmd`: código fuente del reporte.
- `Tarea3_HerreraElian.html`: reporte final.

## Reproducción

1. Clonar la base del docente en `base/`:

   `git clone https://github.com/PotoyJuarez/CA0204-Tarea3-base.git base`

2. Ejecutar `cod/01_datos.R` para generar los datos personalizados.
3. Ejecutar el reporte `Tarea3_HerreraElian.qmd` utilizando Quarto.
4. Abrir el libro de Excel y actualizar las consultas de Power Query para obtener las tablas agrupadas y recalcular las fórmulas.

Los datos originales se excluyen del repositorio para evitar almacenar archivos de gran tamaño.

## Resultados

El reporte HTML y la hoja `Respuestas` del libro de Excel contienen los diez resultados solicitados en la tarea.
