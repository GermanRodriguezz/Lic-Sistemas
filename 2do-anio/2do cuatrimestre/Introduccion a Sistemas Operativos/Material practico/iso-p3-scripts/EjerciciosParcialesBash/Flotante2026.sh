#!/bin/bash
if [ $# -eq 0 ]; then
    echo "no se recibio lista de nombres"
    exit 1
fi

for user in "$@"; do

    #como validamos que exista en el sistema?
    linea=$( grep "^${user}:" /etc/passwd ) 
    if [ -n "$linea" ]; then
        #si la linea no esta vacia
        #aca obtengo el home del usuario
        home_user=$(echo "$linea" | cut -d: -f6)
        #validamos que tengo home y swa directorio
        if [ -n "$home_user" ] && [ -d "$home_user" ]; then
            echo "Usuario ${user}"
        #cantidad de directorios en su home
            cantD=$(find "$home_user" -type d | wc -l)
            echo "la cantidad de directorios y subdirectorios son ${cantD}"
            cantA=$(find "$home_user" -type f | wc -l)
            echo "la cantidad de archivos regulares son ${cantA}"

        fi

    fi

done

exit 0

#2

#inicar
iniciar(){
    arreglo=("$@")
    return 0
}

#agregar
agregar(){
    if [ $# -eq 0 ]; then
        echo "no se recibieron parametros,no se agrega"
        return 1
    fi
    for dato in "$@"; do
        arreglo+=("$dato")
    done
    return 0
}

#sacar
sacar(){
    if [ ${#arreglo[@]} -eq 0 ]; then
        echo "el arreglo no posee elementos"
        return 1
    fi
    
    local val="${arreglo[0]}" #tomo el valor
    unset 'arreglo[0]'      #elimino la primer pos
    arreglo=("${arreglo[@]}") #sobreescribo
    echo "$val"
    return 0
}

#cantidad
cantidad(){
    echo "${#arreglo[@]}"
}

#imprimir
imprimir(){
    echo "${arreglo[@]}"
}

# 3
#!/bin/bash
if [ $# -ne 1 ]; then
    echo "no se recibio ningun path"
    exit 1
fi
path=$1

if [ -f "$path" ]; then
    echo "los permisos que tiene son"
    if [ -r "$path" ]; then
        echo "permiso de lectura"
    fi
    if [ -w "$path" ]; then
        echo "permiso de escritura"
        chmod u-w "$path"
        echo "se quito permiso de escritura"
    fi
    if [ -x "$path" ]; then 
        echo "permiso de ejecucion"
    fi
else 
    echo "no existe el path $path"
    exit 1
fi
exit 0