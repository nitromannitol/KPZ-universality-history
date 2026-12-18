# 10 · Una travesía alta frente a dos listas disjuntas

Para controlar el número de contactos entre ofertas vamos a forzar una travesía con premio alto en un bloque. La dificultad es asegurarse de que dos clases en competencia no puedan aprovecharla por separado. Calibraremos el premio mediante una optimización finita. Así la misma escala que garantiza la travesía descarta dos listas de marcas disjuntas con premios comparables, aun si se permite que salgan del bloque y vuelvan.

## 1. El umbral

Fijemos cualquiera de las dos reglas $U,V$ de (1.1) y §7.1. Sea $c$ de un compacto de $(-1,1)$, $h$ grande, $L=h^{11/10}$, $cL$ entero. Escribamos
$$
 b_h=(\log h)^{-102},\qquad B_h=h b_h,\qquad
 \mathcal T_a=\{(x,t):0\le t\le L,\ |x-ct|\le ah\}.
$$
Para una lista $\pi$ con puntas y tiempos especificados, denotemos el premio y la duración por $A(\pi)$ y $t(\pi)$, y pongamos $E(\pi)=A(\pi)-t(\pi)g(c)$.

**Lema 18.** Hay $S$ determinista que puede depender de la regla, con $S/h\to\infty$ y $S/L\to0$ uniformemente en $c$, tal que para cualquier $C_*$ fijo y $h$ suficientemente grande,
$$
 \begin{aligned}
  \mathbb P\{\exists\,\pi:(0,0)\to(cL,L),\
                    \pi\subset\mathcal T_1,\ E(\pi)\ge S\}
                                 &\ge e^{-1.1B_h},\\
  \mathbb P\{\exists\,\pi_1,\pi_2\text{ disjuntas, cuatro puntas en }\mathcal T_2,\
                    E(\pi_j)\ge S-C_*h,\ j=1,2\}
                                 &\le e^{-1.7B_h}.
 \end{aligned}
 \tag{10.1}
$$
La segunda probabilidad permite elegir todos los tiempos y sitios de las puntas. Sólo se pide disjunción de las marcas usadas.

## 2. Un programa de coste y premio

Sean $N=\lceil h^{11/20}\rceil$, $m=L/N$, $J_0=h^{3/4}$ y $p=R(c)$. Llamemos tipo $(j,d,a)$ a la existencia de una lista en tiempo $m$ desde cero de largo $j$, desplazamiento $d$ y premio $a$. Su coste $r$ es el logaritmo de la inversa de su probabilidad. Tomemos los tipos posibles con $j\le J_0$, incluso la lista vacía. Para una mezcla de ellos, denotando las medias por barras, definamos
$$
 X=N(\bar d-cm),\qquad Y=N(\bar a+p\bar d-mv(p)),\qquad D=N\bar r .
$$
Sea $S_*$ el máximo de $Y$ bajo $X=0$ y $D\le B_h$. Daremos dos construcciones que aportan margen al problema.

Primero, para $d/m$ en un compacto interior ligeramente mayor hay un tipo con $a\ge mg(d/m)-C m^{3/5}$ y $r\le C\log h$. En efecto, por (1.11), §7.1 y el cono (1.2) hay probabilidad total $\ge1/2$ distribuida entre una cantidad polinómica de tipos. Mezclando los dos redondeos del desplazamiento para obtener la media $cm$ y usando la Lipschitzianidad local de $g$, conseguimos
$$
             X=0,\quad Y\ge-C N m^{3/5}=-o(h),\quad D=o(B_h).
 \tag{10.2}
$$
Usando las velocidades $c\pm\epsilon$ con $\epsilon>0$ fijo pequeño se obtiene por el mismo coste $X=\pm\epsilon L$, $Y\ge-CL$.

Segundo, con $s=h^{1/40}$ y $\alpha=(\log h)^{110}/s$, construiremos una mezcla que da, para un $d_0>0$,
$$
                X=0,\quad Y\ge d_0\alpha L,\quad D=o(b_h\alpha L).
 \tag{10.3}
$$
Este coste puede superar el presupuesto. Lo decisivo es su pequeñez respecto de la ganancia.

## 3. Concentrar un cambio de intensidad

