#Crear un script que reciba como parámetro el nombre de un directorio. Deben validad que el mismo
#exista y de no existir causar la terminación del script con código de error 4. Si el directorio existe, deberá
#contar por separado la cantidad de archivos que en él se encuentran para los cuales el usuario que
#ejecuta el script tiene permiso de lectura y escritura e informar dichos valores en pantalla. En caso de
#encontrar subdirectorios, no deberán procesarse y tampoco deberán ser tenidos en cuenta para la
#suma a informar

#!/bin/bash
if [ $# -eq 1 ];then
    echo "no se recibio un parametro"
    exit 1
fi 

directorio=$1
cant_lec=0
cant_esc=0
if [ -d "$directorio" ];then
    #-d si existe y es directorio
    for elem in "$directorio"/*;do
        if [ -f "$elem" ];then
            if [ -r "$elem" ];then
                ((cant_lec++))
            fi
            if [ -w "$elem" ];then
                ((cant_esc++))
            fi
        fi
    done
else
    echo "el parametro recibido no era un directorio"
    exit 4
fi
echo "la cantidad de archivos con permiso de lectura son $cant_lec"
echo "la cantidad de archivos con permiso de escritura son $cant_esc"
exit 0
    