# Propuesta de prueba abreviada de la ganancia de caja

2026-12-15 06:37:59 -0300, Santiago de Chile. Versión 1, pendiente de revisión independiente. Retomo la idea de las proyecciones de ceros y la suma de exponentes de [090](../../avances/090_ganancia.md) v1 §§1,3–4, huella `4416067dfbe2`, que indica su inspiración bibliográfica. Hago libres **todos** los destinos, sustituyo la penalización por el desplazamiento de un intervalo ensanchado y elijo la cantidad de repeticiones usando la escala transversal. Se puede omitir la reordenación de [cruce](cruce.md) v1 §6. Basta el déficit medio de dos ofertas. Los pasos comunes con la redacción en curso del capítulo 16 proceden de esa fuente histórica y del intercambio de estas simplificaciones con el coordinador. Esta propuesta no es un dictamen sobre el capítulo.

Insumos del 15 de diciembre, en [capítulos](../capitulos/) 01 §§1–2 (`b51f213a0d4a`), 02 §5 (`d18150afa82c`), 07 §1 (`7fc4bca280d5`), 08 §4 (`f23d729d1219`), 13 §§1–3 (`b38eb503128c`), 14 §§5–6 (`1ee0a1d3db66`) y 15 §§1–6 (`8682ac78f44e`). El suplemento de colas al final se puede separar del resto.

## 1. Una losa y sus límites

BD bilateral clásico en la recta, con relojes ordinarios unitarios de Poisson y los mismos relojes en los retornos. Sea $q$ de un compacto interior con margen, $c=c(q)$, $m_T$ entero más próximo a $cT$, $B_T=\sigma_T(q)$, $L_T=B_T^2$ según (14.6). Escribimos $B,L$ a duración $T$ y
$$
 Z_T(i,j)=H_{0,T}(i,j)+q(j-i)-Tv(q),
$$
con $-\infty$ en falta de acceso. Para $A,D>0$ fijos se quiere, uniformemente para $T$ grande,
$$
   \mathbb P\{\min_{|i|\le A L,\ |j-m_T|\le A L}Z_T(i,j)\ge D B\}
                                            \ge p_{A,D}>0 . \tag{G1}
$$

Interpolamos bilinealmente en las coordenadas $x=i/L,\ y=(j-m_T)/L$ la lectura $Z_T/B$ con piso cero aplicado sólo al núcleo. Por (15.1), en cajas fijas la norma $p$ de un incremento es $\le C_p(|\Delta x|^{1/2}+|\Delta y|^{1/2})$, también entre sitios por linealidad y partición en tramos. El máximo de diferencias vecinas de una red diádica de nivel $k$ cuesta $C_p 2^{k(2/p-1/2)}$. Sumando para $p>4$ con peso $2^{k\gamma}$, $0<\gamma<1/2-2/p$, se controla el módulo de Hölder de orden $\gamma$ por aproximación sucesiva de cada punta. Quedan el ajuste en compactos y los momentos de cualquier orden fijo de los supremos. En compactos hay acceso simultáneo salvo error exponencial. El campo de pares en los mismos relojes difiere en $o_{\mathbb P}(1)$ uniforme local por (15.4).

En cualquier límite $\mathcal H$ tenemos traslación conjunta y simetría $(x,y)\mapsto(-y,-x)$ en ley. Para esta última se traspone el núcleo de pares por inversión temporal, se vuelve al clásico a precio $-q$ y luego se refleja el clásico y se traslada, obteniendo $(m_T-j,m_T-i)$ con la corrección inicial. Basta hacerlo en listas finitas por el ajuste. Los valores están asociados por §1.2, pasando con funciones continuas acotadas crecientes. Vale también para techos en compactos, aproximando con techos en listas finitas de un denso y aproximando las desigualdades no estrictas por funciones continuas decrecientes.

Por (15.5) y (15.6), para $I_a=[a,a+1]$ con índices enteros,
$$
 \left\|\left(\sup_{I_a\times I_b}\mathcal H+|a-b|\right)^+\right\|_p
           \le C_p,\qquad \mathbb E\mathcal H(x,y)<0 .
 \tag{G2}
$$
En la primera cota se amplía la malla en dos sitios y se retira el piso en cada par fijo de celdas antes de pasar al límite. En la segunda se usa integrabilidad uniforme en cada punto. No se requiere todavía varianza positiva.

## 2. Destino libre y precio terminal afín

