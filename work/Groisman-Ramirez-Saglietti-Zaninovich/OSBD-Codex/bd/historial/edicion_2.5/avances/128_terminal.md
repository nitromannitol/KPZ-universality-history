# 128 · Ninguna faceta llega al frente

15 de diciembre de 2026, versión 1. BD bilateral clásico de adhesión lateral en $\mathbb Z$, relojes Poisson ordinarios e independientes de tasa uno, semilla y recta. Usamos 001 v2 §1, 002 v2 §§1–4, 003b v2 §2, 006 v2 §§2–3, 007 v2 §1, 009 v2 §5, 010 v2 introducción, 016 v1 §2 y los argumentos de 079 v1 §§1–6 y 080 v1 §3. Se desarrollan (HM30)–(HM38) de revisiones/horizonte_multiple.md §§17–19 del 15 de diciembre, con la variante final de revisiones/control_horizonte_multiple.md. Sólo para las consecuencias finales se usan 084 v1 §8 y 109 v1 §2.

## 1. Enunciado

No existe $c<1$ tal que $g$ sea afín sobre $[c,1]$. Tampoco hay faceta de longitud positiva desde $-1$. Por lo tanto, con la notación de 010,
$$
       r_*=\lim_{c\uparrow1}R(c)>0,\qquad
       \mathcal I=\{c\in(-1,1):|R(c)|<r_*\}=(-1,1).
 \tag{931}
$$
Se permite $r_*=\infty$. El precio de una hipotética faceta terminal puede estar **fuera** del intervalo de precios en el que se obtuvieron momentos altos de equilibrio. Aquí usaremos sólo la primera media.

Supongamos que para un precio $p$ finito el intervalo completo de contacto de $g(c)+pc$ con $j=v(p)$ es $[d-a,d+a]$ con $a>0$. En §§2–5 tratamos cualquier faceta, también oblicua. En §6 haremos uso de que llega al frente. Sea $0<b<a$ y, para una trayectoria de duración $s$, premio físico $Q$ y desplazamiento con signo $\Delta X$, pongamos
$$
 \begin{aligned}
 Z&=Q+p\Delta X-js,\\
 D(s,n)&=(js-pn-H^+_{0,s}(0,n))^+,\\
 F(t)&=1+\sup_{0<s\le t,\ |n-ds|\le bs+2}\mathbb E D(s,n).
 \end{aligned}
 \tag{932}
$$
El piso cero se usa sólo en $D$, nunca para concatenar. En esta ventana $D(s,n)\le C(1+s)$ y hay margen en $(-1,1)$ para $s$ grande. Las constantes pueden depender de la faceta, $p$ y $b$.

## 2. Martingala con entrada oblicua

Como $|d|<1$, por 007 §1 hay un equilibrio minimizante en $d$. Por 003b §2 tiene gradiente medio $R(d)=p$ y flujo $j$. Para una lista $A$ determinista de soporte finito no vacío, con $-\infty$ fuera, tomemos
$$
 V(A)=\mathbb E_h\max_i(A_i+h_i)
$$
usando una muestra independiente de ese equilibrio anclada en cero. Propagando hacia atrás la lista por los adjuntos de BD, $M_s=V(A_s)-V(A)-js$ es martingala. En efecto desde cualquier lista la esperanza de $V(A_s)$ es $V(A)+js$ por dualidad de cada marca y estacionariedad de los gradientes en la evolución directa. La evolución retrospectiva tiene incrementos de ambiente independientes. El soporte a edad finita es finito por el cono.

Los saltos están en $[0,j]$, pues los aumentos $V(U_i^*A)-V(A)$ son no negativos y suman $j$. Para comprobar la suma con sólo primera media, el máximo directo con premios $A$ sólo cambia en las columnas de su soporte. En cada una el incremento queda dominado por el de la altura, de tasa media $j$ por 007 §1. Por compensación el aumento medio en duración $s$ es la integral de la esperanza de la suma de los aumentos locales. Esta esperanza es constante por estacionariedad, y el aumento total en media es $js$. Esto prueba la identidad. En particular la tasa de variación cuadrática predecible está acotada por $j^2$ como en 016 §2.

