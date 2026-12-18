# Velocidad de propagación de las innovaciones y costo de traslación

**Resultado bajo (CU).** No se puede separar estrictamente el ínfimo de (CostoTraslado) de [compresión de innovaciones](compresion_innovaciones.md) §8 por encima de $1-v'(r)$. Esto vale a fase uno, con funciones reales, también al exigir centrado con historias suficientemente distantes. A diferencia de [obstrucción al traslado](obstruccion_traslado.md) §§1–6, la prueba no necesita la potencia cúbica. Usaremos el balance de energía de su §2, que es independiente de esa potencia.

## 1. Enunciado

En la recta y en equilibrio ordinario a pendiente $r$, sean $\tau_j$ el traslado que suma $j$ a los índices, $C_i$ la historia de incrementos de la fila $i$ hasta tiempo cero, $\eta_i=\eta_i(0)$ y $c=v'(r)$. Las constantes pueden tomarse uniformes en un compacto interior de pendientes con margen para las comparaciones de (CU). Tomamos $d\ge1$ y $n\ge d+10$ enteros, admitiendo también $n=\infty$. Sean
$$
 \Pi_i=\mathbb E[\ \cdot\mid \eta_j,\ j\ge i,\ C_j,\ j\ge i+n],
 \qquad Q_i=I-\Pi_i,\qquad D_i=\Pi_i-\Pi_{i+1},
$$
omitiendo las historias si $n=\infty$. Miramos funciones reales $F=D_0 F$ con momentos de todos los órdenes, y evaluamos las diferencias $\partial_i$ tras la actualización en $i$ conservando las historias distantes. A fase uno el costo es
$$
  \mathsf D_{d,1}(F)=\|F-\partial_0\tau_1 F\|_2^2
          +\sum_{\ell=1}^d
             \left\|\partial_\ell\sum_{j=1}^{\ell+1}\tau_j F\right\|_2^2.
$$
Entonces
$$
 \boxed{\displaystyle
        \inf_{0\ne F=D_0 F}\frac{\mathsf D_{d,1}(F)}{\|F\|_2^2}
                         \le 1-c .}
\tag{VelocidadTraslado}
$$
En particular $\beta_{d,L}(r)\le1-c$ para cada $L\ge d+1$ en la definición de la referencia, por $n=\infty$. Para $n<\infty$ el centrado exige que la media sea cero dados **a la vez** los gradientes desde uno y las historias desde $n+1$.

La familia que construimos utiliza el semigrupo físico $P_s$ del perfil de gradientes. Con $X_j=\eta_j-r$ y $T$ grande, ponemos $N=\lfloor T\rfloor$ y
$$
          U=\frac1N\sum_{b=0}^{N-1}\sum_{j=1}^N X_{j+b}.
$$
Bastan funciones
$$
                   F=\tau_{-i}D_i P_s U,\qquad 0\le s\le T,
                         \quad |i|\le 4T .
\tag{FamiliaTraslado}
$$
Más precisamente, sea $p_0\in(2,3)$ una potencia previa de [G] (Pol), $\nu=2/(p_0+1)<2/3$, $\xi=(p_0+1)/(2p_0)$, con $1/\xi=2-\nu$. Para cada $\epsilon>0$, cuando $T$ es suficientemente grande, existe un miembro no nulo de (FamiliaTraslado) con cociente $\le1-c+\epsilon$. El umbral es uniforme en
$$
                 1\le d\le T^\gamma,\qquad n\ge d+10,
                 \quad 0\le\gamma<(2-3\nu)/5 .
$$
Se admite que el miembro dependa de $r,d,n,T$. Esta escala de tiempo no tiene por qué coincidir con una escala que figure en otro criterio.

## 2. El balance para un predictor a tiempo $s$

Escribamos $u=P_s U$ y, con dependencia en $s$ implícita,
$$
 \begin{aligned}
      y_i&=\|Q_{i+1}u\|_2^2,\qquad F_i=\tau_{-i}D_i u,
        \qquad y_i-y_{i-1}=\|F_i\|_2^2,\\
      p_{i,\ell}&=\partial_{i+\ell}\Pi_{i+1}u,\qquad
      B_i=\|D_i u-p_{i,0}\|_2^2+\sum_{\ell=1}^d\|p_{i,\ell}\|_2^2 .
 \end{aligned}
$$
Para $0<a<1/2$ se cumple
$$
 y'_i\le(1+2a)\|F_i\|_2^2-(1-2a)B_i
                 +a^{-1}\sum_{\ell=0}^d\|\partial_{i+\ell}u\|_2^2 .
\tag{EvolucionTraslado}
$$

En efecto, $U$ está en el dominio del generador $\mathcal L$ por compensación de los relojes en un número finito de sitios y fuerte continuidad. Se tiene $u'=\mathcal L u$ en segunda norma y $u$ tiene momentos de todos los órdenes por contracción. Aplicamos (EnergiaDerecha) de [obstrucción al traslado](obstruccion_traslado.md) §2 trasladada a $i$ con $Q=Q_{i+1}$. Recordemos que al calcular la derivada del producto con $Q_{i+1}u$, el cambio de $\Pi_{i+1}u$ contribuye sólo a través de la marca en $i$. En ausencia de esa marca, los datos del semieje, incluidas las historias, evolucionan autónomamente con relojes independientes. La medida de cada cambio terminal usado tiene densidad en segunda norma por (HistoriaRemota) de [amplitud en el borde](amplitud_borde.md) §8.2, pues incluso en $i+d$ se dispone del margen de filas requerido. Con $e$ el límite de la media del incremento cuadrático por unidad de tiempo en el proceso ampliado, queda
$$
  y_i'=2\langle Q_{i+1}u,\mathcal L u\rangle
   =-e(Q_{i+1}u)+2\langle D_i u,p_{i,0}\rangle,
 \qquad e(Q_{i+1}u)\ge
        \sum_{\ell=0}^d\|\partial_{i+\ell}u-p_{i,\ell}\|_2^2 .
$$
Usamos $-\|x-p\|^2\le -(1-a)\|p\|^2+a^{-1}\|x\|^2$ y
$\sum_{\ell=0}^d\|p_{i,\ell}\|_2^2\le2 B_i+2\|F_i\|_2^2$. Completar el cuadrado da (EvolucionTraslado).

Para el último costo se dispone de
$$
 \int_0^T\sum_{j\in\mathbb Z}\|\partial_j u\|_2^2\,ds
               \le\|U\|_2^2-\|P_T U\|_2^2\le C T^{2\nu}.