Supongamos $\mathcal H\le0$ en todas partes casi seguramente. Por (G2) y sumabilidad el campo tiende a $-\infty$ al alejar $y$, uniformemente en intervalos compactos de $x$. Sea $\mathcal Z$ el conjunto cerrado de $x$ donde se alcanza cero para algún $y$. Para un intervalo compacto $I$ de longitud positiva pongamos
$$
   S_I=\sup_{x\in I,\ y\in\mathbb R}\mathcal H(x,y),\qquad
   A_I=\{S_I=0\}=\{\mathcal Z\cap I\ne\varnothing\}.
$$
Para $I=[a,b]$ a izquierda de $J$ con separación positiva probaremos
$$
             \mathbb P(A_I\cap A_J)
                     \le\mathbb P(A_I)\mathbb P(A_J). \tag{G3}
$$

Sea $\epsilon>0$ menor que la separación. Damos ofertas $\lfloor-qi\rfloor$ a los sitios $i$ con $i/L$ en $[a,b+\epsilon]$ o en $J$. En el ensayo $l=0,\dots,M=\lfloor\epsilon L\rfloor$ movemos sólo la primera familia a $i-l$, sumando $ql$ a su precio. Con precio terminal $qj-Tv(q)$ en la regla de pares sean $F_l,G$ los máximos respectivos y $U_{l,z}=\max(F_l,G+z)$.

Sea $S^T_K$ el máximo corregido de pares dividido por $B$, sobre $i/L\in K$ y **todo** destino, sin piso. En los mismos relojes y para cada $l$,
$$
   S^T_I-B^{-1}\le F_l/B\le S^T_{I^\epsilon},
       \qquad S^T_J-B^{-1}\le G/B\le S^T_J ,
       \qquad I^\epsilon=[a-\epsilon,b+\epsilon].
$$
Esto evita incluso extraer un límite del desplazamiento $l/L$. Los tres máximos de intervalos fijos convergen conjuntamente a sus $S_K$. En compactos basta el ajuste y acceso. Fuera de ellos basta (15.5) sumando las colas sobre las celdas de llegada, pues para cualquier $R$ fijo es improbable exceder $-R$ muy lejos, y una oferta de desplazamiento $m_T$ está acotada en probabilidad por (15.1). Además $\mathbb E|S^T_K|\le C_K$. Para la parte positiva se suma con orden mayor que dos. Para la negativa, en fallo de acceso a la pareja de referencia, se usa la espera desde esa partida de coste $O(T)$ sobre un evento exponencialmente pequeño.

En $J_\delta=[-3\delta B,3\delta B]$ con $0<\delta<1$, telescopar da
$$
 \frac1M\sum_{l=0}^{M-1}\int_{J_\delta}
        \mathbb E(U_{l+1,z}-U_{l,z})\,dz
    \le\frac{6\delta B}{M}\mathbb E|F_M-F_0|\le C\delta/\epsilon.
$$
Para un índice determinista que minimice el sumando integrado, sea $\mathcal C_l$ el suceso de destino óptimo común. Entonces a $\epsilon$ fijo
$$
  \lim_{\delta\downarrow0}\limsup_{T\to\infty}
   \mathbb P(\mathcal C_l,\ |F_l|,|G|\le\delta B)=0.
$$
En ese suceso $1/8<F_l-G-z<1/4$ aporta todo un intervalo de longitud $1/8$ en $J_\delta$ para $T$ grande. Una probabilidad $\ge\eta>0$ daría un piso fijo en el sumando por (13.4) con $\lambda=0$ y $\zeta=\eta/8$. Las ofertas iniciales tienen una sola clase de residuos por grupo y al pasar de $l$ a $l+1$ se aplica exactamente esa comparación.

Sin destino óptimo común, las dos ganadoras no se encuentran porque desde un encuentro compartirían un sufijo óptimo al mismo precio terminal. Tampoco pueden saltar en sentidos opuestos en una marca común, pues las dos permanencias e intercambio de sufijos mejorarían la suma. Omitiendo las permanencias derechas de pago cero quedan certificados disjuntos de los excesos $F_l>-\delta B,\ G>-\delta B$ si se dan ambos. Se usa §2.5 agotando cajas finitas porque todo certificado es finito. Las probabilidades de exceder $\delta B$ tienden a cero por el techo supuesto. El evento de los dos excesos sobre $-\delta B$ tiene probabilidad límite inferior al menos $\mathbb P(A_I\cap A_J)$ por las cotas de abajo y el abierto $S_I,S_J>-\delta/2$. Para los factores del producto se usan las cotas de arriba y los cerrados de nivel $-\delta$. Así
$$
 \mathbb P(A_I\cap A_J)\le
    \mathbb P(S_{I^\epsilon}\ge-\delta)\mathbb P(S_J\ge-\delta)
                                        +o_{\delta\downarrow0}(1).
