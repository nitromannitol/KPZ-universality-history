# El puente de inserción en todas las escalas

**13 de diciembre de 2026.** Se unifican las dos escalas del cálculo de [D, §7.2] y [E15, (Mid), (Peso)]. El paso que permite hacerlo es sumar primero el total del reloj intermedio con el estado final fijado. También se obtiene por sumas finitas y un límite la constante de [P, Teo. 12]. Esta nota es local. No identifica por sí misma la media del modelo físico de visitas simultáneas.

## 1. Ley, conteos y prefijos

Sea $D=\sqrt\lambda$ con $\lambda\asymp\ell$ y $\mu=1+1/D$. En un semintervalo de longitud $H$ tomamos dos puentes de conteo uniformes independientes $P,Q$ con totales $A,B$, y un reloj de Poisson de tasa uno $N$ independiente. Escribimos
$$
 T(u)=\sup_{0\le z\le u}\{Q(z)+N(u)-N(z)\},\quad I=T-Q,\quad J=P-T.
$$
Condicionamos a $J\ge0$ en el semintervalo y a $I(H)=i$. No se fija $N(H)$. Suponemos $0\le i\le A-B$ y ponemos $j=A-B-i$. Una letra $P$ aumenta $J$, una $N$ aumenta $I$ y disminuye $J$, una $Q$ con $I>0$ disminuye $I$ y con $I=0$ disminuye $J$. Todas las variaciones elementales son unitarias. Para $R\ge1$ se pide $J\ge R$ justo después de cada $N$. Los mínimos vacíos son $+\infty$.

Con $C=N(H)-i$, la cantidad de palabras admisibles con los tres totales fijos es
$$
 F(A,B+i,C),\qquad
 F(a,b,c)=\frac{(a+b+c)!}{a!b!c!}
 \frac{(a-b+1)(b-c+1)(a-c+2)}{(a+1)(a+2)(b+1)},               \tag{1}
$$
para $0\le C\le B$, y cero fuera. Para verificarlo se aplica RSK a la subpalabra de $Q,N$ en ese orden de alfabeto. La longitud de la primera fila hasta cada instante es $T$, por la fórmula de dos filas. El tableau de inserción final de forma $(B+i,C)$ con contenido $(B,C+i)$ es único si $C\le B$, e imposible si $C>B$. El tableau de registro, junto con las posiciones de $P$, es una palabra de incrementos de tres conteos débilmente ordenados que termina en $(A,B+i,C)$, y viceversa. La cuenta es la fórmula de ganchos, o el determinante de reflexión para tres paseos después de añadir $(2,1,0)$. Esto prueba (1) sin una hipótesis de tasas para los tres relojes.

Como el orden de letras a totales dados es uniforme, al promediar en el tercer total la distribución de $C$ condicionada a los datos de arriba es proporcional a
$$
 {\bf1}_{0\le C\le B}\Pr\{\operatorname{Pois}(H)=C\}
        (B+i-C+1)(A-C+2).                                   \tag{2}
$$
En efecto, se divide (1) por el multinomial de totales $(A,B,C+i)$ y se multiplica por la masa de Poisson en $C+i$.

**Último ascenso.** Si $j\ge R$, una palabra que satisface la exigencia de costo se descompone en un prefijo hasta su última subida desde $J=R-1$ y una continuación. Antes del primer acceso a $J=R$ se tiene $I=0$ porque no se admite ninguna $N$. Después, para volver a $R-1$ hay que salir con $Q$ desde $(I,J)=(0,R)$. En cada nuevo acceso se está de nuevo en $(0,R)$. La continuación después de la última subida es una palabra ordinaria de supervivencia trasladada en $J$ por $R$. El prefijo termina con $I=0$ y tiene conteos $\mathbf b=(u+R,u,v)$, $0\le v\le u$. La descomposición es única por el instante del último ascenso.

Denotemos por $\psi_{\mathbf b}$ las cantidades de tales prefijos. Con variables formales $x,y,z$ para $P,Q,N$, sea
$$
 \mathcal G=\sum_{m\ge n\ge0} F(m,m,n)(xy)^m z^n,\quad
 V_0=0,\quad V_1=1,\quad V_{l+1}=V_l-xy V_{l-1}.
