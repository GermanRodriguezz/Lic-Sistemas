#!/bin/bash


if [ $# -ne 1 ]; then
    echo "debe ingresar exactamente un directorio como parametro"
    exit 1
fi 

directorio=$1
cantR=0
cantW=0
if [ -d "$directorio" ]; then   # si el directorio existe
    for arch in "$directorio"/*; do # recorro los datos internos del directorio
        if [ -f "$arch" ]    #si existe el arch y es regular
            if [ -r "$arch" ]; then
                ((cantR++))     # tiene permiso de read, cuento
            fi
            if [ -w "$arch" ]; then    # tiene permiso de escritura, cuento
            ((cantW++))
            fi
        fi
    done
else
    echo "codigo de error 4"
    exit 4
fi

echo "los archivos con permisos de lectura son : $cantR"
echo "los archivos con permisos de escritura son : $cantW"

exit 0