#!/bin/bash

# Asegurar la estructura de directorios
mkdir -p inputs
mkdir -p outputs

# Instalar y forzar actualizacion de dependencias (Solucion compatibilidad NumPy/CV2)
echo "Instalando y verificando compatibilidad de dependencias..."
python -m pip install --upgrade -r requirements.txt

# Ejecutar el analisis principal
echo "Iniciando procesamiento de datos IMU y Vision Computacional..."
python src/main.py

echo "Proceso finalizado. Revisa la carpeta ./outputs/"