# Existencia del coeficiente de interacción entre filas vecinas

**13 de diciembre de 2026.** La media de la diferencia mixta, multiplicada por el cuadrado de la duración por fila, tiene límite. Damos una fórmula por dos palabras críticas independientes y un error de potencia. El límite se define con los dos signos y su existencia se prueba incluso para cada parte positiva.

## 1. Enunciado y definición de la constante

Para $b\ge1$ entero tomamos en el pasado la ley $\mathbb R_{1,b}$ de [146, (2)] y en el futuro, independientemente, $\mathbb R_{1,b+1}$. Las letras $N_1,N_2$ de [146] designan en el pasado las filas $j,i$ respectivamente y en el futuro las filas $i,j$ respectivamente, $j=i+1$. Se usa [145, (4)] para leer las caras, con nivel de comparación $L^\circ=0$, y [145, (1)–(2)] para calcular $\Psi_b(r)$ en el intervalo simétrico de radio $r$. En las realizaciones que violan el orden exterior $\mathcal O^-(r)\cap\mathcal O^+(r)$ de [146, §3] se asigna valor cero al producto
$$
          F_b(r)=\Psi_b(r){\bf1}_{\mathcal O^-(r)\cap\mathcal O^+(r)}.
$$
Con la notación $\mathbb E_{1;b}$ para el producto de las transformadas anteriores, ponemos
$$
       J_b=\binom{b+3}{3}\binom{b+4}{3}\,\mathbb E_{1;b} F_b(\infty),
       \qquad J_*=\lim_{b\to\infty} J_b .                          \tag{1}
$$
Ambos límites, el de los funcionales cuando $r$ crece y el de las medias normalizadas cuando $b$ crece, existen. Se puede usar la misma definición con $F_b^+$ y $F_b^-$, donde $u^-=\max(-u,0)$, para obtener $J_*^+$ y $J_*^-$ no negativos con $J_*=J_*^+-J_*^-$. Esos dos símbolos designan los límites de las respectivas partes del funcional, sin tomar las partes del número $J_*$. Para todo $\epsilon>0$,
$$
 \begin{split}
     |J_b-J_*|&\le C_\epsilon b^{-2/5+\epsilon},\\
     \lambda^2\mathbb E_M Z_i
               &=J_*+O_\epsilon(\lambda^{-1/100+\epsilon}).
 \end{split}                                                       \tag{2}
$$
En la segunda línea $M=\lceil\lambda^{1.54}\rceil$ y la caja es determinista con las dos filas interiores como en [144], $\ell=\lambda$. La misma cota vale en cualquier altura determinista $\lceil\lambda^{1.54}\rceil\le M\le\lambda^P$ de grado prefijado. Estas afirmaciones valen igualmente para los funcionales de cada signo y los correspondientes $Z_i^\pm$.

## 2. Dos condiciones necesarias de supervivencia

Consideremos cualquier radio finito $r$ y cualquier par de palabras. Escribamos $l_-=b$, $l_+=b+1$ y $a^\pm=l_\pm+P^\pm-T_2^\pm$ como en [146], con la orientación de §1. Usamos $b$ para el nivel de truncamiento, sin relación con la segunda coordenada del estado de [146]. En cada lado exigimos
$$
                         E_{l_\pm}^\pm(r).
$$
Si vale el orden exterior, esta exigencia se cumple necesariamente cuando $G\le b$ en [145, (2)]. En efecto, la ganancia del libre de un solo lado que recoge al menos una marca en las dos filas se calcula por la palabra orientada desde el centro. Si la más lejana de sus marcas está a distancia $u$ y la más próxima a distancia $w$, la ganancia es
$$
            Q^\pm(w)+k-P^\pm(u)-{\bf1}_{\{\pm=+\}},
                                                                    \tag{3}
$$
donde $k$ es la cantidad de marcas recogidas en las dos filas. En el pasado se invierten tiempo y orden de las filas, por lo que se usa $j$ antes de $i$ en la lectura desde cero. En el futuro se resta una unidad por la caída privada. En particular el máximo de $T_2^\pm(u)-P^\pm(u)-{\bf1}_{\{\pm=+\}}$ en los prefijos sólo agrega la opción de no tomar ninguna de las letras interiores, que cuesta a lo sumo cero bajo el orden. Para verificarlo, al fijar las letras interiores en un prefijo se puede leer $Q$ hasta la primera de ellas, y al maximizar el prefijo se puede terminar en la última. Si $T_2$ escoge una palabra sin letras interiores se usa $Q\le P$. En consecuencia $F_b(r)$ está soportado en las dos supervivencias.

Hay también un control determinista bajo ambas supervivencias sin suponer el orden exterior. La ganancia de cualquier palabra en un lado es $\le b-a^\pm(u)$ por (3). Una palabra que atraviesa el origen con al menos una marca interior en cada semieje tiene ganancia a lo sumo la suma de las dos ganancias unilaterales de sus partes. En efecto al separarlas sólo se agregan los dos sumandos $Q^\pm(w)$, ambos no negativos. Esta afirmación incluye el caso de usar una sola de las filas en una parte o en toda la palabra. Así, si $r\ge W$ y
$$
             \inf_{W\le u\le r}a^\pm(u)>3b+2
                         \quad\text{en cada lado},               \tag{4}
$$
toda palabra que usa alguna marca exterior a la ventana de radio $W$ tiene ganancia menor que $-b$. Tampoco puede fallar el orden exterior después de $W$, ya que $P^\pm-Q^\pm\ge a^\pm-l_\pm$. Resulta $F_b(r)=F_b(W)$.