\tag{DisipacionTraslado}
$$
Basta aplicar la cota de energía a la función del perfil $u$, sin historias y con todo subconjunto finito de filas, usando $e(u)=-2\langle u,\mathcal L u\rangle$. Se integra, se pasa al límite por monotonía y se usa [F] (EspP).

## 3. Pasar a una misma innovación

Para $I_T=\{i\in\mathbb Z:|i|\le 4T\}$ y todo $s\le T$ se tiene
$$
  \sum_{i\in I_T}\left|
      \sqrt{B_i}-\sqrt{\mathsf D_{d,1}(F_i)}
                          \right|^2\le C d^5 T^{2\nu-1}.
\tag{UnSitioTraslado}
$$
En efecto, para $0\le\ell\le d$, telescopar las proyecciones da
$$
       \tau_{-i}p_{i,\ell}
         =\partial_\ell\sum_{j=1}^{\ell+1}\tau_j F_{i+j}.
$$
La actualización de $i+\ell$ deja fijos los datos desde $i+\ell+2$. Para sustituir cada $F_{i+j}$ por $F_i$ usamos
$$
   F_{i+j}-F_i=D_0\tau_{-i}(\tau_{-j}-I)u,\qquad
   \|(\tau_{-j}-I)u\|_4\le C j T^{\nu-1}.
$$
La segunda cota se sigue por conmutación con $P_s$, contracción y suma sobre $j$ desplazamientos. En un solo desplazamiento la prueba $U$ cambia por la diferencia de dos sumas de largo $N$ dividida por $N$, con la cota de (EspP). Por (HistoriaRemota) y Hölder, $\|\partial_\ell\tau_j(F_{i+j}-F_i)\|_2\le C j T^{\nu-1}$. Al sumar en $j$ y luego sumar los cuadrados en $\ell$ e $i$ se obtiene (UnSitioTraslado) por desigualdad triangular en el espacio producto. La estimación vale también con los signos y el término $F_i$ que aparecen para $\ell=0$. Los productos y normas integrados en $s$ son medibles. Por ejemplo la continuidad en cuarta norma de $u$ sale de la de segunda norma y momentos mayores uniformes a $T$ fijo, y las diferencias pedidas pasan a segunda norma por la densidad.

## 4. Qué velocidad permitiría una separación estricta

Supongamos, para un $T$ grande y los $d,n$ elegidos, que
$$
       \mathsf D_{d,1}(F_i)\ge(1-c+\epsilon)\|F_i\|_2^2
              \quad(i\in I_T,\ 0\le s\le T).
\tag{ExcesoTraslado}
$$
Podemos reducir $\epsilon$ de modo que $0<\epsilon<c/2$ y después elegir $a>0$ suficientemente pequeño según $\epsilon$. De (EvolucionTraslado) y (UnSitioTraslado) resulta
$$
      y'_i(s)\le (c-\epsilon/2)(y_i-y_{i-1})+R_i(s),\qquad
       \int_0^T\sum_{i\in I_T}R_i(s)\,ds\le C_\epsilon d^5 T^{2\nu}
\tag{VelocidadMenor}
$$
para $R_i\ge0$. En efecto se usa
$B_i\ge(1-a)\mathsf D_{d,1}(F_i)-a^{-1}|\sqrt{B_i}-\sqrt{\mathsf D_{d,1}(F_i)}|^2$.
El coeficiente que queda de $y_i-y_{i-1}$ es a lo sumo
$1+2a-(1-2a)(1-a)(1-c+\epsilon)\le c-\epsilon/2$. El error con las diferencias de $u$ cuesta en la integral a lo sumo $C_a(d+1)T^{2\nu}$ por (DisipacionTraslado).

Se tiene $y_i(0)=0$ para todo $i\le0$ porque $U$ es medible en los gradientes desde uno, y $y_i(s)\le C T^{2\nu}$ en todos los sitios y tiempos. Consideramos los pesos
$$
        w_i(s)=\frac1{1+\exp\{\theta(i+v_*s)\}},
              \qquad v_*=c-\epsilon/4,
$$
con $\theta>0$ suficientemente pequeño según $\epsilon$. Como
$w_i-w_{i+1}\le (e^\theta-1) w_i(1-w_i)$, se tiene
$$
                -w'_i\ge (c-\epsilon/2)(w_i-w_{i+1}).
$$
Por (VelocidadMenor), al derivar $\sum_{i\in I_T}w_i y_i$ y sumar por partes se cancelan los costos interiores salvo los $R_i$. El costo del extremo izquierdo tiene signo favorable. En el extremo derecho $b=\lfloor4T\rfloor$ sólo se agrega a lo sumo $w_{b+1}y_b\le C T^{2\nu}e^{-4\theta T}$. 
En el instante inicial el costo es $\le C_\theta T^{2\nu}$ por la suma de los pesos en índices positivos. Integrando obtenemos
$$
               \sum_{i\in I_T}w_i(T)y_i(T)\le C_\epsilon d^5 T^{2\nu}.
\tag{FugaTraslado}
$$

## 5. Un tubo de relojes que el semieje no ve

Ahora usamos la potencia previa para producir un minorante que contradice (FugaTraslado). Elegimos $\alpha>0$ pequeño de modo que
$$
            2\nu+5\gamma< 1/\xi-\alpha,\qquad S=T^{1/\xi-\alpha}\gg T.
$$
Para todos los índices
$$
           -cT+\epsilon T/16\le i\le -cT+\epsilon T/8
\tag{IntervaloTraslado}
$$
se cumple
$$
                  y_i(T)=\|Q_{i+1}P_T U\|_2^2\ge c_\epsilon S/T .
\tag{RuidoTraslado}
$$
Recordemos que $P_TU$ es la predicción del observable a tiempo $T$ dado el perfil completo de tiempo cero. En esta prueba $S$ es una duración anterior al tiempo cero. Usaremos la banda
$$
       \mathcal B=\left\{(k,-u): S\le u\le 2S,\
                   |k+c(T+u)|\le b T\right\},
                  \qquad b=\epsilon/256 .
$$
Sea $Z$ el número de marcas en $\mathcal B$ menos su media. Su segunda norma al cuadrado es $\asymp_\epsilon S T$, y su cuarta norma es a lo sumo $C\sqrt{ST}$. Como los relojes futuros son independientes del pasado,
$$
        \langle P_TU,Z\rangle=\mathbb E[U(\eta(T))Z]\ge c'_\epsilon S.
