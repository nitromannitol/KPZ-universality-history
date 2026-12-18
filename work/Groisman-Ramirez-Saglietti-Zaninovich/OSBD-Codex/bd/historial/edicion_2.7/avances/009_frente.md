# 009 · La forma no es constante

14 de diciembre de 2026, versión 2. Regla lateral en la recta y relojes de tasa uno, con caminos, plano e inaccesibilidad de 001 v2 §1. La dirección es el desplazamiento dividido por el tiempo. Usamos 002 v2 §§1–4 y 006 v2 §§2–3. Los §§1–3 de esta prueba simplifican al primer momento la recursión sugerida en la adenda A de la revisión de 006 v1. En §§4–5 se emplean ventanas con un déficit conjunto y una comparación de probabilidades de eventos raros, cuestiones planteadas también en el eje en las notas 111 §3 y 237 §1 (copias del 14 de diciembre). Las estimaciones aquí se demuestran con los relojes físicos, aun en los retornos.

**Teorema.** En el modelo clásico se tiene $g(1)<g(0)$. Por consiguiente $0\le c_*<1$ con $c_*=\max\{c\in[0,1]:g(c)=g(0)\}$ de 008 v1 §3. En cada tira, $u$ se mide desde el comienzo de su losa. En toda la prueba suponemos lo contrario. Por paridad, concavidad y continuidad en los extremos esto equivale a $g(c)=j=v(0)$ en $[-1,1]$.

## 1. El máximo en una tira está cerca del centro en sentido exponencial

Definimos el costo de conectar en el interior
$$
 b_-(t)=\sup_{|n|\le t/2,\ n\in\mathbb Z}\mathbb E(jt-H^+_{0,t}(0,n))^+ .
$$
Para $t$ suficientemente grande tomemos
$$
 a=\exp(\sqrt{\log t}),\quad w=t/a,\quad d=200w,\quad
 F=A\sqrt{t\log t},\quad \mu=K\sqrt{\log t/t},\quad
 \psi=a(\log t)^{3/2}/\sqrt t .
$$
Elegiremos $K,A$ grandes absolutos. Sean $\ell\in[t/5,t]$, $e=\pm1$ y $z$ real. Sea $W$ el premio máximo con ambos extremos libres en la tira $|X(u)-eu-z|\le4w$ de duración $\ell$, con valor $-\infty$ si falta un camino. La restricción concierne a todo el camino. El máximo y una elección de camino son medibles porque sólo intervienen finitos sitios y listas en la caja a duración fija. Con $\lambda=1/10$,
$$
                 M=\mathbb E e^{\lambda(W-j\ell)/F}\ge1-C\psi .
 \tag{46}
$$

En efecto, la demostración de (34) vale a $t,\ell$ fijos y $N\to\infty$, con $L=\ell$ y esta $\mu$. La única comparación de tamaños para controlar los supremos del desvío es $c\mu^2\ell>\log(C(1+\ell))$ con margen, cierta si $K$ es grande. La dirección $e(1-\mu/10)$ es interior a $t$ fijo. Elegimos la pérdida media $\omega=\psi F/\ell$. En (34) se obtiene con probabilidad tendiente a uno una ruta con premio total $\ge Nj\ell-N\psi F$ y desvío acumulado a lo sumo $\mu N\ell$.

Aplicamos la elección de centros de 006 v2 §3 con este $w$. Las listas y conjuntos excepcionales tienen tasa logarítmica por losa a lo sumo $C r\log(1/r)\le C'\psi$, donde $r=\mu\ell/w$. Para una lista fija y sus $\le rN$ excepciones, tomamos en las losas ordinarias los máximos $W_k$ de tiras de radio $2w$ y en las otras sólo restringimos el destino a distancia $w$ del siguiente centro prescrito en el corte. Para cada losa ordinaria el momento exponencial a parámetro $\lambda/F$ tras restar $j\ell$ está acotado por $M$ por inclusión tras traslación entera. En las excepcionales está acotado por una constante $C_0\ge1$. En efecto, tanto para esos máximos como para $W$, por el plano en cada destino y 002 v2 (9),
$$
        \mathbb P(W_k-j\ell>uF)\le Ct\,e^{-cA^2 u\log t},\qquad u\ge1,
