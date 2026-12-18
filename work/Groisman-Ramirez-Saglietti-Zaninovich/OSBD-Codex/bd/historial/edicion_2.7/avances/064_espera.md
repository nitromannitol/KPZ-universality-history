# 064 · Alturas bajas, última espera y ley inclinada

14 de diciembre de 2026, versión 1. BD bilateral lateral, tasa uno, ley ordinaria en la recta salvo inclinación indicada. $G_t$ es la altura en cero en el plano original o en la semilla vertical de 062 v1. Usamos 001 v2 §1, 002 v2 §1, 004 v1 §§2–4, 014 v2 §1 y 062 v1 §§1–4. Conservamos $v_0=v(0)$ y $e(t)=t^{3/4}\log^{-1/4}(2+t)$.

## 1. La marca que superaría un nivel

Con los perfiles originales, incluidos los precios $-\infty$ de la semilla hasta el acceso, definamos
$$
     D_t=\max(h_{-1}(t),h_0(t)+1,h_1(t)),\qquad
     \tau_m=\inf\{t\ge0:D_t>m\},\qquad A_m=\mathbb E e^{\tau_m}
$$
para $m\ge0$ entero. Ponemos $A_{-1}=0$. El proceso $D$ es la lectura que produciría una marca adicional de cero. Es finito, entero, no decreciente, continuo por la derecha y $D_0=1$. La parada $\tau_m$ es finita casi seguramente por los cobros en cero. Si en $\tau_m>0$ la marca es en cero, el nuevo valor de $G$ es $D_{\tau_m-}\le m$. Si la marca es vecina, $G$ conserva su valor, que es a lo sumo $m$. Así en todos los casos, incluido $\tau_0=0$, el primer tiempo en que $G$ supera $m$ es $\tau_m+X_m$ donde $X_m$ es exponencial de tasa uno independiente del pasado hasta $\tau_m$, por Markov fuerte. Ninguna independencia entre distintos niveles es necesaria.

Resulta para $T\ge0$ la identidad
$$
 \begin{aligned}
     e^T\mathbb P(G_T\le m)
         &=\mathbb E e^{T\wedge\tau_m}
           =1+\int_0^T e^t \mathbb P(D_t\le m)\,dt,\\
     A_m&=1+\int_0^\infty e^t \mathbb P(D_t\le m)\,dt .
 \end{aligned}
 \tag{387}
$$
Al condicionar el pasado parado en $G_T\le m$, su densidad respecto de la ley ordinaria de ese pasado es exactamente $e^{T\wedge\tau_m}/\mathbb E e^{T\wedge\tau_m}$.


## 2. Amplitud y condicionamiento

Para constantes numéricas $C,d>0$ en ambas lecturas, con $a=m/v_0$,
$$
 \begin{aligned}
   \frac{e^a}{C(1+m)}\le A_m
             &\le\exp\{a+C(1+e(m))\},\\
   0\le1-\frac{e^T\mathbb P(G_T\le m)}{A_m}
             &\le C\exp\{C e(m)-d(T-a)\}\qquad(T\ge a).
 \end{aligned}
 \tag{388}
$$
Además $A_m>A_{m-1}$ para todo $m\ge0$. Si $\mathbb Q_m$ es la ley del pasado parado con densidad $e^{\tau_m}/A_m$, la distancia en variación total entre $\mathbb Q_m$ y la ley condicionada de §1 no supera el último miembro de (388).

En efecto por (376), usando las dos semirrectas en el tiempo determinista $t$ como si se añadiera una última marca, para $0\le\lambda\le3/(2v_0)$
$$
                    \mathbb E e^{-\lambda D_t}
            \le\exp\{-\lambda v_0t+C(1+e(t))\}.
 \tag{389}
$$
Así para $t\ge a$,
$$
             e^t\mathbb P(D_t\le m)
                   \le\exp\{a-(t-a)/2+C(1+e(t))\}.
$$
Se tiene $C e(t)\le C'(1+e(m))+(t-a)/4$, separando $a\le t\le2a$ y $t>2a$. En la primera parte basta la comparabilidad con $e(a)$ y en la segunda $e(t)=o(t)$. En (387) se usa la cota uno para la probabilidad hasta $a$ y se integra el último mayorante después. Esto da la cota superior de $A_m$ y la del error absoluto en el segundo renglón antes de dividir por $A_m$. La inferior se obtiene de (374) con $T=a,x=0$ cuando $a\ge2$, y de $A_m\ge1$ en el resto. Se absorbe el factor polinómico al dividir.

