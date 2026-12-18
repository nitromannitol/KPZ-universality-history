# Sumas de observables Lipschitz a partir de los relojes pasados

**Refinamiento independiente de la identificación.** En la ley ordinaria $\mu_r$, para cada $p\ge2$ y todo intervalo $I$ de longitud $n\ge1$ se tiene, sin (CU),
$$
   X_I=\sum_{i\in I}(g_i(\eta_i)-\mathbb E g_i(\eta_i)),\qquad
   \|X_I\|_p\le C_p\sqrt{n\log(2+n)} .
   \tag{Actividad-log}
$$
Las funciones $g_i$ son deterministas de constante Lipschitz a lo sumo uno y pueden variar con el sitio. Las constantes son locales en el precio. Se usan (Dos-entradas), (Reloj), el confinamiento que sigue a (Tránsito-propio) y los momentos de un sitio. En particular se mejora la pérdida de potencia de (Actividad-intervalo) para $g_i=f$.

## 1. Costo de una proyección y suma de diferencias

Denotemos por $P_s X=\mathbb E[X\mid\mathcal F_{-s}]$ para $s\ge0$, con la filtración de los relojes. A tiempo cero se tiene $P_0 X_I=X_I$. Si $|J|\le C_0 R_s$, $s\ge1$, entonces
$$
                          \|P_s X_J\|_p\le C_{p,C_0} B_s .
$$
En efecto iniciamos a $-s$ una copia del equilibrio independiente del pasado y de los relojes de la losa. Usamos después los relojes comunes. El valor de $X_J$ en esa copia tiene media condicional nula dado $\mathcal F_{-s}$. Por Jensen basta (Dos-entradas) para la diferencia, pues se trata de funciones de Lipschitz uno.


Usaremos la siguiente desigualdad. Si $Z$ es medible en $\mathcal G$ y $\mathbb E[Y\mid\mathcal G]=0$, ambos en $L^p$, entonces
$$
                   \|Z+Y\|_p^2\le\|Z\|_p^2+(p-1)\|Y\|_p^2 .
 \tag{Suma-ortogonal}
$$
Para probarla derivamos dos veces $(\epsilon^p+\mathbb E|Z+uY|^p)^{2/p}$ en $0\le u\le1$, $\epsilon>0$. La derivada inicial es cero por la condición sobre $Y$. El término de segunda derivada de la potencia exterior es no positivo y el restante se acota por $2(p-1)\|Y\|_p^2$ usando Hölder sobre $\mathbb E |Z+uY|^{p-2}Y^2$. Se justifican las derivadas por dominación con las potencias de orden $p$ y se retira $\epsilon$ al final. Iterando, la norma al cuadrado de una suma de diferencias de martingala queda acotada por $(p-1)$ veces la suma de las normas al cuadrado. Se aplica también a variables condicionalmente independientes y centradas dada una misma información, revelándolas sucesivamente.

## 2. Localización de una diferencia

Para $s$ diádico, $s\ge2$, y $|J|\le R_s$ ponemos
$$
        D_{s,J}=P_{s/2}X_J-P_s X_J.
$$
Por §1 y la comparabilidad entre los radios y unidades de $s$ y $s/2$, $\|D_{s,J}\|_p\le C_p B_s$. Sea $b_J$ el centro del intervalo de filas. En la primera mitad de la losa, $-s\le u<-s/2$, consideramos sólo las marcas del tubo determinista
$$
                    |i-b_J-cu|\le A R_s,\qquad A\ge4 .
$$
Sean $\mathcal G_J(A)$ la información de estas marcas junto con $\mathcal F_{-s}$ y $D_{s,J}(A)=\mathbb E[D_{s,J}\mid\mathcal G_J(A)]$. Vale para todo $q>0$ fijo
$$
               \|D_{s,J}-D_{s,J}(A)\|_p
                             \le C_{p,q} B_s A^{-q}.
 \tag{Diferencia-local}
$$


