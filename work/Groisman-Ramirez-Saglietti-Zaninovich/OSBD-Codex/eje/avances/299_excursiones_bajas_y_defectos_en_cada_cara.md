# Excursiones bajas y defectos en cada cara

**14 de diciembre de 2026. Objetivo A.** Damos una identidad para la suma sobre los semiejes sin el vértice de [294, (7)]. La descomposición deja explícito un único paso entre caras y conserva todas las posibles vueltas posteriores. Las letras, el armónico $H_q$, las etiquetas y los costos $U,V,W,D$ son los de [294, §§2,4], las caras $A,B$ y el parámetro $x$ los de [297].

## 1. Las dos diferencias

Empezando con la ley transformada en $A_m$ o $B_m$, para cada umbral entero $k\ge0$ definimos
$$
 \begin{aligned}
   a_{A,k}(m)&=\Pr_{A_m}(U\ge k),&
   b_{A,k}(m)&=\Pr_{A_m}(D\ge k),\\
   a_{B,k}(m)&=\Pr_{B_m}(V\ge k),&
   b_{B,k}(m)&=\Pr_{B_m}(D\ge k,\ W\ge k).
 \end{aligned}                                                   \tag{1}
$$
Son uno a $k=0$. El subíndice $A$ corresponde a $i=0$, el $B$ a $y=0$. En la condición de $b_{B,k}$ se puede agregar al inicio una etiqueta virtual de $Q$ con $j=0$ inmediatamente después. Así la regla de pares incluye el costo $W$. Las diferencias $\Delta_{U,k}=b_{U,k}-a_{U,k}$, aquí con $U$ como índice de cara, son no negativas. En efecto el costo de cada par es $j$ después de la etiqueta $Q$ más el número de saltos $P$ intermedios, o bien $j$ antes de la etiqueta $P$ más el número de saltos $Q$ intermedios. Esto incluye el par virtual.

La primera probabilidad $a_{A,k}$ es independiente de $m$ pues no se usan etiquetas de $P$. Para $m\ge1$ se tiene
$$
\begin{aligned}
 z^-_{m,0}(q)+z^-_{0,m}(q)
 = \sum_{k\ge1}\big[&
    \Delta_{A,k}(m)b_{B,k-1}(m)+a_{A,k}\Delta_{B,k-1}(m)\\
    &+a_{A,k-1}\Delta_{B,k}(m)+
            \Delta_{A,k-1}(m-1)b_{B,k}(m)\big].
\end{aligned}                                                     \tag{2}
$$
Para $a=m,b=0$ en [294], el pasado empieza en $A_m$ y el futuro en $B_m$. Aquí $d'_1=W^-=0$ por la etiqueta del primer $P$ pasado. La diferencia de las colas de $d'_{12},d'_2$ es $b_{A,k}(m)b_{B,k-1}(m)-a_{A,k}a_{B,k-1}(m)$ por independencia. Para $a=0,b=m$ el pasado empieza en $B_m$ y el futuro en $A_{m-1}$. Aquí $d'_2=0$ y las colas a restar son $b_{B,k}(m)b_{A,k-1}(m-1)$ y $a_{B,k}(m)a_{A,k-1}$. Esto prueba (2) por [294, (8)]. En particular se incluye la corrección de una unidad a $m=1$.

## 2. Una excursión por debajo del umbral

Fijemos $k\ge1$ y pongamos $\mathcal S=\{(i,y)\in\mathbb N_0^2:iy=0\}$. Identificamos $A_m,B_m$ con sus proyecciones en $\mathcal S$, especificando $j$ aparte. En $\mathcal S$ el vértice es **un solo** estado. En las restricciones a una cara se incluye siempre $m=0$.

Llamamos alto al conjunto $j\ge k$. Un par que cubre un estado alto tiene costo al menos $k$, pues su costo domina el valor de $j$ en cada corte entre sus etiquetas. Sólo hay que comprobar los pares dentro de cada excursión baja, incluida la bajada de entrada y la subida de salida. En efecto si el corte justo después de la primera etiqueta o antes de la segunda ya es alto el par tampoco puede violar el umbral. La etiqueta virtual sólo interviene en el tramo inicial bajo. Bajo la ley transformada se sale de cada tramo bajo y sólo hay un número finito de ellos, por [296, §2].

