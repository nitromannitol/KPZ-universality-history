# Inversión de una sola lista con probabilidad de error prefijada

**15 de diciembre de 2026. Objetivo A.** Damos un procedimiento aleatorio con intervalos simultáneos para la forma y todos los apoyos en un intervalo de razones. La evaluación usa una lista de premios de semilla. La cantidad de marcas requerida cerca del eje se reduce cortando los orígenes lejanos con otra pendiente. La probabilidad de error concierne al azar auxiliar. Los intervalos deterministas de [261] y [267] conservan sus garantías propias.

## 1. Datos de una muestra

Fijemos $A\ge4$, $t>0$, $d\ge1$ entero y $u>0$. Usamos una losa de tiempo físico $t$ en $d$ filas de relojes independientes ordinarios. Fijemos como destino la fila cero y leamos
$$
       H_n=H_{0,t}(-n,0),\quad 0\le n<d,\qquad
       W^d(s)=\max_{0\le n<d}(H_n+sn) .
$$
El premio es crudo, con $-\infty$ sin acceso. La vertical pertenece a la lista. Ningún camino de esta lista puede usar una fila anterior a $-d+1$. En el modelo ampliado a la izquierda sea $W(s)=W_t(s)$ de [329]. Usamos los siguientes parámetros, fijados antes de la muestra,
$$
 \begin{aligned}
 R&=\lceil\sqrt A\rceil,\qquad a=\lfloor\sqrt A\rfloor/3,\qquad
 h>0,\qquad Q=t+\sqrt{2tu}+u/3,\\
 \mathcal S&\subset[-4R,2],\quad
             -4R,-2a,-a,2\in\mathcal S,\quad
             \text{hueco máximo}\le h,\\
 \mathcal S^+&=\mathcal S\cup\{3\},\qquad
             L_s=5+s^+,\qquad
 U_s=\begin{cases}
        \min(3,1-1/s),&s<0,\\
        3+s,&s\ge0.
     \end{cases}
 \end{aligned}
$$
La malla es finita. Se puede tomar la progresión desde $-4R$ de paso $h$ hasta antes de 2 y agregar los puntos requeridos. Escribimos $l_t=\log(t+2)$ y para $s\in\mathcal S$
$$
 \begin{aligned}
     E_s&= 2\sqrt{L_s U_s t l_t}+L_s l_t+\sqrt{2L_s U_s t u},\\
     V_s&=\max\left\{W^d(s),\
        \min_{\rho\in\{-a,3\},\ \rho>s}
                   \{U_\rho Q-(\rho-s)d\}\right\}.
 \end{aligned}                                                      \tag{1}
$$
Definimos para $\lambda\in[A,4A]$
$$
 \begin{aligned}
  l(\lambda)&=\min_{s\in\mathcal S}
                     \{\lambda W^d(s)/Q-s\}-h,\\
  b(\lambda)&=\min_{s\in\mathcal S}
                     \{\lambda(V_s+E_s)/t-s\}.
 \end{aligned}                                                      \tag{2}
$$
En esta nota $b(\lambda)$ es una **cota superior de valor** en el suceso adecuado. Para los apoyos usamos siempre el subíndice $b_\lambda$.

**Garantía.** Excepto con probabilidad a lo sumo $2|\mathcal S^+|e^{-u}$, simultáneamente para todos esos $\lambda$,
$$
 \boxed{\displaystyle g(\lambda)\in
      [l(\lambda),b(\lambda)]\cap[\lambda,\lambda+2\sqrt\lambda].}   \tag{3}
$$
Para $0<y\le\min(\lambda-A,4A-\lambda)$, si $l_*,b_*$ son los extremos tras intersecar, en el mismo acierto
$$
 \boxed{\displaystyle
  \frac{l_*(\lambda+y)-b_*(\lambda)}y\le b_\lambda\le
                 \frac{b_*(\lambda)-l_*(\lambda-y)}y .}             \tag{4}
$$
Se puede intersecar (4) con $[1,1+2\sqrt\lambda/(\lambda-1)]$ y entre varias elecciones de $y$, aun dependientes de la muestra. Si un intervalo sale vacío se puede devolver la banda determinista correspondiente y registrar el fallo observado. No se justifica repetir hasta el primer éxito a un mismo presupuesto de error por ensayo.

## 2. Prueba de cobertura

Para cualquier precio $s$ vale $v(s)\le U_s$. En $s<0$ se toma el supremo sobre $c>0$ de $1+2\sqrt c+sc$, además de la cota por 3 para $c<1$. Por [267, (1)] se tiene
$$
                     \Pr\{ W(s)>v(s)Q\}\le e^{-u}.                 \tag{5}