Sea $n$ el entero más próximo a $ds$. Escribamos
$$
 B_n(h)=\max_i(A_i+h_{i-n}),\qquad Y=\max_i(A_i+h_i(s))
$$
en la evolución directa fresca. Por traslación $\mathbb E_h B_n=V(A)+pn$. Elijamos $i=i(h)$ que gana en $B_n$ **antes de ver los relojes**. Siempre $Y\ge B_0$ por espera, y en acceso de $i-n$ a $i$ se tiene $Y\ge B_n$. Dado $h$ ese acceso tiene la misma probabilidad $\alpha_s$ en todo sitio. Como $\mathbb E(Y-B_0)=js$,
$$
              \alpha_s\,\mathbb E_h(B_n-B_0)^+\le js.
 \tag{933}
$$
Para cada $s$ usamos la losa retrospectiva en su orden físico. Dada la losa, $M_s=\mathbb E_h(Y-B_n)-(js-pn)$. Por Jensen, en acceso sólo se paga el déficit de la conexión desde $i-n$, y en fallo se usa $Y\ge B_0$. Al promediar y usar (933),
$$
 \mathbb E M_s^-\le
    \mathbb E D(s,n)+(1-\alpha_s)((js-pn)^++js/\alpha_s).
$$
El último término es $O((1+s)e^{-cs})$ para $s$ grande por el frente de Poisson. Para $s$ acotado basta $M_s\ge-js$. Así $\mathbb E|M_s|\le C F(t)$ para $s\le t$ con $C$ independiente de la lista. En particular no se sustituyó por su media un incremento de entrada en un sitio elegido en esa entrada.

Tras una parada en la exploración retrospectiva, la lista corriente y el tiempo restante son conocidos y los relojes siguientes frescos. La misma cota y la desigualdad maximal del módulo del incremento dan probabilidad condicional $\le1/2$ de otro desplazamiento de tamaño $2C F(t)$. El exceso al cruzar el umbral es $\le j$. Iterando, $\sup_{s\le t}|M_s|/F(t)$ tiene cola exponencial uniforme. Para la lista con un solo destino $y$ de valor cero, Jensen en $h$ da $W_s(p;y)-js\le M_s$ por la media de la entrada. Por Taylor y centrado, para $0\le\lambda\le\lambda_0$,
$$
   \mathbb E\exp\{\lambda (W_s(p;y)-js)/F(t)\}
                    \le1+C\lambda^2,\qquad 0<s\le t .
 \tag{934}
$$
Podemos disminuir $\lambda_0$ para que sea $\le1/4$.

## 3. Seguir cada extremo del contacto

Sea $\sigma=\pm1$, $e=d+\sigma a$. Para $\mu>0$ pequeño fijo, $L$ suficientemente grande y $N\to\infty$, con probabilidad tendiente a uno hay una trayectoria desde cero con
$$
 Z\ge-o(NL),\qquad
 \sum_{k=0}^{N-1}\sup_{0\le u\le L}
     |X(kL+u)-X(kL)-eu|\le\mu NL .
 \tag{935}
$$
Para $|e|=1$ se puede tomar además $\mu=C_0\sqrt{(\log L)/L}$ con $C_0$ fijo suficientemente grande.

Para el premio pedimos el destino más próximo a $eNL$ si $|e|<1$ y a $(e-\sigma\mu/10)NL$ si $|e|=1$. En ambos casos basta (10) en una dirección interior del dominio físico y de contacto, a $L,\mu$ fijos. No se toma un límite uniforme hasta el frente en (10).

En el caso interior tomamos $h>0$ fijo con
$$
   0\le\alpha=[v(p+\sigma h)-v(p)]/h-\sigma e\le\mu/20,
