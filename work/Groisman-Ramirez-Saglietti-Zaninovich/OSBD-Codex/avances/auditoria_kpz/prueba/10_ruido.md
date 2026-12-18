# De la actividad en dos épocas al olvido de una entrada

## Comparación diádica

En el equilibrio ordinario escribimos $Y_t=J_0(t)-jt$, $j=v(r)$, $V(t)=\mathbb E Y_t^2$, $M=\mathbb E f_0^2$. Probaremos
$$
           |2 V'(t)-V'(2t)|\le C\log^3(2+t)\qquad(t>0).
 \tag{Doble-tiempo}
$$
Por compensación en la corriente centrada, $V'(t)=2\mathbb E[(f_0(t)-j)Y_t]+M$. A $s>t$,
$$
 \mathbb E[Y_tY_s]=\tfrac12[V(t)+V(s)-V(s-t)],\qquad
 \mathbb E[(f_0(s)-j)Y_t]=\tfrac12[V'(s)-V'(s-t)] .
$$
La primera identidad usa incrementos estacionarios, la segunda se obtiene derivando en $s$ por compensación. Las derivadas son continuas para tiempos positivos por ausencia de marcas en tiempos deterministas y las dominaciones de (Cruda) y (Gradiente) en intervalos acotados. Basta por tanto probar
$$
                |\mathbb E[(f_0(t)-f_0(2t))Y_t]|
                          \le C\log^3(2+t).
 \tag{Dos-actividades}
$$

Tomemos $F=h_0(t)$, $G=h_0(0)$, $R=h_0(2t)$ y el test $\Phi=F-G-jt=Y_t$ en (Potenciales). Usaremos los índices $F,G,R$ también para sus destinos. Sea $T=(2+t)^{64}$. Los dos potenciales con coordenadas que pagan $F,R$ se evalúan primero en $-T$ y después en sus respectivas épocas terminales.

**Pasado.** La diferencia al comienzo se integra sólo entre las amplitudes $A_F,A_R$ de respuesta. Su módulo en esperanza está acotado por
$$
 \mathbb E\sum_i |A^F_i-A^R_i|
                 (|Y_t|+2 f_i(-T)).
$$
Elijamos $b=\lceil C_0\log T\rceil$ con $C_0$ grande. Salvo probabilidad $\le C T^{-20}$ todas las amplitudes posibles en los conos son $\le b$ y $|Y_t|\le C(1+t)b^2$. Para lo primero usamos la unión en $[-4T,0]$ con (Gradiente) y el alcance de Poisson al resto. Para lo segundo truncamos el conteo en la fila cero a $C(1+t)b$ y cada amplitud en las marcas a $b$ por Chernoff e (Inserción). En ese evento el costo es $\le C(1+t)b^2 t(1+T)^{-1/4}\le C'$ por (Respuesta). En la excepción, para no arrastrar amplitudes iniciales ajenas a las respuestas, se usa directamente el mayorante $L_*(|Y_t|+2L_*)$ de la diferencia de las integrales, con $L_*=\sum_{a=F,G,R}L_a$ en (Masa-cruda). Su norma segunda es $O(T^2)$ por (Cruda) y (Masa-cruda). El error es acotado por Cauchy–Schwarz.


**Bordes.** Al llegar a $t$ el potencial de $F$ vale $\mathbb E[f_0(t)Y_t+f_0(t)^2/2]$. El de $R$ a $2t$ vale $\mathbb E[f_0(2t)Y_t]$. Cuando se cruza cero en cualquiera de los dos, o $t$ en el de $R$, se suprime una respuesta en una coordenada del test. Sólo la inserción en la fila cero la modifica, por una cantidad $\le f_0$ en el corte, y el intervalo de integración tiene longitud a lo sumo la misma amplitud. El costo es a lo sumo $M$ por cruce.

**Tramos abiertos.** Por (Peso-áreas) con $p=2$ basta sumar un número fijo de integrales de áreas ordenadas. Cada una sólo aporta en el intervalo anterior a sus dos destinos. En particular en $(0,t)$ pueden intervenir $F,R$, con ambos posteriores a la operación, y en $(t,2t)$ no quedan dos activos. Incluso si la contracción para $F,R$ mueve marcas a través del tiempo cero, el peso de área es uno. En la parte $f_i,K_i\le b$, (Niveles) cuesta $C b^3$. El resto en las filas $[-4T,0]$ tiene costo $\le CT^2 e^{-d b}$ por la cota $I_{ak}\le f_i^2$, (Gradiente) y la cola del número de antecesoras, con Cauchy–Schwarz. Más a la izquierda $X_a>0$ exige acceso desde $i$ a uno de los destinos en duración $\le T+2t$ y la suma de las raíces de las probabilidades de Poisson decrece exponencialmente en $T$. A la derecha no hay acceso. Esto prueba (Dos-actividades) y, con el término $M$ ya acotado, (Doble-tiempo).

