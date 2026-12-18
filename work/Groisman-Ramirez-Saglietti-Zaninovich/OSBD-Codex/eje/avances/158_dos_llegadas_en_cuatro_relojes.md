# Dos llegadas en cuatro relojes con exterior arbitrario

**13 de diciembre de 2026.** Una versión local de [141, §§3–4] sirve para las dos palabras de [145]. Se formula antes de imponer el orden de dos de los relojes o de aplicar una transformación armónica.

## 1. Ensayo local

Fijemos $\eta>0$, $1\le h\le\lambda^{1/2-\eta}$, $d=h^2$. En un intervalo determinista $I$ se leen, en ese orden, las cuatro filas $E,i,j,F$ de un problema de último pasaje libre por palabras no decrecientes. Sea $I_0$ un intervalo determinista de longitud $\le C_0d$, a distancia al menos $d$ de los extremos de $I$. En $I_1$, su ampliación de $d$ a cada lado, las filas son Poisson independientes, las dos exteriores de tasa $\mu\in[1,1+\lambda^{-1/2}]$ y las dos interiores de tasa uno. El resto de las marcas de $I$ está prefijado de cualquier modo, finito y sin coincidencias, sin usar los relojes de $I_1$. Se pueden fijar los lados de los extremos. Escribimos $K$ para constantes por potencias fijas de $\log(2+\lambda)$ que admitimos aumentar al pasar de línea.

Sea $L$ el máximo libre. Llamemos $X$ a una cadena óptima entre las que usan $i$ y omiten $j$, e $Y$ a una óptima entre las que usan $j$ y omiten $i$. El suceso a estimar requiere la existencia de tales elecciones con las siguientes condiciones.

* Sus dos pesos son $\ge L-K_0$, con $K_0\ge1$ determinista polilogarítmico.
* La primera marca de $j$ en $Y$ está en $u$ y la primera de $F$ en $X$ está en $v$, ambas en $I_0$.
* Se tiene $d\le|u-v|\le4d$. Si $h=1$ se permite también $|u-v|<1$.

Entonces la probabilidad en los datos indicados satisface
$$
                         \Pr(\text{suceso})\le K h^{-5}.            \tag{1}
$$
La constante de comparación y las pérdidas son uniformes en todos los datos exteriores. El control sigue valiendo si $I$ es un intervalo elegido sólo con esos datos, manteniendo $I_0,I_1$ deterministas e interiores como arriba.

## 2. Precio de los gradientes

Para $h=1$ basta la cota trivial. En otro caso pasamos primero a tasa uno en $I_1$. Bajo la ley con tasa exterior $\mu$, salvo error de potencia arbitraria, los dos conteos exteriores en $I_1$ distan de $\mu |I_1|$ en $\le K h$ por Chernoff. El logaritmo de la densidad respecto de tasas uno allí tiene módulo $\le K'(h/\sqrt\lambda+h^2/\lambda)=o(1)$, incluyendo el caso $\mu=1$. Basta así estimar a tasas uno. Usamos Mecke en los dos relojes distintos de las llegadas. El área de integración es a lo sumo $C_0^2 d^2$. Dados los dos tiempos se mantienen las dos marcas añadidas en las pruebas de optimalidad.

En $u$ se cruza de $E$ a $j$ y en $v$ de $i$ a $F$. Se puede considerar activa la fila $E$ antes de la primera marca de $Y$ aun si no se tomó ninguna marca de $E$. Si $l,r$ son los índices de salida y de llegada, $t$ la llegada y $A_a,C_a$ los libres hasta la fila $a$ y desde ella en $I$, respectivamente, entonces
$$
            A_r(t-)-A_l(t-)\le K_0,\qquad
                 C_l(t)-C_r(t)\le K_0+1 .
$$
Se reemplaza en la cadena todo el prefijo hasta antes de la llegada o todo el sufijo incluida la llegada por el mejor libre compatible con la otra parte. En el segundo caso se permite perder la unidad de la llegada. Esto sólo usa el déficit de cada cadena respecto de $L$.

Por monotonía de los gradientes como en [141, §3], en ambos sentidos se puede reiniciar a cero a distancia temporal $d/8$ de la marca y leer los dos gradientes contiguos de ese salto con el mismo umbral. Los intervalos abiertos de las cuatro lecturas son disjuntos y no contienen ninguna de las dos marcas añadidas. Para aplicar [141, (3)] sin el resto de altura fija se añaden filas ficticias **después** de las cuatro en la orientación de cada lectura hasta llegar a $N=\lceil\log^{12}(2+\lambda)\rceil+4$. No alteran ningún perfil en las primeras cuatro filas. Cada lectura, con $V=d/8$, cuesta a lo sumo $K/d$ por [141, (3)], usando uno si $V<256N$. Por independencia el precio es $K d^{-4}$. Los relojes centrales entre las dos llegadas aún no se consultaron.

## 3. La segunda cadena y la cuenta de un intervalo

Sea $r=\min(u,v)$ y dividamos $(r+d/4,r+d/2)$ en ocho intervalos iguales abiertos. Después de su primera llegada la cadena que llegó antes puede situarse en una misma fila $e$ durante alguno de esos intervalos $I'$, pues sólo hay cuatro filas y se sitúa la cadena en la última fila en que tomó una marca. En $u<v$ la primera está en $j$ o $F$ y la segunda aún está en $E$ o $i$. En $v<u$ la primera está en $F$ y la segunda en $E$. Por tanto la primera recoge todas las marcas de $e$ en $I'$ por optimalidad en su clase y la otra no recoge ninguna de ellas.

Para cada elección de $I',e$, fijemos todos los puntos salvo ese rectángulo, sin condicionar por el comportamiento de las cadenas. Los cuatro ensayos de §2 ya son legibles. El máximo en la clase de la primera cadena, con tránsito por la fila $e$ durante $I'$, es para un conteo $Z\ge1$ igual a $P_0+Z$, con $P_0$ fijo. En efecto se concatenan un prefijo que termina a nivel $\le e$, la fila $e$ en ese intervalo, y un sufijo que empieza a nivel $\ge e$, imponiendo la visita de la clase fuera de $I'$ si su fila exigida difiere de $e$. Se conserva también la prohibición de la fila omitida. El máximo en la otra clase evitando las marcas del rectángulo es un valor fijo $P'_0$. No se exige a los máximos restringidos la elección de las dos llegadas. En el suceso que se estima son iguales a los pesos de los respectivos óptimos, así que ambos son viables y
$$
                        |P_0+Z-P'_0|\le K_0 .
$$
Agregamos $Z=0$ a los valores permitidos. Por la cota del átomo máximo de la Poisson de media $d/32$ el costo es $\le K/\sqrt d$ después de sumar las elecciones de intervalo y fila. Integrando también los gradientes y los dos tiempos llegamos a $K d^2 d^{-4} d^{-1/2}=K h^{-5}$, como se quería.
