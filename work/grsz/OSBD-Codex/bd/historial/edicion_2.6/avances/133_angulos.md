# 133 · Un módulo de raíz del logaritmo antes de la activación

15 de diciembre de 2026, versión 1. BD bilateral de adhesión lateral, con relojes de Poisson independientes de tasa uno en la recta y ley ordinaria, sin restricción de los retornos. Usamos 001 v2 §1, 002 v2 §§1–4, 003b v2 §2, 007 v2 §§1–3, 082 v1 §8 y 132 v1. La elección de escalas adapta 084 §§1–2 y prueba_kpz/fuentes/activacion.md §2.1, borrador del 15 de diciembre. Se obtiene una mejora de (540) en la misma etapa lógica, sin (441), sin el momento lateral de (546), sin (547) y sin suponer contactos activados. Las conclusiones ulteriores de 088 y 108 son más fuertes pero usan este paso o una de sus alternativas.

## 1. Objetivo y precio de referencia

Por (931) trabajamos en todo compacto de direcciones dentro de $(-1,1)$, y los precios interiores son los de $(-r_*,r_*)$, $r_*=\lim_{x\uparrow1} R(x)$, $R=-g'$. A priori se admite una faceta horizontal u oblicua en el interior. Para cada compacto de precios interiores hay $d_1>0$ y $L_0$ tales que uniformemente en $p$ en ese compacto y $L\ge L_0$,
$$
    U_p(L)=\big|\{x\in(-1,1):|R(x)-p|\le e^{-L}\}\big|
                          \le \exp(-d_1\sqrt L).
 \tag{966}
$$
Las barras miden longitud. Los intervalos son compactos en un mismo compacto interior mediante dos precios exteriores al compacto dado y el orden de los apoyos. Los extremos tienen precios $p\pm e^{-L}$ por continuidad. En lo que sigue se utiliza únicamente el piso
$$
           \mathbb E_{\nu^p}|h_0-h_n-pn|
                    \ge c_0\sqrt n/\log(2+n),\qquad n\ge n_0 ,
 \tag{967}
$$
de (525) en equilibrio, junto al primer momento de sus gradientes. La constante y el umbral son uniformes y el argumento admitiría cualquier potencia fija del logaritmo en el denominador. La deducción de (525) usa sólo el piso de dos ofertas de 082, incluso sin la conclusión (517), y la comparación (515) con las rectas a edades de potencia. Aquí no se utiliza el techo espacial sin pérdidas.

## 2. Escala angular y tiempo de ensayo

Si (966) es falsa tenemos una sucesión $L\to\infty$, con $p$ variable, en que
$$
 U_p(L)\ge e^{-B},\qquad B=o(\sqrt L),\qquad B/\log L\to\infty.
$$
Basta aumentar la parte positiva de $-\log U_p(L)$ en $(\log L)^2$. Partimos desde $L$ hacia atrás en bloques completos de largo $100B$ dentro de $[L/2,L]$. El aumento total de $\log U_p$ es a lo sumo $B+\log2$, de modo que en algún extremo derecho $l$ se tiene
$$
              2a=U_p(l)\ge e^{-B},\qquad
              U_p(l-100B)\le(1+O(B^2/L))\,2a .
 \tag{968}
$$
Ponemos $d$ igual al centro del intervalo de radio $a$, $e_\sigma=d+\sigma a$, $\beta=e^{-l}$ y $\kappa=\beta e^{60B}$. Para $j=v(p)$ tenemos
$$
 \begin{aligned}
   0\le j-g(x)-p x&\le2\beta a\quad(e_-\le x\le e_+),\\
   v(p+\sigma\kappa)-j-\sigma\kappa e_\sigma&\le o(\kappa a)
                        \qquad(\sigma=\pm1).
 \end{aligned}
 \tag{969}
$$
Se integra desde un apoyo de $p$ para la primera. Para la segunda se evalúa en cualquier apoyo del precio modificado. Por (968) dista del intervalo a lo sumo $o(a)$, y el término a precio $p$ es a lo sumo $j$.

