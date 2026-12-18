# Dos barreras de entrada bajo la medida de candidatos

**15 de diciembre de 2026. Objetivo B.** Para renovar los relojes de varias filas durante casi $M^2$ unidades físicas necesitamos un corte en cada lado que impida la transmisión de cualquier cambio durante toda la losa. La comparación de pendientes se hace con dos perfiles afines, usando la concentración de [329] que no pierde el tamaño del precio negativo.

## 1. Escalas y afirmación

En [273, §1] fijamos las dos puntas deterministas, de época mínima cero y $M=c^{-1/2}$ suficientemente grande. Se usan alturas físicas en equilibrio ordinario a precio $r(c)$, la arista $(i,i+1)$ a época $u\in(-N,0)$, los eventos $C_i(z)$ y la medida $\mu_z$ de [272, (1)]. Así $\mu_z$ integra en tiempo físico la suma de las esperanzas con $\mathbf1_{C_i(z)}$, con $N$ arbitrario. Tomamos
$$
   K=\lceil(\log M)^{500}\rceil,\qquad b=M/K,\qquad
   S=M^2/K^{16},\qquad \Delta=K^2\sqrt S.
$$
Escribimos $\mathcal E$ para una cota $C\exp[-d(\log M)^{101}]$, con $C,d>0$ que pueden cambiar. Son admisibles uniones polinómicas en $M$. Para $0\le z\le K^{12}$ entero y $h^0_k=h_k(u-S)$, salvo excepciones de masa $\mu_z$ a lo sumo $\mathcal E$, se cumplen los puntos siguientes.

1. En todos los saltos con índice $j$ entre $i-3K$ e $i+3K$ se tiene $h^0_{j-1}-h^0_j\le K$. Hay $p\in[i-K,i-1]$ y $q+1\in[i+2,i+K+1]$ tales que
$$
           h_p^0-h_{p-1}^0\ge b/2,\qquad
           h_{q+1}^0-h_q^0\ge b/2 .                                \tag{1}
$$
Se eligen los primeros que cumplen cada requisito usando sólo la entrada. En particular $i-1,i,i+1\in[p,q]$ y $q-p+1\le 4K$.

2. Con esas elecciones, para $0\le s\le S$ se tiene
$$
 \begin{aligned}
    h_{p-1}(u-S+s)&\le h^0_{p-1}+s+2\Delta,\\
    N_{q+1}(s)&\ge s-\Delta,
 \end{aligned}                                                     \tag{2}
$$
donde $N_j(s)$ cuenta las marcas de la fila en $(u-S,u-S+s]$. Estas cotas se leen con la entrada y los relojes exteriores a las filas $[p,q]$ de la losa.

3. Dadas la entrada y la parte exterior con las propiedades anteriores, para **todo** juego de relojes simples sin coincidencias en esas filas que cumpla
$$
            \max_{p\le j\le q}\sup_{0\le s\le S}|N_j(s)-s|
                                  \le\Delta,                       \tag{3}
$$
la evolución interior es la aislada con vertical en $p$ y sin influencia de la izquierda. La exterior es la misma para todos esos juegos. El fallo de (3) para los relojes originales también tiene masa $\le\mathcal E$.

Los niveles absolutos se anclan al inicio de la losa o antes. Toda información de la entrada se emplea a través de diferencias o con esa convención.

## 2. Inclinación a partir de distancia $K$

Para cada extremo derecho $y$ con $|y-i|\le 2K+2$, y cada entero $K\le m\le\lceil4S\rceil$, vamos a probar, en las mismas condiciones de masa,
$$
                   h_y^0-h^0_{y-m}\ge b m/2 .                        \tag{4}
$$
Usamos la iteración de [273, §3], sustituyendo el ensayo de semilla. Sea $m_0=m$, $m_{l+1}=\lceil m_l^{6/5}\rceil$, $b_l=8^l b$, y detengámonos en el primer $J$ para el que $m_J\ge M^{24}$. Los extremos derechos sucesivos son $y_0=y$ y $y_{l+1}=y_l-m_l$. Tenemos $m_J\le 2M^{144/5}$ y $8^J\le C(\log M)^{12}$, pues $(6/5)^{J-1}\log m<24\log M$ y $\log 8/\log(6/5)<12$. En particular $b_J=o(M)$ y $b_l$ tiende a infinito uniformemente.

