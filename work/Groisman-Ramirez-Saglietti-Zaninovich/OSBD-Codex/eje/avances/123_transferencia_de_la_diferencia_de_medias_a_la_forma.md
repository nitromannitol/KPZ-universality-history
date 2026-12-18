# Transferencia de la diferencia de medias a la forma física

**13 de diciembre de 2026.** Separamos un enunciado de transferencia con parámetros libres de su aplicación a [122]. Los precios de fijar los cortes y de cambiar la altura de la caja madre son diferentes. Se paga el segundo sólo sobre el residuo de la suma de costos individuales locales.

## 1. Hipótesis en una caja intermedia

Sea $\ell$ grande, $\lambda/\ell$ en un compacto de $(0,\infty)$, $\pi$ la canónica inferior de últimos cruces en cajas de filas independientes de Poisson de tasa uno y duración igual al número de filas por $\lambda$. Escribimos $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$ y $K$ para polilogaritmos. Se usan $v,\kappa,b_P,v_2$ de [114, §1] y $\kappa_D$ de [03, (7)] para $D=\sqrt\lambda$. Fijemos
$$
 0<\alpha<1/2,\qquad \alpha<\tau<3\alpha/2,\qquad
 R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},\quad
 j=\lfloor(\tau-\alpha)\log_2\ell\rfloor,\quad M=3\cdot2^j R .
$$
Sea $U$ el intervalo central de $R$ filas en la raíz determinista de $M$ filas. Sea $D_U$ el déficit al imponer las visitas en $U$ dentro de la **raíz entera** y $c_i$ el déficit al imponer sólo la fila $i$. Para escribir esperanzas usamos la convención de [117, §2] en inviabilidad. Supongamos que para algún $\rho>0$ y todo $\epsilon>0$
$$
  \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
                  \le C_\epsilon\ell^\epsilon q_R\ell^{-5/6-\rho}.       \tag{1}
$$
Con los insumos de [115] se obtiene
$$
 \begin{split}
  |v(\lambda)-\kappa_D p(\lambda)|+|v(\lambda)-v_2(\lambda)|
     &\le C'_\epsilon\ell^{-11/6-\gamma+\epsilon},\\
  \gamma&=\min\{\rho,\alpha-2\tau/3,(\tau-\alpha)/3\},
     \qquad p(\lambda)=(1+\sqrt\lambda)^{-2}.
 \end{split}                                                          \tag{2}
$$
La estimación es uniforme en los mismos compactos, con ampliaciones fijas para los insumos. No se está variando la pendiente en la hipótesis al elegir la canónica.

## 2. Fijación de los dos cortes

Denotemos por $D^\pi(U)$ el déficit por todas las visitas de $U$ entre sus dos cortes canónicos, con valor cero en inviabilidad y con ambos límites laterales. En esta sección siempre se usa la canónica raíz. Partiendo del intervalo entero de $3\cdot2^jR$ filas, de un intervalo central de tamaño $3\cdot2^kR$, $k\ge1$, se quita el cuarto de la izquierda y después otro cuarto del tamaño original a la derecha. Se itera en la mitad central. En tamaño $3R$ se quita el primer tercio y después el último tercio del tamaño original. Los vértices son enteros y cada división deja ambos hijos de tamaño al menos un cuarto del padre.

En cada división el hijo retirado tiene cero costo asociado al intervalo de visitas $U$. En el evento de viabilidad conjunta se tiene por telescopado
$$
                    D^\pi(U)-D_U=\sum_{P} X_P ,
$$
con los incrementos de [14, §5] para la intersección de $U$ con cada padre. Por [06, (3)] y [10, (1)], hasta $H_*=M$ se cumplen (H), (B), (V) de [14] con $v_*=v_2$ y $B_h=\ell^\eta(1+\sqrt{q_h})$, $\eta>0$ arbitrariamente pequeño. En efecto $M\lesssim\ell^{7/4}$, $q_h h^{-1/3}\le\sqrt{q_h}$ y $q_h\ell^{-5/6}\lesssim\sqrt{q_h}$. El módulo se satisface con $\omega=0$ y a tamaños inferiores a $4\ell$ rige la cota de [14, §1]. Se toman los compactos ampliados, pues [08, (2)] da error relativo $K R^{-1/3}$ en todas las cajas de esta partición. La inviabilidad conjunta y los defectos de regularidad sólo cuestan una excepción de potencia arbitraria, integrable por el segundo momento del total de marcas.

