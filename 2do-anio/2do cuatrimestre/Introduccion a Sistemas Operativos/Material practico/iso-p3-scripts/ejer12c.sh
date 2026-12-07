#!/bin/bash
chmod +x ejer12c.sh

if [ $# -ne 3 ]; then
    echo "no se recibieron los 3 parametros"
    exit 1
fi

num1=$1
num2=$2
op=$3

case "$op" in 
    "+")
    echo "Resultado : $(($num1 + $num2))"
    ;;
    "-")
    echo "Resultado : $(($num1 - $num2))"
    ;;    
    "*")
    echo "Resultado : $(($num1 * $num2))"
    ;;
    "%")
        if [ "$num" -eq 0 ]; then
            echo "Error: No se puede dividir por 0."
            exit 2
        fi
        echo "Resultado : $(($num1 % $num2))"
        ;;
    *)
    echo "Error : Operacion no reconocida $op"
    exit 3
    ;;
esac

exit 0