$$
posible por las derivadas laterales de $v$. Para un sitio $x$ de entrada en una losa, sea $G_x$ el mayor exceso $Q+r\Delta X-v(r)\tau$ sobre todos los fragmentos de duración $\tau$ de listas desde $x$, también vacíos, a precios $r=p,p+\sigma h$. Como en (497), para $\xi=h\mu/20$ hay $\theta,c>0$ con $\mathbb E e^{\theta G_x}\le e^{(\theta\xi-c)L}$. En efecto en longitud de lista $\le D_0 L$ se redondean ambos cortes hacia fuera por espera, con coste $O(1)$, y se usa (9) para los $O(L^3)$ cortes y destinos, al nivel $\xi L/2$. Las duraciones menores que uno y la excepción de longitud se controlan por la cola factorial de las listas, tomando $D_0$ grande. Se integra con $\theta$ pequeño, pues $G_x$ está dominado por una constante por el largo máximo.

Para posiciones de corte deterministas $x_k$, los $G_{x_k}$ son independientes por losas. Las listas de posiciones con variación $\le D_0 NL$ y $x_0=0$ son a lo sumo $[C(1+L)]^N$ por composiciones con signos. Una unión y el cono para las demás dan $\sum_k G_{x_k}\le \xi NL$ para todas las rutas desde cero con alta probabilidad. Si $Z_k$ es el premio corregido del tramo e $y(u)=\sigma(X(kL+u)-x_k-eu)$, usando el precio cambiado en el prefijo o en el sufijo y el precio base en el resto se tiene
$$
          \max\{y(u),y(L)-y(u)\}\le
                        (2G_{x_k}-Z_k)/h+\alpha L=:A_k .
$$
Así $A_k\ge\max(0,y(L))$ y $\sup|y|\le2A_k-y(L)$. Sumando se obtiene (935).

En el frente usamos directamente 006 §2. Desde $x_k$ y retrospectivamente desde $x_{k+1}$ tomamos los dos máximos $U_k,V_k$ del alcance en el sentido $e$ y en el opuesto, respectivamente, menos el tiempo transcurrido en la exploración correspondiente. Cada proceso de alcance tiene ley de Poisson de tasa uno. Por la martingala exponencial detenida al cruzar y Cauchy para las dos cotas,
$$
        \mathbb E e^{\theta(U_k+V_k)}
                     \le C e^{C\theta^2 L},\qquad 0<\theta<c_0.
$$
La misma cuenta de listas permite exigir $\sum_k (U_k+V_k)\le\mu NL/10$ tomando $\theta$ múltiplo pequeño de $\mu$ y $\mu^2 L\ge C_0^2\log L$. Por los dos alcances, $y(L)-V_k\le y(u)\le U_k$ y $y(L)\le U_k$, pues $\sigma=e$. La suma de $2U_k+V_k-y(L)$ basta por la elección del destino. Esto prueba (935), incluida su versión de frente.

## 4. Franjas de prueba

Tomemos $0<\delta<(1-b/a)/10$, $m\ge2$ entero y
$$
 l=\delta t,\qquad w=bl/(100m),\qquad
                  (1-b/a)t/8\le L\le t-l .
$$
Para $e$ de §3 y $z\in\mathbb R$ sea $Z_*$ el máximo de $Z$ sobre las trayectorias en $|X(u)-z-eu|\le4w$, $0\le u\le L$, con ambas puntas libres. Vale $-\infty$ en vacío. Para $\lambda\in(0,\lambda_0]$ y $\tau\in(0,1]$ fijos, poniendo $Y=\exp(\lambda Z_*/F(t))$ se tiene
$$
 \begin{aligned}
    \mathbb E Y&\ge1-o(1),\\
    \mathbb P(Z_*<-\tau F(t))&
       \le C\tau^{-1}(\lambda+F(l)/F(t))+o(1)=:p_t .
 \end{aligned}
 \tag{936}
$$
Truncamos $p_t$ en uno. Los errores son uniformes en $z,e,L$ a $\lambda,\tau,\delta,m$ fijos. $C$ no depende de estos cuatro parámetros.

