#!/bin/bash
chmod +x ejer12.sh

if [ $# -ne 2]; then
    echo "No se recibieron los dos parametros necesarios."
    exit 1
fi

num1=$1 # tomo el primer parametro
num2=$2 # tomo el segundo parametro

#multiplicacion 
echo "Multiplicacion =  $(($num1 * $num2))"
#suma
echo "Suma =  $(($num1 + $num2))"
#resta
echo "Resta =  $(($num1 - $num2))"

echo "El mayor numero de los dos es :"
if [ "$num1" -gt "$num2" ]; then
    echo "el numero $num1"
elif [ "$num2" -gt "$num1" ]; then
    echo "el numero $num2"
else 
    echo "Ambos numeros son iguales."
fi

exit 0