#!/bin/bash
chmod +x ejer21.sh

num=(10 3 5 7 9 3 5 4)

productoria(){

    if [ $# -ne 1 ];then
        echo "no se recibio un arreglo"
        exit 1
    fi

    arr=$1 #tomo el arreglo recibido por parametro

    local result=1

    for n in "${num[@]}"; do
        result=$((result * n))
    done

    echo "$result"

}

exit 0