En el paso $l<J$ escribimos $d=m_l$, $d'=m_{l+1}$, $a=b_l$ y trasladamos $y_{l+1}$ a la fila cero. Terminamos en la época $u-S$. En los mismos relojes de las últimas
$$
                   T=100d'a^2
$$
unidades anteriores a esa época probamos las dos rectas de precios $-a,-2a$, con niveles iniciales $a j,2a j$ en la fila $j$. Denotamos por $W_T^{(j)}(r)$ el máximo afín de [329] hacia $j$ tras restar el nivel inicial en $j$. Para las dos rectas y $j\in\{-d',0,d\}$ pedimos
$$
            |W_T^{(j)}(r)-T v(r)|\le a d/20.                       \tag{5}
$$
También lo pedimos para los precios $-11a/10$ y $-19a/10$. Por [329, (3)] la probabilidad de fallo es $\le C\exp(-c_1 d^{4/5})$ con $c_1>0$. En efecto $\sqrt{T d^{4/5}}\le C a d$, $\log(2+T)=O(\log M)=o(d^{4/5})$ y basta tomar el parámetro de cola igual a $c_1 d^{4/5}$ con $c_1$ chico. Las constantes de [329] son comunes en estos precios.

Un óptimo de $W_T^{(d)}(-a)$ tiene al menos $80d'$ avances. En efecto su cantidad de avances está acotada inferiormente por la secante de $W_T^{(d)}$ entre $-11a/10$ y $-a$. Por [208, (5)] la secante para $T v$ es $(10/11+o(1))T/a^2$, y el error por (5) es $\le d$. Todo óptimo de $W_T^{(-d')}(-2a)$ tiene a lo sumo $35d'$ avances por la secante hacia $-19a/10$, pues $T v$ aporta $(5/19+o(1))T/a^2$ y el mismo error basta.

