#!/bin/bash

if [ $# -ne 1 ]; then   
    echo "No se recibio un solo argumento"
    exit 1
fi 

reporte="reporte.txt"   #reporte donde guardare las columnas
ext=$1                  #extension que recibo por parametro
> $reporte              #creacion del reporte

#ahora necesito obtener el nombre de usuario y la cantidad de archivos
for linea in $(cat /etc/passwd); do
    #obtener usuario
    usuario=$(echo "$linea" | cut -d: -f1)
    #obtener el home
    directorio=$(echo "$linea" | cut -d: -f6)
    if [ -d "$directorio" ]; then    #si es un directorio
        #cuento los archivos con la extension recibida
        cantidad=$(find "$directorio" -type f -name "*.$ext" 2>/dev/null | wc -l)
        # el 2>/dev/null evita errores "permisos denegados"

        #guardar las columnas
        echo -e "$usuario\t$cantidad" >> $reporte
    fi
done

exit 0
        