En un tramo bajo admisible para la regla de pares, **todo corte bajo está en** $\mathcal S$. Si $i>0$, el último $Q$ hasta el corte debe estar etiquetado. Para el tramo inicial se usa $i_0=0$ en $A$ o la etiqueta virtual en $B$. Para los otros tramos la entrada ya es un $Q$. Cada $Q$ sin etiqueta se produce con $i=0$ y para volver a $i>0$ se requiere $N$. Si además $y>0$, el próximo $P$ tiene etiqueta y existe a más tardar a la salida. El costo del par es entonces el $j$ del corte, menor que $k$. Por la misma razón los estados inmediatamente anterior a la bajada y posterior a la subida pertenecen a $\mathcal S$, pues la bajada no disminuye $i$ ni cambia $y$, y la subida no aumenta $y$ ni cambia $i$. Siempre probamos la regla de pares completa, sin suponer que la condición $iy=0$ baste.

En la regla individual $U\ge k$ todos los $Q$ con llegada baja carecen de etiqueta. En cada tramo bajo esto impone $i=0$ desde antes de la bajada hasta después de la subida si el estado inicial de la prueba es $A_m$. Para $V\ge k$ se requiere que todo $P$ con partida baja carezca de etiqueta, lo que equivale a $y=0$ en todo el tramo bajo y en sus dos extremos altos, pues sólo un $P$ puede vaciar $y$. Esto rige desde $B_m$. En ambas reglas individuales se conserva la regla de pares correspondiente.

## 3. Núcleos ordinarios y cotas

Todos los núcleos siguientes se toman con los relojes ordinarios sin transformación. Se descarta toda trayectoria que pase por $j=-1$. Escribimos $\bar A=B$ y $\bar B=A$ y omitimos $k$ en las matrices.

* $G$ en $\mathcal S$ es la integral en $t$ del núcleo alto con $j=k$ al inicio y al final, sin bajar de $k$. Sus bloques son $G_{UV}$ dados por las integrales de $K_{UV}$ de [297]. Sea $G_U=G_{UU}$.
* $L$ va de $\mathcal S$ en $j=k$ al mismo espacio a la primera vuelta a $k$ después de una bajada inmediata. Contamos la bajada con su **tasa** y el resto con probabilidades ordinarias de letras sucesivas. Se exige la regla de pares del §2. $L_U$ es la misma definición desde la cara $U$ con la regla individual respectiva, termina en esa misma cara.
* $M_U$ va de $U_m$ a $j=0$ hasta la primera subida a $k$ con la regla individual para la cara $U$. La primera letra usa su probabilidad ordinaria. Sea $M_U^{\rm par}$ la versión con la regla de pares inicial de (1), con destino en $\mathcal S$.
* $E_U$ es la restricción de $L$ a salidas desde $U$ menos $L_U$ extendido por cero fuera de la cara de destino. Del mismo modo $E_U^0=M_U^{\rm par}-M_U$. Ambas diferencias toman valores no negativos.

Se tienen las siguientes cotas uniformes. La longitud $l$ cuenta todas las letras, también las de entrada y salida cuando existen. La norma de fila en cada núcleo bajo a longitud $l$ es $\le C e^{-d l}$ y, para $M_U^{\rm par}$ y $M_U$, es cero si $l<k$. En $E_U,E_U^0$ además se requiere $m\le l$, luego la coordenada no nula final vale a lo sumo $2l$. Las mismas mayoraciones con constantes ajustadas valen para los módulos de las dos primeras derivadas en $x$.

En efecto la tasa de entrada está acotada. Mientras haya que leer tres letras más en el nivel bajo, la palabra $N,N',P$ mata, viola el umbral de pares o ya obliga a terminar el tramo. Tiene probabilidad uniforme positiva. Usar bloques independientes de tres da la cota exponencial. Si $l<m$ en $A_m$ se mantiene $y>0$ y no puede haber un $N$ en el tramo admisible. Si $l<m$ en $B_m$ se mantiene $i>0$ y se impone $y=0$ abajo. Así la condición individual es necesaria en esos casos. Las derivadas cuestan a lo sumo $C(1+l)^2$ sobre cada peso de palabra por las tasas en $[1,2]$. Esto prueba las cotas.

