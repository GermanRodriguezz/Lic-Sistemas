#!/bin/bash

arreglo=($(find /home -type f -name "*.doc"))

verArchivo(){
    if [ $# -ne 1 ]; then
        echo "no se recibio un parametro"
        return 1
    fi

    local arch=$1

    for elem in "${arreglo[@]}"; do
        if [ $("basename" "$elem") = "$arch" ] || [ "$elem" = "$arch" ]; then
        # basename "$elem" extrae solo "carta.doc" de "/home/carta.doc"
            cat "$elem"
            return 0
        fi
    done
    echo "archivo no encontrado"
    return 5
}

cantidadArchivos(){
    echo "la cantidad de archivos del /home que terminacion .doc son :
    ${#arreglo[@]}"
}

borrarArchivo(){
    if [ $# -ne 1 ]; then
        echo "no se recibio un parametro"
        return 1
    fi

    local arch=$1

    for elem in "${arreglo[@]}"; do
        if [ $("basename" "$elem") = "$arch" ] || [ "$elem" = "$arch" ]; then
            echo "El usuario desea eliminar el archivo?"
            read respuesta
            if [ "$respuesta" = "Si" ]; then
                unset "arreglo[$i]"
                arreglo=("{$arreglo[@]}")
                return 0
            elif
                if [ "$respuesta" = "No"]; then
                    rm "${arreglo[$i]}"
                    unset "arreglo[$i]"
                    arreglo="{$arreglo[@]}"
                    return 0
            else
                echo "opcion no valida"
                return 10
        fi
    done
    echo "Archivo no encontrado"
    return 10
}