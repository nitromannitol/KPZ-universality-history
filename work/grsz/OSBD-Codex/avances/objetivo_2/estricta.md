# La cota de varianza por integralidad es estricta

Bajo (CU), en el equilibrio ordinario y uniformemente para $\rho\in K\Subset I$, se tiene
$$
  \boxed{\displaystyle \inf_{n\ge1}D_n(\rho)\ge d_K>0,\qquad
           c\chi(\rho)\ge v(\rho)+2d_K.}
 \tag{Estricta}
$$
La constante se obtiene por una palabra fija de relojes. Usamos [contactos §1](contactos.md), [coalescencia §4](coalescencia.md) e [inversa](inversa.md), con el desempate inferior. El enunciado para $D_n$ no depende de haber probado (IB).

## 1. Un corte de partida con masa uniforme

Trabajamos con la medida $d\lambda$ de relojes ordinarios por conteo en $i$ y Lebesgue en $u<0$ para los destinos $a=0,b=n$. Escribimos $j=i+1$. Sea $E$ el evento de que, al añadir una marca en $j$ al tiempo $u$, resulte la separación elegida en esa marca. Por Mecke en la losa $[-T,0]$ la masa de $E$ en ese horizonte es la probabilidad de que los orígenes en $-T$ coincidan. En efecto se cuenta una sola separación cuando hay coincidencia por el desempate consistente. Al dejar $T\to\infty$ para cada $n$ fijo se obtiene $\int\mathbf1_E\,d\lambda=1$ por (DosOrigenes). Aquí basta incluso la prueba de (DensidadMonge) en [Objetivo 1 §22](../objetivo.md) para el árbol inferior y la unión sobre $n$ parejas vecinas. En el ambiente anterior a la adición, (Precios) de abajo implica directamente $J_i(u)$ y $D_i\le1$ de [Objetivo 1 §81.1](../prueba_objetivo.md), pues los máximos tras restar $P_i,Q_j$ quedan acotados por $0,1$ respectivamente cuando $h_i=0$.

Normalizamos las alturas en el corte restando la de $i$. Se pueden fijar un entero $C\ge1$ grande y $\tau\in(0,1/2)$ chico de modo que, con masa $\ge1/2$, se cumpla además
$$
       |h_k|\le C\quad(i-3\le k\le i+1),\qquad
       \text{no hay marcas en }[i-3,i+2]\times(u-2\tau,u).
 \tag{Inicio}
$$
En efecto se aplican (GradienteEstricto) a los cuatro gradientes y (RecienteEstricto) con duración uno al fallo del vacío, de probabilidad ordinaria $\le12\tau$ dados el futuro y la entrada a esa duración. Por (AristaCercana) se paga $O_K(e^{-k_K C}+\sqrt\tau)$, quitando el horizonte por monotonía. Sea $E_0$ el evento de todas las restricciones, incluyendo $E$.

Con $P,Q$ los precios futuros a los dos destinos desde $u$, en $E_0$ se tiene por [inversa](inversa.md)
$$
 h_j\le 0,\quad P_i\ge 1+P_j,\qquad Q_j\ge Q_i,\qquad
 h_k+P_k\le P_i,\quad h_k+Q_k\le1+Q_j\quad(\text{todo }k).
 \tag{Precios}
$$
Se usa la integralidad para $Q$. Son finitos $P_i,Q_j$, pudiendo ser $-\infty$ los precios de otros sitios. La marca que definía $E$ era hipotética y no se incluye en lo que sigue.

## 2. Desplazar el ensayo una fila y un poco hacia el pasado

En vez de intentar subir el gradiente en la propia fila de separación, ensayaremos el par $i-1,i$ en $u'=u-\tau$. En la caja vacía de (Inicio) imponemos exactamente estas marcas ordinarias, sin añadir la marca que definía $E$.

* Durante la primera mitad, $R=3C+10$ marcas en $i-2$.
* Durante la segunda mitad, $L+1$ marcas en $j$, seguidas de $L$ marcas en $i$, con $L=R+3C+10$.