Para cada redondeo $d$ de $cm$ hay, con probabilidad tendiente a uno, una lista de premio $\ge mg(c)-C m^{3/5}$ y largo $\le C m$ hasta $d$. Dividamos el tiempo $m$ en $\lceil m/s\rceil$ bloques iguales, cada uno en $\lceil(\log h)^{250}\rceil$ intervalos iguales de duración $t$. Con $\delta=(\log h)^{-250}$ tenemos $t\asymp s\delta$ y, por (9.2),
$$
       v(p)-p(c\pm\delta)-g(c\pm\delta)
                \ge e^{-C\log^2(2/\delta)}>s^{-1/10}.
$$
En cada intervalo exigimos los techos afines de (1.10) y §7.1 con tolerancia $t^{3/5}$ a precios $p,p_\pm=R(c\pm\delta)$ en todos los destinos de $[-Cm,Cm]$. Desde cada sitio de la caja pedimos largo máximo $\le C't$. El fallo conjunto es $o(1)$ por unión polinómica.

Si una pieza tiene desplazamiento $d'\ge(c+\delta)t$ y premio $a'$, como $p_+\ge p$,
$$
     a'+pd'\le t[v(p_+)-(p_+-p)(c+\delta)]+t^{3/5}
                \le t[v(p)-s^{-1/10}]+t^{3/5}.
$$
Análogamente para $d'\le(c-\delta)t$ con $p_-$. En el resto usamos el techo a $p$. Sumando y usando el premio total, la proporción de intervalos con $|d'/t-c|\ge\delta$ es $\le C s^{1/10}(t^{-2/5}+m^{-2/5})=o(\delta)$. Por tanto los bloques sin tales intervalos cubren al menos $m/2$ unidades de tiempo. En cada uno de ellos la ruta está en radio $C''s\delta$ del eje de velocidad $c$ que parte del inicio de la pieza en el bloque. Se suman los errores en los cortes y se usa el largo máximo dentro de cada intervalo.

Hay a lo sumo $\exp(C(m/s)\log h)$ registros de los sitios al principio de los bloques. Por unión existe una región determinista, la unión de los tubos de un registro, de volumen espacio-temporal $V_0\le C m s\delta$, tal que con probabilidad $\ge\exp(-C(m/s)\log h)$ alguna lista como la pedida pasa en ella al menos $m/2$. Elegimos una testigo antes de añadir marcas de intensidad $\alpha$ en esa región, independientemente. Sobre la columna ocupada hay condicionalmente una cantidad Poisson de marcas nuevas de media $\ge\alpha m/2$. En ambas reglas pueden cobrarse todas sin cambiar de sitio. Los retornos usan intervalos disjuntos. Con probabilidad condicional al menos $1/2$ se añaden $\alpha m/4$ o más unidades al premio.

La densidad de la superposición respecto de la ley ordinaria es $e^{-\alpha V_0}(1+\alpha)^{N_0}$ si $N_0$ cuenta las marcas en la región. Su momento segundo es $e^{\alpha^2 V_0}$. Por Cauchy, como $\alpha m\gg m^{3/5}$, la existencia de una lista de premio $\ge mg(c)+\alpha m/8$ tiene coste ordinario a lo sumo
$$
          C+C(m/s)\log h+C m s\delta\alpha^2=o(b_h\alpha m).
$$
En las dos razones relevantes las potencias del logaritmo son $-7$ y $-38$. El cono en $J_0$ descarta listas más largas con probabilidad $\le e^{-d_1J_0\log h}$, despreciable frente a la obtenida. Con coste adicional $O(\log h)$ basta un tipo. Mezclando los dos redondeos queda (10.3).

## 4. Rigidez del umbral

Por el techo positivo de (1.10) y §7.1 cada tipo cumple
$$
       a+pd-m v(p)\le C(\sqrt{m(1+r)}+1+r).
$$
Por concavidad de la raíz, $D\le B_h$ implica $Y\le C(\sqrt{L(N+B_h)}+N+B_h)=o(\alpha L)$ incluso sin imponer $X=0$. Por otro lado $S_*/h\to\infty$. Basta mezclar (10.2) con una fracción $Ah/(\alpha L)=o(1)$ de (10.3) para $A$ fijo arbitrariamente grande. Se paga $o(B_h)$ y se obtiene $Y\ge d_0Ah-o(h)$.

