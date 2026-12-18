# 047 · Incrementos temporales en toda la escala del núcleo

14 de diciembre de 2026, versión 1. BD bilateral lateral en la recta, tasa uno, una semilla y tiempos deterministas bajo la ley ordinaria. Se usan 001 v2 §§1–2, 002 v2 §1, 007 v2, 010 v2 §2, 025 v2, 030–032 v1, 033 v2 §§1–4, 037 v1, 038 v1 §1 y 043 v1 §4. Desarrollamos la propuesta de módulo temporal de la adenda C de la revisión de 043. Para alcanzar tiempos de orden $T$ sin cota inferior de contacto, separamos el precio que garantiza el cruce y el que estima el pago del intervalo corto.

## 1. Escalas y dirección

Como en 037 §5 se trabaja a pendiente $r$ en un compacto interior con (168) en un compacto ampliado con margen, incluidas las reflexiones. Sea $c\in\partial v(r)$. Supongamos para $0<\alpha\le1$ y $C_0\ge1$ que
$$
    \mu([r-h,r+h])\le C_0 h^\alpha\quad(h>0),\qquad \mu=v'' .
 \tag{282}
$$
En particular basta (176) con ese exponente. En Lebesgue casi toda pendiente interior se tiene esto con $\alpha=1$ por (179) y también el control espacial (168) en un entorno por (141), pues se puede quitar el cero. Usamos constantes uniformes dados los compactos, los controles de (168), $\alpha,C_0$. Ponemos, para $s\ge1$,
$$
 \begin{aligned}
       h_s&=\left(\frac{\ell(s)^3}{C_0 s}\right)^{1/(2+\alpha)},
       &\mathsf b_s&=\ell(s)^3/h_s=C_0 s h_s^{1+\alpha},\\
       \theta&=\frac1{2+\alpha},
       &\beta&=\frac1{2(1+\alpha)},\qquad \ell(s)=\log(2+s).
 \end{aligned}
$$
Reservamos la letra recta $\mathsf b_s$ para la escala de altura. A $T$ grande son válidos (188)–(189) con $M=C_0 h_T^{\alpha-1}$. Usamos las dos longitudes del subnivel del error de la tangente a altura $\mathsf b_T/T$, y la mayor $\delta_T$ de ellas, como en 033. Abreviamos
$$
     h=h_T,\qquad B=\mathsf b_T,\qquad
     \delta=\delta_T,\qquad D=\delta/h\ge1,\qquad Q=B/\delta .
$$
Así $\sqrt Q\,\ell(T)^{3/2}=B/\sqrt D$. Para $s\in[T/3,2T]$ los correspondientes $h_s,\mathsf b_s,\delta_s,Q_s$ son comparables con los de $T$. Para las raíces basta la comparabilidad de los niveles y la convexidad de los errores en cada semieje. Por (189) se tiene $\delta\le CT^{-1/6}\ell(T)^2$ y $Q\ge T^{1/3}$.

Sea $K_t(x,y)$ el premio de $x$ a $y$ de duración $t$ en sentido directo o traspuesto. En sentido traspuesto, el comienzo de la exploración es el final de la losa original y se recorre hacia atrás, con cada actualización traspuesta. Usamos un solo ambiente y el mismo inicio de la exploración para todas las duraciones. Definimos $(p,c_0)=(r,c)$ o $(-r,-c)$ respectivamente, y $K^+=\max(0,K)$ sólo al leer. Para $T/2\le w=t-u\le t\le3T/2$, $|y-x-c_0t|\le\epsilon Q$ y $|k-c_0u|\le2$ con $k$ entero, afirmamos que para algún $\epsilon>0$ uniforme y todo $m\ge1$,
$$
 \begin{aligned}
 Y&=K_t^+(x,y)-K_w^+(x,y-k)-\big(u v(p)-p k\big),\\
 \|Y\|_m&\le C_m B\left(\frac{1+u}{T}\right)^\beta .
 \end{aligned}
 \tag{283}
