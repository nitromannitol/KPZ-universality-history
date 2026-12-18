# Pruebas alrededor de un sitio ocupado del libre

**14 de diciembre de 2026.** Usamos [243] en un corte determinista. Derivamos dos fórmulas bajo condicionamiento por sitio, una cota para intervalos elegidos con los datos y una referencia exponencial a separación relativa pequeña.

## 1. Pareja bajo la ley por sitio

En la ley ordinaria de [243], con $0<a<b$, escribimos $g_i^\pm=\nabla f_i^\pm$, $\xi_i=g_i^--g_i^+$ y $p_*=(b-a)/(1+b)$. La ley por sitio $\mathbb P_*^\circ$ es la ley condicional a $\xi_0>0$, sin ponderar por su masa.

Bajo esta ley se puede construir toda la pareja como sigue. Las variables frescas de tipo $A$ tienen ley $\mathcal G(a)$ y las de tipo $B$ ley $\mathcal G(b)$. Todas las variables frescas en los tres renglones son independientes. Los subíndices de las dos ramas son los de las fórmulas.

* Con $A_0$ y $B_0'$ frescas, se pone $g_0^+=A_0,\ g_0^-=A_0+1+B_0'$.
* Hacia la derecha se parte de $Q_0=A_0$. Para $i=1,2,\ldots$ se toman $A_i,B_i$ frescas y se pone
$$
  \xi_i=(B_i-Q_{i-1})^+,\quad
  (g_i^+,g_i^-)=(A_i,A_i+\xi_i),\quad Q_i=A_i+(Q_{i-1}-B_i)^+.
                                                                    \tag{1}
$$
* Hacia la izquierda se parte de $\widetilde Q_{-1}$ fresca de tipo $A$. Para $i=-1,-2,\ldots$ se toman $R_i$ de tipo $A$ y $D_i$ de tipo $B$, frescas, y se pone
$$
  \xi_i=(D_i-\widetilde Q_i)^+,\quad
  (g_i^+,g_i^-)=(D_i-\xi_i,D_i),\quad
  \widetilde Q_{i-1}=R_i+(\widetilde Q_i-D_i)^+.                   \tag{2}
$$

Para la demostración usamos el estado $Q$ de [243, §4] en la ley ordinaria. La involución de [243, §2] aplicada a $(B_i,A_i,Q_{i-1})$ da $(D_i,R_i,Q_i)$ con $D_i=g_i^-$ y $R_i=\min(B_i,Q_{i-1})$. En cada intervalo finito el estado final es independiente de todas las salidas de las dos filas en ese intervalo, por iteración de la conservación producto. Así $Q_{-1}$ de razón $z_a/z_b$ es independiente de las filas de salida hasta $-1$, que tienen la ley producto indicada. La condición en cero pesa ese estado por $z_b^{Q_{-1}+1}$, de modo que su razón pasa a $z_a$. El exceso $B_0-Q_{-1}$ tiene ley $1+\mathcal G(b)$ independiente del estado y de esas filas en el condicionamiento. La variable $A_0$ y las entradas posteriores permanecen libres. La recurrencia hacia la derecha da (1). Invirtiendo la involución desde $\widetilde Q_{-1}=Q_{-1}$ se obtiene (2), pues $g_i^+=A_i=\min(D_i,Q_i)$.

## 2. Ciclos completos

En $\mathbb P_*^\circ$ enumeramos los sitios ocupados $S_j$, $j\in\mathbb Z$, en orden creciente con $S_0=0$. Los ciclos
$$
        \mathcal C_j=\big((g_i^+,g_i^-): S_j\le i<S_{j+1}\big)
$$
son elementos aleatorios independientes de la misma ley en el espacio de listas finitas. En efecto para los índices no negativos, al llegar al siguiente sitio la información de los ciclos ya completados incluye la distancia y sólo requiere del último $B_i$ la condición $B_i>Q_{i-1}$. Al fijar el valor del índice $i$ y las entradas anteriores, el exceso positivo adquiere la ley de $1+B_0'$ por falta de memoria. Es independiente de $A_i$ y de las entradas futuras, que se mantienen frescas. Como $Q_i=A_i$, el nuevo ciclo arranca siempre con la misma ley y sin dependencia de los completados. Se itera, usando la finitud de las distancias de [243, §4]. La identidad de invariancia por traslado al siguiente sitio de esa sección vale también al incluir los dos gradientes en la prueba, por la misma suma y su estacionariedad conjunta. Trasladando índices se obtiene la afirmación bilateral.

## 3. Promedio en intervalos aleatorios

Sean $M\ge1$, $M/2\le a<b\le2M$, $w\ge0$ entero y $f$ una prueba real medible determinista de módulo $\le1$ de la lista de pares de gradientes y sus indicadores de discrepancia en $[-w,w]$. Denotemos por $f_i$ la misma prueba reanclada en $i$ y definamos en la ley ordinaria
$$
   c_f=\frac{M}{1+b}\mathbb E_*^\circ f_0,\qquad
   Y_i=\mathbf1_{\{\xi_i>0\}}f_i-c_f\,\xi_i/M .