$$
En efecto $W(s)/v(s)-t$ tiene logaritmo del momento exponencial de parámetro $\theta>0$ a lo sumo $t(e^\theta-1-\theta)$. Para $0<\theta<3$ éste es $\le t\theta^2/(2(1-\theta/3))$, por la serie desde el orden dos y las razones sucesivas. Basta Markov con $\theta=z/(1+z/3)$, $z=\sqrt{2u/t}$. Por [329, (1)–(2)] se tiene asimismo $\Pr\{W(s)<t v(s)-E_s\}\le e^{-u}$ para $s$ de la malla. Usamos ambos controles simultáneamente en los precios indicados, con la unión del enunciado.

Para $s\in\mathcal S$ y $n\ge d$, cada $\rho$ de (1) da
$$
       H_n+sn\le W(\rho)-(\rho-s)d\le U_\rho Q-(\rho-s)d .
$$
Así $W^d(s)\le W(s)\le V_s$, y en particular
$$
               W^d(s)/Q\le v(s)\le (V_s+E_s)/t .                   \tag{6}
$$
El argumento se ha dado en el espacio ampliado. (3)–(4) sólo dependen de las filas observadas, por lo que conservan la probabilidad en su marginal.

Por [208, (3)], $g(\lambda)=\inf_s\{\lambda v(s)-s\}$ y para cualquier apoyo $b_\lambda$ se alcanza el mínimo en $s_*=\lambda b_\lambda-g(\lambda)$. Por concavidad, (1) de [261] y los límites elementales de [267, §2],
$$
       -2\sqrt\lambda\le s_*\le
         \frac{g(\lambda)-\lambda}{\lambda-1}
            \le\frac{2\sqrt\lambda}{\lambda-1}\le4/3 .
$$
Para el lado superior de (3) se usa la cota superior de (6) en cada punto de la malla. Para el inferior, para cada $\lambda$ elegimos un punto $s$ de la malla con $s_*-h\le s\le s_*$. Por monotonía $v(s)\le v(s_*)$. Aplicando (6) queda $l(\lambda)\le g(\lambda)$. Sólo se paga $h$, sin multiplicar por $\lambda$. La concavidad prueba (4). El acierto depende de un evento finito de precios, lo que asegura la simultaneidad sin condicionar en el minimizador empírico.

## 3. Ancho y cantidad de filas

En el mismo evento, si $d\ge 6Q$, entonces $V_s=W^d(s)$ para todo precio de la malla por el término de $\rho=3$ en (1). En este caso el ancho de (3) está acotado por
$$
           h+4A\max_{s\in\mathcal S}
                        \{ E_s/t+ U_s(Q/t-1)\}.                    \tag{7}
$$
En efecto se prueba la cota superior del valor en un minimizador del primer renglón de (2), y se usa $W^d(s)\le U_s Q$. Más generalmente, para aplicar (7) basta que $V_s=W^d(s)$ en algún minimizador para esa $\lambda$. Esto último se comprueba en la muestra.

Para el régimen del eje probaremos que sigue rigiendo (7), simultáneamente en $\lambda\in[A,4A]$, para $A$ suficientemente grande en toda sucesión
$$
       A\to\infty,\qquad
       \frac{A(u+\log(t+2))}{t}\to0,\qquad
       h=o(\sqrt A),\qquad d\ge16t/A .                              \tag{8}
$$
Es una afirmación de tamaño bajo las condiciones del acierto. La cobertura explícita (3) nunca necesita verificar un umbral asintótico.

Para $z=-2a$ y para todo $s\le z$ de la malla, la cota en (1) procedente de $-a$ está acotada por
$$
      (1+1/a)Q-a d\le t-(7/3+o(1))t/\sqrt A .
$$
En efecto $a/\sqrt A\to1/3$, $Q/t-1=o(A^{-1/2})$. En el acierto $W(s)\ge tv(s)-E_s\ge t-o(t/\sqrt A)$, de donde $W^d(s)=W(s)=V_s$ simultáneamente allí.

En el punto $z$ se tiene, por [208, (5)], $v(z)=1+1/(2a)+O(a^{-4})$. Uniformemente para $A\le\lambda\le4A$,
$$
 \lambda v(z)-z-g(\lambda)\ge
       \frac{\lambda}{2a}+2a-2\sqrt\lambda-O(A^{-1})
                     \ge (1/6+o(1))\sqrt A .
