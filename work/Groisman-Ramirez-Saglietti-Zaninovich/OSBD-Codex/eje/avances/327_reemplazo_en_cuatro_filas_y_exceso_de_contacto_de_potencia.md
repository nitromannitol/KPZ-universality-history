# Reemplazo en cuatro filas y exceso de contacto de potencia

**15 de diciembre de 2026. Objetivo B.** La palabra de [254] se comprime en menos de una unidad para conservar todo el estado al final de la modificación. Ello cuesta $\exp(C L\log L)$ al cortar los incrementos en $L$. Mostramos que basta conservar dos desigualdades de premios. Podemos entonces utilizar una duración de orden $L$ con costo $\exp(C L)$.

## 1. Resultado

Tomamos la ley ordinaria, el parámetro $M=c^{-1/2}$, las dos puntas deterministas distintas $a=(x,t),b=(y,0)$ con $t\ge0$, $x\le y$, y los pesos $D,B,E$ de [276, §§1 y 3]. Existen $C,\alpha>0$ absolutos tales que, para $M$ grande, uniformemente en las dos puntas,
$$
                    \boxed{\displaystyle
                      \int D\,d\lambda\le C M^{-\alpha}.}            \tag{1}
$$
La integración es en tiempo **físico** $u<0$, todas las aristas $i,j=i+1$ y el ambiente ordinario sin las inserciones. Basta la masa de $B-E$ en [276, (2)], la representación por cortes de [254, §§1–3], [272]–[275] y los insumos previos de esas notas sobre equilibrio a cada precio. La prueba no usa los resultados posteriores al tomo IX.

## 2. Crecimiento reciente en la medida de candidatos

Sea $\mu_z$ de [272, (1)] con los datos de [273, §1] en $-N<u<0$, $N>0$ arbitrario. Por [275, (1)] se dispone de $A\le C$ para el peso $w(z)$ allí indicado, con $\log w(z)=o(z)$. Para $L$ entero grande, $k=i,i-1$, afirmamos
$$
          \mu_L\{h_k(u)-h_k(u-L)>C_0 L\}\le C e^{-d L}.             \tag{2}
$$
Escribimos $\mu_z$ de un evento por su indicadora y anclamos antes del tramo necesario. La constante es uniforme en $M$ grande.

