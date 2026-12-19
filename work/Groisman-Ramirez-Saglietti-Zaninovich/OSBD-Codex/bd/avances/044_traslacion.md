# 044 · Trasladar una columna en un corte temporal

14 de diciembre de 2026, versión 1. BD clásico lateral a tasa uno en $\mathbb Z$, entrada de equilibrio minimizante $\nu^r$ para una pendiente interior y muestreo ordinario. Se usan 001 v2 §§1–4, 007 v2 §§2–3, 010 v2 §2, 022 v1 §1 y 040 v1 §3. Se obtiene una identidad para varianzas espaciales. Un signo que permitiría simplificarla falla en palabras de cuatro marcas. Queda abierto el control integrado.

## 1. Dos perfiles de prueba

Sea $\mathcal S h$ el perfil con $(\mathcal S h)_i=h_{i-1}$. Dada una entrada estacionaria anclada en cero y los mismos relojes futuros de duración $t$, sean $A_i^a,B_i^a$ las respuestas al añadir en el instante inicial una marca de $i$ en la lectura final en $a$, usando respectivamente $h$ y $\mathcal S h$ como entradas. Definimos para dos destinos
$$
 \begin{aligned}
        J_{ab}(t)&=\sum_i
            \left[A_i^a(B_{i+1}^b-B_i^b)
                         - A_i^b(B_{i+1}^a-B_i^a)\right],\\
        L_{ab}(T)&=\int_0^T\mathbb E J_{ab}(t)\,dt .
 \end{aligned}
 \tag{260}
$$
El soporte de la suma está en los conos de las lecturas ampliados por uno. Como en (126), los momentos y el alcance controlan la integral absoluta a $T$ finito. La ley del intercambio depende de la distancia con signo y $J_{ba}=-J_{ab}$ para cada realización.

Para vectores $c,w$ de soporte finito y suma cero cada uno, sea $F_i=h_i+ri$ bajo la ley de equilibrio. Entonces
$$
 \lim_{T\to\infty}\sum_{a,b}c_a w_b L_{ab}(T)
     =\mathbb E\left[(c\cdot F)(w\cdot\mathcal S F)
                          -(w\cdot F)(c\cdot\mathcal S F)\right].
 \tag{261}
$$
Sólo se toma el límite de la combinación indicada. No se supone convergencia absoluta de cada término hasta tiempo infinito.