$$
Tomar $\delta\downarrow0$ y luego $\epsilon\downarrow0$ prueba (G3) por el cierre de $\mathcal Z$.

## 3. Contactos entre losas

Por traslación escribimos $p(r)=\mathbb P(\mathcal Z\cap[0,r]=\varnothing)$. Tenemos $p(1)>0$. En efecto, en toda caja fija cada punto tiene probabilidad positiva de valor estrictamente negativo por (G2), y por continuidad lo mismo en algún entorno compacto del punto. Se toma un subcubrimiento finito, añadiendo el techo $-1$ en todas las celdas de llegada muy lejanas a la vez, que tiene probabilidad positiva por (G2). Se multiplican las probabilidades como cota inferior por asociación, incluyendo la intersección numerable exterior por paso al límite.

Por (G3) para los complementos y separación positiva, $p(b+2r)\le p(b)p(r)$ para $b,r>0$. Iterar con $n=\lfloor 1/(2r)\rfloor\ge1$ intervalos de largo $r$ separados por huecos de largo $r$ da
$$
            p(1)\le p((2n-1)r)\le p(r)^n,\qquad 1-p(r)\le C r.
$$
Por simetría vale lo mismo para la proyección terminal. En dos copias independientes la proyección terminal de la primera y la inicial de la segunda no se cortan casi seguramente. Cubrir una unidad por $m$ intervalos de largo $1/m$ cuesta $m(C/m)^2$ y se agota la recta.

Con las dos copias definamos
$$
 V_{abc}=\max_{x\in I_a,y\in I_b,z\in I_c}
            (\mathcal H_1(x,y)+\mathcal H_2(y,z)).
$$
Tenemos $V_{abc}<0$ casi seguramente por compacidad. Además
$$
        a(\lambda)=\sup_a\sum_{b,c\in\mathbb Z}
                         \mathbb E e^{\lambda V_{abc}}\longrightarrow0
                       \quad(\lambda\to\infty).
$$
En efecto, para $\lambda\ge1$ la esperanza se domina por $C(1+|a-b|)^{-3}(1+|b-c|)^{-3}$ por independencia y (G2) separando cada supremo a nivel menos la mitad de su distancia de índices, con el techo cero en el exceso. Por traslación basta $a=0$.

En $2m$ copias independientes la probabilidad de una lista desde $x_0=0$ con suma de premios $\ge-b$ es $\le e^{\lambda b} a(\lambda)^m$ por Markov y suma sobre itinerarios de celdas, de dos en dos. Sin embargo, para $b=Cm^\Theta$, $\Theta=1/(2+\alpha)$ de (14.7), esa probabilidad es al menos $1/2$. En BD cortamos una conexión de duración $2mT$ de cero a $m_{2mT}$ en las fechas $jT$. Con probabilidad $\ge3/4$ tiene premio corregido $\ge-b B$ por acceso, (15.1) y (14.7), con $C$ independiente de $m$. En esos cortes todos los caminos de tal premio quedan en un compacto de las coordenadas $(i-jm_T)/L$ salvo fallo $\le1/4$, por (8.9) desde la recta a $q$, paso $h_{2mT}$ y unión finita. El compacto puede depender de $m$, que se fija antes de pasar al límite. Las losas convergen conjuntamente a las copias independientes y la existencia de una lista en ese compacto con dicha suma es una condición cerrada por continuidad del máximo. Esto da la contradicción al elegir $\lambda$ con $a(\lambda)<1$ y después $m$ grande.

## 4. Ajustar de una vez el desplazamiento y el premio

Existen $A_1,\zeta,p_1>0$ tales que para toda duración $t$ grande hay un entero determinista $l$ con
$$
         |l-ct|\le A_1L_t,\qquad
           \mathbb P\{Z_t(0,l)\ge \zeta B_t\}\ge p_1 . \tag{G4}
$$
En caso contrario se elige una sucesión con $A_1\to\infty$, $\zeta,p_1\downarrow0$. Cualquier límite tendría valores no positivos casi seguramente en todos los pares racionales por traslación, acceso y aproximación de la malla. Por continuidad tendría el techo excluido.

