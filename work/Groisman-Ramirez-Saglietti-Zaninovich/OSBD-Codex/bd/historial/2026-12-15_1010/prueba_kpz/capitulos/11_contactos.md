# 11 · La ley en un contacto entre dos ofertas

Cuando se usan (6.5) o la compresión de §7.3 ya se han elegido un sitio y una fecha mirando la realización. No cabe suponer que alrededor de ellos las marcas tengan su ley original. Daremos un control integrado que permite recuperar una parte de la ganancia exponencial de una estimación a sitio y fecha fijos. En este capítulo reducimos el problema a la masa de los contactos ordinarios, que estimaremos en el capítulo siguiente.

## 1. Dos déficits

Sea $q$ de un compacto $K\subset(-r_*,r_*)$, ampliable con margen. Fijemos una de las dos reglas y llamemos $K_{u,0}(k,y)$ a su núcleo. Evolucionamos desde la misma entrada determinista $f$ a distintas fechas iniciales $a\in[a_0,0]$, $a_0$ finita arbitraria. Suponemos, con $\delta_0>0$ pequeño,
$$
                        |f_{k-1}-f_k-q|\le\delta_0
                         \qquad(k\in\mathbb Z).
$$
Leemos a tiempo cero en dos conjuntos finitos no vacíos de destinos, uno enteramente a la izquierda del otro. En cada conjunto añadimos premios arbitrarios enteros salvo una constante por conjunto. En particular a dos sitios solos se permiten premios reales. Sean $F,G$ los máximos respectivos. En un corte $a\le u<0$ escribamos sus precios
$$
 P_k=\max_{x\in A}\{K_{u,0}(k,x)+f^A_x\},\qquad
 Q_k=\max_{y\in B}\{K_{u,0}(k,y)+f^B_y\}.
$$
Provienen del futuro estricto, con soporte finito y valor $-\infty$ sin acceso. Se tiene $F=\max_k(h_k(u)+P_k)$, y lo mismo para $G$ con $Q$.

Tomemos $j=i+1$ si el primer grupo está a la izquierda y $j=i-1$ en el otro caso. Interesan los índices de contacto potencial
$$
             J_i=\{P_i,Q_j>-\infty,\ P_i+Q_j>P_j+Q_i\}.
$$
En $J_i$ definimos $b_{i,k}=\max(P_k-P_i,Q_k-Q_j)$ y, omitiendo el argumento $u$,
$$
 \begin{aligned}
  D_i&=\max_k(h_k+b_{i,k})-h_i=\max(F-P_i,G-Q_j)-h_i,\\
  D'_i&=\max_k(h_{\iota_i(k)}+b_{i,k})-h_i,
                 \qquad\iota_i(k)=k+\mathbf1_{\{k>i\}} .
 \end{aligned}
 \tag{11.1}
$$
El segundo sólo se usa en la regla clásica con $j=i+1$. Son déficits no negativos con una sola altura de referencia. El traslado en $D'_i$ abre el espacio de una columna como en (6.1).

## 2. La cota de contactos

Permitimos $\rho\in\mathbb R$ y una función acotada $\Omega\ge1$ con $\Omega(x+y)\le\Omega(x)e^{C_\Omega\sqrt{|y|}}$. Definamos
$$
 \begin{aligned}
   \omega_i&=\Omega(Q_j-P_i+\rho),\qquad X=G-F+\rho,\qquad
             \mathfrak M=\sup_{a_0\le a\le0}\mathbb E\Omega(X),\\
   \Lambda_a(Y)&=\frac1{\mathfrak M}
                \int_a^0\mathbb E\sum_i\mathbf1_{J_i}\omega_i Y_i(u)\,du .
 \end{aligned}