Bajo el producto $\mathbb E_{\mu;b}$ de las transformadas con tasas $\mu$ de [146], las dos supervivencias valen para siempre. Por [146, (3)], si $(b+1)^2\le W$ y $(\mu-1)\sqrt W\le1$,
$$
   \mathbb E_{\mu;b}\sup_{r\ge W}|F_b(r)-F_b(W)|
                                      \le C b^2/\sqrt W .         \tag{5}
$$
Aquí usamos el tope $4b$ y la definición en todo radio mediante las marcas, incluyendo una marca en el borde por su lado. Con $\mu=1$ (4) vale para todo $r\ge W$ a partir de algún $W$ finito casi seguramente, pues los sucesos de retorno decrecen a uno de probabilidad cero. Esto prueba la existencia de $F_b(\infty)$, incluso por estabilización, y permite en (5) incluir ese valor.

## 3. Comparar varios niveles en una misma raíz

Para $\lambda$ grande tomemos $U=\lambda^{20}$, $W=\lambda^{1/2}$, $\mu=1+\lambda^{-1/2}$, $q=\mu^{-1}$ y ahora **cualquier** entero
$$
                 \lambda^{1/40}\le b\le3\lambda^{1/40}.            \tag{6}
$$
Por (3) y [146, (5)] aplicado en los dos semiejes,
$$
 \mathbb E_* \Psi_b(U)
     =(1-q)^4 H_q[b] H_q[b+1]\,\mathbb E_{\mu;b}F_b(U)
                                     +O(b\lambda^{-8}).           \tag{7}
$$
Para la aplicación por productos se consideran las medidas restringidas de cada semieje. La primera tiene masa a lo sumo uno y la segunda, incluyendo el factor $(1-q)^2H_q[l]$, tiene masa a lo sumo $1+C\lambda^{-8}$ por [146, (5)] con test uno. Se integra la diferencia sucesivamente en las dos variables. En la izquierda el orden exterior está incluido en la ley. En la derecha se exige explícitamente por $F_b$.

En el lado derecho de (7), después de multiplicar por $\lambda^2$, el factor exterior es $\le C b^6$. Pasar a $W$ cuesta $C b^8/\sqrt W$ por (5). Pasar entonces a tasas uno cuesta $K b^7\lambda^{-1/4}$ por [146, (7)], con $K$ polilogarítmico. Los dos valores de $H_q$ pueden cambiarse por $H_1$ a costo relativo $O(b/\sqrt\lambda)$ por [146, (1)], y $\lambda^2(1-q)^4=1+O(\lambda^{-1/2})$. Volver al horizonte infinito con tasas uno cuesta de nuevo $C b^8/\sqrt W$. Usando (6),
$$
       |\lambda^2\mathbb E_*\Psi_b(U)-J_b|
         \le C b^8 W^{-1/2}+K b^7\lambda^{-1/4}
                          +C b^8\lambda^{-1/2}+ C b\lambda^{-6}
         \le C'\lambda^{-1/20}.                                  \tag{8}
$$

En la raíz de $N=\lceil\lambda^{120}\rceil$ filas, el argumento de [145] desde (3) hasta el final compara $\mathbb E_N Z_{\lfloor N/2\rfloor}$ con $\mathbb E_*\Psi_b(U)$ con error $O_\epsilon(\lambda^{-2-1/100+\epsilon})$, simultáneamente en el sentido de constantes uniformes en (6). En efecto, sólo requiere que $K(1+\lambda^{1/50})< b$ en el primer truncamiento y la cota $4b$ al recortar y cambiar de ley. Por tanto
$$
 \left|\lambda^2\mathbb E_N Z_{\lfloor N/2\rfloor}-J_b\right|
                       \le C_\epsilon\lambda^{-1/100+\epsilon}.   \tag{9}
$$
El primer término no depende de $b$.

## 4. El límite

Para $B$ entero grande usamos $\lambda=B^{40}$ en (9). Todos los enteros entre $B$ y $2B$ cumplen (6), de modo que
$$
      \sup_{B\le b\le2B}|J_b-J_B|\le C_\eta B^{-2/5+\eta}
$$
para cada $\eta>0$. Para $\eta<2/5$ aplicamos la cota en $2^j B$ y sumamos la serie geométrica. Esto controla todos los $b\ge B$ y prueba la existencia del límite y la primera línea de (2). Volviendo a (9) con $b=\lceil\lambda^{1/40}\rceil$ y tomando $\eta$ suficientemente pequeño se obtiene la segunda línea para $N$. Por [144, (1)] con $r=\lceil\lambda^{9/8}\rceil$ se obtiene también para cada $M$ declarado.

Finalmente [145, (3)] controla la media del módulo de la diferencia y las partes positiva y negativa son funciones de Lipschitz uno que se anulan en cero. El recorte y la comparación en variación total de [145, §2] valen para cada parte. Lo mismo vale en (5)–(9) y en la prueba de [144], que usa la media del módulo al localizar y el mismo tope y soporte para transferir. Esto justifica toda la afirmación de los dos signos.

La expresión (1) sólo usa letras equiprobables antes de la transformada armónica. Al paso discreto las probabilidades de cada letra en la transformada son racionales por [146, (1)–(2)], y las marcas se pueden leer por orden en cada semieje sin comparar sus tiempos absolutos entre los dos. La convergencia de (1) no establece por sí sola el signo de $J_*$ ni que sea distinto del coeficiente individual [143].