\tag{SenalTraslado}
$$

Para justificar el minorante, anclamos las alturas a tiempo $-2S$ y recordamos que el observable a tiempo $T$ es el promedio en $0\le j<N$ de
$h_j(T)-h_{j+N}(T)-rN$.
Por Mecke la covarianza con $Z$ para una sola altura $h_j(T)$ es
$$
      \int_S^{2S}\ \sum_{k:\ (k,-u)\in\mathcal B} a_{j-k}(T+u)\,du ,
$$
con la respuesta media a la inserción $a_m$ de [flujo de inserción](flujo_insercion.md) §1, igual a cero para $m<0$. A cada tiempo de inserción, el perfil ordinario anterior es independiente de los relojes posteriores y las constantes de anclaje se cancelan en la diferencia de alturas. Por (FlujoInsercion) y (TuboInsercion) de aquella nota, la suma sobre todos los $k$ es $v(r)$ y la masa a distancia mayor que $bT/4$ del centro $j-c(T+u)$ es $O_{\epsilon,l}(T^{-l})$ para cada $l$ fijo. En efecto $(T+u)^\xi/T=O(T^{-\alpha\xi})$. Así la suma restringida vale $v(r)+o(1)$ para $0\le j\le bT/2$, es siempre no negativa y para $N\le j<2N$ es $o(1)$. Esto prueba (SenalTraslado).

En cambio para $i$ de (IntervaloTraslado),
$$
                   |\langle\Pi_{i+1} P_T U,Z\rangle|
                               \le C_{\epsilon,l} T^{-l}
                      \qquad(l\ \text{fijo}).
\tag{InvisibleTraslado}
$$
Para verlo remuestreamos los relojes de $\mathcal B$ con una copia independiente, conservando todos los demás y el perfil y las historias al tiempo $-2S$. Se evalúa la misma función de los datos del semieje derecho, ahora sobre el dato copiado, de ley ordinaria e independiente de $Z$.

En ambos ambientes se aplica [G] (TubM) a un óptimo hacia $(i,0)$ desde $-2S$, con tolerancia $bT$ respecto del centro $i-cu$ a tiempo $-u$. La probabilidad de incumplimiento es $O_{\epsilon,l}(T^{-l})$ a todo orden, por el mismo margen de escalas. En el éxito estos dos óptimos están estrictamente a la derecha de la banda en toda su duración.
En cada ambiente existe entonces un óptimo que evita la banda hacia cada fila $j\ge i$ a cada tiempo de $[-2S,0]$. En efecto al terminar el camino hacia el destino anterior, su sitio es débilmente mayor que el del camino hacia $(i,0)$ a ese tiempo. Por cruce, intercambiando prefijos hasta el último encuentro si hace falta, se puede tomar el camino hacia el otro destino débilmente a la derecha. Se aplica a todos los tiempos racionales y a los extremos, lo que basta por continuidad a derecha. Los valores de estos óptimos se preservan al pasar al otro ambiente, pues el perfil inicial y los relojes utilizados son idénticos y los caminos permanecen del mismo lado de la banda. Usando las dos orientaciones se preservan por tanto todas las alturas desde la fila $i$ y en particular todos los datos de $\Pi_{i+1}$, incluidas las historias. Es el argumento de protección de [objetivo.md](objetivo.md) §32.3, aplicado en dos ambientes de ley ordinaria.

La cuarta norma del predictor y de su copia es $\le\|U\|_4\le C T^\nu$ por (EspP). Hölder con la cuarta norma de $Z$ y la raíz de la probabilidad de fallo prueba (InvisibleTraslado). Restando de (SenalTraslado) y usando Cauchy–Schwarz con $\|Z\|_2$ se concluye (RuidoTraslado).

## 6. Conclusión y alcance

Los índices de (IntervaloTraslado) pertenecen a $I_T$ y tienen pesos a tiempo $T$ al menos $1/2$. Hay al menos $c'_\epsilon T$ de ellos. Por (RuidoTraslado),
$$
        \sum_{i\in I_T} w_i(T)y_i(T)\ge c''_\epsilon S ,
$$
incompatible con (FugaTraslado) cuando $T$ es suficientemente grande por la elección de $\alpha$. Esto descarta (ExcesoTraslado) y demuestra (VelocidadTraslado).

La prueba da funciones para cada costo de ancho finito, con $s,i$ elegidos antes de observar el perfil. No garantiza que su segunda norma sin normalizar sea grande, ni que correspondan a un descuento espacial fijado por un récord, ni una desigualdad inversa para el ínfimo. El (Objetivo) de [I] permanece abierto.


## 7. Valor exacto en el caso local rígido

**Resultado condicional en una sola pendiente.** En la dirección inversa consideramos la hipótesis de [compresión de innovaciones](compresion_innovaciones.md) §9. Sea $F$ función de $\eta_{0:r_0}$, centrada dados todos los gradientes desde uno, de segunda norma positiva finita. Suponemos que para la misma función y la misma fase $|\lambda|=1$ a todos los radios se tiene $\sup_d\mathsf D_{d,\lambda}(F)<\infty$. Entonces, bajo (CU),
$$
          \boxed{\displaystyle
             \lambda=1,\qquad
             \mathsf D_{d,1}(F)=(1-c)\|F\|_2^2
                               \qquad(d\ge r_0+1).}
\tag{LocalExacto}
$$
No se presupone acotación de $F$. Las funciones de §1 pueden variar con el radio y usar datos infinitos, por lo que la hipótesis de este apartado es adicional.

Por (DiferenciaFinita) y (RegularidadDiferencia) de la referencia resulta $\lambda=1$ y, tras dividir $F$ por una constante no nula,
$$
       F=X_0+g-\tau_1 g,
$$
con $g$ centrada función de $\eta_{0:r_0-1}$, de todos los momentos y cero si $r_0=0$. Podemos tomar esta versión de $F$ y $g$ reales. En efecto las sumas de las partes imaginarias de $m$ trasladadas sucesivas de $F$ tienen segunda norma $\sqrt m\|\operatorname{Im}F\|_2$ por ortogonalidad, pero están acotadas por $2\|g\|_2$ por telescopado. Basta entonces reemplazar $g$ por su parte real.

Escribamos $\chi=\|F\|_2^2$ después de normalizar así, $K_i=k_i-v(r)$, $k_i=f(\eta_i)$ y $q=\mathbb E k_i^2$. Sea
$$
       L_m=\sum_{j=-m+1}^0\mathbb E[X_j K_0],
       \qquad R_m=\sum_{j=1}^m\mathbb E[X_j K_0].