En la misma losa trasladamos la franja en $k\lceil10w\rceil$, $0\le k<m$. Las restricciones sólo usan las marcas de cada franja, luego las copias son independientes e idénticas en ley. Elegida cualquier trayectoria en una de ellas o incluso sólo con la restricción final, conectamos su salida al sitio más próximo a $z+eL+dl$ en una losa fresca de largo $l$. El desplazamiento $n'$ satisface $|n'-dl|\le bl+2$. Por la cota de fallo de acceso y $e^x\ge1+x$, la exponencial del aporte $Z$ del conector tiene media condicional al menos $1-\lambda F(l)/F(t)-Ce^{-cl}$, usando cero en fallo. La elección se hace sin mirar la losa fresca. Por (934) en $L+l$, incluso para el máximo con sólo restricción final o para la mejor de dos copias independientes, la media de la exponencial es a lo sumo
$$
 \frac{1+C\lambda^2}{1-\lambda F(l)/F(t)-C e^{-cl}}\le C'.
 \tag{937}
$$

Sigamos (935) con $\rho=\mu L/w\le1/10$. Partiendo de cero mantenemos el último centro múltiplo de $w$ mientras diste $\le w$ de $X(kL)-ekL$ y si no redondeamos al más cercano. Entre cambios se gasta variación mayor que $w/2$ y el salto es a lo sumo la variación más $w$. La suma de los cambios en unidades de $w$ no supera $3\rho N$. En $\le\rho N$ losas el supremo de (935) supera $w$. Por composiciones con signos y elección de excepciones el número de códigos es a lo sumo
$$
  2^q\binom{N+q}q\sum_{i\le\rho N}\binom Ni
       \le\exp(C\rho\log(1/\rho)N+o_N(N)),\qquad q=\lfloor3\rho N\rfloor .
$$
En las losas ordinarias la ruta está en la franja de radio $2w$ del código, que por traslación entera cabe en la de prueba. En las excepcionales basta pedir la restricción final del centro del corte siguiente. A código fijo usamos independencia entre losas y (937). Si $\mathbb E Y<1$, por Markov y el premio requerido de la ruta, al enviar $N\to\infty$ a parámetros fijos se obtiene
$$
        (1-\rho)\log\mathbb E Y\ge-C\rho\log(1/\rho).
 \tag{938}
$$
Como $\rho\le C_{b,m,\delta}\mu$ y para cada $\mu$ pequeño esto rige a partir de un umbral de $t$, se sigue el primer renglón de (936).

Para dos copias, $\mathbb E|Y-\mathbb E Y|\le\mathbb E|Y_1-Y_2|=2(\mathbb E\max(Y_1,Y_2)-\mathbb E Y)$. Por (937) y la cota inferior ya obtenida,
$$
       \mathbb E|Y-1|\le C(\lambda^2+\lambda F(l)/F(t))+o(1).
$$
En el fallo de (936) se tiene $|Y-1|\ge\lambda\tau/2$, lo que da la segunda cota.

## 5. Un déficit menor que cualquier potencia

Dado $|n-dt|\le bt+2$ alternamos tres conectores de duración $l$ con dos grupos de franjas, de duraciones
$$
           L_\pm=(t-3l\pm(n-dt)/a)/2 .
$$
Ambas pertenecen al rango de §4 para $t$ grande. La referencia parte de cero con velocidad $d$ en los conectores y $d+a,d-a$ en las franjas, respectivamente, y termina en $n$. En cada grupo las $m$ traslaciones mueven sus puntas en $\le4w+(m-1)\lceil10w\rceil$ respecto de la referencia. Los tres desplazamientos quedan en la ventana de (932).

Si hay al menos una franja exitosa en cada grupo, el aporte al déficit medio está acotado por $2\tau F(t)+3F(l)+o(1)$ por independencia de los tres conectores tras la elección en las franjas, con coste lineal en el fallo de acceso. Si falla enteramente un grupo dado, empleamos la reserva de 079 §5. Se prescriben $K_0=\lceil1000t/w\rceil\le C_b m/\delta$ tramos de duración $u=t/K_0$ con filas redondeadas de $kn/K_0$. Cada desplazamiento está a distancia $\le bu+2$ de $du$. La restricción del tramo a radio $100u$ alrededor de la salida tiene déficit con piso de media $\le F(u)+Cu e^{-cu}$ por el cono y fallo de acceso exponencialmente pequeño. El recinto toca como máximo una franja del grupo, pues $2w-|e|u>200u$. Así el déficit restringido es conjuntamente independiente de al menos $m-1$ pruebas **prefijadas** de ese grupo. Usamos sólo esas pruebas para acotarlo en el fallo total y sumamos sobre ambos grupos. En conjunto
$$
  \mathbb E D(t,n)\le
      2\tau F(t)+3F(l)+2K_0 F(u)p_t^{m-1}+o(1).
