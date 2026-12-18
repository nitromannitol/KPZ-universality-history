# 052 · Ley de dos pendientes de salto en un bloque

14 de diciembre de 2026, versión 1. BD bilateral lateral de tasa uno en la recta, bajo la ley ordinaria de los equilibrios minimizantes con todo el pasado común. Usamos 001 v2 §4, 003b v2 §2, 007 v2 §§1–3, 010 v2 §2, 016 v1 §§1–2, 045 v1 §§1–3 y 046 v1 §§1–3. La adenda de revisiones/046.md, A.1–A.3, propuso mejorar la movilidad, quitar el requisito de orden en (271) por conteo de bloques y usar una segunda diferencia. Aquí analizamos también los pares que se adelantarán en el futuro y la ley conjunta de las pendientes de salto.

## 1. Campo creciente e intensidad

Fijemos un intervalo compacto $K$ de longitud positiva en $(-r_*,r_*)$. Se puede ampliar ligeramente para tomar límites en los bordes. Construimos en un conjunto denso numerable los gradientes ordenados $\eta_i^p$ del mismo pasado y tomamos la versión continua por la derecha en $p$. Esto da una construcción medible, y la media de cada diferencia para $p<q$ deterministas es $q-p$. En efecto por (39) y el orden, los límites monótonos desde ambos lados coinciden casi seguramente en cada pendiente fija con la versión allí, usando también las medias de las aproximaciones. Para comparar con esa versión se agrega la pendiente al conjunto numerable. La ley del campo es estacionaria en espacio y tiempo. En una losa fija se puede hacer evolucionar todo el campo a partir de la entrada izquierda, con relojes frescos. El orden se conserva y las transformaciones locales son continuas, por lo que pasar al límite derecho en los conos finitos conserva las identidades.

En un sitio a tiempo fijo, la medida de incrementos
$$
          \sigma_i((p,q])=\eta_i^q-\eta_i^p,\qquad
          \mathbb E\,\sigma_i(dp)=dp
 \tag{309}
$$
es puramente atómica, con masas enteras y número finito de unidades en $K$, pues los valores extremos son enteros finitos. Tiene momentos de todos los órdenes por 010 y 007. Ningún punto determinista tiene masa con probabilidad positiva. Para un bloque de $n$ sitios de gradientes a tiempo cero escribimos $\Sigma_n=\sum_{i=1}^n\sigma_i$. Si $F\subset\{(p,q)\in K^2:p<q\}$ es boreliano, sean
$$
 \begin{aligned}
   C_n(F)&=(\Sigma_n\otimes\Sigma_n)(F),\\
   W(F)&=\iint_F [v'(q)-v'(p)]\,dp\,dq .
 \end{aligned}
$$
Las derivadas se toman donde existen, con cualquier elección monótona de subgradiente en el resto. La diferencia es positiva para pendientes distintas en el interior. En efecto compartir un apoyo interior en dirección exigiría la misma pendiente por (13b), y en $K$ se pueden encerrar todas las direcciones de apoyo en un compacto de $(-1,1)$ usando la monotonía de $R$ y dos pendientes exteriores a $K$.

Supongamos que hay $k\ge1$ pendientes deterministas en $K$ tales que entre $p$ y $q$ de todo par en $F$ cae alguna de ellas, admitiendo igualdad en los extremos. Para $0<\xi<1$,
$$
 \begin{aligned}
   \mathbb P(C_n(F)>0)&\le C n\,[k^6 W(F)]^{1/7},\\
   (n-1)W(F)\ \le\ \mathbb E C_n(F)
         &\le C_\xi n^2 [n^5 k^6 W(F)]^{\xi/(6+\xi)} .
 \end{aligned}
 \tag{310}
$$
Las constantes sólo dependen de $K$ y del exponente. Por descomposición en separadores racionales, la intensidad de los pares distintos en un bloque de al menos dos sitios y la medida de Lebesgue en el triángulo abierto son mutuamente absolutamente continuas. Para un sitio queda probada la continuidad absoluta respecto de Lebesgue. No se excluyen multiplicidades de una misma pendiente, en un sitio o en varios.

## 2. Dos clases separadas