$$
La letra $R_m$ en este apartado designa una suma de covarianzas. Se tiene
$$
             L_m-R_m=q,\qquad \lim_{m\to\infty}(L_m+R_m)=c\chi.
\tag{FlujoLocal}
$$
La primera igualdad se obtiene compensando el cuadrado de $\sum_{j=1}^m X_j$ bajo su ley estacionaria. Las dos marcas de los extremos dan deriva $2(R_m-L_m)$ y corrección cuadrática $2q$ en esperanza. Ambos límites existen, pues en $L_m$ al sustituir los $X_j$ por $\tau_j F$ sólo sobrevive $j=0$ y las diferencias con $g$ telescopan, con el término lejano tendiendo a cero por mezcla espacial. Usamos aquí y abajo que los gradientes en equilibrio ordinario se realizan como función de los relojes pasados según [A], por lo que la mezcla también vale para incrementos de corrientes en intervalos de tiempo fijos.

### 7.1. Dos corrientes lejanas

Para demostrar el segundo valor de (FlujoLocal) ponemos $J_i(s)=h_i(s)-h_i(0)-v(r)s$, con $J_i(0)=0$. Denotamos por $X_j(s)$ los gradientes centrados a tiempo $s$. Para $t\ge1$,
$$
       \left\|J_i(t)-\sum_{j=i-\lfloor ct\rfloor+1}^i X_j(0)\right\|_2
                  \le C t^{1/p_0},\qquad \|J_i(t)\|_2\le C_F\sqrt t .
$$
Se usa (ViajeActividad) de [borde de actividad](borde_actividad.md) §3 a la potencia previa, y que una suma en $m$ sitios de los gradientes centrados sólo difiere en dos evaluaciones de $g$ de la suma de las innovaciones ortogonales.

Para $t=2^a$ con $a$ entero creciente y $m=2t$, afirmamos para ambos signos que
$$
           \mathbb E\int_{(0,t]}J_{\pm m}(s-)\,dJ_0(s)=o(t).
\tag{TrianguloCorrientes}
$$
Entendemos la integral trayectoria a trayectoria. Se divide el triángulo temporal en pares de mitades diádicas. A cada intervalo de longitud $2h$ con $h=1,2,4,\ldots,t/2$ corresponde el producto del incremento de $J_{\pm m}$ en la primera mitad por el incremento de $J_0$ en la segunda. También quedan $t$ triángulos de duración uno, sobre los que se toma el incremento desde el inicio de la celda para el integrando.

Por estacionariedad temporal basta estudiar cada tipo empezando en cero. El costo medio con signo de un triángulo de duración uno tiende a cero al hacer $m\to\infty$. Por compensación es
$$
         \int_0^1 \mathbb E[J_{\pm m}(s)K_0(s)]\,ds ,
$$
con convergencia por mezcla y dominación por los momentos en una unidad. Para cada $h$ fijo el costo medio de un producto de mitades también tiende a cero por mezcla.

Uniformemente para los $h$ considerados, el módulo de la media de cada producto es a lo sumo $C_F h^{1/2+1/p_0}$. En efecto, en $J_{\pm m}(h)$ aplicamos la aproximación espacial a tiempo inicial recién indicada. En $J_0(2h)-J_0(h)$ la aplicamos **por separado** a los dos tiempos finales usando el mismo perfil inicial. Los intervalos de gradientes de ambas aproximaciones son disjuntos, pues $m=2t$ y $2h\le t$. Al pasar a las sumas de las trasladadas de $F$ se paga sólo $O_F(1)$ en segunda norma por los extremos, y el producto de las dos sumas tiene media cero por ortogonalidad. Esto da el costo afirmado por Cauchy–Schwarz. Tras multiplicar por $t/(2h)$ y dividir por $t$ los mayorantes son sumables sobre $h$ diádicos pues $p_0>2$. Se concluye (TrianguloCorrientes) por convergencia dominada.

Tomamos $S(s)=\sum_{j=-m+1}^{m} X_j(s)$. La aproximación espacial al tiempo $t$ y la ortogonalidad dan
$$
             \mathbb E[S(0)J_0(t)]=\chi\lfloor ct\rfloor+o(t),
$$
pues los sitios de la aproximación de $J_0(t)$ están incluidos en el intervalo de $S(0)$. Por otra parte $S(s)-S(0)=J_{-m}(s)-J_m(s)$. Al compensar e invocar (TrianguloCorrientes),
$$
       t(L_m+R_m)
       =\mathbb E\int_{(0,t]} S(s-)\,dJ_0(s)
       =\mathbb E[S(0)J_0(t)]+o(t).
$$
Esto termina la prueba de (FlujoLocal).

### 7.2. Cálculo del costo

Sea $H=\tau_1g$ y pongamos $Y_m=\sum_{j=-m+1}^0 X_j-H$. Para la marca en cero se tiene $\partial_0\tau_1 F=k_0+\partial_0 H$, mientras que para $\ell\ge1$,
$$
              \partial_\ell\sum_{j=1}^{\ell+1}\tau_j F
                        =\partial_\ell H
$$
por telescopado y conservación. En particular la lista se anula a partir de $\ell>r_0$. La energía estacionaria de $Y_m$ es
$$
  q+\|k_0+\partial_0 H\|_2^2+
           \sum_{\ell\ge1}\|\partial_\ell H\|_2^2
        =2\langle Y_m,K_0+\mathcal L H\rangle
                    -2\langle Y_m,K_{-m}\rangle .
$$
En efecto los cambios fuera del soporte de $H$ son sólo en los dos extremos de la suma, y $\mathcal L Y_m=K_{-m}-K_0-\mathcal L H$. La igualdad es compensación del cuadrado para una función local. Sus cambios son integrables a todos los órdenes por (PalabraTerminal).

En el primer producto usamos $Y_m=\sum_{j=-m+1}^0\tau_j F-\tau_{-m+1}g$. Sólo aporta $j=0$ entre las innovaciones por centrado, y el término de $g$ tiende a cero por mezcla. En la deriva de $H$ sólo contribuye contra $F$ el término de la marca en cero. Por tanto el primer producto tiende a $\langle F,k_0+\partial_0 H\rangle$. El segundo difiere de $R_m$ en un costo que tiende a cero por mezcla. Para $d\ge r_0+1$ esto da
$$
            \mathsf D_{d,1}(F)=\chi-q-2\lim_m R_m
                            =(1-c)\chi
