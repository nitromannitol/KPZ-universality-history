# Revisión independiente de [281] · Costo individual y diagonales logarítmicas

**15 de diciembre de 2026. Dictamen favorable a la versión ampliada.** Revisé [281](281_diagonales_logaritmicas_y_evaluacion_individual.md), SHA-256 abreviado 949156ac35d18547, e [individual_forma.py](individual_forma.py), 461f27a7df08efc0. El agregado de §2 resuelve el único reparo de alcance que encontré en la primera versión f39058b0ad5d6a64. Se justifican las dos diagonales, el signo eventual de $R$, los encierros y los valores publicados. La conclusión asintótica es individual. Para la forma física sigue siendo necesario incluir los demás grupos de [265, (4)–(5)](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md).

Tomé como insumo aritmético [280](280_calculo_racional_de_grupos_forma_y_pendientes.md), f08bbaf8831ecded, con el [motor corregido](cajas_forma.py), e3703ec270a445c1, y su [dictamen](revision_280.md). Contrasté las fórmulas con [266, §§1–4](266_constante_individual_y_serie_convergente_con_logaritmos.md), 887c0fd4790369e6, la [identidad (R1) de su revisión, §5](revision_266.md), 4d4fa0009fdb8874, y la [segunda verificación](revision_266_variante.md), 9c5404552e9f04b4.

## 1. Extremo $\ell=1$, masa de retorno y normalización

En [03, §2](03_puente_todas_las_escalas.md) el argumento de continuidad sólo da directamente la cota estricta de la masa cerca de $\mu=1$. El control requerido hasta $\mu=2$ se obtiene sin prolongar (5) ni usar las aproximaciones de prefijo corto. Por [266, §1], $s=1-1/\mu$ y
$$
 \mu G_\mu=\frac{Y(s)}2
 \le\frac12\sum_{m\ge0}\frac{B_m}{m+1}
 =\frac12\int_0^1(1-v)^{-1/2}\,dv=1.
$$
Para $m=0$, $h_0(n)=2\mathbf 1_{\{n=0\}}$, $w_0=1/2$ y $\Pr(N_1=0)=(1+\theta)^{-1}$. El aporte real al lado izquierdo es a lo sumo $2/5$ por $\theta=(1-s)/2\ge1/4$, frente al $1/2$ de la cota. Queda $\mu G_\mu\le9/10$.

Para distinguir las dos variables, sea $x_0=\mu/(2\mu+1)$ en [03, (3)] y $x=\mu-1=\ell^{-1/2}$ aquí. El factor de retorno para $R\ge1$ es
$$
 \mathcal G(\boldsymbol\pi)x_0 \frac{x_0 V_R}{V_{R+1}}
 =\mu G_\mu\frac{x_0 V_R}{V_{R+1}}\le9/10,
$$
pues el último cociente es la probabilidad de primer acceso. Para $R=0$ se usa $q_0^\mu=1$. La raíz mayor de $z+1/z=2+1/\mu$ es al menos dos. En la recurrencia de [03], $U_{R+1}/U_R\to z_+(\mu)$ y $D_R>0$. Al restar $U_R/D_R-U_{R-1}/D_{R-1}$ se obtiene $1/(D_R D_{R-1})$, luego [03, (7)] vale hasta el extremo y $z_+-Y/2\ge11/10$.

En la [calibración de 264, §1](264_logaritmo_individual_y_desarrollo_a_todos_los_ordenes.md), $s=1/(1+\sqrt\ell)$ y $p(\ell)=s^2$. La expresión de §2 coincide con (R1) dividida por dos. En el programa `mitad` representa $\mu G_\mu$, `G` devuelve $(1-s)\mu G_\mu=G_\mu$ y `individual` devuelve $I=s^2/(z_+-\mu G_\mu)$. Esto comprueba los factores dos y $\mu$, incluido el ejemplo en $\ell=1$.

## 2. Dos verificaciones de los coeficientes y el signo