Consideremos intervalos $A=(p_1,p_2]$, $B=(p_3,p_4]$ con $p_2\le p_3$ y extremos en $K$. En las fórmulas de 045 para las dos clases se puede tomar $a_i=\sigma_i(A)$ y $b_i=\sigma_i(B)$, con los flujos respectivos dados por las diferencias de $f_i$ entre los extremos de cada intervalo. En (264), si el flujo inferior es positivo, el término $\eta_i$ domina ya al final de $A$ y sigue dominando en $B$. Si el superior es negativo, $-\eta_{i+1}$ domina en $A$. Las cotas por las poblaciones no cambian. Las fronteras $K^a=h^{p_1}-h^{p_2}$ y $K^b=h^{p_3}-h^{p_4}$ transportan etiquetas de cada clase como en 045 §1. La prueba de (268)–(269) usa las leyes de las corrientes y de las sumas espaciales separadamente para los dos extremos de cada clase. Se aplica sin cambios a las cuatro pendientes. Por tanto para el número de adelantamientos en una marca hipotética de la columna $i$,
$$
       \mathbb E N_i(A,B)=|A|\,|B|\left[
          \frac{v(p_4)-v(p_3)}{|B|}
              -\frac{v(p_2)-v(p_1)}{|A|}\right]=W(A\times B).
 \tag{311}
$$
Además $N_i(A,B)\le b_i a_{i+1}$. Sumando en $1\le i<n$ se obtiene el piso de (310) para el rectángulo. Sólo usaremos asignaciones de etiquetas para dos clases a la vez. Una subdivisión de una clase puede separar flujos opuestos que se cancelaban en la diferencia gruesa.

## 3. Dos losas y un separador

Sea $r$ determinista en $[p_2,p_3]$. Para un mismo destino y las mismas marcas, el menor antepasado es no creciente en la pendiente de entrada. Al aumentar la pendiente, la diferencia de la nueva entrada con la vieja es no creciente en el sitio por el orden de gradientes. Una victoria del sitio menor frente al mayor se conserva, incluso con desempate izquierdo. Denotemos por $I_y^p$ el menor antepasado del destino $y$ para el perfil de pendiente $p$ en la losa en consideración. Si $s,t$ son sus cortes, $s<t$, usar los óptimos de $p_2$ y de $p_3$ en los perfiles exteriores da
$$
        K_y^a(t)\ge K^a_{I_y^{p_2}}(s)\ge K^a_{I_y^r}(s),
       \qquad
        K_y^b(t)\le K^b_{I_y^{p_3}}(s)\le K^b_{I_y^r}(s).
 \tag{312}
$$
En cada losa se mantienen anclas sin reanclar y ambas fronteras son no decrecientes en espacio.

En $[-T,0]$ pedimos que $I_0^r=I_n^r=z$. Por (312) todas las $a$ del bloque a tiempo cero vienen de sitios $>z$ y todas las $b$ de sitios $\le z$. Así cada par del bloque con la $a$ a la izquierda de la $b$ o en el mismo sitio se adelantó durante esta losa.

En $[0,T]$ pedimos que ningún $I_y^r$ pertenezca a $[1,n]$. Existe entonces un $y$ con $I_y^r\le0$ e $I_{y+1}^r>n$, por monotonía en el destino y por los alcances de Poisson a duración fija, que dan divergencia respectiva en ambos extremos de la recta. Por (312),
$$
             K_y^b(T)\le K_0^b(0),\qquad
             K_{y+1}^a(T)\ge K_n^a(0).
$$
Por tanto todas las $b$ del bloque inicial terminan en sitios $\ge y+1$ y todas las $a$ en sitios $\le y+1$. En caso de igualdad la $b$ está ya por delante según la convención de 045. Cada par que a tiempo cero tenía la $b$ estrictamente a la izquierda de la $a$ se adelantó en la segunda losa.

Para cada separador, la probabilidad de fallo de cada exigencia es $\le C n(1+T)^{-1/6}$ por las dos expresiones de (88). Para la primera se unen las aristas y para la segunda los orígenes. Las dos exigencias usan sólo el perfil del separador y los relojes. Sirven a la vez para todos los pares de clases de una familia finita separados por él.

## 4. Paso a conjuntos y optimización

Tomemos una unión disjunta de rectángulos como en §2, cada cual separado por alguno de los $k$ valores fijos. Sea $G$ el éxito de las dos losas para los $k$ separadores. En la primera losa se asignan los adelantamientos al sitio final de la $a$ y en la segunda al inicial. Para cada rectángulo, su número esperado así asignado al bloque por losa es $nT W(A\times B)$, por (311), compensación y el transporte de 045 §§2–3. Las asignaciones se hacen después del conteo, sin exigir predictibilidad de la posición final. Por §3 y suma,
$$
 \begin{aligned}
    \mathbb P(G^c)&\le Ckn(1+T)^{-1/6},\\
    \mathbb E[\mathbf1_G C_n(F)]&\le2nT W(F).
 \end{aligned}
 \tag{313}
