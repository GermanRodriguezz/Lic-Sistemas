#!/bin/bash

if [ $# -eq 0 ];then
    echo "no se recibio un parametro"
    exit 1
fi

for user in "$@"; do

    #validar que exista en el sistema
    linea=$(grep "^{user}:" /etc/passwd)
    if [ -n "$linea" ];then

        direc_user=$(echo "$linea" | cut -d: -f6)
        #validar que tenga directorio
        if [ -n "$direc_user" ] && [ -d "$direc_user" ]; then

            echo "Usuario ${user}"
            echo "La ruta al directorio personal es : ${direc_user}"

            cantArch=$(find "$direc_user" -type f | wc -l )
            
            echo "la cantidad de archivos regulares son : ${cantArch}"

        else
            echo "el usuario no posee directorio personal , cant arch 0"
            
        fi
    fi

done
exit 0

./reporte.sh root german > $HOME/reporte.txt

# 2
#!/bin/bash
init(){
    if [ $# -eq 0 ]; then
        echo "no se recibieron paramentros"
        return 1
    fi
    FIFO=()
    return 0
}

push(){
    if [ $# -eq 0 ]; then
        echo "no se recibieron parametros"
        return 1
    fi
    for elem in "$@"; do
        FIFO+=("$elem")
    done
    return 0
}

pop(){
    if [ "${#FIFO[@]}" -eq 0 ]; then
        echo "arreglo vacio , no puedo devolver primer elemento"
        return 1
    fi

    local valor="${FIFO[0]}"
    unset 'FIFO[0]'
    FIFO=("${FIFO[@]}")
    echo "$valor"
    return 0
}

tail(){
    if [ ${#FIFO[@]} -eq 0 ]; then
        echo "no hay elementos en la cola"
        return 1
    fi

    local indice=$((${#FIFO[@]}-1))
    echo "${FIFO[$indice]}"
    return 0
}

size(){
    echo "${#FIFO[@]}"
}

list(){
    echo "${FIFO[@]}"
}


init 1 2 3 4
push 5 6
echo "el primer elemento de la cola es $(pop)"
echo "el ultimo elemento de la cola es $(tail)"
echo "los elementos de la cola son $(list)"
exit 0