Para $n$ entero grande tomemos la duración $t$ que cumple **exactamente** $L_t=L_T/n$. Es decir, con $h=h_T(q)$,
$$
         h_t=\sqrt n\,h,\qquad
         t=\frac1{n h^2 U(q,\sqrt n\,h)},\qquad
         nt/T=\frac{U(q,h)}{U(q,\sqrt n\,h)}\le Cn^{-\alpha/2}.
$$
Por (14.4) basta que $n\ge n_0$ fijo grande para tener $nt\le T/2$, y $\sqrt n\,h$ menor que un radio fijo pequeño para tener $t$ en (G4). Partimos del sitio $m_{T/4}$ en la fecha $T/4$ y repetimos $n$ veces el desplazamiento de (G4). Con probabilidad $\ge p_1^n$ se gana al menos $\zeta\sqrt n\,B$ y la punta final dista de su característica a lo sumo
$$
                  1+n A_1 L_t=1+A_1 L_T .
$$
En cada uno de los dos extremos temporales restantes, de longitudes entre $T/4$ y $3T/4$, se puede enlazar **toda** la ventana respectiva con su punta prefijada con pérdida a lo sumo $C_{A,A_1}B$ y probabilidad al menos $1/2$. Basta (15.1), su máximo en compactos de §1, acceso y (14.7). La constante se elige antes de $n$. Tomar $n\ge n_0$ mínimo con $\zeta\sqrt n\ge D+2C_{A,A_1}$ y concatenar prueba (G1) por independencia temporal y aditividad de las correcciones. Incluso da probabilidad $\ge e^{-C_A(1+D)^2}$ para $1\le D\le d_A B_T$, con $d_A>0$ pequeño fijo.

Esto sustituye tanto la corrección por un precio móvil como la amplificación posterior. Para la semilla en la ventana se obtiene $\inf_z\mathbb E|Z_H(i,j)-z|\ge d_A B$ porque por (15.6) su media es $\le Tv(q)$, por (G1) supera esa media en $B$ con probabilidad positiva uniforme y centrar en la media cuesta a lo sumo el doble de la primera norma alrededor de cualquier constante. Aquí $Z_H$ tiene la convención de (15.1). Por (15.4) se transfiere a pares. Para el tránsito en equilibrio y la recta se aplica la misma idea a entrada fija como en la adenda de [cruce](cruce.md).


## Suplemento independiente de la prueba anterior. Ganancias crecientes con dos o cuatro coordenadas libres

Sea $m\ge1$ entero, $m\le dT$ con $d>0$ pequeño, $u=T/m$ y $A,D>0$ fijos. A partir de (G1) se obtiene sin curvatura
$$
 \mathbb P\{\min_{|i|\le A L_T,\ |j-m_T|\le A L_T} Z_T(i,j)
                               \ge Dm B_u\}\ge e^{-C m}. \tag{G5}
$$
En efecto, en la mitad central usemos $m$ piezas de longitud $u/2$. Fijamos en **cada corte** la fila más próxima a $c$ por la fecha. Los desplazamientos difieren de $cu/2$ en a lo sumo uno. Por (G1) con $A=2$ y nivel fijo $K$, se gana al menos $m K B_{u/2}$ con probabilidad $\ge p_{2,K}^m$ para $d$ pequeño según $K$. Los enlaces en las dos puntas cuestan juntos $C_A B_T$ con probabilidad $\ge1/4$. Como $B_T\le C m^\Theta B_u\le C m B_u$ y $B_{u/2}\ge d_0 B_u$, elegimos primero $K$ y luego $d$. Redondeando los cortes se evita todo error acumulado, incluso si $m$ es proporcional a $T$.

Hay una extensión, ahora usando (656) y (657) de [091](../../avances/091_tramos.md) v1 §§3–4, huella `25cdf6a43ba7`. Sean $0<\delta<1$ y $\mathcal W$ todos los extremos $0\le s<t\le T$, $t-s\ge\delta T$, $|i-cs|,|j-ct|\le A L_T$. En $Z^*_{s,t}=H_{s,t}(i,j)+q(j-i)-(t-s)v(q)$ conservamos $-\infty$ sin acceso. Para $D$ fijo suficientemente grande, bajando $d$ según $D,A,\delta$,
$$
 e^{-C m}\le
 \mathbb P\{\inf_{\mathcal W} Z^*_{s,t}\ge Dm B_u\}
 \le\mathbb P\{\sup_{\mathcal W} Z^*_{s,t}\ge Dm B_u\}
 \le C e^{-c_0 m}. \tag{G6}