Todos los padres tienen altura $H\ge2R$, por lo que se puede tomar $c_4<\alpha$ en [14, §5]. Con $\zeta<1/20$ en [14, (7)] el término $\ell^{-1+\zeta}$ queda absorbido por $\ell^{-5/6}$. La suma desde $\ell$ hasta $H$ está acotada por $C\ell^{2\eta}q_H/s_H$ por serie geométrica. Aplicando (7) allí con pérdidas pequeñas y sumando las divisiones obtenemos
$$
 \mathbb E|D^\pi(U)-D_U|\le C_\epsilon\ell^\epsilon q_M/s_M
      \le C'_\epsilon\ell^\epsilon q_R
                     \ell^{-5/6-(\alpha-2\tau/3)}.                    \tag{3}
$$
No se aplicó [14] a una división con hijo de tamaño relativo $R/M$.

## 3. Traslado del residuo

Usemos en cada raíz la regla de [10, (7)] de radio $R$ en una banda de $9R$ filas centrada en $U$. Cada costo $\widehat c_i^{\,R}$ se define como en [20, §3], con visita obligatoria en $i$, el mismo tope logarítmico y los dos anclajes conservados. Sea
$$
        F=\left[D^\pi(U)-\sum_{i\in U}\widehat c_i^{\,R}\right]_{-L}^{L},
        \qquad L=\ell^\eta q_R
$$
con $\eta>0$ pequeño fijo y las convenciones de [10, §3] si no se lee un corte o las visitas son inviables. Por [10, (11)] se cumple [12, (G)] con $g_R=q_R\ell^{-5/6}$. El redondeo diádico en lugar del entero superior en [10] mantiene las comparaciones por factores fijos y el margen $c<\alpha$ de esa prueba. En ambas raíces [06, (3)] y [112, (2)] a la altura $R$ aseguran que el recorte no actúa salvo fallo arbitrario. En efecto las omisiones son recorridos de duración a lo sumo polilogarítmica por el vacío de su reloj, la cuenta es $\le K(1+q_R)$ y las marcas para leer los cortes existen por [08, (2)]. Se usan allí pérdidas menores que $\eta$. La regla depende de los relojes y la restricción canónica, es invariante al trasladar los tiempos y no usa $\lambda$. Los supremos sobre celdas son medibles por lectura de las palabras y de los lados de las marcas.

En la primera raíz, [20, (6)] da
$$
 \sum_{i\in U}\mathbb E|c_i-\widehat c_i^{\,R}|
           \le K q_R/s_R+O_A(\ell^{-A})                              \tag{4}
$$
para todo $A$, pues los márgenes son proporcionales y $R=o(M)$. Por (1), (3), (4) queda
$$
       |\mathbb E_M F|
       \le C_\epsilon\ell^\epsilon q_R\ell^{-5/6-\gamma}
$$
ya que $1/s_R\lesssim\ell^{-5/6-\alpha/3}$ y $\gamma\le\alpha/3$.

Tomemos otra raíz determinista de $M_0=\lceil\ell^{120}\rceil$ filas, a la misma pendiente $\lambda$, y un intervalo cualquiera $U'$ de $R$ filas con márgenes $\ge M_0/5$. En ella se usa idéntica regla con $U'$ en lugar de $U$. Aplicamos [12, (2)] dos veces, con el test uno, el mismo horizonte y un retardo igual a la parte entera de un veinteavo de cada altura madre. La separación respecto del radio es de potencia positiva en ambos casos. Resulta
$$
 |\mathbb E_{M_0} F-\mathbb E_M F|
      \le C_\epsilon\ell^\epsilon q_R\ell^{-5/6}(R/M)^{1/3}
      \le C'_\epsilon\ell^\epsilon q_R\ell^{-5/6-(\tau-\alpha)/3}.       \tag{5}
$$
Para cada fila de $U'$ se tiene por la cota por fila de la prueba de [20, (3)] con test uno y $m=\lfloor M_0/100\rfloor$, y por [21, (7)],
$$
       |\mathbb E_{M_0}c_i-\kappa_D p(\lambda)|\le\ell^{-30}.
