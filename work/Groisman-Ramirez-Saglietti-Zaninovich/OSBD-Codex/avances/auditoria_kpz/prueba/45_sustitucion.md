# Comparar dos exteriores mediante un intervalo común

En dos problemas de equilibrio al mismo precio, con destinos respectivos $a<b$ y $a'<b'$ en el presente, fijemos celdas del **mismo índice** en las escalas del capítulo anterior. Trabajamos en coordenadas de cada celda, identificadas por la traslación de sus centros. Se conservan los dos exteriores, que podrán ser distintos. La ley a acoplar en cada recinto es Poisson ordinaria. Se usarán las condiciones del capítulo anterior con parámetros fijos que especificaremos. Es suficiente tomar $a=a'=0$ y distancias $n,n'$ en los índices comunes. Para evitar la colisión de letras, en la geometría de la prueba $a$ designará la semiduración de una losa.

## Afirmación de empalme

Se puede imponer una condición de los exteriores con la frecuencia pedida y dar $p_*>0$ uniforme tal que, dados dos exteriores que la satisfagan, haya un acoplamiento con las propiedades siguientes.

1. En un intervalo de tiempo que contiene en su interior la losa media
$$
           [s_-,s_+]=[s_0-a,s_0+a],\qquad
                       |s_0|<1/8,\qquad 0<a<1/20 ,
$$
las dos realizaciones usan los mismos relojes en $|x|\le W$ por traslación. La opción de fechas puede depender de los dos exteriores.
2. Con probabilidad al menos $p_*$, las dos separaciones ordinarias son la misma en estas coordenadas, con $|x|<1/8$ en la fila inferior y a distancia temporal al menos $\beta>0$ de los dos bordes de la losa media. En particular caen en el interior de la celda madre.
3. En este éxito, tomemos **cualquier** hija $C'$ que contenga esa separación, con razón temporal $q$ suficientemente pequeña y $qS$ suficientemente grande. Se admiten reemplazos comunes de los relojes de $U_{C'}$ que pasen las dos pruebas indicadas a continuación. Para todo punto de ensayo en la celda hija valen entonces, en unidades originales y con los respectivos destinos,
$$
             I_{ab}^{(1)}=I_{a'b'}^{(2)},\qquad
             B_{ab}^{(1)}=B_{a'b'}^{(2)} .
 \tag{Empalme}
$$
Se excluyen los tiempos de marcas del fondo, de medida de Lebesgue nula. Se consideran configuraciones localmente finitas con evolución definida, sin simultaneidades ajenas a las del ensayo ni marcas en los cortes de la losa de reemplazo. Estas condiciones se cumplen casi seguramente para todos los sorteos ordinarios de la prueba. No se exige que la separación siga en la misma hija después del reemplazo.

Las pruebas de la hija se imponen sólo para el último punto, después de reemplazar. La probabilidad $p_*$ del éxito inicial no usa la buena conducta del reemplazo. Las constantes serán locales uniformes en la pendiente, y se pueden elegir antes de fijar la separación y la hija.

## Dos pruebas locales y su costo

El recinto de la hija ocupa una losa temporal de largo $4q$ en las unidades de la madre. Para $q$ suficientemente pequeño dista al menos $\beta/2$ de ambos bordes de la losa media y está en $|x|\le1/2$. En efecto el corrimiento del centro respecto de la separación es a lo sumo $q/2$ en tiempo y $R_{qS}/(2R)$ en posición, y el radio es $W R_{qS}/R\le C W q^{2\theta}$ por (Reloj). Dejamos margen suficiente para incluir también las filas de los ensayos y las vecinas inmediatas.

En el fondo tras reemplazar, **antes** de insertar, se piden las dos condiciones siguientes en la losa de largo $4q$.

- Para todo camino de cualquier subintervalo que permanezca en $|x|\le2$, con premio y oscilación en unidades de la madre,
$$
                    U\le q^{\theta/4}-k_2 q^{-\theta}D' .
 \tag{Techo-hija}
