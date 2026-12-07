#!/bin/bash
chmod +x ejer24.sh

#agregar al arreglo los nombres de usuarios que estan en el grupo "users"
arreglo=($( grep "^users:" /etc/group | cut -d: -f4 | tr ',' ' '))
# grep ^users busca que comience con users dentro de la carpeta etc/passwd
# | cut -d: -f4 corta con el delimitador -d y se queda con la fila 4
# | tr ',' ' ' tr reemplaza las comas por espacios , para cargar los elementos separados en el arreglo
if [ $# -eq 0 ];then 
    echo "no se recibieron parametros"
    exit 1
fi

case "$1" in
    "-b")
        # Validamos que exista $2, que sea un número entero >= 0 y menor a la longitud del arreglo
        if [ $# -eq 2 ] && [[ "$2" =~ ^[0-9]+$ ]] && [ "$2" -lt ${#usuarios[@]} ]; then
            echo "${usuarios[$2]}"
        else
            echo "Error: debe indicar un índice válido (entre 0 y $(( ${#usuarios[@]} - 1 )))."
            exit 1
        fi
        ;;
    "-l")
        if [ $# -ne 1 ]; then
            echo "Error: la opción -l no recibe parámetros adicionales."
            exit 1
        fi
        echo "${#usuarios[@]}"
        ;;
    "-i")
        if [ $# -ne 1 ]; then
            echo "Error: la opción -i no recibe parámetros adicionales."
            exit 1
        fi
        echo "${usuarios[@]}"
        ;;
    *)
        echo "Uso: $0 {-b n | -l | -i}"
        exit 1
        ;;
esac

exit 0