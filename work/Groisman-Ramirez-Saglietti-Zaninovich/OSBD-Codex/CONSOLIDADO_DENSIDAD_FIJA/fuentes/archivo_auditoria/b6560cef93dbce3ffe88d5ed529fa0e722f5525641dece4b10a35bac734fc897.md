# Segunda lectura de N210 · Tasas, precio móvil e identificación del perfil

**Dictamen al 15 de diciembre de 2026, Santiago.** Verifico [N210](../alternativas/potencia.md), líneas 5–148, desde [N201](../alternativas/continuar.md), en particular 16–21, 174–194, y las premisas anteriores del núcleo especificadas aquí. Se obtienen las cuatro cotas de (Tasas-interiores), la ley de la pareja y (Lista-amplia). No encontré una objeción sustantiva. Conviene precisar en la línea 39 que el acoplamiento puntual se hace **al tiempo de ensayo** y en la línea 63 elegir también el presupuesto menor que $1/1000$. El precio, los sitios y las escalas pueden variar determinísticamente en los rangos dados. La uniformidad en precio es de las estimaciones, sin suceso de éxito simultáneo sobre un continuo de equilibrios.

Los §§1–4 son la revisión. Los §§5–9 contienen **propuestas para segunda lectura**. En particular el §6 obtiene la comparación gaussiana directamente en las alturas puntuales por transporte a lo largo de la característica. El §7 recupera mejores exponentes para la curvatura. Los §§8–9 dan una versión cuantitativa de (Est) y una prueba de (Tubos) para OSBD desde la malla física. Ninguna propuesta es necesaria para el dictamen. La revisión es interna y no certifica de nuevo cada premisa anterior a N201 ni identifica por sí sola la ley del paisaje.

## 1. Leyes, etiquetas y continuidad al cambiar el precio

Trabajo con $r$ en un compacto interior, ampliado finitas veces dentro del intervalo de precios, $c=v'(r)$, $j_v=v(r)$, $\eta_i=h_{i-1}-h_i$, $S_n=h_0-h_n$. La ley ordinaria $P$ a tiempo determinista usa el equilibrio causal $\mu_r$ y los relojes futuros independientes. En $\lambda=P\otimes\#(di)\otimes du$, $u<0$, las alturas se calculan sin las inserciones virtuales. Escribo $I=I_{0n}$, $B=B_{0n}$, $Y_n=(I,B)$, $M_n=\int I\,d\lambda$ y $d\nu_n=I\,d\lambda/M_n$. En toda composición uso $H=-\infty$ sin acceso. El piso $H^+$ se obtiene antes de centrar y no sirve para componer. Referencias 01.5–22, 03.20–28, 09.19–33,53–57, 17.3–18,75–111, 34.3–19.

**N210.23–37.** Se tiene $0\le B\le2I$, $I\in\frac12\mathbb N_0$, $M_n\in[j_v/2,C]$, $j_v\ge1$. El indicador de $I>0$ es el del contacto de 15.171–186. La desintegración de 49.16–33 es respecto de la ley marcada de $G_j$, cuya densidad en el exterior de una celda fija es $m_C/M_n$ respecto de $P$. Escribiendo $K$ para el núcleo de la pareja y $\pi_{n,r}$ para su ley, por convexidad de la variación total en N201.174–180 se tiene
$$
 d_{\rm TV}(\pi_{n,r},\pi_{n',r})\le Cn^{-\epsilon},\qquad
 E_{\nu_n}d_{\rm TV}(K_{j_0,n},\pi_{n,r})\le Cn^{-\epsilon}.
$$
En la segunda desigualdad fijo la primera muestra y promedio la segunda, independiente y de tamaño $n$. Para cualquier $m\ge n$ se compara por $n,2n,\ldots,2^k n\le m<2^{k+1}n$ con un último paso admisible. La suma está acotada por $Cn^{-\epsilon}/(1-2^{-\epsilon})$ más ese último costo. La completitud en $\ell^1$ preserva positividad y masa uno. La misma prueba para $M_n$ usa N201.186–189. Si $\pi_r$ es el límite, la distancia de la ley conjunta de $G_{j_0},Y_n$ al producto de **la ley marcada de $G_{j_0}$** por $\pi_r$ es exactamente la integral de la distancia de los núcleos. La sección donde $K_{j_0,n}(\{y\})>\pi_r(\{y\})$ es medible por numerabilidad y realiza el supremo.

Para $Z_*=B/(2I)$ en el soporte de $\nu_n$, $E_{\nu_n}Z_*=j_v/(2M_n)$ por 17.100–106. Su media pasa al límite por acotación. Además
$$
 \int e^{d\sqrt I}\,d\pi_{n,r}
 \le 2\int \mathbf1_{\{I>0\}}m_i^2 e^{dm_i}\,d\lambda\le C
$$
disminuyendo el exponente de (Contacto). El límite conserva la cota por truncación. Una comparación de expectativas para cada etiqueta escalar con una constante uniforme, por sí sola, no habría autorizado intercambiar el supremo sobre pruebas y la esperanza condicional. Aquí se dispone de (Par-potencia).

**N210.39–43.** Sea $\Delta=|r-s|$ y usemos $A',n,T$ de esa línea. Por 22.29–45,
$d n^{1/(2\Theta)}\le T_n\le C n^{1/(2\theta)}$, $1/(2\Theta)>1$. En [N192](../alternativas/tres_filas.md), 19–24,126–136, tomo $L=n^\xi$ con $0<\xi<\min(1/2,A'-1/(2\theta))$. En el éxito $|u|\le T$ y $|i|\le |cu|+Ln\le3T$ para ambas leyes, a sus propios centros. Los dos descartes de masa cuestan $O(n^{-\epsilon'})$. En cada punto determinista $(i,u)$ del rectángulo acoplo los gradientes a $u-$ en orden e independientemente de los relojes posteriores comunes. El desacuerdo en $[-6T,6T]$ cuesta $\le C T\Delta$ por integralidad y medias. Por 01.9–15, los dos conos ordinarios hasta $u$ tienen alcance $\le4T$ salvo costo $C e^{-dT}$. En el éxito la lista de alturas necesarias a $u-$ incluye los dos conos y $i-1,i,i+1$, toda en el intervalo de acuerdo hasta constante aditiva. Las dos inserciones y todos los premios futuros de 09.19–33 dan entonces la misma pareja, incluidos los accesos cruzados faltantes. Si se acoplara en $-T$ haría falta controlar también los antecesores hacia atrás de las tres filas del ensayo.

Para $|\psi|\le1$ se comparan $I\psi(Y_n)$, con valor cero si falta el contacto. Por $I\le m_i^2$, 07.88–92 y Cauchy–Schwarz a punto determinista, tras multiplicar por el volumen se paga
$$
 C n^{-\epsilon'}+ C T^2\big((T\Delta)^{1/2}+e^{-d'T}\big).
$$
Se tiene $T\asymp\Delta^{-1/10}$ y $T^{5/2}\sqrt\Delta=O(\Delta^{1/4})$. Tomar $\psi=1$ controla los denominadores. El piso $M_n\ge1/2$ y la aproximación a $\pi_r,\pi_s$ dan la continuidad Hölder en variación total. Se compararon integrales de fondo ordinario. Condicionar primero en un punto escogido bajo $\nu_n$ podría destruir el costo de desacuerdo.

## 2. Índices pequeños y función exterior

**N210.58–63.** El cambio de banda requiere repetir los argumentos de frecuencia. El rango literal $[N/4,N/2]$ de 44.5 no contiene los nuevos índices cuando $b$ es pequeño. Para $N=\log_2 n$, $N'=\log_2 n'\in[N,N+1]$, $a=b/2$, $0<b<2/5$, los enteros entre $\lceil a(N+1)\rceil$ y $\lfloor bN\rfloor$ están en las dos bandas $[aN,N/2]$ y $[aN',N'/2]$. Verifiqué los siguientes usos del extremo inferior.

