# 132 · Competencia de franjas con un número fijo de copias

15 de diciembre de 2026, versión 1. BD clásico de adhesión lateral en la recta, bajo la ley ordinaria de los relojes independientes de tasa uno. Un regreso usa el mismo reloj. Usamos 001 v2 §1, 002 v2 §§1–4, 007 v2 §1 y 128 v1 §2. Rehacemos 128 §§3–6 y preparamos la aplicación a 084. La elección de una duración total polinómica y los techos ordinarios en precios auxiliares tienen un antecedente en prueba_kpz/fuentes/activacion.md §2, borrador del 15 de diciembre, con un número creciente de franjas. El propósito de esta nota es conservar dos franjas por ensayo de comparación y un número fijo de ensayos incluso si se contrae el intervalo de direcciones. Así se puede tratar el frente y la vertical con un solo argumento. El coste de una ruta de reserva se estima restringiéndola en función del ancho angular.

## 1. Criterio de incompatibilidad

Consideremos una sucesión $t\to\infty$, con un precio acotado $p$ que admite equilibrio minimizante de primera media como en 007. Escribimos $j=v(p)$ y elegimos $d,a$ con $0<a\le1$, $e_\pm=d\pm a\in[-1,1]$, $at\to\infty$, $|d|+a/2\le1-\epsilon$ para algún $\epsilon>0$ fijo. Todos esos parámetros pueden variar con $t$. Para una ruta de duración $s$ denotamos por $P$ su premio sin centrar y ponemos
$$
 \begin{aligned}
 Z&=P+p\Delta X-js,\qquad
 D(s,n)=(js-pn-H^+_{0,s}(0,n))^+,\\
 F(r)&=1+\sup_{0<s\le r,\ |n-ds|\le as/2+2}\mathbb E D(s,n),
                   \qquad Q=F(t).
 \end{aligned}
 \tag{956}
$$
El piso se usa sólo en la lectura. Se tienen tres condiciones.

**Crecimiento.** Para un entero $n$ en la banda a tiempo $t$ y para cierto $\gamma>0$ fijo,
$$
        \mathbb E D(t,n)\ge Q/3,\qquad
        F(s)\le4(s/t)^\gamma Q\quad(1\le s\le t).
 \tag{957}
$$

**Seguimiento.** Para cada elección de signo y cada sucesión de duraciones $L\in[t/10,t]$, hay enteros $N\to\infty$ tales que con probabilidad separada de cero hay una trayectoria desde cero en $[0,NL]$ con
$$
 \begin{aligned}
 Z&\ge-o(NQ),\\
 \sum_{k=0}^{N-1}D_k&=o(Nat),\qquad
 D_k=\sup_{0\le u\le L}|X(kL+u)-X(kL)-e_\pm u|.
 \end{aligned}
 \tag{958}
$$
Los errores se entienden como cotas deterministas que tienden a cero en las unidades indicadas.

**Reserva.** Para cada entero fijo $K\ge1$ ponemos $s=t/K$, $x_i$ el entero más próximo a $in/K$, $0\le i\le K$. Entre $x_i$ y $x_{i+1}$ en $[is,(i+1)s]$ restringimos los caminos a
$$
              |X(is+u)-x_i-du|\le C_0 a s,\qquad 0\le u\le s ,
$$
con $C_0$ fijo independiente de $K$. Pedimos que haya acceso restringido con fallo $o(t^{-1})$ y que el defecto con piso $D_i^{\rm res}$ del máximo restringido satisfaga
$$
                     \mathbb E D_i^{\rm res}\le F(s)+o(1).
 \tag{959}
$$

**Proposición.** Estas tres condiciones son incompatibles. Basta verificar (959) y el fallo para cada $K$ suficientemente grande fijo.

## 2. Un máximo con dos puntas libres

Por 128 §2, en particular (933), para una losa de duración $r\le t$ y un destino fijo $y$,
$$
        \mathbb E\exp(\lambda(W_r(p;y)-jr)/Q)\le1+C\lambda^2
                           \qquad (0\le\lambda\le\lambda_0).
 \tag{960}
$$
En efecto la martingala de una lista arbitraria se controla con el desplazamiento de prueba más próximo a $dr$ en cada duración $r$. La conexión en la banda tiene defecto medio a lo sumo $Q$ y el fallo por falta de acceso es exponencial para $r$ grande, con constantes uniformes por el margen. El argumento sólo requiere que el flujo $j$ esté acotado. No se exige que $d$ sea dirección de apoyo a $p$. Véase también la formulación en prueba_kpz/capitulos/03_equilibrio.md v1 §5.