$$
Entonces para todo intervalo determinista finito de enteros $I$,
$$
               \mathbb E\left(\sum_{i\in I}Y_i\right)^2
                                 \le C p_* (w+1)|I| .             \tag{3}
$$
La media de cada sumando es cero por (2) de [243]. Para $m,k\ge1$ enteros y un intervalo determinista $I$ de $m$ enteros se deduce
$$
    \mathbb E\sup_{E}\left|\sum_{i\in E}Y_i\right|
               \le C\log(2m)\sqrt{k p_* (w+1)m},                 \tag{4}
$$
donde $E\subset I$ recorre las uniones de a lo sumo $k$ intervalos. No se exige independencia de la selección.

Para (3) sean $V_j=Y_{S_j}$ bajo $\mathbb P_*^\circ$. La variable $V_j$ es centrada, tiene segunda norma acotada por (2) de [243] y depende sólo de los ciclos con índices en $[j-w,j+w]$, porque sus longitudes son al menos uno. Para cada $i\in I$ la contribución del término diagonal y dos veces los de su derecha en la expansión del cuadrado es
$$
     p_*\,\mathbb E_*^\circ\left[
       V_0^2+2\sum_{j=1}^{|I|} V_0 V_j
                             \mathbf1_{\{S_j\le \max I-i\}}\right].
$$
Escribimos $d=\max I-i$. Los $j\le2w$ cuestan $O(w)$ dentro de la esperanza por Cauchy–Schwarz. Para $j>2w$ se tiene
$$
         \mathbb E_*^\circ[V_0 V_j\mathbf1_{\{S_{j-w}\le d\}}]=0
$$
por §2, ya que $S_{j-w}$ sólo usa longitudes de los ciclos de cero a $j-w-1$. La diferencia de indicadores exige $S_{j-w}\le d<S_j$. Se usa
$$
        |V_j|\le 1+\xi_{S_j}/(1+b).
$$
El mayorante es independiente de los ciclos de índice $<j$ y tiene media dos. Tanto $V_0$ como la diferencia de indicadores usan sólo esos ciclos. Por cada realización hay a lo sumo $w$ índices $j$ de la diferencia, al ubicar el último $S_l\le d$. Queda un costo $\le 2w\mathbb E_*^\circ|V_0|$ antes de duplicar los términos cruzados, que prueba (3) al sumar. Para (4) usamos en cada intervalo elegido los subintervalos diádicos maximales con la malla entera anclada al extremo izquierdo de $I$. Hay a lo sumo $2k$ por nivel tras reunir solapamientos. Por Cauchy–Schwarz basta en cada nivel la raíz de $2k$ por la suma de cuadrados de las sumas en todos los diádicos del nivel, bajo la misma raíz. Sus longitudes suman a lo sumo $m$. Así (3) y Jensen dan (4).

## 4. Referencia exponencial en un radio creciente

Sea $\mathcal R$ la ley de la pareja $(G_i^+,G_i^-)$ definida por §1 con variables frescas todas exponenciales de media uno y ninguna unidad añadida en cero. En particular
$$
            G_0^+=A_0,\qquad G_0^-=A_0+B_0'
$$
con las dos exponenciales independientes, y se usan (1)–(2) con esas leyes nuevas. Se puede acoplar $\mathbb P_*^\circ$ con $\mathcal R$ de modo que, para todo $L\ge1$ y $w\ge0$ entero, salvo costo
$$
        C(w+1)e^{-L}+ C(w+1)^2(1+L)\eta,\qquad
              \eta=|a/M-1|+|b/M-1|+1/M ,
$$
se cumplan simultáneamente
$$
 \begin{split}
   \max_{|i|\le w,\,\pm}|g_i^\pm/M-G_i^\pm|
                                &\le C(w+1)(1+L)\eta,\\
   \mathbf1_{\{\xi_i>0\}}&=\mathbf1_{\{G_i^->G_i^+\}}
                                       \qquad(|i|\le w).          \tag{5}
 \end{split}
$$
Para construir cada variable geométrica de media $u$ desde su exponencial $X$, se usa $\lfloor X/\log(1+1/u)\rfloor$. El inverso del logaritmo está en $[u,u+1]$ por integración. Excluyendo que alguna exponencial utilizada supere $L$, el error tras dividir por $M$ es $\le C(1+L)\eta$ por variable, incluso con el desplazamiento en cero. En las dos recurrencias el error de estado aumenta por paso en a lo sumo la suma de los dos errores nuevos, por la contracción de la parte positiva. Esto da la primera desigualdad. Para el signo de una comparación, fuera del recorte haría falta contabilizar el primer sumando del costo. Dentro de él basta excluir que la exponencial fresca comparada en (1) o (2) esté a distancia $\le C(w+1)(1+L)\eta$ del estado de la referencia. Antes del recorte la exponencial tiene densidad acotada por uno e independencia de ese estado. Sumando las probabilidades ordinarias se concluye (5). El origen está ocupado en las dos listas.