$$
Si $D$ está acotado se admite $\theta$ en lugar de $\beta$ con constante según esa cota. En este caso se obtiene incluso $\|Y\|_m\le C_m\mathsf b_{1+u}$. Por ejemplo un piso $b_0 |s|^{1+\alpha}$ a ambos lados de la tangente para $|s|$ pequeño implica $D\le C$. La diferencia de posiciones $k$ acompaña el movimiento de la característica.

## 2. Selección de las pendientes

Fijemos $1\le A\le T^{1/100}$. Para uno de los signos $\sigma\in\{-1,1\}$ escribamos
$$
             \rho(l)=v(p+\sigma l)-v(p)-\sigma l c_0
                           \qquad(l\ge0).
$$
Por paridad tiene las mismas dos escalas que en §1 al considerar los dos signos. La función es convexa y estrictamente creciente cerca de cero por 033 §1. Para
$$
       b_j=2^j A,\qquad \rho(\lambda_j)=b_j B/T,\qquad
                         s_j=A^2 h/b_j
$$
tomamos el primer $j\ge0$ con $\lambda_{j+1}-\lambda_j\ge s_j$. Entonces, poniendo $b=b_j$, elegimos
$$
                    \lambda=\lambda_j+s_j/2,\qquad
               q=p+\sigma\lambda,\qquad H=s_j/(8 A).
$$
Estas elecciones satisfacen
$$
 \begin{aligned}
      h\le\lambda_0\le A\delta,\qquad
          &\lambda_0\le\lambda\le\lambda_0+2 A h,\qquad
                 A\le b\le C A^2 D^{\alpha/2},\\
      b B/T\le\rho(\lambda)\le2 b B/T,\qquad
          &\ell(T)^3/H+T H\mu([q-H,q+H])\le C b B/A .
 \end{aligned}
 \tag{284}
$$

En efecto $\rho(h)\le B/T$ por (282), y $\rho(A\delta)\ge A B/T$ por convexidad. Si todos los pasos fallaran, las raíces se quedarían en $[\lambda_0,\lambda_0+2Ah]$ ya que $\sum s_j=2Ah$, imposible por el crecimiento de los niveles. Para justificar cada paso se puede definir la raíz globalmente. La convexidad después de un intervalo de crecimiento estricto obliga a crecer al menos linealmente en el resto del semieje. La raíz obtenida al duplicar un nivel es a lo sumo el doble de la anterior. Todas las distancias necesarias hasta el primer éxito son $\le6A\delta$, dentro del margen para $T$ grande. Si el índice elegido es positivo, el fallo anterior y (282) dan
$$
          b_{j-1} B/T
           \le C C_0(A\delta)^\alpha s_{j-1}.
$$
Como $B/T=C_0 h^{1+\alpha}$ resulta $b^2\le C A^{2+\alpha}D^\alpha$, suficiente también cuando $j=0$. En $\lambda\pm H$ las dos derivadas laterales de $\rho$ están entre cero y $C b B/(T s_j)$ por la secante hasta $\lambda_{j+1}$, incluso si hay átomos en el intervalo. Esto acota la masa indicada, toda derivada de $v$ en ese intervalo dista de $c_0$ a lo sumo $C b B/(T s_j)$ y $\ell(T)^3/H=8 b B/A$. Se prueba (284).

## 3. Forzar la posición de partida

Usamos un equilibrio de pendiente $q$ independiente de la losa y las mismas marcas que el núcleo. En sentido directo escribimos $P^q$ para el perfil de equilibrio evolucionado. En el traspuesto comenzamos con $\mathcal B f$ donde $f$ tiene gradientes de equilibrio a pendiente $q$, de modo que $P^q(s)=\mathcal B f(s)$ por (220), ahora con evolución ordinaria de $f$ en el orden temporal de la exploración. Sea $y'=y-k$. Salvo fallo $\le C_m A^{-m}$, todos los orígenes $i$ de los óptimos para $P^q_{y'}(w)$ satisfacen
$$
                             \sigma(i-x)<0 .
 \tag{285}
$$
Demostraremos la afirmación incluso cuando $w,t\in[T/3,2T]$ y $|k-c_0u|\le3$, eligiendo $\epsilon$ suficientemente pequeña una vez.