$$
Por la recursión de dos pasos en el segmento inferior, la serie de primera llegada a $R$ desde $(0,l)$, $0\le l<R$, es $x^{R-l}V_{l+1}/V_{R+1}$. La serie de los retornos desde $(0,R)$ hasta sí mismo sin bajar de $R$ es $\mathcal G$, incluyendo el vacío, por (1). Cada salida hacia abajo y retorno añade el factor $\mathcal G\,y\,xV_R/V_{R+1}$. Por tanto
$$
 \Psi_R=\sum_{\mathbf b}\psi_{\mathbf b}x^{b_1}y^{b_2}z^{b_3}
     =\frac{x^R}{V_{R+1}-xy\mathcal G V_R},\qquad \Psi_0=1 .     \tag{3}
$$
Con $j\ge R$, para un valor fijo de $C$ la probabilidad condicional de satisfacer la exigencia y tener prefijo de longitud $w\le L$ es
$$
 \sum_{\mathbf b:\,\sum b_l\le L}
 \psi_{\mathbf b}
 \frac{F(A-b_1,B+i-b_2,C-b_3)}{F(A,B+i,C)}
 {\bf1}_{\,0\le C-b_3\le B-b_2},                              \tag{4}
$$
donde $F$ se interpreta cero si las coordenadas no son una partición no negativa. No se impone un orden extra a la continuación, pues trasladar $J$ por $R$ hace automática la exigencia después de cada $N$.
## 2. Masa de la serie y ley límite local

Sea $\boldsymbol\pi=(\mu,\mu,1)/(2\mu+1)$, $x=\pi_1=\pi_2$ y
$$
 G_\mu=\sum_{m\ge n\ge0}F(m,m,n)\frac{\mu^{2m}}{(2\mu+1)^{2m+n+1}}.
$$
Entonces $\mathcal G(\boldsymbol\pi)=(2\mu+1)G_\mu$. Para tres variables de Poisson independientes $M_1,M_2,N$ de medias $\mu t,\mu t,t$, sea
$$
 p_t^\mu=\sum_{m\ge n\ge0}\Pr(M_1=M_2=m,N=n)
          \frac{(m-n+1)(m-n+2)}{(m+1)^2(m+2)} .
$$
La integral en $t$ vale $G_\mu$. Para $t\ge1$, $0\le u\le1/2$, $r=0,1,2$,
$$
 |\partial_\mu^r p_t^\mu|_{\mu=1+u}\le C_r t^{(r-5)/2}(1+u^2t),        \tag{5}
$$
incluso sumando los módulos después de derivar. Para $m<t/2$ se usa Chernoff. En el resto se sustituye una masa de Poisson en $m$ por $O(1/\sqrt t)$, el denominador por su cota inferior $ct^3$, y el numerador por $C(1+|m-\mu t|^2+|n-t|^2+u^2t^2)$. Derivar $r$ veces las dos masas de media $\mu t$ las multiplica por una cantidad de módulo $\le C_r(t^{r/2}+|m-\mu t|^r)$. Basta usar momentos centrados. En $t\le1$ las derivadas están uniformemente acotadas. En particular $G_\mu$ es continuo por la derecha en uno.

En §4 se prueba $G_1=5/3-9\sqrt3/(4\pi)<1$. Para $\mu$ suficientemente cerca de uno se tiene $\mu G_\mu\le c<1$. La masa del factor de retorno en (3) no supera $\mu G_\mu$ porque $xV_R/V_{R+1}$ es una probabilidad de primer acceso. El tramo abajo de $R$ tiene cola exponencial en su longitud al no permitir $N$. En $\mathcal G(\boldsymbol\pi)$ la masa de longitud $\ge L$ es $O(L^{-1/2})$ uniformemente por (5). En efecto, a cada palabra de longitud $w\ge L$ le corresponde en $p_t^\mu$ una densidad proporcional a la gamma de forma $w+1$ y tasa $2\mu+1$. Una fracción fija de su integral está en $t\ge c' L$ para $c'$ pequeño. Usando subaditividad de $\sqrt{\min(w,L)}$ en sumas de longitudes y sumando la serie geométrica se obtiene
$$
 \sum_{\mathbf b}\psi_{\mathbf b}\boldsymbol\pi^{\mathbf b}\,
       \sqrt{\min(w,L)}\le C(1+\log L),\qquad L\ge2,             \tag{6}
$$
uniformemente en $R$.