## Recuperar la varianza temporal

A cada pendiente, $Y_s/s\to0$ en probabilidad por la ley de corriente, y en segunda media por (Cruda) a orden cuatro. Por tanto $V'(s)/s\to0$ al crecer $s$, usando la fórmula de la derivada y Cauchy–Schwarz. La telescopía **hacia tiempos mayores** de (Doble-tiempo) da
$$
 |V'(t)|\le C\sum_{k\ge0}2^{-k-1}\log^3(2+2^kt)
              \le C'\log^3(2+t).
$$
El límite sólo se necesita puntualmente. Las constantes de la serie son uniformes. Integrando resulta
$$
             V(t)\le C t\log^3(2+t).
 \tag{Var-tiempo}
$$

Para $S_n=h_0(0)-h_n(0)$ tomamos $t=n/c$. Con acceso la semilla desde la fila cero en $-t$ da
$$
 S_n-rn\le h_0(0)-h_0(-t)-jt+tG(c)-H_{-t,0}(0,n).
$$
Sin acceso la excepción cuesta $O(n e^{-dn})$ en primera norma por (Gradiente), la cola del cono y Cauchy–Schwarz. Con acceso usamos (Var-tiempo) por estacionariedad temporal y (Puntual) con piso en la semilla. Por el centrado basta el control de la parte positiva y así
$$
             \mathbb E|S_n-rn|\le C\sqrt n\log^{3/2}(2+n).
 \tag{Primera-espacial}
$$
No se necesitó para esta conclusión una comparación previa de las actividades de dos bloques espaciales.


## Dos entradas y una fila distante

Tomemos dos entradas independientes $\mu_r$ con futuro común durante $s\ge1$. Sea $m=\lceil s^{1/6}\rceil$. Salvo probabilidad $\le C m(1+s)^{-1/3}$ por (Vecinos), en cada copia los destinos $0,\ldots,m$ tienen un solo antepasado de desempate mínimo. Sean $u_1,u_2$ los respectivos orígenes. En cada copia, el perfil en esa ventana de destinos es una constante más los premios desde su origen. La diferencia de los dos perfiles es monótona en la ventana. En efecto si $u_1\le u_2$ la resta del primer premio menos el segundo es no creciente en el destino por cruce, y el otro orden invierte la desigualdad. En particular en el éxito la suma de módulos de las discrepancias de gradientes es el módulo de la diferencia de las dos sumas.

Por traslación, (Primera-espacial) y Hölder con las normas cuartas de (Gradiente) en el fallo,
$$
 \begin{aligned}
 \mathbb P(\eta_0^1(s)\ne\eta_0^2(s))
       &\le\mathbb E|\eta_0^1(s)-\eta_0^2(s)|\\
       &\le C m^{-1/2}\log^{3/2}(2+m)
                 +C[m(1+s)^{-1/3}]^{3/4}
        \le C'(1+s)^{-1/16}.
 \end{aligned}
 \tag{Olvido}
$$
La primera desigualdad usa integralidad. También vale con entradas arbitrariamente acopladas entre sí, de iguales marginales e independientes del futuro común. Se interpone una tercera entrada independiente de ambas y se usa la triangular.

Para $D\ge1$ y $0\le t\le D/10$, en el corte $-D/10$ tomamos una copia independiente de la entrada y usamos en ella desde el corte los mismos relojes en filas estrictamente positivas y relojes frescos en las demás. Su actividad $\widehat f_D(t)$ es independiente del campo de alturas relativas en las filas no positivas del primer sistema en $[0,t]$ por dependencia unilateral. Tiene media $j$ y
$$
                \mathbb P(f_D(t)\ne\widehat f_D(t))\le C D^{-1/16}.
 \tag{Lejana}
$$
En efecto interponemos la segunda entrada con todos los relojes comunes. La primera comparación usa (Olvido) y la segunda falla sólo si el cono desde $D,D-1$ alcanza una fila no positiva en tiempo $\le D/5$, de costo exponencial. Para $t=0$ el mismo argumento y unión sobre un bloque de $m$ gradientes desde la fila $D$ acotan por $C m D^{-1/16}$ la distancia en variación total entre la ley conjunta con el semieje izquierdo y el producto.