En [266, (1)] el prefactor de $F-H$ se reduce a $4/((1-s)(3-s))$. En $F(1-y)$ el factor de $\log y$ es $-c+O(y)$, en $H$ es $O(y)$ y $\log y=2\log s+\log((9-s)/(3-s)^3)$. El factor de $\log s$ en $Y'''$ es por ello $-(8c/3)(1+4s/3+O(s^2))$. Al integrar tres veces los grados cero y uno reciben respectivamente divisores 6 y 24 en su parte logarítmica. Después de dividir por dos resulta $-(2c/9)s^3(1+s/3+O(s^2))$.

Escribo el denominador en la variable $x$ como $P-\mathcal L Q$, $\mathcal L=\log\ell$. La sustitución $\log s=-\mathcal L/2-\log(1+x)$ da
$$
 Q=\frac c9 x^3(1-8x/3+O(x^2)),\qquad P=\kappa^{-1}-Ax+O(x^2).
$$
El factor de $\mathcal L^k$ es exactamente $s^2Q^k/P^{k+1}$ por la convergencia local de [266, §4]. La corrección relativa lineal suma $-2$, $-8k/3$ y $(k+1)\kappa A$. La desigualdad $A<\kappa^{-1}$ de [281] la acota estrictamente por arriba por $-1-5k/3$. El desarrollo es para cada $k$ fijo.

Hice una extracción distinta a partir de (2). Con $\mathfrak h_j$ el número armónico de índice $j$, $\mathfrak h_0=0$, usé
$$
 E_n=\mathcal L+4\log3+3\log(1+2x/3)-\log(1+8x/9)
       -3(\mathfrak h_{3n}-\mathfrak h_n).
$$
En efecto $y=x^2(9+8x)/(3+2x)^3$ y la diferencia armónica satisface la recurrencia de §3 abajo. En vez de derivar $F$, usé $(tH(t))'=F(t)$ y $H(1)=9c/2$ de [266, §§1–2]. Para $t=1-y$,
$$
 tH(t)=\frac{9c}2-c\sum_{n\ge0}\frac{C_n y^{n+1}}{n+1}
                      \left(E_n+\frac1{n+1}\right).
 \tag{V}
$$
La primitiva converge por integración de una serie acotada en valor absoluto por una constante por $1+|\log y|$ cerca de cero. Al desarrollar (2) como $Y/2=U+c(V+W(4\log3+\mathcal L))$, obtuve con fracciones los siguientes primeros coeficientes en $x$.

| Grado | $U$ | $V$ | $W$ |
|---|---|---|---|
| 0 | $5/3$ | $-9/2$ | $0$ |
| 1 | $-1$ | $9/2$ | $0$ |
| 2 | $4/3$ | $-5$ | $0$ |
| 3 | $-5/3$ | $146/27$ | $1/9$ |
| 4 | $2$ | $-101/18$ | $-8/27$ |

Restando de $z_+(1+x)$ resultan $P_0=\kappa^{-1}$, $P_1=-A$, $P_2=B$ y
$$
 P_3=\frac76-\frac{61\sqrt5}{250}-c\left(\frac{146}{27}+\frac49\log3\right)
    =-\frac12-\frac{61}{50\sqrt5}-g_2-g_* .
$$
El paso de $Y/2$ a $G_\mu$ por división por $1+x$ da $g_2=4-14c$ y $g_*$ de [266, (3)]. Con $Q_i=cW_i$ usé la recurrencia para $a_{nk}=[x^n\mathcal L^k]I$,
$$
 a_{nk}=\kappa\left(\mathbf1_{\{k=0\}}[x^n]s^2
     -\sum_{i=1}^n P_i a_{n-i,k}
     +\sum_{i=1}^n Q_i a_{n-i,k-1}\right),\qquad a_{n,-1}=0 .
$$
Se recuperan $(a_{20},a_{30},a_{40},a_{50})=(\kappa,-b_P,c_{\rm ind},d_*)$ de [114, §1](114_segundo_termino_de_la_forma_y_centrados.md), [143, §1](143_tercer_termino_del_costo_individual.md) y [266, (4)]. También $a_{51}=\kappa^2 c/9=L_*$, $a_{61}=L_*(2\kappa A-14/3)$ y $a_{82}=\kappa^3 c^2/81$. Los nueve valores de `constantes` tienen estas normalizaciones.

Tras el grado cinco, el resto regular es $O(x^6)$. Al retirar $a_{61}x^6\mathcal L$, el sobrante del término lineal en $\mathcal L$ es $O(x^7\mathcal L)$. La suma de todas las potencias $k\ge2$ se acota por $O(x^8\mathcal L^2)$ usando $|\mathcal L Q/P|\le1/2$ cerca de cero. Así $R(\ell)=a_{61}x\mathcal L+O(x)$ y se justifica el signo negativo eventual sin inferirlo de los ejemplos. El término $I$ es un costo y entra restando en la forma. Los cálculos no fijan el signo del residuo total ni un umbral exacto de cambio de signo.

## 3. Series, restos y operación del evaluador

El cociente $r_n=(n+1/3)(n+2/3)/(n+1)^2$ da por [266, §4]
$$
 D_n=3\log3-3(\mathfrak h_{3n}-\mathfrak h_n),\qquad
 D_{n+1}-D_n=\frac{2}{n+1}-\frac{2n+1}{(n+1)^2 r_n}.
$$
La diferencia se verifica agrupando los tres armónicos nuevos y el sustraído. Para $n\ge1$, $\sum_{j=n+1}^{3n}1/j<\int_n^{3n}du/u$, de modo que $0<D_n\le3\log3$ también para $n=0$. La expansión de $F$ tiene términos $c C_n y^n E_n$. Aplicar $-(9/2)y\,d/dy$ da precisamente los de $H$ con $1-nE_n$, incluido el uno proveniente de la derivada del logaritmo.

Se tiene $dy/ds=54s/(3-s)^4$, $y(1/2)=17/125$. Para $K=6+|\log y|$, basta incluso $|E_n|\le K$. Ambos términos de índice $n$, con sus prefactores, tienen módulo a lo sumo $5(K+1)(n+1)^2y^n$. El cociente de estos mayorantes es a lo sumo $4y$. Tras $N$ sumandos el primero omitido es el de índice $N$ y sale (3). En `_series`, al comprobar la parada, `mayor` contiene exactamente $(\sup y)^N$ con extremos racionales y $6-\inf\log y$ es un mayorante válido. La cola simétrica se añade después de multiplicar por $c$ o $9c/2$. Cada redondeo previo se hizo hacia afuera. Se respeta la cancelación en $H$.

En `pi`, el resto alternado está entre cero y el primer término omitido, en cualquiera de los dos sentidos. La diferencia de ángulos $4\arctan(1/5)-\arctan(1/239)$ está en el primer cuadrante y tiene tangente uno. La combinación de cajas con coeficientes 16 y $-4$ es correcta. En `directo` el término de índice $N$ ya incluye $C_Nt^N$ al verificar la parada. El resto positivo de $F$ se acota por ese extremo superior dividido por $1-\sup t$ y el de $H$ admite el factor adicional $1/(N+1)$. La protección por número de pasos y la exigencia $\sup t<1$ limitan este control opcional.

En `individual`, poniendo $r=\sqrt\ell$, la salida `renormalizado` encierra
$$
 ((I\ell-\kappa)r+b_P)r^2-c_{\rm ind}r
 =\ell^{5/2}(I-\kappa/\ell+b_P/\ell^{3/2}-c_{\rm ind}/\ell^2).
$$
Restar $L_*\log\ell$ y luego $d_*$ da exactamente `error_d`. No se toman cifras significativas como certificado después de la cancelación. El certificado es la caja resultante y su impresión exterior.

## 4. Comprobación del dominio durante el cálculo

Verifiqué además que la precisión interna de `individual` evita una división por una caja que toque cero, incluso con precisión base mínima y $\ell$ racional arbitrariamente grande. Sea $b$ la diferencia de longitudes binarias de numerador y denominador más uno. Para $\ell\ge1$ se tiene $b\ge1$ y $2^{b-2}<\ell<2^b$. Denoto por $p$ los bits de trabajo y por $\delta=2^{-p}$ el paso diádico. Entonces $p\ge33+5b\ge38$.

1. Las cajas de $s,x$ tienen extremos a distancia a lo sumo $2\delta$ de los valores exactos por el redondeo de la raíz y del recíproco. Sus extremos superiores no exceden $1/2,1$. Para $y$ el error de extremo es a lo sumo $10\delta$. Basta variar por separado los factores de $s^2(9-s)/(3-s)^3$ en $[0,1/2]$ para cada aparición de $s$. La suma de las cotas de las derivadas parciales queda bajo dos usando $3-s\ge5/2$. Como $s>2^{-1-b/2}$ e $y\ge s^2/3$, escribiendo $u=\sup y$ se obtiene
$$
 \inf y\ge\max(2^{-5-b},u/2),\qquad u\le 14/100.
$$
2. Por la reducción binaria de `logaritmo`, el error en cada extremo antes de `diadica(p)` es menor que $\delta$. Para exponente binario $j$ se trabaja con $p'=p+4+\operatorname{bitlen}(|j|)$ y el error se acota por $(3+2|j|)2^{-p'}$, incluido el redondeo del argumento reducido en $[1,2]$. Así el mayorante de $K$ es a lo sumo $6+(b+5)\log 2+2\delta\le p$. Al llegar a $N=p$ la cota (3) no excedería $5(p+1)^3(14/100)^p/(44/100)\le\delta$, comprobable en 38 y decreciente tras dividir por $\delta$. Por tanto $N\le p$.
3. El error de extremo de $D_n$ es a lo sumo $(n+4)\delta$ por las sumas racionales. Para los términos calculados rige $1<E_n<5-\log u\le p$, usando $\inf y\ge u/2$ y $3\log3+\log2<4$. El acumulador de $F$ es positivo y supera uno desde el primer término. Para $H$, antes del prefactor, un límite inferior es
$$
 1-\frac29(5-\log u)\frac{u}{(1-u)^2}-3p^3\delta>\frac12 .
$$
En efecto $C_n\le2/9$ para $n\ge1$, las potencias redondeadas por arriba son a lo sumo $u^n+\delta/(1-u)$ y se acumulan a lo sumo $p$ redondeos más. El término con $u$ crece hasta $14/100$. La caja de $c$ queda por encima de $1/4$ a estas precisiones, por lo que ambas cajas finales siguen siendo positivas tras las colas y los redondeos.
4. Los dos multiplicadores de $H,F$ dentro del corchete de (2) son positivos en las cajas. La cota superior de `mitad` es a lo sumo $(5+1/4)/3+\delta=7/4+\delta$. La inferior de `z` es al menos $1+(1+11/5)/4=9/5$ por la raíz de $5+4x$. Queda margen aun sin explotar las correlaciones de las apariciones de $s$.

Esta comprobación se refiere al dominio matemático de la evaluación principal con entradas exactas. No presupone una anchura decimal final uniforme, recursos ilimitados en una ejecución concreta ni que el control positivo termine con éxito para todo $\ell$.

## 5. Controles independientes y valores publicados

Ejecuté ambos comandos de [281, §3] con `python3 -B`. Para $\ell=1,4,10^2,10^6,10^{24}$ recuperé respectivamente $64,45,26,13,8$ términos de la serie en $y$. En el control positivo para los dos primeros fueron 270 y 757. Las dos cajas de los coeficientes y las tres de $R$ impresas en la nota coinciden con la salida.

Hice aparte un cálculo en memoria con intervalos racionales propios de 380 bits, raíces por raíz entera escalada, $\pi=4(\arctan(1/2)+\arctan(1/3))$ con 200 términos alternados por arco y logaritmos por reducción binaria y 130 términos en $w=(v-1)/(v+1)\le1/3$ para $1\le v\le2$. En la serie de $2\operatorname{arctanh}w$ la cola queda bajo $3/(261\cdot3^{261})$. Usé factoriales para $C_n$, sumas armónicas para $D_n$ y (V) para $H$. Con $K'=3\log3-\log y$ y el primer $N$ tal que $y^N\le10^{-115}$, las colas de $F/c$ y de la suma sustraída a $9/2$ en (V) tras dividir por $c$ están entre cero y
$$
 \frac{K'y^N}{1-y},\qquad \frac{(K'+1)y^{N+1}}{(N+1)(1-y)}
$$
respectivamente. Formé el residuo expandiendo los cuatro términos de la renormalización y usando los coeficientes de la recurrencia del §2. La tabla da encierros independientes $[d,d+1]\,10^{-30}$, todos dentro de los intervalos publicados.

| Magnitud | $d$ |
|---|---:|
| $a_{61}$ | $-21542090631491423115699428215$ |
| $a_{82}$ | $89092192911383702634157156$ |
| $R(10^2)$ | $72755849490587252290339181953$ |
| $R(10^6)$ | $596691876698590828027338888$ |
| $R(10^{24})$ | $-295851015246078709$ |

Comprobé intersección no vacía antes de la impresión para las nueve constantes a 1, 2, 4, 8, 32, 64 y 128 bits. Para los siete campos de `individual` comparé 22 casos, con $\ell=1,4,100,10^6,25/9,10201/10000,121/100$ a 1, 16 y 128 bits y $10^{24}$ a 128 bits. También coincidió el control `directo` de 64 bits en $1,4,25/9,10201/10000,121/100$. Las verificaciones finitas acompañan el argumento analítico y el control de errores. No queda una corrección pendiente para el alcance declarado de [281].