Primero trabajamos en sentido directo, admitiendo además cambios acotados, hasta dos unidades, en $y'$ y en $x$. Denotemos las coordenadas por $y'',x'$ y pongamos $n=y''-x'$. Se tiene $|n-c_0 w|\le 2\epsilon Q$ a $T$ grande. Por (182) en $q$ con paso $H$ de (284) y velocidad $c_q\in\partial v(q)$ se controla el tránsito estacionario en toda norma fija por $C_m b B/A$. En efecto $H\ge4/T$ a $T$ grande, pues $H=A h/(8b)$, $b\le C A^2D^{\alpha/2}$, $D\le1/h$ y $h^{1+\alpha/2}\ge c T^{-1/2}$. El cambio de referencia desde $y''-\lfloor c_q w\rfloor$ a $x'$ cuesta en esa norma a lo sumo
$$
       C_m\sqrt{1+Q+T|c_q-c_0|}\,\ell(T)^{3/2}
                     \le C_m(B+bB/A)\le C'_m bB/A
$$
por (168), la cota de derivada de §2 y $s_j=A^2h/b$. Así el premio desde el equilibrio, descontado el valor inicial en $x'$, difiere de $wv(q)-qn$ en ese orden.

Para un origen con $\sigma(i-x')\ge0$ se acota en cambio su precio, con el mismo descuento, por
$$
 W_w(p;y'')-p n+
      \sup_{l\ge0}\big(
       |f_{x'+\sigma l}-f_{x'}+\sigma ql|-\lambda l\big)
$$
donde se usan alturas iniciales del equilibrio. Por (182) en $p$ con paso $h$ y por (193), el error en toda norma fija respecto de $wv(p)-pn$ es $\le C_m B$, pues $\lambda\ge h$. La diferencia de centros vale
$$
    w\rho(\lambda)-\sigma\lambda(n-c_0 w)\ge bB/4
$$
para $\epsilon$ suficientemente pequeña. En efecto $\lambda\le A\delta+2Ah\le3 b\delta$. Aplicando Markov en las dos cotas de momentos se obtiene (285). En sentido traspuesto aplicamos la prueba ordinaria a los tres destinos $y'+l$, $|l|\le1$, y a $x'=x-\sigma$. Por 038 §1 todo óptimo traspuesto utiliza un origen a distancia a lo sumo uno de uno de esos orígenes de la evolución ordinaria. Así se mantiene el signo estricto.

En consecuencia, para un óptimo de $K_t(x,y)$ que pasa por $i$ a duración $w$, en acceso de los dos tramos largos y en el éxito de los dos comparadores,
$$
 \begin{aligned}
 K_w(x,i)-K_w(x,y')&\le P^q_i(w)-P^q_{y'}(w),\\
 K_t(x,y)-K_w(x,y')&\le P^q_y(t)-P^q_{y'}(w),
 \end{aligned}
 \tag{286}
$$
usando $\sigma=1$ si $i\le y'$ y $\sigma=-1$ en el caso restante. La primera es el intercambio de caminos de (216) o la misma operación en el sentido traspuesto, la segunda se sigue prolongando por el sufijo del óptimo. Se pueden realizar ambos ensayos a la vez. En las cotas se usarán siempre las normas antes de elegir el signo.

## 4. Cota superior por dos procedimientos

Tomemos $u\ge u_0$ con $u_0$ fijo suficientemente grande, $u\le T$ y $l=T/u\ge1$. En las duraciones ampliadas de §3 sólo necesitaremos este rango de $u$. Vamos a acotar $Y^+$ salvo fallos de probabilidad $\le C_m A^{-m}$ para cada $m$ por la suma de una cantidad fija de variables de norma $m$ a lo sumo
$$
                            C_m A^4 B l^{-\beta}.
 \tag{287}
$$
El fallo de acceso de los dos tramos largos es exponencialmente pequeño en $T$ por sus direcciones y (10).

**Primer procedimiento.** Para $D\le l^{1/(1+\alpha)}$ usamos la segunda línea de (286). En la duración $u$ se aplica (182) en $q$ con paso
$$
               h'=\min(h_u,h\sqrt{l/D^\alpha}) .
$$
El segundo paso del mínimo es $\ell(T)^{3/2}/\sqrt{C_0 u\delta^\alpha}$, luego $h'\ge4/u$ tomando $u_0$ grande. Se sigue dentro del margen ampliado. Por (282) y $\lambda\le3A\delta$, la masa del intervalo es $\le C C_0(A^\alpha\delta^\alpha+(h')^\alpha)$. Así el coste del tránsito con referencia de velocidad $c_q$ es en norma $m$ a lo sumo
$$
   C_m(\ell(u)^3/h'+u h' \mu([q-h',q+h']))
                \le C'_m A\big(\mathsf b_u+B\sqrt{D^\alpha/l}\big).
