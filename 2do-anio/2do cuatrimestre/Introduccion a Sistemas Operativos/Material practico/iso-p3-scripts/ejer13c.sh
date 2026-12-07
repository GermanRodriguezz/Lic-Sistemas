#!/bin/bash

chmod +x ejer13c.sh

if [ $# -ne 1 ]; then 
    echo "No se recibio UN nombre de archivo"
    exit 1
fi

arch=$1

if [ -e "$arch" ]; then # si existe
    #existe el archivo
    echo "El archivo existe"
    if [ -d "$arch" ]; then # existe y es un directorio
        echo "es un directorio"
    elif [ -f "$arch" ]; then    # existe es un archivo random
        echo "es un archivo"
    fi
else 
    mkdir "$arch"
    echo "no existia. Se creo el directorio '$arch'"
fi

exit 0
