#!/bin/bash

v1=( 1 80 65 35 2 )
v2=( 5 98 3 41 8 )

cant1=${#v1[@]} #obtener la cant de v1
cant2=${#v2[@]} #obtener la cant de v2

if [ $cant1 -eq $cant2 ];then
    
    for ((i=0; i < cant1; i++)); do
        suma=$((${v1[i]} + ${v2[i]}))
        echo "La suma de los elementos de la posicion ${i} de los vectores es ${suma}"
    done
fi

exit 0

