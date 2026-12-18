# Celdas activas en la comparación de campos

## 1. Dónde se necesitan los incrementos

Situémonos en un cambio interior determinista entre $t$ y $t+\delta$ de [geometría](geometria.md). Para una lista determinista de $m\le n^{1/100}$ parejas $x_i,y_i$ de la red en $[-R,R]$, definamos $F_i,G_i$ por (Caras) y usemos $I=[-JR,JR]$, $I_T=I\cap\mathcal G$. Definimos $b_i=\max_{v\in I_T}(F_i(v)+G_i(v))$. Salvo costo $\le C_p n^{-p}$ todas estas sumas son reales por (VariacionCara). Fijemos dos constantes $B_1,B_2\ge1$, determinadas antes de la prueba de este capítulo, y pongamos
$$
       d_0=B_1 q\delta^{2/3},\qquad h_0=B_2 q^2\delta^{1/3},\qquad
       E_i=\{v\in I_T:F_i(v)+G_i(v)\ge b_i-h_0\}.
 \tag{Activos}
$$
Si $b_i$ no es real ponemos $E_i=\varnothing$. Partimos $I$ en celdas cerradas consecutivas de longitud $d_0$, salvo una última posiblemente más corta. Marcamos $i$ en una celda $J'$ si algún punto de $E_i$ dista de $J'$ a lo sumo $2d_0$.

Sea $\mathcal C$ el evento, medible en las dos caras, de que para toda celda y cualesquiera dos índices allí marcados, $F_i-F_j$ sea constante en toda esa celda. Se tiene para $n$ grande
$$
                   \mathbb P(\mathcal C^c)\le C m n^{-0.49}.
 \tag{SinBifurcacion}
$$
Este es el análogo en densidad fija de [84, (1) de la línea del eje](../../../eje/avances/84_bifurcaciones_en_celdas_activas.md). Se exige constancia en el paisaje. La afirmación es simultánea sobre las celdas y los índices de la lista, con una probabilidad por cambio temporal y lista deterministas. El uso de una aproximación de los incrementos de OSBD no bastaría para concluir esta igualdad exacta.

## 2. Restricción a una ventana determinista

Usamos (CorteLocal) de [localización](localizar.md) para una celda dada con centro trasladado $z$ en un nodo a distancia $\le\Delta_T$ de su punto medio. Fijamos $p$ grande, por ejemplo $100$, para los fallos. Por el recorte de [geometría §2](geometria.md), salvo ese costo las celdas marcadas quedan en $[-3JR/4,3JR/4]$, pues $h_0<R^2$ y toda base $b_i$ coincide con el valor libre. Las celdas que cortan $[-JR/2-2d_0,JR/2+2d_0]$ admiten entonces $[z-2s^{2/3},z+2s^{2/3}]\subset I$. Basta estudiar éstas.

En los ejes de (CarasLocales) la celda y sus vecinos a distancia $2d_0$ quedan dentro de un mismo intervalo cerrado determinista $J_1\subset[-1/2,1/2]$ de longitud $\le C q r^2$ con
$$
                   r=(\delta/s)^{1/3}=n^{-7/24}.
$$
Podemos tomar $J_1$ centrado en cero y de longitud $8 B_1 q r^2$. Usamos $\mathcal D=\Delta_{Ts}\mathbb Z$ y $V=[-2,2]$. Para cada índice abreviamos sus dos caras restringidas a $\mathcal F,\mathcal G_1$. Sea $\mathcal A(v)=P(-2C_0 q;v)$ la referencia común en la primera hoja. El incumplimiento de $\mathcal C$ en la celda requiere, por lo menos para un índice marcado, los dos sucesos siguientes, salvo fallos de localización,
$$
 \begin{aligned}
    \mathcal B&=\{\mathcal F-\mathcal A
                              \text{ no es constante en }J_1\},\\
    \mathcal M_1(h)&=\Big\{\max_{J_1\cap\mathcal D}
              (\mathcal F+\mathcal G_1)
           \ge \max_{V\cap\mathcal D}(\mathcal F+\mathcal G_1)-h\Big\},
          \qquad h=B_2 q^2 r.
 \end{aligned}
$$
En efecto, si todos los marcados tuvieran incrementos de $\mathcal A$ en la celda serían iguales entre sí en incrementos. La marca da un testigo a distancia $\le2d_0$ y al pasar a la ventana $V$ sólo disminuye el máximo contra el cual se prueba. La condición $\mathcal B$ se puede ensayar con toda la primera hoja y los datos largos, sin observar la franja corta de la derecha.


