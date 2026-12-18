# 079 · Una faceta horizontal implica fluctuaciones menores que toda potencia

15 de diciembre de 2026, versión 1. BD bilateral clásico en la recta con adhesión lateral, relojes independientes de tasa uno, bajo la ley ordinaria. Usamos 001 v2 §§1–4, 002 v2 §§1–4, 007 v2 §§1–3 y 016 v1 §2. La codificación modifica 006 v2 §§2–3 y 009 v2 §§1–2. La martingala de lista, aplicada con el propio déficit de la semilla, se inspira en la propuesta simultánea de revisiones/escalas_eje.md de las 00:40 de Santiago. No se requiere una tasa de curvatura en el borde de la faceta.

## 1. Conclusión condicional

Sea $j=v(0)=g(0)$ y $a=c_*=\max\{c\ge0:g(c)=j\}$. La condición en toda esta nota es $a>0$. Para todo $0<b<a$, $\gamma>0$, $1\le p<\infty$ y $t\ge2$, se tiene
$$
 \|B_t-jt\|_p+
        \sup_{|n|\le b t}\|H_{0,t}^+(0,n)-jt\|_p
                          \le C_{b,\gamma,p}\,t^\gamma .
 \tag{494}
$$
En particular $\operatorname{Var} B_t=O_\epsilon(t^\epsilon)$ para todo $\epsilon>0$. Los centros son de forma. El supremo se toma fuera de las normas y sólo se recorta la semilla al leer. Por (7), un crecimiento al menos logarítmico de la varianza es obligatorio y compatible con esta conclusión. Podemos suponer $a/2\le b<a$ aumentando $b$ si hace falta. De hecho admitiremos un margen de dos sitios en el radio.

Pongamos
$$
 D(s,n)=(js-H^+_{0,s}(0,n))^+,\qquad
 F(t)=1+\sup_{0<s\le t,\ |n|\le bs+2}\|D(s,n)\|_p .
$$
Es finita pues $D(s,n)\le js$. La prueba compara varias franjas disjuntas que viajan con velocidad $a$ o $-a$. Sólo necesitaremos seguimiento a un error arbitrariamente pequeño **fijo** como fracción de la duración. Esto funciona porque normalizamos por $F(t)$ incluso para los excesos del plano y disponemos de una continuación de reserva cuyos trozos son independientes de varias de las franjas.

## 2. Cota de excesos en la escala desconocida

Sea $A$ una lista de soporte finito no vacío, con $-\infty$ en el exterior, y $V(A)=\mathbb E\max_i(A_i+h_i(0))$ para la entrada estacionaria $\nu^0$ anclada en cero. Al revelar el ambiente hacia atrás durante $s$ y propagar $A$ mediante las actualizaciones traspuestas, obtenemos una lista $A_s$. Por 016 §2,
$$
            M_s=V(A_s)-V(A)-js
$$
es una martingala con saltos entre cero y $j$. En efecto las ganancias posibles de $V$ son no negativas y suman $j$, de modo que la tasa de variación cuadrática predecible es $\le j^2$. Se quita la detención a número fijo de marcas efectivas por isometría y los conos finitos.

Para $s\le t$ tenemos $\mathbb E M_s^-\le F(t)$ uniformemente en la lista. En efecto, dado el perfil de entrada, elegimos un $i$ que maximiza $A_i+h_i(0)$ antes de ver el ambiente. Desde ese sitio al mismo sitio siempre hay acceso. Insertando su premio en la lectura y aplicando Jensen al promedio en la entrada, el déficit esperado es a lo sumo $\mathbb E D(s,0)$, pues el sitio elegido es independiente de la losa. Así $\mathbb E|M_s|\le2 F(t)$.

