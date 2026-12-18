# Una barrera en espacio y tiempo para la evolución de un perfil

## 1. Ley de la evolución

Fijemos $0<a<S$ y $A,C_1,b\ge1$. Sean $H$ entero grande y $q=H^{1/3}$. Una entrada determinista está dada por una familia de posiciones y alturas $(x_i,f_i)$ que satisface
$$
        f_i\le A q^2+A q|x_i|,\qquad
        |x_{i_0}|\le A q,\quad f_{i_0}\ge-A q^2
                       \quad\text{para algún }i_0.
$$
Se prueba la salida en una familia determinista $(t_j,y_j,g_j)$ con $a\le t_j\le S$, $|y_j|\le A q$. Las alturas y umbrales activos son reales. Las dos familias pueden ser de cualquier cardinalidad y admitir repeticiones. Se redondea cada posición determinísticamente a un nodo de $\mathcal G$ de [cortes](cortes.md) con error $\le C_1\Delta_T$ y se mantiene su altura o umbral. Definimos
$$
 \begin{aligned}
    E_T &=\{ f_i+P^T_{0,t_j}([x_i];[y_j])\le g_j\quad\forall i,j\},\\
    E_\infty &=\{ f_i+P^\infty_{0,t_j}(x_i;y_j)\le g_j\quad\forall i,j\}.
 \end{aligned}
$$
Hay $\epsilon>0$ y $H_0<\infty$ tales que
$$
     |\mathbb P(E_T)-\mathbb P(E_\infty)|\le e^{-bH},
        \qquad H_0\le H\le\epsilon(\log T)^{1/40}.
 \tag{BarreraTemporal}
$$
Para observaciones en tiempos distintos separados al menos por una constante fija positiva se admite $H\le\epsilon(\log T)^{1/10}$, con dependencia de las constantes de esa separación. En particular, en un compacto espacial fijo y positivo en el tiempo, para toda entrada de crecimiento a lo sumo lineal con un ancla y cotas fijas, la primera tasa es $C\exp[-c(\log T)^{1/40}]$ para todas las barreras superiores de la evolución conjunta. La uniformidad es local en la pendiente.

El mismo dato se usa para todas las posiciones y todos los tiempos. Se usa el premio con $-\infty$ sin acceso. No se reemplaza por cero en una optimización desde posiciones arbitrariamente lejanas.

## 2. Una sola banda para las pruebas de la malla