$$
Pasar de la referencia de velocidad $c_q$ a $y'$ cuesta a lo sumo $C_m\sqrt{1+u C_0 (3 A\delta)^\alpha}\,\ell(u)^{3/2}$ por (168) y (282), cubierto por la misma cota. En el traspuesto se pagan además las dos actividades para pasar de $f$ a $\mathcal B f$, de normas acotadas por 007 y 010. Todos los comparadores tienen la entrada estacionaria adecuada a duración $w$, independiente de la continuación. El cambio de centro es a lo sumo
$$
        u\rho(\lambda)+3\lambda
                   \le C A^2(1+B D^{\alpha/2}/l).
$$
Por tanto basta el coste de (287), pues $\mathsf b_u\le B l^{-\theta}$ y $\sqrt{D^\alpha/l}\le l^{-\beta}$ en este rango. Si $D$ es acotado, el mismo procedimiento sin la restricción de rango cuesta $C_m A^2\mathsf b_u$ en toda duración. En efecto
$$
     \frac{B l^{-1/2}}{\mathsf b_u}
           \le C l^{\theta-1/2}(1+\log l)^{3(1-\theta)}
$$
es acotado por $\theta<1/2$.

**Segundo procedimiento.** Para $D>l^{1/(1+\alpha)}$ se usa la primera línea de (286). Por 037 §4 para la pareja de duración $t$, salvo fallo $\le C_m A^{-m}$, todo óptimo accesible pasa por un $i$ con $|i-y'|\le C A Q$. Vale en ambos sentidos pues invertir el camino sólo cambia el extremo que centra la franja y el coste del desajuste $|y-x-c_0t|$ es $\le\epsilon Q$. La pareja original cabe en la caja correspondiente de (214) por §1 y la elección de $\epsilon$. En ese radio, por (168), el máximo de
$$
              |P^q_i(w)-P^q_{y'}(w)+q(i-y')|
$$
tiene norma $m$ a lo sumo $C_m\sqrt{A Q}\,\ell(T)^{3/2}=C_m\sqrt A\,B/\sqrt D$. Para el traspuesto se pueden tomar las oscilaciones del perfil antes de aplicar $\mathcal B$ en un intervalo ampliado una unidad, más una constante. Basta comparar los máximos con los mismos tres desplazamientos en los dos sitios.

