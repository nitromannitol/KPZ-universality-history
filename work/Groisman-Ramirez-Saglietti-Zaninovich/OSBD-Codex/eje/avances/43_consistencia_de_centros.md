# Consistencia de los centros afines en pendiente y altura

**13 de diciembre de 2026.** Dos reglas para la inducción propuesta en [40]. La primera usa sólo comparaciones puntuales de medias en una altura. La segunda pasa de un control del promedio de dos piezas a las variaciones entre alturas. Quedan identificadas las entradas probabilísticas que hay que demostrar para usarla. Se mantiene el parámetro de crecimiento $\ell$ común a las alturas consideradas.

## 1. Centro de referencia y comparaciones puntuales

Para una pendiente $\lambda\asymp\ell$, altura $m$ y duración $V$, pongamos
$$
 \begin{split}
     s_m(\lambda)&=\sqrt\lambda\,m^{1/3},\quad
     w_m(\lambda)=2\lambda m^{2/3},\quad
     z=(V-m\lambda)/w_m(\lambda),\\
     a(\lambda)&=\lambda+2\sqrt\lambda,\qquad
     b(\lambda)=1+\lambda^{-1/2},\\
     \mathcal T_{m,\lambda}(V)&=m a(\lambda)+b(\lambda)(V-m\lambda),\\
     \mathcal Z_{m,\lambda}(V)&=m A_m(\lambda)+B_m(\lambda)(V-m\lambda),\\
     U_m(\lambda)&=A_m(\lambda)-a(\lambda),\qquad
     V_m(\lambda)=B_m(\lambda)-b(\lambda).
 \end{split}                                                     \tag{1}
$$
La notación $V_m$ sólo designa aquí el coeficiente de corrección lineal. La franja browniana libre con deriva uno en cada fila, de altura $m$ y duración $V>0$, tiene peso crudo $P_m^{\rm raw}(V)$ con media
$$
             V+\sqrt V\,\mathbb E L^B_m(0,1)
$$
por escalamiento, en la notación de [28]. En particular, **cualquier** carta $(m,\lambda)$ produce exactamente la misma referencia de media cruda. Su diferencia con $\mathcal T_{m,\lambda}(V)$ dividida por $s_m(\lambda)$ es la media de $P_m(0,z)$ de [28, (1)]. Se compone con otras franjas crudas al maximizar sobre los tiempos de corte.

Consideremos un peso aleatorio crudo $K_m^{\rm raw}(V)$ de media finita que tampoco depende de la carta, con extremos deterministas. Se permiten modificaciones de media de módulo $\le e_m s_m(\lambda)$ en lo que sigue, aumentando constantes. La condición de comparación en una pendiente es
$$
 \left|\mathbb E(K_m^{\rm raw}(V)-P_m^{\rm raw}(V))
     -mU_m(\lambda)-V_m(\lambda)(V-m\lambda)\right|
                   \le C e_m s_m(\lambda),\qquad |z|\le 1.       \tag{2}
$$
Se obtiene por ejemplo de (B) de [39] con perfiles puntuales, umbral $-\infty$ y $R=1$. La cota se exige sobre un intervalo de pendientes contenido en un compacto de $(0,\infty)$ por $\ell$, a altura fija.

## 2. Variación en la pendiente

Para $\lambda,\mu$ del intervalo y $Z=m^{1/3}|\mu-\lambda|/\ell$, (2) da
$$
 \begin{split}
 |V_m(\mu)-V_m(\lambda)|\,w_m(\lambda)
                        &\le C' e_m s_m(\lambda)(1+Z),\\
 m|U_m(\mu)-U_m(\lambda)-V_m(\lambda)(\mu-\lambda)|
                        &\le C' e_m s_m(\lambda)(1+Z)^2 .         \tag{3}
 \end{split}
$$
En efecto para $m|\mu-\lambda|\le \min(w_m(\lambda),w_m(\mu))/4$, evaluemos ambas expresiones de (2) en $V=m\mu$ y $V=m\mu+w_m(\mu)/4$ para $m$ grande. Ambos valores caben en las dos cartas, pues las pendientes a esa distancia tienen cociente tendiente a uno. Restar las identidades en la primera duración da la segunda cota local, y sustraer la diferencia de esas identidades en las dos duraciones da la primera. Se cubre el segmento entre $\lambda,\mu$ por $\le C(1+Z)$ pasos de este tipo. La variación de la pendiente se suma. Para el valor se suman también los productos de cada paso por la variación de pendiente ya acumulada desde $\lambda$. El tamaño de cada paso multiplicado por $m$ es $\le C w_m(\lambda)$. Esto prueba (3). No se supuso regularidad inicial de los dos coeficientes.

En particular para $\mu=V/m$ en el intervalo, al recentrar un valor crudo de la carta de su propia duración en la carta de $\lambda$, el cambio determinista normalizado es
$$
 \frac{\mathcal Z_{m,\mu}(V)-\mathcal Z_{m,\lambda}(V)}{s_m(\lambda)}
          =-\frac{4z^2}{(1+\sqrt{\mu/\lambda})^2}
                               +O(e_m(1+|z|)^2).                \tag{4}
