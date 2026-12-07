#!/bin/bash
chmod +x ejer12.sh
#pedir ingreso de primer numero
echo 'Ingrese primer numero'
#leer primer ingreso
read var1
#pedir ingreso de segundo numero
echo 'ingrese segundo numero'
#leeer segundo ingreso
read var2

echo "$var1 x $var2 = " $((var1 * var2))
echo "$var1 + $var2 = " $((var1 + var2))
echo "$var1 - $var2 = " $((var1 - var2))

echo "el mayor de los numeros entre $var1 y $var2 es :"
if [ "$var1" -gt "$var2" ]; then
    echo "$var1"
elif [ "$var2" -gt "$var1" ]; then
    echo "$var2"
else
    echo "Ambos numeros son iguales"
fi