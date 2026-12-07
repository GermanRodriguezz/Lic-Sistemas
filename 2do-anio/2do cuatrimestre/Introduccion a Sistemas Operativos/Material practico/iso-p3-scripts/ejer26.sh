#!/bin/bash

chmod +x ejer26.sh

inicializar(){
    arreglo=()
}

agregar_elem(){
    if [ $# -ne 1 ]; then
        echo "no se recibieron parametros"
    fi
    
    arreglo+=("$1")
}

eliminar_elem(){
    local pos=$1
    if [ "$pos" -lt ${#arreglo[@]} ] && [ "$pos" -ge 0 ]; then
            unset "arreglo[$pos]"
            arreglo="${arreglo[@]}"     #compacta los indices para no dejar huecos
    else
        echo "no se pudo eliminar por posicion invalida"
        return 1
    fi
}

longitud(){
    echo "la longitud del arreglo es de : ${#arreglo[@]}"
}

imprimir(){
    echo "${arreglo[@]}"
}

inicializar_con_valores(){
    if [ $# -eq 2 ]; then
        inicializar
        for ((i=0;i < $1; i++)); do
            arreglo[i]="$2"
        done
    else
        echo "no se recibieron dos parametros"
        exit 1
    fi
}

inicializar_con_valores 4 "hola"
agregar_elem "mundo"
eliminar_elem 1
longitud
imprimir

exit 0