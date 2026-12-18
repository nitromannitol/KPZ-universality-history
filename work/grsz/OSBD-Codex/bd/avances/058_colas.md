# 058 · Dos colas en la escala de altura y desvíos de los óptimos

14 de diciembre de 2026, versión 1. BD bilateral lateral sobre la recta, ley ordinaria a tasa uno. Usamos 001 v2 §§1–3, 002 v2 §§1–4, 010 v2 §1, 013 v2 §3, 019 v1 §1, 030 v1 §§1–3, 035 y 036 v1, 055 y 056 v1. El problema de aumentar exponentes de cola a partir de cotas más débiles aparece también en el trabajo de Ganguly y Hegde para el modelo dirigido en el plano, identificado en el apéndice. Aquí se demuestra la iteración para los relojes bilaterales, incluyendo el fallo de acceso.

## 1. Escalas y cotas

Tomemos los compactos separados de cero y la hipótesis (282) en $r$ con $0<\alpha\le1$ de 056. Sean $c=v'(r)$, $\theta=1/(2+\alpha)$ y, a duración $T$ grande,
$$
    B=(C_0 T)^\theta,\qquad h=B^{-1},\qquad R=B^2,\qquad
    Q=B/\delta,\quad
    \beta=\frac1{1-\theta},\qquad \nu=\frac1{1-2\theta},
$$
donde $\delta$ es la mayor de las dos raíces en módulo del error de tangencia a nivel $B/T$. Para la semilla de altura cero sólo en $x$ consideramos $n=y-x$ con $|n-cT|\le Q/128$. Escribamos
$$
       F=W_T(r;y)-Tv(r)
       \quad\text{o}\quad
       F=H^+_{0,T}(x,y)+rn-Tv(r).
$$
El piso cero se usa sólo en la lectura. Para $a\ge1$ y alguna constante $d>0$ se obtienen
$$
 \begin{aligned}
   \mathbb P(F>aB)&\le C\exp\{-d\min(a^\beta,aB)\},\\
   \mathbb P(F<-aB)&\le C\exp\{-d a^\beta\}.
 \end{aligned}
 \tag{346}
$$
Para los óptimos hacia $y$ a tiempo $T$ del respectivo problema, y $s\ge1$,
$$
  \mathbb P\left\{\exists\ \text{óptimo }\pi:
       \sup_{0\le t\le T}|i(t)-y+c(T-t)|>s R\right\}
              \le C\exp\{-d\min(s^\nu,s R)\}.
 \tag{347}
$$
La existencia de un óptimo de semilla en el suceso exige acceso. La presión de 013 satisface, para $\lambda>0$ suficientemente pequeña,
$$
                  0\le\mathcal P(\lambda,r)-\lambda v(r)
                                \le C\lambda^{2+\alpha}.
 \tag{348}
$$
Las constantes son uniformes dados los parámetros de 056. En casi toda pendiente interior se toma $\alpha=1$, con $\beta=3/2$ y $\nu=3$. Ninguno de estos resultados exige una separación cuadrática inferior de la tangente. Son cotas superiores de probabilidades.

## 2. Exceso en dos tiempos libres