$$
para $t$ grande a $A$ fijo. Se usa que $F^2/t=A^2\log t$ y que $F\ge A^2\log t$. Esta cota también controla el costo de truncar el momento por arriba.

Si $M<1$, por independencia entre losas para cada lista y cada conjunto fijos, la probabilidad de $\sum_k(W_k-j\ell)\ge-N\psi F$ es a lo sumo $e^{\lambda N\psi}M^{(1-r)N}C_0^{rN}$. Por la unión anterior y (34), $M>0$ y $0\le C\psi+(1-r)\log M+r\log C_0$. Como $r\le C\psi$, se sigue (46). El caso $M\ge1$ es inmediato. Todo es uniforme en $e,z,\ell$, sin exigir que el límite en $N$ lo sea.

## 2. Dos tiras y una recursión

Recortemos $X=\max(-1,\min(1,(W-j\ell)/F))$. Al tomar $A$ grande, la pérdida en el momento por el recorte superior es $\le t^{-10}$, por integración de la cola anterior. El recorte inferior lo aumenta. Por tanto $\mathbb E e^{\lambda X}\ge1-C\psi$.

Se consideran dos tiras de radio $4w$ en la misma losa, con centros $z$ y $z+\lceil10w\rceil$. Sus premios producen variables independientes idénticas $X,X'$, pues los conjuntos de marcas consultados son disjuntos. Escogemos el mejor premio sin recortar y conectamos su extremo al entero $y$ más cercano a $z+e\ell$ en una losa nueva de duración $d$. Si ambas tiras carecen de camino usamos un conector ficticio de $y$ a $y$ en esa misma losa. El desplazamiento tiene módulo menor que $d/2$. Dadas las tiras, el déficit del conector $\Delta=(jd-H_{\rm con}^+)^+$ tiene media a lo sumo $b_-(d)$ y la falta de acceso tiene probabilidad exponencialmente pequeña en $d$, por (10).