Si $h_d^0-h_0^0<a d/2$ en estas filas trasladadas, todo óptimo real hacia cero nace estrictamente a la izquierda del óptimo de precio $-a$ hacia $d$. De lo contrario por cruce, intercambiando las partes posteriores al encuentro, la diferencia sería al menos el incremento de la primera recta, que por (5) es $\ge 9ad/10$. Por tanto el origen real está a la izquierda de $d-80d'\le-79d'$, y en particular a la izquierda del origen de la segunda recta hacia $-d'$, situado en $[-36d',-d']$. Volvemos a cruzar, esta vez con la segunda recta, para deducir
$$
         h_0^0-h_{-d'}^0\le 2ad'+ad/10 < b_{l+1}d'/2 .
$$
Así cada infracción propaga la siguiente incluso con empates, salvo el ensayo fallido.

Para cada par de partida las filas de todos los ensayos están fijadas dados $i,u$. Aplicamos [272, (2)] con duración $S+T$ y [275, (1)] a los fallos de (5). Las probabilidades ordinarias se mantienen dadas las informaciones de allí por independencia de incrementos. El factor $w(z)\exp[C\log^{100}(2+S+T)]$ es $\le\exp[C'(\log M)^{100}]$ y $d^{4/5}\ge(\log M)^{400}$. En la llegada a $J$, el fallo del incremento implica una desviación de al menos $M m_J/2$ de la media por [208, (4)] y $b_J=o(M)$. Aplicamos [272, (4)] a distancia y parámetro $s=m_J$, antigüedad $S$ y $b_0=102$. La tolerancia $M^2\sqrt{m_J}(\log m_J)^{C_2}$ es $o(Mm_J)$. Los costos anteriores quedan dominados por el exponente negativo en $(\log m_J)^{102}$. Sumando también en todas las parejas iniciales queda (4).

Por [272, (3)] a antigüedad $S$ se tiene asimismo la cota de $K$ para los gradientes indicados, pues $K$ domina las pérdidas logarítmicas en el exponente. Aplicamos (4) a distancia $K$ en los intervalos de saltos de (1) y tomamos un salto mayor o igual al promedio en cada caso. Esto demuestra el primer punto.

## 3. Control exterior y aislamiento

Para cada candidato a $p$, sea $y=p-1$. Las fuentes en $u-S$ de caminos hacia $y$ durante $[0,S]$ se hallan a distancia $\le\lceil4S\rceil$ salvo fallo ordinario $\le e^{-c_2 S}$ de los relojes, por el cono de [208, §1] hasta $S$ y prolongación vertical. Por (4) para este $y$ y la cota de los gradientes para distancias menores que $K$ tenemos en todo el cono de entrada
$$
            h^0_{y-l}\le h_y^0+2K^2-bl/2\quad (l\ge K)
$$
y $h^0_{y-l}\le h_y^0+K^2$ si $0\le l<K$. En la primera desigualdad se puede quitar $2K^2$. Para las fuentes a menos de $K$ no usamos una recta de pendiente $b/2$.

En los enteros $1\le s\le S$ y en $S$, el aporte de las fuentes a distancia $\ge K$ queda por tanto acotado por $h_y^0+W_s^{(y)}(-b/2)$. Por [329, (3)] y [208, (5)] pedimos
$$
 W_s^{(y)}(-b/2)\le s+C S/b+\Delta/4 .
$$
El fallo ordinario simultáneo tiene probabilidad $\le C(1+S)e^{-c_3 K^4}$ por el parámetro de cola $c_3 K^4$ con $c_3$ suficientemente chico, pues $\Delta=K^2\sqrt S$. Se tiene $S/b=o(\Delta)$.

Para las fuentes a distancia menor que $K$ imponemos en las $K$ filas hasta $y$ que
$$
       \sup_{0\le s\le S}|N_j(s)-s|\le \Delta/(10K).
$$
La probabilidad de fallo para cada fila es $\le C(1+S)e^{-c_4 K^2}$ por Chernoff en enteros, el extremo final y monotonía entre ellos. Una trayectoria de esas fuentes recoge a lo sumo $s+2K\Delta/(10K)+2K$ marcas hasta tiempo $s$, sumando sobre los intervalos de permanencia y permitiendo los extremos de salto. Se obtiene $h_y(u-S+s)\le h_y^0+s+2\Delta$, pues $K^2=o(\Delta)$ y para las fuentes lejanas se puede prolongar hasta el siguiente entero o $S$ a costo de una unidad en la cota. También para esta parte se usan sólo estimaciones con las filas prefijadas, sin condicionar las probabilidades en la elección de $p$. Las otras cotas sobre relojes en (2) y (3) siguen de los mismos ensayos por unión sobre las posibles filas. Todos los fallos de ensayos de la losa pasan a masa $\le\mathcal E$ por [272, (2)], [275, (1)] y $K^2\gg(\log M)^{101}$.

Finalmente (2) es un requisito exterior, ya que la dinámica en $p-1$ sólo lee las filas de índice $\le p-1$. En el interior con (3), la vertical en $p$ domina en todo instante previo a una marca de $p$ la altura en $p-1$, por $b/2>3\Delta$ y (1). Se admiten los límites izquierdos de (2)–(3). De aquí que no se use la fila anterior. Hacia $q$ las alturas iniciales de todas las fuentes en $[p,q]$ son $\le h_q^0+4K^2$ por los gradientes acotados por arriba. La cuenta de intervalos de permanencia da para toda la duración
$$
         h_q(u-S+s)\le h_q^0+4K^2+s+8K\Delta+8K .
$$
Como $K\Delta=o(b)$, la vertical de $q+1$ supera la cota en los instantes de comparación. Así tampoco se usa la fila $q$ en las actualizaciones de $q+1$. En las filas exteriores a la derecha la igualdad entre juegos de relojes interiores se propaga por la regla de máximo. Esto prueba el tercer punto y concluye. $\square$
