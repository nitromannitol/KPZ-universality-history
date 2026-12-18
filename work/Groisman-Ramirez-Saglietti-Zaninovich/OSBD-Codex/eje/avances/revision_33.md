# Revisión adversarial de la factorización en una serie marcada

**13 de diciembre de 2026. Dictamen favorable a (1)–(8) con su restricción de interior.** Revisé [33](33_factorizacion_entrada.md) con SHA256 e36711ad2719f235e58345d840632091f54a481f4adf3ce918b4094fd2db4429 y el programa de [32, §§2–5](32_supervivencia_transversal.md). La numeración sin prefijo corresponde a la versión indicada de [33].

La última suma de $O(q)$ marcas se justifica por (8) cuando **todas** satisfacen $n,m\asymp q$ con constantes comunes. Si sólo se cuenta el número de marcas y se permiten distancias arbitrarias al borde, la afirmación uniforme en $a,b$ es falsa. En §7 doy un contraejemplo con operadores de medidas positivas, $c=c'=0$ y hasta la suma signada de orden $d/q$. En §6 doy una reparación cuantitativa para distancias desiguales. Incluye todos los sitios cuando ambas puntas son al menos de orden $\sqrt q$. En §5 se prueba la identidad algebraica de los escalares para operadores abstractos, distinguiendo la posterior lectura como integrales.

## 1. Espacio y núcleos

