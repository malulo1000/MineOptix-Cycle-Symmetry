# MineOptix: Análisis de Simetría y Optimización de Ciclos de Carguío

![Versión](https://img.shields.io/badge/Versi%C3%B3n-1.0.0-blue)
![Python](https://img.shields.io/badge/Python-3.10%2B-green)
![Hackathon](https://img.shields.io/badge/Jebi--Hackathon-2026-orange)

## 📋 Resumen Ejecutivo

Este proyecto presenta una solución de **Analítica Avanzada y Procesamiento de Señales** para la optimización de la productividad en operaciones mineras de tajo abierto. Mediante el análisis de telemetría inercial (IMU), el sistema detecta ineficiencias invisibles en los ciclos de carguío de palas frontales, traduciendo milisegundos de varianza técnica en toneladas métricas de impacto operativo.

### El Hallazgo Principal
* **Asimetría Detectada:** El Flanco Derecho es **1.79s más lento** por ciclo que el Flanco Izquierdo.
* **Impacto Mensual:** Pérdida de **114,000 toneladas** de mineral.
* **Oportunidad:** Recuperación de capacidad mediante estandarización de parqueo (**CAPEX Cero**).

---

## 🛠️ Metodología Técnica

La solución implementa un pipeline de datos robusto diseñado para entornos de alta vibración:

1.  **Ingesta de Telemetría:** Procesamiento de datos crudos en formato `.npy` (nanosegundos Epoch).
2.  **Filtrado Digital:** Aplicación de un filtro de **Media Móvil** para mitigar el ruido mecánico y las vibraciones del motor de combustión de la pala.
3.  **Segmentación de Ciclos:** Algoritmo de detección de picos en la señal de **Yaw (Velocidad Angular)** para aislar y comparar estadísticamente los giros a la izquierda vs. derecha.
4.  **Modelo de Negocio:** Transformación de la varianza temporal en KPIs de tonelaje y despacho de camiones.

---

## 📊 Resultados e Impacto

Basado en una configuración de **6 pases por camión** y una operación continua de 500 ciclos diarios:

| Métrica | Impacto Diario | Impacto Mensual (30 días) |
| :--- | :--- | :--- |
| **Tiempo Muerto** | 0.25 Horas | 7.5 Horas |
| **Camiones Perdidos** | 6 Camiones | 180 Camiones |
| **Tonelaje No Movido** | 3,800 Toneladas | **114,000 Toneladas** |

---

## 🚀 Instalación y Ejecución

El proyecto está diseñado para ser evaluado de forma automática mediante el punto de entrada estándar:

1.  Clonar el repositorio.
2.  Asegurar que los datos de entrada estén en `./inputs/imu_data.npy`.
3.  Ejecutar el script de automatización:

```bash
bash run.sh