La ley $\mathbb Q_m$ contiene una fracción $e^T\mathbb P(G_T\le m)/A_m$ de la ley condicionada, por comparación de las densidades, lo que prueba la cota en variación total. Para $m\ge1$ el suceso de tener exactamente $m-1$ marcas en cero y ninguna en sus dos vecinos a tiempo uno tiene probabilidad positiva. Allí $D_1=m$ y se conserva durante un intervalo de longitud positiva. Por (387) se obtiene $A_m>A_{m-1}$, valiendo $A_0=1$. En particular para cada $m$ fijo,
$$
            e^T\mathbb P(G_T=m)\longrightarrow A_m-A_{m-1}>0 .
 \tag{390}
$$

## 3. La ley por encima del punto crítico

Para $\lambda>1/v_0$ pongamos
$$
    C(\lambda)=\sum_{m\ge0}e^{-\lambda m}(A_m-A_{m-1})
              =1+\int_0^\infty e^t\mathbb E e^{-\lambda D_t}\,dt .
$$
La serie es finita por (388) y la igualdad es Tonelli aplicado a (387), o la descomposición por la última marca. Más precisamente, con $L_T=T-R_T$ el tiempo de la última marca de cero y $L_T=0$ si no hubo marca, la medida conjunta de $(L_T,G_T)$ multiplicada por $e^T e^{-\lambda G_T}$ es exactamente
$$
          \delta_{(0,0)}+
      {\bf1}_{0<t<T}\,e^t\,dt\sum_{m\ge1}
               e^{-\lambda m}\mathbb P(D_t=m)\delta_m .
 \tag{391}
$$
Se obtiene integrando el instante final $t$ con densidad $e^{-(T-t)}$, pues el pasado anterior a esa marca tiene ley ordinaria en esa integral. También se deduce por la fórmula de adición de una marca, exigiendo que no haya ninguna posterior en la columna.

Sea $M_T(\lambda)=\mathbb E e^{-\lambda G_T}$. Para cada $\epsilon>0$, uniformemente en $\lambda\ge1/v_0+\epsilon$,
$$
               0\le C(\lambda)-e^T M_T(\lambda)
                                      \le C_\epsilon e^{-d_\epsilon T}.
 \tag{392}
$$
En efecto, para la integral restante basta (389) con $\lambda'=\min(1/v_0+\epsilon,3/(2v_0))$. En la ley con densidad $e^{-\lambda G_T}/M_T(\lambda)$, el par $(L_T,G_T)$ converge en variación total con el mismo orden de error a la medida de (391) sin corte superior en $t$, dividida por $C(\lambda)$. Es la normalización de una restricción y $C(\lambda)\ge1$. También se tiene convergencia de todos los momentos conjuntos para cada $\lambda$ de ese intervalo, por la cola exponencial en $t$ y por (388) en $m$. Para la ley conjunta del pasado hasta la última marca se puede conservar en (391) el perfil y las marcas hasta $t$ en lugar del solo $D_t$, incorporando al final la actualización en cero. La estimación del error es idéntica.

## 4. En el punto crítico

Para $\lambda_c=1/v_0$ se tiene
$$
                 1+dT\le e^T M_T(\lambda_c)
                         \le\exp(C e(T))\qquad(T\ge2).
 \tag{393}
$$
En efecto $\mathbb E D_t\le t v_0+C$ pues $\mathbb E G_t\le t v_0$ y la actividad de cero tiene media uniformemente acotada por (24) y 014 §1, con el cono en tiempos acotados. Por Jensen el integrando de (391) sumado en alturas es al menos una constante a todo tiempo. La otra cota es (373). Bajo la inclinación crítica, $L_T$ y $G_T$ divergen ambos en probabilidad, porque para todo límite fijo la masa de (391) restringida a tiempos menores es acotada, y la restringida a alturas menores también por (387)–(388). Esto no fija la escala de ninguna de las dos variables en esa ley.