$$
por (FlujoLocal). Deshaciendo la normalización se obtiene (LocalExacto).

El argumento identifica el costo de cualquier solución local rígida, sin establecer su existencia ni una cota inferior para todas las pruebas de (VelocidadTraslado).


## 8. El perfil de una predicción a tiempo del récord

**Resultado en fallo de potencia.** Volvemos al problema con todos los gradientes a la derecha y, opcionalmente, las historias desde $n$ como en §1, con $n\ge d+10$. No se hace la hipótesis local de §7. Usamos un récord de fallo de [I] a potencia $p\le3$, ley ordinaria en $r=\rho$, $c=v'(r)$ y parámetros $t,H,R=\sqrt{tH}$ de (EscBi). El ancho del costo se denota por $d$. Ponemos
$$
      a=-\log(1-1/(D R)),\qquad z=e^{-a/c},\qquad
      S=\sum_{j\ge0}z^j X_{-j},\quad M=D_0 S ,
$$
con $D$ constante grande fija de [objetivo.md](objetivo.md) §47.1. Las constantes pueden depender del compacto ampliado y de $D$. Se tiene
$$
       \|M\|_2\asymp H/\sqrt R\longrightarrow\infty .
\tag{AmplitudPerfil}
$$
En efecto $S=X_0+z\tau_{-1}S$ da, como en (PruebaEspacial) de [obstrucción al traslado](obstruccion_traslado.md), $\|M\|_2^2=(1-z^2)\|Q_1 S\|_2^2$. Por (EspBi) y Abel con partición en bloques de largo $\lfloor R\rfloor$, $\|S\|_q\le C_q H$ a todo orden fijo. El dato de $\Pi_1$ está contenido en $\mathcal T_0=\sigma(C_j:j\ge0)$ por (Cola) de [A]. Por (DescuentoEspacial) de [entropía del tándem](entropia_tandem.md) §11, $S$ difiere en segunda norma en $O(B_R)=o(H)$ de la corriente futura descontada $G_a(A_0)$ de la referencia. 
Su residuo dada $\mathcal T_0$ coincide con el residuo dado $C_0$ y tiene segunda norma $\asymp H$ por §47.1 de la nota citada. Esto demuestra (AmplitudPerfil).

Sea $\varphi:\mathbb R\to[0,\infty)$ suave, de soporte compacto en $(0,1)$ e integral uno. Escribimos
$$
      w_j=\frac{\varphi(j/R)}{\sum_k\varphi(k/R)},\qquad
      U=\sum_j w_j\tau_j S,\qquad A=\sum_j w_j z^j\asymp1.
$$
Si $N_s$ es un Poisson de media $cs$ independiente del sistema, definimos
$$
 \begin{aligned}
    \mathscr P_s&=\mathbb E_{N_s}\tau_{N_s}P_s,\qquad
          W=\frac1{\epsilon t}\int_{\epsilon t}^{2\epsilon t}
                          \mathscr P_s U\,ds,\\
    F_i&=\tau_{-i}D_i W \qquad(i\in\mathbb Z),\qquad
    \Delta=\tau_1-I ,
 \end{aligned}
$$
con $0<\epsilon<1/2$ fijo pequeño. Para perfiles indexados por $i$ usaremos $\Delta_i F_i=F_{i+1}-F_i$. Las constantes en lo que sigue son uniformes en $d,n$ en los rangos indicados. A cualquier orden entero fijo $k\ge0$,
$$
 \boxed{\begin{aligned}
   \sup_i\|\Delta_i^k F_i\|_2
           &\le C_k H R^{-k-1/2},\\
   \sup_{i\le0}\|F_i-A z^{-i} M\|_2
           &\le C\epsilon^{1/3} H R^{-1/2},\\
   \|(\mathcal L+c\Delta)\Delta^k W\|_2
           &\le C_k H/(\epsilon t R^k),\qquad
         e(\Delta^k W)\le C_k H^2/(\epsilon t R^{2k}).
 \end{aligned}}
\tag{PerfilTraslado}
$$
Para todo $1\le d\le R$ obtenemos la estimación puntual
$$
 \boxed{\displaystyle
    \mathsf D_{d,1}(F_i)\le (1-c)\|F_i\|_2^2+
          C_\epsilon\left\{\sqrt{R/t}+d/R\right\}H^2/R\qquad(i\in\mathbb Z).}
\tag{CostoPerfil}
$$
En particular para $\epsilon$ suficientemente pequeño las normas son comparables con $H/\sqrt R$ **simultáneamente** para $-R\le i\le0$. Los cocientes son entonces a lo sumo $1-c+o(1)$ en todo ese intervalo, para todo $d=o(R)$. El dato de la prueba es el de $\Pi_0$, con centrado dado el de $\Pi_1$. El parámetro $\epsilon$ puede elegirse suficientemente pequeño según un intervalo $-C_*R\le i\le0$ dado de antemano.

### 8.1. Una función de poca disipación

Las diferencias de los pesos tienen primera norma en los índices $\le C_k R^{-k}$ a orden $k$ por suavidad y normalización. En consecuencia
$$
        \|\Delta^k W\|_q\le\|\Delta^k U\|_q\le C_{k,q}H R^{-k}
$$
por contracción. El semigrupo $\mathscr P_s$ es el del observador de Poisson de [objetivo.md](objetivo.md) §42. Es fuertemente continuo en segunda norma, con generador $\mathcal L+c\Delta$ en el dominio de $\mathcal L$, pues el factor $\exp(cs\Delta)$ es uniformemente continuo, invertible y conmuta con el semigrupo. Por diferencia de integrales se obtiene
$$
       (\mathcal L+c\Delta)\Delta^kW
           =\frac1{\epsilon t}(\mathscr P_{2\epsilon t}
                           -\mathscr P_{\epsilon t})\Delta^kU.
$$
La deriva queda acotada como en (PerfilTraslado). La energía también, pues $2\langle f,\Delta f\rangle=-\|\Delta f\|_2^2$ y $e(f)=-2\langle f,\mathcal L f\rangle$.

Probamos que para $s\in[\epsilon t,2\epsilon t]$ y a cada orden fijo $k$,
$$
       \|\Delta^k(\mathscr P_s U-U)\|_2\le C_k\epsilon^{1/3}H R^{-k}