$$

Resulta, para todo $\gamma>0$,
$$
                          F(t)\le C_\gamma(1+t)^\gamma .
 \tag{939}
$$
Si no, escogemos cocientes $\mathbb E D(t,n)/t^\gamma$ al menos la mitad del máximo superior hasta horizontes crecientes y que tiendan a infinito, tomando $t\ge2$. Absorbiendo el uno y las duraciones menores, $\mathbb E D(t,n)\ge F(t)/3$ y $F(s)\le3(s/t)^\gamma F(t)$ para $2\le s\le t$. Fijando $\tau=1/100$, $m$ con $\gamma(m-1)>2$ y $\lambda=\delta^\gamma$, al pasar al límite se obtiene
$$
  1/3\le2\tau+9\delta^\gamma+
           2(C_bm/\delta)(C_\tau\delta^\gamma)^{m-1}
$$
por (936). Es imposible eligiendo $\delta$ pequeño.

## 6. En el frente el mismo déficit debería ser grande

Supongamos ahora $d+a=1$. Por reflexión se trata $d-a=-1$. Tomamos $e=1$, $L=l=t/2$ y $w=K\sqrt{t\log t}$ con $K$ fijo grande. Sólo repetiremos las cotas (937) y (938) para una franja, con $0<2\lambda\le\lambda_0$ fijo. El conector al entero más próximo a $z+L+dl$ sigue en la ventana de (932) por $4w\le bl$ para $t$ grande. Por (937) al parámetro $2\lambda$ se tiene $\mathbb E Y^2\le C$. En (935) usamos $\mu=C_0\sqrt{(\log L)/L}$, con lo cual $\rho\le C C_0/K$ es arbitrariamente pequeño. Por (938) queda $\mathbb E Y\ge1/2$ tomando $K$ grande. Cauchy da
$$
                 \mathbb P(Z_*\ge-C_1F(t))\ge c_1>0 .
$$

Agregamos en la franja intensidad $(Lw)^{-1/2}$ mediante Poisson independientes. El volumen es $\le(8w+2)L$ y la segunda norma de la densidad está acotada, pues su cuadrado es el exponencial del volumen por el cuadrado del incremento, como en (52). Una ruta escogida antes de agregar las marcas cobra por permanencias adicionales una Poisson de media $\sqrt{L/w}$ sin modificar el desplazamiento ni la corrección afín. Por Cauchy, bajo la ley original
$$
       \mathbb P\{Z_*\ge-C_1F(t)+\tfrac12\sqrt{L/w}\}\ge c_2>0
$$
para $t$ grande. Por la cota de $\mathbb E Y^2$ esto exige
$$
         F(t)\ge c\sqrt{L/w}\ge c'(t/\log t)^{1/4}.
 \tag{940}
$$
Contradice (939) con $\gamma<1/4$. En particular se excluye también la forma constante.

Si $R(c)$ alcanzase $r_*<\infty$ en algún $c<1$ interior, la monotonía de $R$ y la continuidad de $g$ en el extremo darían precisamente una faceta terminal. Por paridad se deduce (931). Con 084 §8 y 109 §2, $c=v'$ es una biyección creciente de $(-r_*,r_*)$ sobre $(-1,1)$ y $g$ es estrictamente cóncava en $[-1,1]$. En toda estimación previa uniforme en compactos de $\mathcal I$ se puede tomar cualquier compacto de $(-1,1)$. No se concluye uniformidad hasta el propio frente ni se determina si $r_*$ es infinito.