## 3. Sustituir sólo para la prueba del casi máximo

Fijemos $f,g$ de (CarasLocales) y la primera hoja sin condicionar en el éxito de ningún recorte. El segundo núcleo $P_1$ tiene su ley original. Denotemos por $P_2$ una hoja de referencia independiente de todo y por $\mathcal G_2,\mathcal M_2$ las funciones y pruebas correspondientes, usando aún la red en ambos dominios de maximización de la segunda cara. Para $l=1,2$, pongamos
$$
 \begin{aligned}
   M_l&=\max_{v\in V\cap\mathcal D,\ w\in U\cap\mathcal D}
                             (\mathcal F(v)+P_l(v;w)+g(w)),\\
   M_l^+&=\max_{v\in V\cap\mathcal D,\ w\in U\cap\mathcal D}
             (\mathcal F(v)+2h\mathbf1_{J_1}(v)+P_l(v;w)+g(w)).
 \end{aligned}
$$
Las funciones de distribución entre las dos opciones se comparan con error $\le C n^{-100}$ en cada una de estas pruebas por (TransicionGeneral) de [selección](../transiciones/adaptativa.md). Se usa el parámetro $\lceil C'\Lambda\rceil$ con $C'$ suficientemente grande para el costo, con un radio fijo multiplicado por $q$ y duración $Ts$. Se omiten los $g(w)$ inactivos. La condición del parámetro se cumple por (EscalasCampo), pues $\log(Ts)\ge\tfrac12\log T$ y $\Lambda=o((\log T)^{1/10})$.

En ambas opciones se pueden recortar los máximos al mismo intervalo de radio $C''q^2$ alrededor de $\max_{V\cap\mathcal D}\mathcal F+\max_{U\cap\mathcal D}g$ con fallo $\le C n^{-100}$, por (PisoCaja) y (TechoRecta) con parámetro múltiplo grande de $q$. Escribamos $\phi$ para la proyección a ese intervalo cerrado, enviando también $-\infty$ al borde inferior. Integrando las funciones de distribución se ve que las dos esperanzas de $\phi(M_l^+)-\phi(M_l)$ difieren en a lo sumo $C q^2 n^{-100}$. El incremento es siempre no negativo y a lo sumo $2h$. En $\mathcal M_1(h)$ vale al menos $h$ si el recorte y el acceso no fallan. En la opción dos vale cero fuera de $\mathcal M_2(2h)$. Multiplicando por el indicador de $\mathcal B$ e integrando en la primera hoja y los datos se obtiene
$$
       \mathbb P(\mathcal B\cap\mathcal M_1(h))
           \le 2\mathbb P(\mathcal B\cap\mathcal M_2(2h))+C n^{-98}.
$$
El argumento sólo compara un máximo escalar por vez. No se ha supuesto la aproximación de la ley conjunta de dos máximos que se está investigando.

## 4. Prueba con dos hojas

En la opción dos se extiende $\mathcal G_2$ a $V$ tomando el máximo sobre la misma red de $w$. Al reemplazar el máximo de $V\cap\mathcal D$ por el de $V$ en la prueba se paga a lo sumo $h$ de margen adicional salvo costo $\le Cn^{-100}$. Basta (ModuloCaja) de [módulo](../cuantitativo/modulo.md) en ambas hojas en radio $Cq$ y a distancia $2\Delta_{Ts}$, pues se trata de supremos en familias fijas y el movimiento de la coordenada común cuesta a lo sumo el módulo de cada hoja. Se puede usar $D=C'\Lambda^{1/3},u=C'\sqrt{\log(Ts)}$ tomando $C'$ grande. En $J_1$ se puede aumentar el conjunto al continuo libremente para la cota superior de probabilidad.

Condicionadas sólo en los datos de tramos largos, ambas hojas son independientes. Aplicamos (ContactoCelda) de [contacto](contacto.md) con el mismo intervalo $J_1$ para la variación y para el casi máximo con margen $3h$. Las posiciones de entrada caen en una ventana polilogarítmica y basta $B=1$ en el rango de $r$. Así la probabilidad por pareja y celda, incluidos los fallos, es a lo sumo
$$
                 C\Lambda^C r^4+C n^{-98}.
$$
Unimos sobre $m$ índices y a lo sumo $C R n^{2/3}$ celdas. Como $r^4=n^{-7/6}$, resulta $C m\Lambda^C n^{-1/2+1/1000}+C m n^{-96}$, lo que implica (SinBifurcacion).