$$
La segunda desigualdad y el piso de (310) comparan medidas finitas para un $G$ que no depende de los rectángulos. Se extienden a todos los borelianos separados por los $k$ valores. En efecto se pueden quitar las rectas verticales y horizontales de los separadores y bordes, nulas para todas las medidas por (309). Queda una unión finita de productos de intervalos abiertos de la partición. En cada producto se aplica la clase monótona de las uniones disjuntas de rectángulos, o se aproxima primero desde un subrectángulo compacto.

Si $W(F)>0$ tomamos $T=(k/W(F))^{6/7}$ y usamos la integridad en (313) para la probabilidad de (310). Para la media, $\|C_n(F)\|_{1/(1-\xi)}\le C_\xi n^2$ y Hölder dan, después de dividir por $n^2$, el coste $C_\xi[(T/n)W(F)+(kn T^{-1/6})^\xi]$. Tomamos $T=(k^\xi n^{1+\xi}/W(F))^{6/(6+\xi)}$. Para $W(F)=0$ basta hacer $T\to\infty$. Todo par de pendientes distintas tiene un separador racional, lo que concluye la afirmación de continuidad absoluta.

## 5. Dispersión en pendiente y segunda diferencia

Sea $I\subset K$ un intervalo de longitud $h>0$ y $U$ la oscilación del subgradiente de $v$ en $I$. Sea $D_n$ el diámetro de las pendientes representadas en el bloque dentro de $I$, cero si no hay ninguna. Una malla con $k\le C h/x$ separadores y $W(F)\le h^2 U$ en (310) da
$$
 \begin{aligned}
   \mathbb P(D_n>x)&\le C n (h/x)^{6/7}(h^2 U)^{1/7}
                       \quad (0<x<h),\\
   \mathbb E D_n&\le C n h(h^2 U)^{1/7}.
 \end{aligned}
 \tag{314}
$$
Se integra $x^{-6/7}$ hasta $h$. Las cotas superiores sobre un bloque de $n$ sitios valen también para las pendientes de salto de los gradientes transformados $m$ de (274), ampliando el bloque original en un sitio, pues los dos sumandos de (274) son no decrecientes en sus entradas.

Tomemos ahora $(-h,0]$ y $(0,h]$, y $A_n,B_n$ sus conteos en el bloque, ambos de media $nh$. Se pueden usar los gradientes originales o los transformados en todas las sumas. Con $S_n^r$ la suma centrada de los gradientes de pendiente $r$ en el bloque, definamos
$$
     d_n(h)=h-\frac1{2n}\mathbb E|2S_n^0-S_n^{-h}-S_n^h|
                  =\frac1n\mathbb E\min(A_n,B_n).
$$
Por (310) con un separador, $\pi_n=\mathbb P(A_n B_n>0)\le C n[2h(v(h)-v(0))]^{1/7}$. Por sitio la contribución a $\mathbb E[A_n\mathbf1_{\{A_nB_n>0\}}]$ es $\le C\pi_n\log(2+1/\pi_n)$ por la cola exponencial, integrando el mínimo de esa cola y $\pi_n$. Invirtiendo esta cota creciente, para $d_n(h)>0$ pequeño se obtiene
$$
      v(h)-v(0)\ge\frac{c}{h n^7}
             \left(\frac{d_n(h)}{\log(2+1/d_n(h))}\right)^7.
 \tag{315}
$$
En particular sería suficiente $d_n(h)\ge\epsilon h$ en alguna longitud $n\le h^{-k}$ para cada $h$ pequeño con $\epsilon,k>0$ fijos. Se obtendría un piso de orden $h^{6+7k}/\log^7(2+1/h)$. La continuidad absoluta probada aquí no aporta ese control cuantitativo.

## 6. Movilidad en la regla transformada

En (277) se puede reemplazar $\delta/4$ por $\delta/3$. Si $e_i=0$, ambos gradientes son negativos o ambos son no negativos. En el primer caso el reloj de $m_{i+1}$ sólo puede restar a ambos y en el segundo el de $m_{i-1}$ sólo puede sumar a ambos. Por tanto a lo sumo una de las dos marcas vecinas puede aumentar $e_i$. Si además $z_i=0$, para aumentarlo hace falta enviar una discrepancia desde un vecino. Si $e_i=1$ no cabe incremento. El anillo propio anula $e_i$. Por compensación y estacionariedad,
$$
 \mathbb E e_i\le
  \mathbb E[l_i+p_i+p_{i-1}+l_{i+1}]=2\mathbb E(l_i+p_i),
 \qquad
 \mathbb E_{\rm unidad} N_t\ge t/3 .
 \tag{316}
$$
La última media usa la ley ponderada por cantidad de unidades y la elección uniforme de una en cero, como en (279). La tasa de pasos por sitio en cada sentido es al menos $\delta(1/3-|u|)/2$. El desplazamiento neto sigue sin una cota inferior en módulo por este procedimiento.