$$
Escribiremos un suceso por su indicador, $\Lambda$ por $\Lambda_a$ y $D$ por cualquiera de los dos déficits en su dominio. Sean
$$
 \begin{aligned}
  w(x)&=\exp\{x/\log^{100}(\mathrm e^{201}+x)\},\quad x\ge0,\\
  B_k(u)&=\sup_{m\in\mathbb Z}(|h_{k+m}(u)-h_k(u)+qm|-\gamma|m|)^+ .
 \end{aligned}
$$
La función $w$ es creciente, submultiplicativa frente a sumas y $\log w(x)=o(x)$. Los parámetros se fijan en el orden $\gamma>0$ suficientemente pequeño según $K$, luego $0<\delta_0<\gamma/8$.

**Proposición 19.** Para todo $z\ge0$ se tiene
$$
                         \Lambda(D\le z)\le C w(z).
 \tag{11.2}
$$
Dado $L\ge1$, sea $E=E(i,u)$ con probabilidad condicional $\le\epsilon$ en $J_i$ dados el futuro de $u$ y el pasado hasta $u-L$, o sólo la entrada y ese futuro cuando $u-a<L$. Para $\ell,x\ge0$ y cualquier sitio $k$ elegido a partir de $i,u$ y del futuro de $u$,
$$
 \begin{aligned}
      \Lambda(D\le z,E)&\le C w(z)w(CL)\sqrt\epsilon,\\
      \Lambda(D\le z,\ u-a\ge\ell,\ B_k(u-\ell)\ge x)
                &\le C w(z) w(C(1+\ell))e^{-d x}.
 \end{aligned}
 \tag{11.3}
$$
Las constantes pueden depender de $K,\gamma,C_\Omega$. Son uniformes en las fechas, las entradas indicadas, los premios, los destinos y sus cantidades, $\rho$ y el supremo de $\Omega$.

## 3. Orden y niveles

En $J_i$ podemos elegir un nivel $l$ de la clase de residuos $f_y^B-f_x^A+\mathbb Z$ tal que
$$
                           Q_i-P_i\le l<Q_j-P_j.
 \tag{11.4}
$$
Se admiten extremos infinitos. Cada extremo finito pertenece a esa clase de residuos. Entre las filas con acceso a algún destino asignamos a F las de $P_k\ge Q_k-l$ y a G el resto. Por (1.4) y §7.1 las clases respetan el orden de los grupos. En efecto, en una inversión se podrían intercambiar las conexiones a los dos destinos que dan los precios, contradiciendo la desigualdad estricta de la clase G al sumar las comparaciones. Por eso para $u,l$ fijos hay a lo sumo un $i$ en (11.4), aun con huecos en el soporte.

Sean $M_l^F(u),M_l^G(u)$ los máximos de $h_k(u)+P_k$ y $h_k(u)+Q_k$ en las respectivas clases, con $-\infty$ en vacío. Son no decrecientes, acotados por $F,G$ respectivamente. En efecto seguir la continuación óptima del grupo propio conserva la clase, pues se podría anteponer el prefijo usado a toda comparación contraria en el nuevo corte. Y la altura en ese corte domina la que se obtiene siguiendo dicho prefijo. Esto vale también a ambos lados de una marca.

Si $D_i\le z$ podemos elegir $l$ en (11.4) con
$$
       |l-(G-F)|+|Q_j-P_i-(G-F)|
                  \le C(1+z+|h_i-h_j|).
 \tag{11.5}
$$
En efecto $F-P_i-h_i\in[0,z]$, $G-Q_j-h_i\in[h_j-h_i,z]$, $Q_i-Q_j\le z$ y $P_j-P_i\le z+h_i-h_j$. El nivel permitido más próximo a $Q_j-P_i$ cuesta a lo sumo uno además de las dos últimas cotas en parte positiva.

## 4. Detectar la violación de la envolvente

