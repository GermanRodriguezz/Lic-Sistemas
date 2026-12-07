#!/bin/bash
chmod +x ejer25.sh
parametros=($@) #aca me guardo en un arreglo los parametros

if [ $# -eq 0 ]; then  
    echo "no se recibieron parametros"
    exit 1
fi

inexistentes=0
for (i=0; i < $#parametros[@]; i++); do
    if [$((i % 2)) - eq 0 ]; then
        ruta="${parametros[i]}"

        if [ -d "$ruta"]; then
            echo "es un directorio"
        elif [ -f "$ruta" ]; then
            echo "es un archivo"
        else 
            ((inexistentes++))
        fi
    fi
done

echo "la cantidad de archivos o directorios son : ${inexistentes}"
exit 0