En el mismo ambiente, la lectura plana $Y=(h_y(\ell+d)-j(\ell+d))/F$ cumple $\mathbb E Y\le0$ y $\mathbb P(Y<-1)\le t^{-10}$ por (9), aumentando $A$ si hace falta. Cuando $Y\ge-1$ y hay conexión se tiene $\max(X,X')\le Y+\Delta/F$ por concatenación o por la cota inferior de $Y$ si el máximo recortado es $-1$. En el resto basta $Y\ge-j(\ell+d)/F$ y $\max(X,X')\le1$. Luego
$$
             \mathbb E\max(X,X')\le b_-(d)/F+Ct^{-8}=:q .
$$
Si $s=\mathbb E X$ y $D=\mathbb E|X|$, Jensen y la identidad del máximo dan
$$
 D\le |s|+\mathbb E|X-X'|\le 2q+3s^-.
$$
Por Taylor para $|X|\le1$, $s^-\le C\psi+(\lambda e^\lambda/2)D$. El coeficiente $3\lambda e^\lambda/2$ es menor que uno, por lo que
$$
                    FD\le C(F\psi+b_-(d)+1).
 \tag{47}
$$

Fijemos ahora $|n|\le t/2$ entero y en una ventana de duración $t$ tomemos tres conectores de duración $d$ alternados con tiras positiva y negativa de duraciones
$$
              \ell_\pm=(t-3d\pm n)/2\in[t/5,t].
$$
Los centros iniciales de las dos tiras de radio $4w$ son cero y $\ell_+$. Se eligen ambos máximos previamente a consultar los conectores, que unen cero a la primera, ésta a la segunda y la segunda a $n$. Los desplazamientos son de módulo menor que $d/2$, usando extremos enteros redondeados de las líneas centrales si no hay elección. Salvo probabilidad a lo sumo $Ct^{-10}$, los tres conectores tienen acceso y $H_{0,t}(0,n)\ge jt-F$ por (10). En ese evento
$$
 (jt-H^+_{0,t}(0,n))^+
          \le F(X_+^-+X_-^-)+\Delta_1+\Delta_2+\Delta_3 ,
$$
donde $X_+,X_-$ son los premios recortados normalizados de las dos tiras y $\Delta_i$ los déficits de los conectores. Si algún recorte inferior se activa, su costo $F$ ya cubre el déficit. En caso contrario se usa la concatenación. Fuera del evento basta acotar por $jt$. Tomando medias y usando (47),
$$
 b_-(t)\le C\big(e^{\sqrt{\log t}}(\log t)^2+
                       b_-(200t e^{-\sqrt{\log t}})\big).
$$
Para $t$ grande, $\sqrt{\log t}-\sqrt{\log d}\ge1/4$ y $d\le t/2$. Por inducción en bandas diádicas,
$$
                   b_-(t)\le C_1 e^{C_2\sqrt{\log t}},\qquad t\ge2.
 \tag{48}
$$
En efecto basta $C_2>2$ con $Ce^{-C_2/4}\le1/2$ y $C_1$ grande para el rango inicial y el término sin recursión.

## 3. Excesos positivos

Para todo $\gamma>0$ y $m>0$ fijos, (48) implica, a $t$ suficientemente grande,
$$
                       \mathbb P(B_t>jt+t^\gamma)\le t^{-m}.
 \tag{49}
$$
Sea $M_0=\lceil t^{m+2}\rceil$, $R=\lceil6\mathrm e(1+t)\rceil$. En el mismo ambiente tomemos $M_0$ lecturas planas en cajas disjuntas de radio $R$ centradas en $i(2R+1)$, $0\le i<M_0$. Son copias independientes de $B_t^R$. Conectamos sólo la mejor al origen en duración $s=10M_0R$, con desplazamiento menor que $s/2$. Para $u>0$,
$$
 \mathbb P(\max_i B_t^{R,i}>jt+u)
       \le Ce^{-cs}+\frac{2b_-(s)+2b_-(s+t)}{u}.
$$
En efecto, salvo falta de acceso o déficit superior a $u/2$ en el conector, el éxito fuerza $B_{s+t}>j(s+t)+u/2$. Además $\mathbb E(B_v-jv)^+\le\mathbb E(jv-B_v)^+\le b_-(v)$ por la cota de media plana y la comparación con la semilla vertical. A $u=t^\gamma$ el lado derecho tiende a cero por (48), pues $s$ es polinómico en $t$. Cuando es menor que $1/2$, independencia y 001 v2 §1 dan $\mathbb P(B_t>jt+u)\le(\log 2)/M_0+Ce^{-ct}$. Esto demuestra (49).

## 4. Un tramo seleccionado cerca del frente

Tomemos $t$ entero grande, $N=t^3$, $T=Nt$, $\mu=t^{-1/4}$ y $n$ el entero más próximo a $(1-\mu/10)T$. Con probabilidad tendiente a uno hay un camino de cero a $n$ de premio al menos $jT-N$ y
$$
        \sum_{k=0}^{N-1}\sup_{0\le u\le t}
          |X(kt+u)-X(kt)-u|\le\mu Nt .
 \tag{50}
$$
Para el premio se usa directamente (11) de 002 v2 §4, con su parámetro de cola igual a $\log T$. La erosión $C\sqrt{T\log T}$ es menor que $T-|n|$ y su costo $Cj\sqrt{T\log T}$ es menor que $N$. De este modo no se usaron constantes de un compacto que se aproxima al borde. Para (50) se aplica el cálculo de 006 v2 §2 con $L=t$. El fallo es a lo sumo $Ce^{-cT}+\exp\{N[\log(C(1+t))-c\mu^2 t]\}$, que tiende a cero también para este $N$.

Tomamos $\gamma=1/40$ y $w_0=t^{4/5}$. Salvo probabilidad que tiende a cero, todas las rutas desde cero hasta $T$ están en $[-DT,DT]$ por 001 v2, con $D$ grande absoluto. A la vez, toda subruta en una de las $N$ losas deterministas de duración $t$ con destino en esa caja tiene premio a lo sumo $jt+t^\gamma$, por (49) con $m=12$ aplicado por unión sobre los tiempos y destinos de lectura plana en la losa. En (50) hay a lo sumo $N\mu t/w_0=N t^{-1/20}$ índices cuyo supremo supera $w_0$. Si en todos los demás el premio fuese menor que $jt-2$, el premio total sería menor que $jT-2N(1-t^{-1/20})+Nt^{-1/20+\gamma}<jT-N$. Por tanto en alguna losa y con algún centro entero $|z|\le DT$ hay una trayectoria en la tira $|X(u)-u-z|\le w_0$ de premio al menos $jt-2$. La conclusión procede de un presupuesto global de pérdida.

Por la unión sobre a lo sumo $C NT$ pares deterministas de centro y losa, y por traslación, la probabilidad $p_t$ de tal trayectoria para una tira fija de centro cero en $[0,t]$ verifica
$$
                          p_t\ge c t^{-7}.
 \tag{51}
$$
Este paso conserva la ley ordinaria a centro fijo. No se condicionan los relojes de la tira alrededor de una trayectoria elegida para tratarlos luego como frescos.

## 5. Reponderación de una ventana y contradicción

En una región espacio-temporal determinista de volumen $V$ (tiempo por conteo) aumentemos la tasa de uno a $1+\delta$ por superposición independiente. La densidad respecto de la ley original es $L=e^{-\delta V}(1+\delta)^Q$, donde $Q$ es el conteo original en la región. Así $\mathbb E L^2=e^{\delta^2 V}$. Si hay un camino de premio al menos $b$ en la región a lo largo de una duración $t$, elegimos uno mediblemente antes del agregado. Las marcas nuevas en la columna que ocupa en cada instante tienen, condicionalmente, distribución de conteo Poisson de media $\delta t$. Salvo coincidencias de probabilidad cero se cobran todas como permanencias sin cambiar ningún salto. Si $p(b)$ es la probabilidad original de existencia del camino en la región, con las mismas restricciones de extremos y de posición, para todo $u\ge0$
$$
     p(b+u)\ \ge\
      e^{-\delta^2 V}\,p(b)^2
              \mathbb P(\operatorname{Pois}(\delta t)\ge u)^2 .
 \tag{52}
$$
En efecto, el producto de las dos probabilidades antes del cuadrado minora la probabilidad bajo la ley aumentada. Después se aplica Cauchy a la densidad. Este argumento usa que las restricciones dejan agregar permanencias y sólo exige una selección medible.

Apliquemos (52) en la tira de (51). Su volumen es a lo sumo $3tw_0$ y $\delta=(tw_0)^{-1/2}$ da $\delta t=t^{1/10}$. Por concentración elemental de Poisson, en la ley original el premio de la tira excede $jt+t^{1/40}$ con probabilidad al menos $c' t^{-14}$, tomando $u=\delta t/2$ y $b=jt-2$. Pero cada premio está dominado por la lectura plana en su destino y hay a lo sumo $3w_0$ destinos. Por (49) con $m=20$ la probabilidad es a lo sumo $3w_0 t^{-20}$. Es una contradicción para $t$ grande.

**Alcance.** Resulta la no constancia de la forma. La prueba no da un valor numérico de $c_*$ ni excluye por sí sola $0<c_*<1$. Las estimaciones (46)–(51) fueron obtenidas bajo la hipótesis refutada. En particular (48) y (49) no describen las fluctuaciones reales del modelo. La comparación de probabilidades (52) sí vale sin esa hipótesis.
