#!bin/bash

if [ $# -ne 1 ];
    echo "no se ingreso un unico parametro"
    exit 1
fi

direc=$1

if [! -d "$direc" ];
    echo "no es un directorio"
    exit 2
fi

if [ ! -r "$direc"];
    echo "no tiene permiso de lectura"
    exit 3
fi

#crear vacio el reporte
> reporte_directorio.txt

for elemento in "$direc"/*; do 
    if [ -d "$elemento" ];
        echo "es un directorio"
        cant_arch=0
        cant_direc=0
        for e in "$elemento"/*;do
            if [ -f "$e" ];
                cant_arch=$((cant_arch + 1))
            fi
            if [ -d "$e" ];
                cant_direc=$((cant_arch + 1))
            fi
        done
        nombre=$( basename "$elemento")
        echo "$nombre;$cant_arch;$cant_direc" >> reporte_directorio.txt
    fi
done
exit 0

# ejercicio 2
#!bin/bash

if [ $# -lt ];
    echo "no se recibio como minimo un parametro"
    exit 1
fi

arreglo=()

for parametro in $@; do
    if [ "$parametro" -lt 0];
        echo "parametro menor a 0"
        exit 2
    fi
done

arreglo=("$@")

consumo_total(){
    local total=0
    for numero in "${arreglo[@]}";do
        total=$((total + numero))
    done
    echo "el total es $total"
    return 0
}

procesos_altos(){
    for numero in "${arreglo[@]}";do
        if [ $numero -gt 500];then
            echo "$numero es mayor que 500"
        fi
    done
    return 0
}

procesos_bajos(){
    local cant=0
    for numero in "${arreglo[@]}";do
        if [ $numero -le 500 ];then
            cant=$((cant + 1))
        fi
    done
    echo "la cantidad de valores que son menores o iguales a 500 son : $cant"
    return 0
}

consumo_maximo(){
    local max=-1
    for num in "${arreglo[@]}";do
        if [ $ max -lt num ];
            max=$num
        fi
    done
    echo "el consumo maximo es : $max"
    return 0
}

invertir(){
    local cant=$((${#arreglo[@]} - 1))
    while [ $cant -ge 0 ];do
        echo "${arreglo[$cant]}"
        cant=$((cant - 1))
    done
    return 0
}

echo "Consumo total : $(consumo_total)"
echo "Procesos altos : $(procesos_altos)"
echo "Procesos bajos : $(procesos_bajos)"
echo "Numero max : $(consumo_maximo)"
echo "Numeros invertidos : $(invertir)"
exit 0