\tag{ViajePerfil}
$$
desde un índice suficiente según $\epsilon$. En efecto con $l=\lfloor cs\rfloor$ se tiene $\|\tau_l P_s S-S\|_2\le C B_s$. Antes de condicionar en el perfil inicial, la diferencia de los gradientes en el viaje es la diferencia de dos viajes de altura a lo largo de la característica. La suma de módulos de las diferencias de los pesos geométricos, completados por cero al otro lado, es dos. Por (CarBi) y suma por partes resulta el control, y $B_s\le C\epsilon^{1/3}H$ por (EscBi). Aplicando las diferencias a la lista de $w_j$ se obtiene la misma cota con factor $C_k R^{-k}$. El costo adicional del desplazamiento Poisson en la norma de (ViajePerfil) es a lo sumo
$$
       \mathbb E|N_s-l|\,\|\Delta^{k+1}U\|_2
                    \le C_k\sqrt t H R^{-k-1}
                    =o(HR^{-k}),
$$
pues $R^2=tH$. Se concluye (ViajePerfil), con la misma cota para $W-U$.

Para cualquier $V$ del perfil, por la prueba de (UnaInnovacion) de [obstrucción al traslado](obstruccion_traslado.md),
$$
                  \sup_i\|D_i V\|_2^2
                      \le 2\|V\|_2\|\Delta V\|_2 .
$$
Basta telescopar los cuadrados de las normas de la sucesión $D_0\tau_{-i}V$, usando ortogonalidad para sumar sus cuadrados y los de la sucesión de diferencias. Las diferencias de $F_i$ se obtienen aplicando a $W$ las potencias de $\tau_{-1}-I$ antes de $D_i$ y trasladando por $-i$. 
La desigualdad anterior da entonces la primera línea de (PerfilTraslado). Para $i\le0$ y $j\ge0$ los primeros $j-i$ sumandos de $\tau_j S$ ya son conocidos en el dato de $\Pi_{i+1}$, con lo cual
$$
                \tau_{-i}D_i\tau_j S=z^{j-i}M.
$$
Al promediar se obtiene $\tau_{-i}D_i U=A z^{-i}M$. La diferencia en $W$ en vez de $U$ cuesta $\le C\epsilon^{1/3} H R^{-1/2}$ por (ViajePerfil) con $k=0,1$ y la desigualdad de una innovación. Esto prueba la comparación del enunciado.

### 8.2. Energía de una proyección y suma de las marcas

Para $V=(\tau_{-1}-I)^k W$, sea $h_k=H/R^k$. La misma estimación de deriva y energía de (PerfilTraslado) vale para $V$ por traslación. Se tiene
$$
 \begin{aligned}
       2\langle Q_{i+1}V,\mathcal L V\rangle
          &= c\big(\|D_i V\|_2^2+
                         \|Q_{i+1}\Delta V\|_2^2\big)
                     +O_\epsilon(h_k^2/t).
 \end{aligned}
\tag{DerivaPerfil}
$$
En efecto $\|Q_{i+1}\tau_1 V\|_2^2=\|Q_i V\|_2^2
=\|Q_{i+1}V\|_2^2-\|D_i V\|_2^2$. Se desarrolla el cuadrado y se usa $\|V\|_2\le C_k h_k$ junto con la deriva de (PerfilTraslado). Las constantes de esta subsección también pueden depender de $k$.

Escribamos $p_{i,\ell}(V)=\partial_{i+\ell}\Pi_{i+1}V$. Por (EnergiaDerecha),
$$
  2\langle Q_{i+1}V,\mathcal L V\rangle
       =-e(Q_{i+1}V)+2\langle D_i V,p_{i,0}(V)\rangle.
$$
Como $\|p_{i,0}(V)\|_2\le \sqrt{e(Q_{i+1}V)}+\sqrt{e(V)}$ y $\|D_i V\|_2\le C h_k/\sqrt R$, por absorción se obtiene
$$
     e(Q_{i+1}V)+\overline e(\Pi_{i+1}V)+
                \sum_{\ell=0}^d\|p_{i,\ell}(V)\|_2^2\le C_\epsilon h_k^2/R.
\tag{EnergiaPerfil}
$$
Para la energía de $\Pi_{i+1}V$ basta la desigualdad triangular de los incrementos. En ese término $\overline e$ designa el límite superior de los cocientes cuadráticos, sin afirmar existencia del límite. La suma de marcas se controla por la misma desigualdad triangular aplicada a las listas de diferencias de $Q_{i+1}V$ y de $V$.

Para $V=W$ podemos retener el resto no negativo
$$
      J_{i,d}=e(Q_{i+1}W)
               -\sum_{\ell=0}^d
                   \|\partial_{i+\ell}Q_{i+1}W\|_2^2\ge0.
$$
La suma que se resta difiere de $\sum_{\ell=0}^d\|p_{i,\ell}(W)\|_2^2$ en $O_\epsilon(H^2/\sqrt{tR})$ por (EnergiaPerfil), la cota de energía de $W$ y Cauchy–Schwarz. En el término adicional de (DerivaPerfil) vale $\|\Delta W\|_2^2\le C H^2/R^2\le C H^2/t$. Completando el cuadrado se obtiene
$$
 \begin{aligned}
     \|D_iW-p_{i,0}(W)\|_2^2
              +\sum_{\ell=1}^d\|p_{i,\ell}(W)\|_2^2+J_{i,d}
        =(1-c)\|F_i\|_2^2+O_\epsilon(H^2/\sqrt{tR}).
 \end{aligned}
\tag{BalancePerfil}
$$

### 8.3. El mismo perfil en todas las diferencias interiores

Fijemos $V=(\tau_{-1}-I)W$. Para $0\le\ell\le d$ se tiene
$$
 \begin{aligned}
     \partial_\ell\sum_{j=1}^{\ell+1}\tau_j F_i
           -\tau_{-i} p_{i,\ell}(W)
       &=-\sum_{b=1}^{\ell+1}\tau_{b-i}
                           \partial_{i+\ell-b}\Pi_i V .
 \end{aligned}
\tag{ColasPerfil}
$$
En efecto por §3 en la segunda expresión de la izquierda se usan los $F_{i+j}$. Al sustraer, se escribe
$$
  F_i-F_{i+j}
     =-\sum_{b=1}^{j}
             \tau_{-i-j+b} D_{i+j-b}V .