Después de cualquier parada antes de $t$, se obtiene la misma cota condicional para el incremento restante, por independencia de los relojes frescos y uniformidad en la lista actual y el tiempo restante. Esto se puede ver primero en una malla y pasar al límite por continuidad por la derecha y la cota cuadrática. La desigualdad maximal para el módulo de los incrementos da probabilidad condicional a lo sumo $1/2$ de un nuevo desplazamiento de tamaño $4F(t)$. Reiniciando cada vez, con exceso a lo sumo $j$ al cruzar un nivel, resulta
$$
       \mathbb P\big\{\sup_{0\le s\le t}|M_s|\ge u F(t)\big\}
                         \le C e^{-d_1 u}\qquad (u\ge0).
$$
Para la lista con único valor cero en un destino fijo, $M_s$ domina la lectura del plano menos $js$ por Jensen y $\mathbb E h_i(0)=0$. Por centrado de $M_s$ y Taylor se deduce para $0<\lambda\le\lambda_0$ absoluto pequeño,
$$
        \mathbb E\exp\{\lambda (B_s-js)/F(t)\}
                       \le 1+C\lambda^2,\qquad 0<s\le t .
 \tag{495}
$$

## 3. Seguimiento del borde a precisión fija

Fijado $\mu>0$, para cada longitud real $L$ suficientemente grande y $N\to\infty$ entero existe con probabilidad tendiente a uno una ruta de cero al entero más próximo a $aNL$, de premio $\ge j NL-o(NL)$ y
$$
         \sum_{k=0}^{N-1}\sup_{0\le u\le L}
             |X(kL+u)-X(kL)-a u|\le\mu NL .
 \tag{496}
$$
Para $a<1$ la primera exigencia es posible por (10) con error $o(NL)$ y la regularidad Lipschitz de $g$ en compactos interiores. Aquí $a<1$ se sabe por 009 v2, §5. Si se prescinde de 009 y $a=1$, tomamos en su lugar el entero más próximo a $(1-\mu/10)NL$, para $0<\mu<1$.

En efecto, para $0<h\le1$ escribamos $\alpha(h)=(v(h)-j)/h-a\ge0$. Por dualidad la pendiente derecha de $v$ en cero es $a$, luego $\alpha(h)\to0$. Tomamos $h$ fijo con $\alpha(h)\le\mu/20$.

Para una losa de longitud $L$ y un sitio inicial $x$ pongamos $G_x\ge0$ igual al mayor exceso
$$
          W+r\Delta X-v(r)\tau,\qquad r\in\{0,h\},
$$
para cualquier fragmento de duración $\tau$ y cobro $W$ de un camino iniciado en $x$ al comienzo de la losa, incluidos fragmentos vacíos. Para cada $\xi>0$ fijo existen $\theta>0$ y $d_2>0$ tales que, a $L$ grande,
$$
             \mathbb E e^{\theta G_x}
                    \le \exp\{\theta \xi L-d_2 L\}.
 \tag{497}
$$
Para verlo, la longitud máxima $C_x$ de las listas desde $x$ domina $G_x/2$ y tiene la cola factorial de 001. En $C_x\le D L$, con $D$ fijo grande, se alargan los intervalos del fragmento a cortes enteros y bordes de la losa por espera. Se pierde a lo sumo $2v(r)$ en el exceso. Basta tomar la unión sobre $O_D(L^3)$ pares de cortes y destinos a distancia $\le DL$, mayorando el premio por el de recta. Por (9), y por la cota del cono para duración menor que uno,
$$
                   \mathbb P(G_x>\xi L/2)\le C_\xi e^{-d_\xi L}.
$$
Se integra la exponencial separando en $\xi L/2$ y $2DL$, usando en la última parte la cola factorial. Reduciendo $\theta$ se obtiene (497), por ejemplo con $d_2=\theta\xi/4$.

Para listas fijas de posiciones $x_k=X(kL)$ con $x_0=0$ y variación total $\le DNL$, las $G_{x_k}$ de las distintas losas son independientes. Hay a lo sumo $[C_D(1+L)]^N$ listas por composiciones y signos. Por (497), con probabilidad tendiente a uno, en todas ellas $\sum G_{x_k}\le\xi NL$. A la vez todas las trayectorias desde cero cumplen la restricción de variación salvo probabilidad exponencial por el cono.