$$
Para la referencia esto es exacto sin el error, por la identidad de tangente en [08, §2]. A distancia $|z|\le R$ el error al sustituir el primer término por $-z^2$ es $\le C R^3 m^{-1/3}$. Para distancias mayores basta la penalización $-c z^2$ si $e_m$ es pequeño, con una constante aditiva $C e_m$.

## 3. Una cuenta determinista en enteros

Sea $F$ real sobre las alturas enteras entre $m_0$ y $m$, con $m\ge 12m_0$ suficientemente grande. Si
$$
       |F(i+j)-F(i)-F(j)|\le E
\quad(i,j\ge m_0,\ i+j\le m,\ 1/4\le i/j\le4),                 \tag{5}
$$
entonces
$$
 \sup_{m/2\le i,j\le m}
                 |F(i)/i-F(j)/j|\le C E/m .                     \tag{6}
$$
Sólo se usan en (5) sumas con sumandos $\ge\lfloor m/6\rfloor$.

En efecto para $u=\lfloor m/6\rfloor$ restemos la recta afín que interpola a $F$ en $u$ y $3u$. En cualquier entero $k\in[u,3u]$ eligiendo la punta más próxima $l$, el reflejado $2k-l$ está en el mismo intervalo. Por (5), $F(k)$ dista a lo sumo $E$ del promedio de $F(l)$ y $F(2k-l)$, usando dos descomposiciones de $2k$. El máximo del residuo en módulo en el intervalo es así $\le E$ más su mitad, luego $\le 2E$. Como $F(2u)$ está a lo sumo a $E$ de $2F(u)$, el término independiente de aquella recta tiene módulo $\le 3E$. Para $m/2\le j\le m$ descomponemos $j$ en tres enteros de diferencia a lo sumo uno. Están todos en $[u,3u]$. Se suman primero dos y luego el tercero, con cocientes admisibles. Así $F(j)$ dista de la parte lineal de la recta en $\le17E$. Dividir por $j$ prueba (6). La prueba evita cualquier error de redondeo de la pendiente de la recta.
## 4. Regla para dos piezas independientes

Sea $t=i+j$ con $i/j\in[1/4,4]$, $\lambda$ fijo y $z=0,1$. Tomamos las unidades de $t$ y un punto de corte de desplazamiento $x$, de modo que los dos argumentos de duración son $i\lambda+w_t x$, $j\lambda+w_t(z-x)$. Se maximiza sobre el conjunto de $x$ admisible. Se puede restringir la búsqueda a una ventana común, mientras se verifiquen las condiciones siguientes. Cada ambiente tiene sus propias dos piezas independientes.

Sea $F_t(x)$ la suma de los pesos crudos de las dos piezas reales menos sus respectivos centros $\mathcal Z_{i,\lambda},\mathcal Z_{j,\lambda}$ en esas duraciones, dividida por $s_t$. Sea $G_t(x)$ la análoga para la referencia con $\mathcal T$. Omitimos la dependencia en $i,j,z,\lambda$. Pongamos $\tau=i/t$ y
$$
      \Psi_t(q)=\mathbb E\sup_x\{F_t(x)+q(x-\tau z)\}.
$$
Las siguientes son **hipótesis** en esta regla, uniformes en los parámetros.

1. Se tiene (2) a altura $t$ en las dos duraciones indicadas. Al maximizar las sumas crudas de las piezas se recuperan las medias crudas de altura $t$ con error $\le C e_t s_t$ para los dos modelos.
2. Se tiene
$$
                  |\Psi_t(0)-\mathbb E\sup_x G_t(x)|\le C e_t .  \tag{7}
$$
Aquí se restaron los centros en las duraciones **efectivas de cada pieza** antes de optimizar.
3. Para cada $|q|\le1$ fijo, al crecer $\ell,t$ con $e_t\to0$ se tiene
$$
               \Psi_t(q)-\Psi_t(0)=\tfrac14\tau(1-\tau)q^2+o(1).
                                                                    \tag{8}
$$
4. Para las dos alturas menores se tiene $w_t |V_i(\lambda)-V_j(\lambda)|/s_t\le C_0 e_t$ con $C_0$ fijo. Se puede admitir una constante que dependa del tope inductivo. No se supone esa cota para la altura $t$.

Entonces
$$
 \begin{split}
 |tU_t-iU_i-jU_j|&\le C_1 e_t s_t,\\
 |tV_t-iV_i-jV_j|&\le C_1 e_t\, t s_t/w_t.                      \tag{9}
 \end{split}
$$
La constante $C_1$ depende de las constantes de las condiciones 1–2. Se puede tomar independiente de $C_0$ haciendo crecer suficientemente $\ell$ después de fijarlo.

