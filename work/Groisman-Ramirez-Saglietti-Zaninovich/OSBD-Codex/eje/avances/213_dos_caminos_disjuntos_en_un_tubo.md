# Dos caminos sin cobros comunes en un tubo angosto

**14 de diciembre de 2026.** Adaptación del argumento de condicionamiento de la línea de densidad fija. El costo de mirar muchos extremos se paga con una potencia en la escala de las columnas. Se recortan los premios para que un fallo de aproximación del campo no cueste el número de esos extremos.

## 1. Enunciado

Usamos las unidades de [209] con $K=cT\to\infty$, $\ell=1/c\to\infty$, $K\le\ell^\nu$, $\nu\ge1$ fijo. Denotamos $S=\sqrt\ell K^{1/3}$, $W=2K^{2/3}$, $r=r(c)$, $v=v(r)$. En la losa $[0,T]$ de los relojes ordinarios, para cada pareja de columnas de origen y destino en $[-K^2,K^2]$, se elige un óptimo de semilla si hay acceso. El desempate usa un orden determinista y boreliano de las listas finitas de marcas cobradas que se conserva al añadir o quitar marcas no listadas. Por ejemplo, tras maximizar el número de cobros se puede minimizar lexicográficamente la lista de tiempos. Se permite omitir cobros como en [59, §2]. La elección es una sola por pareja.

Existen $\delta,\lambda_0,d_0>0$ según $\nu$ con la siguiente propiedad. Sean $[a,b]\subset[0,1]$ determinista de longitud $l\ge K^{-\delta}$ y $J$ entero, $\log^2 K\le J\le K^\delta$. Pongamos
$$
    q=l/J,\qquad t_i=a+iq\ (0\le i\le J),\qquad
    W_q=Wq^{2/3},\qquad S_q=S q^{1/3}.
$$
Con fallo $\le C K^{-20\delta}$ vale lo siguiente para **todas** las parejas a la vez. Sea $\pi$ la columna de un óptimo elegido con
$$
         |\pi(Tt_i)-Kt_i|\le K^\delta W\qquad(0\le i\le J).
$$
Toda otra cadena que recorra $[Ta,Tb]$, que no cobre ninguna de las marcas elegidas de $\pi$ allí y que satisfaga
$$
                |\pi'(Tt_i)-\pi(Tt_i)|\le\lambda_0 W_q
                                      \qquad(0\le i\le J)
$$
tiene premio centrado en ese tramo
$$
         \#\pi'-Tlv+r(\pi'(Tb)-\pi'(Ta))<-d_0 J S_q .            \tag{1}
$$
El símbolo $\#\pi'$ cuenta sólo las marcas que cobra en el tramo. Se admite cualquier cadena del modelo de [59], con columna inicial libre y sin sumarle datos de entrada. Las posiciones se leen en el tiempo físico. Los tiempos de la lista no llevan marcas casi seguramente.

No se ha elegido $\pi$ con un perfil aleatorio a priori. En particular se puede optimizar, después de ver la losa, sobre los extremos y sus premios de entrada, usando siempre para cada pareja la elección indicada. No se exige que la segunda cadena sea óptima. La prueba también admite una cantidad polinómica fija de listas de pares con distintos desempates de esa clase.

## 2. Un paso de premio negativo

En un paisaje dirigido $L$ escribimos $Z(x,y)=L(x,0;y,1)+(x-y)^2$. Su ley conjunta es estacionaria por traslaciones independientes en los dos argumentos por [166, (1), §4]. Su media en cero es estrictamente negativa. En efecto, por composición a tiempo dos, si la media a duración uno es $\mu$, entonces $2^{1/3}\mu\ge2\mu$. En igualdad la suma de los dos tramos con corte cero daría el máximo casi seguramente, pues la diferencia es no negativa e integrable. Por independencia la varianza de la suma sería el doble de la de una sección en cero, incompatible con el factor $2^{2/3}$ por escala. Se usaron las marginales Tracy–Widom no degeneradas y los momentos de [87, §6].

Por continuidad y los momentos del supremo en compactos, existen $\lambda_0>0$, $D_0>1$ y $d_0>0$ tales que
$$
            \mathbb E\max\left(-D_0,
               \sup_{|x|,|y|\le\lambda_0} Z(x,y)\right)\le-5d_0.
$$
Primero se reduce el lado y luego se aumenta $D_0$. En cualquier traslación de ese cuadrado, con $L$ en vez de $Z$ la misma expresión satisface la cota superior, pues se resta la parábola no negativa.

