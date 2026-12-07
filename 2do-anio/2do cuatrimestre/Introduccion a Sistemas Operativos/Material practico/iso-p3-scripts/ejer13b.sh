#!/bin/bash
chmod +x ejer13b.sh

echo "Seleccione una opcion :"
echo "Opcion 1 : Listar"
echo "Opcion 2 : DondeEstoy"
echo "Opcion 3 : QuienEsta"

read opcion

if [ "$opcion" -eq 1 ]; then
    ls 
elif [ "$opcion" -eq 2 ]; then
    pwd
elif [ "$opcion" -eq 3 ]; then 
    who
else 
    echo "opcion no valida"
fi
exit 0