Para una losa de premio total $W_k$ ponemos $Z_k=W_k-jL$, $y(u)=X(kL+u)-x_k-au$, $d_k=y(L)$. Usando precio $h$ en el prefijo y cero en el sufijo, o al revés,
$$
          \max(y(u),d_k-y(u))
                 \le (2G_{x_k}-Z_k)/h+\alpha(h)L=:A_k.
$$
Como $A_k\ge\max(0,d_k)$, se tiene $|y(u)|\le 2A_k-d_k$. Para la ruta indicada, $-\sum Z_k=o(NL)$ como cota superior y $-\sum d_k\le \mu NL/10+1$. Fijando $\xi=h\mu/20$ queda (496). Para el borde de signo opuesto se refleja todo el argumento.

## 4. Una franja y varias copias

Fijamos $0<\delta<(1-b/a)/10$, un entero $m\ge2$ y ponemos
$$
     d=\delta t,\qquad w=b d/(100m),\qquad
                 \eta=(1-b/a)/8 .
$$
Consideremos $\eta t\le L\le t-d$, un signo $\sigma=\pm1$ y una franja $|X(u)-z-\sigma a u|\le4w$ de duración $L$. Ambos sitios extremos están libres. Sea $W$ su premio máximo, con $W=-\infty$ en vacío. Para $0<\lambda\le\lambda_0$ fijo y $Y=\exp(\lambda(W-jL)/F(t))$, probaremos
$$
                 \mathbb E Y\ge 1-o(1)\qquad(t\to\infty)
 \tag{498}
$$
uniformemente en $z,L,\sigma$ con los demás parámetros fijos.

Primero, el máximo $W'$ con origen libre y sólo la restricción final de radio $4w$ satisface $\mathbb E\exp(\lambda(W'-jL)/F(t))\le C$. En efecto, elegido un ganador, prolongamos su extremo en una losa fresca de duración $d$ al entero más próximo al centro final de la franja. El desplazamiento es $\le bd+2$. El conector tiene déficit positivo en primera media $\le F(d)$ con el piso de lectura y falta de acceso de probabilidad $\le C e^{-c d}$ por 001 §1. Condicionalmente a la elección, el factor esperado de la exponencial de su premio real menos $jd$ es al menos
$$
            1-\lambda F(d)/F(t)-Ce^{-c d}
$$
por $e^x\ge1+x$ en acceso. A $t$ grande vale al menos $1/2$ si $\lambda_0\le1/4$. Basta entonces (495) a duración $L+d$.

Seguimos (496) para $\sigma=1$ a $\mu$ tan pequeño que $\rho=\mu L/w\le1/10$. Codificamos la lista de centros como en 006 §3. Partiendo del centro cero mantenemos al corte $k$ el último múltiplo de $w$ elegido mientras diste $\le w$ de $x_k-akL$. En otro caso tomamos el múltiplo más próximo. La suma de los módulos de los cambios en unidades de $w$ es $\le3\rho N$, pues entre cambios se gasta variación $>w/2$ y el salto es a lo sumo la variación más $w$. Hay $\le\rho N$ losas cuyo supremo en (496) supera $w$. El número de códigos incluyendo esas excepciones es a lo sumo
$$
     2^k\binom{N+k}{k}\sum_{i\le\rho N}\binom Ni
                  \le\exp\{C\rho\log(1/\rho) N+o(N)\},
                   \qquad k=\lfloor3\rho N\rfloor .
$$
En una losa ordinaria la ruta sigue la franja de radio $2w$ indicada por el código. Tras una traslación entera cabe en la franja de (498), pues $w\ge1$. En una excepcional sólo pedimos el destino a distancia $\le w$ del centro del código al corte siguiente. Para un código fijo las exponenciales de los máximos en cada losa son independientes, con medias $\le\mathbb E Y$ para las ordinarias y $\le C$ para las demás por el párrafo anterior.

Si $\mathbb E Y<1$, por Markov, la unión sobre los códigos y el premio requerido de la ruta,
$$
        1-o(1)\le \exp\{C \rho\log(1/\rho)N+o(N)\}
                         (\mathbb E Y)^{(1-\rho)N}.
