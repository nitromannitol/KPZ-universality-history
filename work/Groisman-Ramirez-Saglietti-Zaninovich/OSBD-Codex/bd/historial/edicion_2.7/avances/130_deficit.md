# 130 · Módulos simultáneos según el déficit y convergencia de premios

15 de diciembre de 2026, versión 1. BD bilateral clásico, Poisson ordinario independiente unitario por sitio de $\mathbb Z$, adhesión lateral. Datos y leyes de 125 v1 §1. Usamos 001 v2 §1, 109 v1 §2, 119 v1 §§1–5, 124 v1 §§1–4, 125 v1 §§1–5 y 129 v1 §§1–7. Se generaliza el procedimiento de 125 a todas las trayectorias. La convergencia de premios usa el argumento con dos fórmulas del dictamen revisiones/125.md del 15 de diciembre.

## 1. Trayectorias aunque no sean óptimas

Tomemos una losa de longitud $T\ge1$, $q$ en un compacto interior con margen, $c=v'(q)$, $\xi(u)=\pi(u)-cu$, y una ventana $|\xi-b|\le A T^{2/3}$ de centro fijo. Consideremos todas las trayectorias entre dos puntas de esa ventana separadas por al menos $\delta T$, $0<\delta<1$. También admitimos partida libre al comienzo de la losa, llegada en esa ventana con la misma separación, y entrada de recta a precio $q$ de cualquier edad determinista o de equilibrio minimizante de gradiente medio $q$, independiente de los relojes de la losa. Para cada trayectoria sean

* $E\ge0$ su déficit físico, diferencia del premio óptimo y el suyo, incluyendo la altura inicial en el problema libre,
* $P(u)$ su premio acumulado hasta $u$ corregido a precio $q$ como en (907), sin la altura inicial.

No se asignan trayectorias a parejas inaccesibles. Para $m\ge1$, $l=\max(1,|v-u|)$ y $M(l)=m+\log(T/l)$ usamos $R(l)=l^{2/3} M(l)^{1/3}$, $B(l)=l^{1/3} M(l)^{2/3}$ de 125. Con probabilidad de fallo $\le C e^{-dm}$ se tiene a la vez en todas las trayectorias y para todos sus cortes
$$
 \begin{aligned}
 |\xi(v)-\xi(u)|&\le C\left[R(l)+\sqrt{lE}+M(l)+E\right],\\
 |P(v)-P(u)|&\le C\left[B(l)+M(l)+E\right].
 \end{aligned}
 \tag{945}
$$
Se incluyen ambas caras de los saltos. Las constantes dependen sólo del compacto, $A$ y $\delta$. El déficit puede determinarse después de observar el ambiente.

## 2. Control inicial

Sea
$$
       N(l)=M(l)+E^{3/2}l^{-1/2},\qquad
       R_E(l)=l^{2/3} N(l)^{1/3},\qquad B_E(l)=l^{1/3}N(l)^{2/3}.
$$
Así $R_E(l)\asymp R(l)+\sqrt{lE}$ y $B_E(l)\asymp B(l)+E$. Cuando $N(T)\le\epsilon T$, para $\epsilon>0$ suficientemente pequeño, todas las rutas de §1 satisfacen salvo el fallo permitido
$$
                       |\xi(u)-b|\le C_0 R_E(T)
                       \quad\text{en toda la ruta}.
 \tag{946}
$$
En efecto se ensayan simultáneamente los niveles $r=2^j m$, $j\ge0$ entero, $r\le c_0 T$ de 124 §1. Basta a cada ruta el primero con $r\ge N(T)$, que satisface $r<2N(T)$ salvo igualdad de nivel inicial, y $E\le T^{1/3}r^{2/3}$. Para puntas dadas, por (908) el piso del premio de la ruta es $-C T^{1/3}r^{2/3}$, ajustando $C$ por el déficit. Por (907) se obtiene (946). Para entrada libre comparamos con la fila inicial más próxima al centro transversal $b$. De nuevo (908) da el piso con esa entrada. Para un diámetro en $[2^i C_1T^{2/3}r^{1/3},2^{i+1} C_1T^{2/3}r^{1/3}]$ con $C_1$ grande, (907) exigiría compensar en la entrada al menos $d_1 2^i C_1T^{1/3}r^{2/3}$ aun tras pagar el déficit. El radio inicial respecto de la referencia es a lo sumo $C2^i C_1T^{2/3}r^{1/3}$. Como en 129 §7, (941) paga $\le C e^{-d' 2^i C_1r}$. Los fallos se suman en $i\ge0$ y en $j$ con el coste anunciado.

## 3. Una prueba válida a todos los niveles

Para un subtramo de duración $l=v-u\ge1$ con $N(l)\le\epsilon l$ se tiene $N(T)\le\epsilon T$. Fijemos de momento $K\ge1$. Si
$$
                 |\xi(v)-\xi(u)|\le K R_E(l)
 \tag{947}
$$
y vale (946), la máxima separación del tramo respecto de su cuerda es $\le C_*R_E(l)$ y $|P(v)-P(u)|\le C_K B_E(l)$, salvo los fallos simultáneos que detallamos. $C_*$ se elige antes de $K$ y de $\epsilon$.

En efecto, usamos losas deterministas de largo $2h$ en una malla de paso $h=T2^{-j}$, $j\ge0$ entero con $h\ge1$. Si es necesario se completan las losas con relojes adicionales. Para los tramos con $h/2<l\le h$ probamos todos los niveles $r=2^i M(h)$, $i\ge0$ entero, con $r\le2\epsilon h$. El primero con $r\ge N(l)$ está disponible y satisface $N(l)\le r\le2 N(l)$.

En cada losa ensayamos velocidades $c'$ a paso $h^{-1/3}$ que cubran $|c'-c|\le C K(r/h)^{1/3}$ incluyendo el redondeo. Se elige $\epsilon$ pequeño para mantenerse en el margen. Tomamos la más próxima a la velocidad del tramo, incluida por (947). Los extremos en coordenadas $i-c't$ distan entre sí a lo sumo $h^{2/3}$. Respecto del centro $b+(c-c')a$ con $a$ fecha inicial de la losa de malla, la primera punta dista a lo sumo
$$
                C_0 T^{2/3}r^{1/3}+2h|c'-c|
