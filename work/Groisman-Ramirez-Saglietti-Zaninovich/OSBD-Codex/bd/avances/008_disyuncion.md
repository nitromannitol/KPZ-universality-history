# 008 · Varianza sublineal y localización de la masa

14 de diciembre de 2026, versión 1. En toda la nota se emplea el BD clásico bilateral de adhesión lateral en $\mathbb Z$, cada columna con su Poisson independiente de tasa uno, reutilizado en todas las visitas. El dato es plano salvo en §2. La altura $B_T=h_0(T)$ se mide en tiempo determinista bajo la ley ordinaria, y su varianza se centra en $b(T)=\mathbb E B_T$. Se usa la notación de 001–007.

## 1. Primera meta

**Teorema.** Hay una constante finita $C$ tal que
$$
       \operatorname{Var} B_T\le C T/\log(2+T)\qquad(T\ge 2).
 \tag{41}
$$
En particular la misma cota vale para el producto de respuestas de dos futuros integrado en (2). La constante es uniforme en el sitio terminal determinista por traslación.

**Demostración.** La forma $g$ se define sin hipótesis en 002 v2 §1, a partir de 001 v2 §§1,4. Si varía en $(-1,1)$, 003 v1 §§1–6 da (13) en compactos interiores mediante (9)–(10). Le sigue 004 v1 §§1–4, con el árbol de pendientes y los testigos locales (25) bajo la ley ordinaria. El conteo sobre rutas de 005 v2 §1 permite la selección por el ambiente, y §§2–3 dan (31). Si la forma es constante, 006 v2 §§1–4 da (36) directamente desde 001–002. Como $\sup_{T\ge2} T^{-1/5000}\log(2+T)<\infty$, esta segunda rama también implica (41). La alternativa depende sólo de una función determinista del modelo, por lo que se obtiene una sola constante, sin valor numérico prescrito. No se usaron 003b ni 007 para esta cota.

Como consecuencia específica para la dispersión, bajo la probabilidad de densidad $q_i(s)/(Tj_T)$ respecto de tiempo por conteo por ley del pasado, el valor de $q_i(s)$ tiene media a lo sumo $C/\log(2+T)$ por (2), (3) y (5). Para cualesquiera $A>1$ y $\lambda>0$ se tiene
$$
 \frac1T\int_0^T \mathbb E\#\{i:q_i(s)>\lambda,\ a_i\le A\}\,ds
       \le\frac{C}{\lambda^2\log(2+T)} .
$$
La contribución de $a_i>A$ a (6) vale a lo sumo $C/\log(2+T)$ sin elegir $A$. La estimación adicional del costo bruto en (27) requiere la rama de 005. La acotación de productos se dedujo de la isometría y una prueba independiente por casos. No se afirma una cota puntual uniforme del máximo condicionado en todas las edades.

## 2. Atracción más allá de las rectas

Esta ampliación fue sugerida en la revisión de 007 v1 §3. Fijemos $|c|<1$, $r=R(c)$ y una ley de gradientes invariante por traslación espacial, independiente de los relojes futuros, con primer momento finito y densidad empírica determinista $r$ casi seguramente en cada semieje. Puede ser real. Por truncación de los módulos y traslación, las medias empíricas son uniformemente integrables, por lo que $\mathbb E\eta_0=r$. Sea $h_0(0)=0$. A cada $D$ fijo,
$$
   \frac1t\max_{|i|\le Dt}|h_i(0)+ri|\longrightarrow0
                       \quad\text{en primera media}.
$$
En efecto la convergencia casi segura se sigue de la densidad empírica, separando un número fijo de índices de aquellos en que el error es a lo sumo $\epsilon |i|$. El máximo dividido por $t$ se acota por la suma de $|\eta_i|+|r|$ en la caja ampliada una unidad dividida por $t$. Al truncar los sumandos a nivel $M$, esta última variable queda acotada para $t\ge1$ con error de primera media que se hace arbitrariamente pequeño uniformemente en $t$.

Para $D>6\mathrm e$ se puede reemplazar $Dt$ por $L_t$ en el máximo por el cono de 001 v2 §1. En el exceso, la suma de los módulos hasta el radio aleatorio tiene media acotada por $C\mathbb E[(1+L_t)\mathbf1_{\{L_t>Dt\}}]$ por independencia. Comparando con la recta en la composición por máximo se deduce $\mathbb E J_0(t)/t\to v(r)$. La prueba de 007 v2 §§1–3, desde la minimización del costo medio de Cesàro y usando 003b v2 §2 y (4), da en acoplamiento con una entrada independiente de ley $\nu_c$ y relojes comunes
$$
               \mathbb E|\eta_0(t)-\xi_0(t)|\to 0 .
 \tag{42}