$$
En [20] se puede tomar el margen $c_0=1/5$. La justificación del uso individual y del alcance en $M_0$ se da en [21, §5]. Con (4) ahora en la raíz auxiliar deducimos
$$
 \left|R^{-1}\mathbb E_{M_0}D^\pi(U')-\kappa_D p(\lambda)\right|
                     \le C_\epsilon\ell^{-11/6-\gamma+\epsilon}.      \tag{6}
$$
Se usaron las mismas dos raíces deterministas en todos los costos locales. El costo completo a extremos aleatorios no se ha tratado como si tuviese la ley a extremos fijados.

## 4. Paso a la forma

En la segunda raíz tomamos un intervalo central $U_3$ de $R_3=2^{\lfloor3\log_2\ell\rfloor}$ filas, redondeando una vez su posición. Por ser potencias de dos se parte en $R_3/R$ intervalos de longitud $R$ con un árbol de mitades exactas. En todos los nodos se exigen todas las visitas. Los incrementos son los de [22, (8)], iguales a los ordinarios. En [22, (A), (D)] usamos [115, (1)] con $Y=7/2$, $H_*=R_3$ y pérdida arbitrariamente pequeña. Así se conserva el residuo $\ell^{-10}$ de (A), sin sustituir prematuramente el centro auxiliar por el físico. La altura mínima de los padres es $2R$ y se pueden tomar $c_1<\alpha$ y referencia $\lambda$. Entre la media por fila del déficit en $U_3$ y el promedio de las medias por fila de las hojas hay una diferencia en módulo de a lo sumo
$$
  C_\epsilon\ell^\epsilon
       \sum_{h=2R,4R,\ldots,R_3} \frac1{\ell s_h}
       \le C'_\epsilon\ell^{-11/6-\alpha/3+\epsilon}.               \tag{7}
$$
En efecto hay $R_3/h$ nodos de altura $h$. El telescopado puede fallar en inviabilidad, pagada como en §2 en la raíz de altura polinómica $M_0$.

En $U_3$ la pendiente efectiva $\mu$ cumple $|\mu-\lambda|/\ell\le K R_3^{-1/3}$ por [08, (2)]. Por [115, (2)] integrado como en [115, §3] se obtiene $|v(\mu)-v(\lambda)|\le K\ell^{-1}R_3^{-1/3}$. Usando [115, (6)] en la subcaja escogida por la canónica e integrando con los topes de §2,
$$
 \left|R_3^{-1}\mathbb E_{M_0}D^\pi(U_3)-v(\lambda)\right|
    \le C_\epsilon\ell^\epsilon
             \left(\ell^{-1}R_3^{-1/3}+
                      (1+\sqrt{q_{R_3}})/R_3\right)
    \le C'_\epsilon\ell^{-2+\epsilon}.
$$
Las hojas satisfacen (6) uniformemente. Con (7) y [03, (13)] queda (2), ya que $\gamma\le\alpha/3<1/6$. En el paso a (7) sólo importa la media y no se supuso independencia entre incrementos.

## 5. Aplicación al intervalo de [122]

Para $\delta=10^{-6}$ tomemos $\alpha=20\delta$, $\tau=24\delta$. La hipótesis (1) es [122, (5)] con $\rho=2\delta$. Las dos pérdidas restantes de (2) dejan ganancias $4\delta$ y $4\delta/3$, respectivamente. Resulta
$$
       v(\ell)=\kappa\ell^{-1}-b_P\ell^{-3/2}
                   +O_\epsilon(\ell^{-11/6-4\delta/3+\epsilon}).      \tag{8}
$$
En el enunciado de [114, §4] con el centro $\chi_2$ y la pendiente libre $\beta=1+\ell^{-1/2}$, el nuevo error en el campo respecto del centro exacto, en unidades verticales, es a lo sumo
$$
       C_\epsilon\left(K^{2/3}\ell^{-7/3-4\delta/3+\epsilon}
                    +K^{1/3}\ell^{-3/2}\right).                     \tag{9}
$$
Aquí $K$ vuelve a denotar el parámetro de filas del campo, no un polilogaritmo. Se usa [115, (2)] en el segundo término y las escalas $\sigma\sim\sqrt\ell K^{1/3}$, $\tau_{\rm esp}\sim2\ell K^{2/3}$. En una altura con $\ell=t/k$ sólo aparece el primer término con $k$ en lugar de $K$. En consecuencia para $k,K\to\infty$, $\ell\to\infty$ con crecimiento en $\ell$ acotado por una potencia fija $\nu<7/2+2\delta$ se obtienen por [59, (1)–(3)] el paisaje en ley en la topología uniforme en compactos de $s<t$ para las interpolaciones y Tracy–Widom GUE para
$$
       \frac{h_G(t,k)-t-2\sqrt{tk}+\kappa k/\ell-b_P k/\ell^{3/2}}
                 {\sqrt t\,k^{-1/6}} .
$$
Para los campos crudos se tiene convergencia uniforme en probabilidad en cada compacto en el acoplamiento de [59] simultáneamente para todos los perfiles entre semilla y plano y con los dos redondeos. Para la ley en el espacio de funciones continuas se usan las interpolaciones multilineales de [59, §6] en mallas deterministas de paso tendiente a cero, con asignación de cero a vértices inválidos o no finitos. Se permite una selección medible de perfiles aun escogidos con los relojes y distinta en cada vértice. Se sigue aquí la precisión de [la revisión, §5](revision_123.md). Para $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$, $\ell=T/K$ en el segundo caso, alcanza todo
$$
                    0<a<\frac{7+4\delta}{9+4\delta},
$$
incluido $7/9$. Es una afirmación de suficiencia con dos correcciones explícitas. Con la forma y el apoyo físicos la prueba de [59] para todos los exponentes fijos $0<a<1$ es independiente de (1) y de la cancelación con signo. Tampoco (8) identifica un tercer coeficiente.