$$
Primero enviamos $N$ a infinito a $t,L,\mu$ fijos. La cota resultante vale para todo $t$ suficientemente grande según $\mu,m,\delta$, y $\rho\le C_{b,m,\delta}\mu$. Al enviar $\mu$ a cero resulta (498). La reflexión da el signo negativo.

En la misma losa trasladamos la franja inicial en $k\lceil10w\rceil$ sitios para $0\le k<m$. Los máximos de estas copias son independientes porque sólo consultan relojes en las respectivas franjas disjuntas. Todas las salidas se conectan al destino indicado antes con desplazamiento $\le bd+2$ para $t$ suficientemente grande. Si $Y_1,Y_2$ son cualesquiera dos de las exponenciales, al conectar después de elegir la mejor obtenemos de (495)
$$
  \mathbb E\max(Y_1,Y_2)\le
     \frac{1+C\lambda^2}{1-\lambda F(d)/F(t)-C e^{-c d}} .
$$
Se puede usar un conector ficticio si ambas exponenciales valen cero. Como $\mathbb E|Y-\mathbb E Y|\le\mathbb E|Y_1-Y_2|$ por independencia y Jensen, usando (498) se deduce
$$
       \mathbb E|Y-1|\le C\lambda^2+C\lambda F(d)/F(t)+o(1).
$$
Para cada $0<\tau\le1$ fijo obtenemos
$$
       \mathbb P(W<jL-\tau F(t))\le
              C\tau^{-1}(\lambda+F(d)/F(t))+o(1)=:p_t .
 \tag{499}
$$
La constante $C$ es independiente de $\delta,m,\lambda,\tau$, aunque el umbral de tiempo y el término que tiende a cero sí pueden depender de ellos.

## 5. Dos velocidades y una ruta de reserva

Fijado un entero $|n|\le bt+2$, disponemos tres intervalos de duración $d$ alternados con dos de duraciones
$$
                L_\pm=(t-3d\pm n/a)/2 .
$$
A tiempo grande ambas están entre $\eta t$ y $t-d$. En el primer intervalo largo tomamos las $m$ franjas de §4 con $z=0,\sigma=1$ y en el segundo con $z=a L_+,\sigma=-1$. Las dos líneas de referencia acaban respectivamente en $a L_+$ y $n$. Llamemos $E_\sigma$ al suceso de que fallen las $m$ franjas del signo según el umbral de (499).

Fuera de $E_+\cup E_-$ elegimos en cada grupo una ruta exitosa. En los tres intervalos frescos unimos cero a la primera, ésta a la segunda y la segunda a $n$. Los desplazamientos son $\le 2(4w+(m-1)\lceil10w\rceil)\le bd+2$ a $t$ grande. Cada déficit con piso tiene norma $p$ condicional en las franjas $\le F(d)$ y cada falta de acceso tiene probabilidad condicional exponencialmente pequeña en $d$. Si hay acceso se pueden sumar los déficits y en cualquier fallo queda $D(t,n)\le jt$. Así
$$
    \|D(t,n)\mathbf1_{(E_+\cup E_-)^c}\|_p
                   \le 2\tau F(t)+3 F(d)+o(1).
 \tag{500}
$$

Para $E_\sigma$ fijo de los dos, tomemos una ruta de reserva con $K$ tramos iguales, de duración $u=t/K$. Sus posiciones prescritas $x_k$ en los cortes son los enteros más próximos a $kn/K$, $0\le k\le K$.
Tenemos $|x_k-x_{k-1}|\le bu+2$ para $K\ge2$. En cada tramo usamos el máximo de conexión restringido al intervalo espacial de radio $100u$ alrededor de $x_{k-1}$. Sea $D_k$ su déficit positivo respecto de $ju$ y con piso cero en la lectura. Por los conos, la probabilidad de falta de acceso o de discrepancia con el valor sin restricción es $\le Ce^{-c u}$. Por tanto $\|D_k\|_p\le F(u)+C_p u e^{-c_p u}$.