Para los $D,F$ de (956) se tiene
$$
 \begin{aligned}
       F(s)&\le C(1+\sqrt{s\log(2+s)}+\beta a s),\\
       F(s)&\ge c\sqrt{as}/\log(2+s)\qquad(as\ge C_0).
 \end{aligned}
 \tag{970}
$$
Para la primera cota usamos (10) en la banda y (969), redondeando con coste acotado por Lipschitz local. El error de defecto de $H^+$ respecto de la forma en primera norma se obtiene integrando la cola truncada por uno hasta $s$ y usando el coste determinista del defecto en lo restante. Para la segunda, leemos en el equilibrio de precio $p$ con ancla inicial en cero los enteros $n_\pm$ más próximos a $(d\pm a/2)s$. Las variables $Y_\pm=h_{n_\pm}(s)+pn_\pm-js$ están centradas. Sus partes negativas tienen primeras medias a lo sumo $F(s)+C$ por la oferta desde cero en acceso. En falta de acceso basta esperar desde el propio destino y multiplicar la cota $O(1+s)$ de primera media por el fallo exponencial independiente de la entrada. En efecto, para gradientes estacionarios de media $p$, $\mathbb E|\eta_0|\le2j+|p|$. La diferencia de los dos $Y$ en la misma losa tiene en módulo la ley de la izquierda de (967) en longitud $as+O(1)$. Esto prueba (970), pues $\mathbb E|Y|=2\mathbb E Y^-$ y $F\ge1$.

Sea
$$
           t_-=\beta^{-2} e^{-60B}/a,\qquad
           t_+=\beta^{-2} e^{-10B}/a .
$$
En $1\le t\le t_+$ y $|n-dt|\le at/2+2$ maximizamos hasta factor dos $\mathbb E D(t,n)/t^{1/4}$. El supremo es $\ge c\sqrt a\,t_+^{1/4}/L$ por (970). Esto domina ampliamente $C\sqrt L\,t_-^{1/4}$, techo del cociente para $t\le t_-$ por la primera línea, pues $a\ge e^{-B}/2$ y $t_+/t_-=e^{50B}$. Al usar el techo observamos $\beta a\sqrt{t_+}\le e^{-5B}$. Por tanto $t\in[t_-,t_+]$ y (957) vale con $\gamma=1/4$ por la misma comparación con el supremo que en 132 §5. Escribiendo $Q=F(t)$,
$$
     Q\ge c\sqrt{at}/L,\qquad
     \frac{\beta at}{Q}\le C L e^{-5B}\to0,\qquad
     \frac{\sqrt{t\log t}}{\kappa at}\le C\sqrt L e^{-30B}/\sqrt a\to0 .
 \tag{971}
$$
En particular $at\to\infty$.

## 3. Las franjas y las reservas se confinan con los mismos precios

En una losa de duración $s\le t$ a los tres precios $p,p\pm\kappa$, consideremos cualquier prefijo y cualquier sufijo de una trayectoria. Para cada tramo y precio $r$ el premio corregido $P+r\Delta X-v(r)\Delta t$ está acotado por $A=C\sqrt{t\log t}$ con fallo tan pequeño como una potencia inversa prefijada de $t$. Se entiende simultáneamente en las losas prefijadas que usaremos, en toda posición de corte en $[-100t^5,100t^5]$ y con puntas en este intervalo. En efecto, como en 132 §5, se amplían los tramos redondeando el corte hacia fuera por espera y se piden los techos afines en todos los destinos. La unión es polinómica y (9) cubre todos los techos, con el cono para duraciones cortas. El total de losas que emplearemos en una prueba es $O(t^3)$.

Para $\sigma$ fijo y $t/10\le s\le t$ usemos $N=\lceil t^3\rceil$ losas. Salvo fallo $o(1)$, al sitio más próximo a $e_\sigma Ns$ desde cero hay una trayectoria de premio corregido a $p$ al menos
$$
              -2\beta a Ns-C\sqrt{Ns\log(Ns)}-C=-o(NQ).