En efecto $\Psi_t$ es convexa. Para $0<r\le1$ y $0<|q|\le r$, las pendientes secantes desde cero se encuentran entre las pendientes a $-r$ y $r$. Así (8) y después $r\downarrow0$ dan
$$
                  \Psi_t(q)-\Psi_t(0)=o(e_t)
                          \quad (|q|\le C_0 e_t).                \tag{10}
$$
El error es uniforme para cada $C_0$ fijo. Al devolver los centros crudos a la suma para el modelo real, la parte afín que no es común a las dos piezas tiene argumento
$$
          q=\frac{w_t}{s_t}(V_i-V_j)
$$
en (10). En efecto la parte debida a las dos pendientes en unidades crudas es
$$
 w_t(V_i x+V_j(z-x))
       =w_t z\,\frac{iV_i+jV_j}{t}+w_t(V_i-V_j)(x-\tau z).
$$
La referencia $\mathcal T$ es aditiva. Por (7), (10) y la primera condición queda
$$
   \left|tU_t-iU_i-jU_j+
       w_t z\left(V_t-\frac{iV_i+jV_j}t\right)\right|
          \le C' e_t s_t.
$$
Los dos valores de $z$ dan (9).

En el régimen uniforme de alturas y parámetros crecientes de arriba, con $e_t\to0$ uniformemente sobre los índices usados, si $e_t$ es no decreciente, (9) para las parejas de §3 da
$$
 \sup_{i,j\in[m/2,m]}
 \frac{m|A_i-A_j|+w_m|B_i-B_j|}{s_m}
                            \le C_2 e_m .                       \tag{11}
$$
Se aplica (6) a $tU_t$ y $tV_t$ por separado, observando que $s_t$ y $t s_t/w_t$ son crecientes en $t$. Para comprobar (11) por primera vez a altura $m$, en las condiciones 1–4 para las parejas de (5) utilizadas en §3 sólo se comparan pendientes de sumandos estrictamente menores que $m$. Se recupera la condición 4 desde (11) a alturas menores por un número acotado de pasos de razón a lo sumo dos. La constante inductiva puede ser mayor que $C_2$ si las cotas de las condiciones 1–2 no dependen de aquélla. Para cualquier $m_0\le i\le j$ en el rango con (11), si $e_j/e_i\le(j/i)^\xi$ para todas las parejas del rango, $\xi<1/3$ fijo, se tiene también
$$
             \frac{i|A_i-A_j|+w_i|B_i-B_j|}{s_i}
                                \le C_3 e_i .                   \tag{12}
$$
Se duplica $i$ sucesivamente truncando el último paso. Las sumas reciben factores $2^{-2k/3}$ y $2^{-k/3}$ respectivamente, contra el aumento $2^{(k+1)\xi}$ de $e$. Si se trabaja en intervalos de pendientes que se reducen con la altura, estas afirmaciones valen en la intersección de los intervalos usados.

## 5. La expresión cuadrática del límite

Una condición suficiente para (8) es la siguiente. En cada sucesión con $\tau\to\tau_0\in[1/5,4/5]$ la suma $F_t$ converge en ley en compactos, en el sentido de aproximación uniforme por funciones continuas, a
$$
    F(x)=\mathcal S_{\tau_0^{1/3}}(0,x)
           +\mathcal S'_{(1-\tau_0)^{1/3}}(x,z)
$$
con hojas de Airy independientes escaladas como en [36]. Las ventanas admiten eventualmente todo compacto. Para $|q|\le1$ fijo las esperanzas del máximo con inclinación en cada compacto que contiene el origen convergen y aproximan las globales al aumentar el compacto con error uniforme que tiende a cero en límite superior. En esta formulación las hipótesis se pueden verificar por integrabilidad uniforme y localización. De hecho basta lo correspondiente para los máximos sobre intervalos $[-R,R]$.

Por la identidad de traslación de [DOV, Lema 9.1] usada en [36] y la simetría en lectura invertida, la ley del proceso
$$
                 F(x)+\frac{x^2}{\tau_0}
                                +\frac{(z-x)^2}{1-\tau_0}
$$
es estacionaria. La suma que se agregó es $z^2+(x-\tau_0 z)^2/(\tau_0(1-\tau_0))$. Completar el cuadrado da que el supremo de $F(x)+q(x-\tau_0 z)$ en la recta tiene la ley del supremo sin inclinación más $\tau_0(1-\tau_0)q^2/4$. Estos supremos son integrables por la cota de [DOV, Prop. 10.6] en intervalos crecientes y la parábola negativa. Concretamente se puede sumar en anillos de radio $2^k$ la parte positiva por encima de la mitad de la penalización cuadrática usando la cola exponencial estirada con prefactor polinómico y las potencias de logaritmo del enunciado, y en el otro sentido basta evaluar en cero. Pasando a esperanzas en la condición suficiente resulta (8) por subsucesiones. No se precisan tasas ni la identificación de la ley de la geodésica para (10).
