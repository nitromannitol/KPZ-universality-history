# Tasa de potencia para el átomo de coincidencia de dos equilibrios

**14 de diciembre de 2026.** Se cuantifica [215], usando la cota de contacto breve de [221] en el límite y la exclusión de caminos sin cobros comunes de [213] en los relojes. No se supone una cota sobre la probabilidad de discrepancias pequeñas.

## 1. Resultado

Sean $\ell,n\to\infty$, $n$ entero, $n\le\ell^\nu$ con $\nu\ge1$ fijo. Usamos $F_\xi,G_\xi$ de [212] y $I_n,I$ de [215, §1]. Existe $\gamma>0$ según $\nu$ tal que para $B=n^\gamma$ y cualquier lista determinista de hasta $B$ perfiles y hasta $B$ indicadores, con parámetros en $[-B,B]$, hay un acoplamiento en que salvo probabilidad $\le C B^{-4}$,
$$
       \max_{\xi}\sup_{|x|\le B}|F_\xi(x)-G_\xi(x)|\le B^{-10},
           \qquad I_n(\xi,\eta;a,b)=I(\xi,\eta;a,b)               \tag{1}
$$
simultáneamente en la lista. Se incluyen también los perfiles de los índices de los indicadores. Se permite el orden débil $\xi\le\eta$, $a\le b$. La cota de error de (1) es absoluta. La construcción puede tomarse independiente de todos los relojes posteriores al corte de observación.

Como consecuencia para una pareja y un bloque deterministas en el rango,
$$
  \left|\Pr(I_n=1)-S_*((\eta-\xi)^2(b-a))\right|\le C n^{-4\gamma}
                                                                   \tag{2}
$$
con $S_*$ de [215, (5)]. Esto controla también el caso de que uno de los bloques contenga una sola columna. En ese caso la cota absoluta puede exceder la probabilidad estimada de no coincidencia.

## 2. Una misma salida para todas las consultas

Sean $\rho$ de [214] y $\delta_0$ el exponente $\delta$ de [213] para el grado $4\nu+10$. Tomamos
$$
   K=(n/2)^{3/2},\quad T=K\ell,\quad D=\sqrt{\ell n/2},\quad
   Q=n^\rho,\quad q=n^{-\kappa},\quad h=q^{-\alpha},\quad
   t=\lceil K h^{12}\rceil/K .                                    \tag{3}
$$
Usaremos $\kappa>0$ suficientemente pequeño según $\nu$ y $\alpha>0$ suficientemente pequeño, independiente de $n$. En particular
$$
   q^{-100}\le \min(Q,R,K^{\delta_0}),\qquad 0<\alpha<1/100,
$$
con $R$ de [209] para $K$. Las demás restricciones de pequeñez para $\alpha$ serán de la forma $\alpha C<1$ para un número finito de constantes fijas. Tomamos $B=h^{1/32}$ o sea $\gamma=\kappa\alpha/32$.

