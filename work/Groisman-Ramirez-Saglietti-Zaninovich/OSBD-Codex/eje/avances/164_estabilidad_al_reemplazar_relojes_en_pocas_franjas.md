# Estabilidad al reemplazar relojes en pocas franjas

**13 de diciembre de 2026.** Usamos la convergencia cuantitativa de [87] para aislar los relojes que necesita un campo completo en un compacto. El argumento admite franjas de ancho relativo que decrece arbitrariamente despacio. Para controlar incluso el primer tiempo en que una cadena abandona el tubo, añadimos dos tramos cortos al exterior de la caja y permitimos que una fila figure en los dos problemas de una cota superior.

## 1. Dos realizaciones

Sean $K,\ell\to\infty$, $K\le\ell^\nu$ con $\nu\ge1$ fijo, $T=K\ell$, $w=2\ell K^{2/3}$, $s_K=\sqrt\ell K^{1/3}$. Usamos las visitas completas $\mathcal H$ de [58, (1)] con centro $c_\ell(j-i)+b_\ell(v-u)$ y las alturas reiniciadas $B^G$ de [59, (1)] con centro $K g(\ell)(t-s)+b_\ell\tau(y-x)$. En ambas leyes $b_\ell\in\partial^+g(\ell)$ es determinista y $c_\ell=g(\ell)-\ell b_\ell$. Escribimos $\mathcal D_R=[-R,R]^4\cap\{t-s\ge1/R\}$. Todo lo que sigue se puede trasladar por un origen determinista de tiempo y por un número entero de columnas, efectuando los cálculos en coordenadas relativas al origen.

Hay $\rho>0$ según $\nu$ tal que para $R\to\infty$, $R\le K^\rho$, podemos usar el tubo y el ancho
$$
 \begin{split}
    \mathcal T_R&=\{(v,r)\in\mathbb R\times\mathbb Z:
                   |r|\le5KR,\ |v-r\ell|\le 2 w R^4\},\\
     q&=\lceil K R^{-30}\rceil .
 \end{split}                                                       \tag{1}
$$
Tomemos dos familias de relojes, cada una con ley de Poisson independientes de tasa uno, en cualquier acoplamiento. Sin exigir independencia entre las familias, en un evento de probabilidad al menos $1-C R^{-100}$ vale la siguiente implicación. Si en $\mathcal T_R$ las dos familias coinciden salvo en una unión de a lo sumo $R$ intervalos de a lo sumo $q$ filas consecutivas cada uno, entonces
$$
 \sup_{\mathcal D_R}\max\left\{
      |\mathcal H-\widetilde{\mathcal H}|,
      \sup_{G,G',a,a'}|B^G_a-\widetilde B^{G'}_{a'}|
                         \right\}\le R^{-6}.                       \tag{2}
$$
Todos los campos son finitos allí en el mismo evento. Los perfiles pueden elegirse por separado entre semilla y plano. Los índices $a,a'$ indican las perturbaciones de tiempos con inclusiones de [87, §1], para un $B_0$ fijo, sin alterar el centro. En particular se admiten los dos redondeos. Para la estimación **entre** las dos versiones se admiten $w/2\le\tau\le2w$, $s_K/2\le\sigma\le2s_K$, idénticos en ambas. No se afirma con esos factores arbitrarios que cada versión tenga la normalización de [87]. El evento se puede elegir conociendo sólo los dos sistemas, antes de determinar qué franjas se exceptúan.

## 2. Localización en una sola realización

Fijamos el exponente $\epsilon$ de [87, (1)] reducido en caso necesario a menos de $10^{-3}$ y ponemos $E=K^\epsilon$, $\rho=\epsilon/100$. El cambio sólo reduce el dominio y debilita la precisión requerida. En un acoplamiento de la primera familia con un paisaje, pedimos el éxito de [87, (1)] para $\mathcal H$ en $\mathcal D_E$ con error $E^{-4}$ y [87, (5)] para $\mathcal L$ con constante a lo sumo $R$. La probabilidad de fallo es $\le C R^{-100}$. Para dos enteros $i<j$ y tiempos $u=i\ell+w x,v=j\ell+w y$, escribimos
$$
                V(i,x;j,y)=\mathcal H(x,i/K;y,j/K).