1. En 41.3–35,53–90,110 se permite cualquier banda fija de exponentes positivos, ampliable en un número fijo de índices. En 42.20–45, 43.82–111 se admite $[a,1/2]$ porque $1/2<1/(2\Theta)$. La escala de prueba de la pérdida sigue siendo $2^j$. En (Volumen) la distancia al presente domina $4S$ uniformemente, con $S=2^j/c$. Se tiene $B_j\gtrsim n^{a\theta}$ aun en el primer índice, necesario al fijar $w_*$ en 43.90.
2. En 44.5–32, $S\gtrsim n^a$, $R\gtrsim n^{2a\theta}$, $cS=2^j$ y $d_j$ son enteros pares a $n$ grande. El anidamiento y el conteo de descendientes sólo usan $R_{2t}/R_t$ separado de uno a $t$ grande y (Reloj). Cada celda tiene volumen $Sd_j\le C n^{(1+2\Theta)/2}$. Para [N207](../alternativas/masa_local.md), 7–19,169–189, se puede tomar $m=n$, un exponente de volumen mayor y $0<\delta<a\theta$. La caja de renovación desplaza la transversal en a lo sumo $2n^\delta$, dentro del margen espacial $\ge R/2$, y temporalmente cabe en $3S/2$. Se recorta a la precisión deseada con (Zona-potencia) y después se sube el orden de la cota por celda. El corte de $w_C$ de N201.27–39 se conserva.
3. En 44.68–83,102–121 y N201.41–43, a centro entero y escala fijos hay a lo sumo cuatro celdas durante $l+1$ unidades, $l\le\log n$, por $l+1<S$ y $c(l+1)<d_j$. El corte 2 queda al menos $3S/2-1\ge2^j$ después de la separación. El corte 3 sigue antes de $s+4S$. Las coronas se agrupan con las mismas ventanas de razones fijas. El descarte de una opción cercana para premios se hace por candidata antes de exigir dos buenas. La unión en candidatas preserva la independencia entre coronas al agrupar por corona. En N192.12–17,103–121 se toma $l=\lfloor a_0\log n\rfloor$ con $a_0$ fijo tan pequeño que $e^{C l}n^{-\kappa}$ conserve una potencia inversa. El rectángulo de tres filas cabe en todos los recintos y los datos exteriores se conservan.
4. En 45.7–42, 46.15–70, 47.18–27 y 48.4–19 sólo se precisan los umbrales uniformes de $S$ y $qS$, una vez elegidos los parámetros. En N201.61–87 el radio de las operaciones es $O(N)$ y $q_l S\gtrsim n^a$, incluso en la última prueba. Así $B_S\gtrsim q_l^{-\theta}$, $R=B_S^2$ y los costos $1/B_S+q_l^{-\theta}/R=O(q_l^\theta)$ caben en las tolerancias. La unión ordinaria de fallos de las hijas conserva su costo $C_h q_l^{h-1-2\Theta}$. La desigualdad condicional se obtiene contra todo indicador exterior de la madre como en N201.78–87.
5. Elijo $\eta<\min(1/1000,(b-a)/32)$ y reduzco los presupuestos de cada tamaño para medirlos con $N$. El margen de $j_0-j_b-4\eta N$ es al menos $3(b-a)N/8-O(1)$ y $j_b-j_1\ge(b-a)N/2-O(1)$. Se fija $K$ después de las constantes de empalme y antes del umbral de $n$. La torre de N201.142–151 se aplica a las listas completadas, sin condicionar en las frecuencias ni en la llegada a una profundidad. En 153–172 ambos costos siguen siendo de potencia inversa, con exponente dependiente de $b$. El límite $\pi_r$ es el mismo, pues las leyes de $Y_n$ no dependen del índice inicial.

Estas cuentas coinciden con [N211](continuar.md), 28–52, con el redondeo inferior de N210. No se obtiene uniformidad cuando $b$ depende de $n$ y tiende a cero.

**N210.65–83.** Elijo $0<\xi<\min(1/2,1/(2\Theta)-1)$ en (Zona-potencia) y $A'>1+1/(2\theta)$. Salvo costo marcado de potencia inversa, $n\le-u\le n^{A'}$, $|i-cu|\le n^{3/2}$, como en 51.12–18. En cada celda determinista que toca esa ventana, $t_+<0$ y $t_+-t_-=4S=O(n^b)$. Los relojes anteriores a $t_-$ determinan las diferencias de alturas en él. Omitir en toda la recta los anillos hasta $t_+$ y propagar por los relojes posteriores produce un test exterior. Se decide si la celda está en la lista, sin consultar la posición del punto en ella.

Para cada fila determinista $z$ el máximo de los aumentos entre cortes en la base del cono hacia $z$ domina el cambio de altura a ancla común, por 01.17–22. En $P$ la base es independiente de los aumentos y tiene cardinal medio $1+|t_+|$. Por 08.51–55 el momento $p$ del máximo cuesta $\le C_p n^{A'+bp}$, acotando su potencia por la suma. Jensen con $\alpha_z=L_z/\sum L_k$ da la misma cota para el promedio del máximo sin dependencia del diámetro ni cardinalidad. Como $b<\zeta$, superar $n^\zeta$ cuesta cualquier potencia inversa aun tras unir en las celdas. El paso a la integral de $I$ en la ventana usa Cauchy–Schwarz a punto fijo y volumen $O(n^{A'+3/2})$. Se toma el orden después de fijar ese volumen y el de la lista de celdas. Se obtiene
$$
 E_{\nu_n}|F-\widehat F|\le Cn^{-\epsilon'}\|F\|_\infty+n^\zeta\sum L_z .
$$
Si todos los costos son cero, $F$ es constante. Para los demás casos, poniendo $R$ igual al lado derecho más $Cn^{-\epsilon}\|F\|_\infty$, (Marcas-potencia) da
$$
 |E_{\nu_n}[\psi(Y_n) F]-\pi_r(\psi)E_{\nu_n}F|\le C R .
$$
Con $\psi=Z_*$ se puede sustituir $\pi_r(Z_*)$ por $j_v/(2M_n)$ al mismo costo. En 17.75–98 se incluyen $0,n$ si faltan, con costo cero. Así $|E_{\nu_n}F-E_PF|\le C(R+\sum L_z)$ porque $j_v\ge1$. El reemplazo de $M_n$ termina (Lista-amplia).

Si el test se diera sólo en alturas enteras, la extensión a alturas reales usada en (Unidad) conserva los costos. Para el vector de alturas $x$ se toma el ínfimo, sobre $y$ entero, de $F(y)+\inf_t\sum_z L_z|x_z-y_z-t|$, recortado a $[-\|F\|_\infty,\|F\|_\infty]$. Es invariante por traslación real, tiene los costos pedidos y coincide con $F$ en el retículo porque para datos enteros el mínimo en $t$ se alcanza en una mediana ponderada entera.

## 3. Del transporte de ventanas a la varianza

**N210.88–107.** Con $\zeta=1/4$ y $n^{4/5}\le D\le C_A n$, $D^{-d_{1/4}}\le n^{-4d_{1/4}/5}$ y $D^{1/4}\le C'_A n^{1/4}$. Esto da la cota de N210.90–92. Para $\ell=\lfloor n^{\delta_0}\rfloor$ y $G$ de 52.46–55, el cambio de la media al desplazar una fila es $-Y(A_i+1)/(\ell\sqrt n)$. En segunda norma vale $O((\ell n)^{-1/2})$. El reemplazo por $Y(A_i)$ paga dos bordes. En la escala de $cn$ de 52.58, Taylor cuesta $C D_G(\ell^{-1}+\sqrt n/\ell)$. En 29.75–89 con $\phi=\partial_iG$, las sumas de las normas de derivadas quedan dentro de $D_G$. Los errores adicionales, divididos por $C D_G$, son
$$
 \sqrt n\,\ell^{\Theta-1}
 +\ell^{\Theta-1/2+e_0}+\ell^{-1}
 + n^{-1/2}(1+\ell^{\Theta-1}).
$$
Para la pareja $i,j$ el costo en todas las alturas de $\partial_{ij}G(Q)$ está acotado por $n^{-1/2}\sum_k\|\partial_{ijk}G\|_\infty$. Los contactos cercanos en las dos ventanas son a lo sumo una fracción $C n^{4/5}/\ell$, incluso si se solapan. Basta 17.100–106 para ellos. Se recupera exactamente la lista de exponentes de N210.104–106, todos positivos por 22.40–45. En particular $\delta_0(1-\Theta)-1/2<\delta_0-1/2$ cubre el costo de bordes.

En el sufijo desplazado $J$ las parejas internas se cancelan por antisimetría. Con hueco $\ge\ell$ las cruzadas tienen signo $-1$, de modo que la invariancia $\sum_j\partial_{ij}G=0$ da $+\partial_J^2G$. El coeficiente al dividir por $cn$ es $M_\infty/(cn)=\chi/(2n)$. Taylor en una normal de varianza $\chi/n$ común al sufijo cuesta $C D_G n^{-3/2}$. Hay $O_A(n)$ pasos y $\le m\ell$ de hueco menor que $\ell$, en los que basta el costo $C D_G/n$. Promediar el test por las normales posteriores no aumenta ninguna norma de derivada. Telescopando como en 52.84–111 se obtiene N210.100 también para sitios repetidos o a ambos lados de cero.

**N210.109–114.** En 53.11–20 la interpolación de ambas leyes cuesta $O_A(P^{-1/4})$ por 16.63–68 y los momentos gaussianos. Sustituir los $m=O_A(P)$ valores por medias cuesta $O_A(P\sqrt{\ell/n})$. La convolución de desviación $P^{-2}$ preserva la invariancia, tiene error $O_A(P^{-1})$ y da $D_G\le C_A P^9$. Con $P=\lceil n^\rho\rceil$ basta cualquier exponente positivo menor que
$$
 \min\{\rho/4,\ (1-\delta_0)/2-\rho,\ \rho,\ e_1-9\rho,\ 1-\delta_0-10\rho\}.
$$
El rango de $\rho$ propuesto lo permite. En $A=1$, $B_n^r(1)=-(S_n-nr)/\sqrt n$. El test del cuadrado cortado en $U^2$, $U=2n^{e_2/4}$, tiene norma y constante Lipschitz $\le U^2$. El error es $O(U^2 n^{-e_2}+U^{-2})=O(n^{-e_2/2})$. Acoplando a dos precios en orden, la diferencia de las variables centradas tiene primera norma $\le2\sqrt n\Delta$ y cuarta acotada. En norma dos el exponente de la primera es $1/3$. Con $n=\lceil\Delta^{-1}\rceil$ se obtiene el costo $C\Delta^{1/6}$ en la diferencia de varianzas, además de los dos errores de aproximación. Esto justifica $e_3$ y el paso al precio móvil. La cota de (IB) se entiende contra el browniano a $\chi(r_n)$, y para comparar con el de $\chi(r)$ debe sumarse $C_A|r_n-r|^{e_3}$.

## 4. Ventana creciente y recuperación del segundo orden

**N210.118–131.** En 54.7–35, $H=n^{-1/2}$, $t=n/w_H(r)$, $m=\lfloor ct\rfloor$. Al precio $r_z=r+Hz$ se toma la entrada ordinaria independiente de la semilla, centrada a **su propio precio**. El máximo con inclinación $-zi/n$ satisface
$$
 Q(z)=E X(z)+z(m-ct)/n,\qquad
 Q(z)=\frac{v(r_z)-v(r)-cHz}{H w_H(r)}.
$$
El redondeo es lineal en $z$. Por 22.5–25,29–52, $B_t(r_z)\asymp\sqrt n$ y $|m-tv'(r_z)|\le n+1$ para $|z|\le1$. La cota de tránsito a la fila de llegada se completa con la diferencia inicial a distancia $\le n+2$ por 16.3–10. Se obtiene $\sup_{|z|\le1}\|X(z)\|_p\le C_p$ y probabilidad $\le C_p L^{-p}$ de un óptimo fuera de $[-nL,nL]$ para cada $z$ fijo. La sustitución por el máximo en esa ventana con piso $-L$ cuesta en el evento malo a lo sumo $|X(z)|+L$. Cauchy–Schwarz y el aumento de los órdenes dan costo medio $O_p(L^{-p})$ para cada orden. Ninguna de estas cotas invoca un puente de radio creciente.

Verifico la propuesta [N196](integral_segundas.md), 182–191. Para un $z$ determinista y cada origen con acceso, $X(z)\ge A_i+B_n^{r_z}(i/n)-zi/n$. El acceso y $A_i$ sólo usan la semilla $\mathscr S$. Condicionar en ella, usando la media cero de la entrada centrada, e intersectar en las filas numerables da $\sup_i(A_i-zi/n)\le E[X(z)\mid\mathscr S]$. Si hace falta se trabaja primero en el evento de acceso y con $|A_i|$ acotado, agotando luego. Por Jensen condicional $\|F(-z\,{\rm id})\|_p\le L+\|X(z)\|_p$ incluso cuando falta todo acceso desde la ventana. Fuera de $[-1,1]$ la finitud se propaga desde cero con constante Lipschitz $L$.

Condicionalmente en la semilla se resta $F(-z\,{\rm id})$. La función de la entrada $U$ en $[-1,1]$ tiene constante $\sqrt L$ y módulo $\le\sqrt L\|U\|_\infty$. Se corta en $\pm L^2$ a costo $O_p(L^{-p})$ en ambas leyes por los momentos del supremo, tomando el orden suficientemente alto. Como $L$ es entero, $B_n(y)=\sqrt L B_{nL}(y/L)$ exactamente para la misma entrada interpolada. El cambio de ley se paga en el **compacto fijo** con $C L^2 (nL)^{-e_2}$, por independencia del futuro. Cambiar $\sqrt{\chi(r_z)}$ por $\sqrt{\chi(r)}$ en un mismo browniano cuesta $C\sqrt L n^{-e_3/2}$ por el piso de $\chi$. Con $d_*<\min(1,e_2,e_3/2)/2$, $0<\alpha<d_*/4$, $L=\lceil n^\alpha\rceil$, $p>d_*/\alpha$, los cuatro costos de N210.127–129 dan $O(n^{-d_*})$.

**N210.133–148.** En 54.78–109 la proyección de la entrada gaussiana sobre su pendiente entre $-L,L$ tiene varianza $\chi/(2L)$ y covarianza $y\chi/(2L)$ con el valor en $y$, también a $y<0$. El residuo independiente da una mezcla de segundas derivadas con medida positiva de masa $\le2L$. En $|u|\le L$ el cociente de densidades se controla por $|\log(G_V(z-u)/G_V(-u))|\le C L^2z_0$, y en el resto ambas contribuciones cuestan $\le C L^{3/2}e^{-dL^3}$. El recorte inferior es una opción constante de pendiente cero y conserva convexidad.

Con $n=\lfloor h^{-2+2b_*}\rfloor$ se tiene $n\ge h^{-1}$, $z_0=h\sqrt n\asymp h^{b_*}$ y $L^2 z_0\le C h^{b_*-4\alpha}$. Impongo además $0<\alpha<b_*/8$. Para $z_0/2\le z\le z_0$, por 55.4–11,
$$
 A_z=D_z^2 Q(0)=\frac{H}{w_H(r)}D_{Hz}^2v(r)
 \asymp\frac{w_{Hz}(r)}{z w_H(r)}\ge d z^{\beta-1}.
$$
En efecto el numerador de la diferencia segunda de $v$ es $\int_0^{Hz}w_s(r)\,ds$, con la mitad superior comparable por (Radios). Se integra $f''$ contra el promedio triangular. El error aditivo $C n^{-d_*}z^{-2}$ dividido por $A_z$ es $\le C h^{d_*-(\beta+1)b_*}$. La cola gaussiana dividida por ese mismo valor queda dominada por toda potencia. Sólo el error relativo $C L^2 z_0$ multiplica a $D_*=f''(0)$. Así $|A_z-D_*|\le C h^{e_4}(A_z+D_*)$ con el $e_4>0$ propuesto. Para $Ch^{e_4}<1/2$ esto fuerza $D_*>0$. Tanto $D_*$ como $H/w_H$ son comunes a toda la octava, lo cual permite comparar logaritmos sin conocer $w_H/H$.

La cola de errores diádicos desde $h$ es $\le C h^{e_4}/(1-2^{-e_4})$. La comparación en cada intervalo $[h/2,h]$ da el mismo límite para todos los pasos. Se parte de un paso fijo donde el logaritmo es acotado por continuidad y convexidad estricta en el compacto. Exponenciando queda el piso positivo y la tasa uniforme. El telescopio de 55.55–64 identifica el límite con $v''$ al integrar entre cualesquiera dos precios. Sólo ahora se usa la cota de secantes de $v'$ para la constante $C/h$ de $D_h^2v$ en el centro. El exponente $e_4/(1+e_4)$ de N210 es válido. La inversa $R=(v')^{-1}$ es localmente Lipschitz y $G''(c)=-1/v''(R(c))$. Ninguna deducción anterior utilizó (CU), la presión ni la identificación del paisaje.

