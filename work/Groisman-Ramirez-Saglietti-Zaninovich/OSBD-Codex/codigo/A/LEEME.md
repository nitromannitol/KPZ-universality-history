# OSBD a densidad fija

La nota está en PDF, Markdown y LaTeX. Las secciones 9 a 11 contienen el resultado de operadores de transferencia y la sección 12 trata las fluctuaciones. Los cálculos usan relojes de tasa uno y n = k − 1.

## Verificación

Desde el directorio descomprimido se pueden ejecutar los comandos siguientes.

~~~sh
python3 certificado_Weyl.py
python3 verificar_excursiones.py
clang++ -std=c++17 -O3 -ftrapv certificado_OSBD.cpp -o certificado
./certificado
python3 verificar_cotas.py
~~~

- El primer programa evalúa la cota de ancho uno por fracciones exactas. Las comparaciones de logaritmos impresas por ese programa son orientativas. Para la verificación por fracciones se usa el último programa.
- El segundo comprueba exhaustivamente las recursiones de excursiones de la sección 9 para palabras de longitud 7 en 2 a 5 filas. El último total acumulado debe ser 55034. Sirve para detectar errores de implementación en casos pequeños.
- El certificado de la sección 10 requiere un compilador C++17 que admita enteros de 128 bits. Las columnas son Q, T, índice de iteración y techo del cociente multiplicado por diez millones. Las líneas de iteración 14 deben terminar en 14407524 y 11600737, respectivamente. El código no utiliza redondeos de punto flotante.
- El último programa comprueba por aritmética racional las colas omitidas en el certificado de ancho dos y las comparaciones de logaritmos y raíces en ambas secciones usando como datos los techos certificados.

Las comprobaciones numéricas no verifican por sí solas las reducciones probabilísticas. Para estas últimas se incluyen las demostraciones en la nota. Los tres programas de Python sólo usan la biblioteca estándar. Para recompilar la nota se puede ejecutar dos veces pdflatex sobre OSBD_integrabilidad_bulk.tex con TeX Live.