$$
Se multiplica por la traslación $\tau_j$ y se agrupan los términos de $b$ fijo, cuyo traslado final común es $b-i$. La suma de las proyecciones para $j=b,\ldots,\ell+1$ es $\Pi_i-\Pi_{i+\ell-b+2}$. La última no ve la marca en $i+\ell-b$, lo que da (ColasPerfil). Se han usado identidades de funciones también después de la marca, admisibles por (HistoriaRemota).

En la lista $0\le\ell\le d$, cada $b$ fijo de la derecha cuesta en norma conjunta $\le C_\epsilon H R^{-3/2}$ por (EnergiaPerfil) con $k=1$ aplicada a $i-1$. Esto incluye la marca de borde en $\ell=b-1$. Por desigualdad triangular la norma total es $\le C_\epsilon d H R^{-3/2}$. El primer sumando de (BalancePerfil) incorpora $D_iW$ con el signo de borde. Comparando las normas cuadráticas por (EnergiaPerfil) a $k=0$ y usando $d\le R$ se concluye la versión con resto de (CostoPerfil),
$$
       \mathsf D_{d,1}(F_i)+J_{i,d}
          =(1-c)\|F_i\|_2^2+
                O_\epsilon\!\left(
                    \left(\sqrt{R/t}+d/R\right)H^2/R
                            \right).
\tag{PerfilConResto}
$$
El resto incluye la energía que queda fuera de las $d+1$ marcas contadas. No hemos probado que sea $o(H^2/R)$. Esta identidad y la desigualdad de §1 tienen alcances distintos. Aquí la escala de la norma de $F_i$ sin normalizar en un intervalo de longitud $R$ y la cota de deriva del perfil provienen del fallo de potencia. No se usó una separación estricta del ínfimo.


## 9. El perfil adjunto y el proceso del cono

**Resultado en fallo de potencia.** Conservamos $U,t,H,R,\epsilon$ de §8 y tomamos $n=\infty$ allí, de modo que las proyecciones sólo leen gradientes. Para la lista de transiciones de [cono inverso](cono_inverso.md) §§1–5 usaremos ahora $n$ como número de traslaciones y $u$ como duración total de las evoluciones del cono. En el semieje desde el sitio uno llamamos $V$ a la isometría de traslación en un sitio hacia la derecha, $\mathcal A$ al generador (GeneradorCono), $J$ al paso que elimina la primera entrada después de su marca y $K_s$ al semigrupo. Para el semigrupo con observador de §8 se define
$$
       W_*=\frac1{\epsilon t}\int_{\epsilon t}^{2\epsilon t}
                          \mathscr P_s^* U\,ds,\qquad
       G=\Pi_1 W_*,\qquad M_*=D_0 W_*,\qquad m=\|M_*\|_2.
$$
Los asteriscos en $W_*,M_*$ sólo indican el uso del semigrupo adjunto. Se cumple $m\asymp_\epsilon H/\sqrt R\to\infty$ y
$$
 \boxed{\begin{aligned}
   \|\mathcal A^*G\|_2+\|(V^*-I)G\|_2&\le C_\epsilon H/R,\\
   \|VG-G\|_2^2&=m^2+O_\epsilon(m^2/\sqrt R),\\
   -2\langle G,\mathcal A^*G\rangle
                   &=(1-c)m^2+O_\epsilon(m^2(1/\sqrt R+R/t)).
 \end{aligned}}
\tag{AdjuntoPerfil}
$$
Para todo producto ordenado determinista $T$ de $n$ traslaciones $V$ y de semigrupos $K_s$ de duración total $u$, se tiene
$$
 \boxed{\displaystyle
    \|T^*G-(V^*)^{n+\lfloor(1-c)u\rfloor}G\|_2
      \le C_\epsilon H\left\{\frac{1+\sqrt u}{R}+\frac ut\right\}.}
\tag{ConoPerfil}
$$
Con $L=n+u\le R$ se obtiene además
$$
 \begin{aligned}
    \|(T^*-I)G\|_2&\le C_\epsilon L H/R,\\
    2\langle G,G-TG\rangle&=m^2(n+(1-c)u)
                 +O_\epsilon\!\left(
                    m^2 L\left\{R^{-1/2}+R/t+\sqrt{L/R}\right\}\right).
 \end{aligned}
\tag{VarianzaPerfil}
$$
La segunda cantidad es la varianza del incremento del predictor entre los extremos de la lista. El primer control de (VarianzaPerfil) no requiere $L\le R$.

### 9.1. La deriva adjunta

Por estacionariedad en el perfil completo, el adjunto de $P_s$ predice el perfil inicial desde el final. Como $P_s$ conmuta con las traslaciones y éstas son unitarias en el perfil completo, $\mathscr P_s^*=\mathbb E_{N_s}\tau_{-N_s} P_s^*$. Los argumentos de §8.1 para (ViajePerfil) funcionan en sentido inverso. En efecto la comparación en segunda norma entre $\tau_{-\lfloor cs\rfloor}S$ del perfil inicial y $S$ del perfil final es la comparación directa antes de proyectar, usando una traslación de ambos. Se concluye para $\epsilon$ fijo pequeño
$$
 \begin{aligned}
      \|M_*-A M\|_2&\le C\epsilon^{1/3} H/\sqrt R ,\\
      \|\Delta^k W_*\|_q&\le C_{q,k} H/R^k,\qquad
      \|(\mathcal L^*+c(\tau_{-1}-I)) W_*\|_2
                                   \le C_\epsilon H/t .
 \end{aligned}
$$
Para el primer control se aplica de nuevo la desigualdad de una innovación. El último se deduce por diferencia de integrales en el semigrupo adjunto, fuertemente continuo por contracción y continuidad débil. En particular (AmplitudPerfil) da la afirmación sobre $m$.

Escribamos $B=\Pi_0(\tau_{-1}-I)W_*$. Entonces para toda prueba $f$ en segunda norma en el semieje,
$$
 \begin{aligned}
    \tau_{-1}G-G &= M_*+B,\qquad
                 (V^*-I)G=\Pi_1 B,\\
      \langle\mathcal A^*G,f\rangle
             &=\langle\mathcal L^*W_*,f\rangle
                           +\mathbb E[B f\circ\Phi_0].
 \end{aligned}
\tag{IntercambioPerfil}
$$
El primer par de identidades sale de $\tau_{-1}\Pi_1=\Pi_0\tau_{-1}$. Para la última, primero $f$ cilíndrica acotada, tenemos como en (AdjuntoCono) de la referencia
$$
 \begin{aligned}
  \langle G,\mathcal A f\rangle
   &=\langle G,\mathcal L f\rangle
              +\mathbb E[(\tau_{-1}G-G) f\circ\Phi_0]\\
   &=\langle W_*,\mathcal L f\rangle-\langle M_*,\partial_0 f\rangle
              +\mathbb E[(M_*+B) f\circ\Phi_0].
 \end{aligned}