$$
- Hacia cada sitio de salida de la losa con $|x|\le1/2$ hay una conexión en toda ella, contenida en $|x|\le2$, con
$$
                    U\ge-q^{\theta/4},\qquad D'\le q^{\theta/2}.
 \tag{Enlace-hija}
$$
Son condiciones comunes a las dos realizaciones. Para una hija determinista en un ambiente ordinario el fallo cuesta a lo sumo $C_p q^p$ para todo $p>0$, uniformemente en su ubicación en la madre. En efecto se usa (Todos-tramos) con (Conexión) en un intervalo determinista de longitud comparable a $S$ que contenga la losa. Se puede exigir $V\le q^{-\theta/4}$ salvo el costo dicho, aumentando el orden del momento. Para una duración relativa con redondeo $\le Cq$, en posiciones acotadas el error es $\le C q^{\theta/2}$ y el coeficiente del descuento es $\ge k_2 q^{-\theta}$. Para la conexión hacia una salida prescrita sumamos las dos desigualdades de signos opuestos, ambas en la punta prescrita, y resulta $D'\le C q^{3\theta/2}$. Se reduce $q$ para satisfacer ambos umbrales y la contención. No se está estimando un fallo condicionado en el éxito inicial o en la elección de la hija.


## La losa media con las inserciones

Supongamos (Fondo-madre) y sus enlaces en la losa media original, con $L$ fijo. Tras el reemplazo y con ninguna, una o las dos inserciones vecinas de un ensayo en cualquier orden, para todo camino en la losa de la hija y con cualquiera de las dos puntas $x$ se tiene
$$
        U\le C_L q^{\theta/4}(1+|x|)^\xi - k_3 q^{-\theta}D' .
 \tag{Hija-total}
$$
No hay restricción de posición. La versión con inserciones sólo usa que ambas estén en la zona interior indicada.

En efecto, primero sin marcas de ensayo, empezamos un tramo interior si $|x|\le1$ y uno exterior en otro caso, mirando la punta inicial. Cambiamos de interior a exterior al alcanzar $|x|\ge3/2$ y de exterior a interior al alcanzar $|x|\le1$. El salto de cruce, si lo hay, se asigna al tramo que termina. Los saltos normalizados tienen tamaño $1/R$, luego para $S$ grande en cada tramo interior vale (Techo-hija) y en cada exterior se evita $|x|\le1/2$, donde se hizo el cambio. Los tramos exteriores usan (Fondo-madre), con error $\le C_L q^{\theta/2}$ en una punta de cambio, o el correspondiente término de crecimiento en la punta prescrita si sólo hay un tramo exterior y ningún cambio. Salvo los dos tramos de borde, cada tramo consume al menos $1/3$ de oscilación. La mitad de la penalización absorbe todos esos errores salvo los de borde. La suma de las oscilaciones domina la total y los premios se suman con exactitud.

Al usar una o dos marcas de ensayo se corta además antes y después de ellas. Las nuevas puntas de corte están en el compacto cuando el camino cobra. Si no cobra se conserva el tramo ordinario. Cada marca cobrada aporta en premio y penalización por salto a lo sumo
$$
              C_K(B^{-1}+q^{-\theta}/R)\le C'_K q^\theta ,
$$
pues $B\ge d S^\theta$ y $qS\ge1$. Se incluyen los cobros por permanencia y los dos pasos consecutivos a igual tiempo. Esto prueba (Hija-total).

En el intervalo medio completo, aplicando (Fondo-madre) en los dos complementos y (Hija-total) en la losa cambiada, se obtiene para $q$ suficientemente pequeño según $a,L$ y $S$ grande
$$
                U\le C_L a^{\theta/2}(1+|x|)^\xi
                                 - k_4 a^{-\theta}D' .
 \tag{Techo-medio}
$$
En efecto se toma $q^{\theta/4}\le a^{\theta/2}$ y las posiciones intermedias están acotadas por $|x|+D'$. El término con $(D')^\xi$ se absorbe por la mitad de la penalización y un múltiplo del error, ya que $\xi<1$. La misma estimación vale en el original.


