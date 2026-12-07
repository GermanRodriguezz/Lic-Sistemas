#!/bin/bash

if [ $# -lt 1 ]; then
    echo "no se recibio ningun parametro"
    exit 1
fi

#usuarios=($(cut -d: -f1 /etc/passwd))

for user in "$@"; do
    linea=($(grep "^{$user}" etc/passwd))

    if [ -n "$linea" ]; then
        echo "el usuario es : {$user}"

        home_usuario=$(echo $linea | -d: -f6 /etc/passwd)
        if [ -d "$home_usuario" ];
            echo "el home es : $home_user"

            cant_arch=$(find "$home_usuario" -type f -name "*.docx" | wc -l)
            echo "la cantidad de archivos es : $cant_arch"
        else
            echo "el usuario no existe"
            echo "la cantidad de archivos es 0"
            exit 3
        fi
    fi
    done
exit 0

#inciso 2

init(){
    if [ $# -lt 1 ];
        echo "no se recibio parametros"
        lista=()
        exit 1
    fi
    lista=("$@") # 1 2 3 4 | 0
}

push(){
    if [ $# eq 0 ];
        echo "no se pueden agregar arg"
    return 1
    fi

    for dato in "$@";do
        lista+=$dato
    done 
    return 0  
}

last(){

    if [ ${$lista[@]} -eq 0]; then
        echo "lista vacia"
    return 1
    fi

    local indice=$((#{lista[@]}) - 1)
    local elem=$lista[indice]
    unset "lista[$indice]"
    return 0
}

first(){
    if [ ${$lista[@]} -eq 0 ]; then
        echo "lista vacia"
        return 1
    fi

    local elem="${lista[0]}"
    unset $lista[0]
    echo "$elem"
    return 0
}

size(){
    local cant="${#lista[@]}"
    return $cant
    return 0
}

print(){
    echo "$lista[@]"
    return 0
}

#
if [ $# - eq 1 ]; then
    echo "no se recibio un argumento"
    exit 1
fi

path=$1
if [ -e $path]; then
    if [ -w $path ];then
        echo "tiene permiso de escritura"
    fi
    if [ -r $path]; then
            echo "tiene permiso de lectura"
    fi
    if [ -x $path ]; then
        echo "tiene permiso de ejecucion"
        chmod u-x "$path"
    fi
fi
done