$$
Para el piso, en la malla de paso $\delta T/8$ tomemos los intervalos completos de una unidad de malla con margen de otra unidad respecto de las dos fronteras. Todo $[s,t]$ de la consulta contiene alguno, con al menos una unidad adicional a ambos lados. En cada uno de los intervalos de la malla exigimos una conexión entre sus filas centrales redondeadas con premio corregido $\ge(D+C_1)m B_u$. Como en (G5) basta partirlo en $m$ piezas de longitud $\delta u/8$ y usar (G1) con nivel suficientemente alto, por (14.7). Cada intervalo cuesta probabilidad $\ge e^{-C_2m}$.

Para que los enlaces antes y después de ese intervalo funcionen simultáneamente, imponemos en toda la losa acceso y piso $-C_1B_T/(2C')$ para los premios corregidos entre puntas a distancia temporal $\ge\delta T/8$ y en la ventana transversal ampliada en una unidad de escala. Aquí $C'$ satisface $B_T\le C'm B_u$. Este suceso tiene probabilidad $\ge1/2$ por (657) al fijar $C_1$ grande. Todas las exigencias son crecientes por adición de marcas. Aunque se solapen los tiempos de sus certificados, se multiplican las probabilidades como **cota inferior** por asociación. Los sucesos uniformes son medibles por partición a lo largo de las marcas en cajas finitas, donde los premios sin corrección son constantes dentro de cada par de tramos de fechas y las demás restricciones son afines. Se agotan las cajas usando los conos desde todas las filas $|i|\le |c|T+(A+1)L_T$ a tiempo cero, con espera hasta el inicio requerido. Concatenar prueba el piso.

Para el techo se adapta [124](../../avances/124_ventanas.md) v1 §2, huella `64e3dc656e44`, en las escalas anteriores a identificar la potencia. En cada una de $m$ losas de longitud $u$ tomemos celdas de ancho $L_u$ en $i-ct$. Si $V_{ab}$ es el supremo de $Z^*/B_u$ dentro de la losa entre celdas $a,b$, incluso con tiempos libres, entonces para $\lambda>0$ pequeño
$$
         \mathbb E e^{\lambda V_{ab}}\le C e^{-c_2|a-b|}.
$$
En efecto (656) controla exponencialmente el exceso sumando al premio un múltiplo fijo del diámetro, al menos $|a-b|-1$ en esas unidades. Se usa $-\infty$ para el supremo vacío. Por independencia de las losas se multiplican las cotas para cada itinerario de celdas y se suman desde la punta final, pagando un factor fijo por paso. Hay a lo sumo $m^2$ elecciones de las losas extremas y $C_A(1+m^{2\Theta})$ de la primera celda, por (14.7). En un tramo reducido a una punta puede usarse sin coste la permanencia vacía. En total el momento exponencial del supremo normalizado cuesta $\le e^{C_3 m}$. Markov prueba el techo de (G6) para $D$ grande.

Si más tarde se añade **sólo** la comparación $B_t\asymp t^{1/3}$ de (795) de [109](../../avances/109_exponentes.md) v1 §2, huella `c70330127fcd`, se obtiene para $1\le z\le d_1 T^{2/3}$, con $d_1$ pequeño,
$$
 e^{-C z^{3/2}}\le
 \mathbb P\{\inf_{\mathcal W} Z^*_{s,t}\ge z T^{1/3}\}
 \le\mathbb P\{\sup_{\mathcal W} Z^*_{s,t}\ge z T^{1/3}\}
 \le C e^{-c_3 z^{3/2}} .
$$
Basta tomar para el piso un entero superior y para el techo uno inferior de sendos múltiplos de $z^{3/2}$, pues $m B_u\asymp m^{2/3}T^{1/3}$. Para el techo en $z$ acotado se aumenta el prefactor. El techo ya se desprende de [124] v1 §5. El piso impone el exceso a todas las parejas simultáneamente y las dos exigencias tienen el mismo orden de coste en el exponente. Esta especialización posterior no se usa en (G1), (G5) ni (G6).


## Adenda. Coste de un tubo prescrito en las escalas intrínsecas

2026-12-15 06:46:15 -0300, Santiago de Chile. Propuesta separada, pendiente de revisión. Adapto la prueba de [110](../../avances/110_soporte.md) v1 §§1–4 (`dbb47580064e`). Para esta versión bastan (G1), (13.1), (14.4)–(14.7), y (656)–(657) de [091](../../avances/091_tramos.md) v1 §§3–4. No supongo la potencia exacta en la demostración de (G7).

Sean $m\ge1$ entero, $u=T/m$, $b=B_u$, $\ell=b^2$, $M=mb$, $W=m\ell$. Para todo $m\le d_* T$, con $d_*$ suficientemente pequeño, se tiene $W/T=U(q,1/b)$. Medimos fecha en unidades $T$, posición transversal $x=(i-ct)/W$ a tiempo físico $t$ y ganancia corregida $Z$ en unidades $M$. Sea $f$ determinista en $[0,1]$, con módulo y constante de Lipschitz acotados por $A$. Se toman las filas redondeadas de $f(0),f(1)$ en esas unidades. La llegada se fija. Para la semilla se parte de la fila redondeada inicial $i_0$. Para la recta recién iniciada o de edad previa arbitraria, o el equilibrio, se permite cualquier partida $i$, sumando al premio normalizado
$$
                 S_i=(h_i-h_{i_0}+q(i-i_0))/M
$$
en la entrada independiente de la losa. Sean $P_*$ el valor óptimo normalizado y $\Pi_d$ la familia de rutas a distancia de premio $\le d$ de ese óptimo. Para todo $\epsilon>0$, $d,H\ge0$ fijos, uniformemente para $T$ grande y $1\le m\le d_* T$,
$$
 \mathbb P\{P_*\ge H,\quad
     \sup_{\pi\in\Pi_d}\sup_{0\le t\le T}
          |x(\pi(t),t)-f(t/T)|<\epsilon\}\ge e^{-C m}. \tag{G7}
$$
Se incluyen las dos caras de los saltos. El evento sirve conjuntamente para la semilla, la recta recién iniciada y una entrada aleatoria permitida. Las constantes pueden depender del compacto ampliado y de $A,\epsilon,d,H$.

**Techos.** Una consecuencia útil del cálculo de (G6) es la siguiente. En una losa de $n$ bloques de duración $s$ suficientemente grande, con una punta libre en tiempo pero en una de $J$ celdas transversales prescritas de ancho $L_s$, y la otra enteramente libre,
$$
 \mathbb P\{\exists \pi:\ Z/B_s+a D_{\rm fis}/L_s\ge z\}
                               \le C J n^2 e^{C n-c_1 z}. \tag{G8}
$$
Aquí $D_{\rm fis}$ es el diámetro de $i-ct$, incluso en ambas caras de los saltos, y $a>0$ pequeño. Basta conservar la mitad de la penalización de diámetro de (656) al sumar los exponentes del suplemento y usar subaditividad del diámetro. Se permiten tiempos libres de ambas puntas dentro de la losa.

Para $k$ entero grande, a fijar, exigimos simultáneamente para todo tramo con última punta en $|x|\le A+2$, escribiendo $D=D_{\rm fis}/W$,
$$
 Z/M\le C-a' D,\qquad
        Z/M\le C-a' k^\theta D\quad\text{si la duración es }\le2T/k,
 \tag{G9}
$$
con $\theta=1/(2+\kappa)$ de (14.7). Ambas exigencias tienen probabilidad conjunta al menos $0.995$ con constantes independientes de $k$, para $d_*$ pequeño según $k$. La primera usa (G8) con $n=m,s=u$, $J\le C_A m$ y $z=C' m$.
 Para la segunda cubrimos los tramos por $O(k)$ ventanas de longitud $3T/k$ y usamos $n=m,s=3u/k$, $J\le C_A m k^{2\Theta}$ y $z=C'(m+\log k)$. Al volver a las unidades dadas, el premio superior cuesta $C k^{-\theta}(1+\log k)$ y el coeficiente del diámetro es $a b/B_s\ge c_2 k^\theta$.

Por (13.1) en radios diádicos desde $W$ y $\sqrt W/M=m^{-1/2}$, se tiene $|S_i|\le C_A(1+|x(i,0)|)^{3/4}$ simultáneamente con probabilidad al menos $0.995$, al elegir la constante grande. Por tanto en (G9) también se puede sumar la entrada cuando corresponda, ajustando $C$ y dividiendo $a'$ por dos. Exigiremos estas condiciones sólo en los caminos que usen marcas exteriores a unos núcleos deterministas que se definen enseguida. El evento $O$ así obtenido depende sólo del exterior y de la entrada, con probabilidad $\ge0.99$ por inclusión.

**Enlaces.** Para $j=1,\ldots,k-1$, en un intervalo centrado en $jT/k$ de longitud fija común $\le T/(4k)$ tomamos el cilindro $C_j$ de radio transversal $2/k$ en torno a $f(j/k)$ y su núcleo de radio $1/k$. Los dos cilindros extremos son las puntas fijas. Con probabilidad $\ge0.99$ se puede unir toda pareja de puntas de cilindros consecutivos, en ambas caras y usando todos los relojes, con $Z/M\ge-1$. Llamemos $F$ a este evento. Se exige $k$ grande según $A$ y el compacto, antes de $d_*$ pequeño.

En efecto las parejas tienen duración comparable a $T/k$ y velocidad a distancia $\le C_A W/T$ de $c$. Se cubren por una malla de velocidades de paso $\ell/(k^2 T)$ y anclas de paso $\ell/k^2$ en la coordenada $i-vt$ de la velocidad de malla $v$.
 En cada coordenada bastan $C_A m k^2$ elecciones para que las dos puntas queden en distancia $C\ell/k^2$ de la misma ancla. Por (14.4), para $p=R(v)$ se tiene $|p-q|\le C_A/b$, $B_u(p)\asymp_A b$. En una losa prefijada de longitud $s=2T/k$ que contiene ambos cilindros,
$$
      c_A k^{-\Theta} b\le B_s(p)\le C_A k^{-\theta}m^\Theta b .
$$
Si $s<u$ se usa (14.7) al revés, si $s\ge u$ en el sentido directo. Así las puntas están en un compacto de la losa a precio $p$. Por (657) con $\rho=(km)^{-\beta}$ y $\beta>0$ pequeño se obtiene $Z_p\ge-M/2$ a la vez en toda la cubierta salvo fallo $\le0.01$. En detalle $C B_s(p)\rho^{-\theta_0/8}/M\le C_A k^{-\theta}m^{\Theta-1}(km)^{\beta\theta_0/8}$, con $\theta_0$ de (657). Se elige $\beta<1$ para que ambas potencias sean negativas, se paga la unión polinómica en $k,m$ usando orden suficientemente alto, y se respeta $\rho\ge1/s$ bajando $d_*$ según $k$. Al volver al precio $q$ la pérdida es a lo sumo $|p-q|\,|\Delta i-c\Delta t|\le C_A M/k$ por convexidad. Esto prueba la exigencia.

El evento $F$ es creciente, incluso al aparecer nuevas caras temporales, pues se pueden omitir las marcas añadidas. La medibilidad de las exigencias en tiempos variables se justifica como en (G6) y [110] v1 §2.

**Premios dentro de los cilindros.** Fijemos $N>1$ y después $\nu>0$ pequeño. Tomemos $s$ con $B_s=\nu b$ como en §4, de modo que $s\le\nu^2 u$, y $n=\lceil N m/\nu\rceil$.
 Cada cilindro tiene longitud $ns\le 2N\nu T\le T/(4k)$. Exigimos una conexión entre sus dos filas centrales redondeadas con $Z/M\ge N$. Sin restricciones espaciales, la probabilidad conjunta es $\ge p_{2,1}^{n(k-1)}$ repitiendo (G1) en los $n$ bloques con redondeo en cada corte. Se elige finalmente $d_*$ tan pequeño que $s$ supere el umbral común.

El suceso malo de que algún tramo contenido en el intervalo temporal de un cilindro, con una punta en ese cilindro y $Z\ge0$, tenga diámetro transversal $D\ge1/(2k)$, tiene probabilidad a lo sumo
$$
        C k(1+m/\nu^2)n^2\exp\{C n-c_3 m/(k\nu^2)\}
                 \le p_{2,1}^{n(k-1)}/10
$$
por (G8) y $W/L_s=m/\nu^2$, eligiendo $\nu$ pequeño tras $k,N$. Fuera de ese fallo, las conexiones anteriores quedan en sus núcleos, pues el redondeo transversal inicial cuesta $1/W<1/(2k)$. Sea $E$ la exigencia de esas conexiones restringidas a los núcleos. Es creciente, independiente de $O$ y tiene probabilidad $\ge0.9p_{2,1}^{n(k-1)}$. Por asociación $\mathbb P(F^c\mid E)\le0.01$. Restando además el fallo de diámetro y el de $O$, queda probabilidad $\ge p_{2,1}^{n(k-1)}/2$ de todas las exigencias.

**Comparación.** Sea $W_j^*$ el supremo de $Z/M$ entre dos puntas de $C_j$ en orden temporal, sin restricciones espaciales en el tramo interno. Es $\ge N$ para cada cilindro interior. Al concatenar con $F$ se obtiene $P_*\ge\sum W_j^*-k$, usando $i_0$ en la partida libre. En cada cilindro visitado por una ruta de $\Pi_d$ separamos el tramo de la primera a la última visita con ambas caras como en [110] v1 §2.
 Los complementos sólo usan marcas exteriores, porque ambas caras de cada marca de un núcleo están en su cilindro al ser $W>2k$. Por (G9), si $U_j$ es el premio de la visita, puesto a cero si falta la visita, entonces
$$
                  0\le\sum_j (W_j^*-U_j)\le k(1+C)+d .
$$
Cada sumando es no negativo. Elegimos $N>k(1+C)+d+H+1$, de modo que $P_*\ge H$, hay todas las visitas y cada una tiene premio positivo y diámetro $<1/(2k)$. En los tramos complementarios, ya de duración $\le2T/k$, el premio con entrada cuando corresponda es $\ge-1-d$ por sustitución con $F$. La segunda cota de (G9) da diámetro $\le C'(1+d)k^{-\theta}$. En todo instante basta entonces una distancia
$$
            (3+2A)/k+C'(1+d)k^{-\theta}
$$
a la curva. Se elige $k$ para que sea estrictamente menor que $\epsilon$, antes de $N,\nu,d_*$. Como $n\le2Nm/\nu$, la probabilidad obtenida prueba (G7).

**Lectura posterior de las excursiones.** Una vez disponible (795), $W\asymp m^{1/3}T^{2/3}$ y $M\asymp m^{2/3}T^{1/3}$. Para extremos de coordenadas acotadas en unidades de $T^{2/3}$, en una fracción interior prefijada en $[\eta,1-\eta]$ con $\eta>0$, se pueden forzar **todas** las geodésicas a distancia al menos $zT^{2/3}$ a un lado elegido de la característica, con probabilidad $\ge e^{-C z^3}$ para $1\le z\le c_4 T^{1/3}$. Se toma $m=\lceil z^3\rceil$ y una poligonal que una los extremos en unidades de $W$ y tenga en esa fecha valor de signo elegido y módulo fijo grande. Las constantes de Lipschitz son uniformes. Se toma $\epsilon=1$ y se baja $c_4$.

El techo correspondiente para **alguna** geodésica, incluso en alguna fecha, es $C e^{-c_5 z^3}$ por (914) para semilla. Para las entradas libres se añade (941) de [129](../../avances/129_bernstein.md) v1 §1, huella `a1a9e1ed2973`. En efecto sean $R=T^{2/3}$, $B'=T^{1/3}$ y $z$ grande. Para $l=\alpha z^3$ con $\alpha$ fijo pequeño, (907) y (908) con nivel $l$ dan salvo error $\le C e^{-c_\alpha z^3}$ un competidor desde $i_0$ de premio corregido $\ge-C\alpha^{2/3}z^2 B'$ y el techo
$$
       Z/B'\le C\alpha^{2/3}z^2-c_6\alpha^{1/3}zD_{\rm fis}/R .
$$
Por (941) en radios $2^jz R$ para $j\ge0$, el incremento de entrada corregido en $i$, dividido por $B'$, es en módulo
$$
       \le \epsilon_1\alpha^{1/3} z \max(z,|i-i_0|/R)
$$
salvo un error del mismo orden exponencial. El exponente en cada radio domina $c_{\alpha,\epsilon_1} 2^j z^3$ porque $z\le c_4 B'$. Si hay excursión pedida, $D_{\rm fis}/R\ge z/2$ y $|i-i_0|/R\le D_{\rm fis}/R+O(1)$. Fijar $\epsilon_1$ pequeño y luego $\alpha$ pequeño hace que el techo con entrada quede por debajo de la oferta de comparación. Para la recta recién iniciada basta el argumento con entrada cero. El caso de $z$ acotado se cubre aumentando el prefactor.