En efecto reponemos por una copia independiente los relojes de la primera mitad exteriores al tubo y conservamos **todos** los relojes originales de la segunda. Usamos la misma entrada en $-s$. Denotemos por $X'_J$ la variable final en el ambiente modificado. Condicionalmente a $\mathcal F_{-s/2}$, la copia exterior y los relojes de la segunda mitad son independientes, cada uno con su ley ordinaria. Por tanto
$$
       \mathbb E[X'_J\mid\mathcal F_{-s/2}]
                     =\mathbb E[X_J\mid\mathcal G_J(A)],\qquad
       D_{s,J}-D_{s,J}(A)
                     =\mathbb E[X_J-X'_J\mid\mathcal F_{-s/2}].
$$
En ambos ambientes, por el confinamiento en duración $s$ a **las dos salidas extremas** que definen los gradientes de $J$, salvo costo $C_m A^{-m}$ todos los valores de esas alturas y las intermedias permanecen iguales. En efecto basta para cada ambiente que los óptimos ordenados en los extremos estén en el tubo durante la primera mitad. El margen $A\ge4$ absorbe el radio de $J$, sus vecinos y los redondeos. En cada sentido y para cada altura subsiste en el otro ambiente una opción óptima, por el orden de las trayectorias con desempate consistente.

Para pagar el fallo, los perfiles a tiempo $-s/2$ tienen ley ordinaria marginal y están acoplados con independencia conjunta de los relojes posteriores. Como la segunda mitad es común, por (Dos-entradas) el módulo de $X_J-X'_J$ tiene norma $2p$ acotada por $C_p B_{s/2}\le C_p B_s$, admitiendo una cantidad acotada de bloques. No se paga la suma de las normas crudas de los sitios. Jensen y Hölder con $m\ge 2pq$ dan (Diferencia-local).


Para $s=1$ tomamos $D_{1,J}=X_J-P_1 X_J$ y el tubo en la losa entera $[-1,0]$. La misma prueba da (Diferencia-local) y la cota cruda $C_p B_1$ porque $|J|\le R_1$ es acotado y se aplican los momentos locales en los dos ambientes.

## 3. Sumar los bloques y los tiempos

Tomemos el menor $T$ diádico $\ge1$ con $R_T\ge n$. Entonces $R_T\le C n$ y hay $O(\log(2+n))$ escalas hasta $T$ por (Reloj). Para una de ellas, $1\le s\le T$, partimos $I$ en bloques $J$ de $\lfloor R_s\rfloor$ filas con un posible resto final. Su cantidad $m$ cumple $m\le C n/R_s$, pues $R_s\le Cn$.

Cada $D_{s,J}(A)$ está centrada condicionalmente a $\mathcal F_{-s}$. Las diferencias $D_{s,J}(2A)-D_{s,J}(A)$ también lo están y son condicionalmente independientes dentro de cada clase de bloques módulo $\lceil16A+16\rceil$ por disjunción de los tubos anchos. Se usa $\lfloor R_s\rfloor\ge R_s/2$, admitiendo un último bloque más corto. Por (Suma-ortogonal), (Diferencia-local) y la desigualdad triangular entre clases,
$$
 \left\|\sum_J\big(D_{s,J}(2A)-D_{s,J}(A)\big)\right\|_p
           \le C_{p,q} A\sqrt m\, B_s A^{-q}.
$$
La misma cuenta en $A=4$ para $D_{s,J}(4)$ cuesta $C_p\sqrt m B_s$. Sumando las diferencias sobre $A=4,8,\ldots$ con $q>1$ y pasando al límite en $L^p$ resulta $\|D_{s,I}\|_p\le C_p\sqrt n$.


Por último,
$$
            X_I=P_T X_I+\sum_{s=T,T/2,\ldots,1}D_{s,I}.
$$
La norma $p$ del primer término cuesta $O_p(\sqrt n)$ por §1. Los sumandos, tomados en este orden, son diferencias de martingala desde $\mathcal F_{-T}$ hasta $\mathcal F_0$. Basta aplicar (Suma-ortogonal) a través de las escalas. Se obtiene (Actividad-log).

## 4. Consecuencia para la identidad de varianza

Sea $L=\log(2+n)$ y $\Theta<1/2$ como en (Reloj), tomando también $\Theta=1/3$ si vale (CU). En [N061 §5](objetivo_uno.md) se puede emplear (Tránsito-propio) para el tránsito y (Actividad-log) para la actividad. Así $\|\mathcal L G_{n,m}\|_2\le C\sqrt{L/m}$. El resto en la comparación con $cV_n/n$ es a lo sumo
$$
             C\big(\sqrt n\,t_*^{\Theta-1}
                         +t_*^\Theta\sqrt{L/m}+m/n\big).
$$
Elijamos $\delta=(1-2\Theta)/(3-\Theta)$, $b=1/(3-\Theta)$, $e=b(1-\Theta)$ y
$$
 t_*=n^{5/(2(3-\Theta))}L^{-b},\qquad
 m=\left\lceil n^{1-\delta}L^e\right\rceil .
$$
Son admisibles a $n$ grande. Los tres términos cuestan $O(n^{-\delta}L^e)$, pues $1/2-b\Theta-e/2=e$. Se obtiene
$$
       \frac{c V_n}{n}=\frac2n\sum_{m=1}^n M_m
                          +O(n^{-\delta}L^e).
$$
El borde exacto de orden $1/n$ de (Mixta-entera) está incluido en el error. Si (CU) vale, el resto es $O(n^{-1/8}\log^{1/4}(2+n))$. Ni esta fórmula ni su resto garantizan la convergencia de las masas.