## 5. Propuestas de simplificación para las marcas

### 5.1. Un costo lineal en el desacuerdo de las entradas

Sean $\epsilon_M>0$ un exponente común para las aproximaciones a $M_\infty,\pi_r$ de §1, $\kappa_Z>0$ el de (Zona-potencia) y $a_*=1/(2\theta)$. En el acoplamiento causal ordenado de 03.20–28 pongo
$$
 L=n^{\epsilon_M/\kappa_Z},\quad T=C_* n^{a_*}L,\quad
 \mathcal D=\{-T/2\le u<0,\ |i|\le3T\}.
$$
Para $C_*$ grande, el descarte de ambas masas vale $O(n^{-\epsilon_M})$. Sea $E$ el desacuerdo de algún gradiente a **$-T$** en $[-6T,6T]$. Cuesta $\le CT\Delta$ y se lee en los relojes hasta $-T$ comunes a las dos construcciones. En cada una aplico N207.7–19 a $\mathcal D$ y $U=\{t>-T\}$, con $m=n$, exponente de volumen mayor que $2(a_*+\epsilon_M/\kappa_Z)$ y radio $n^\delta<T/2$. Así
$$
 \int_{\mathcal D} I\,\mathbf1_E\,d\lambda\le C T\Delta+C_p n^{-p}.
