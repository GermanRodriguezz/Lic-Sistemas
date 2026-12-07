#!/bin/bash

Ejemplo 1: Obtener solo la lista de nombres de usuario
cut -d: -f1 /etc/passwd
#Explicación: Le indica a cut que use el delimitador : (-d:) 
#y extraiga únicamente el campo 1 (-f1), que corresponde al nombre del usuario.

Ejemplo 2: Obtener los usuarios y su directorio personal (campos 1 y 6)
cut -d: -f1,6 /etc/passwd
#Explicación: Muestra el usuario (campo 1) y su $HOME (campo 6) separados por el : original.


Ejemplo 3: Obtener la shell predeterminada de los usuarios
cut -d: -f7 /etc/passwd
Explicación: Extrae el séptimo campo, que indica la consola asignada (ejemplo: /bin/bash o /bin/false).
1. ¿Cómo se ve una línea real en /etc/passwd?
#Una línea típica se ve así:
#juan❌1001:1001:Juan Perez:/home/juan:/bin/bash
#Si la "desarmamos" usando los dos puntos (:) como separadores, esa única línea se divide en 7 campos (o columnas):
#1. Campo 1 ( -f1 ): juan (Nombre de usuario)
#2. Campo 2 ( -f2 ): x (Clave o referencia a shadow)
#3. Campo 3 ( -f3 ): 1001 (ID del usuario / UID)
#4. Campo 4 ( -f4 ): 1001 (ID del grupo / GID)
#5. Campo 5 ( -f5 ): Juan Perez (Nombre completo o descripción)
#6. Campo 6 ( -f6 ): /home/juan (Directorio personal / HOME)
#7. Campo 7 ( -f7 ): /bin/bash (Shell o intérprete asignado)