La cantidad máxima de marcas cobrables en un camino hacia $k$ durante las últimas $L$ unidades es a lo sumo $16L$ salvo probabilidad ordinaria $C e^{-d L}$ por la cuenta de palabras de [255, §2]. Es un ensayo de relojes, trasladable por [272, (2)] a costo $C\exp(-d' L)$ pues $\log w(L)+C\log^{100}(2+L)=o(L)$. En el acierto basta controlar, para $1\le m\le16L$,
$$
                  h_{k-m}(u-L)-h_k(u-L)\le C_1 L .                 \tag{3}
$$
En efecto se suma a esa altura anterior el máximo de cobros y cada avance usa una marca.

Damos los ensayos de relojes para (3). Por orden en los mismos relojes la diferencia está acotada por la misma diferencia del equilibrio a un precio físico fijo $r_0$ negativo interior mayor que todos los precios $r(c)$ considerados. Fijemos $d_*=v'(r_0)$ y $\delta>0$ tales que $[d_*,d_*+2\delta]$ corresponde a precios en un compacto fijo del interior. Tomamos
$$
 d_j=d_*+\frac{\delta}{j+1},\qquad
 \lambda_j=\frac{\delta}{(j+1)(j+2)},\qquad
 T_j=2^j C_2 L,\qquad j=0,1,\ldots .
$$
Elegimos $C_2$ para que $16L\le T_j\lambda_j/4$ en todos los niveles. Sea $Y_j$ el incremento izquierda menos derecha de las dos filas en (3) al evolucionar una recta de precio $r(d_j)$ durante $T_j$ hasta $u-L$.

Se tiene $Y_{j+1}\le Y_j$ salvo un ensayo de los relojes de las últimas $T_{j+1}$ unidades anteriores a $u-L$, con probabilidad
$$
                       \le C\exp(-d\,2^{j/2}L).                    \tag{4}
$$
En efecto es el cruce de [272, §3] al separar velocidades por $\lambda_j$. En el tramo común de duración $T_j$ el avance del óptimo del precio menor hacia la fila izquierda debe ser a lo sumo $T_j(d_{j+1}+\lambda_j/3)$ y el del mayor hacia la derecha al menos $T_j(d_j-\lambda_j/3)$. Esto invierte el orden inicial de sus filas y permite intercambiar colas. Para imponer las dos cotas de avance se comparan los precios respectivos con $r(d_{j+1}+\lambda_j/4)$ y $r(d_j-\lambda_j/4)$. Por [268, (1)] en el compacto ambas diferencias de precio en módulo superan $\exp[-C\log^2(C/\lambda_j)]$ aumentando $C$. Para las rectas completas, la parte anterior en las filas intermedias posibles y las dos losas auxiliares, basta pedir los errores afines de [223, (2)] a lo sumo
$$
       T_j \epsilon_j,\qquad \epsilon_j=\exp[-C_3\log^2(C_3/\lambda_j)] .
$$
En efecto elegimos $3\epsilon_j$ menor que $\lambda_j/12$ por cada diferencia de precio como en [272, §3]. Las filas intermedias están en radio $3T_j$ salvo fallo $C e^{-dT_j}$ por el cono. Como $T_{j+1}=2T_j$ el fallo total se acota por
$C(1+T_j)^2\exp(-dT_j\epsilon_j^2)$. Aquí $\inf_{j\ge0}2^{j/2}\epsilon_j^2>0$ porque $\log^2(C_3/\lambda_j)=O(\log^2(2+j))$, lo que prueba (4).

Por (Desde-recta) al precio fijo $r_0$ y el orden de las evoluciones de rectas, $Y_j$ tiende en primera norma a la diferencia ordinaria al precio $r_0$. El costo del precio perturbado es exactamente $m|r(d_j)-r_0|$ en primera norma, por orden y medias de las diferencias de rectas. Se usa la misma fuente de [272, §1], capítulo 07 de la auditoría de densidad fija, versión 2bdf74abb1464766 y lectura c8c9a1f144bbe9ea. Se toma una subsucesión de convergencia casi segura a $m,L$ fijos. Resulta (3) salvo nulo, los ensayos de (4) y el ensayo $Y_0>C_1 L$ cuya probabilidad es $C e^{-dL}$ por [223, (2)] en ambas filas con $C_1$ suficientemente grande respecto de $C_2$ y el compacto. En este ensayo el precio es $r(v'(r_0)+\delta)$.

Todos los ensayos se trasladan por [272, (2)] con duración $L+T_{j+1}$, o $L+T_0$ para el de la primera recta. La suma sobre $j$ y los $16L$ valores de $m$ cuesta $C e^{-d' L}$, pues
$$
   \sup_{j\ge0}
   \frac{\log w(L)+C\log^{100}(2+L+T_{j+1})}{2^{j/2}L}
                                                          \to0 .
$$
Los nulos se eliminan por Tonelli como en [272, §3]. Esto prueba (2).

## 3. Cambiar cuatro filas en lugar de contraer el cono

Fijemos $i,u$ y escribamos $j=i+1$ de nuevo. Sobre $D>0$ usamos las alturas originales $h$ a tiempo $u$ y los premios desde ese corte $P_k,Q_k$ hacia $a,b$ respectivamente. Sean
$$
    H=1+h_{i-1}=h_i+f_i,\qquad t_0=d_a+1 .
$$
Por [254, (4)–(5)] válidas para estas puntas según [276, §3], se tiene
$$
 \begin{gathered}
   h_i\le H-2,\quad h_j\le H-1,\quad 1\le t_0\le d_b\le f_i,\\
   F=\max_k(h_k+P_k)\le H+P_i-1,\qquad
   G=\max_k(h_k+Q_k)\le H+1+Q_j-d_b,\\
   P_i+t_0\ge P_j+2,\qquad Q_i+t_0\le Q_j+1 .
 \end{gathered}                                                     \tag{5}
$$
$P_i,Q_j$ son finitos. En la primera desigualdad del último renglón basta $t_0=1+(1+P_j-P_i)^+$. El evento exige $J_i$ de [273] y, si $f_i\le L$, está en el soporte de $\mu_L$ por [275, §7].

Llamemos bueno al contacto $D>0$ que cumple
$$
      f_i\le L,\qquad h_{i-2}\le h_{i-1}+L,\qquad
      h_k-h_k^0\le C_0 L\quad (k=i-1,i),
      \qquad h_k^0=h_k(u-L).
$$
La integral de $D$ sobre el resto es $\le C e^{-dL}$. En efecto se usa primero [275, (2)] con $D\le f_i^2$, luego [272, (3)] con $z=L$ y la fila $i-1$ a antigüedad cero, y (2) de esta nota, con $D\le L^2$ en los dos últimos pagos. Se absorben $L^2w(L)$ en los costos exponenciales. La cota es independiente de $N$.

Para un contacto bueno reponemos sólo los relojes de $i-1,i,j,j+1$ en el intervalo físico $(u-L,u)$. Se fija el exterior, incluidas las alturas iniciales con una misma ancla. Sólo se usarán las cuatro fases siguientes de longitud $L/4$ y se dejan vacías en las cuatro filas todas las marcas que no se especifiquen.

1. En la primera fase se piden $m=\lceil(C_0+3)L\rceil$ marcas de $i-1$. Denotemos por $\widehat H-1$ la altura alcanzada allí.
2. En la segunda se piden $l=\widehat H-1-\max(h_i^0,h_j^0)$ marcas de $j$.
3. En la tercera se pide una marca de $j$.
4. En la cuarta se piden $t_0$ marcas de $i$.

El ensayo de contacto nuevo se hace en $u'=u-L/2$, entre las fases segunda y tercera. Los valores de los conteos son admisibles. En efecto la evolución de $i-2$ es la original durante todo el intervalo por unilateralidad y es no decreciente. Por tanto
$$
 h_{i-1}^0+m\le\widehat H-1
       \le\max(h_{i-1}^0,h_{i-2})+m
       \le H-1+L+m .
$$
El extremo izquierdo es $\ge H-1+3L$. Así $\widehat H\ge H$ y $l\ge1$ por (5) y monotonía de las alturas. A la vez $h_i^0\ge H-L-C_0 L$ de modo que $l\le C_4 L$. En $u'$ se llega entonces a alturas $\widehat H-1,h_i^0,\widehat H-1$ en las filas $i-1,i,j$ con $h_i^0<\widehat H-1$. Luego $E(i,u')=0$.

Para las tres pruebas de inserción en $u'$, en el ambiente repuesto, la tabla de [254, §3] al llegar a $u$ da
$$
 \begin{array}{c|cc}
   &i&j\\ \hline
    j   &\widehat H+t_0-1&\widehat H+1\\
    j,i &\widehat H+t_0  &\widehat H+1\\
    i,j &\widehat H+t_0  &\widehat H+2
 \end{array}
$$
En efecto la marca de la tercera fase añade uno en $j$ en las tres variantes. La primera de las marcas de la cuarta sube $i$ a $\widehat H$ en la primera variante y en las otras parte de $\widehat H$. Las demás filas cumplen en las tres variantes
$$
          \widehat h_k(u)\le h_k(u)+\widehat H-H,\qquad k\ne i,j .
                                                                    \tag{6}
$$
Para $k=i-1$ hay igualdad. Hacia la izquierda nada cambia. La fila $j+1$ ha quedado quieta, de modo que allí y en todas las siguientes las alturas sólo pueden haber disminuido respecto al ambiente original. Esta observación es la que evita preservar la totalidad del estado.

Por (6) y (5) en el destino $a$ las otras filas dan a lo sumo $\widehat H+P_i-1$ y en $b$ a lo sumo $\widehat H+1+Q_j-d_b$. Con las dos comparaciones de los premios cruzados en (5), la columna $i$ de la tabla realiza los tres máximos hacia $a$ y la columna $j$ los tres hacia $b$. En el nuevo ensayo se obtiene
$$
      X_a=1,\quad X_b=0,\quad d_a=0,\quad d_b=1,\quad B-E=1 .
$$
Sólo se requieren las desigualdades de valor, admitiendo empates. La condición $h_i^0<\widehat H-1$ ya impide la separación elegida al probar solamente $j$.

## 4. Precio del cambio y suma

Para cada $i,u$ tomamos una segunda muestra ordinaria de esos cuatro relojes en el intervalo indicado, independiente de la primera y de todo el exterior. En la ley conjunta, dada la muestra original completa con contacto bueno, se tiene probabilidad al menos $e^{-C_5 L}$ de satisfacer las cuatro fases en la segunda muestra. Para cada celda de fila y fase, el costo de imponer un conteo prefijado entre cero y $C_6 L$ es por lo menos $e^{-C_7 L}$ en probabilidad, por la masa de Poisson de media $L/4$ y $n!\le n^n$ para $n\ge1$. La segunda fase se pide una vez vistas las posiciones de la primera. La cota es uniforme en ellas. La cuarta puede depender de los datos originales. No se necesita recuperar la palabra que se ha borrado.

Sin condiciones de éxito el ambiente repuesto tiene la ley original, con el mismo perfil al inicio de las fases. Puede trabajarse desde un corte determinista anterior a $-N-L$, con entrada ordinaria independiente de todos los relojes posteriores. La magnitud $B-E$ es no negativa por [276, (2)]. Resulta para cada $i,u$
$$
  \Pr\{D(i,u)>0\text{ bueno}\}
              \le e^{C_5 L}\mathbb E[(B-E)(i,u-L/2)] .
$$
Como $D\le L^2$ en el acierto, se integra el lado derecho en un subintervalo de los tiempos negativos y se aplica [276, (2)]. Con las excepciones ya pagadas,
$$
        \int_{-N}^0\mathbb E\sum_i D(i,u)\,du
                 \le C e^{-dL}+L^2 e^{C_5 L}(v(r(c))-1)
                 \le C e^{-dL}+C e^{C_8 L}/M .
$$
Se envía $N$ a infinito por monotonía. Basta $L=\lfloor(\log M)/(2C_8)\rfloor$ para (1) con $\alpha=\min(1/2,d/(2C_8))$. $\square$

No se cambia con esto el precio de forzar una separación con altura fijada en toda la construcción de [306]. Aquí el cobro de $B-E$ tolera el descenso de las alturas a la derecha y el aumento de una altura común de referencia en (6). En otros traslados pueden importar los ganadores mismos. La cota de potencia de (1) se refiere al exceso *integrado* en la orientación declarada.