Pongamos $\bar z=(y,i)$ para $z=(i,y)$ y $w(z)=q^{i+y}$. Por inversión,
$$
       w(z)L(z,z')=w(z') L(\bar z',\bar z),\qquad
       q^m L_A(m,n)=q^n L_B(n,m).                                 \tag{3}
$$
La inversión intercambia las dos etiquetas, conserva el costo de cada par por sus dos expresiones y permuta las dos reglas individuales. El peso de una palabra de $l$ letras es el producto de sus tasas dividido por $(2+2\mu)^{l-1}$, lo que da (3) por [297, §1].

## 4. Suma de las vueltas

Denotamos $h(z)=1+i$ y $h_k(z)=H_q(i,k)$, con restricciones $h_U$ y $h_{k,U}$ a cada cara. En particular $h_A(m)=1$, $h_B(m)=1+m$. Si $P$ es un núcleo no negativo, $P f$ denota la suma en su variable de llegada contra $f$. Se tiene
$$
 \begin{gathered}
  h\le h_k\le (k+1)^2 h,\qquad
  GL h_k\le\rho h_k,\qquad
  G_U L_U h_{k,U}\le\rho h_{k,U},\qquad 0<\rho<1,\\
                        Gh\le 3h .
 \end{gathered}                                                   \tag{4}
$$
Aquí $G$ se interpreta como matriz en $\mathcal S$, sin repetir el origen.

En efecto $G$ seguido por la tasa de una bajada da la ley de la primera bajada desde el nivel alto en los estados indicados. Por tanto la fila sin pesos de $G$ tiene suma $\le1$ pues la bajada por $N$ tiene tasa uno en todos los estados. Para la cota con $h$ usamos la transformación por $H_q(i,1)$ en el nivel de salida, es decir con la coordenada $j$ trasladada en $1-k$. A la primera bajada por $N$ el peso es $H_q(i+1,0)=i+2$ para $i$ justo antes de bajar. Por la identidad de cambio de ley en esa parada finita se obtiene $Gh\le H_q(i,1)=2+q+(1+q)i\le3h$. Basta sumar la identidad a cada índice de letra de la parada, sin pasar por un cambio de ley en tiempo infinito.

Para $GL$ el cociente del peso final $h_k$ por el inicial corresponde a la transformación sin trasladar. Así la suma normalizada es la probabilidad de una primera bajada seguida de una vuelta admisible. Desde $j=k$ la palabra inicial $N,N',P$ produce un par de costo $k-1$, con probabilidad uniformemente positiva bajo la transformación, pues termina en $j=k$ aumentando $i$ en uno. Esto prueba la contracción también para la ley individual. Las cotas entre los pesos son inmediatas por [294, (3)].

En particular las siguientes series convergen en las respectivas normas de supremo divididas por $h_k$ o $h_{k,U}$,
$$
      F=\sum_{l\ge0}(GL)^l h,\qquad
      R_U=\sum_{l\ge0}(G_U L_U)^l,\qquad F_U^0=R_U h_U .             \tag{5}
$$
Para el operador se toma la norma inducida. Por [296, (4)] la probabilidad de no volver a bajar desde $j=k$ bajo la ley transformada, multiplicada por el peso inicial, es $h$. De (5) resulta entonces que $F/h_k$ es la probabilidad de cumplir la regla de pares desde ese estado alto, y $F_U^0/h_{k,U}$ la análoga individual en $U$. Usamos la descomposición única por todas las vueltas, con las etiquetas inicial y final de cada tramo bajo incluidas como en §2. Las reglas individuales restringen la cara de la siguiente entrada aunque las dos colas se muevan libremente arriba.

Con $F|_U$ para la restricción a una cara y $G_{U\bar U}^{>0}$ para el bloque con la columna cero suprimida, se obtiene la identidad
$$
\begin{aligned}
 h_U a_{U,k}&=M_U F_U^0,\qquad h_U b_{U,k}=M_U^{\rm par} F ,\\
 h_U\Delta_{U,k}
  &=E_U^0 F + M_U R_U\left[G_U E_U F+
               G_{U\bar U}^{>0} (L F)|_{\bar U,>0}\right].
\end{aligned}                                                      \tag{6}
$$
La primera línea se deduce por el primer acceso a $k$ desde cero. Para la segunda, restringimos $F=h+GLF$ a $U$ y restamos $F_U^0=h_U+G_U L_U F_U^0$. Se obtiene
$$
 F|_U-F_U^0=G_U L_U(F|_U-F_U^0)+
              G_U E_U F+G_{U\bar U}^{>0}(LF)|_{\bar U,>0}.
$$
El vértice se asigna al bloque propio. Aplicar (5) y usar la primera línea da (6). $\square$

La identidad aísla una primera diferencia respecto de la exigencia individual. Puede ser una excursión cuya longitud alcanza la coordenada de partida o bien una visita a la cara opuesta en un tramo alto. En este último caso la suma sobre las coordenadas grandes requiere estimar los dos factores que rodean al núcleo de [298].
