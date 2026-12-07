#!/bin/bash
if [ ! $# -eq 1 ]; then
    echo "no se recibio un parametro"
    exit 1
fi
nombre=$1
cant_shell=0
for linea in $(cat etc/passwd);do

    shell=$(echo $linea | cut -d: -f7)

    if [[ "$shell" == *"$nombre" ]];then

        user=$(echo $linea | cut -d: -f1)
        home=($linea cut -d: -f6)
        ((cant_shell++))

        if [ -d "$home" ];then
            echo "usuario : $user | Home $home , existe"
        else
            echo "usuario : $user | Home $home , no existe"
        fi
    fi
done
if [ "$cant_shell" -eq 0 ];then
    echo "la cantidad total de usuarios encontrados con ese shell son $cant_shell"
    exit 2
fi
echo "la cantidad total de usuarios encontrados con ese shell son $cant_shell"
exit 0