Observamos las dos familias de [214] en tiempo $t$, con la notación $U_\xi$ y $Y_\xi$ de esa nota. Al reanclar en la columna $Kt$ a tiempo físico $Tt$ se recobra exactamente la ley de $F_\xi$ e $I_n$ por estacionariedad de los gradientes y porque $Kt$ es entero. La ley de las salidas continuas reancladas es la de $G_\xi$ por [BSS, teorema 2.1](https://arxiv.org/pdf/2203.13242#page=7). Con fallo $O(Q^{-2})$ el error de los valores sin reanclar es $\le Q^{-50}$, por [214, (1)], simultáneamente en las consultas de la lista más las ampliaciones de §5, que serán $O(B)$ con parámetros de módulo $\le 2h$. Al interpolar linealmente los valores discretos reanclados basta la misma comparación en los nodos y el módulo browniano de la salida a distancia $1/n$ para obtener la cota de perfiles de (1). En efecto por reflexión y unión sobre las celdas ese módulo es $\le n^{-1/3}+4h/n$ salvo fallo de cualquier potencia de $n^{-1}$, para la lista.

Si $I_n=1$ pero $I=0$, el incremento en $[a,b]$ de $Y_\eta(t,\cdot)-Y_\xi(t,\cdot)$ es positivo y a lo sumo $4Q^{-50}$ en el acierto. Por [215, (4)] tiene ley $2(M-X)^+$, con $M$ el máximo de un browniano estándar con deriva $\eta-\xi$ en $[0,b-a]$ y $X$ exponencial independiente de tasa $2(\eta-\xi)$ si $\eta>\xi$. Condicionando en $M$, la probabilidad del intervalo positivo indicado es $O(h Q^{-50})$. Para parámetros coincidentes no hay error en los indicadores.

## 3. De la igualdad en el paisaje a un intervalo común

Consideremos una consulta con $\eta-\xi\ge h^{-1}$ y $b-a\ge h^{-1}$ y parámetros de módulo $\le2h$. Sean $p_{\zeta,y}$ las geodésicas del paisaje desde el horizonte inicial hasta $(y,t)$, para $\zeta=\xi,\eta$ e $y=a,b$. Son únicas en la lista por [214, §4]. En un corte determinista a distancia $v$ hacia atrás, $0<v\le t$, la posición tiene ley
$$
                 y+\zeta v+v^{2/3}\mathcal Z                      \tag{4}
$$
con $\mathcal Z$ de [215, (2)]. En efecto en ese corte el perfil reanclado es un browniano bilateral de deriva $2\zeta$ y varianza dos independiente del incremento posterior del paisaje, como en [214, (4)]. Se aplica [215, §2] en la duración restante. La variable $\mathcal Z$ tiene momentos de todo orden. Para verlo se compara en el máximo a duración uno la posición cero con $|x|\ge u$ usando [183, (2)] con constante $\le u$ y la cota $|B_2(x)|\le C u(1+|x|^{3/4})$ para el browniano de varianza dos. Esta última falla con costo $\le C e^{-c_0 u^2}$ por reflexión en intervalos diádicos. Para $u$ grande domina $x^2$ y la otra excepción también tiene cola de potencia arbitraria.

Por (4), con fallo $O_m(h^{-m})$ para cada $m$ fijo, se cumplen los tres controles siguientes.

* Los cuatro orígenes tienen módulo $\le h^{16}$.
* En el corte $t/2$ se tiene $p_{\xi,b}(t/2)<p_{\eta,a}(t/2)$. La diferencia entre centros en ese orden es al menos $t/(2h)-4h$, que es al menos $c_0h^{11}$ para $n$ grande, frente a la fluctuación de orden $h^8$.
* A distancia $v=h^{-12}$ hacia atrás se tiene $p_{\xi,b}(t-v)>p_{\eta,a}(t-v)$. La separación de destinos es $\ge h^{-1}$ mientras que la corrección determinista es $\le4h^{-11}$ y la escala de fluctuaciones es $h^{-8}$.

Si $I=1$ hay empate de las sumas de las cuatro consultas. Los dos caminos de las últimas dos condiciones se encuentran entre esos cortes. Intercambiando sus sufijos por el empate y la unicidad, también los exteriores $p=p_{\xi,a}$ y $w=p_{\eta,b}$ se encuentran allí. Recortamos las dos entradas a $[-h^{16},h^{16}]$. En el acierto esto preserva las cuatro consultas y la unicidad. Para aplicar [221, (1)] condicionamos sólo en los datos iniciales, independientes del paisaje, y usamos $\lambda=h^{-12}$, $A=h^{17}$ y los datos recortados. La restricción de los orígenes se ha usado para una inclusión y no para condicionar. El costo es a lo sumo $C h^{C}q^2\le C q$ al disminuir $\alpha$. Por tanto en $I=1$, salvo los fallos mencionados, $p,w$ coinciden en algún intervalo de longitud $d=q^3$.

## 4. El tramo común prohíbe masa discreta

Requerimos [214, (2)] para las cuatro consultas de cada prueba. El costo puede incluirse en $O(Q^{-2})$. Si $I_n=0$, dos óptimos exteriores en el modelo discreto no pueden tener ningún cobro en común por [215, §3]. Entre los orígenes ganadores tomamos uno cualquiera y para cada pareja de columnas usamos el óptimo de semilla elegido como en [213]. Estas elecciones son óptimas para el dato de entrada respectivo por aditividad. La aproximación de [214] vale para todas ellas. Las columnas de ambas puntas están en $[-(Kt)^2,(Kt)^2]$ por el recorte del §3 y dicha aproximación.

Partimos el tiempo normalizado en una malla de paso $d/4$ desde cero. Cada intervalo común del §3 contiene uno de longitud $d/2$ con puntas en esa malla. Para cada uno de esos tramos prefijados aplicamos [213, (1)] con
$$
        K'=Kt,\qquad W'=nt^{2/3},\qquad S'=Dt^{1/3},\qquad
        l=d/(2t),\qquad J=\lceil q^{-4}\rceil .
$$
Aquí $K'\le\ell^{4\nu+10}$ y $\log^2 K'\le J\le(K')^{\delta_0}$, $l\ge(K')^{-\delta_0}$. La unión cuesta $O(t q^{-3}(K')^{-20\delta_0})=O(q^2)$. Las mallas y sus subdivisiones de cada ensayo son deterministas.

Con fallo de potencia arbitraria en $h^{-1}$ se tienen para todas las curvas límite consideradas las cotas
$$
      \sup |p|+\sup |w|\le C h^C,\qquad
      |p(u)-p(u')|+|w(u)-w(u')|\le C h^C q^2
                                      \quad (|u-u'|\le d).
$$
En efecto se imponen la cota de orígenes del §3 y la de [183, (2)] con constante $\le h$, y se usa la prueba del primer control en [221, §3]. El logaritmo $\log(1/q)$ se absorbe en $h$ para $n$ grande.

En el tramo elegido de longitud $d/2$, al normalizar los dos caminos discretos por $n$ y restar el avance nominal, los dos están a distancia mutua $\le C Q^{-1}$ en todos los tiempos. Así se cumple la condición de banda de [213] por $n h^C=o(W'(K')^{\delta_0})$ y se cumple la de separación porque
$$
             W'(l/J)^{2/3}\asymp n q^{14/3}\gg n Q^{-1}.
$$
El premio centrado del rival (el segundo camino) en el tramo es por lo menos $-C D h^C q$. En efecto maximiza entre sus propias puntas. En las unidades de [209, (2)] la duración es $d/2$, el desplazamiento es $\le C h^C q^2+C Q^{-1}$, y el radio de posiciones es $\le C h^C$. Tomamos como coordenada exacta del sitio $i$ a tiempo normalizado $u$ el valor $(i-Ku)/n$. La malla de prueba no contiene marcas casi seguramente. El valor centrado se acota con [209] simultáneamente para todas esas posiciones, usando [183, (2)] y la parábola, pues las consultas caen en $\mathcal D_{R/2}$ y $R^{-4}\le q$. El fallo de comparación queda incluido en el de [214] o en $O(R^{-100})$.

Pero (1) de [213] obliga, por la disjunción de los cobros, a que dicho premio sea estrictamente menor que
$$
                -d_0 S' l^{1/3} J^{2/3}\le -c_0 D q^{-5/3}.
$$
Es incompatible con la cota inferior al tomar $\alpha$ suficientemente pequeño. Se ha usado un número fijo de restricciones $h^C q\to0$, con exponentes que se fijan en las cotas polinómicas antes de elegir $\alpha$. Las constantes en $O_m(h^{-m})$ se fijan después. Así queda excluido $I=1,I_n=0$ para las consultas separadas, con costo $O(h^{-10})$ por consulta además de los fallos conjuntos de §§2 y 4.

## 5. Intervalos arbitrariamente pequeños

Para cada consulta original, si alguna de las dos longitudes es menor que $h^{-1}$ se la aumenta hasta $h^{-1}$ dejando fijo el extremo izquierdo. Se incluye la consulta ampliada en las listas iniciales. Todos los índices y posiciones quedan en $[-2h,2h]$. En el modelo discreto y en el horizonte el indicador de igualdad sólo puede disminuir al ampliar los dos intervalos. Para el horizonte se usa el orden de incrementos simultáneo de la familia en la lista finita, que resulta también de [215, (4)]. Así, si para la consulta ampliada coinciden los indicadores y el continuo vale uno, coinciden en la original.

La probabilidad de valor cero en el continuo ampliado es $\le C h^{-3/8}$ para una consulta que necesitó ampliación. En efecto por [215, (5)]
$$
           1-S_*(z^2)\le C z\qquad (z\ge0),
$$
por reflexión y $1-e^{-u}\le u$ para $z\le1$, y por la cota trivial para $z>1$. Se aplica con $z$ igual a la separación ampliada de índices por la raíz de la longitud espacial ampliada. Como los parámetros originales eran de módulo $\le h^{1/32}$, ese producto es $\le C h^{-3/8}$ si una de las dos longitudes ampliadas es $h^{-1}$. Sumando los costos en $O(B)$ consultas se obtiene un error $O(B^{-4})$ en (1). La evolución usada aquí termina en el corte de observación y el acoplamiento de ese corte admite relojes nuevos independientes hacia adelante. La fórmula (2) se sigue por la ley del horizonte.

Esta prueba sustituye el agotamiento cualitativo de intervalos de contacto en [215, §3] por [221]. Su dependencia en el cap. 175 de la línea superior es la indicada en [221, §4]. Ninguna estimación de encuentros o saltos en los relojes de densidad fija se usa en el paso discreto. En particular el factor $q^{-5/3}$ compara dos premios de los relojes de este modelo, en la escala $D=\sqrt{\ell n/2}$.