A fecha y sitio deterministas y para $x$ grande, $m\ne0$, sean $n=\lceil x+|m|\rceil$, $s_j=2^j n$ ahora con $j\ge0$. La violación de la envolvente de tolerancia $x$ en ese desplazamiento está cubierta por pruebas, una por índice $j$, que sólo consultan los relojes de las últimas $2s_j$ unidades o de la edad si es menor. Cada prueba tiene probabilidad
$$
                  \le C(1+s_j)^C e^{-d s_j/(j+1)^{16}}.
 \tag{11.6}
$$

Basta encerrar los gradientes por los de las rectas de precios $q\pm\delta_0$ mediante el orden. Para la regla de pares la recta es su propia imagen por $\mathcal L$ salvo una constante. Por (7.1) la diferencia a dos sitios está entre las dos diferencias de la regla clásica con ambos sitios trasladados cero o una unidad hacia la izquierda. Para la cota superior de las sumas de gradientes de izquierda a derecha usamos pues la regla clásica y
$$
               p_j=q+\delta_0+\frac{\gamma}{4(j+1)} .
$$
Por (8.11), para dos precios sucesivos la cantidad $A$ de (5.2) es $\ge d_0(j+1)^{-8}$, usando el piso por la cuarta potencia de la separación. Aplicamos (5.2) en las $|m|$ aristas a edades $s_j,2s_j$ hasta alcanzar la edad efectiva, acortando la última edad mayor según haga falta. El producto $s_j A$ es uniformemente grande para $x$ grande. En la última comparación basta el orden a igual edad para dominar la recta exterior de precio $q+\delta_0$ por la de precio $p_{j+1}$. Los fallos cuestan (11.6).

En la primera edad $n$ queda la recta a precio $p_0$, o directamente la de precio $q+\delta_0$ en la edad disponible si es menor. La suma en ella difiere en media de $q|m|$ en menos de $\gamma|m|/2$. Una fluctuación de tamaño $x+\gamma |m|/2$ cuesta $Ce^{-dn}$ por (1.9) en ambos sitios. Se incluye en la primera prueba y se refleja la regla clásica para el otro sentido. Esto demuestra (11.6). En particular, sumando en $j,m$,
$$
                         \mathbb P\{B_k(u)\ge x\}\le Ce^{-dx},
 \tag{11.7}
$$
pues $2^j/(j+1)^{16}\ge c'2^{j/2}$ y se puede usar $x/2$ para cubrir la igualdad.

## 5. Retirar un intervalo

Fijados los datos y una de las versiones de $D$, pongamos
$$
 \mathcal A=1+\sup_{a,z}\frac{\Lambda_a(D\le z)}{w(z)},\qquad
 \mathcal H=1+\sup_{a,z,x}
          \frac{e^{\theta x}\Lambda_a(D\le z,B_i(u)\ge x)}{w(z)} .
$$
Para $\theta>0$ suficientemente pequeño son finitos. En efecto las filas viables están en los conos de los destinos, que tienen tamaño medio acotado para los datos fijos. El perfil en el corte es independiente de esos conos y se aplica (11.7). Aquí alcanza la acotación de $\Omega$.

**Edad menor que $L$.** Dejemos los precios futuros fijos y pongamos la entrada $f$ directamente en $u$, indicando las lecturas con superíndice cero. Para cada futuro,
$$
       \sum_i\mathbf1_{J_i,D^0\le z}\omega_i
          \le C(1+z)e^{C\sqrt{1+z}}\Omega(X^0).
 \tag{11.8}