Elegimos $K=\lceil1000t/w\rceil\le C_b m/\delta$, constante en $t$. El recinto de cada tramo intersecta a lo sumo una franja del grupo $\sigma$. En efecto, la diferencia entre posiciones de dos puntos de franjas distintas a tiempos separados por $\le u$ es al menos $2w-a u>200u$. Así $D_k$ es independiente conjuntamente de por lo menos $m-1$ pruebas determinadas de antemano en ese grupo. El fracaso simultáneo de ellas tiene probabilidad a lo sumo $p_t^{m-1}$. Aunque los tramos de reserva no son independientes del suceso total $E_\sigma$, concatenando en acceso y usando la cota $jt$ en el fallo de algún acceso se obtiene
$$
           \|D(t,n)\mathbf1_{E_\sigma}\|_p
                \le K F(t/K)\,p_t^{(m-1)/p}+o(1).
 \tag{501}
$$
En esta cota se entiende $p_t$ truncado en uno. El término de error es para parámetros ya fijos.

## 6. Cierre por máximos del cociente

Si $F(t)/t^\gamma$ fuera no acotado para $t\ge2$, habría una sucesión de duraciones $t\to\infty$ y sitios $|n|\le bt+2$ con
$$
 \begin{aligned}
      \|D(t,n)\|_p&\ge F(t)/3,\\
       F(s)&\le 3(s/t)^\gamma F(t)\qquad (2\le s\le t).
 \end{aligned}
$$
En efecto se eligen cocientes $\|D(t,n)\|_p/t^\gamma$ al menos la mitad del supremo hasta un horizonte creciente y tendientes a infinito. En $F(s)$ se absorben el uno y las duraciones menores que dos.

Fijemos $\tau=1/100$ y luego $m$ con $\gamma(m-1)>2p$. Tomemos $\delta$ pequeña y $\lambda=\delta^\gamma$ en (499). En la sucesión anterior se tiene $p_t\le C_\tau\delta^\gamma+o(1)$. Por (500) y (501), sumando para los dos signos,
$$
       \tfrac13\le 2\tau+9\delta^\gamma+
                   2(C_b m/\delta)(C_\tau\delta^\gamma)^{(m-1)/p}
$$
tras enviar $t$ a infinito. Esto es imposible para $\delta$ suficientemente pequeño. Queda $F(t)\le C t^\gamma$.

El déficit del plano no supera el de la semilla de cero a cero. Por (495) el exceso positivo del plano tiene norma $p$ a lo sumo $C_p F(t)$, y domina el de la semilla a igual destino en el mismo ambiente. La distribución del plano es invariante por traslación. Esto termina (494).

Como consecuencia, a pendiente cero la corriente estacionaria $J_0(t)=h_0(t)-h_0(0)$ y los incrementos $S_n^0=h_0(0)-h_n(0)$ cumplen
$$
       \mathbb E |J_0(t)-jt|\le C_\gamma t^\gamma,\qquad
       \mathbb E |S_n^0|\le C_\gamma n^\gamma\quad(n\ge2)
 \tag{502}
$$
para $t\ge2$. Para la corriente basta la parte negativa por centrado y se usa $H_{0,t}(0,0)$. Para la parte positiva del incremento al tiempo $t=n/b$ se usa
$$
            h_0(t)-h_n(t)\le J_0(t)-jt+jt-H_{0,t}(0,n)
$$
en acceso. Si falla, por monotonía $h_0(t)-h_n(t)\le J_0(t)-jt+jt+h_0(0)-h_n(0)$. La primera norma de la corriente centrada ya está controlada. Los otros términos en el fallo cuestan $O((t+n)e^{-ct})$ por independencia entre la entrada y el fallo, la integrabilidad de 007 v2 §1 y (10). De nuevo se centra y usa la estacionariedad. Las cotas para incrementos se refieren a un sitio fijo y primera media. 

El supuesto $a>0$ entra al construir las dos franjas y, de modo esencial, al unir sus extremos sin pérdida determinista de velocidad. El argumento por sí solo deja abierta la existencia de tal faceta.
