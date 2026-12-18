# Borrar una separación elegida

La operación que necesitamos para comparar dos rellenos ordinarios va de una separación a una cota inferior de masa de contacto. Se considera una entrada entera antes de una losa, dos destinos $a<b$ al tiempo final y la elección inferior. Sea $(i,u)$ una separación en una marca real de la fila $l=i+1$. Antes de la marca los dos elegidos pasan por $i$, después el primero permanece en $i$ y el segundo está en $l$. Evaluemos (Datos-arista) e (Área) en el fondo **tras borrar esa marca**, con arista $(i,l)$ al mismo tiempo. Afirmamos
$$
   B_{ab}\ge1,\qquad I_{ab}\ge1/2,\qquad
      \frac{B_{ab}}{2I_{ab}}=\frac1{f_i+X_b}.
 \tag{Borrar}
$$

Denotemos las alturas antes de la marca por $h$, los premios futuros hacia $a,b$ por $P,Q$ y las alturas terminales con la marca por $F',G'$. Tenemos
$$
 \begin{gathered}
     h_i\ge h_l,\qquad F'=h_i+P_i,\qquad G'=1+h_i+Q_l,\\
     P_i\ge1+P_l,\qquad Q_i<1+Q_l .
 \end{gathered}
$$
La elección de $i$ como predecesora de $l$ permite igualdad de alturas. En la comparación de $Q_i$ con $1+Q_l$, una igualdad habría dado un camino ganador por la fila inferior $i$ en el corte posterior. Se permiten $P_l,Q_i=-\infty$.

En (Datos-arista) el vector de inserción simple en $l$ es exactamente $(F',G')$. Insertar en $i$ lleva su altura a $h_i+f_i$, donde $f_i=1+(h_{i-1}-h_i)^+$. Por tanto
$$
      X_a=f_i,\qquad X_b=(f_i+Q_i-1-Q_l)^+\le f_i-1,\qquad
      d_a=0,\quad d_b=f_i-X_b .
$$
La desigualdad usa integralidad y la última identidad usa que la opción desde $l$ tras ambas inserciones da $G'+f_i$. Resultan $B_{ab}=f_i-X_b$ e $I_{ab}=(f_i^2-X_b^2)/2$, lo que prueba (Borrar).

Sea $\mathcal C$ una región determinista de aristas y épocas dentro de la losa. Para cada punto de ella consideremos un ensayo no negativo $U(i,u,\omega)$ del ambiente sin la marca indicada. Entonces
$$
 \mathbb E\!\sum_{\substack{(i,u)\in\mathcal C\\
                     \text{separación elegida}}}
               U(i,u,\omega\setminus\{(i+1,u)\})
 \le\int_{\mathcal C} B_{ab}\,U\,d\lambda
 \le 2\int_{\mathcal C} I_{ab}\,U\,d\lambda .
 \tag{Separación-interior}
$$
Aquí en losa finita $\lambda$ usa la ley de sus relojes, conteo y Lebesgue. Es (Inserción) en la fila $i+1$, aplicando (Borrar) a la realización con la marca agregada y usando después (Mitad). Se puede condicionar en el exterior de cualquier recinto determinista que contenga las posibles marcas a borrar, con los datos previos y posteriores exteriores fijados. Si el ensayo en cada punto usa sólo las marcas exteriores a un recinto que contiene esa marca, puede leerse sin borrar nada.

Para la ley ordinaria estacionaria se ancla antes de un horizonte finito y se lo aumenta, por causalidad y monotonía de las integrales. Hay una única separación casi seguramente. En particular la distribución de la separación en filas y tiempos está dominada por la proyección de $2M_{b-a}\nu_{b-a}$, tras trasladar el primer destino a cero. La cota conserva también los ensayos exteriores indicados.

