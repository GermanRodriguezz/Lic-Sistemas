#script que reciba como argumento una lista de nombres de usuarios (se debera validar que haya recibido al menos uno)
# para cada uno de los nombres de usuarios recibidos que exista en el sistema se debera imprimir un reporte
# con la siguiente informacion
# nombre de usuario
# ruta del directorio personal $HOME, solo si el usuario tiene un directorio

if [ $# -eq 0 ]; then
    echo "no se recibieron parametros"
    exit 1
fi 

users=($(cut -d: -f1 /etc/passwd)) # obtengo los usuarios del sistema
parametros=($@)
for usuario in "$@"; do
    #recupero la info del usuario en el sistema
    linea=$(grep "^${usuario}" /etc/passwd)

    if [-n "$linea"]; then # si la linea no esta vacia
        echo "usuario : $usuario"

        # extraigo la columna 6 que corresponde al home
        home_user=$(echo "$linea" | cut -d: -f6)

        # validamos que tenga home y que exista como directorio
        if [-n "$home_user" ] && [ -d "$home_user" ];then
        
            echo "El home : $home_user"

            # cantidad de documentos .doc
            # type -f tipo archivo regular
            cant=$(find "$home_user" -type f -name "*.doc" | wc -l)
            echo "La cantidad es : ${cant}"
        else
            echo "El usuario no tiene home"
            echo "Por ende cantidad de archivos .doc 0"
        fi
    fi
done

# punto 2

init(){
    arreglo=("$@")
    return 0
}

push(){
    if [ $# -eq 0 ]; then
        echo "no es posible agregar algun elemento si no hay parametros"
        return 1
    fi
    for dato in "$@"; do
        arreglo+=("$dato")
    done
}

last(){
    #devuelve el ultimo elemento de la lista
    if [ "${#arreglo[@]}" -eq 0 ]; then
        echo "no se puede devolver el ult elem, array vacio"
        return 1
    else
        local indice=$(( ${#arreglo[@]} - 1 ))
        local valor="${arreglo[indice]}"
        unset 'arreglo[$indice]'
        echo "$valor"
    fi
    return 0
}

first(){
    if [ "${#arreglo[@]}" -eq 0 ]; then
        echo "arreglo vacio , no se puede devolver primer elemento"
        return 1
    fi

    
    echo "${arreglo[0]}"
    unset 'arreglo[0]'
    arreglo=("$arreglo[@]")
}

size(){
    local cant="${#arreglo[@]}"
    echo "$cant"
}

print(){
    echo "${arreglo[@]}"
}

#3

if [ $# -eq 1 ]; then
    path=$1

    if [ -e "$path" ]; then

        if [ -r "$path" ]; then
            echo "la ruta recibida por parametro tiene permido de lectura"
        fi
        if [ -w "$path" ]; then
            echo "la ruta reciida por parametro tiene permiso escritura"
        fi
        if [ -x "$path" ]; then
            echo "la ruta recibida por parametro tiene permiso de ejecucion"
            #quitarle permiso de ejecucion
            chmod u-x "$path"
        fi
    else 
        echo "Error: el archivo '$path' no existe"
        exit 1
    fi
fi

exit 0