Los demás relojes se conservan. En la caja se han incluido las filas de guarda, de modo que hasta $u$ ni el orden relativo con las marcas exteriores ni la posición temporal exacta de las nuevas letras importan. Las alturas fuera de las filas actualizadas no cambian respecto del caso vacío. Justo antes del ensayo la altura en $i-2$ es $H-1=R+\max(h_{i-3},h_{i-2})$. La marca de prueba en $i-1$ elevaría la altura de esa fila a $H$. Ponemos $B_0=1+\max(h_{i-1},0)$, la altura que daría la prueba sola en $i$. Así $H-B_0\ge3$.

Sea $Z$ el vector de alturas en los dos destinos con una sola marca de prueba en $i$, $\mathcal H$ con las marcas en orden $i,i-1$ y $\mathcal J$ en orden $i-1,i$. Las inserciones de prueba son al tiempo $u'$ para el cálculo con la palabra ordinaria recién descrita. Justo al llegar a $u$ las alturas en $(i-1,i,j)$ son respectivamente
$$
\begin{array}{c|ccc}
 &i-1&i&j\\ \hline
 Z&h_{i-1}&L+B_0&L+B_0+1\\
 \mathcal H&H&L+H&L+B_0+1\\
 \mathcal J&H&L+H+1&L+H+2 .
\end{array}
$$
La altura en $i-2$ es $H-1$ en los tres casos. En particular importa que las letras de $j$ precedan a las de $i$ en la segunda mitad. Las filas $i-2,i-1$ han crecido a lo sumo $R+2C+1<L$ respecto del ambiente vacío. Por (Precios) no pueden mejorar el máximo logrado desde $i,j$, y tampoco lo pueden hacer las otras filas no alteradas. Resulta
$$
\begin{array}{c|cc}
 & a & b\\ \hline
 Z & L+B_0+P_i & L+B_0+1+Q_j\\
 \mathcal H & L+H+P_i & L+\max(H+Q_i,B_0+1+Q_j)\\
 \mathcal J & L+H+1+P_i & L+H+2+Q_j .
\end{array}
$$
Con $h=H-B_0$ se sigue para el ensayo en $i-1,u'$ que
$$
 X_a=h,\quad d_a=1,\quad X_b=(h-1+Q_i-Q_j)^+\le h-1,\quad
 d_b=h+1-X_b .
$$
Luego $r=d_b-d_a=h-X_b$ y
$$
         D_{ab}=\sum_{z=0}^{r-1}\min(h,X_b+z)
                 =\sum_{z=X_b}^{h-1}z\ge h-1\ge1 .
$$

## 3. Costo bajo la ley ordinaria

Para cada $i,u$ fijos se condiciona en el exterior de la caja de (Inicio). La razón de la probabilidad de la palabra prescrita a la de la caja vacía es
$$
        \gamma_K=\frac{\tau^R}{R!}\frac{\tau^{2L+1}}{(2L+1)!}>0.
$$
La segunda fracción pide un orden fijo de las filas. El mismo exterior determina si, con la caja vacía, se tenía $E_0$. Se toma un ancla antes de la caja en ambos casos, restando la misma altura original en $i$. Por causalidad de la construcción ordinaria y por §2,
$$
 \mathbb E D_{ab}(i-1,u-\tau)\ge\gamma_K\,\mathbb P(E_0(i,u)).
$$
No se cambió la ley global del ambiente con una sustitución elegida después de ver los caminos. Se compararon dos eventos a índice y fecha fijos. Al integrar, el traslado $(i,u)\mapsto(i-1,u-\tau)$ es inyectivo y conserva conteo por Lebesgue en su imagen. Por positividad $D_n\ge \gamma_K/2$. Aplicar (VarEntera) y (VarLim) da (Estricta). En particular el coeficiente de la varianza temporal por unidad de tiempo excede al flujo medio en todos los compactos interiores.
