# 04 · Competencia de franjas y exclusión de facetas terminales

## 1. Los tres ingredientes

Una faceta es un intervalo no trivial donde $g$ es afín. Mostraremos que ninguna llega a $1$ ni a $-1$. Más adelante repetiremos la comparación de franjas para detectar intervalos casi afines, aun de anchura decreciente. En ambos casos se necesita un argumento que conserve su eficacia al reducirse esa anchura. El número de franjas que compararemos será fijo.

Sea $p$ un precio que admite el equilibrio de la proposición 4, $j=v(p)$ y $Z=P+p\Delta X-js$ el premio corregido de una trayectoria de duración $s$ y premio físico $P$. Tomamos $e_\pm=d\pm a\in[-1,1]$, $a>0$, y ponemos
$$
       D(s,n)=(js-pn-H^+_{0,s}(0,n))^+,\qquad
       F(r)=1+\sup_{0<s\le r,\ |n-ds|\le as/2+2}\mathbb E D(s,n).
 \tag{4.1}
$$
Permitimos variar $d,a,p$ en una sucesión $t\to\infty$, con $p$ acotado, $|d|+a/2\le1-\epsilon$ para algún $\epsilon>0$ y $at\to\infty$. Escribiremos $Q=F(t)$.

**Proposición 6.** Son incompatibles las tres condiciones siguientes.

**Crecimiento del defecto.** Para un entero $n$ en la banda de (4.1) a tiempo $t$ y cierto $\gamma>0$ fijo,
$$
            \mathbb E D(t,n)\ge Q/3,\qquad
              F(s)\le 4(s/t)^\gamma Q\quad(1\le s\le t).
 \tag{4.2}
$$

**Seguimiento de los extremos.** Para cada signo y cada sucesión $L\in[t/10,t]$ hay enteros $N\to\infty$ tales que, con probabilidad separada de cero, existe una lista desde cero en $[0,NL]$ con
$$
 \begin{aligned}
       Z&\ge-o(NQ),\qquad \sum_{k=0}^{N-1}D_k=o(Nat),\\
       D_k&=\sup_{0\le u\le L}|X(kL+u)-X(kL)-e_\pm u|.
 \end{aligned}
 \tag{4.3}
$$
Los errores son cotas deterministas en las unidades indicadas.

**Caminos de reserva.** Para cada entero suficientemente grande $K$ fijo sea $s=t/K$, $x_i$ el entero más próximo a $in/K$, $0\le i\le K$. En $[is,(i+1)s]$ de $x_i$ a $x_{i+1}$ exigimos
$$
                    |X(is+u)-x_i-du|\le C_0 a s\qquad(0\le u\le s),
$$
con $C_0$ independiente de $K$. Hay acceso con esa restricción salvo fallo $o(t^{-1})$, y el defecto con piso del máximo restringido tiene esperanza $\le F(s)+o(1)$.

## 2. Competencia en una losa

Fijemos un entero $m\ge2$ y $0<\delta<1/30$. Sean
$$
             l=\delta t,\qquad w=al/(200m),\qquad t/10\le L\le t-l .
$$
Para $e=e_\pm$ y $z$ real sea $Z_*$ el máximo de $Z$ con ambas puntas libres en la franja
$$
                  |X(u)-z-eu|\le4w,\qquad 0\le u\le L,
$$
con $-\infty$ en vacío. Pongamos $Y=\exp(\lambda Z_*/Q)$ para $0<\lambda\le\min(1/4,\lambda_0/2)$ con $\lambda_0$ del lema 5. Trasladamos la franja en $i\lceil10w\rceil$, $0\le i<m$. Se obtienen copias independientes de $Y$ porque las regiones de marcas son disjuntas.

Prolongamos la mejor oferta de esos ensayos en una losa fresca de duración $l$ hasta el entero más próximo a $z+eL+dl$. El desplazamiento del conector difiere de $dl$ en a lo sumo $al/2+2$ para $t$ grande. Si se conserva sólo el intervalo de destinos en cada ensayo, sus conos son finitos y aún se prolonga la mejor oferta real. En ese caso los conos pueden superponerse y no se afirma independencia. La media condicional del factor exponencial de la conexión es $\ge 1-\lambda F(l)/Q-Ce^{-cl}$ por $e^x\ge1+x$, dando cero al factor en falta de acceso. La lista concatenada compite en la recta a precio $p$ con destino fijo. Por (3.7), que se aplica tomando $n_s$ el entero más próximo a $ds$ en cada duración,
$$
       \mathbb E\max_{1\le i\le m}Y_i\le
             \frac{1+C\lambda^2}{1-\lambda F(l)/Q-Ce^{-cl}}\le C' .
 \tag{4.4}