Con $m\ge2$ entero fijo, $0<\delta<1/30$ fija y $l=\delta t$ tomemos
$$
               w=al/(200m),\qquad t/10\le L\le t-l .
$$
En una franja $|X(u)-z-eu|\le4w$, $0\le u\le L$, $e=e_+$ o $e_-$, sea $Z_*$ el máximo de $Z$ con ambas puntas libres, con $-\infty$ en vacío. Para $\lambda>0$ fijo con $\lambda\le\min(1/4,\lambda_0)$ sea $Y=\exp(\lambda Z_*/Q)$. Se obtienen copias independientes e idénticas en los traslados de centros $z+i\lceil10w\rceil$, $0\le i<m$, al ser disjuntas las regiones de marcas.

Tras elegir la mejor lista de esas copias la prolongamos en una losa nueva de largo $l$ al entero más próximo a $z+eL+dl$. El desplazamiento del conector difiere de $dl$ en a lo sumo $al/2+2$ para $t$ grande. Incluso si sólo se exigiera en cada franja la restricción final, el mismo argumento vale, pues hay finitos destinos y conos finitos. La esperanza condicional del factor exponencial del conector, dando cero al fallo de acceso, es al menos $1-\lambda F(l)/Q-Ce^{-cl}$ por $e^x\ge1+x$ y el margen. En consecuencia por (960)
$$
       \mathbb E\max_{1\le i\le m}Y_i\le
             \frac{1+C\lambda^2}{1-\lambda F(l)/Q-Ce^{-cl}}\le C' .
 \tag{961}
$$
Esta cota vale para una sola franja y con sólo la restricción final. En particular se puede trasladar libremente el centro de ésta, cambiando el destino de prueba. No se necesita que $m$ crezca.

## 3. Códigos que sólo registran los cambios

Si en $N$ losas de duración $L$ una ruta desde cero satisface $Z\ge-\omega N Q$ y $\sum_k D_k\le\rho wN$ con probabilidad de existencia $\ge b_0>0$, donde $0<\rho\le1/10$, entonces
$$
     (1-\rho)(\log\mathbb E Y)^-\le
          C\rho\log(1/\rho)+\lambda\omega+N^{-1}\log(1/b_0).
 \tag{962}
$$
En efecto, sea $z_k=X(kL)-ekL$, con $z_0=0$. Mantenemos desde cero el último centro múltiplo de $w$ hasta que diste más de $w$ de $z_k$ en un corte. Entonces lo sustituimos por el múltiplo más próximo a ésta. Entre cambios se debe gastar variación mayor que $w/2$, por lo que hay a lo sumo $2\rho N$ cambios. La suma de sus módulos en unidades de $w$ está acotada por $3\rho N$, sumando la variación total y los redondeos. Marcamos como excepcionales las a lo sumo $\rho N$ piezas con $D_k>w$. El número de códigos es a lo sumo
$$
             2^J\binom{N+J}J\sum_{i\le\rho N}\binom Ni
                \le \exp(C\rho\log(1/\rho)N),\qquad J=\lfloor3\rho N\rfloor,
$$
por composiciones con signos y la desigualdad binomial, que se obtiene ponderando la suma con $(\rho/(1-\rho))^i$.

En las piezas ordinarias se exige la franja de radio $2w$ en torno al centro del corte inicial. Por traslación entera cabe en la de $Z_*$ ya que $w\to\infty$. En las excepcionales sólo se exige una ventana de destino de radio $w$ alrededor del centro del corte siguiente y se usa (961). Los máximos son independientes a código fijo. Para $\mathbb E Y<1$, Markov exponencial y la unión sobre los códigos dan
$$
             b_0\le e^{C\rho\log(1/\rho)N+\lambda\omega N}
                               (\mathbb E Y)^{(1-\rho)N}
$$
con la constante de (961) absorbida. Esto prueba (962).

Por (958), con $m,\delta$ fijos, podemos tomar $\rho,\omega\to0$ y así $\mathbb E Y\ge1-o(1)$. Para dos copias independientes
$$
 \mathbb E|Y-\mathbb E Y|
      \le\mathbb E|Y_1-Y_2|=2(\mathbb E\max(Y_1,Y_2)-\mathbb E Y).
$$
Con (961) y (957) se obtiene $\mathbb E|Y-1|\le C(\lambda^2+\lambda\delta^\gamma)+o(1)$. Para $\tau=1/100$, fijando $\lambda=\delta^\gamma$ con $\delta$ suficientemente pequeño, por $1-e^{-\lambda\tau}\ge\lambda\tau/2$ queda
$$
             \mathbb P\{Z_*<-\tau Q\}\le C_\tau\delta^\gamma+o(1)=:p_t .
 \tag{963}