Para toda duración $t>0$ escribimos $B_t=(C_0 t)^\theta$, $h_t=1/B_t$, $R_t=B_t^2$. Conservamos $\xi=i-ct$, $D_b(\pi)=\sup|\xi-b|$ y $Z_r$ de 035 §1. Para caminos de dos tiempos libres en $[0,T]$ con un extremo especificado en $|\xi-b|\le R$ y el otro libre, se tiene
$$
  \mathbb E\exp\left(\frac{d}{B}
        \sup_\pi\{Z_r(\pi)+d' h D_b(\pi)\}\right)\le C .
 \tag{349}
$$
Se permite imponer la condición a la salida o a la llegada. Damos el ajuste de (203) a las nuevas escalas.

Para $t=2^{-j}T\ge1$ y $w\in\{r,r-h/4,r+h/4\}$ se requiere el máximo positivo de $Z_w$ en toda la duración $t$ con una celda final de radio $R_t$ y comienzo libre. Afirmamos que su norma $p$ es $\le C_p B_t$. En efecto a $t$ grande se aplica (335) con centro $r$ y paso $h_t$, de modo que $B'\le2B_t$ por (282). Esto da $U_z(t;c)\le C B_t$ para $z=w,w\pm h_t/4$. Para esos precios $t|v(z)-v(w)-c(z-w)|\le C B_t$ y su distancia a $r$ es $\le h_t/2$. Se puede usar (170) con coste espacial $C\sqrt l$ hasta $10l+20\le t^6$ por (333), pues $h_t\le t^{-1/4}$ para $t$ grande. En radio $l=C' s R_t$ el coste queda acotado por $C''s^{3/4}B_t$ para todo $s\ge1$, usando el coste de (168) cuando $s>t^2$. Así para una trayectoria con $s R_t\le D_{b'}\le2 s R_t$ respecto del centro terminal $b'$, $s\ge4$, el corte en el máximo apartamiento de 035 §2 da
$$
              Z_w\le P_1+P_2-(s-1)B_t/4+C B_t ,
$$
con $P_1,P_2$ de todas las normas fijas $\le C_p s^{3/4}B_t$. Una norma de orden $8p$ da coste en norma $p$ de la parte positiva $\le C_p s^{-1}B_t$ a $s$ grande. Se suman las coronas diádicas y se usa (170) directamente en la banda central. A $t$ acotado los radios $R_t$ son acotados y se utiliza la cota factorial de listas, también para los intervalos residuales de duración $\le2$.

Por las razones exactas $B_t/B=2^{-j\theta}$ y $R_t/R=2^{-2j\theta}$ se obtiene ahora (205), con la serie de razón $2^{(1+2\theta)/p-\theta}$ para $p$ grande. Los cobros en intervalos sucesivos de 035 §4 y la división en salidas de §5 usan $h R=B$ y $T h\mu([r-h,r+h])\le B$. Por tanto se deduce (349) de (206)–(207). En particular, cada cobro nuevo se busca a partir de la parada anterior en tiempo creciente, aun si se clasificaron las salidas desde la llegada.

El argumento de bloques de (208)–(209) da (348) tomando $\lambda B=d$ con $T$ real, pues $1/T=C_0(\lambda/d)^{2+\alpha}$. Por la fórmula de la presión como supremo y con $u=aB$ se elige $\lambda=\epsilon\min(1,(u/T)^{1/(1+\alpha)})$ para $\epsilon$ fija pequeña. La cota exponencial queda $\exp(-\lambda u/2)$, lo que da el primer renglón de (346). Para semilla se usa $H+rn\le W_T(r;y)$ en acceso y $Tv(r)-rn\ge0$ en la banda si $T$ es grande.

## 3. Momento exponencial del déficit por bisección

Fijamos $x,y,T$ en la banda del §1 y usamos los sitios enteros más próximos a la recta que une los extremos en los cortes diádicos. Escribamos $Q_t=B_t/\delta_t$ como en 056 a cada duración $t$ grande. Para $t\le T$ tenemos
$$
                          Q_t/t\ge Q/T .
$$
En efecto $B_t/t$ es decreciente en $t$. En cada semieje la raíz aumenta con el nivel y el cociente entre el error de tangencia y la distancia a $r$ es no decreciente en esa distancia. Debemos tomar el mínimo de ambos cocientes. Así, para cada subintervalo de longitud $t$ de la partición y su desplazamiento $m$ entre los puntos redondeados,
$$
               |m-ct|\le1+(t/T)Q/128\le Q_t/64
                              \qquad(t\ge t_0).
$$
Se ha fijado $t_0$ grande uniforme. Para el núcleo del intervalo con estos extremos sea
$$
                     D_t=(tv(r)-rm-H_t^+)^+.
$$
Por (339), $\|D_t/B_t\|_p\le C_p$ a $t\ge t_0$. También $0\le D_t\le C t$ y la probabilidad de falta de acceso es $\le C e^{-d t}$ por (10). Si $t\ge2t_0$ y ambas mitades tienen acceso, la concatenación con los mismos sitios redondeados da $D_t\le D_{t/2}^{(1)}+D_{t/2}^{(2)}$. Los dos términos del mayorante son independientes por disjunción temporal. Se aplicará la desigualdad en el éxito y se estimará el complemento separadamente sin condicionar la ley de las mitades.

Afirmamos que para una constante $\lambda_0>0$ pequeña se tiene en todos esos intervalos
$$
                     \mathbb E e^{\lambda_0 D_t/B_t}\le2.
 \tag{350}
$$
Con $Z=D_{t/2}^{(j)}/B_{t/2}$ y $\gamma=2^{-\theta}<1$, si $\mathbb E e^{\lambda_0 Z}\le2$ entonces
$$
   \mathbb E e^{\gamma\lambda_0 Z}
       \le1+\gamma\lambda_0\,\mathbb E[Z e^{\gamma\lambda_0 Z}]
       \le1+C\lambda_0
$$
por Hölder y la norma de orden $1/(1-\gamma)$ de $Z$. Por tanto en la etapa siguiente el momento de (350) es a lo sumo
$$
              (1+C\lambda_0)^2+C e^{-d t+C\lambda_0 t/B_t}.
$$
Elegimos un umbral fijo $t_1\ge2t_0$ grande y luego $\lambda_0$ pequeño para que esta suma sea $\le2$ a $t\ge t_1$ y (350) se cumpla directamente por $D_t\le C t$ debajo de $t_1$ hasta $t_0$. La inducción prueba la afirmación.

## 4. De un momento a una potencia mayor que uno

Sea $k\le T/t_0$ una potencia de dos y $t=T/k$. Fijemos ahora el mismo exponente $\lambda_0/B_t$ en todas las duraciones de la partición por encima de $t$. En las hojas el momento es $\le2$ por (350). Si los momentos en longitud $l$ son $\le M\ge1$, en longitud $2l$ son a lo sumo
$$
            M^2+C\exp(-d l+2C\lambda_0 l/B_t)
                         \le (1+C)M^2
$$
por la misma división según acceso y disminuyendo $\lambda_0$ si hace falta. Iterando,
$$
                   \mathbb E e^{\lambda_0 D_T/B_t}\le e^{C_1 k}.
 \tag{351}
$$
En particular no se demanda el éxito simultáneo de los $k$ accesos cortos. La probabilidad de $D_T>aB$ está acotada por $\exp(C_1 k-\lambda_0 a k^\theta)$. Si $aB>C_2 T$ el suceso es vacío. En los demás casos tomamos la mayor potencia de dos $k\le e_0 a^\beta$, con $e_0$ fijo pequeño para que $k\le T/t_0$ y $C_1 k\le\lambda_0 a k^\theta/2$. Si no existe basta la cota trivial con una constante. Esto da la segunda línea de (346) para semilla.

Para la recta usamos la semilla con $n$ el entero más próximo a $cT$. En acceso su premio más $rn$ está dominado por la recta. En falta de acceso se paga $Ce^{-dT}$, absorbible pues el déficit de la recta es a lo sumo $Tv(r)$ por la opción de esperar, y $a^\beta\le C T$ en el rango no vacío. Queda probada (346).

## 5. Desplazamiento de los competidores y de los ganadores

Se puede repetir (212) usando (349) en cada bloque de duración $T/k\ge t_0$ para $k$ diádico. Con centros de celda final $b_j$, al reservar la mitad de la penalización $d' h_{T/k} D_{b_j}$ se obtiene el decaimiento exponencial en la distancia de las celdas como en (208). Al sumar sobre las celdas intermedias y los bloques extremos queda un coste $e^{Ck}$ en el momento de exponente $d/B_{T/k}$, pues $R/R_{T/k}=k^{2\theta}\le k$. El desvío total está acotado por $R$ más la suma de las oscilaciones en los bloques. Así, para las rutas de (349),
$$
     \mathbb P\left\{\sup_\pi
       (Z_r(\pi)+d_1 h k^\theta D_b(\pi))
                          > C_3 k^{1-\theta} B\right\}\le C e^{-d_2 k}.
 \tag{352}
$$
Aquí los centros y la penalización son deterministas. La versión desde el otro extremo se obtiene reservando la penalización desde la celda inicial y sumando en el sentido opuesto.

Para $1\le s\le C_4 T/R$, con $C_4$ fijo grande, tomamos la mayor potencia de dos $k\le e_1 s^\nu$ con $e_1>0$ fijo pequeño según $C_4,t_0$. Se tiene $k\le T/t_0$ y, como $k^{1-2\theta}\le e_1^{1-2\theta}s$, de (352) resulta
$$
  \mathbb P\left\{\exists\pi:\ D_b(\pi)>sR,\quad
                Z_r(\pi)\ge-d_3 s^{\nu(1-\theta)} B\right\}
                         \le C e^{-d_4 s^\nu}
 \tag{353}
$$
para $d_3>0$ suficientemente pequeño. Se ajustan constantes a $s$ acotado. Para las lecturas de §1 tomamos $b=y-cT$. La probabilidad de que un ganador accesible tenga puntaje inferior al umbral de (353) se acota por la segunda línea de (346), con el mismo exponente $s^\nu$. Cuando $s>C_4 T/R$ basta el cono retrospectivo de alcance de Poisson desde el destino fijo, con fallo $\le C e^{-d_5 sR}$ eligiendo $C_4$ grande. Esto demuestra (347).