## Conservar los premios entre las dos caras de la losa media

Tomamos
$$
              e_a=d_2 a^{2\Theta}\le R_{2aS}/R
$$
con $d_2>0$ fijo pequeño por (Reloj). Los pares de sitios de entrada y salida en $|x|,|y|\le2e_a$ quedan así en un radio propio a lo sumo dos. Tomamos $a$ suficientemente chico según $L$. En virtud de (Techo-medio), cualquier camino entre esos pares con $U\ge-1$ queda en $|x|<1/8$. En efecto
$$
               2e_a+k_4^{-1}a^\theta(1+C_L a^{\theta/2}(1+2e_a)^\xi)
                     <1/8
$$
es suficiente.

Para la comparación supongamos lo siguiente, que exigiremos en la construcción de la muestra de referencia.

- Entre todos esos pares, los máximos originales son no negativos. Hay un ambiente auxiliar con los mismos relojes en $|x|\le W$ y los mismos máximos.
- Para todo prefijo de la losa de duración $\ge\beta/2$ en unidades de la madre, con sitios extremos en $[-1,1]$, los máximos auxiliares son alcanzables en $|x|<W$. Cambiar una punta en un radio fijo $\rho_0>0$ dentro de ese compacto cambia el valor en a lo sumo $\varepsilon_0$, con $0<\varepsilon_0<1/10$.

Entonces para $q$ suficientemente chico, entre todas las parejas del radio $2e_a$ y en todas las versiones permitidas, para los máximos de premio centrado en las unidades de la madre se tiene
$$
                      |U_{\rm nuevo}^*-U_{\rm original}^*|
                                 \le 3\varepsilon_0 .
 \tag{Valor-medio}
$$

Fijemos un óptimo original. Los complementos del intervalo de la hija tienen premio acotado por arriba por una constante por (Fondo-madre) y el confinamiento. Por tanto en el intervalo de la hija ese óptimo tiene premio acotado por abajo por una constante. Otra aplicación de (Fondo-madre) da oscilación $O_L(q^\theta)$ y premio $\le C_L q^{\theta/2}$ allí. Se conserva su punto superior en ese intervalo y se llega a él con (Enlace-hija). El nuevo punto inferior dista a lo sumo $C_Lq^\theta+q^{\theta/2}<\rho_0$ del original y permanece en $[-1,1]$. El prefijo original está en la zona común, luego su valor está acotado por el máximo auxiliar. Para llegar al nuevo punto inferior basta perder $\varepsilon_0$ respecto de ese máximo porque el óptimo auxiliar cambiado es realizable en los relojes compartidos y todavía no ha comenzado el reemplazo. Se conserva el sufijo. Las marcas insertadas permiten siempre seguir el camino y no disminuyen el premio. La pérdida es a lo sumo $\varepsilon_0+q^{\theta/4}+C_L q^{\theta/2}$.

El máximo nuevo es así $\ge-1$ y todo ganador nuevo permanece en la zona común en la losa media. Se parte ahora de uno de ellos. Al descontar los dos complementos originales y usar (Hija-total), la oscilación del ganador en la losa de la hija es $O_L(q^\theta)$ y su premio allí es $\le C_L' q^{\theta/4}$. Se mantiene otra vez su punto superior. En el ambiente original el enlace de (Fondo-madre) hacia ese punto tiene premio $\ge-C_L q^{\theta/2}$ y oscilación $\le C_L q^{3\theta/2}$, sumando los controles de ambos signos. Se compara el prefijo con el auxiliar como antes y se conserva el sufijo. La pérdida inversa es a lo sumo $\varepsilon_0+C_L' q^{\theta/4}+C_L q^{\theta/2}$. Reduciendo $q$ se prueba (Valor-medio). Las dos comparaciones eligen un extremo libre en la losa corta, sin exigir acceso entre puntas arbitrarias a esa duración.