$$
Las constantes fuera del error son independientes de $\delta$ y $m$.

## 4. El camino de reserva

Para el $n$ de (957) intercalamos tres intervalos de duración $l$ con dos tramos de duraciones
$$
                  L_\pm=(t-3l)/2\ \pm\ (n-dt)/(2a).
$$
Están en $[t/10,t-l]$ para $t$ grande por $|n-dt|\le at/2+2$ y $at\to\infty$. La línea de referencia parte de cero con velocidades sucesivas $d,e_+,d,e_-,d$ y termina en $n$. En los dos tramos largos colocamos las $m$ franjas de §2 a partir de esa línea. Si en ambos grupos hay éxito a nivel $-\tau Q$, se eligen las dos listas antes de consultar los tres conectores. En éstos el desplazamiento difiere de $dl$ en a lo sumo $2(4w+(m-1)\lceil10w\rceil)\le al/2+2$ para $t$ grande. Cada defecto medio condicionado en los grupos es $\le F(l)$ y cada fallo de acceso cuesta $\le C t e^{-cl}$ en la media final por el techo determinista de $D(t,n)$. La contribución en el éxito conjunto queda acotada por $2\tau Q+3 F(l)+o(1)$.

Fijamos $K=\lceil C_2m/\delta\rceil$, $C_2$ grande según $C_0$. En la intersección temporal de un tramo de reserva y un grupo, la diferencia de velocidades entre sus centros es de módulo $a$. Por
$$
                 (2C_0+1)a t/K<2 w
$$
cada recinto de reserva toca como máximo una de las franjas de ese grupo. Los índices posiblemente tocados se determinan sin mirar las marcas. Así el defecto restringido de cada tramo es conjuntamente independiente de por lo menos $m-1$ ensayos de un grupo dado. Si falla el grupo, acotamos el indicador de ese evento sólo por los fallos de esos ensayos. Sumamos sobre los dos grupos y usamos la concatenación de todos los tramos de reserva. Las faltas de acceso restringido se pagan por separado con la cota determinista $C t$. Por (959) resulta
$$
             \mathbb E D(t,n)\le
                    2\tau Q+3F(l)+2K F(t/K)p_t^{m-1}+o(1).
$$
En efecto en acceso los premios son no negativos y el defecto de la suma es a lo sumo la suma de los defectos. Es esencial el producto de un defecto por los fallos de las otras franjas. La probabilidad de fallo sola con un coste $O(t)$ no serviría con $m$ fijo.

Comparando con (957), al pasar al límite se obtiene
$$
       1/3\le2\tau+12\delta^\gamma+
                      2(C_2m/\delta+1)(C_\tau\delta^\gamma)^{m-1}.
$$
Se fija $m$ con $\gamma(m-1)>1$ y luego $\delta$ suficientemente pequeño. Es imposible y prueba la proposición.

## 5. Una prueba finita para los dos extremos de una faceta

Supongamos, para esta aplicación, que $[d-a,d+a]$ con $a>0$ es todo el intervalo de velocidades de apoyo de un precio $p$. Son ahora constantes y $|d|<1$, así que hay equilibrio por 007. La reserva de (959) queda asegurada con $C_0=100/a$. Para $K\ge2$ el desplazamiento en cada tramo dista de $ds$ a lo sumo $as/2+2/K+1\le as/2+2$, por lo que hay margen en acceso para $s$ grande. El cono desde la salida queda en el recinto salvo error exponencial en $s$ por 001 §1, pagado con un defecto determinista $\le C(1+s)$.

Para (958) tomamos $N=\lceil t^3\rceil$, $T=NL$, $e=e_\sigma$, $\sigma=\pm1$. Sobre $[0,T]$, desde cero al entero más próximo a $eT$, salvo error $o(1)$ existe una ruta con $Z\ge-C\sqrt{T\log T}$ si $|e|<1$ por (10). Si $|e|=1$ usamos en cambio el destino más próximo a $e(T-C_3\sqrt{T\log T})$, con $C_3$ grande. Por (11) con parámetro de cola $\log T$ y $C_3$ mayor que el coeficiente de la erosión, la velocidad en el tiempo erosionado pertenece al intervalo de apoyo a $p$ para $t$ grande. Luego se obtiene de nuevo $Z\ge-C\sqrt{T\log T}$. En ambos casos la pérdida es $o(N)$.

A lo largo de cualquier lista desde cero en esa duración todos los sitios están en $[-10T,10T]$ con fallo exponencial. Para $|e|<1$ sea $\kappa=t^{-1/8}$ y
$$
 \alpha=\big(v(p+\sigma\kappa)-v(p)\big)/\kappa-\sigma e=o(1)