Para cada paso de duración $qT$, consideremos el máximo de semilla entre dos ventanas deterministas de radio $\lambda_0 W_q$ en sus cortes extremos, centrando **cada pareja** por $v qT-r(j-i)$ y dividiendo por $S_q$. Los centros en los tiempos $Tt_{k-1},Tt_k$ se suponen a distancia $\le K^\delta W$ de $Kt_{k-1},Kt_k$. Permitimos valor $-\infty$. Sea $U$ este máximo y
$$
              \widehat U=\max(-D_0,\min(U,J^{2/5})).
$$
Con $\delta$ suficientemente pequeño se tiene uniformemente en las ventanas
$$
              \mathbb E\widehat U\le -3d_0,\qquad
              \mathbb E\widehat U^2\le C.                          \tag{2}
$$

En efecto aplicamos [209, (2)] a tamaño $K'=qK$ y la misma $\ell$ trasladando el comienzo del paso a cero y el origen de columnas a $\lfloor K t_{k-1}\rfloor$. En las unidades del paso las posiciones tienen módulo a lo sumo $2+K^\delta q^{-2/3}+\lambda_0$. Se eligen los argumentos espaciales de modo que la columna inicial relativa sea $W_q x$ y la final $K'+W_q y$, enteras exactas. Como $q\ge K^{-2\delta}$, fijamos $\delta$ tan pequeño que $R'=(K')^\epsilon\ge K^{100\delta}$, con el exponente de [209]. Los argumentos caen en $\mathcal D_{R'/2}$. En el acierto, $U$ se acota por el supremo de $L$ en el cuadrado correspondiente más $2(R')^{-4}$. Para el segundo momento se acota la parte positiva por la del supremo de $Z$ más ese error, y la negativa de $\widehat U$ por $D_0$. En el fallo basta $C(D_0^2+J^{4/5})(R')^{-100}=o(1)$ para las dos estimaciones. Esto prueba (2).

A la vez, en la ley de los relojes originales, con fallo $\le C K^{-30\delta}$, **ningún** paso ni pareja de las ventanas admitidas en §2 da un premio centrado en esas unidades superior a $J^{2/5}$. En efecto por paso se usa una sola vez [209, (2)] simultáneamente para todas las columnas del dominio y se suman sus fallos. Para cada pareja determinista, por [87, §6], la probabilidad de que el paisaje supere $J^{2/5}/2$ es $\le C\exp(-c_0 J^{3/5})$. En cada paso hay sólo una cantidad polinómica en $K$ de parejas enteras, y $J^{3/5}\ge(\log K)^{6/5}$. Esto justifica la unión.

## 3. Comparación en una lista fija de ventanas

Fijemos los $J+1$ centros en las bandas indicadas. En relojes frescos las variables recortadas $\widehat U_i$ por paso son independientes por los tiempos deterministas. Con $\theta=J^{-2/5}$, usando el desarrollo de la exponencial en (2), cuyo argumento está acotado superiormente por uno, resulta para $K$ grande
$$
         \mathbb E e^{\theta\widehat U_i}
                 \le 1-3d_0\theta+C\theta^2
                 \le e^{-2d_0\theta}.
$$
Luego
$$
          \Pr\left\{\sum_{i=1}^J\widehat U_i\ge-d_0 J\right\}
                                     \le e^{-d_0 J^{3/5}}.        \tag{3}
$$
Este evento es creciente en los relojes, aun con ambos recortes. Imponer una cadena que sólo use las marcas del fondo y que contradiga (1) implica la prueba de (3) en ese fondo si cada paso de la cadena tiene premio centrado en unidades de paso a lo sumo el tope superior. La suma de los centros es el centro total por telescopado y el recorte inferior sólo aumenta el premio.

## 4. La lista elegida en la muestra

Para una pareja determinista de inicio y fin integramos por la fórmula multivariante de Mecke sobre la lista completa de marcas cobradas por $\pi$, en orden cronológico, incluyendo la opción de longitud cero. Todo ocurre en un volumen determinista finito para $K,T$ fijos, pues los recorridos desde índices de $[-K^2,K^2]$ hacia el mismo rango quedan dentro de esos límites y las ventanas de §2 requieren sólo una ampliación finita. Dada la lista, la trayectoria de columnas está fijada, y se ensaya que la lista sea exactamente la elegida al insertarla en el fondo ordinario de Poisson. Se pueden omitir desde el comienzo las listas que no son factibles por sí mismas o no satisfacen la condición de banda de §1.

El evento de elección exacta es decreciente en el fondo. Quitar marcas de éste mantiene viable la lista y sólo elimina competidores, sin cambiar el orden de desempate de los sobrevivientes. La prueba de (3) con centros en las posiciones de la lista es creciente en el fondo **sin las inserciones**. Por asociación, la probabilidad de ambos eventos es a lo sumo la de elegir la lista por $e^{-d_0 J^{3/5}}$. Para justificar la asociación en esta forma, condicionamos en las cuentas de una partición finita de cada columna en intervalos. Las probabilidades condicionales de los dos sucesos tienen monotonías opuestas en las cuentas, por el acoplamiento que añade posiciones uniformes independientes. La desigualdad para su producto sigue por independencia de las cuentas e inducción en su número, usando dos copias en una coordenada. Al refinar por bisección, las esperanzas condicionales convergen a los indicadores por convergencia de martingalas, pues las cuentas determinan los procesos en ese volumen.

Al reintegrar, la masa de elección es a lo sumo uno por pareja, pues cada configuración con acceso tiene una sola lista elegida y se enumeró en orden. Un rival sin cobros comunes con esa lista usa sólo el fondo. Si contradijera (1) en el acierto simultáneo del final de §2, cada paso del rival cumpliría el tope incluso en el fondo, por la cota en la muestra original. Por tanto se verificaría la prueba de (3) en el fondo. No condicionamos la asociación en el acierto de §2. La cota de fallo final es
$$
              C K^{-30\delta}+C K^4 e^{-d_0 J^{3/5}},
$$
lo que da el enunciado. Se puede multiplicar el segundo sumando por cualquier potencia fija adicional de $K$.

## 5. Una alternativa de dos límites

Hay una variante útil para convergencia cualitativa. Fijemos $l>0$, $C_0<\infty$, un destino determinista y una entrada en una lista finita determinista de columnas, posiblemente aleatoria e independiente de la losa. Tomamos un solo óptimo de esa entrada hacia el destino, con el mismo convenio sobre el orden de desempate incluyendo el índice de partida en el certificado y con comparaciones conjuntamente medibles en la entrada. Se condiciona sólo en la entrada. En la condición de banda reemplazamos $K^\delta$ por $C_0$. Para $J$ fijo grande, haciendo tender primero $K$ a infinito, el límite superior del fallo de (1) es a lo sumo
$$
                            C e^{-d_1 J^{1/2}}                    \tag{4}
$$
con constantes que pueden depender de $l,C_0$.

En efecto §4 se aplica con la lista marcada por el índice inicial. La condición de que sea elegida sobre todas las partidas sigue siendo decreciente y la masa integrada es a lo sumo uno para todo el destino. Para imponer simultáneamente el tope superior de §2 se usa ahora un dominio espacial de radio $C(l,C_0)J^{2/3}+2$ en las unidades de paso. En cada paso el máximo de $Z$ en ese dominio está acotado por $C(l,C_0) M_L \log^{2/3}(2+J)$ por [183, (2)], con $\Pr(M_L>u)\le C e^{-d u^{3/2}}$. La unión de los $J$ fallos en el nivel $J^{2/5}/2$ da la cota de (4) para $J$ grande. El costo de las aproximaciones de campo desaparece a $J$ fijo, y en (2) basta tomar $K$ suficientemente grande según $J$. Esto prueba (4), sin una hipótesis sobre el número de orígenes posibles del destino.

En particular, con las hipótesis de esta variante y para cualquier $C_1$ fijo, la probabilidad de que haya un rival sin cobros comunes en el tramo, con premio centrado $\ge-C_1 S$ allí y a distancia uniforme $\le \zeta W$ de la elegida en todo el tramo, cumpliendo ésta la condición de banda en todo el tramo, tiende a cero al hacer primero $K\to\infty$ en límite superior y luego $\zeta\downarrow0$. En efecto imponemos $\zeta\le\lambda_0(l/J)^{2/3}$ y elegimos $J$ con $d_0 J^{2/3}l^{1/3}>C_1$. Se usa (4) y se hace crecer $J$. El intervalo y la banda se fijan antes de estos límites.

## 6. Fuente y diferencias

La prueba adapta el cap. 10 §§1–3 del tomo I de la carpeta superior, `../avances/objetivo_2/manuscrito_equilibrio.md`, `2e10e3e000ea06df`, en particular (SinParCercano) y la comparación decreciente en la lista de Mecke. Se consultó el 14 de diciembre junto a `../avances/objetivo_2/revision.md`, `4621712557d473e9`, §§6 y 16, favorables al argumento. Allí se controlan muchas salidas para una entrada fija mediante el número de prefijos y el primer o último destino por clase, bajo (CU) interior. Aquí en §4 el número de extremos se paga explícitamente y en §5 hay una única elección. No usamos los precios de un paso ni el número de ramas de esa línea, ni sus cotas sobre los datos elegidos. Los premios negativos se han probado de nuevo mediante [209] y la simetría del paisaje, que no dependen de este lema. De esta forma se conservan escalas y probabilidades uniformes para $K\le\ell^\nu$, aun cuando $c\downarrow0$.
