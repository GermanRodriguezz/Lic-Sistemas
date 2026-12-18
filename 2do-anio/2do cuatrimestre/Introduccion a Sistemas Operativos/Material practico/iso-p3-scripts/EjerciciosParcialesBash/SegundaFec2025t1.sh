#!bin/bash
if [ $# -lt 1 ];then
    echo "no se recibio como minimo un parametro"
    exit 1
fi

users=$@ # lista de nombres

for user in $users; do # recorrer esos nombres
    #encontrarlos en el sistema
    linea=$(grep "^$user:" /etc/passwd | wc -l)

    if [ $linea -eq 1 ];then
        home=$(grep "^$user:" /etc/passwd | cut -d: -f6)
        echo "usuario : $user"
        cant=0
        if [! -d "$home" ];then
            echo "sin HOME"
            
            echo "cantidad de archivos es $cant"
        else
            echo "home : $home"
            cant=$(find "$home" -type f -name "*.docx" | wc -l)
        fi
        echo "cantidad de archivos es $cant"
    fi
done
exit 0

# ejercicio 2
init(){
    lista=("$@") 
}

push(){
    if [ $# -eq 0 ];then
        echo "no se recibieron parametros"
        return 1
    fi
    for elem in "$@";do
        lista+=("$elem")
    done
    # o se puede 
    #lista+=("$@")
    return 0
}

last(){
    if [ "${#lista[@]}" -eq 0 ];then
        echo "no tiene elementos la lista"
        return 3
    fi
    local ult=$((${#lista[@]}-1))
    echo "${lista[$ult]}"
    unset 'lista[$ult]'
    lista=("${lista[@]}")
    return 0
}

first(){
    if [ "${#lista[@]}" -eq 0 ];then
        echo "la lista no tiene elementos"
        return 4
    fi
    echo "${lista[0]}"
    unset 'lista[0]'
    lista=("${lista[@]}")
}

size(){
    echo "cantidad de la lista es : ${#lista[@]}"
}

print(){
    echo "${lista[@]}"
}

init 
push 1 2
last
first
size
print

#ejercicio 3
if [ $# -eq 0 ];then
    echo "no se recibio path"
    exit 1
fi

path="$1"

if [ ! -e "$path" ]; then
    echo "El archivo '$path' no existe"
    exit 2
fi

echo "Permisos del usuario sobre '$path':"
if [ -r "$path"];then
    echo "tiene permiso de lectura"
fi
if [ -w "$path" ];then
    echo "tiene permiso de escritura"
fi
if [ -x "$path" ]; then
    echo "- Ejecucion (x) -> Quitando permiso..."
    chmod u-x "$path"
fi

exit 0
