#!/bin/bash
# =================================================================
# NOMBRE DEL SCRIPT: check_intruders.sh
# DESCRIPCIÓN: Analiza el log de autenticación para identificar
#              intentos fallidos de inicio de sesión.
# REQUISITOS: Requiere permisos de root o sudo para leer /var/log/auth.log
# =================================================================

# 1. Configuración de variables
LOG="/var/log/auth.log"       # Ruta del archivo de registros del sistema
OUTPUT="alertas.txt"          # Archivo donde se guardará el informe
DATE=$(date)                  # Fecha y hora de ejecución

# 2. Creación del encabezado del reporte
# El símbolo '>' crea el archivo de cero o lo sobrescribe si ya existe.
echo "Informe de Intrusiones – $DATE" > $OUTPUT
echo "---------------------------------------" >> $OUTPUT

# 3. Extracción de datos
# Buscamos todas las líneas que contienen "Failed password"
ATTEMPTS=$(grep "Failed password" $LOG)

# Contamos cuántas líneas (intentos) se encontraron
# Si ATTEMPTS está vacío, COUNT será 0
COUNT=$(echo "$ATTEMPTS" | grep -c "Failed password")

# 4. Escritura de resultados en el archivo de salida
# El símbolo '>>' añade contenido al final del archivo sin borrar lo anterior.
echo "Total intentos fallidos: $COUNT" >> $OUTPUT
echo "" >> $OUTPUT
echo "Detalles:" >> $OUTPUT
echo "$ATTEMPTS" >> $OUTPUT

# 5. Notificación en terminal
echo "Reporte generado con éxito en: $OUTPUT"