$$
La última desigualdad se obtiene con $w=\sqrt{\lambda/A}\in[1,2]$ pues $3w^2/2+2/3-2w$ tiene mínimo $1/6$ allí. La función convexa $f(s)=\lambda W^d(s)/Q-s$ satisface en consecuencia
$$
          f(z)\ge g(\lambda)+(1/6+o(1))\sqrt A
$$
por la cota inferior sobre $W(z)$ y (8). En cambio $s_*=-\sqrt\lambda+O(\lambda^{-1})$ por [208, (4)] y la malla tiene un $s\le s_*<z$ con $f(s)\le g(\lambda)+h$ como en §2. Por convexidad todo minimizador de la malla se encuentra a la izquierda de $z$. Esto comprueba (7).

## 4. Orden arbitrario y apoyos de campo

Sea $q>0$ fijo, $A\to\infty$. Tomemos confianza con presupuesto $2^{-b_0}$, $b_0\ge1$ entero. Como ejemplo tomamos $h=A/\sqrt t$ y para $t$ la potencia de cuatro siguiente o igual a
$$
                   A^{2q+2}(b_0+\log_2 A).
$$
Para la malla por progresión del §1 tomamos
$$
       u=b_0+2+\lceil\log_2 |\mathcal S^+|\rceil,\qquad
       d=\text{menor potencia de dos mayor o igual a }16t/A .
$$
Así $u+\log(t+2)=O_q(b_0+\log A)$ incluso al variar $b_0$. La condición (8) se verifica y (7) es $O_q(A^{-q})$. El presupuesto gastado por la losa ideal es a lo sumo $2^{-b_0-1}$, dejando la mitad para una aproximación por bits aleatorios. Los redondeos de $t$ pueden hacerse con cualquier factor constante adicional al prescrito. En (1), (2) sirven $Q,E_s$ redondeados por exceso, y si el error aditivo en cada cantidad es $\le1$ se conservan el argumento y las tasas de (7)–(8) con esos valores. En la afirmación con $d\ge6Q$ se toma el $Q$ que se utilice efectivamente.

Para $\ell=2A$ usemos (4) con $y\asymp A^{3/4-q/2}$. Está dentro de la banda para $A$ grande. Las dos secantes de la forma difieren en $O(A^{-3/2}y)$ por [325, (9)], o por [64, (2)] en esta escala de potencia fija. Los errores en los tres valores cuestan $O_q(A^{-q}/y)$. Por tanto en el mismo acierto el ancho para la pendiente es
$$
                   O_q(A^{-3/4-q/2}) .                             \tag{9}
$$
Los dos anchos se pueden verificar directamente en la entrada dada. Esta prueba no diferencia ninguna estimación de resto.

Si se usan los puntos medios en lugar de $g,b_\ell$ y $b_0\to\infty$, la altura y los tres campos de [326] conservan sus límites siempre que $K^{2/3}\ell^{-q-1/2}\to0$ (o $k$ en la observación puntual). En efecto el cociente adicional del error de pendiente en compactos es del orden de
$$
        \sqrt\ell\,K^{1/3}\ell^{-3/4-q/2}
               = (K^{2/3}\ell^{-q-1/2})^{1/2} .
$$
En el centro físico se escribe el aproximado como $\widehat b_\ell T(t-s)+(\widehat g-\ell\widehat b_\ell)(j-i)$ usando el avance efectivo. El error de pendiente se multiplica por $T(t-s)-\ell(j-i)=O_{\mathcal C}(\ell K^{2/3})$. En las visitas se paga con $(v-u)-\ell(j-i)$ y en los perfiles con $\widehat w(y-x)$ de [326]. En cada caso el error de valor cuesta $O_{\mathcal C}(K^{2/3}\ell^{-q-1/2})$ en las unidades del eje. No se pide independencia entre la muestra auxiliar y el campo si se conservan las leyes marginales requeridas. El fallo se descarta en probabilidad. Se obtiene de nuevo el rango suficiente $a_*<(6q+3)/(6q+7)$ para $k=T^{a_*+o(1)}$, en particular $a_*<9/11$ con $q=5/2$. Esto no determina corrimientos en la igualdad ni da por sí solo convergencia de momentos con los centros aleatorios.

La garantía estadística de (3)–(4) se refiere a una muestra y parámetros fijados de antemano, y es distinta de la aproximación por medias deterministas de [260]. El trabajo medio en marcas es $td=O_q(A^{4q+3}(b_0+\log A)^2)$ en esta elección. El costo en bits y la realización finita se estudian por separado. $\square$