$$
La misma cota vale para un solo intervalo de destinos de radio $4w$ a cualquier centro. Sólo para cruces confinados en franjas disjuntas usaremos el producto de las leyes de los ensayos.

Ahora supongamos que, con probabilidad $\ge b_0>0$, hay una lista en $N$ losas como en (4.3) con $Z\ge-\omega N Q$ y $\sum_kD_k\le\rho wN$, $0<\rho\le1/10$ y $\omega\ge0$. Entonces
$$
 (1-\rho)(\log\mathbb E Y)^-\le
          C\rho\log(1/\rho)+\lambda\omega+N^{-1}\log(1/b_0).
 \tag{4.5}
$$
En efecto, registremos en cada corte $kL$ un múltiplo de $w$ a distancia a lo sumo $w$ de $X(kL)-ekL$. Partimos de cero, mantenemos la última elección mientras cumpla esa condición y si falla redondeamos al múltiplo más próximo. Entre cambios la variación es mayor que $w/2$, luego hay a lo sumo $2\rho N$ cambios. Sumando variación y errores de redondeo, la suma de los módulos de los cambios en unidades de $w$ es $\le3\rho N$. Marcamos además como excepcionales las a lo sumo $\rho N$ piezas con $D_k>w$. Con $J=\lfloor3\rho N\rfloor$ hay a lo sumo
$$
  2^J\binom{N+J}{J}\sum_{i\le\rho N}\binom Ni
                 \le\exp(C\rho\log(1/\rho)N)
$$
descripciones, por composiciones con signos y la cota binomial obtenida ponderando con $(\rho/(1-\rho))^i$.

En una pieza ordinaria la ruta queda en radio $2w$ alrededor de la línea de velocidad $e$ desde el centro registrado. Por traslación entera esta franja cabe en la de prueba pues $w\to\infty$. Para una excepcional se impone solamente el intervalo de destinos de radio $w$ alrededor del centro del corte siguiente. A descripción fija las losas son independientes. Si $\mathbb E Y<1$, Markov exponencial y la unión dan
$$
       b_0\le e^{C\rho\log(1/\rho)N+\lambda\omega N}
                                      (\mathbb E Y)^{(1-\rho)N},
