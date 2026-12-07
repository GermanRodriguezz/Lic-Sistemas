#!/bin/bash

if [ $# -ne 1 ];then
    echo "no se recibio un unico parametro "
    exit 1
fi
#tomo el usuario recibido por parametro
user=$1
# verificar que el usuario este conectado --> who | grep -w "$user"
# -z verifica si esta vacio o no la consulta who
while [ -z "$(who | grep -w "$user")" ]; do
    #esperar los 10 segundos
    sleep 10
done

echo "Usuario $user logueado en el sistema"
exit 0