$$
Para cada punto determinista de $\mathcal D$ exijo además alcance $\le 2T$ en los conos de $0,n$ desde cero hasta $-T$ y en los de $i-1,i,i+1$ desde $u$ hasta $-T$. La excepción ordinaria cuesta $Ce^{-dT}$ y su masa integrada $C T^2 e^{-d'T}$. En los éxitos las entradas necesarias para los máximos ordinarios y para las inserciones se leen dentro del intervalo de acuerdo. Se obtiene, primero para las masas contra $|\psi|\le1$ y después para las normalizaciones,
$$
 |M_\infty(r)-M_\infty(s)|+d_{\rm TV}(\pi_r,\pi_s)
 \le C(n^{-\epsilon_M}+n^{a_*+\epsilon_M/\kappa_Z}\Delta).
$$
Equilibrar los dos términos da el exponente $\epsilon_M/(a_*+\epsilon_M/\kappa_Z+\epsilon_M)$. Aquí se mejoró el costo de la discrepancia mediante el exterior único. El control exponencial ordinario se usó sólo para los cinco conos a punto fijo.

### 5.2. Conservar la banda de N201 para $\zeta=1/4$

Con $j_0=\lfloor2N/5\rfloor$ se pueden omitir los relojes de la losa y sumar una misma constante $\lfloor4S j_v\rfloor$ a todas las entradas propagadas desde $t_-$. Por invariancia la constante no cambia la prueba. La diferencia real en la fila $w$ de $t_+$ tiene ahora norma $p$ acotada por $C_p(1+\sqrt S)\le C'_p n^{1/5}$ por 16.3–10. En la cuenta de §2 basta sustituir $b$ por $1/5$ en el exponente del momento. Queda (Lista-amplia) a $\zeta=1/4$ usando sólo los índices originales de N201. Es suficiente para toda la identificación de §§3–4 y para la variante de §6. La traslación adicional a lo largo de la característica de [N195](integral_factorizar.md), 294–313, permite bajar aún a cualquier $\zeta>2\Theta/5$ con esos índices.

Se puede conservar todo el exponente de (Par-potencia) en el término que multiplica a $\|F\|_\infty$. El recorte superior de la edad y el de la transversal se piden con $L=n^b$ para $b$ tan grande como requiera el exponente buscado en (Zona-potencia). Los volúmenes siguen siendo polinómicos. Para el borde reciente uso directamente $I>0$. Por 09.19–33 se requieren acceso de $i$ a 0 y de $i+1$ a $n$. Así $i\le0$ y el cono de $n$ a edad $-u\le n/2$ debe alcanzar $n-1-i$. A $n$ grande el costo es $\le C e^{-d(n+|i|)}$ por la cola de Poisson. Por Cauchy–Schwarz a punto fijo con $I\le m_i^2$, sumar en $i\le0$ e integrar hasta edad $n/2$ da $C e^{-d' n}$. Los cortes de las celdas restantes siguen antes de cero. De este modo la omisión de la losa sólo añade términos de la precisión deseada y la pérdida explícita por los costos Lipschitz.

### 5.3. El perfil entero de un compacto bajo la marca

La prueba de (Lista-amplia) admite un test conjunto $F(Y_n,h)$ acotado, invariante por constantes en las alturas y con los mismos $L_z$ para cada etiqueta. En el paso exterior el error se domina simultáneamente en cada etiqueta. Dado $G_{j_0}$, se aplica la variación total del núcleo a $y\mapsto\widehat F(y,h)$ calculado desde ese dato. Se vuelve al perfil verdadero con el mismo error y se usa el resultado de §2 sin etiqueta para $\overline F(h)=\int F(y,h)\,d\pi_r(y)$. Después de dividir por $M_n$ queda
$$
 |E_{\nu_n}F(Y_n,h)-E_P\overline F(h)|
 \le C n^{-d_\zeta}\|F\|_\infty+C n^\zeta\sum_zL_z .
 \tag{1}
$$
Si hiciera falta se reduce $d_\zeta$ para incluir la tasa de $M_n$. No se suma el error en los átomos.

Sea ahora $F(y,f)$ medible, de módulo $\le1$ y 1-Lipschitz en $f\in C[-A,A]$ en norma supremo para cada $y$. Para la malla de 53.11 de $P_0=\lceil n^\rho\rceil$ nodos salvo factor fijo, sea $\mathscr I$ la interpolación lineal con esos nodos. En $P$, por 16.63–68, la media de $g(f)=\min(2,\|f-\mathscr I f\|_{[-A,A]})$ en $B_n^r$ es $O_A(P_0^{-1/4})$. El test $g/2$ es Lipschitz con constante $\le C_A$ para la métrica local de 17.117 pues sólo usa $[-A-1,A+1]$. Por (Perfil-directo), 17.117–133, con $l=\lceil C_0\log n\rceil$, $C_0$ grande, en $\nu_n$ el costo es
$$
 C_A(\log n)^3(P_0^{-1/4}+n^{-1/2}\log n)+O(n^{-1}).
$$
En la malla, (1) con $\zeta=1/4$ cuesta $C_A(n^{-d_{1/4}}+P_0 n^{-1/4})$, contando también el ancla. Con $\rho=1/8$ y la tasa ordinaria $e_2$ se obtiene para cualquier $e<\min(e_2,d_{1/4},1/32)$
$$
 \sup_F\left|E_{\nu_n}F(Y_n,B_n^r)
 -\int E F(y,\sqrt{\chi(r)}\mathcal B)\,d\pi_r(y)\right|
 \le C_{A,e} n^{-e}.
 \tag{2}
$$
Esto da la pareja de marcas y el perfil del fondo bajo la ley de área, con independencia en el límite. No da variación total entre perfiles continuos. A $n$ fijo el perfil interpolado es afín en cada celda y el browniano no lo es casi seguramente.

## 6. Propuesta de identificación directa por transporte de un intervalo

La idea es mover simultáneamente el bloque donde se suma la actividad y todas las filas del test a velocidad $c$. Así se puede ensayar sobre alturas puntuales y conservar el tamaño del error de tránsito. Se llega a una identidad de integración por partes gaussiana en una lista cualquiera de incrementos. El cálculo hasta (4) también funciona antes de comparar masas.

### 6.1. Transporte a lo largo de la característica

Sea $A=(a,b]\cap\mathbb Z$, $|A|\le C_D n$, $X(A)=\sum_{i\in A}(f_i-j_v)$, $Y(A)=\sum_{i\in A}(\eta_i-r)$ como en 29.3–8. El equilibrio es ordinario. Fijo
$$
 T=n/c,\quad q(t)=\lfloor ct\rfloor,\quad t_k=k/c,\qquad
 Z_i(t)=h_{i+q(t)}(t)-h_i(0)+r q(t)-j_v t .
$$
Por 19.16–26 y 22.40–52 se tiene $\|Z_i(t)\|_p\le C_p n^\Theta$ para $0\le t\le T$ a cada fila y tiempo deterministas. En particular
$$
 Y(A+q(t),t)-Y(A,0)=Z_a(t)-Z_b(t).
$$
Sumando los cambios de altura en las filas móviles entre los tiempos $t_k$ y en cada traslado se obtiene exactamente
$$
 \sum_{i\in A} Z_i(T)
   =\int_0^T X(A+q(t),t)\,dt+\mathcal M_A(T)
        -\sum_{k=1}^n Y(A+k,t_k).
 \tag{3}
$$
En el salto espacial de $i+k-1$ a $i+k$ se agrega $-\eta_{i+k}(t_k)+r$. No hay anillo en esas fechas deterministas. La martingala compensa los anillos con amplitud $f_{i+q(t)}(t-)$ en cada tramo. Es de cuadrado integrable por 07.88–92 y la finitud de las filas y del plazo. La última traslación en $T$ está incluida.

Sea $W(t)$ la lista de incrementos con ancla móvil,
$$
 W_l(t)=\frac{h_{x_l+q(t)}(t)-h_{q(t)}(t)+r x_l}{\sqrt n},
 \qquad x_l\in\mathbb Z,\quad |x_l|\le D n,\quad 1\le l\le m .
$$
Escribo $W=W(0)$, $C_j(\phi)=\sum_{l_1,\ldots,l_j}\|\partial_{l_1\ldots l_j}\phi\|_\infty$ para $j\ge1$. Sea $\phi$ de clase $C^1$ con $C_1(\phi)$ finito. Multiplico (3) por $\phi(W)$ y tomo esperanza. La martingala no contribuye. Al reemplazar cada $Y(A+k,t_k)$ por $Y(A,0)$ y pagar la suma de los $Z_i(T)$, el error total dividido por $T$ es $\le C_D n^\Theta\|\phi(W)\|_2$. El factor de $Y$ es $n/T=c$.

En la integral reemplazo $\phi(W)$ por $\phi(W(t))$. En norma dos el cambio vale $\le C n^{\Theta-1/2}C_1(\phi)$ pues cada diferencia de entradas es $(Z_{x_l}(t)-Z_0(t))/\sqrt n$. Por 28.60–81 la segunda norma de $X(A+q(t),t)$ es $\le C_{\epsilon,D} n^{1/2+\epsilon}$. Las expectativas después del cambio son independientes de $t$ por estacionariedad espacial y temporal. Resulta
$$
 \left|E[(X(A)-cY(A))\phi(W)]\right|
 \le C_{\epsilon,D}\left[n^\Theta\|\phi(W)\|_2+
             n^{\Theta+\epsilon} C_1(\phi)\right].
 \tag{4}
$$
No se exigió una cota para el supremo en $t$ de los errores de tránsito.

El mismo cálculo reemplaza la prueba de (Sustitución), 29.10–63, si se desea conservar la ruta de las ventanas. Se toma $T=\ell/c$, $|A|=\ell$, $q(T)=\ell$ y se trasladan todas las ventanas de $Q$ en (Ventanas) por $q(t)$. Cada media cambia, salvo una constante común, en una media de $Z_i(t)/\sqrt n$. El error es
$$
 C_\epsilon\left(\ell^\Theta\|\phi\|_\infty+
 \ell^{\Theta+1/2+\epsilon}C_1(\phi)/\sqrt n\right).
$$
La constante común desaparece por invariancia. El argumento utiliza únicamente 16, 19, 22, 28 y la dinámica ordinaria en este punto.

### 6.2. Integración por partes en las alturas puntuales

Fijo $\zeta=1/4$ y $d=d_{1/4}>0$ como en (1), reduciéndolo si hace falta para que $d<1$ y $d\le\epsilon_M$. Para la matriz
$$
 \Sigma_{ik}=\frac{\chi(r)}{2n}
     (|x_i|+|x_k|-|x_i-x_k|),\qquad \chi(r)=2M_\infty(r)/c ,
$$
afirmo, para cualquier $0<u<\min(d,1/2-\Theta)$ y $\phi$ de clase $C^2$ con primeras y segundas derivadas acotadas,
$$
 \left|E[W_i\phi(W)]-\sum_k\Sigma_{ik} E\partial_k\phi(W)\right|
 \le C_{D,u}\left[
 n^{-u}(\|\phi(W)\|_2+C_1(\phi))+n^{-1/4} C_2(\phi)\right].
 \tag{5}
$$
La constante no depende de la longitud de la lista.

Para $x_i\ne0$ tomo $A=(\min(0,x_i),\max(0,x_i)]\cap\mathbb Z$, $s_i=\operatorname{sgn}(x_i)$. Entonces $W_i=-s_iY(A)/\sqrt n$. Uso (4) con $\epsilon$ tal que $1/2-\Theta-\epsilon>u$. Para cada $a\in A$ aplico (Flujo), 17.46–71, a $\Phi(h)=\phi(W)$. Incluyo la fila $a$ entre los argumentos de costo cero si faltaba. La derivada en la altura $h_b$ es
$$
 \partial_{h_b}\Phi=n^{-1/2}\sum_k
       (\mathbf1_{x_k=b}-\mathbf1_{0=b})\partial_k\phi(W).
$$
En la integral terminal reemplazar $\int_0^{f_a}\Phi(h+w e_a)\,dw$ por $f_a\Phi(h)$ cuesta en media a lo sumo
$$
 C n^{-1/2}\sum_k(\mathbf1_{x_k=a}+\mathbf1_{0=a})
                        \|\partial_k\phi\|_\infty .
$$
Sumando en $a$ y dividiendo por $\sqrt n$ cuesta $C C_1(\phi)/n$. El resto de segundo orden por fila es $\le C C_2(\phi)/n$ y en total después de dividir, $\le C_D C_2(\phi)/\sqrt n$.

Para $a\ne b$ escribo $J_{a,b}(F)=\operatorname{sgn}(a-b)\int I^\circ_{ab} F\,d\lambda$, con $J_{a,a}=0$. El término principal de $E[W_i\phi(W)]$ es
$$
 -\frac{s_i}{cn}\sum_k\sum_{a\in A}
 \left[J_{a,x_k}(\partial_k\phi(W))-J_{a,0}(\partial_k\phi(W))\right].
$$
En $J_{a,b}$ uso (Lista-amplia) a distancia $l=|a-b|\ge1$. La sustitución por $\operatorname{sgn}(a-b) M_\infty E\partial_k\phi(W)$ cuesta
$$
 C l^{-d}\|\partial_k\phi\|_\infty+
       C l^{1/4} n^{-1/2}\sum_h\|\partial_{kh}\phi\|_\infty .
$$
Para tamaños pequeños se amplía la constante por (Masas). Cada distancia aparece a lo sumo dos veces por $b$. Por tanto después de sumar y dividir por $n$ el costo es $\le C_D(n^{-d} C_1(\phi)+n^{-1/4}C_2(\phi))$. Finalmente
$$
 -s_i\sum_{a\in A}\big[\operatorname{sgn}(a-x_k)-\operatorname{sgn}(a)\big]
 = |x_i|+|x_k|-|x_i-x_k|+O(1).
$$
Se integra el signo en la recta desde cero hasta $x_i$ y se paga a lo sumo una unidad por discontinuidad al pasar a la suma. Para $x_i=0$ toda la fila de (5) vale cero. Esto prueba (5), con los dos signos de los desplazamientos y aun si se repiten filas.

**Consecuencia para la varianza.** Con $\phi(W)=W_k$ se tiene $\|\phi(W)\|_2\le C_D$ por 16.3–10. El término de contacto sólo requiere la tasa de $M_l$ pues la derivada es constante. Por tanto
$$
 \sup_{|x_i|,|x_k|\le Dn}
 |\operatorname{Cov}(W_i,W_k)-\Sigma_{ik}|
 \le C_{D,u} n^{-u},\qquad 0<u<\min(\epsilon_M,1/2-\Theta).
 \tag{6}
$$
No se necesita factorizar con un test aleatorio para esta consecuencia. Antes incluso de conocer el límite de masas, 17.46–55 con $h_0-h_n-rn$ y (4) dan la identidad aproximada
$$
 c\operatorname{Var}S_n
  = 2\sum_{a=1}^{n-1}M_a+M_n+\tfrac12 E f_0^2
       +O_\epsilon(n^{1/2+\Theta+\epsilon}).
 \tag{7}
$$
Para $1\le a<n$ el contacto da $M_a+M_{n-a}$. En $a=n$ la integral terminal lleva $-E f_n^2/2$ y se pasa al otro miembro. Así (7) verifica por separado el signo y el factor dos en (6).

### 6.3. Comparación gaussiana y tasa en el perfil

Sea $Z$ gaussiano centrado independiente de $W$ con covarianza $\Sigma$, es decir, la lista del browniano bilateral multiplicado por $\sqrt\chi$. Para $G\in C_b^3$ derivo $E G(\sqrt t W+\sqrt{1-t} Z)$ en $0<t<1$. La derivada es integrable hasta ambos extremos por la cota de primeras derivadas y las primeras normas de los vectores. A $Z$ fijo aplico (5) con $\phi_i(w)=\partial_iG(\sqrt t\,w+\sqrt{1-t}Z)$. El término principal después de multiplicar por $1/(2\sqrt t)$ cancela el de $Z$ por integración gaussiana por partes, válida también para una matriz singular al escribir $Z$ como imagen lineal de normales independientes. Para los tres errores aparecen respectivamente $1/(2\sqrt t)$, $1/2$ y $\sqrt t/2$. Resulta
$$
 |E G(W)-E G(Z)|
 \le C_{D,u}\left[n^{-u}(C_1(G)+C_2(G))+n^{-1/4} C_3(G)\right].
 \tag{8}
$$

En $[-D,D]$ uso una malla de $m\le C_D P_0$ nodos como en 53.11. El costo de interpolación es $\le C_{\gamma,D} P_0^{-\gamma}$ para todo $\gamma<1/2$, tomando en 16.68 un orden $p$ con $1/p<1/2-\gamma$. El test de las ordenadas tiene constante Lipschitz uno en supremo. Convoluciono con densidades producto suaves de radio $\delta=P_0^{-1/2}$ en cada coordenada, de soporte en el cubo. El error uniforme es $\le\delta$. Para derivar $k\ge1$ veces dejo una derivada como cociente incremental del test de módulo $\le1$ y las otras $k-1$ sobre la densidad, con norma integral $\le C_k\delta^{1-k}$ incluso repitiendo coordenadas. Se obtiene $C_1(G)\le C_D P_0$, $C_2(G)\le C_D P_0^{5/2}$ y $C_3(G)\le C_D P_0^4$. Por (8) el costo total es a lo sumo
$$
 C_{\gamma,D,u}\left(P_0^{-\gamma}+P_0^{-1/2}
         +P_0^{5/2} n^{-u}+P_0^4 n^{-1/4}\right).
$$
Para cualquier
$$
 0<e<\frac16\min(d,1/2-\Theta)
 \tag{9}
$$
se puede tomar $6e<u<\min(d,1/2-\Theta)$, $P_0=\lceil n^\rho\rceil$ con $2e<\rho<\min((u-e)2/5,(1/4-e)/4)$ y $\gamma$ próximo a $1/2$. El margen $9e<1/4$ se sigue de $\Theta>1/3$. Así $d_{\rm BL}\le C_{D,e} n^{-e}$, con el mismo exponente para cada compacto espacial fijo. Las cotas se obtuvieron antes de (CU). Ésta es una ruta que conserva las alturas crudas del equilibrio y prescinde de abrir sucesivamente los huecos de la lista.

## 7. Propuestas para los exponentes de regularidad

### 7.1. La varianza como función del precio

Sin usar §6, el test $f\mapsto\cos f(1)$ de norma y constante Lipschitz uno en 53.4–10 da, por el acoplamiento ordenado de §3,
$$
 |e^{-\chi(r)/2}-e^{-\chi(s)/2}|
 \le C(n^{-e_2}+\sqrt n\,\Delta).
$$
Como $\chi$ está acotada por arriba, la inversa es Lipschitz en ese rango. Tomando $n=\lceil\Delta^{-1/(e_2+1/2)}\rceil$ se obtiene el exponente $2e_2/(1+2e_2)$ sin truncar cuadrados. Para el propio error de la varianza vale $C(n^{-e_2}U^2+C_pU^{2-p})$ y basta $U=n^{e_2/p}$ para retener cualquier exponente menor que $e_2$.

Con (6) hay una mejora adicional. Para $u<\min(\epsilon_M,1/2-\Theta)$, el test del cuadrado cortado en $U^2$ tiene constante Lipschitz $2U$. Por acoplamiento ordenado y los momentos de 16,
$$
 |\chi(r)-\chi(s)|\le C_u n^{-u}+C U\sqrt n\,\Delta+C_p U^{2-p}.
$$
Tomando $U=n^\xi$ con $\xi>0$ fijo pequeño, $p>2+u/\xi$ y $n=\lceil\Delta^{-1/(u+1/2+\xi)}\rceil$ se obtiene cualquier exponente
$$
 0<e_\chi<\frac{2u}{1+2u}.
 \tag{10}
$$
En particular, para todo $e$ de (9) podemos pedir $e_\chi>2e$ pues se puede elegir $u>6e$.

### 7.2. Conservar el exponente de aproximación de las diferencias segundas

Este argumento sólo usa el resultado revisado de N210. Si $\|D_h^2 v-\lambda\|_\infty\le C h^\gamma$ en una ampliación compacta con $0<\gamma<1$ y $\lambda=v''$, la identidad exacta
$$
 4 D_{2h}^2v(r)=D_h^2 v(r+h)+2 D_h^2 v(r)+D_h^2 v(r-h)
$$
da $|\lambda(r+h)-2\lambda(r)+\lambda(r-h)|\le C' h^\gamma$. Para $\Delta_h f(r)=f(r+h)-f(r)$ se tiene $2\Delta_h=\Delta_{2h}-\Delta_h^2$. Itero hasta que $2^k h$ esté entre dos constantes positivas dentro del margen de ampliación. El término final cuesta $O(2^{-k})=O(h)$ y la serie de errores vale $\le C h^\gamma\sum_{j\ge0}2^{j(\gamma-1)}$. Así $\lambda$ es Hölder del mismo exponente $\gamma$. En N210.148 se puede conservar $e_4$ íntegro para $v''$ y $G''$.

### 7.3. Aproximar a orden superior después de obtener el piso

Sea $e_2$ cualquier exponente uniforme para el perfil en $[-1,1]$ y $e_\chi$ uno de continuidad de $\chi$. Propongo, con las mismas premisas sin suponer (CU),
$$
 v'',G''\in C^\gamma_{\rm loc},\qquad
 |D_h^2 v(r)-v''(r)|\le C_\gamma h^\gamma,\qquad
             0<\gamma<\min(1,2e_2,e_\chi).
 \tag{11}
$$
Primero se hace la comparación **relativa** de §4 y se obtiene el piso positivo y el techo de $v''$. El siguiente argumento mejora el exponente una vez establecidas esas dos cotas. Sin §6 se puede usar el exponente del coseno de §7.1. Con §6 se admiten todos los $\gamma<2e$ para $e$ de (9).

En la misma notación de §4 tomo $\gamma/2<d_0<\min(1,e_2,e_\chi/2)$. Para $L=\lceil n^\alpha\rceil$ y todo $\alpha>0$ fijo suficientemente pequeño, la suma de N210.127–129 queda acotada por $C_\alpha n^{-d_0}$. Basta $2\alpha<e_2-d_0$, $\alpha/2<e_\chi/2-d_0$, $p>d_0/\alpha$. La representación de 54.78–96 da para cada entero $m\ge2$
$$
 \|f^{(m)}\|_\infty\le 2L\|G_V^{(m-2)}\|_\infty
           \le C_m L^{(m+1)/2}
$$
por cambio de variable $\sqrt V\,x$ con $V\asymp L$.

Elijo $0<b<1$ tan pequeño que $(2+2d_0)(1-b)>2+\gamma$. Luego fijo $m\ge4$ tan grande que $2(1-b)+bm>2+\gamma$ y reduzco $\alpha$ hasta que además
$$
 2(1-b)+bm-\alpha(1-b)(m+1)>2+\gamma .
$$
Para $h>0$ pequeño pongo $n=\lfloor h^{-2+2b}\rfloor$, $H=n^{-1/2}$, $z=h/H\asymp h^b$. Se tiene $mz\le1$. De la definición de $Q$ y $w_H\le C H$, ya demostrado en §4,
$$
 \begin{aligned}
 |\Delta_h^m v(r)|
 &=H w_H(r)|\Delta_z^m Q(0)|\\
 &\le C_m H^2\big(n^{-d_0}+z^m L^{(m+1)/2}\big)
 \le C_{m,\alpha} h^{2+\gamma}.
 \end{aligned}
$$
La diferencia de orden $m$ de la parte afín es cero. El costo del reemplazo por $f$ usa la suma $2^m$ de los coeficientes absolutos, fija al enviar $h$ a cero. La cota para la diferencia de $f$ se obtiene integrando su derivada $m$ veces.

Detallo el descenso de orden para no requerir un criterio externo. Para la traslación $E_h f(r)=f(r+h)$ se tiene
$$
 \Delta_{2h}^j=(1+E_h)^j\Delta_h^j
             =2^j\Delta_h^j+P_j(E_h)\Delta_h^{j+1},
 \qquad P_j(X)=\frac{(1+X)^j-2^j}{X-1}.
$$
Si la diferencia de orden $j+1$ es $O(h^{2+\gamma})$, se despeja la de orden $j$ y se itera por pasos dobles hasta un radio fijo pequeño. El último término es $O(h^j)$ por acotación de $v$ y los intermedios suman $O(h^{2+\gamma})$ porque $\sum_{k\ge0}2^{-k(j-2-\gamma)}<\infty$ para $j\ge3$. Se reduce levemente el compacto en cada uno de los finitos descensos y se elige el radio final para que las traslaciones de esos polinomios quepan en la ampliación. Así los órdenes tres y cuatro cuestan $O(h^{2+\gamma})$.

Por $4h^2(D_{2h}^2v(r)-D_h^2v(r))=\Delta_h^4v(r-2h)$ se suman las diferencias diádicas hasta $v''$ con costo $O(h^\gamma)$. Además $h^2(D_h^2v(r+h)-D_h^2v(r))=\Delta_h^3v(r-h)$. Queda (11) por triangular, inversa y reciprocidad. La primera aplicación de §4 es indispensable en esta prueba para el techo de $w_H/H$ y el piso del límite. Una cota de diferencias de orden alto aislada permitiría, por ejemplo, curvatura nula en el centro de un polinomio de cuarto grado.

## 8. Propuesta para (Est) con entrada browniana a tiempo finito

Esta consecuencia usa los resultados de N210, 24.3–19, 61.5–35, 70.13–26 y 74.5–26,45–75. Sean $e_2,e_\chi,\gamma>0$ exponentes de perfil, continuidad de $\chi$ y de $v''$ respectivamente. Basta la tasa del perfil en $[-1,1]$. Tomo $S$ grande, $|u|\le1$, precio $r$ determinista en el compacto, $\sigma^3=v''(r)\chi(r)^2/2$, $\tau=2\sigma^2/\chi(r)$. Pongo
$$
 N_S=\tau S^{2/3},\quad x_i=i/N_S,\quad y_j=(j-cS)/N_S,\quad
 r'=r-\frac{2u\sigma}{\tau S^{1/3}} .
$$
Sea $\beta$ browniano bilateral de varianza 2 por unidad, independiente de los relojes de $(0,S]$. Para una entrada $F$ uso las salidas linealmente interpoladas en la malla de $y_j$,
$$
 (\mathcal T_S F)(y_j)
 =\max_{i\in\mathbb Z}\left\{F(x_i)
  +\frac{H_{0,S}(i,j)+r(j-i)-S v(r)}{\sigma S^{1/3}}\right\}.
$$
Con $V_S^\beta=\mathcal T_S(\beta+2u\,{\rm id})$, afirmo para todo $D<\infty$ y
$0<\lambda_*<\min(2e_2,e_\chi,\gamma,1)/3$ que
$$
 \begin{aligned}
 |E V_S^\beta(0)-u^2|&\le C S^{-\lambda_*},\\
 d_{\rm BL}\big(\mathcal L(V_S^\beta-V_S^\beta(0)),
                 \mathcal L(\beta+2u\,{\rm id})\big)_{[-D,D]}
              &\le C_D S^{-\lambda_*}.
 \end{aligned}
 \tag{12}
$$
La primera línea conserva el nivel absoluto. Ambas son uniformes en $r,u$ deterministas. La segunda compara las leyes de incrementos sin imponer independencia respecto de la entrada real.

**Entrada.** Sea $F_S$ la interpolación de $(h_i^{r'}(0)+ri)/(\sigma S^{1/3})$ con $h_0^{r'}(0)=0$, en equilibrio ordinario a $r'$ independiente de la semilla. Escribo $U_S=F_S-2u\,{\rm id}$ y $V_S=\mathcal T_S F_S$. Para $L\ge1$, $m=\lceil L N_S\rceil$, en $[-L,L]$ se tiene exactamente
$$
 U_S(x)=\frac{\sqrt m}{\sigma S^{1/3}}
                 B_m^{r'}(N_S x/m).
$$
El cambio a $\sqrt{\chi(r')}\mathcal B$ en $[-1,1]$ cuesta $C\sqrt L\,m^{-e_2}$ en distancia acotada Lipschitz. Por escala browniana la varianza por unidad resultante es $\chi(r')\tau/\sigma^2$, a distancia $O(S^{-e_\chi/3})$ de 2. Usando un mismo browniano el costo adicional es $C\sqrt L S^{-e_\chi/3}$. Así, aun condicionando en los relojes futuros para elegir una prueba con las mismas cotas,
$$
 d_{\rm BL}(\mathcal L(F_S),\mathcal L(\beta+2u\,{\rm id}))_{[-L,L]}
 \le C\sqrt L\left(S^{-2e_2/3}+S^{-e_\chi/3}\right).
 \tag{13}
$$

**Orígenes y niveles.** Para $|y_j|\le D+1$, $|j-v'(r')S|\le C_D S^{2/3}$ por las secantes ya obtenidas. En la entrada inclinada se cumple exactamente
$$
 2u x_i+\frac{\mathcal H_r(i,0;j,S)}{\sigma S^{1/3}}
 =\frac{\mathcal H_{r'}(i,0;j,S)}{\sigma S^{1/3}}
    +\frac{S(v(r')-v(r))-(r'-r)j}{\sigma S^{1/3}} .
$$
El último término está acotado por $C_D$ por Taylor. En las unidades propias de $r'$ el extremo de llegada pertenece a un compacto fijo. Por 24.7–19 usando el peso de salida y las unidades de 61.5–11, el primer término de la derecha es $\le C_D W_*-d |x_i|$ para una variable $W_*\ge1$ de todos los momentos uniformes. La penalización proviene de la oscilación transversal, que domina el módulo del comienzo menos una constante. En cada salida hay también un camino con premio normalizado $\ge-C_D W_*$ y $|x_i|\le C_D W_*$, sumando los controles de los dos signos para el camino de (Conexión).

Para $U=U_S$ o $U=\beta$ la variable $\sup_x|U(x)|/(1+|x|)^{3/4}$ tiene todas las normas uniformes. En radios $2^k$ el máximo tiene norma $p$ a lo sumo $C_p 2^{k/2}$ por 16.3–10 y el mismo cálculo para el browniano. La suma de los cocientes en las coronas converge. El crecimiento de potencia $3/4$ queda dominado por el descuento lineal. El camino de (Conexión) da un piso de módulo acotado por un polinomio en estos controles. En consecuencia, simultáneamente en las salidas del compacto, el máximo de los módulos de los valores y el radio de **todos** los orígenes ganadores tienen todos los momentos, para ambas entradas. Esto evita una unión costosa en los $O(S^{2/3})$ destinos. Los competidores sin acceso siguen valiendo $-\infty$.

**Salida.** Restrinjo a $|x_i|\le L$ y fijo valor cero en toda fila sin acceso desde esa ventana, condición determinada por la semilla. Dada la semilla es una aplicación 1-Lipschitz de la entrada a la salida interpolada en el compacto. Los valores completos y recortados coinciden salvo probabilidad $C_p L^{-p}$ por la cota simultánea anterior. De (13) resulta
$$
 d_{\rm BL}(\mathcal L(V_S),\mathcal L(V_S^\beta))_{[-D,D]}
 \le C_{D,p} L^{-p}+C\sqrt L(S^{-2e_2/3}+S^{-e_\chi/3}).
$$
Restar el valor en cero multiplica la constante a lo sumo por dos. Para las medias se trunca la evaluación en cero entre $\pm U_0$ y se paga $C_p U_0^{1-p}$ con los momentos de las salidas completas. Tomo $L=U_0=S^\alpha$ con $\alpha$ suficientemente pequeño para que $3\alpha/2+\lambda_*<\min(2e_2,e_\chi)/3$ y después $p$ grande. Así el reemplazo de la entrada cuesta $O_D(S^{-\lambda_*})$ en ambas pruebas.

Por estacionariedad del equilibrio a $r'$, los incrementos de $V_S$ anclados en cero tienen la ley de $F_S(\cdot+\delta_S)-F_S(\delta_S)$, $\delta_S=\{cS\}/N_S$. Es el cambio de origen desde la fila $\lfloor cS\rfloor$ con interpolación lineal. Por (13) a radio fijo y los incrementos estacionarios del browniano inclinado queda la segunda línea de (12). Para el nivel, interpolo las medias a las dos filas vecinas y se cancela el término de redondeo,
$$
 E V_S(0)=\frac{S[v(r')-v(r)-c(r'-r)]}{\sigma S^{1/3}}
 =\frac{2\sigma v''(r)}{\tau^2}u^2+O(S^{-\gamma/3})
 =u^2+O(S^{-\gamma/3}).
$$
Esto concluye (12). Con la lectura a la fila inferior de 74.66–75 el error de la media aumenta en $O(S^{-2/3})$.

Para aplicar esta versión a una sección límite basta tomar la entrada browniana independiente del campo completo y aproximar el máximo en un compacto de orígenes, pasando después al límite en el radio con el control precedente y (Par). En un número fijo de destinos la malla de entrada se hace densa y la de salida sólo mezcla las dos filas adyacentes, con el mismo límite por continuidad local y acceso simultáneo. Las medias pasan por integrabilidad uniforme. Esto da (Est) sin transportar la independencia de una entrada de equilibrio a través de una interpolación temporal. La tasa de (12) corresponde a ese ensayo de equilibrio en la malla. No demuestra una tasa al paisaje, (Adj) ni (Tubos).

## 9. Propuesta para (Tubos) en OSBD mediante el operador restringido

Aquí se puede aprovechar la localización del §8 sin identificar en las copias secciones enteras del núcleo. Me refiero a la propiedad de 70.27–32 para una sección subsecuencial $B$ de OSBD, en cada escala física $S\to\infty$ de 74.22–26. El argumento no requiere la mejora de exponentes de §§5–7 y sólo precisa la curvatura y las cotas bilaterales de las unidades ya obtenidas. El tratamiento de la referencia en 75.3–52 queda separado.

**Control directo en la escala física.** Fijo $y\in\mathbb R$, $j=\lfloor cS+N_S y\rfloor$, $N_S=\tau S^{2/3}$ y
$$
 X_{S,y}=(\mathcal T_S\beta)(y_j)-\beta(y),\qquad
 z(w)=\frac{i(w)-cw}{N_S},\qquad
 R(\pi)=\sup_{0\le w\le S}|z(w)-y|
$$
para cada camino hacia $j$, incluyendo ambas caras de las marcas. Ahora el eje de 24.3–19 es $N_S y+cw$ y se usa el peso de la punta final. Su posición normalizada es de módulo $\le1/R_S$, con $R_S=B_S^2$ de (Reloj). Por 61.5–11, $N_S/R_S$ y $B_S/(\sigma S^{1/3})$ están entre cotas positivas locales y la oscilación domina $d R(\pi)-C$. El premio centrado y dividido por $\sigma S^{1/3}$ de todo camino es por tanto $\le C V-d R(\pi)$, con $V\ge1$ de todos los momentos uniformes. Por (Conexión) hay un camino con premio $\ge-C V$ y $R(\pi)\le C' V$. Los controles son uniformes en el eje determinista, trasladando por un entero si se requiere.

Sea $U_y=\sup_x|\beta(x)-\beta(y)|/(1+|x-y|)^{3/4}$. Sus momentos son uniformes en $y$ por incrementos estacionarios y coronas. El valor de cada candidato con su entrada reanclada es a lo sumo
$$
 C V-d R(\pi)+U_y(1+R(\pi))^{3/4}
 \le C'(1+V+U_y^4)-d R(\pi)/2 .
$$
El competidor de (Conexión) da el piso $-CV-U_y(1+C'V)^{3/4}$. Se sigue, para cada $p>0$,
$$
 \sup_{S\ {\rm grande},\,r\in K,\,y\in\mathbb R}
 E\left[|X_{S,y}|^p+\sup_{\pi\ {\rm ganadora}} R(\pi)^p\right]\le C_{p,K}.
 \tag{14}
$$
La cota vale por destino, incluida la elección del origen por el máximo con $\beta$. El conjunto de caminos candidatos está definido por el cono de alcance finito. No se usa un control simultáneo en todos los centros.

**Un espacio compacto para los auxiliares.** Para $D\ge1$ fijo, sea $\mathcal E_D$ el espacio de las funciones de $C([-D,D])$ a $[-D,D]$ de constante Lipschitz a lo sumo uno. Lo identifico con sus valores en una parte densa numerable de ese espacio de entrada. Las desigualdades Lipschitz en todos los pares definen un cerrado en el producto numerable de intervalos compactos, y cada elemento del cerrado se extiende de manera única por continuidad. Así $\mathcal E_D$ es compacto metrizable. Si $F_m\to F$ en esta topología y $f_m\to f$ uniformemente, $F_m(f_m)\to F(f)$ por aproximación de $f$ en la parte densa y las constantes uniformes.

Para cada $y$ en una lista determinista finita, defino $\xi_{S,y}\in\mathcal E_D$ mediante
$$
 f\longmapsto
 \left[\max_{\pi:\, R(\pi)\le D}
 \left\{f(z(0)-y)+
 \frac{W(\pi)+r(j-i(0))-Sv(r)}{\sigma S^{1/3}}\right\}\right]_{[-D,D]} .
$$
Aquí $W(\pi)$ es el premio sin centrar y los corchetes proyectan al intervalo indicado. Si no hay camino admisible asigno cero. Se miran sólo las marcas en el conjunto determinista $|(i-cw)/N_S-y|\le D$, $0<w\le S$. En efecto los caminos restringidos cobran cada marca en la fila posterior y no pueden saltar usando una fila externa. Las dos caras y la posición en los tramos entre marcas se verifican con la lista finita de marcas del recinto. El máximo de funcionales de evaluación de constante uno y el recorte conservan la constante. Las evaluaciones en la parte densa son medibles. Para grupos de centros separados a distancia mayor que $2D$ los conjuntos de relojes son disjuntos y los grupos de auxiliares son independientes. Toda la familia y el campo se construyen independientemente de $\beta$.

Con $f_y(w)=\beta(y+w)-\beta(y)$, $|w|\le D$, si $|X_{S,y}|\le D$ y un ganador queda en el tubo hay igualdad $\xi_{S,y}(f_y)=X_{S,y}$. Por (14)
$$
 P\{\xi_{S,y}(f_y)\ne X_{S,y}\}\le C_{p,K}D^{-p}.
 \tag{15}
$$

**Paso al límite.** Extraigo conjuntamente la sección interpolada del campo, los auxiliares de toda la lista y el browniano independiente. El ajuste de la sección es el de 26.12–29, 61.50–67 y 74.22–26. Los auxiliares viven en un producto finito compacto. Las independencias entre grupos y la independencia respecto de $\beta$ pasan a las leyes límite. La evaluación $\xi_{S,y}(f_y)$ pasa por la continuidad anterior. Para pasar también $X_{S,y}$ se restringe primero su origen a $|x_i-y|\le L$ con $L$ fijo. Por acceso simultáneo y aproximación uniforme en probabilidad por la sección interpolada, el máximo crudo en la malla con $y_j\to y$ tiene el límite del máximo continuo restringido. Si excepcionalmente faltara todo acceso se puede asignar cualquier valor fijo en el máximo restringido. La restricción se quita por (14) a $S$ finito y por (Par) y el crecimiento browniano en el límite. Las aproximaciones valen conjuntamente con los auxiliares porque sus errores de probabilidad sólo usan las marginales. Se obtiene $X_{S,y}\Rightarrow X(y)=B\beta(y)-\beta(y)$ en esta convergencia conjunta.

Por Portmanteau para el abierto de discrepancia en las dos variables reales, (15) da $P\{\xi_y(f_y)\ne X(y)\}\le C_{p,K}D^{-p}$. Así $\widehat X(y)=\xi_y(f_y)$ cumple (Tubos) con una sola ley conjunta por lista, independiente de la entrada antes de evaluar los auxiliares. No hay factor por cardinalidad en la probabilidad por destino. La extracción se hace para cada lista y $D$, tal como pide 70.32. La escala de la losa se fija antes de pasar al límite y las constantes de (14) son independientes de esa escala. Se obtiene la propiedad de las corrientes necesaria para 70, sin pretender la coincidencia más fuerte de secciones completas en (Copias) de 75.64–72.

## 10. Versiones y alcance del control

Fechas de modificación en Santiago, UTC−03. Las referencias del tipo 52.46–55 corresponden al número de capítulo y a las líneas del archivo numerado. Las claves de [VERSIONES](../VERSIONES.tsv) se cotejaron con los SHA-256 recalculados sobre los bytes de las fuentes. La versión revisada de la candidata es N210. Los desarrollos adicionales de §§5–9 no están incorporados en ese archivo.

| Clave | Fuente | Líneas relevantes | Modificación local | SHA-256 |
|---|---|---|---|---|
| N017 | [prueba/01_modelo.md](../prueba/01_modelo.md) | 5–22 | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [prueba/03_equilibrio.md](../prueba/03_equilibrio.md) | 3–28, 67–69 | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N031 | [prueba/07_encaje.md](../prueba/07_encaje.md) | 88–92 | 2026-12-14 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N033 | [prueba/08_umbral.md](../prueba/08_umbral.md) | 51–55 | 2026-12-14 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N036 | [prueba/09_intercambio.md](../prueba/09_intercambio.md) | 19–33, 53–57 | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N058 | [prueba/15_aristas.md](../prueba/15_aristas.md) | 171–186 | 2026-12-14 19:32:24 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N055 | [prueba/16_difusivo.md](../prueba/16_difusivo.md) | 3–10, 45–49, 63–68 | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N059 | [prueba/17_contactos.md](../prueba/17_contactos.md) | 3–18, 46–111, 115–133 | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N063 | [prueba/19_replicas.md](../prueba/19_replicas.md) | 16–26 | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N068 | [prueba/22_escalas.md](../prueba/22_escalas.md) | 3–52 | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N071 | [prueba/24_tramos.md](../prueba/24_tramos.md) | 3–19, 64–67 | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N181 | [prueba/26_cuatro.md](../prueba/26_cuatro.md) | 3–29 | 2026-12-14 23:35:59 | `e0820c710d43634e6716f08f8dbe462d9742ec22f23a66d3beee89ce21dda3e8` |
| N082 | [prueba/28_mezcla.md](../prueba/28_mezcla.md) | 60–81 | 2026-12-14 21:00:53 | `820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7` |
| N086 | [prueba/29_ventanas.md](../prueba/29_ventanas.md) | 3–89 | 2026-12-14 21:08:21 | `d862fd27913b5f9c2ee6c4e200e4b464d3a3348791b3f7c16da050c59769bbed` |
| N111 | [prueba/34_palabra.md](../prueba/34_palabra.md) | 3–19 | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N122 | [prueba/41_coronas.md](../prueba/41_coronas.md) | 3–35, 53–90, 110 | 2026-12-14 21:57:42 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| N126 | [prueba/42_cambio.md](../prueba/42_cambio.md) | 20–45 | 2026-12-14 22:00:49 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| N128 | [prueba/43_recuperar.md](../prueba/43_recuperar.md) | 82–111 | 2026-12-14 22:04:55 | `7c0974aa6037936780e10124a2ed88c67db18ee6dfd209f14cc50216302b6384` |
| N129 | [prueba/44_datos.md](../prueba/44_datos.md) | 3–48, 68–83, 102–121 | 2026-12-14 22:08:29 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| N131 | [prueba/45_sustitucion.md](../prueba/45_sustitucion.md) | 7–42, 54–62 | 2026-12-14 22:12:13 | `e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d` |
| N133 | [prueba/46_conectores.md](../prueba/46_conectores.md) | 15–70 | 2026-12-14 22:15:16 | `56a738f6d3dae2844efdcfa7eef9c36cdabf96e7ffd69320cfa3256d75d3c5f2` |
| N134 | [prueba/47_hileras.md](../prueba/47_hileras.md) | 18–27 | 2026-12-14 22:16:16 | `fb2469c572d3d46228a27c75de17a7ad7f8e6ccf04efb7ca584673eebc56973b` |
| N135 | [prueba/48_empalme.md](../prueba/48_empalme.md) | 4–19 | 2026-12-14 22:16:43 | `e671d5d1fe6297008f62c0a82cf97a4945c1433e7e96a033718e65d6b46cdcb7` |
| N199 | [prueba/49_masas.md](../prueba/49_masas.md) | 16–33, 74–94 | 2026-12-15 00:08:28 | `cdde76311dd53ed211c062c50a3ca3278118e1f70a868d8f5d4877a747e8aa16` |
| N148 | [prueba/50_acoplar.md](../prueba/50_acoplar.md) | 4–33, 40–58 | 2026-12-14 22:32:02 | `c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7` |
| N143 | [prueba/51_factorizar.md](../prueba/51_factorizar.md) | 4–52 | 2026-12-14 22:26:10 | `f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b` |
| N144 | [prueba/52_abrir.md](../prueba/52_abrir.md) | 3–111 | 2026-12-14 22:30:17 | `da6a27a6cc74151042307a23432ba12936991b6364111b8417c4a0317c387cc3` |
| N145 | [prueba/53_browniano.md](../prueba/53_browniano.md) | 4–49 | 2026-12-14 22:30:50 | `b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47` |
| N149 | [prueba/54_curvatura.md](../prueba/54_curvatura.md) | 3–109 | 2026-12-14 22:34:49 | `0b4bcebb8463b280fb5f0c2c672e8ba449d8e81abb858033cfffd61bc5e3a5e7` |
| N151 | [prueba/55_cocientes.md](../prueba/55_cocientes.md) | 4–83 | 2026-12-14 22:39:09 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| N168 | [prueba/61_conversion.md](../prueba/61_conversion.md) | 5–35, 50–67 | 2026-12-14 23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| N002 | [prueba/70_interfaces.md](../prueba/70_interfaces.md) | 13–32, 55–56 | 2026-12-14 18:03:43 | `1cf4752eab6f1febbb5319c3c21ec7ed2a28599b86b6a87c3f293bd83838843b` |
| N156 | [prueba/74_osbd.md](../prueba/74_osbd.md) | 5–26, 45–75 | 2026-12-14 22:45:07 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| N007 | [prueba/75_tubos.md](../prueba/75_tubos.md) | 3–72 | 2026-12-14 18:24:02 | `b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863` |
| N192 | [alternativas/tres_filas.md](../alternativas/tres_filas.md) | 5–24, 103–136 | 2026-12-14 23:53:32 | `ac5fcbeaf2b047af25ba6d3110380ff0242691e9b9e8e3bcbc4d32bf656de8c1` |
| N207 | [alternativas/masa_local.md](../alternativas/masa_local.md) | 5–19, 169–189 | 2026-12-15 00:31:04 | `eb5cfed1d42cc0d09e7d23b0d9518ed647cf662b7589625a2cea97d3b139dbf1` |
| N201 | [alternativas/continuar.md](../alternativas/continuar.md) | 5–206 | 2026-12-15 00:19:14 | `607b10837aba39d60bf7f2ee356d5eeec47b9c3082759296db4bcc10953a80d5` |
| N210 | [alternativas/potencia.md](../alternativas/potencia.md) | 5–148 | 2026-12-15 00:35:29 | `9628c4d46efd67f90f55fe29265f57d2a3c397c7006cf34d071df803dc560dee` |
| N195 | [lecturas/integral_factorizar.md](../lecturas/integral_factorizar.md) | 133–173, 209–240, 273–315 | 2026-12-15 00:02:59 | `0868097f2fb702d4b7ba3d719c50dd310e7715c40f90496c58a693d6d640ce6c` |
| N196 | [lecturas/integral_segundas.md](../lecturas/integral_segundas.md) | 110–135, 178–245 | 2026-12-15 00:06:30 | `1a3124b1336eb23aa80e866f117349c3b3baad9a95205ad33ff329c9a40c8505` |
| N211 | [lecturas/continuar.md](../lecturas/continuar.md) | 7–52, 155–211, 213–241 | 2026-12-15 00:37:08 | `91194eb30717138f137f532239d6b2668bc097303022ed3d43994994c66c68bd` |