Primero sean finitas y no vacías ambas familias. Consideremos observaciones en hasta $e^{L' H}$ tiempos de $[a,S]$ para cualquier $L'$ fijo. Para la referencia, el máximo
$$
         M_*=\max_{i,j}
               \{f_i+P^\infty_{0,t_j}(x_i;y_j)-g_j\}
$$
satisface para todo $B\ge1$ fijo y $w\ge0$
$$
       \sup_z\mathbb P\{M_*\in[z,z+w]\}
                    \le e^{-B H}+C (1+q)^2 w^{1/2}.
 \tag{BandaComun}
$$
Se parte cada observación en el tiempo común $a/2$. Por [cortes §3](cortes.md) con duración inicial $a/2$ se puede limitar la entrada y el punto intermedio a $[-C_2 q,C_2 q]$, sin cambiar ninguna altura de salida salvo fallo $\le e^{-B H}$. Se toma el costo por tiempo con exponente mayor que $B+L'+1$. Se condiciona sólo en el futuro del paisaje desde $a/2$, sin imponer el éxito del recorte. El máximo restringido es entonces un supremo de precios del primer tramo más bonos deterministas en esa caja. Para puntos intermedios en un conjunto finito usamos (IntervaloGrande) en las unidades del primer tramo. Para todo el intervalo se agotan listas densas finitas por continuidad en la posición intermedia. Se aplica la cota a una banda abierta ligeramente ampliada antes de tomar el límite y luego se cierra la ampliación. Esto da (BandaComun), sin multiplicar la segunda cota por la cantidad de tiempos o de posiciones.

## 3. Comparación

Tomamos $B>b+3$ y $L>9B/\log 2$, y usamos $J=\lceil LH\rceil$ de [módulo temporal](modulo.md). En la red combinamos por máximo las alturas iniciales de un mismo nodo. El dato resultante satisface (DatoCorte) ampliando $A$ en una constante. Por (ModuloTiempos), reemplazar los tiempos por $t_j^{(J)}$ en cada uno de los dos máximos que se prueban contra cero cuesta en altura a lo sumo
$$
                    C(H+J)^{2/3}2^{-J/3}\le e^{-3BH}
$$
salvo probabilidad $\le e^{-B H}$ por ley. En OSBD se mantiene el nodo de observación en las coordenadas móviles del tiempo nuevo. La familia de tiempos de la malla tiene a lo sumo $e^{L'H}$ elementos y las separaciones de los distintos son al menos $e^{-L'H}$ con $L'$ fijo suficientemente grande según $S,a,L$.

En la referencia y en esa malla, con costo $\le 2e^{-B H}$, se alteran los máximos en $\le T^{-1/4}$ al redondear todas las posiciones iniciales y finales. En efecto se usa el recorte de un solo tramo de [cortes §3](cortes.md) en ambas listas para todos los tiempos. Si $R$ es el mayor radio de recorte, se conserva en ambas una lista común de todas las entradas originales en radio $R+1$, con sus respectivas posiciones. Se aplica después (RedondearCorte) hasta radio $R+2$ para incluir también los nodos redondeados del borde, en todos los tiempos de la malla. Sus errores en probabilidad son absorbibles incluso tras esa unión. Al tomar máximos en la red se respeta el redondeo indicado.

Para los dos máximos redondeados de la malla las probabilidades en cualquier nivel se comparan con error $\le e^{-B H}$ por (VariosTiempos) de [tiempos](tiempos.md). Se combinan los umbrales por mínimo en las coincidencias de tiempo y posición. Al encerrar el evento de OSBD por las dos pruebas de malla con niveles desplazados, sólo resta en la referencia pagar una banda de ancho $\le 4e^{-3BH}+2T^{-1/4}$ para el máximo de malla sin redondear, además de los fallos anteriores. Por (BandaComun) todo esto cuesta en conjunto a lo sumo $e^{-bH}$ para $H$ grande. Elegimos $\epsilon$ tras fijar las constantes de los pasos anteriores. Si los tiempos distintos están separados por una constante fija no se cambia el tiempo y se usa la versión ampliada de (VariosTiempos), con el mismo argumento para el espacio.

## 4. Familias infinitas

Tomamos subfamilias numerables cuya prueba equivale en cada campo a la prueba original. Para la entrada basta densidad en $(x_i,[x_i],f_i)$ con topología discreta para el nodo. Para la prueba de salida usamos $(t_j,y_j,[y_j],m(t_j),g_j)$, con coordenadas discretas para el nodo y el entero, pidiendo además aproximar los tiempos desde la derecha, incluida la igualdad. Esto se consigue como sigue. En cada conjunto de una base numerable de las coordenadas distintas del tiempo y cada intervalo abierto racional del tiempo, en la lista allí contenida se eligen observaciones con tiempos que se aproximan al supremo de esos tiempos desde abajo y se incluye una de tiempo máximo si existe. Para cada observación a aproximar, tomando entornos que decrecen a sus coordenadas, si hay un tiempo estrictamente mayor en la porción considerada se puede elegir uno de los seleccionados mayor. En otro caso la observación tiene tiempo máximo en esa porción y también se obtiene el sentido requerido.

La equivalencia vale para la referencia por continuidad del núcleo. Para OSBD, una violación estricta en una pareja tiene acceso y persiste al aproximar con esos nodos fijos y tiempos desde arriba, por monotonía del premio a fila física fija y continuidad de la corrección de tiempo. Esto también da medibilidad. Se agotan las subfamilias mediante listas finitas incluyendo siempre el ancla y se pasa por continuidad de las probabilidades desde arriba. Así se obtiene (BarreraTemporal).

