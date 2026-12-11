#!/bin/bash 

# Respaldo semanal del servidor COM10 - Grupo NN 

 

ORIGEN="/srv/datos" 

DESTINO=" Destino: /srv/respaldos" 

FECHA=$(date +%Y%m%d_%H%M%S) 

COPIA="$DESTINO/respaldo-$FECHA.tar.gz" 

TEMP="$COPIA.tmp" 

 

# Verificar que el volumen esté montado 

if ! mountpoint -q "$DESTINO"; then 

    echo "Error: volumen de respaldo no montado" 

    exit 1 

fi 

 

# Verificar espacio disponible (limite de ocupacion 80%) 

USO=$(df -P "$DESTINO" | awk 'NR==2 {gsub("%","",$5); print $5}') 

 

if [ "$USO" -ge 80 ]; then 

    echo "Error: ocupacion del volumen igual o superior al 80%" 

    exit 1 

fi 

 

# Crear copia completa comprimida 

tar --acls --xattrs --numeric-owner \ 

    -czpf "$TEMP" -C / srv/datos 

 

if [ $? -ne 0 ]; then 

    echo "Error al crear el respaldo" 

    rm -f "$TEMP" 

    exit 1 

fi 

 

# Finalizar archivo de respaldo 

mv "$TEMP" "$COPIA" 

 

# Conservar solamente las ultimas 4 copias 

ls -1t "$DESTINO"/respaldo-*.tar.gz 2>/dev/null \ 

    | tail -n +5 \ 

    | xargs -r rm -- 

 

echo "Respaldo completado: $COPIA" 
