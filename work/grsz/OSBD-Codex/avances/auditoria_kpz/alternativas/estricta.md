# La varianza excede el piso de integralidad

Complemento de III.103 §1 e I.21. En el equilibrio ordinario a pendiente $r$, localmente en $I$, existe $\gamma_K>0$ tal que
$$
  \int D_{0,n}\,d\lambda\ge \gamma_K/2\quad(n\ge1),\qquad
  v'(r)\chi(r)\ge v(r)+\gamma_K.
$$
Sólo la última conclusión necesita la existencia del límite de masas. No se presupone (CU). Este refinamiento no es necesario para la identificación del campo.

## Separación en un índice fijo

Con el desempate inferior, sea $E(i,u)$ el evento de que al insertar en $l=i+1$ en $u<0$ la nueva marca sea la separación de las dos trayectorias dirigidas a $0,n$ en el tiempo cero. Por la unicidad y existencia de la separación ordinaria, la masa de este evento contra $d\lambda$ es uno. En efecto en $[-T,0]$ el conteo de las marcas con esta propiedad es el indicador de que ambos caminos ya coinciden en $-T$. Se aplica Mecke fila por fila e integración monótona, y luego se abre el horizonte. Las modificaciones se hacen sobre la configuración ordinaria con su entrada medible respecto del pasado.

Anclemos $h_i(u-)=0$. Para los premios futuros $P,Q$ hacia $0,n$, en $E(i,u)$ necesariamente
$$
\begin{gathered}
 h_l\le0,\qquad P_i\ge1+P_l,\qquad Q_l\ge Q_i,\\
 h_k+P_k\le P_i,\qquad h_k+Q_k\le 1+Q_l\qquad(k\in\mathbb Z).
\end{gathered}
$$
En efecto el avance hacia $l$ se produce desde $i$, luego la altura actualizada vale uno. En el corte superior el menor ganador hacia $0$ es $i$ y hacia $n$ es $l$. De ahí $Q_i<1+Q_l$, con integralidad y con la convención $-\infty$ si falta un acceso. Los precios $P_i,Q_l$ son finitos. Esto da $J_i$ y $D_i\le1$ de (Aristas) **en el fondo anterior** a la inserción.

Exijamos además $|h_k|\le C$ para $i-3\le k\le l$, con $C$ entero, y que en las seis filas $i-3,\ldots,i+2$ no haya marcas en $(u-2\tau,u)$, con $0<2\tau<1$. A horizonte finito, por (Aristas), (Sitio) a antigüedad cero en los cuatro gradientes y (Consulta) a duración uno, se pierde masa $\le C_K(e^{-d_K C/3}+\sqrt{12\tau})$. Para el último término se usó la cota $12\tau$ dada la historia hasta $u-1$ y los relojes posteriores a $u$. Abrimos el horizonte y elegimos $C$ grande y $\tau$ pequeño para conservar masa $\ge1/2$ en el evento resultante $E_0$.

## Lectura de la palabra

Volvemos a quitar la inserción que definía $E$. En el exterior determinado de modo que la caja vacía cumpla $E_0$, prescribimos en la caja la palabra ordinaria siguiente.

- Antes de $u'=u-\tau$, exactamente $R=3C+10$ veces la fila $i-2$.
- Después, $L+1$ veces $l$ y a continuación $L$ veces $i$, con $L=R+3C+10$.

Las filas de guarda $i-3,i+2$ no suenan. En $u'$ comparamos una inserción de prueba en $i$ con las dos en orden $i,i-1$ y en orden $i-1,i$. Llamemos a las tres versiones $Z,H,J$. Escribamos $A=1+R+\max(h_{i-3},h_{i-2})$, $B=1+\max(h_{i-1},0)$, $h=A-B\ge3$. Justo después de las pruebas, la fila $i-1$ tiene alturas $(h_{i-1},A,A)$ y la fila $i$ tiene $(B,B,A+1)$. Por el orden de las letras siguientes, al tiempo $u$ las parejas de alturas en $i,l$ son
$$
      L+(B,B+1),\qquad L+(A,B+1),\qquad L+(A+1,A+2),
$$
con suma componente a componente. Las otras filas crecieron menos de $L$ respecto del fondo vacío. Por las desigualdades de precios, las alturas terminales son, quitando $L$,
$$
 \begin{array}{c|cc}
       &0&n\\\hline
 Z&B+P_i&B+1+Q_l\\
 H&A+P_i&\max(A+Q_i,B+1+Q_l)\\
 J&A+1+P_i&A+2+Q_l .
 \end{array}
$$
Con las variables de (Datos-arista) en $(i-1,u')$ tenemos $X=H-Z$, $d=J-H$. Entonces $X_0=h$, $d_0=1$, $X_n=(h-1+Q_i-Q_l)^+\le h-1$, $d_n=h+1-X_n$. Por tanto
$$
              D_{0,n}=\sum_{z=X_n}^{h-1}z\ge1 .
$$

## Reintegración ordinaria

A cada índice y tiempo fijados, la probabilidad de la palabra dividida por la del vacío, condicionalmente en el exterior, es
$$
    \gamma_K=\frac{\tau^{R+2L+1}}{R!(2L+1)!}.
$$
El orden está prescrito y el ancla común se puede tomar antes de la caja. En consecuencia $\mathbb E D_{0,n}(i-1,u')\ge\gamma_K\,\mathbb P(E_0(i,u))$. El traslado preserva conteo por Lebesgue en su imagen. Integrar y usar positividad fuera de ella da la primera afirmación. Por (Masas), $2M_n\ge v(r)+\gamma_K$. Ahora (Constante-contactos) da la segunda afirmación.