$$
En el segundo paso $Q_1W_*$ es ortogonal a los cambios interiores y su proyección por $\Pi_0$ es $M_*$. Se cancelan los términos con $M_*$ por centrado.

La norma del funcional de la derecha de (IntercambioPerfil) es $\le C_\epsilon H/R$. Para el segundo sumando se usa $\|B\|_4\le C H/R$ y $\|f\circ\Phi_0\|_{4/3}\le C\|f\|_2$ por la densidad de tercera norma de (PalabraTerminal). 
Como en [cono inverso](cono_inverso.md) §2, el cálculo de cilindros implica pertenencia al dominio del adjunto. En efecto, se aplica la identidad a todas las potencias de $\mathcal A$ sobre el cilindro, aún cilindros acotados. La serie de §1 de aquella nota para $K_s f$, $s<1/2$, permite integrar entre cero y $s$ el producto del representante del funcional con $K_w f$ y da $\langle G,K_s f-f\rangle$. La identidad se extiende por densidad y se deriva en segunda norma en cero usando $K_h^*$ sobre el representante.

Así se prueba la primera línea de (AdjuntoPerfil). Para la segunda usamos $\|VG-G\|_2=\|\tau_{-1}G-G\|_2$, la primera identidad de (IntercambioPerfil) y $\|B\|_2\le C H/R$. Para la tercera ponemos $b=\|VG-G\|_2$ y $x^2=-2\langle\mathcal A^*G,G\rangle\ge0$. Usando $f=G$ en (IntercambioPerfil) y la deriva de $W_*$,
$$
       -x^2/2=(1-c)\langle B,G\rangle
                      +\mathbb E[B\partial_0G]+O_\epsilon(H^2/t),
         \qquad 2\langle B,G\rangle=-b^2.
$$
Se tiene $\|\partial_0G\|_2\le b+x$. En efecto por traslación $\|\partial_0G\|_2=\|G\circ J-VG\|_2$ y $\|G\circ J-G\|_2\le x$. Para esta última cota, el límite del segundo momento del incremento de $G$ por unidad de tiempo en el cono es $x^2$ por el dominio adjunto. Retenemos el suceso de una sola marca $J$ en el lapso. Bajo esa condición se converge en probabilidad al incremento $G\circ J-G$. Para justificarlo, en los cilindros basta la ausencia de marcas que afecten el prefijo, y para el control de aproximación por cilindros se procede como en (EnergiaDerecha).
La ley tras el salto $J$ tiene densidad de segunda norma acotada por $f\circ J=\tau_1(f\circ\Phi_0)$ y (PalabraTerminal). Para la marginal final en ese suceso, como subprobabilidad dividida por la duración, se tiene la dominación por el promedio de las imágenes de esa densidad bajo $K_s^*$ por Mecke en el reloj de $J$. Esto controla los errores de cuarta norma ordinaria y prueba la cota por semicontinuidad.

En particular $|x^2-(1-c)b^2|\le C_\epsilon(H^2/t+H(b+x)/R)$. Absorbiendo se deduce $x=O_\epsilon(m)$ y al volver a sustituir se obtiene la última fórmula de (AdjuntoPerfil).

### 9.2. Tiempos largos

Por (CompletarCono) y la realización de [cono inverso](cono_inverso.md) §5.1, denotando por $Z_0,Z_1$ los extremos de la lista,
$$
       (T^*G)(Z_1)
          =\mathbb E[(\tau_{-N}W_*)(\eta(0))\mid Z_1],\qquad
        N\sim n+\operatorname{Pois}(u),\quad Z_1=\eta_{1:\infty}(u).
$$
Esta identidad usa que el semieje de la entrada es el que comienza en $1-N$ y que, al dar los relojes futuros y ese semieje, queda determinado el de salida. El número de pasos $N$ es independiente del perfil inicial. Podemos reemplazarlo por $q=n+\lfloor u\rfloor$ a costo $\le C(1+\sqrt u)H/R$, por la primera diferencia espacial de $W_*$. No se afirma independencia de $N$ y el perfil final.

Después de esa sustitución la predicción en el semieje final es la evaluación de $\Pi_1\tau_{-q}P_u^*W_*$. Por la cota de deriva de §9.1,
$$
       \|\mathscr P_u^*W_*-W_*\|_2\le C_\epsilon uH/t.
$$
Pasar de la traslación Poisson del observador a $\tau_{-\lfloor cu\rfloor}$ en $\mathscr P_u^*$ cuesta otra vez $C(1+\sqrt u)H/R$. Por tanto se puede usar $\Pi_1\tau_{-n-\lfloor(1-c)u\rfloor}W_*$ a los costos de (ConoPerfil), incluyendo a lo sumo una unidad por redondeo. Para todo entero $j\ge0$ se tiene $\Pi_1\tau_{-j}W_*=(V^*)^j G$ por proyecciones anidadas. Esto concluye (ConoPerfil).

### 9.3. El incremento de la lista

El primer control de (VarianzaPerfil) sale por telescopado y contracción de los adjuntos, aplicando (AdjuntoPerfil) y usando integración para cada tramo continuo. Para la segunda línea se repite la cuenta de (AlternarCono) de la referencia con las nuevas derivas. Si $T'$ es un sufijo del producto, permitiendo un corte en un tramo continuo, sea $B(T')=2\langle G,G-T'G\rangle$ y $B_*$ el máximo de estos valores. Al anteponer una traslación, el incremento de $B$ difiere de $b^2$ en a lo sumo $2\|(I-V^*)G\|_2\sqrt{B_*}$. Al anteponer una evolución continua, la derivada del incremento difiere de $x^2$ en a lo sumo $2\|\mathcal A^*G\|_2\sqrt{B_*}$. Se usó $\|G-T'G\|_2\le\sqrt{B(T')}$ por contracción. Así
$$
          B_*\le C_\epsilon L(m^2+(H/R)\sqrt{B_*})
                         \le C'_\epsilon L m^2+B_*/2
                  \qquad(L\le R).
$$
Al volver a sumar hasta la lista entera, el error adicional es $O_\epsilon(m^2 L\sqrt{L/R})$. Esto termina (VarianzaPerfil).