$$
por (946) y $N(T)\le r$. Cubrimos por centros a paso $h^{2/3}$ y aplicamos (907)–(908) a precio $q'$ dual de $c'$, con $A'=4$, separación relativa $1/4$ y nivel $D r$.
La cantidad de ventanas por $h,r$ es $\le C_{K,C_0}(T/h)^3(1+r)^3$. Se toma $D$ grande, independiente de $K,C_0$, para sumar los fallos $\le C e^{-dDr}$ en ambos índices, pues $M(h)=m+j\log2$. Al final se exige $2D\epsilon\le2c_0$.

El déficit del subtramo para sus propias puntas es $\le E$ por sustitución en la trayectoria original. El precio $q'$ no modifica ese déficit. Por (908) y $E\le l^{1/3}r^{2/3}$ el premio corregido a precio $q'$ tiene módulo $\le C h^{1/3}r^{2/3}$. Entonces (907) controla el diámetro en esa orientación por $C h^{2/3}r^{1/3}$ y por lo tanto la separación respecto de la cuerda. El cambio de centro de premio, si el desplazamiento es $n$, cuesta
$$
     \le |q-q'|\,|n-c'l|+C l|q-q'|^2\le C_K h^{1/3}r^{2/3}
$$
por (793) y $|q-q'|\le C|c-c'|$. Esto demuestra las dos afirmaciones.

Fijamos ahora $K$ suficientemente grande para iniciar (947) en toda duración mayor o igual que la mitad de la de la trayectoria, por (946) y $l\ge\delta T/2$. Exigimos además $2^{2/3}(K/2+2C_*)\le K$, y después elegimos $\epsilon$. Para un tramo con $N(l)\le\epsilon l$ se extiende sucesivamente al doble hasta no poder más dentro de la ruta. En todos los padres sigue valiendo la condición temporal. Descendemos por la cadena. El desplazamiento transversal del hijo se acota por el de la cuerda del padre en la mitad de su duración más dos veces la separación de la cuerda, en total
$$
      (K/2+2C_*)R_E(2l)\le K R_E(l)
$$
por $N(2l)\le N(l)$. Se prueba (947) en la cadena completa y también la cota de premio para el último tramo.

## 4. Los demás tramos