Escribamos $U_l=x^{1-l}V_l$ con $U_0=0$. Entonces $U_1=1$ y $U_{l+1}=(2+1/\mu)U_l-U_{l-1}$. Definamos
$$
 D_R=U_{R+1}-\mu G_\mu U_R,\qquad q_R^\mu=\Psi_R(\boldsymbol\pi)=1/D_R .
$$
Estas cantidades $q_R^\mu$ tienen cola exponencial uniforme, pues $U_l$ es combinación de las potencias de las dos raíces recíprocas de $z+z^{-1}=2+1/\mu$, con la mayor $z>1$ separada de uno. Por $U_R D_{R-1}-U_{R-1}D_R=1$ se obtiene
$$
 \kappa_D:=\sum_{R\ge1}q_R^\mu q_{R-1}^\mu=\lim_{R\to\infty}U_R/D_R
              =\frac1{z-\mu G_\mu}.                          \tag{7}
$$
Esta identificación sólo usa los prefijos en (3). No se necesita un límite de palabras condicionadas a sobrevivir para todo tiempo.

## 3. Lema uniforme de prefijo corto

Supongamos que $\ell^{c_0}\le H\le\ell^{C_0}$ para constantes fijas positivas y que, con $K$ polilogarítmico,
$$
 |A-\mu H|+|B-\mu H|\le K\sqrt H,\qquad 0\le i\le A-B.
$$
Para $1\le R\le\log^{C_1}(2+\ell)$, $L=\lfloor H/\log^{C_2}(2+\ell)\rfloor$, $C_2$ suficientemente grande, si $j\ge R$ la media de (4) en (2) difiere de $q_R^\mu$ en a lo sumo
$$
 K'\left(H^{-1/2}+\frac1{1+j}\right).                         \tag{8}
