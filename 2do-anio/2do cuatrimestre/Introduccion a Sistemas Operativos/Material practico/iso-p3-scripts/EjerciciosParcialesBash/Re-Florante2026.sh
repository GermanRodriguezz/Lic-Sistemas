#!/bin/bash

if [ $# -eq 0 ];then
    echo "no se recibio ningun parametro"
    exit 0
fi

for user in $@;do

    linea=($(grep "^${user}" /etc/passwd))
    if [ -n $linea ];then
        #si la linea no esta vacia
        home_user=$(echo $linea | cut -d: -f6)
        if [ -d $home_user ];then
            echo "nombre de usuario : ${user}"

            cant_D=$(find "$home_user" type d | wc -l)
            echo "cantidad de directorios del home {$cant_D}"
            cant_A=$(find "$home_user" type f | wc -l)
            echo "la cantidad de archivos {$cant_A}"
        fi
    fi
done
exit 0

#2

inicar(){
    if [ $# -eq 0 ];then
        echo "no se recibieron parametros,inicia lista vacia"
        coleccion=()
    fi
    coleccion=("$@")
    return 0
}

agregar(){
    if [ $# -eq 0 ];then
        echo "no se recibieron parametros"
        return 1
    fi
    for elem in "$@";do
        coleccion+=$elem
    done
    return 0
}

sacar(){
    if [ ${#coleccion[@]} -eq 0 ];then
        echo "la lista esta vacia, no es posible"
        return 1
    fi
    local elem="${coleccion[0]}"
    unset "coleccion[@]"
    coleccion="${coleccion[@]}"
    echo "$elem"
    return 0
}

cantidad(){
    echo "${#coleccion[@]}"
}

imprimir(){
    echo "${coleccion[@]}"
}

#3

if [ $# -eq 0]; then
    echo "no se recibio ningun parametro"
    exit 1
fi

ruta=$1
if [ -e "$ruta" ];then
    if [ -r "$ruta" ];then
        echo "tiene permiso de escritura"
    fi
    if [ -w "$ruta" ];then
        echo "tiene permiso de escritura"
        chmod u-w "$ruta"
        echo "se quito permiso"
    fi
    if [ -x "$ruta" ];then
        echo "tiene permiso de ejecucion"
    fi
fi
exit 0