Para cualquier $C_0$ fijo y $h$ grande es imposible que a la vez
$$
              |X|\le C_0 h,\quad Y\ge S_*-C_0 h,\quad D\le0.95B_h .
 \tag{10.4}
$$
En efecto se corrige $X$ a cero mezclando una fracción $|X|/(\epsilon L+|X|)$ de la opción barata de velocidad desplazada en sentido opuesto. La pérdida en $Y$ es $O_{C_0}(h)$ por los techos y el coste adicional $o(B_h)$. Al mezclar ahora con la fracción anterior de (10.3) la ganancia es al menos $(d_0-o(1))Ah$, dado que $S_*=o(\alpha L)$. Con $A$ grande según $C_0$ se contradice la definición de $S_*$.

## 5. Realizar la travesía y excluir dos

Tomemos $S=S_*-h$. La mezcla óptima existe por finitud y usa a lo sumo cuatro tipos si, mientras sobren, movemos los pesos en una dependencia lineal de los vectores $(1,d,a,r)$ hasta anular uno. Sean $w_i$ los pesos remanentes. Reservamos al final una duración $R_0=m\lceil h^{9/10}/m\rceil$ y ponemos $N'=N-R_0/m$. En cada paso $l=1,\ldots,N'$ concatenamos en orden fijo los tipos $i$ para los que $\lfloor l w_i\rfloor>\lfloor(l-1) w_i\rfloor$. Sólo al final se completa hasta $N'$ bloques con listas vacías.

Al terminar cada paso se han usado entre $l-4$ y $l$ bloques y el desplazamiento está en radio $4J_0$ de $lcm$. Dentro del paso, como mucho cuatro bloques se desvían cada uno en $O(J_0)$, así que el error de seguimiento es $O(J_0)=o(R_0)$. Por independencia temporal el coste total es $\sum_i\lfloor N'w_i\rfloor r_i\le B_h$. El premio acumulado es $\ge N'\bar a-4J_0\ge Lg(c)+S_*-O(R_0)$. Un conector monótono fresco de desplazamiento $cR_0+o(R_0)$ en el tiempo reservado tiene probabilidad $1-o(1)$ porque la velocidad es interior, y queda a distancia $O(R_0)=o(h)$ del eje. Se obtiene la primera cota de (10.1).

Para la segunda prolongamos cada lista por esperas hacia fuera hasta múltiplos de $m$ en $[0,L]$. No se altera el certificado. Los sitios y cortes de las dos puntas admiten sólo un número polinómico de opciones, pues los sitios están en una caja de radio $O(L)$. Quedan $n\le N$ bloques, desplazamiento $D'$ y premio $A'$ con
$$
          |D'-cnm|\le C h,\qquad A'+pD'-nm v(p)\ge S_*-C h,
$$
ya que $m=o(h)$. Aquí y en lo que sigue se permite dependencia de $C_*$ en las constantes de error.

Para cada elección de puntas prolongadas, la existencia de tal lista sin restricción intermedia tiene probabilidad menor que $e^{-0.90B_h}$. Si no, se impone además largo $\le CL$ por el cono perdiendo a lo sumo un factor dos. Se registra el tipo de cada bloque, por ahora sin recorte en $J_0$, con $\le (1+C'L)^{3N}$ registros y $N\log L=o(B_h)$. En cada registro las puntas están determinadas y las probabilidades se multiplican. Por unión alguno tiene coste total $\le0.92B_h$. Para $j>J_0$ se tiene por el cono
$$
            r\ge j\log(j/(4\mathrm e m))\ge d_2 j\log h .
$$
Reemplazar estos bloques por listas vacías altera premio y desplazamiento en $O(B_h/\log h)=o(h)$ y nunca sube el coste. Completamos los $N-n$ restantes con la mezcla de (10.2). Dando peso $1/N$ por bloque resulta una mezcla como en (10.4), contradicción.

La existencia sin recorte es creciente por adición de marcas y se certifica con la lista. Para cada elección de ambas parejas de puntas el producto de §2.5 da coste al menos $1.80 B_h$ para dos listas disjuntas. La unión polinómica prueba (10.1). El uso de puntas redondeadas sólo consume parte del margen de orden $h$ y deja libres las posibles excursiones de ambas listas.