Sea $W(x)=(1+x)^8$. El espacio $E$ es completo, pues una sucesión de Cauchy de los pares $(f/W,f'/W)$ converge uniformemente y en cada compacto se conserva la relación de derivación por integración. Entiendo $A_l$ lineal acotado. Para un núcleo regular $k$ consideremos
$$
 \mathcal N(k)=\max_{i,r\in\{0,1\}}\sup_{x,y\ge0}
       \frac{|\partial_x^i\partial_y^r k(x,y)|}{W(x)W(y)}.
$$
Cuando $x\mapsto k(x,\cdot)$ es $C^1$ con valores en $E$, la norma del operador $E^*\to E$ es a lo sumo $4\mathcal N(k)$. Para las gaussianas la diferenciabilidad en esa norma se verifica por Taylor en $x$ con una derivada adicional, también después de derivar en $y$. Es importante que esto sirva para funcionales arbitrarios del dual.

En tiempo real $t\ge1$,
$$
 \partial_{xy}k_t=-\phi_t''(x-y)-\phi_t''(x+y),
 \qquad \partial_{xy}k_t(0,0)=c_*t^{-3/2}.
$$
El gradiente de la derivada mixta en el origen es cero. Sus segundas derivadas espaciales y su primera derivada temporal se acotan por $Ct^{-5/2}$. Las anulaciones en los ejes dan, para $i,r\in\{0,1\}$,
$$
 \begin{split}
 |\partial_x^i\partial_y^r(k_t-c_*t^{-3/2}xy)|
 &\le Ct^{-5/2} x^{1-i} y^{1-r}(x^2+y^2),\\
 |\partial_x^i\partial_y^r\partial_t k_t|
 &\le Ct^{-5/2} x^{1-i} y^{1-r}.
 \end{split}
$$
Así se obtienen las tres primeras cotas de (4). Para $H_t$ la derivada en $y=0$ es $a\phi_t(a)/(2t)=r_t$. La segunda se anula allí y la tercera cuesta $Ct^{-2}$, uniformemente en $a$. El resto en valor y derivada cuesta $Ct^{-2}(y^3+y^2)$. Además $\partial_t\partial_y k_t(a,y)$ cuesta $Ct^{-2}$ y $\partial_t k_t(a,0)=0$, lo que da la diferencia en duración. En particular $H_n\equiv0$ si $a=0$, y para $a$ arbitrariamente grande no se usó una cota que creciera en $a$.

## 2. Diferencias en duración

La identidad exacta para $U_s$ con $U_1=0$ es
$$
 U_{s+1}-U_s=G_1 A_s+\sum_{l=1}^{s-1}(G_{s+1-l}-G_{s-l})A_l .
$$
En $l\le s/2$ se usa la diferencia de (4) y en el resto $\sum_{l>s/2}\|A_l\|\le16\eta s^{-4}$, incluyendo el término nuevo. De aquí (5) y $\|S\|\le C\eta$. No se pide ninguna diferencia de los $A_l$.

La norma de sucesiones es completa por convergencia coordenada de valores y diferencias ponderados. En la bola unidad, el valor de $U*Y$ cuesta $C\eta(n^{-1}+n^{-3/2}\log(2+n))$. En la diferencia de §3, los sumandos de $s\le b=\lfloor n/2\rfloor$ conservan la diferencia de $Y$ a un índice $\ge n/2$. Al cambiar a $t=n+1-s$ en el resto de la primera convolución y $t=n-s$ en la segunda sobra exactamente $U_{b+1}Y_{n-b}$. Los tres costos son los indicados, también para $n=1$ porque $U_1=0$. En particular se evita un término espurio $U_nY_1$ de orden $n^{-3/2}$. Eligiendo $\eta_0$ para contraer en esta norma y en la de $S$ se obtiene (6). La condición $F_i=0$ para $i\le0$ equivale a exigir un primer tramo libre de duración positiva.

## 3. Proyección y regularidad compleja

En (7) se proyecta **después** de aplicar $I-S$ a $F_n$. No se requiere que $S$ preserve $\mathbb Cv$. Sea $\Pi f=f(1)v$. Es una proyección acotada y $(I-\Pi)V=0$, por lo que $\|(I-\Pi)G_j\|\le Cj^{-5/2}$. En la parte $l+j\le n/2$ la contribución proyectada es a lo sumo
$$
 Cn^{-2}\sum_{l,j\ge1}\|A_l\|j^{-5/2}(l+j)
        \le C\eta n^{-2}.
$$
En $l>n/4$ basta $C\eta n^{-4}$ por (6). En el resto de la cola, donde $j>n/4$, el costo de $F_n$ es $C\eta n^{-5/2}$ y el de $F_{n-l-j}$ se controla sumando primero en $t=n-l-j\ge1$, con costo $C\eta n^{-5/2}\log(2+n)$. El término de $H_n$ tiene la precisión de (4). Se concluye
$$
 \|(I-S)F_n-p_n v\|\le Cn^{-2},\qquad
                 p_n=((I-S)F_n)(1).
$$
Se invierte en $E$, y las diferencias de $p_n$ se obtienen aplicando el funcional fijo a las de (6). Todo esto es uniforme en la punta.

Para la holomorfía basta que la dependencia de $A_l$ sea holomorfa en norma y (1) valga uniformemente en el disco. La cola sin peso desde $l>L$ está acotada por $\eta L^{-4}$ allí. La suma de $G_j$ converge en norma, la serie de Neumann es uniforme y $F_n$ a tiempo fijo usa una recursión finita. Las estimaciones de Cauchy se aplican a las diferencias y al **resto completo** $F_n-p_nh$, con factor $r!\,\tau^{-r}$ a orden $r$ si se deja margen $\tau$ al borde del disco. Así se evita cualquier selección no holomorfa de un múltiplo de $v$ que minimice una distancia.

## 4. Una marca y la derivada

La transposición preserva la norma de un operador $E\to E^*$ porque intercambia los argumentos de una forma bilineal. En (8) sea
$$
 R_{n,m}=M_{n,m}-p_n^P p_m^{Q,-}c .
$$
Para $l\le m/2$, (3) y la suma de diferencias de los $p_i$ dan
$$
 \|F^{Q,-}_{m-l}-p_m^{Q,-}h^{Q,-}\|\le C(1+l)m^{-2}.
$$
Se sustituye primero el factor izquierdo y después el derecho. El costo es
$$
 C\|D_l\|(n^{-2}m^{-1}+(1+l)n^{-1}m^{-2}).
$$
Para $l>m/2$ los dos términos, incluido el principal que sigue sumándose para $l\ge m$, cuestan en total $Cd n^{-1}m^{-4}$. En consecuencia, para **todo** $n,m\ge1$,
$$
 |R_{n,m}|\le Cd(n^{-2}m^{-1}+n^{-1}m^{-2}).                 \tag{A}
$$
Esto da (8), con constante dependiente de las comparabilidades. La regla $F_{m-l}=0$ para $l\ge m$ excluye una duración libre final cero. En particular, una serie marcada se cuenta una vez por su comienzo, sin factor $l$ por sus celdas.

Con $d$ cota uniforme en el disco común, (A) y (8) admiten la misma derivación por Cauchy. Si $c(0)=c'(0)=0$, todos los términos de la derivada del principal se anulan. Una cota $d$ sólo en cero no implicaría la estimación de la derivada. Si sólo interesan los primeros momentos, basta la familia auxiliar $A_l^J+z B_l^J$ donde $B_l^J$ da el momento lineal. Si hay holgura en (1) y los $B_l^J$ tienen cuarta suma ponderada finita, se escoge el radio con esa holgura. La derivada a cero se calcula exactamente, con costo dependiente del radio y de la diferencia ponderada de los $B_l^J$. Esto no establece cotas de orden superior para una inclinación física.

## 5. Identidad de escalares y sentido de la transposición

Escribamos $A=\sum_l A_l$, $G=\sum_j G_j$. Incluso sobre el dual completo,
$$
                      \mu(G\nu)=\nu(G\mu).
$$
La simetría puntual sin otro argumento podría ser insuficiente para intercambiar dos funcionales del dual. Aquí se prueba por aproximación en la norma de §1. Para $j$ fijo se corta $k_j$ por $\chi_R(x)\chi_R(y)$ con $\chi_R$ suave, uno hasta $R$, cero desde $2R$ y derivada acotada uniformemente. La cola tiende a cero en $\mathcal N$ por los pesos. En el compacto se aproxima
$$
 k_j(x,y)=\frac{2}{\sqrt{8\pi j}}e^{-(x^2+y^2)/(8j)}
                                      \sinh(xy/(4j))
$$
truncando la serie de $\sinh$, con convergencia de todas las derivadas requeridas. Resultan sumas finitas de productos simétricos de una función de $x$ por la misma función de $y$. La identidad pasa al límite en norma de operador y luego a la suma en $j$.

Definamos el escalar abstracto
$$
 \mathcal C(A)=[A(I-GA)^{-1}v](v).
$$
Al disminuir $\eta_0$ si hace falta, $\|G\|\sum_l\|A_l\|<1/2$ para ambas familias. Tiene lugar la identidad de operadores
$$
 A^Q(I-GA^Q)^{-1}-A^P(I-GA^P)^{-1}
    =(I-A^QG)^{-1}(A^Q-A^P)(I-GA^P)^{-1},
$$
que se comprueba multiplicando a izquierda y derecha por los dos denominadores. Por la simetría de $G$ y la definición de la transpuesta, al evaluar en $v,v$ resulta
$$
 \mathcal C(A^Q)-\mathcal C(A^P)=[(A^Q-A^P)h^P](h^{Q,-})=c .    \tag{B}
$$
En particular se conserva el orden incluso para contactos no simétricos. Para una perturbación $B$ la derivada de $\mathcal C(A)$ es $[Bh](h^-)$ con $h^-=(I-GA^{\rm tr})^{-1}v$.

Para la interpretación de [32, (2)–(3)] se expande $\mathcal C$ en número de series y luego duraciones. La suma de las cotas de los productos converge por
$$
 \left(\sum_j\|G_j\|\right)\left(\sum_l\|A_l\|\right)<1.
$$
Cada término comienza y termina con un contacto, con $v$ en las dos puntas. No hay factores de las transiciones libres exteriores en esta constante. Con la hipótesis sobre las variaciones de las medidas, Fubini es legítimo también al tomar valores absolutos dentro de los productos. En efecto $W/9$ pertenece a la bola unidad de $E$, por lo que $\int W(x)W(y)\,|A_l|(dx,dy)\le81\||A_l|\|$. Esto controla las integrales individuales y la misma serie de normas para las medidas positivas controla la suma. Sin identificación con medidas, (B) es una identidad de formas bilineales y no supone una representación de todo el dual por integración.

La transpuesta del lado derecho conserva el parámetro complejo del desplazamiento **original**. Si se redefine el desplazamiento como incremento en sentido inverso, hay que invertir también su signo en la inclinación. Para un desplazamiento de varianza cuatro en duración $j$, la transformada libre normalizada por $e^{-2z^2j}$ vale uno. Sin esta normalización, $\sum_j e^{2z^2j}G_j$ no converge en norma para $z$ real distinto de cero. En efecto su evaluación a $x=y=1$ ya diverge. Una precisión útil para el cálculo adyacente de [34, §3](34_serie_browniana.md) es que normalizar sólo por $e^{-2\theta^2j}$ en $z=\theta+i\xi$ deja el factor $e^{-2\xi^2j+4i\theta\xi j}$. El factor real escrito en el argumento de su (9) sirve **en módulo**. No interviene la fase en la cota de normas. Esto no constituye una revisión del resto de [34].

## 6. Extensión con el tamaño de las dos puntas

Propongo la siguiente variante para controlar la suma hasta los bordes cuando las alturas de las puntas lo permiten. Sea
$$
 \omega_n(a)=\frac{a/\sqrt n}{(1+a/\sqrt n)^9}.
$$
Con otra elección absoluta de $\eta_0$ suficientemente pequeña se tiene
$$
 \begin{split}
 \|F_n\|+|p_n|&\le C n^{-1}\omega_n(a),\\
 \|F_{n+1}-F_n\|+|p_{n+1}-p_n|+\|F_n-p_nh\|
      &\le C n^{-2}\omega_n(a),\\
 |R_{n,m}|&\le Cd\,\omega_n(a)\omega_m(b)
                       (n^{-2}m^{-1}+n^{-1}m^{-2}).
 \end{split}                                                     \tag{C}
$$
Si $a=0$ la entrada es cero. Para $a>0$ verifico primero los tres controles de $H_n$ de (4) con el factor $\omega_n(a)$.

* Si $a\le\sqrt n$, se integra en $x$ desde cero la derivada mixta correspondiente, que cuesta $Cn^{-3/2}$, o $Cn^{-5/2}$ con una derivada temporal. Para el resto de Taylor en $y$, se usa $\sup_y|\partial_y^3 k_n(a,y)|\le Ca n^{-5/2}$ por la misma integración desde $x=0$.
* Si $a\ge\sqrt n$, para $y\le a/2$ las derivadas gaussianas empleadas en §1 tienen un factor adicional $C\exp(-c a^2/n)$, también en $t\in[n,n+1]$. Para $y>a/2$ se acotan directamente el núcleo y su derivada por $Cn^{-1/2}$ y sus diferencias temporales por $Cn^{-3/2}$. Al dividir por $W(y)$ resulta en todos esos términos una cota $\le Cn^{-2}(\sqrt n/a)^8$. La función $r_n v$ también satisface esa cota **en esta región** por el divisor $W(y)$, ya que $(1+y)/W(y)\le C a^{-7}$ y el decaimiento gaussiano da $|r_n|\le C n^{-1}\sqrt n/a$. Esto da el factor pedido.

En la norma de sucesiones se divide el sumando de índice $n$ por $\omega_n(a)$. Aunque el peso no es monótono, para $1\le t\le n$ se cumple
$$
 \frac{\omega_t(a)}{\omega_n(a)}\le\sqrt{n/t},\qquad
       \sum_{t=1}^n t^{-1}\omega_t(a)\le C\sqrt n\,\omega_n(a).
$$
En las sumas cercanas y en el término de frontera de la diferencia se pierde sólo una constante. En las sumas lejanas de §2 se sustituye el logaritmo por $C\sqrt n\,\omega_n(a)$. Quedan respectivamente $C\eta n^{-1}\omega_n(a)$ y $C\eta n^{-2}\omega_n(a)$, suficientes para la contracción. En la proyección de §3 la cola $j>n/4$ con $F_{n-l-j}$ cuesta $C\eta n^{-5/2}\sqrt n\,\omega_n(a)$. Si $l>n/4$, se usa $\sup_{t\le n}\|F_t\|\le C\sqrt n\,\omega_n(a)$ y se paga $C\eta n^{-7/2}\omega_n(a)$. La parte cercana vuelve a perder sólo una constante. Esto prueba las primeras dos líneas de (C). En el argumento de (A), para $l>m/2$ se usa ahora $\sup_{t\le m}\|F_t^{Q,-}\|\le C\sqrt m\,\omega_m(b)$. La cola cuesta $Cd\,n^{-1}m^{-7/2}\omega_n(a)\omega_m(b)$. Para $l\le m/2$ se repite el argumento anterior con pesos comparables. Esto completa (C).

Al sumar sobre $n+m=N$ con las mismas dos puntas, resulta
$$
 \sum_{n=1}^{N-1}|R_{n,N-n}|
 \le \frac{Cd}{N}\big(\omega_N(b)J_N(a)+\omega_N(a)J_N(b)\big),
 \qquad J_N(x)=\sum_{t=1}^N t^{-2}\omega_t(x).
                                                                    \tag{D}
$$
En efecto, en $n\le N/2$ se tiene $m\ge N/2$ y $\omega_m(b)\le\sqrt2\,\omega_N(b)$. Se procede simétricamente en la otra mitad. Para $x>0$,
$$
 J_N(x)\le C\min(x,\ x^{-2},\ N^3x^{-8}).
$$
Basta usar $\omega_t(x)\le\min(x/\sqrt t,t^4/x^8)$ por separado y luego partir en $t=x^2$. Así si $a,b\ge\gamma\sqrt N$ se recupera $C_\gamma dN^{-2}$ **sin exigir** que la marca esté lejos de los extremos. En efecto para estas puntas cada término en (C) es ya $\le C_\gamma dN^{-3}$, por las potencias cuartas de $n/N$ y $m/N$. Todas estas estimaciones son de la densidad sin condicionar y admiten derivación en un disco interior bajo las hipótesis de §4.

La prueba de (C) funciona también para $W(x)=e^x$ tras cambiar constantes, pues domina a una constante por $(1+x)^8$. Con este último peso se puede además multiplicar la última línea de (C) a izquierda por
$$
                        e^{\lambda(a-b)-2\lambda^2(n+m)}
$$
y a derecha por $C(1+|\lambda|\sqrt{n+m})^C$, $|\lambda|\le1/2$ real. Para comprobarlo basta ponderar los datos $H_t$ de la entrada por $e^{\lambda a-2\lambda^2 n}$, $n\le t\le n+1$. En $a\le\sqrt n$ el factor es acotado por completar el cuadrado. En $a\ge\sqrt n$, completar el cuadrado en $a\pm y$ da, para las derivadas gaussianas de órdenes temporal $p$ y espacial $i$, la cota
$$
 C_{p,i} n^{-1/2-p-i/2}(1+|\lambda|\sqrt n)^{2p+i}
       e^{y/2}\exp\big(-c(a\pm y-4\lambda t)^2/n\big).
$$
Para $y\le a/2$ y $a\ge32(1+|\lambda|\sqrt n)\sqrt n$ se conserva el decaimiento en $a/\sqrt n$ en los argumentos de Taylor. Por debajo de ese umbral basta pagar otra potencia fija de $1+|\lambda|\sqrt n$ para obtener $(\sqrt n/a)^8$. Para $y>a/2$ alcanza el decaimiento de $e^{-y/2}$ al dividir por el peso, también para $r_n v$. Se repite la prueba hasta duración $n+m$ porque el peso exponencial en la duración es decreciente y el factor polinómico se puede fijar en la duración máxima. La entrada desde la derecha usa $-\lambda$.

## 7. Prueba contra la suma sin ninguna restricción de borde

La siguiente construcción usa sólo operadores de medidas positivas de duración uno. Fijemos $a=1$ y $t>0$ pequeño. Sean $\delta_x$ la evaluación en $x$ y
$$
 g=G\delta_1,\qquad
 A_1^P f=t f(2)\delta_1,\qquad
 \rho=\frac{h^P(2)}{h^P(1)},\qquad
 A_1^Q f=t\rho f(1)\delta_1.
$$
Los demás contactos son cero. La familia es constante en el parámetro complejo, $\rho\to2$ cuando $t\downarrow0$, y se cumple (1) para $t$ pequeño, con $d=\|A_1^Q-A_1^P\|\asymp t$. Por construcción $D_1 h^P=0$, por lo que $c=c'=0$. Definamos $u_n=\rho F_n^P(1)-F_n^P(2)$. Entonces
$$
 M_{n,m}=t u_n F_{m-1}^{Q,-}(1),\qquad |u_n|\le Cn^{-2}
$$
por (3). Para cada $j\ge1$ se tiene $k_j(1,2)<2k_j(1,1)$, pues el cociente de la izquierda entre la derecha es $e^{-3/(8j)}\cosh(1/(4j))<1$. En particular $g(2)<2g(1)$ y $u_1>0$ para $t$ pequeño.

La suma de $F_n^P$ converge en $E$, ya que $H_n=G_n\delta_1$ tiene normas sumables y la convolución en $\ell^1(E)$ contrae por $\sum_s\|U_s\|<1$. Su valor es $(I-GA^P)^{-1}g=g/(1-tg(2))$. Así,
$$
           \sum_n u_n=\frac{\rho g(1)-g(2)}{1-tg(2)}>0
$$
tomando $t$ suficientemente pequeño.

Tomemos la otra punta $b_N=2\sqrt N$. Para calcular el límite basta la cota sin proyectar
$$
 \|(I-S)F_j-H_j\|\le C\eta j^{-3/2}\log(2+j).
$$
Sale de (7) sumando $\|U_s\|\,\|F_{j-s}-F_j\|$ con (5)–(6). Hasta $j/2$ se usa $C s/j^2$ y en el resto la suma armónica para el índice positivo $j-s$. Por (4), al fijar $n$ y tomar $j=N-n-1$ se tiene
$$
      N F_{N-n-1}^{Q,-}(1)\ \longrightarrow\
                     2 c_*e^{-1/2}h^{Q,-}(1)>0 .
$$
Aquí se usa en cada $N$ la punta $b_N$ en toda la familia derecha. La convergencia se puede sumar contra $u_n$ en $n\le N/2$ por (6) y sumabilidad. Para $n>N/2$ el costo de la suma ya multiplicada por $N$ es $O(N^{-1}\log(2+N))$ por $|u_n|\le Cn^{-2}$. En consecuencia
$$
 \lim_{N\to\infty} N\sum_{n=1}^{N-1} M_{n,N-n}
     =2t c_*e^{-1/2} h^{Q,-}(1)
        \frac{\rho g(1)-g(2)}{1-tg(2)}>0 .
$$

Así, una sola marca en $n=1$ ya impide la cota de suma $O(dN^{-2})$ sin condición de interior, y ni siquiera la suma signada sobre todos los comienzos la satisface en general. El ejemplo no contradice (8) ni la aplicación con celdas exteriores libres y marca a distancias comparables. La identificación de contactos de [32], sus dos calibraciones y la elección de ventanas de puentes siguen siendo cuestiones diferentes del lema analítico.

### Integrar por traslación vertical tampoco basta para el ejemplo

En la misma construcción dejemos variar las puntas como $a\ge0$ y $b=a+2\sqrt N$. Denotemos por $u_n(a)$ la combinación anterior y por $g^a=G\delta_a$. Sea $L(f)=\rho f(1)-f(2)$. Para cada $a$ fijo se puede sumar la recursión en $E$ como antes. Dado que $GA^P f=t f(2)g$, el funcional $L(I-GA^P)^{-1}$ tiene la forma $\rho\delta_1+\kappa_0\delta_2$, y anula a $v$ por la elección de $\rho$. Se obtiene
$$
 U(a):=\sum_n u_n(a)=\tfrac{\rho}{2}\big(2g^a(1)-g^a(2)\big).
$$
Por (C) y $L(h^P)=0$ se tiene $\int_0^\infty |u_n(a)|\,da\le Cn^{-3/2}$, usando $\int_0^\infty\omega_n(a)\,da=C\sqrt n$. También se tiene esa cota para $2k_n(a,1)-k_n(a,2)$ por el resto de Taylor de §6. Se puede integrar en ambas series. Si $S_j(x)=\int_0^\infty k_j(a,x)\,da=2\int_0^x\phi_j(s)\,ds$, resulta
$$
 \int_0^\infty U(a)\,da
      =\tfrac{\rho}{2}\sum_{j\ge1}(2S_j(1)-S_j(2))>0 ,
$$
porque cada $S_j$ es estrictamente cóncava en el semieje positivo y vale cero en el origen.

Para cada $a,n$ fijos subsiste el límite anterior de $N F_{N-n-1}^{Q,-}(1)$ con punta $a+2\sqrt N$. En $n\le N/2$ se aplica convergencia dominada en $(n,a)$ por (6) y la integrabilidad conjunta de $u_n$. La parte con $n>N/2$ ya multiplicada por $N$ cuesta $O(t N^{-1/2}\log(2+N))$ tras integrar, usando la cota $Cn^{-3/2}$ recién obtenida. En consecuencia
$$
 N\int_0^\infty\sum_{n=1}^{N-1}
        M_{n,N-n}(a,a+2\sqrt N)\,da
 \ \longrightarrow\
 2t c_*e^{-1/2}h^{Q,-}(1)\int_0^\infty U(a)\,da>0 .
$$
Si además se divide por la densidad libre $\phi_N(b-a)=e^{-1/2}/\sqrt{8\pi N}$, la integral signada es de orden $d N^{-1/2}$, mayor que $d N^{-1}$. Es una obstrucción dentro del modelo **abstracto** de (1). No se han identificado estas medidas atómicas con las leyes de contacto brownianas de [32]. Para obtener el ahorro de ese programa sin distancias al borde habrá que usar información adicional.

### Variante con densidades suaves

El mismo contraejemplo admite medidas positivas de densidades suaves con soporte compacto. Sea $\mu_1$ una probabilidad de densidad suave soportada en $[0.9,1.1]$ y $\mu_2$ su imagen por $x\mapsto 2x$. En $A^P,A^Q,L$ se sustituyen las evaluaciones $\delta_1,\delta_2$ por $\mu_1,\mu_2$ y se toma $\rho=\mu_2(h^P)/\mu_1(h^P)$. La aparición de $F^{Q,-}_{m-1}(1)$ se cambia por $\mu_1(F^{Q,-}_{m-1})$. El funcional $L(I-GA^P)^{-1}$ ahora es $\rho(\mu_1-\mu_2/2)$ porque la perturbación sólo agrega un múltiplo de $\mu_2$ y el funcional resultante anula a $v$. La positividad a punta $a=1$ se conserva por
$$
 \frac{k_j(1,2x)}{2k_j(1,x)}
       =e^{-3x^2/(8j)}\cosh(x/(4j))<1
                    \quad (0.9\le x\le1.1).
$$
La positividad tras integración sale de $2S_j(x)>S_j(2x)$. Las mismas mayoraciones de (C) se aplican. Incluso se pueden dominar ambas densidades por la densidad de una celda browniana que toca la zona bajo cero sin bajar de $-2\delta$, para $\delta>0$ fijo. Por reflexión esta última es $\phi_1(x+y)-\phi_1(x+y+4\delta)$, estrictamente positiva en el soporte, y basta disminuir $t$. La dominación por sí sola tampoco da la estructura de una prueba de contacto.