Para probarlo, iniciamos en cero temporal la altura de equilibrio y la evolucionamos hasta $T$. Sea $F$ su perfil final compensado por $ri$ y $F'(u)$ el que resulta insertando $\mathcal S$ al tiempo $u$ durante la misma evolución y compensando al final. La ley de los gradientes de cada perfil final es la de equilibrio. Consideremos
$$
          K(u)=\mathbb E[(c\cdot F)(w\cdot F'(u))
                             -(w\cdot F)(c\cdot F'(u))].
$$
Mover la traslación desde justo antes hasta justo después de la marca de $i$ produce la diferencia entre actualizar la entrada ya trasladada en $i+1$ o en $i$, pues $\mathcal S U_i=U_{i+1}\mathcal S$. Por adición de un punto para la marca atravesada, la evolución sin traslación incluye el incremento $A_i$. La que lleva la traslación cambia en $B_{i+1}-B_i$. El perfil final original sin la marca atravesada es el mismo para toda columna de prueba en la fórmula de Mecke. Su contribución se anula por la suma telescópica de $B_{i+1}-B_i$. Quedan las dos contribuciones con $A_i$, es decir
$$
                    K(T)-K(0)=\sum_{a,b} c_a w_b L_{ab}(T).
$$
Se ha usado que el perfil al tiempo anterior a la marca de prueba tiene gradientes de equilibrio independientes del futuro. La suma de las variaciones antes de promediar se justifica restringiendo las listas retrospectivas de cada lectura y ampliando sus conos por una columna para la traslación. Si atravesar una marca cambia el perfil terminal desde la traslación, esa columna o la trasladada tiene acceso posterior a uno de los destinos. En tiempo acotado sólo hay un número finito de marcas así por los conos y sus colas. En la cuenta por Mecke, las actividades y las diferencias de lecturas de los vectores de suma cero tienen momentos de todo orden como en 022 §1. Las colas de los accesos permiten sumar aun antes de la cancelación.

Al final $F'(T)=\mathcal S F+r$ y la suma cero elimina la constante. Al inicio los dos perfiles parten de dos entradas de gradientes de equilibrio acopladas mediante la traslación e independientes del futuro. Por (242) la primera distancia media de los gradientes a edad $T$ tiende a cero. Sus momentos superiores son uniformes, así que las combinaciones fijas de suma cero en ambos perfiles coinciden asintóticamente en segunda media. Esto da $K(0)\to0$ y prueba (261).

## 2. Coste necesario en dos bloques

Tomemos $w_i=\mathbf1_{\{1\le i\le n\}}-\mathbf1_{\{n<i\le2n\}}$, $c_a=w_{a+1}-w_a$. Sea $Z=w\cdot F$ y $Y=c\cdot F=F_0-2F_n+F_{2n}$. Usamos $\mathcal S Z$ para el mismo funcional del perfil trasladado. Entonces $Y=\mathcal S Z-Z$ se centra exactamente y (261) se convierte en
$$
       \lim_{T\to\infty}\sum_{a,b} c_a w_b L_{ab}(T)
                  =2\mathbb E Y^2-\tfrac12\mathbb E(\mathcal S Y-Y)^2.
 \tag{262}
$$
En efecto el lado derecho de (261) es $\mathbb E Y^2+\mathbb E Z(Y-\mathcal S Y)=\mathbb E Y^2+\mathbb E Y\mathcal S Y$ por estacionariedad. El último término restado en (262) es acotado uniformemente en $n$ por los tres gradientes de las puntas y el centro.

En particular, una cota $|L_{ab}(T)|\le C\log^q(2+|a-b|)$ uniforme en $T$ daría $\mathbb E Y^2\le C n\log^q(2+n)$ para $q\ge0$. Como $\mathbb E Y^2=4\operatorname{Var} S_n^r-\operatorname{Var} S_{2n}^r$, se seguiría
$$
                       \operatorname{Var} S_n^r\le C' n\log^q(2+n).
 \tag{263}
$$
Se itera hacia tamaños mayores, con una serie de pesos $2^{-k}$ para los costes normalizados por $n$. El resto al dividir por $4^k$ tiende a cero porque el cociente de la varianza de $S_l^r$ por $l^2$ tiende a cero por mezcla espacial de 007 y segunda media finita. La implicación vale también si la estimación se prueba para $L_{ab}(T)$ después de restar una función lineal de $b-a$ con pendiente dependiente de $T$, pues su contribución se cancela por las dos sumas cero. El control (263) por esta vía permanece condicional.

## 3. Fallo de un signo determinista

Con destino $a=0,b=1$, entrada plana y ninguna marca futura, los únicos pares no nulos $(A_i^0,A_i^1)$ son $(1,0)$ en cero y $(0,1)$ en uno. Los de $B$ son iguales. Se obtiene $J_{01}=1$.

En cambio, partamos de una entrada plana con tres marcas previas en $-2$ y una sola posterior en $1$. En el corte la altura en $-2$ es tres y las demás cero. Los pares $A$ para esos dos destinos siguen iguales a los del ejemplo anterior. En el perfil trasladado, la columna $-1$ tiene altura tres. Una inserción en cero eleva su altura de cero a tres y permite que la marca posterior en uno copie esa altura, en lugar de quedar en uno. Los pares $B$ son entonces $(3,2)$ en cero y $(0,1)$ en uno, y cero en los demás sitios. La expresión (260) da
$$
                              J_{01}=1-2=-1 .
$$
La verificación finita se reproduce en codigo/trasladar.py. Se pueden mantener en silencio las columnas vecinas exteriores para realizar estas palabras localmente con la entrada plana. Se refuta un signo para perfiles y palabras arbitrarios. No se infiere de estos ejemplos el signo de la media en equilibrio ni el crecimiento en $T$. El término de dos respuestas en la misma columna con **perfiles distintos** impide aplicar directamente la cuenta del intercambio de dos marcas en (127)–(129).