$$
absorbiendo el factor $(C')^{\rho N}$ de (4.4). Esto prueba (4.5).

Por (4.3), a $m,\delta$ fijos podemos tomar $\rho,\omega\to0$ y así $\mathbb E Y\ge1-o(1)$. Para dos copias independientes,
$$
 \mathbb E|Y-\mathbb E Y|
      \le\mathbb E|Y_1-Y_2|=2(\mathbb E\max(Y_1,Y_2)-\mathbb E Y).
$$
Usando (4.4) y (4.2), resulta $\mathbb E|Y-1|\le C(\lambda^2+\lambda\delta^\gamma)+o(1)$. Fijamos $\tau=1/100$ y $\lambda=\delta^\gamma$ con $\delta$ suficientemente pequeño. Por $1-e^{-\lambda\tau}\ge\lambda\tau/2$ queda
$$
                    \mathbb P(Z_*<-\tau Q)\le C_\tau\delta^\gamma+o(1)=p_t
 \tag{4.6}
$$
con $C_\tau$ independiente de $m,\delta$.

## 3. El coste de una falla

Para el $n$ de (4.2) alternamos tres intervalos de duración $l$ con dos de duraciones
$$
                L_\pm=(t-3l)/2\ \pm\ (n-dt)/(2a).
$$
Ambas están en $[t/10,t-l]$ para $t$ grande. La línea de referencia sigue sucesivamente las velocidades $d,e_+,d,e_-,d$ y va de cero a $n$. En cada tramo largo colocamos las $m$ franjas del §2 a partir de esa línea. Si en cada grupo hay un éxito al nivel $-\tau Q$, elegimos las dos listas antes de consultar los tres conectores. En éstos los desplazamientos difieren de $dl$ en a lo sumo $2(4w+(m-1)\lceil10w\rceil)\le al/2+2$. El defecto esperado de cada uno, dados los grupos, es $\le F(l)$. Cada falta de acceso se paga con el techo determinista $C t$ de $D(t,n)$ y probabilidad exponencial. La contribución en el éxito de ambos grupos es así a lo sumo $2\tau Q+3 F(l)+o(1)$.

Tomemos $K=\lceil C_2m/\delta\rceil$, $C_2$ grande según $C_0$ y el umbral de la reserva. En la intersección temporal de un tramo de reserva y un grupo, la diferencia de velocidades de los centros es de módulo $a$. Por $(2C_0+1)at/K<2w$, el recinto de ese tramo toca a lo sumo una franja del grupo. Se sabe cuál puede tocar antes de mirar las marcas. Su defecto restringido es conjuntamente independiente de los ensayos de por lo menos $m-1$ franjas. Al pagar el defecto en el fallo del grupo exigimos sólo el fallo de esas franjas. Concatenamos los tramos de reserva y pagamos por separado los fallos de acceso, de coste total $o(1)$ en media. Sumando sobre los dos grupos,
$$
           \mathbb E D(t,n)\le 2\tau Q+3 F(l)+2K F(t/K)p_t^{m-1}+o(1).
$$
Con (4.2) y (4.6), pasando al límite se sigue
$$
            1/3\le2\tau+12\delta^\gamma+
                      2(C_2m/\delta+1)(C_\tau\delta^\gamma)^{m-1}.
$$
Es imposible fijando $m$ con $\gamma(m-1)>1$ y después $\delta$ pequeño. Termina la prueba de la proposición 6.

## 4. Si hubiera una faceta

Supongamos que $[d-a,d+a]$ es todo el intervalo de contacto de $g(x)+px$ con $j=v(p)$, con $a>0$. Los parámetros son fijos. Como $|d|<1$ el precio tiene equilibrio por la proposición 4. La condición de reserva vale con $C_0=100/a$. Para $K\ge2$, $|x_{i+1}-x_i-ds|\le as/2+2/K+1\le as/2+2$, con margen en acceso para $s$ grande. Por (1.2), todo el cono desde cada partida queda en su recinto salvo fallo exponencial, pagado con defecto $\le C(1+s)$.

Probemos (4.3). Tomamos $N=\lceil t^3\rceil$, $T=NL$, $e=e_\sigma$ con $\sigma=\pm1$. Salvo fallo $o(1)$, desde cero al entero más próximo a $eT$ se obtiene $Z\ge-C\sqrt{T\log T}$ si $|e|<1$ por (1.11). Si $|e|=1$ elegimos el entero más próximo a $e(T-C_3\sqrt{T\log T})$. Por (1.12) con parámetro $u=\log T$, con $C_3$ suficientemente grande la velocidad en la duración reducida sigue en el intervalo de contacto. Resulta la misma cota para $Z$ porque se descontaron $O(\sqrt{T\log T})$ unidades de tiempo. En ambos casos la pérdida es $o(N)$.

Para $|e|<1$ sean $\kappa=t^{-1/8}$ y
$$
        \alpha=(v(p+\sigma\kappa)-v(p))/\kappa-\sigma e=o(1)
$$
por la derivada unilateral de $v$. Por (1.2) las posiciones de todos los caminos desde cero se mantienen en $[-10T,10T]$ con probabilidad que tiende a uno. En las $N$ losas, a los precios $p$ y $p+\sigma\kappa$, pedimos para todo prefijo y sufijo de una trayectoria de ese recinto premio inclinado menos duración por velocidad a lo sumo $A=C\sqrt{t\log t}$. Se redondea el tiempo de corte hacia fuera a una malla de paso uno con los bordes incluidos, por espera a coste acotado. A tiempos fijos basta el techo de (1.10) en todos los destinos, por unión polinómica y elección de $C$ grande.

Escribamos $y_k(u)=\sigma(X(kL+u)-X(kL)-eu)$, $z_k=y_k(L)$ y $Z_k$ el premio corregido a precio $p$ de toda la losa. Al usar el otro precio en el prefijo o en el sufijo y $p$ en el resto se obtiene
$$
           \kappa\max(y_k(u),z_k-y_k(u))\le 2A+\kappa\alpha L-Z_k .
 \tag{4.7}
$$
El máximo tomado también en $u$ es al menos $\max(0,z_k)$, y su doble menos $z_k$ domina $D_k$. Al sumar, por $|\sum_k z_k|\le1$, $A/\kappa=o(t)$ y $Z\ge-o(N)$ se cumple (4.3).

Para $|e|=1$ tenemos $\sigma=e$. En todos los tiempos de malla y desde toda posición relevante, los alcances directos en el sentido de $e$ y retrospectivos en el sentido opuesto están acotados por la duración más $C\sqrt{t\log t}$, por las colas de Poisson y una unión polinómica. Se amplía la duración a la malla siguiente si hace falta. El alcance directo desde el primer sitio de la pieza acota $y_k(u)$ y el retrospectivo desde el último acota $z_k-y_k(u)$, ambos por $C'\sqrt{t\log t}$. Al sumar ahora $|\sum_k z_k|\le C\sqrt{T\log T}$. Luego
$$
                   \sum_kD_k\le C N\sqrt{t\log t},
 \tag{4.8}
$$
que da (4.3).

Por la proposición 6 bajo la hipótesis de faceta se tiene
$$
                 F(t)\le C_\gamma(1+t)^\gamma
                            \qquad\text{para todo }\gamma>0 .
 \tag{4.9}
$$
Si no, se eligen pares $t,n$ en la banda con $t\ge1$ y $\mathbb E D(t,n)/t^\gamma$ al menos la mitad del supremo hasta horizontes crecientes, de modo que esos cocientes tiendan a infinito. Se cumple $t\to\infty$ y $F(s)\le C+2(s/t)^\gamma\mathbb E D(t,n)$ para $1\le s\le t$ por la cota uniforme a duraciones menores que uno. Esto da (4.2), la condición incompatible con las dos ya establecidas.

## 5. En el frente el ruido es demasiado grande

**Proposición 7.** Ninguna faceta alcanza los frentes. En consecuencia
$$
 r_*=\lim_{c\uparrow1}R(c)>0,\qquad
 R((-1,1))=(-r_*,r_*).
 \tag{4.10}
$$
Se permite $r_*=\infty$. En adelante llamamos interiores a esos precios.

**Demostración.** Supongamos $e=1$ en la situación de §4 y usemos en §2 una sola franja con $L=l=t/2$ y $w=K_1\sqrt{t\log t}$ para $K_1$ grande fijo. Siguen valiendo (4.4) por $4w\le al/2$ a tiempo grande, y (4.5) por su prueba, independiente de (4.2). Tomando $0<2\lambda\le\min(1/4,\lambda_0/2)$ tenemos $\mathbb E Y^2\le C$. Por (4.8) en (4.5) podemos tomar $\rho=C/K_1$, $\omega=o(1)$ y $b_0=1/2$. De ahí $\mathbb E Y\ge1/2$ al elegir $K_1$ grande. Cauchy aplicado en $Y\ge1/4$ da
$$
                       \mathbb P(Z_*\ge-C_4 Q)\ge c_4>0 .
$$
Añadimos dentro de la franja una intensidad de marcas $(Lw)^{-1/2}$. El segundo momento de la densidad es $\le\exp((8w+2)L/(Lw))$ por el cálculo de §2.3. Una trayectoria escogida antes del agregado puede cobrar todas las permanencias adicionales, una Poisson condicional de media $\sqrt{L/w}$. Por Cauchy con la densidad, en la ley original
$$
        \mathbb P\{Z_*\ge-C_4 Q+\tfrac12\sqrt{L/w}\}\ge c_5>0 .
$$
Por la cota de $\mathbb E Y^2$ esto exige $Q\ge c\sqrt{L/w}\ge c'(t/\log t)^{1/4}$, en contradicción con (4.9). Se refleja para el frente izquierdo. De alcanzar $R$ su extremo en una dirección interior, el orden y la continuidad de $g$ hasta el borde darían precisamente una faceta terminal. Esto incluye el caso de forma constante y prueba (4.10).