$$
Si $j<R$ admitimos el error trivial $1\le R/(1+j)$. La media se toma con $A,B,i$ fijos, sin pisos adicionales en $P,Q$.
**Prueba.** La normalización de (2) es al menos $\exp(-K')$ por Stirling en $c_*=\min(B,\lfloor H\rfloor)$, pues $B\ge H-K\sqrt H$. Por Chernoff se puede restringir $C$ a $|C-H|\le K_1\sqrt H$ con error de potencia arbitraria. Esto se hace antes de manipular los sumandos de (4), usando que para todo $C$ la suma es una probabilidad. En el rango retenido cada átomo de (2) tiene masa a lo sumo $K_2/\sqrt H$. En efecto, en los $\lfloor\sqrt H/(2+2K_1)\rfloor$ sitios anteriores el factor polinómico de (2) es mayor o igual y las masas Poisson son al menos una fracción fija de la actual por el cociente de factoriales.

Sea $\mathbf a=(A,B+i,C)$ y $n=\sum a_l$. Para $w\le L$ retenemos prefijos con $|b_l-w\pi_l|\le K_3\sqrt w$ en las tres coordenadas. La masa restante en (3) y (4) es de potencia arbitraria al elegir $K_3$ grande. Para la primera son subconjuntos de palabras de longitud $w$ sin multiplicidad y se usa Hoeffding. En la segunda, sobre el rango retenido de $C$, el cociente de multinomiales en (1), dividido por $\boldsymbol\pi^{\mathbf b}$, es
$$
 \frac{\Pr\{\mathrm{Mult}(n-w,\boldsymbol\pi)=\mathbf a-\mathbf b\}}
      {\Pr\{\mathrm{Mult}(n,\boldsymbol\pi)=\mathbf a\}} .          \tag{9}
$$
El denominador es $\ge\exp(-K_4)$ por Stirling con $K_4$ fijado antes de $K_3$, y los cocientes de los otros factores son a lo sumo polinómicos. Esto prueba la retirada de los prefijos atípicos.

Para los típicos, (9) es $1+O_{\log}(\sqrt{w/H})$. En el logaritmo de la masa multinomial a proporciones $\mathbf r$ y tamaño $n$, Stirling da
$$
 -n\sum_l r_l\log(r_l/\pi_l)-\log(2\pi n)-\tfrac12\sum_l\log r_l
 +O(H^{-1}).
$$
Las dos proporciones distan $O_{\log}(H^{-1/2})$ de $\boldsymbol\pi$ y difieren en $O_{\log}(\sqrt w/H)$. En su segmento la entropía vale $O_{\log}(H^{-1})$ y la derivada en el plano tangente es $O_{\log}(H^{-1/2})$. Se concluye el estimado, eligiendo $C_2$ al final para que el error logarítmico sea pequeño. Los denominadores lineales del segundo factor de (1) dan cociente $1+O(w/H)$.

En el numerador se escribe $g=B+i-C$, $d=b_2-b_3\ge0$. En el rango típico $C-b_3>0$. Los factores restantes junto con la condición de extremo son exactamente
$$
 {\bf1}_{\{B-C\ge d\}}
 \left(1-\frac R{j+1}\right)
 \left(1-\frac d{g+1}\right)
 \left(1-\frac{R+d}{j+g+2}\right).                           \tag{10}
$$
Todos están en $[0,1]$ en el soporte. Los términos con $R$ cuestan $O(R/(1+j))$. Para el resto, $d\le 2K_3\sqrt w+w/D$. Si $\sqrt H/D>4(K+K_1+1)$, entonces $B-C\ge H/(2D)$ en todo el rango retenido. El cociente $d/(B-C+1)$ es $O_{\log}(\sqrt{w/H})$ y el indicador vale uno para $C_2$ grande. Si $\sqrt H/D\le4(K+K_1+1)$, se tiene $d\le K_5\sqrt w$. El costo en media del indicador y de los términos con $d$ se acota por
$$
 \Pr(0\le B-C<d,\ C\ {\rm típico})
 +\mathbb E\left[\frac{2d}{B-C+1}{\bf1}_{\{C\ {\rm típico}\}}\right]
 \le K_6 \sqrt{w/H}
$$
usando la cota de un átomo de (2) y la suma armónica. Esta es la ganancia al dejar libre el tercer total. Sumando sobre prefijos con (6), y usando la misma cota dividida por $\sqrt L$ para el resto de la serie, resulta (8).

**Pisos y tiempos.** Si se imponen pisos exteriores de primera línea a $P$ y $Q$ en sus respectivas orientaciones de crecimiento, basta que la cuerda de cada puente de conteo quede separada del piso hacia el lado permitido por $\sqrt H\log^{C_3}(2+\ell)$ en todo punto. La probabilidad sin pisos de supervivencia y estado $i$ está acotada inferiormente por $\exp(-K_7)$, usando en (1) $C=c_*$, la masa de Poisson en $c_*+i$ y el cociente por el multinomial de $(A,B,c_*+i)$. El costo de la modificación de factoriales es el producto $\prod_{l=0}^{i-1}(c_*+i-l)/(B+1+l)$. Si $H\gg\ell$ hace falta también $i\le K D$ para garantizar esta cota inferior. Más precisamente se asume aquí $i\le K\min(\sqrt H,D)$, como se obtiene de la regularidad de incrementos de [D, (PT)]. En efecto $i H^{-1}(|B-c_*|+2i+1)\le K_8$. Las colas de los puentes de conteo por DKW permiten elegir $C_3$ después de $K_7$ y retirar o reponer los pisos con error de potencia arbitraria. En la aplicación sólo se fijan los extremos y los datos exteriores. La regularidad de las trayectorias interiores no se impone al promediar.
## 4. Evaluación independiente de $G_1$ y del primer coeficiente

Sea $p_m(n)=\binom{2m+n}{n}(2/3)^{2m+1}3^{-n}$ y $F_m=\sum_{n=0}^m p_m(n)$. La identidad
$$
 \sum_{n=0}^m (m-n+1)(m-n+2)p_m(n)
 =\tfrac32(m+1) F_m+\tfrac12(3m+1)p_m(m)                       \tag{11}
$$
se verifica restando $\tfrac32(m+1)$ al polinomio de la izquierda. Queda $n f(n)-(2m+n+1)f(n+1)/3$ con $f(n)=3(n-m-2)/2$ y la suma telescopa. Con
$$
 A_m=\frac{\binom{2m}{m}}{2(m+1)4^m},\qquad
 b_m=\frac{(3m+1)!}{6(m+2)!(m+1)!\,m!\,27^m},
$$
sustituir (11) en la definición de $G_1$ da
$$
 G_1=\sum_{m\ge0}\big[(A_m-A_{m+1})F_m+b_m\big].
$$
$F_m$ es $\Pr\{\operatorname{Bin}(3m+1,1/3)\le m\}$ por el tiempo del éxito $2m+1$ en ensayos de parámetro $2/3$. Para $m\ge1$, sumando tres ensayos a $X\sim\operatorname{Bin}(3m-2,1/3)$ se obtiene
$$
 F_m-F_{m-1}=\frac{8\Pr(X=m)-7\Pr(X=m-1)-\Pr(X=m-2)}{27}
 =-\frac{\Pr(X=m-1)}{9m}.
$$
Multiplicando por $A_m$ se obtiene $-b_{m-1}/9$. Como $A_m\to0$ y $F_0=2/3$, la suma por partes da $G_1=1/3+(8/9)\sum b_m$. Ahora sea
$$
 C_m=\frac{(3m)!}{(m!)^3 27^m},\qquad
 r_m=\frac{243m}{8}+\frac{27}{4}+\frac{9}{4(m+1)}.
$$
El cociente $C_{m+1}/C_m=(m+1/3)(m+2/3)/(m+1)^2$ da directamente
$$
 r_m C_m-r_{m+1}C_{m+1}
 =\frac{3m+1}{(m+1)^2(m+2)}C_m=6 b_m .
$$
Por Stirling $m C_m\to\sqrt3/(2\pi)$ y $r_0=9$. Concluimos
$$
 G_1=\frac13+\frac4{27}\left(9-\frac{243\sqrt3}{16\pi}\right)
 =\frac53-\frac{9\sqrt3}{4\pi}=1-s_* .                         \tag{12}
$$
Esto elimina el recurso a los apéndices de [Esc] en [P, Teo. 12] para esta constante.

Para la derivada, sea $W_{m,n}$ el sumando de $G_1$, $d=m-n$. Son las ocupaciones esperadas de $(m,m,n)$ de tres Poisson independientes de tasa uno iniciados en cero y matados si pierden el orden débil descendente. Se sigue de (1) por reflexión. El generador aplicado al hueco inferior más uno pierde $d+2$ cuando el superior es cero, y no se produce corrección al salir por abajo. Por Dynkin,
$$
 \sum_{m\ge n\ge0}(d+2) W_{m,n}=1 .
$$
En efecto la esperanza del hueco inferior más uno con supervivencia tiende a cero. En coordenadas estrictas desde $(2,1,0)$, la masa en $y_1>y_2>y_3\ge0$ al tiempo $t$ es $t^{-3}\prod_{i<j}(y_i-y_j)\prod_i\Pr(\operatorname{Pois}(t)=y_i)$ por el mismo determinante, y al multiplicar por un hueco la suma es $O(t^{-1})$ por momentos centrados. Derivando la serie se obtiene
$$
 G'_1=\tfrac23\sum_{m\ge n\ge0}(d-1) W_{m,n}
 =\tfrac23(1-3G_1)=2s_*-\tfrac43 .
$$
La derivación se justifica por (5) en uno. El resto para $x=\mu-1>0$ es $O(x^2)$ dividiendo la integral en $t=x^{-2}$. En la primera parte se usa (5) con $r=2$ en el segmento y en la otra se acotan las tres integrales de los términos por separado con $r=0,1$. La misma estimación en $t\le1$ es inmediata.

Como $z(1)=(3+\sqrt5)/2$, $z'(1)=-1/2-3/(2\sqrt5)$, (7) da
$$
 \kappa_D=\kappa+\kappa^2\left(s_*+\tfrac16+\tfrac3{2\sqrt5}\right)D^{-1}
          +O(D^{-2}),\qquad
 \frac{\kappa_D}{(1+D)^2}=\frac{\kappa}{\lambda}
               -\frac{b_P}{\lambda^{3/2}}+O(\lambda^{-2}),           \tag{13}
$$
con $\kappa=((1+\sqrt5)/2+s_*)^{-1}$ y $b_P=2\kappa-\kappa^2(s_*+1/6+3/(2\sqrt5))$. Se verifica así el signo del segundo término en [D, (PL)] con el cálculo de las palabras de [D, (PC)].

## 5. Qué falta al usar el puente

El término $(1+j)^{-1}$ de (8) no es uniformemente pequeño. Se requiere una cota de retorno en la ley original, con peso al fallar una ventana mayor. También se deben pagar las palabras cuyo último ascenso no está en el prefijo corto, el paso del horizonte $H$ al horizonte físico y el fallo de separación de los pisos. En particular, (8) no constituye una estimación uniforme de la cola completa condicionada a cualquier extremo. La suma en (2) tampoco autoriza a fijar el tercer total en el test exterior.
