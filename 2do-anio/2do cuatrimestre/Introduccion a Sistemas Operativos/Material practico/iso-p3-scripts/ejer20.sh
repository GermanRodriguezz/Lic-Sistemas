#!/bin/bash
chmod +x ejer20.sh

pila=()
#la pila tiene 4 funcionalidades push,pop, lenght, print

push(){
    #necesitamos un parametro
    if [ $# -ne 1 ]; then
        return 1 #si no recibi un elemento retorno 1 - exit fallido
    fi
    pila+=("$1") #agrego el elemento al final
}

pop(){
    if [ ${#pila[@]} -eq 0  ];then #verificar que la pila no este vacia
        echo "la pila no tiene elementos"
        return 1
    fi
    local elemento=$((${#pila[@]} - 1 )) #en un var local almacenamos el ult elemento
    unset 'pila[$elemento]'             #borramos el ultimo indice al ult elemento
}

length(){
    # sabemos que con #pila[@] obtenemos la cantidad de elementos del arreglo
    echo "${#pila[@]}"
}

print(){
    echo "${pila[@]}" #comillas $variable {} para evitar ambiguedades @ para obtener todos los elem
}


#agregar 10 elementos
for i in {1..10}; do
    echo "ingresar elemento numero ${i}"
    read dato
    push "$dato"
done


#sacar 3 elementos
for i in {1..3}; do
    pop
done

#imprimir longitud del arreglo
echo "la longitud del arreglo es de : $(length)"

#imprimir los elementos restantes
echo "los elementos restantes del arreglos son : $(print)"
exit 0