$$
La banda de gradientes permite cambiar de $D_i^0$ a $(D'_i)^0$ con error constante. En (11.5), $|f_i-f_j|\le C$, lo que restringe los niveles a un intervalo de largo $C(1+z)$ y da la comparación de los pesos. Cada nivel permite una sola fila.

Clasificamos por el largo máximo hacia $i$ desde la entrada. La primera clase llega hasta $m_0=\lceil C_0 L\rceil$ con $C_0$ grande. Las siguientes son $(m/2,m]$ con $m=2^j m_0$, $j\ge1$. En una clase con techo $m$ se cumple $h_i(u)-f_i\le C m$ por la banda. Las demás alturas no disminuyeron, luego $D^0\le D+C m$. Dados el futuro y el índice, la probabilidad de la clase junto con $E$ se acota por $\sqrt\epsilon$ en la primera clase y $C\sqrt\epsilon e^{-d m}$ en las otras por el cono y el mínimo con $\epsilon$. Aplicando (11.8) a nivel $z+C m$ e integrando se obtiene la primera cota de (11.3) en estas edades. En efecto $\mathbb E\Omega(X^0)\le\mathfrak M$ porque la fecha inicial $u$ está permitida, se integra a lo sumo un largo $L$ y $(1+y)^C e^{C\sqrt{1+y}}\le C' w(y)$ para cualquier $C$ fijo. El factor $L$ se absorbe aumentando la constante en $w(CL)$. Para edad menor que $\eta\le1$ y sin $E$, usando clases de una unidad el coste es $\le C\eta w(z)$.

**Edad al menos $L$.** Usamos las mismas clases de largo en las últimas $L$ unidades. En la clase de techo $m$ se tiene
$$
              h_i(u)-h_i(u-L)\le C m+B_i(u-L).
$$
Por monotonía, en $D\le z$ el déficit del perfil de $u-L$ con los mismos precios posteriores a $u$ y el mismo traslado si procede es $\le z+C m+B_i(u-L)$. Esta última condición se ve con el pasado hasta $u-L$ y el futuro de $u$. Dada esa información valen las cotas anteriores para las clases con $E$.

Separamos $B_i(u-L)\in[k,k+1)$, $k$ entero no negativo. El perfil antiguo tiene la ley del perfil en $u$ desde la entrada a fecha $a+L$, admisible y común a todos los cortes retenidos. El peso y los precios no cambian, pues provienen del futuro independiente. Así el coste integrado antes de multiplicar por la probabilidad condicional de clase con $E$ es a lo sumo
$$
         \mathcal H\sum_{k\ge0}e^{-\theta k}w(z+C m+k+1)
                  \le C_\theta\mathcal H w(z)w(C m).
$$
Se suman las clases y se añaden las edades cortas. Resulta
$$
       \Lambda(D\le z,E)
               \le C_\theta\mathcal H w(z)w(CL)\sqrt\epsilon.
 \tag{11.9}
$$

## 6. Cerrar la estimación auxiliar

Para la envolvente a fecha $u-\ell$ aplicamos (11.9) a cada prueba de (11.6) con $L=\ell+2s_j$, restringiendo a edades $\ge\ell$. El sitio elegido a través del futuro de $u$ queda fijado en la probabilidad condicional. Las pruebas se acortan a la edad disponible si hace falta. Usamos submultiplicatividad para separar $w(C(1+\ell))$. Cuando $n\to\infty$,
$$
           (1+s_j)^C w(C s_j)
                \le \exp\{o(1)s_j/(j+1)^{16}\}
$$
uniformemente en $j$, ya que $\log s_j=\log n+j\log2$ y $100>16$. La suma como en (11.7) da la segunda cota de (11.3) con factor adicional $C_\theta\mathcal H$ y tasa $d>0$ independiente de $\theta$. Para $x$ pequeño se usa directamente $\mathcal A\le\mathcal H$.

Elijamos $\theta<d$ y apliquemos esta cota a $\ell=0$, $k=i$. Para $x\ge x_0$ grande el cociente del segundo supremo es $\le\mathcal H/2$, y para $x<x_0$ es $\le e^{\theta x_0}\mathcal A$. Así $\mathcal H\le C\mathcal A$. Tenemos entonces (11.3) con un factor adicional $\mathcal A$ en cada línea. Sólo resta acotar $\mathcal A$, primero para el déficit ordinario y luego para el trasladado.

