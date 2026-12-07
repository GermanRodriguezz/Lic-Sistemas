#!/bin/bash

chmod +x ejer14a.sh

#crear un directorio para renombrar
if [ "$#" -ne 3 ]; then  
    echo "no se recibieron los 3 argumentos necesarios"
    exit 1
fi

directorio=$1
opcion=$2
cadena=$3

if [ ! -d "$directorio" ]; then
    #no es un directorio
    echo "Error : '$directorio' no es un directorio valido"
    exit 2
fi

for ruta in "$directorio"/*; do
    #iteramos sobre los archivos del directorio
    if [ -f "$ruta" ]; then
        nombre=$(basename "$ruta")
        case "opcion" in
            "-a")
            mv "$ruta" "$directorio/$nombre$cadena"
            ;;
            "-b")
            mv "$ruta" "$directorio/$cadena$nombre"
            ;;
            *)
            echo "Error : Opcion '$opcion' invalida . Use -a o -b"
            exit 3
            ;;
        esac
    fi
done

exit 0