Para el sufijo ahora se cambia el precio. Tomemos $H'=h\sqrt D$. Si $\lambda_0<4H'$, pongamos $z=p$. En el otro caso pongamos $z=p+\sigma(\lambda_0-2H')$. En ambos
$$
                        |q-z|\le 2 A h+4H' .
$$
El premio afín a precio $z$ y duración $u$ hasta $y$ en el sufijo, con compensación por $z y$ como en 002, tiene error respecto de $u v(z)$ en norma $m$ a lo sumo
$$
                  C_m\big(\mathsf b_u+B/\sqrt D+A B/l\big).
 \tag{288}
$$
En efecto si $z=p$ se usa (182) con paso $h_u$. Si $z\ne p$, en el intervalo de radio $H'$ alrededor de $z$ el error de tangencia está entre cero y $A B/T$ y la distancia al extremo de subnivel es al menos $H'$. Por convexidad la masa es $\le C A B/(T H')$. Usamos (182) con paso $H'$. Se tiene $H'\to0$ y $uH'\ge4$ para $T$ grande. Para comprobar esto último, $l<D^{1+\alpha}$ implica
$$
           uH'>T h D^{-1/2-\alpha}
               \ge T h^{3/2+\alpha}\longrightarrow\infty
$$
pues $D\le1/h$. En el sentido traspuesto se obtiene la misma estimación para el premio afín mediante (220), porque $\mathcal B$ aplicada a la recta de pendiente $z$ suma la constante $\max(1,|z|)$. Sólo se necesitan los tres premios afines ordinarios en los sitios vecinos y el propio, con errores adicionales acotados.

Al sumar el precio del sufijo al de la primera línea de (286) y quitar $u v(p)-p k$, además de la oscilación y del error de (288) se paga a lo sumo
$$
       u\big(v(z)-v(p)-c_0(z-p)\big)+3|z-p|+
                 C A Q |q-z|
        \le C'\big(1+A B/l+A^2 B/\sqrt D\big).
$$
El factor $Q$ es esencial al sustituir el precio en el desplazamiento $i-y'$. Queda (287) porque $D^{-1/2}<l^{-\beta}$.

Para integrar, en cada $A$ tomamos momentos arbitrariamente altos en (287). Salvo probabilidad $\le C_m A^{-m}$ para todo $m$, se obtiene $Y^+\le C A^5 B l^{-\beta}$, y con $D$ acotado se puede usar $C A^5\mathsf b_u$ por el primer procedimiento. Se integran las colas hasta $A=T^{1/100}$ a orden suficientemente alto. Sobre el fallo en dicho extremo se usa Cauchy con la norma cruda $\le C_m T$ del cono y el mismo fallo de orden arbitrario. Las dos escalas son al menos una constante. Esto demuestra la parte positiva de (283).

## 5. Cota inferior y duraciones cortas

Para $u\ge u_0$ se concatena el tramo de duración $w$ hasta $y'$ con el de duración $u$ hasta $y$. En el acceso de ambos, $Y^-$ se acota por el módulo del error del segundo respecto de $u v(p)-pk$, de norma $\le C_m\mathsf b_u$ por (190), también al invertir el desplazamiento en la orientación traspuesta. Se amplía $u_0$ para cubrir el error de tres del redondeo. El fallo largo se paga con la norma cruda y su probabilidad exponencial en $T$. El fallo corto tiene probabilidad $\le C e^{-b' u}$. Si $u>\epsilon Q$ basta de nuevo la norma cruda, por $Q\ge T^{1/3}$. Para $u\le\epsilon Q$ se usa la espera en $y$ con las posiciones fijas en el sentido de exploración, dando
$$
              Y^-\le C(1+u)
                     +|K_w^+(x,y')-K_w^+(x,y)|.
$$
En este caso ambas parejas pertenecen a una misma caja de (214) en la orientación original a tiempo $w$, tomando $\epsilon$ pequeña. El lado derecho tiene norma $2m$ a lo sumo $C_m(1+u)$ por la primera desigualdad de (214) y $|k|\le u+3$. Cauchy absorbe el error de acceso uniformemente. Así se controla también la parte negativa en norma $m$ por $C_m\mathsf b_u$.

Si $0\le u<u_0$, restamos a cada una de las dos lecturas la misma lectura a duración $w-u_0$ y sitio $y'-\lfloor c_0 u_0\rfloor$. Se aplican las estimaciones anteriores con duraciones recortadas $u+u_0$ y $u_0$, admitidas en los márgenes de §3 para $T$ grande y con error de redondeo a lo sumo tres. Los centros al restar dejan exactamente el indicado. La anchura de la condición de §1 puede reducirse por un factor fijo para admitir los cambios acotados. Con esto se completa (283), incluido $u=0$. En particular para casi toda pendiente interior se obtiene exponente $1/4$ en el incremento a escala de altura $T^{1/3}\ell(T)^2$ y tiempo $T$, sin postular cota inferior cuadrática.