Con fallo $\le C e^{-d(T+m)}$, todas las trayectorias hacia la ventana final usan a lo sumo $C_2(T+m)$ marcas, por espera hasta el final, las $O_A(T+1)$ filas posibles y el cono factorial. Quedan así en un intervalo espacial determinista de largo $C_3(T+m)$. Para cada $h$ de §3 y cada losa de la malla exigimos que toda lista que salga de cualquiera de estas filas tenga a lo sumo $C_4(h+M(h))$ marcas. Se usa espera antes del comienzo real del tramo. El coste por fila es $\le e^{-D'(h+M(h))}$ con $D'$ arbitrariamente grande al aumentar $C_4$. Como $T+m\le(T/h)(h+M(h))$, se pagan las uniones y la suma en $h$ con fallo $\le C e^{-dm}$.

Si $N(l)>\epsilon l$, necesariamente $l\le C_\epsilon(M(l)+E)$. Tomando $h/2<l\le h$ para $l=\max(1,|u-v|)$ se tiene $h+M(h)\le 2l+M(l)$. El largo de listas y el tiempo controlan ambas variaciones en (945) por $C(M(l)+E)$. Los límites laterales incluyen las caras anteriores a los saltos de la ruta. Queda probado (945).

## 5. Convergencia uniforme casi segura del premio

En la realización de 119 y condiciones de (918), la convergencia del premio acumulado normalizado es **uniforme casi segura**. Vale además para trayectorias con déficit $E/D_T\to0$ casi seguramente, en las condiciones de convergencia de trayectorias y unicidad allí indicadas. Usamos entrada afín fresca o equilibrio para la versión de (878), o dos puntas prescritas como en 119 §3. Se permite el movimiento de las puntas en el compacto.

En efecto, escribamos $p_T,r_T$ para las puntas reales elegidas por la trayectoria en coordenadas normalizadas, y $z_T(v)$ para su posición y tiempo a fracción $v$ entre las puntas. El campo $A_T$ de 119 se evalúa con las filas exactas. El premio normalizado sin la entrada a esa fracción difiere a lo sumo en $E/D_T$ de
$$
 \begin{cases}
 A_T(p_T,r_T)-A_T(z_T(v),r_T), &0\le v\le1/2,\\
 A_T(p_T,z_T(v)),&1/2\le v\le1 .
 \end{cases}
 \tag{948}
$$
En la primera línea se resta el déficit entre las puntas y se suma el del sufijo. Ambos están entre cero y $E/D_T$, aun en el problema libre. En la segunda basta el del prefijo. Todas las duraciones normalizadas en el campo están separadas de cero. Las posiciones convergen casi seguramente de manera uniforme, de modo que las consultas quedan en un compacto de la realización con acceso eventual simultáneo. Por convergencia del campo crudo ambas líneas convergen uniformemente casi seguramente y las dos fórmulas límite coinciden donde se superponen por (877). La primera vale cero en $v=0$. Se obtiene (918) con la convergencia indicada.

Para cada $p\ge1$ fijo, si además $E/D_T\to0$ en $L^p$, la convergencia de ambas curvas es en norma $L^p$ de la distancia uniforme. Para verificarlo se toma una losa de longitud $C T$ cubriendo el compacto y se ajustan las constantes de separación y ancho, comenzando en cero en el problema libre. El menor entero $m\ge1$ con las conclusiones de (945) tiene cola exponencial uniforme. Esto se sigue usando el suceso de éxito a cada nivel, sin necesitar que los sucesos sean anidados. Para $1\le l\le C T$ se tiene
$$
       R(l)\le C' T^{2/3}(1+m)^{1/3},\quad
       B(l)\le C' T^{1/3}(1+m)^{2/3},\quad M(l)\le m+\log(C T).
$$
Por (945) y la posición final en el compacto, ambos supremos normalizados se dominan por $C'(1+m+E/D_T)$, absorbiendo $\sqrt{E/D_T}$. En inaccesibilidad se usan las convenciones de 125 §5. Las potencias $p$ de los supremos son uniformemente integrables. Esto da la afirmación, sin requerir momentos de orden superior de los déficits.

## 6. Una estimación simultánea para curvas del paisaje

Fijemos un compacto de puntas de duración positiva en el paisaje. La longitud $\ell_{\mathcal L}(\gamma)$ de una curva continua de tiempo creciente es el ínfimo sobre las particiones finitas de la suma de los valores de $\mathcal L$ entre pares sucesivos. Para una curva de longitud finita entre $p,r$ del compacto, sea $e=\mathcal L(p,r)-\ell_{\mathcal L}(\gamma)$. Tomemos $S\ge1$ mayor que la amplitud temporal del compacto, $\Delta=v-u>0$ y $N_*=m+\log(S/\Delta)$. Con fallo $\le C e^{-dm}$ se tiene simultáneamente para todas esas curvas y sus subintervalos
$$
 \begin{aligned}
  |\gamma(v)-\gamma(u)|&\le C\left(\Delta^{2/3}N_*^{1/3}
                                                +\sqrt{\Delta e}\right),\\
  |\ell_{\mathcal L}(\gamma|_{[u,v]})|
                          &\le C\left(\Delta^{1/3}N_*^{2/3}+e\right).
 \end{aligned}
 \tag{949}
$$

En efecto, usemos en 119 una pendiente fija y las unidades (874). Hay una losa de duración $ST$ y una ventana de §1, ampliando $S$ si es preciso, que cubren el compacto y una vecindad. La probabilidad de éxito de (945) en infinitos índices es por lo menos $1-Ce^{-dm}$. En la realización de convergencia casi segura consideremos cualquier lista finita de puntos en tiempos crecientes con puntas extremas en esa vecindad y cualquier par de índices de la lista. Se redondea a filas y se concatenan óptimos de BD entre puntos consecutivos, con acceso eventual por 119 §2. El déficit normalizado converge a
$$
             \mathcal L(p,r)-\sum_i\mathcal L(p_i,p_{i+1}).
$$
En (945) pasamos al límite por los índices de éxito. En posición se dividen las cotas por $L_T$ y en premio por $D_T$. En particular $E/L_T$ tiende a cero y $\sqrt{T\Delta E}/L_T$ da una constante por la raíz de $\Delta$ por el déficit límite. Se obtiene (949) para la lista y la suma sobre el subintervalo, con ese déficit de lista.

Estas desigualdades para listas son medibles por continuidad usando tiempos y posiciones racionales en el abierto ampliado. En particular valen en un mismo suceso para todas las particiones de cualquier curva. Su déficit de lista no supera $e$ y se pueden usar todas las subdivisiones del arco entre $u,v$. Al tomar el ínfimo queda (949). La finitud de la longitud de un arco también sigue directamente de la del total, completando las particiones por las puntas restantes. Esto extiende el módulo de las geodésicas a un control explícito según el premio perdido.