$$
por la derivada unilateral de $v$. En cada losa de largo $L$, a los precios $p$ y $p+\sigma\kappa$, todo prefijo y todo sufijo de una ruta así tiene premio a ese precio descontando su velocidad a lo sumo $A=C\sqrt{t\log t}$, salvo fallo total $o(1)$. En efecto, se redondea el corte a una malla de paso uno de la losa incluyendo sus bordes, extendiendo por espera a coste acotado. Para los intervalos fijos basta el techo afín en cada destino, por (9) y una unión polinómica, usando 001 §1 para duraciones menores que uno.

Escribamos $y_k(u)=\sigma(X(kL+u)-X(kL)-eu)$, $z_k=y_k(L)$ y $Z_k$ el premio corregido a $p$ de esa losa. Usando el precio auxiliar en prefijo o sufijo, y $p$ en el resto,
$$
 \kappa\max(y_k(u),z_k-y_k(u))\le2A+\kappa\alpha L-Z_k .
 \tag{964}
$$
El máximo tomado también en $u$ es al menos $\max(0,z_k)$ y su doble menos $z_k$ domina $D_k$. Como $|\sum_k z_k|\le1$, $A/\kappa=o(t)$ y la pérdida total es $o(N)$, se tiene (958).

Para $|e|=1$, $\sigma=e$, se obtiene la mejora
$$
                   \sum_k D_k\le C N\sqrt{t\log t}.
 \tag{965}
$$
En efecto en todos los tiempos de malla de las losas y desde cualquier posición pertinente, cada alcance directo o retrospectivo en el sentido elegido se acota por la duración más $C\sqrt{t\log t}$, por las colas de Poisson y unión polinómica, ampliando la duración a la malla siguiente si es necesario. La exploración directa desde el primer sitio de la pieza da $y_k(u)\le C\sqrt{t\log t}$ y la inversa desde su último sitio da $z_k-y_k(u)\le C\sqrt{t\log t}$. Sumamos como en (964) usando ahora $|\sum_k z_k|=O(\sqrt{T\log T})$. Se prueba (965) y por tanto (958).

En consecuencia, para cada $\gamma>0$, se tiene $F(t)\le C_\gamma(1+t)^\gamma$ bajo la hipótesis de faceta. Si fallara, elegiríamos pares $t,n$ en la banda con $t\ge1$ y $\mathbb E D(t,n)/t^\gamma$ al menos la mitad del supremo hasta horizontes crecientes, de modo que esos cocientes tendieran a infinito. Se cumple $t\to\infty$ y para $1\le s\le t$
$$
        F(s)\le C+2(s/t)^\gamma\mathbb E D(t,n),
$$
usando el coste acotado a duraciones menores que uno. Se obtiene (957) y la contradicción.

## 6. Incompatibilidad con una faceta terminal

Si $e=1$ pertenece al intervalo de apoyo, tomemos $L=l=t/2$, $w=K_1\sqrt{t\log t}$ con $K_1$ fijo grande. Con una sola franja sigue valiendo (961) porque $4w\le al/2$ en tiempos grandes. Eligiendo $0<2\lambda\le\min(1/4,\lambda_0)$ tenemos $\mathbb E Y^2\le C$. Por §5 y (965), en (962) podemos tomar $\omega=o(1)$, $\rho=C/K_1$ y $b_0=1/2$. Por tanto $\mathbb E Y\ge1/2$ eligiendo $K_1$ grande. Cauchy aplicado sobre $Y\ge1/4$ da
$$
                    \mathbb P(Z_*\ge-C_4Q)\ge c_4>0 .
$$
Dentro de la franja añadimos una intensidad de marcas $(Lw)^{-1/2}$. El segundo momento de la densidad de la nueva ley está acotado por el volumen $\le(8w+2)L$ multiplicado en el exponente por $1/(Lw)$. Una ruta de la ley original elegida antes del agregado gana por permanencias adicionales una Poisson de media $\sqrt{L/w}$ sin alterar sus desplazamientos. Por Cauchy, como en (52), bajo la ley original
$$
           \mathbb P\{Z_*\ge-C_4 Q+\tfrac12\sqrt{L/w}\}\ge c_5>0 .
$$
Por $\mathbb E Y^2\le C$ es preciso $Q\ge c\sqrt{L/w}\ge c'(t/\log t)^{1/4}$. Esto contradice §5 con $\gamma<1/4$. La reflexión trata el otro extremo. Queda así una vía adicional a (931) con una unión finita de techos afines a tres precios a lo sumo y sin momentos de orden alto en el precio terminal.
