#!/bin/bash

#1 
# recorro por los usuarios del etc/passwd
for user in $(cut -d: -f1 /etc/passwd); do
    
    # devuelve todos los GIDs del usuario
    cant_grupos=$(id -G "$user" | wc -w)
    
    # obtengo el directorio de $user
    #busco con grep al usuario dentro de la carpeta etc/passwd y me quedo con la columna 6
    direc_user=$(grep "^{user}:" /etc/passwd/ | cut -d: -f6)
    #verifico que haya obtenido una ruta y luego verifico que sea un directorio
    if [ -n "$direc_user" ] && [ -d "$direc_user"]; then
        path="$direc_user"  # path a devolver
        cant_total=$(find "$direc_user" | wc -l)    # busco con find el directorio y cuento
    else
        path="XXX"
        cant_total="-1"
    fi
    # busca recursivamente la palabra exacta "$user" en /var/log y cuenta
    cant_logs=$(grep -rw "$user" /var/log | wc -l)

    echo "${user};${cant_grupos}; ${path}; ${cant_total}; ${cant_logs}"
done

#2 
init(){
    if [ $# -eq 0 ]; then
        echo "no ser recibieron parametros"
        return 1
    fi 
    pila=()
    return 0
}
push(){
    if [ $# -eq 0 ]; then
        echo "no se recibieron elementos para agg"
        return 1
    fi
    for dato in "$@"; do
        pila+="$dato"
    done
    return 0
}
pop(){
    if [ $# -eq 0 ]; then
        echo "no se recibieron elementos para agg"
        return 1
    fi
    if [ "${#pila[@]}" -eq 0 ]; then
        echo "no hay elementos en la pila"
        return 1
    fi
    local ult=$((${#pila[@]} - 1))
    local elem="${pila[$ult]}"
    unset 'pila[ult]'
    pila=("${pila[@]}")
    echo "$elem"
    return 0
}

tail(){
    if [ "${#pila[@]}" -eq 0 ]; then
        echo "no hay elementos en la pila"
        return 1
    fi

    local indice=$((${#pila[@]} - 1))
    echo "${pila[$indice]}"
    return 0

}

length(){
    echo "${#pila[@]}"
}
#3
if [ $# -lt 3 ]; then
    echo "no se recibieron minimo 3 argumentos"
    exit 1
fi

init
push "$@" #agregar los argumentos que me lleguen

while [ "$(length)" -gt 0]; do
    pop "$pop"
done
exit 0
