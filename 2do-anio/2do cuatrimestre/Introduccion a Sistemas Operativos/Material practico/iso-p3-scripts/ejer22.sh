#!/bin/bash
chmod +x ejer22.sh

arreglo=(1 2 3 4 5 6 7 8 9 10)

imp=0

for n in "${arreglo[@]}"; do 
    par=$((n % 2))
    if [ $par -eq 0 ];then
        echo "el numero ${n} es par"
    else 
        ((imp++))
    fi
done
echo "la cantidad de numeros impares del arreglo son : ${imp}"
exit 0