$$
En todo el rango
$$
         |i|,|j|\le4KR,\quad j-i\ge K/(4R),\qquad |x|,|y|\le4R,   \tag{3}
$$
se tiene $V\ge-C R^3$ por [87, (5)], y el óptimo de visitas es viable.

Consideremos cualquier cadena que visita todas las filas con déficit a lo sumo $R^3 s_K$ del óptimo en (3). En cada fila $p=i+1,\ldots,j$ se eligen cortes consecutivos $v_{p-1},v_p$ que encierran entre ellos las marcas de la cadena en esa fila, $v_i=u,v_j=v$. Se interpola el recorrido por el segmento a tiempo $v_{p-1}$ desde el nivel $p-1$ al nivel $p$ y luego en el nivel $p$ hasta el tiempo $v_p$. Afirmamos que en todo punto $(v_*,p_*)$ de ese recorrido,
$$
                            |v_*-p_*\ell|\le w R^4.                 \tag{4}
$$

Si no, por continuidad hay un punto de igualdad. Dividimos allí la cadena en dos partes, permitiendo una parte vacía. En el segmento a tiempo constante se separan filas completas antes y después del paso a $p$. En el segmento de una fila $p$ se asignan a la izquierda sus marcas hasta $v_*$ y a la derecha las restantes, usando una sola vez una posible marca en el corte. El prefijo usa exactamente las filas $(i,p_-]$, el sufijo las filas $(p_+,j]$ con
$$
       |p_\pm-p_*|\le1,\qquad p_--p_+\in\{0,1\}.
$$
La diferencia uno sólo aparece cuando ambas partes usan marcas en la fila $p$. Sea $X_\pm=(v_*-p_\pm\ell)/w$, de modo que $||X_\pm|-R^4|\le\ell/w$.

Añadimos al principio un óptimo en $(i-q,i]$ con posiciones espaciales $x,x$ y al final otro en $(j,j+q]$ con posiciones $y,y$. El valor centrado y escalado de cada tramo añadido es a lo menos $-C R(q/K)^{1/3}\log^2 R-E^{-4}=o(1)$ por la comparación con el paisaje. Los tiempos son compatibles con la cadena original, aun si una de las partes era vacía. Como no hay marcas simultáneas en filas distintas casi seguramente, los extremos cerrados no plantean conflictos. Las dos concatenaciones dan
$$
 \begin{split}
   V(i-q,x;p_-,X_-)+V(p_+,X_+;j+q,y)
       &\ge V(i,x;j,y)-R^3-o(1)\\
       &\quad -(p_--p_+)c_\ell/s_K\ \ge -C'R^3 .
 \end{split}                                                       \tag{5}
$$
El término extra por la fila es éste porque el tiempo total se ha partido sin superposición de longitudes. Se tiene $|c_\ell|/s_K=O(K^{-1/3})$ por [57, (2)].

Los dos valores de la izquierda están en el dominio de la comparación, pues sus alturas divididas por $K$ están en $[R^{-30},10R]$, sus posiciones espaciales tienen módulo $\le2R^4$ y $E\ge R^{100}$. Por la parábola y [87, (5)] la izquierda es a lo sumo
$$
                       -c R^7+C R^{4/3}\log^2 R+2E^{-4},
$$
en contradicción con (5). Esto prueba (4). La comparación sólo se aplicó hasta la primera distancia prohibida. No se requirió ninguna cota del paisaje para posiciones posteriores a un posible escape.

## 3. Sustituir los tramos

