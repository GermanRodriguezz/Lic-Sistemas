#!/bin/bash
chmod +x ejer17.sh
#obtener los directorios actuales 

# tr toma dos conjuntos de caracteres y reemplaza cada letra del primer conjunto
# por la que ocupa la misma posicion en el segundo
#tr 'a-zA-Z' 'A-Za-z'
# borrar las letras a y A con -d
#tr -d 'aA' 

for arch in *; do
    if [ -f "$arch" ]; then
        echo "$arch" | tr 'a-zA-Z' 'A-Za-z' | tr -d 'aA'
    fi
done
exit 0