$$
Es una afirmación puntual para cada ley inicial. En particular una ley admisible de tal densidad empírica es la propia $\nu_c$.

## 3. Masa predecible

Para tiempo de prueba $0\le s\le T$, bajo la ley plana de 001 v2,
$$
                \sum_i q_i(s)=\mathbb E[a_0(h(T))\mid\mathcal F_{s-}].
 \tag{43}
$$
En la caja, la derivada del semigrupo en la duración del futuro coincide tanto con la suma de respuestas en el corte como con la media condicional de la actividad final, usando el generador a ambos extremos del semigrupo. Esta identidad vale al condicionar en el pasado entero de la recta. La dominación sumable usada para (3) y la convergencia en primera media de la actividad final permiten pasar a la recta. En particular la familia del lado izquierdo para todos $0\le s\le T$, $T>0$, es uniformemente integrable. En efecto, por 007 v2 (39) las dos pendientes de $a_0(h(T))$ se acoplan a las estacionarias con error que tiende a cero en primera media. En tiempo acotado se usa el cono. Las esperanzas condicionales preservan la integrabilidad uniforme, por truncación a un nivel fijo y contracción en primera media.

Pongamos
$$
 c_*=\max\{c\in[0,1]: g(c)=v(0)\}.
$$
Es el extremo derecho del intervalo de velocidades de apoyo a pendiente cero. La afirmación siguiente es uniforme tanto en el tiempo transcurrido $s$ como en la duración futura $u$ una vez que esta última es grande. Para todo $d>c_*$,
$$
             \lim_{u\to\infty}\ \sup_{s\ge0}
               \sum_{|i|>du}\mathbb E q_i(s)=0,\qquad T=s+u.
 \tag{44}
$$

Para demostrarla, primero observemos que para $D$ y $\epsilon>0$ fijos
$$
 \sup_{s\ge0}\mathbb P\left\{
        \max_{|i|\le Du+2}|h_i(s)-h_0(s)|>\epsilon u\right\}\longrightarrow0 .
$$
Para $s$ grande acoplamos con el equilibrio de 007 v2 §3, que es mezclante y tiene media de pendiente cero. El teorema ergódico espacial da la convergencia a cero del máximo estacionario normalizado como en §2. El error esperado dividido por $u$ al acoplar se acota por $(2D+O(1/u))\mathbb E|\eta_0(s)-\xi_0(s)|$, por suma sobre la caja y traslación. Se elige primero un umbral de $s$ con error tan pequeño como se quiera. Para $s$ por debajo del umbral, la unión de los conos a ese tiempo fijo y la monotonía de las alturas dan la afirmación uniforme.

Si $d>1$ basta el acceso como en (7). En otro caso, siempre que $c_*<d\le1$, tomamos $d'\in(c_*,d)$, luego un $r>0$ con $v(r)-rd'<v(0)$ por dualidad y paridad. Para algún $\epsilon>0$, por (9)–(10) de 002 v2 los futuros verifican simultáneamente
$$
  K_0\ge uv(0)-\epsilon u,\qquad
  K_i\le uv(0)-5\epsilon u\quad(|i|>du)
$$
salvo probabilidad exponencialmente pequeña en $u$. En efecto se usan los dos premios afines de pendientes $\pm r$ en el destino cero. Con el buen pasado anterior para $D=2$, $h_i+a_i$ es a lo sumo $h_0+\epsilon u+1$ para $|i|\le2u$, de modo que la respuesta se anula en $du<|i|\le2u$ si el futuro también es bueno. En el mal pasado se integra la masa total mediante (43) y su integrabilidad uniforme. En el mal futuro basta acotar las respuestas por las amplitudes previas e integrar por independencia con (5), a costo $O((1+u)e^{-b u})$ para algún $b>0$. Fuera de $2u$ se usa acceso. Queda probado (44).

## 4. Piso según la zona plana

En el integrando de (2) aplicamos Cauchy y Jensen a los $2\lfloor du\rfloor+1$ sitios centrales. Para $u$ mayor que un umbral fijo, por (44) se obtiene al menos $(j_T-\epsilon)_+^2/(2du+1)$. Integramos hasta $T$ y usamos $j_T\to v(0)$ por 007 v2 §4. Al enviar $\epsilon$ a cero y $d$ a $c_*$ por arriba,
$$
       \liminf_{T\to\infty}\frac{\operatorname{Var} B_T}{\log T}
                     \ge \frac{v(0)^2}{2c_*}.
 \tag{45}
$$
Si $c_*=0$ la expresión se interpreta como $+\infty$. Incondicionalmente queda al menos $v(0)^2/2$. La conclusión superlogarítmica está sujeta a excluir un segmento horizontal de la forma. No basta que $g$ sea diferenciable.