Pedimos la misma comparación para la segunda realización con su propio paisaje. Se pueden usar ambas simultáneamente mediante las leyes condicionales de los paisajes dados los relojes en sus acoplamientos respectivos. Sólo se pagan las dos probabilidades marginales de fallo. En particular, para intervalos de $d$ filas en los índices de (3) con $q\le d\le Rq$, puntas espaciales $X,Y$ de módulo $\le R^4$ y $h=d/K$, en ambas realizaciones
$$
    |V(p,X;p+d,Y)+(X-Y)^2/h|
             \le E^{-4}+C R h^{1/3}\log^2 R.                      \tag{6}
$$
Se tiene $R^{-30}\le h\le 2R^{-29}$ para $K$ grande. En (6) se pide sólo la cota $4KR$ en los índices de fila, sin el mínimo de altura de (3). Todos esos problemas son viables. En efecto sus coordenadas están en $\mathcal D_E$ y se usa [87, (1)] sin piso.

Supongamos ahora la coincidencia en (1) salvo las franjas de §1. Para cada caja de (3), intersectamos las franjas con $(i,j]$ y ampliamos cada intervalo no vacío a longitud $q$ dentro de $(i,j]$. Es posible porque $j-i\ge K/(4R)$. En la unión tomamos las componentes de filas consecutivas. Hay a lo sumo $R$ componentes y cada una tiene entre $q$ y $Rq$ filas.

En una cadena óptima original fijamos los cortes antes y después de cada componente. Las posiciones correspondientes tienen módulo $\le R^4$ por (4). Fuera de las componentes se conservan las marcas porque están en el tubo, y dentro se sustituye la cadena por la óptima de la segunda realización a esos mismos cortes. El tramo original era óptimo entre los cortes, por sustitución, aunque bastaría mayorarlo por ese óptimo. Como los centros son idénticos en los dos cálculos y la parábola es la misma, por (6) la pérdida total dividida por $s_K$ es a lo sumo
$$
               2R(E^{-4}+C R(2R^{-29})^{1/3}\log^2 R)=o(R^{-6}).
$$
No se exigen vínculos entre las dos realizaciones en las componentes. Dentro de cada una la ley original y la ley de reemplazo no se condicionaron a los cortes elegidos. Se invierten los papeles, así que la diferencia tiene esta cota absoluta en todo (3), lo cual incluye la afirmación para $\mathcal H$.

La comparación simultánea entre las realizaciones se sostiene en el evento en que valen la viabilidad usada, (4) y (6) en cada una. Son propiedades de los relojes. En ventanas deterministas acotadas se expresan mediante las listas finitas de marcas y pruebas sobre los extremos, los cortes y las interpolaciones en las filas. Para la medibilidad en la completación basta la proyección de los datos de una violación con esas variables en espacios euclídeos. Así la cota de probabilidad en el acoplamiento auxiliar da la cota anunciada para los relojes solos.

## 4. Altura en los relojes originales

Para $z=(x,s;y,t)\in\mathcal D_R$ tomamos $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$. La pareja de niveles para las visitas de comparación es $i-1,j$, con posiciones
$$
       X=\frac{Ts+\tau x-(i-1)\ell}{w},\qquad
       Y=\frac{Tt+\tau y-j\ell}{w}.
$$
Incluso con las unidades más generales de §1 se cumplen los márgenes de (3) para estos datos. La duración nominal es comparable con $(j-i+1)\ell$ y todas las cajas nominales y perturbadas están en una ventana de grado fijo en $\ell$ después de trasladar el origen. En cada realización se aplica [61, (1)] como en [87, §4] entre intervalos exterior e interior a las perturbaciones. El costo en crudo para pasar de cualquier perfil a las visitas en las puntas nominales cerradas es a lo sumo $C\log(2+\ell)$ con probabilidad de fallo $O_A(\ell^{-A})$ simultáneamente, para todo $A>0$ fijo eligiendo la constante. Este precio dividido por $\sigma$ es $o(R^{-6})$. Al comparar las dos realizaciones se cancela incluso la diferencia determinista entre los centros de las visitas y del campo reiniciado. Usando el resultado de §3 y $s_K/\sigma\le2$ se obtiene (2).
