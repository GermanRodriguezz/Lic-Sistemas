#!/bin/bash
chmod +x ejer19.sh

echo "MENU DE COMANDOS"
echo "Seleccione el número del script de la práctica que desea ejecutar:"

PS3="Ingrese la opción a ejecutar: " #mensaje que se muestra antes de seleccionar una opcion

select opcion in "Ejer13b (Menu basico)" "Ejer13c (Existe archivo)" "Ejer14a (Renombrar)" "Ejer16 (Reporte ext)" "Ejer17 (Convertir tr)" "Ejer18 (Usuario logueado)" "Salir"
do
    # el select muestra en pantalla las opciones y deja enumerada las opciones desde 1..n
    case $opcion in
        "Ejer13b (Menu basico)")
            ./ejer13b.sh
            ;;
        "Ejer13c (Existe archivo)")
            echo "Ingrese nombre de archivo o directorio:"
            read arch
            ./ejer13c.sh "$arch"
            ;;
        "Ejer14a (Renombrar)")
            echo "Ingrese directorio, opcion (-a/-b) y cadena (separados por espacio):"
            read dir opt cad
            ./ejer14a.sh "$dir" "$opt" "$cad"
            ;;
        "Ejer16 (Reporte ext)")
            echo "Ingrese la extension a buscar (ej: sh):"
            read ext
            ./ejer16.sh "$ext"
            ;;
        "Ejer17 (Convertir tr)")
            ./ejer17.sh
            ;;
        "Ejer18 (Usuario logueado)")
            echo "Ingrese el nombre de usuario:"
            read usr
            ./ejer18.sh "$usr"
            ;;
        "Salir")
            echo "Saliendo del menú..."
            exit 0
            ;;
        *)
            echo "Opción inválida. Ingrese un número de la lista."
            ;;
    esac
done