$$
Esto usa (969), (971), (10) y el margen en la dirección, sin pedir que $e_\sigma$ sea apoyo exacto a $p$. En el cono de partida todos los sitios quedan en el intervalo anterior salvo fallo exponencial. Se aplica (964) a cada losa tomando
$$
 \alpha=\big(v(p+\sigma\kappa)-v(p)-\sigma\kappa e_\sigma\big)^+/\kappa=o(a).
$$
Así
$$
           \sum_kD_k\le
                4NA/\kappa+2N\alpha s-2 Z/\kappa+1=o(Nat)
$$
porque $A/(\kappa at)\to0$, $\beta/\kappa\to0$ y $\sqrt{Ns\log(Ns)}/N=O(A/\sqrt N)$. Se tiene (958).

Para la reserva fijemos $K\ge2$ y $s=t/K$. Los incrementos $n_i=x_{i+1}-x_i$ de 132 §1 satisfacen $|n_i-ds|\le as/2+2$. Por $as\to\infty$, las velocidades están dentro de $[e_-,e_+]$. Por (10) y (969), salvo fallo $O(t^{-4})$ hay conexión y toda óptima tiene $Z_i\ge-2\beta as-A$ con $C$ grande. Se piden además los techos para los cortes con el mismo orden de error y el cono desde la partida del tramo. Para cualquier prefijo de duración $u$ de una de estas óptimas usamos el precio $p+\sigma\kappa$ y para el sufijo $p$. Por (969),
$$
 \begin{aligned}
   \sigma(X(is+u)-x_i-du)
      &\le au+o(as)+(2A-Z_i)/\kappa\\
      &\le as+o(as),\qquad \sigma=\pm1 .
 \end{aligned}
 \tag{972}
$$
Aquí $K$ es **fijo** al enviar $t$ a infinito, por lo que (971) cubre también $A/(\kappa as)$. Esto permite tomar $C_0=2$ para todos los $K$. El óptimo sin restricciones pertenece a la reserva salvo fallo $O(t^{-4})$. En el fallo su defecto restringido con piso cuesta a lo sumo $C(1+s)$, de modo que (959) y el requisito de acceso quedan verificados. Se contradice la proposición de 132 y queda (966).

## 4. Consecuencias antes de obtener las estimaciones espaciales sin logaritmos

De (966), $R$ es estrictamente creciente y $\partial v(p)$ se reduce a $c(p)=v'(p)$ para cada precio interior. Si $|h|,|x|$ son suficientemente pequeños y positivos en módulo, por orden de los apoyos se tiene
$$
 \begin{aligned}
 |c(p+h)-c(p)|&\le\exp(-d_1\sqrt{\log(1/|h|)}),\\
 g(c(p))-px-g(c(p)+x)&\ge
           \tfrac12 |x|\exp(-d_1^{-2}\log^2(4/|x|)).
 \end{aligned}
 \tag{973}
$$
Para la segunda cota se integra la variación de la pendiente en la mitad exterior del segmento. A nivel $L=d_1^{-2}\log^2(4/|x|)$ el intervalo de (966) mide a lo sumo $|x|/4$. Esto cubre el uso de (551) en la activación de contactos.

Usando además 030 v1 §1, 032 v1 §1 y (506) de 081 v1 que da (168), en (182) tomamos $h=T^{-1/2}\exp(d_1\sqrt{\log T}/4)$. Entonces $h\ge4/T$ y $\omega\le e^{-d_1\sqrt{(\log T)/3}}$ para $T$ grande por (966). Para toda norma fija de orden $r\ge1$,
$$
 \begin{aligned}
 \|X_p(T,0;c(p))\|_r+\|W_T(p;0)-Tv(p)\|_r
                &\le C_r\sqrt T\exp(-d_2\sqrt{\log T}),\\
 \operatorname{Var} B_T&\le C T\exp(-2d_2\sqrt{\log T}) ,
 \end{aligned}
 \tag{974}
$$
con $d_2=d_1/8$ ajustando constantes para $T\ge2$. El tránsito de 030 usa el equilibrio y la altura inicial de referencia en $-\lfloor c(p)T\rfloor$. La última desigualdad es para el plano. Esta vía no demuestra por sí sola una mejora de potencia. El resultado de potencia en 088 usa los dos signos a escala raíz sin pérdidas.
