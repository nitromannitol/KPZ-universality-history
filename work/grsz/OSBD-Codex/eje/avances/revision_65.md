# Revisión adversarial de [65] · Referencia GUE y variación de medidas

**13 de diciembre de 2026.** Revisé [65, §§1–4](65_tasa_gue.md) contra [28, (1)] y [31, §2.1] de la [edición integrada](manuscrito_eje.md) y las fuentes de Hermite y de colas. Rehice la normalización, los dos signos de la ecuación diferencial, la cancelación de primer orden, la cuenta en norma de traza y el paso a la variación de la medida firmada.

**Dictamen favorable a [65, (1)].** Las barras de variación pueden tomarse en el sentido de la masa total de la medida de variación, sin un factor dependiente de $N$. La deducción es para el valor puntual de la referencia continua. La fuente de Johnstone y Ma tiene una errata algebraica en una identidad posterior a las fórmulas requeridas. [65, (2)] evita esa identidad y usa el coeficiente correcto. El §5 da además una prueba directa del insumo de aproximación de Hermite en todo el semieje necesario. El §6 prueba por separado una mejora a la diferencia de densidades con peso $\exp(c|s|^{3/2})$. Ninguna de esas dos verificaciones adicionales se necesita para aceptar (1) con las citas dadas.

## 1. Ley matricial, normalización y núcleo

### 1.1. Cambio de convención

Por [28, (1)] la variable es
$$
 Y_N=N^{1/6}\big(L_N^B(0,1)-2\sqrt N\big).
$$
La línea superior ordenada en tiempo uno tiene la ley del máximo de los valores propios de [31, §2.1]. La densidad en la cámara decreciente es proporcional a $\Delta(x)^2\exp(-\sum_i x_i^2/2)$. Bajo $z_i=x_i/\sqrt2$ pasa a $\Delta(z)^2\exp(-\sum_i z_i^2)$, que es la convención unitaria de [Johnstone y Ma, §§1–2, pp. 1–2](https://arxiv.org/pdf/1110.0108v2#page=1), en adelante JM. Ordenar la muestra sólo introduce un factor constante en la cámara. Se tiene exactamente
$$
 Y_N\ \stackrel{\rm ley}=\ \frac{\max_i z_i-\mu}{\tau},
 \qquad \mu=\sqrt{2N},\qquad \tau=2^{-1/2}N^{-1/6}.
$$
En $N=1$ esto da una normal de varianza uno desplazada por $-2$. La condición de paridad en [JM, Teorema 2](https://arxiv.org/pdf/1110.0108v2#page=2) corresponde al caso ortogonal. Las entradas unitarias usadas aquí admiten todos los tamaños.

Según [JM, §2, p. 6](https://arxiv.org/pdf/1110.0108v2#page=6) se usan las funciones ortonormales
$$
 \phi_j(x)=\frac{e^{-x^2/2}H_j(x)}{(\sqrt\pi\,2^j j!)^{1/2}}.
$$
Defino $p_0=p_+$ y $p_1=p_-$ sólo en las cuentas con índice $a\in\{0,1\}$, de modo que
$$
 p_a(t)=\tau(2N)^{1/4}\phi_{N-a}(\mu+\tau t).
$$
Ambas funciones llevan el mismo prefactor y la misma escala $\tau$.

### 1.2. Verificación directa de los determinantes

El núcleo sin reescalar es la proyección
$$
 S_N(x,y)=\sum_{j=0}^{N-1}\phi_j(x)\phi_j(y).
$$
La densidad simétrica es el cuadrado del determinante de estas funciones en los $N$ valores propios dividido por $N!$, por el Vandermonde y la ortonormalidad. Expandiendo las dos permutaciones e integrando en $(-\infty,u]^N$ resulta el determinante de la matriz de Gram en ese intervalo. La matriz es la identidad menos la de Gram en $(u,\infty)$. Esta última y la compresión de $S_N$ a $(u,\infty)$ tienen los mismos valores propios no nulos, pues son $R^*R$ y $RR^*$ para la síntesis $R$ con las funciones restringidas. Se obtiene el determinante de Fredholm finito en [JM, (20)].

Además, por $\phi_j'=\sqrt{j/2}\,\phi_{j-1}-\sqrt{(j+1)/2}\,\phi_{j+1}$ se telescopa
$$
 (\partial_x+\partial_y)S_N(x,y)
 =-\sqrt{N/2}\,[\phi_N(x)\phi_{N-1}(y)+\phi_{N-1}(x)\phi_N(y)] .
$$
Se integra desde $(x,y)$ a $(x+v,y+v)$ con $v\to\infty$. Para $u=\mu+\tau s$ el cambio unitario a $L^2(0,\infty)$ da núcleo $\tau S_N(u+\tau x,u+\tau y)$. El diferencial de la variable integrada da otra $\tau$, y $\tau^2\sqrt{N/2}=\tfrac12(\tau(2N)^{1/4})^2$. De ahí
$$
 K_N(s)=\tfrac12(p_+\diamond_s p_-+p_-\diamond_s p_+)
       =G\diamond_s G-D\diamond_s D
$$
con $G=(p_++p_-)/2$, $D=(p_+-p_-)/2$. El operador es una contracción positiva por la compresión de la proyección, aun cuando el último miembro sea una resta. No se necesita que la derivada tenga signo como operador.

Esto concuerda con [JM, (18)–(21), p. 10](https://arxiv.org/pdf/1110.0108v2#page=10) y [JM, (22)–(25), p. 11](https://arxiv.org/pdf/1110.0108v2#page=11). La última fórmula da el núcleo de Airy $K_\infty(s)=A\diamond_s A$ para Tracy–Widom GUE, $A=\operatorname{Ai}$. También se puede identificar su determinante por el límite de las leyes de [28, (1)] en el origen y la convergencia en traza probada en §3.

**Cuidado con la fuente.** La identidad sin número de [JM, p. 11, después de (26)](https://arxiv.org/pdf/1110.0108v2#page=11) para ocho veces la diferencia de núcleos lleva un factor incorrecto en el último sumando. Si $P=p_++p_-$ y $Q=p_+-p_-$, la identidad correcta es
$$
 8(K_N-K_\infty)
 =(P+2A)\diamond_s(P-2A)+(P-2A)\diamond_s(P+2A)
                         -2Q\diamond_s Q .
$$
Los dos primeros productos suman $2P\diamond_s P-8A\diamond_s A$. El coeficiente impreso $-1$ en vez de $-2$ dejaría un resto $Q\diamond_s Q$. [65] sólo cita (18)–(25) para esta parte y su expansión directa tiene exactamente el $-D\diamond_s D$ requerido.

## 2. [65, (3)] y el extremo izquierdo móvil

### 2.1. Entrada en un semieje fijo

Verifiqué [JM, Proposición 1, (12)–(13), p. 8](https://arxiv.org/pdf/1110.0108v2#page=8). Para $j=N,N-1$ se usa la función $\bar\phi_j=\tau(2N)^{1/4}\phi_j$ y el punto de giro $u_j=\sqrt{2j+1}$ de cada una. Fijada la cota inferior $s_L$, para $v\ge s_L$, el error de $\bar\phi_j(u_j+\tau v)$ frente a $A(v)$ es $\le C(s_L)N^{-2/3}e^{-v/2}$ para $N$ suficientemente grande según $s_L$. Para la derivada se compara $\tau\bar\phi_j'$ con $A'$, que es exactamente la derivada respecto del argumento escalado $v$.

Escribamos $\varepsilon=N^{-1/3}$. Por el desarrollo de $\sqrt{1\pm1/(2N)}$ se tiene
$$
 h_\pm=\frac{\sqrt{2N}-\sqrt{2N\pm1}}{\tau}
       =\mp\frac{\varepsilon}{2}+\frac{N^{-4/3}}{16}
                    +O(N^{-7/3}).
$$
En particular $t\ge-1$ implica $t+h_\pm\ge-2$ para $N$ grande. Basta $s_L=-2$ en la proposición. El centro $\sqrt{2N}$ del teorema unitario difiere del promedio de puntos de giro usado en [JM, (27), p. 12](https://arxiv.org/pdf/1110.0108v2#page=12). El error común $O(N^{-4/3})$ en las unidades escaladas es menor que $\varepsilon^2$. No se necesita trocar los centros de las distribuciones en variación total.

Por [JM, (14), p. 9](https://arxiv.org/pdf/1110.0108v2#page=9) y Taylor,
$$
 p_\pm(t)=A(t)\mp\tfrac12\varepsilon A'(t)
                     +O(\varepsilon^2e^{-t_+/2})\qquad(t\ge-1).
$$
En $t=-1$ se obtiene la misma afirmación derivada usando $A'''=A+tA'$. Al sumar las dos funciones se cancela el orden $\varepsilon$ y al restarlas se conserva a lo sumo ese orden. Quedan (3) en el semieje fijo y los datos iniciales requeridos en $-1$ para las ecuaciones del lado izquierdo.

En el [apéndice de JM, (85)–(86) y estimación de $E_{N2}$, pp. 24–25](https://arxiv.org/pdf/1110.0108v2#page=24) algunas expresiones de la prueba requieren leer $|s|$ en las cotas y ordenar los dos extremos $3s/4,5s/4$ si $s<0$. El enunciado de la proposición incluye $s_L<0$. Para evitar depender de esas simplificaciones de escritura, §5 reconstruye directamente toda la aproximación empleada aquí.

### 2.2. Signos y control hasta $-R_N$

La ecuación de Hermite [JM, (5), p. 7](https://arxiv.org/pdf/1110.0108v2#page=7) da
$$
 p_\pm''(t)=\left(t\mp\varepsilon/2+\varepsilon^2t^2/4\right)p_\pm(t)
$$
porque $2\mu\tau^3=1$, $\tau^2=\varepsilon/2$, $\tau^4=\varepsilon^2/4$. Para $u_\pm(x)=p_\pm(-x)$ se mantiene el signo de la segunda derivada, de modo que $u_\pm''+q_\pm u_\pm=0$ con
$$
 q_\pm=x\pm\varepsilon/2-\varepsilon^2 x^2/4 .
$$
En $1\le x\le R_N=N^{1/32}$ se tiene $q_\pm/x\ge1-\varepsilon/2-\varepsilon^2 R_N/4\ge1/2$ y $q_\pm'=1-\varepsilon^2x/2\ge0$ para $N$ grande. Para $u''+qu=0$ la derivada de $u^2+u'^2/q$ es $-q'u'^2/q^2$. Los datos de §2.1 implican $|u_\pm|\le C$, y el mismo cálculo con $q=x$ sirve para $A(-x)$.

Pongamos $g(x)=G(-x)$, $d(x)=D(-x)$, $a(x)=A(-x)$. Las ecuaciones exactas son
$$
 \begin{split}
 d''+xd&=-\varepsilon g/2+\varepsilon^2 x^2d/4,\\
 (g-a)''+x(g-a)&=-\varepsilon d/2+\varepsilon^2 x^2g/4 .
 \end{split}
$$
En $x=1$ los valores y primeras derivadas de $d,g-a$ son $O(\varepsilon),O(\varepsilon^2)$ respectivamente. El signo menos de las derivadas al cambiar $t$ por $-x$ no afecta estas cotas. Para $u''+xu=f$ y $E=u^2+u'^2/x$,
$$
 E'=\frac{2u'f}{x}-\frac{u'^2}{x^2}
 \le 2\sqrt E\,|f|/\sqrt x.
$$
Se integra la desigualdad para $\sqrt{E+\delta}$ y se deja $\delta\downarrow0$. En la primera ecuación, la cota constante de $g,d$ da
$$
 |d(x)|\le C(\varepsilon+\varepsilon x^{1/2}
                  +\varepsilon^2 x^{5/2})
           \le C\varepsilon(1+x)^3.
$$
La segunda recibe entonces un forzamiento $\le C\varepsilon^2(1+x)^3$ en módulo. Al integrarlo con el peso $x^{-1/2}$ se obtiene $|g-a|\le C\varepsilon^2(1+x)^4$. Así se prueba [65, (3)] con constantes independientes de $N$. La extensión a la izquierda no utiliza una constante de JM en un semieje que se mueve con $N$.

## 3. [65, (4)–(7)] norma de traza y derivadas del determinante

### 3.1. Cambio de semieje en un espacio fijo

Para $a_v(x)=a(v+x)$ y $b_v(x)=b(v+x)$ en $L^2(0,\infty)$ se tiene
$$
 a\diamond_s b=\int_s^\infty a_v\otimes b_v\,dv .
$$
Son funciones reales. La integral existe en norma de traza por
$$
 \|a_v\otimes b_v\|_1=\|a_v\|_2\|b_v\|_2,\qquad
 \int_s^\infty\|a_v\|_2^2\,dv=\int_s^\infty(t-s)|a(t)|^2dt
$$
y la correspondiente desigualdad de Cauchy–Schwarz. Las traslaciones son continuas en norma $L^2$ para $v$ en un entorno de cada punto, restringiendo primero a un semieje mayor. Resulta $(a\diamond_s b)'=-a_s\otimes b_s$ en norma de traza. En particular la segunda línea de (4) no exige uniformidad de las derivadas de Hermite en el extremo móvil.

Si $|a(t)|\le A_0(1+t_-)^j e^{-t_+/2}$, entonces
$$
 \|a_s\|_2^2\le C_j A_0^2(1+s_-)^{2j+1}e^{-s_+},\qquad
 \int_s^\infty\|a_v\|_2^2\,dv
       \le C_j A_0^2(1+s_-)^{2j+2}e^{-s_+}.
$$
En la diferencia de núcleos se usa
$$
 (G-A)\diamond_s G+A\diamond_s(G-A)-D\diamond_s D.
$$
Los dos primeros productos cuestan $\varepsilon^2(1+s_-)^6e^{-s_+}$ y el último $\varepsilon^2(1+s_-)^8e^{-s_+}$, salvo constantes. Las derivadas admiten esas mismas cotas. Esto prueba (4). También prueba que $K_\infty$ es contracción, porque para $s$ fijo hay convergencia en norma de traza y por tanto en norma de operador de las contracciones positivas $K_N$.

Para $s\ge-R_N$ se tiene $\varepsilon^2(1+s_-)^8=O(N^{-5/12})$ uniformemente. Por positividad y la representación integral,
$$
 \operatorname{tr}K_\infty(s)=\int_s^\infty(t-s)A(t)^2\,dt
 \ge s_-\int_0^1 A(t)^2\,dt .
$$
Para $s>0$ el lado derecho es cero y para $s\le0$ se restringe la integral a $[0,1]$. La constante es positiva. La diferencia de trazas se acota por la norma de traza de la diferencia, dando (5).

### 3.2. Derivadas en dimensión finita

Para $F(B)=\det(I-B)$, $0\le B\le I$, el punto delicado es que puede haber varios valores propios iguales a uno. En la base propia de $B$ se desarrolla como polinomio el determinante de $I-B-tuv^*-rwz^*$. El coeficiente de $t$ es
$$
 -\sum_i u_i\bar v_i\prod_{k\ne i}(1-\lambda_k)
$$
y el coeficiente mixto de $t\,r$ es
$$
 \sum_{i<j}(u_iw_j-u_jw_i)\overline{(v_i z_j-v_j z_i)}
                 \prod_{k\notin\{i,j\}}(1-\lambda_k).
$$
El segundo es exactamente $D^2F(B)[uv^*,wz^*]$. Las dos asignaciones de las direcciones a $i,j$ ya están en el producto de las dos diferencias. Un factor dos adicional sería incorrecto. Con vectores unitarios se tiene
$$
 \sum_{i<j}|u_iw_j-u_jw_i|^2=1-|\langle u,w\rangle|^2\le1
$$
y lo análogo para $v,z$. Cauchy–Schwarz en $i<j$ y en $i$ da las dos cotas de coeficientes por uno. Al omitir $k=1,2$ factores el producto complementario se acota por $\exp(k-\operatorname{tr}B)$ pues $0\le\lambda_i\le1$. La descomposición en valores singulares de cada dirección da (6) para direcciones arbitrarias, sin dividir por $1-\lambda_i$.

Para dos curvas $B,C$ la derivada de la diferencia se escribe
$$
 DF(B)[B'-C']+\int_0^1D^2F(C+u(B-C))[B-C,C']\,du .
$$
El segmento está en las contracciones positivas y su traza es al menos el mínimo de las trazas extremas. Se obtiene (7) sin costo de dimensión. El signo de la traza en el exponente es crucial para conservar la tasa en la cola izquierda.

## 4. Variación de la medida y usos puntuales

### 4.1. Compresiones y paso al límite

Tómense proyecciones ortogonales crecientes $P_m$ con rango finito y unión densa, independientes de $s$. Para $T=K_N(s)$ o $K_\infty(s)$, los valores propios ordenados de $P_mTP_m$, completados con ceros, son $\le$ los de $T$ por el principio variacional. Sus trazas convergen a la de $T$ por suma en una base adaptada. Así
$$
 |\det(I-P_mTP_m)-\det(I-T)|
 \le\sum_j|\lambda_j(T)-\lambda_j(P_mTP_m)|
 =\operatorname{tr}T-\operatorname{tr}(P_mTP_m)\longrightarrow0.
$$
Se usó la telescopía de productos de números en $[0,1]$. Sirve también con valores propios en uno.

En un intervalo compacto $[a,b]\subset[-R_N,\infty)$ se integra (7) en los rangos de $P_m$. El producto de normas del mayorante se acota ya por las normas sin comprimir, porque $\|P_mJP_m\|_1\le\|J\|_1$ y las derivadas se comprimen por la misma proyección. Se deja **dentro de la integral** el factor $\exp(2-\min(\operatorname{tr}P_mK_N P_m,\operatorname{tr}P_mK_\infty P_m))$. Está acotado por $e^2$ y converge puntualmente al factor con las trazas completas. Es prematuro insertar la cota inferior (5) en una compresión concreta. Por convergencia dominada del mayorante y convergencia en los dos extremos se puede aplicar (5) tras el límite. Con $H=F_N-F_\infty$ resulta
$$
 |H(b)-H(a)|\le\int_a^b h_N(s)\,ds,\qquad
 h_N(s)=C N^{-2/3}(1+s_-)^{10}e^{-s_+-c_1s_-}.
$$
La potencia diez es la suma de ocho de la diferencia de núcleos y dos de la derivada de $K_\infty$. El producto agrega decaimiento a derecha, que se puede descartar.

### 4.2. De intervalos a variación total

Para cualquier familia finita de intervalos disjuntos dentro de un compacto del semieje abierto $(-R_N,\infty)$, la suma de los módulos de los incrementos de $H$ se acota por la integral de $h_N$ sobre la unión. Así $H$ es localmente absolutamente continua y $|H'|\le h_N$ casi en todas partes. La medida firmada $\pi_N-\pi_\infty$ coincide allí con $H'\,ds$ porque coinciden en todos los intervalos semiabiertos. Por agotamiento su variación en el semieje está dominada por $h_N(s)\,ds$, y $h_N(s)\le C'N^{-2/3}e^{-c_2|s|}$ para cualquier $0<c_2<\min(c_1,1)$ ajustando la constante. Una cota de la norma uniforme de $H$ sola no daría esta conclusión.

Para el complemento se usan [DOV, Teorema 2.3, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15) y [DOV, Teorema 2.5, p. 16](https://arxiv.org/pdf/1812.00309v7#page=16). El segundo se refiere a $N^{1/6}|(WB^N)_1(1)-2\sqrt N|$, exactamente $|Y_N|$, para todo $N\ge1$ y todo umbral positivo. El primero da para el límite una cola derecha de exponente $3/2$ e izquierda de exponente $3$. Se puede pasar a desigualdades no estrictas reduciendo el umbral a la mitad. Así, para $\rho=\pi_N+\pi_\infty$, $R\ge1$,
$$
 \int_{(-\infty,-R]}e^{c|s|}\rho(ds)
 =e^{cR}\rho((-\infty,-R])
   +\int_R^\infty c e^{cu}\rho((-\infty,-u])\,du
 \le C e^{-c' R^{3/2}}.
$$
Esta cuenta incluye una eventual masa en $-R$. Con $R=R_N$ el error es $O(e^{-c'N^{3/64}})=o(N^{-2/3})$. Tomando $0<c<c_2$ en el semieje restante se obtiene [65, (1)]. Los tamaños finitos iniciales quedan incorporados aumentando $C$ por esas mismas dos colas.

### 4.3. Alcance de las consecuencias

La variación ponderada da la tasa de distribuciones acumuladas, medias y momentos de ambas partes de todo orden positivo fijo. Para los costos $(x-v)_+$ uniformes en $v$, se resta $(0-v)_+$ porque la masa de la diferencia es cero y el resto es de módulo $\le|x|$. Para $p\ge1$ también
$$
 \int_\mathbb R |v|^{p-1}|F_N(v)-F_\infty(v)|\,dv
 \le \frac1p\int_\mathbb R |x|^p|\pi_N-\pi_\infty|(dx).
$$
Se integra la cola izquierda para $v<0$ y la derecha para $v>0$. Esto justifica el uso de [65] en [66, §§4–5](66_estimaciones_osbd.md) para la referencia, incluido el costo $W_p^p$ por cuantiles. Para $W_p$ mismo el paso por esa potencia sólo da la raíz $p$-ésima de la cota. El resto de la transferencia a OSBD tiene otras entradas. En particular el plano a tamaño finito, centrado y reescalado por constantes deterministas, tiene soporte numerable y su distancia en masa total de variación a una ley continua es exactamente dos. No se transfiere (1) en esa métrica a la altura del plano.

## 5. Comprobación independiente de la aproximación de Hermite

Doy un cálculo alternativo que evita depender de los detalles del apéndice de JM. Para todo $t\ge-1$ y $a=0,1$ se obtiene
$$
 p_a(t)=A(t)+\varepsilon(a-\tfrac12)A'(t)
            +O(\varepsilon^2 e^{-t_+/2}).                       \tag{R1}
$$
El desarrollo también se puede derivar una vez en $t=-1$ con resto $O(\varepsilon^2)$. El contorno se mantiene a distancia $\varepsilon$ de la circunferencia de radio uno en coordenada logarítmica, lo que permite controlar simultáneamente el desarrollo y la cola de la integral.

### 5.1. Representación exacta

Por la [función generadora de Hermite, NIST DLMF 18.12.15](https://dlmf.nist.gov/18.12#E15), para $u=\mu+\tau t$ y $n=N-a$ se tiene
$$
 H_n(u)=\frac{n!}{2\pi i}\oint e^{2uz-z^2}\frac{dz}{z^{n+1}} .
$$
Se usa el círculo parametrizado por $z=\sqrt{N/2}\exp(-\varepsilon v)$ con $\Re v=1$, $|\Im v|\le\pi/\varepsilon$. Al orientar la integral vertical hacia arriba, la inversión del recorrido cancela el signo menos de $dz/z=-\varepsilon\,dv$. Se tiene
$$
 u^2/2=N+t/\varepsilon+\varepsilon t^2/4,\qquad
 2uz=(2N+t/\varepsilon)e^{-\varepsilon v}.
$$
Puesto que $\sqrt{(N-a)!}N^{-(N-a)/2}=\sqrt{N!}N^{-N/2}$ para los dos índices, queda exactamente
$$
 \begin{split}
 p_a(t)&=\frac{c_N}{2\pi i}
  \int_{1-i\pi/\varepsilon}^{1+i\pi/\varepsilon} e^{E_a(v,t)}\,dv,\\
 c_N&=\varepsilon\tau(2N)^{1/4}\pi^{-1/4}
              \sqrt{N!}\,N^{-N/2}e^{N/2}=1+O(N^{-1}),\\
 E_a(v,t)&=N f(\varepsilon v)+\frac t\varepsilon(e^{-\varepsilon v}-1)
                        -\varepsilon t^2/4-a\varepsilon v,\\
 f(w)&=2e^{-w}-\tfrac12 e^{-2w}+w-\tfrac32 .
 \end{split}
$$
La última estimación de $c_N$ usa Stirling. El prefactor común confirma tanto el exponente de $N$ como la potencia de dos de la normalización.

### 5.2. Cota integrable en el contorno completo

Sean $v=1+iy$, $\theta=\varepsilon y$, $\rho=e^{-\varepsilon}$. Entonces
$$
 \Re\,N[f(\varepsilon v)-f(\varepsilon)]
 =-4N\rho\sin^2(\theta/2)(1-\rho\cos^2(\theta/2))
 \le -c y^2 .
$$
En efecto $1-\rho\ge c\varepsilon$, $\sin^2(\theta/2)\ge\theta^2/\pi^2$ para $|\theta|\le\pi$ y $N\varepsilon^3=1$. El término $Nf(\varepsilon)$ está acotado por el desarrollo en cero. Para $t\ge0$, el término lineal en $t$ tiene parte real $\le -(1-\rho)t/\varepsilon\le-3t/4$ para $N$ grande. Para $-1\le t<0$ su parte real es a lo sumo $C+C\varepsilon y^2$ y se absorbe en la cota gaussiana. Escribiendo $E(v,t)=v^3/3-tv$, se concluye
$$
 \max(\Re E_a,\Re E)\le C-c y^2-\tfrac34 t_+ .
$$

En $|\varepsilon v|\le\pi+1$, Taylor con resto acotado en ese disco da
$$
 \begin{split}
 E_a&=E+\varepsilon J_a+\mathcal R,\qquad
 J_a=-v^4/4+t v^2/2-t^2/4-a v,\\
 |\mathcal R|&\le C\varepsilon^2(|v|^5+|t|\,|v|^3).
 \end{split}
$$
Se usó $f(w)=w^3/3-w^4/4+O(|w|^5)$. Con $Z=E_a-E$ se tiene $|Z|\le C\varepsilon(1+t^2)(1+|v|^4)$ en todo el contorno. No se presupone $|Z|\le1$ allí. Se integra el resto de Taylor de la exponencial sobre el segmento que une los dos exponentes,
$$
 e^{E_a}-e^E(1+\varepsilon J_a)
 = e^E\mathcal R+Z^2\int_0^1(1-u)e^{(1-u)E+uE_a}\,du .
$$
Así el módulo está acotado por
$$
 C\varepsilon^2(1+|t|^4)(1+|v|^8)\exp(-c y^2-3t_+/4).
$$
La integral es $O(\varepsilon^2e^{-t_+/2})$. Prolongar la integral de $e^E(1+\varepsilon J_a)$ a toda la vertical tiene un costo de ese mismo orden por la cola gaussiana en $|y|>\pi/\varepsilon$. El cambio de $c_N$ a uno es $O(\varepsilon^3e^{-t_+/2})$ por la cota directa del integrando original.

### 5.3. Identificación del término de primer orden

La [integral de Airy, NIST DLMF 9.5.4](https://dlmf.nist.gov/9.5#E4) puede llevarse a $\Re v=1$ con orientación ascendente. Para cada $t$ fijo, en los segmentos horizontales de cierre a altura $\pm Y$ y parte real $1\le b\le Y/\sqrt3$, se cumple $\Re E=b^3/3-bY^2-t b\le-c bY^2$ para $Y$ suficientemente grande. En la vertical el integrando es gaussiano en módulo salvo un factor constante. Por ello
$$
 \frac{1}{2\pi i}\int_{\Re v=1} v^k e^E\,dv=(-1)^k A^{(k)}(t).
$$
El coeficiente de $\varepsilon$ tras integrar es
$$
 -\tfrac14 A^{(4)}(t)+\tfrac12 t A''(t)
          -\tfrac14 t^2 A(t)+a A'(t)
 =(a-\tfrac12)A'(t),
$$
ya que $A''=tA$ y $A^{(4)}=2A'+t^2 A$. Para derivar en $-1$ se aplica al integrando el factor
$$
 \partial_t E_a=\varepsilon^{-1}(e^{-\varepsilon v}-1)
                         -\varepsilon t/2
 =-v+\varepsilon(v^2-t)/2+O(\varepsilon^2 |v|^3).
$$
En un entorno acotado de $-1$ la cuenta de §5.2 mantiene el decaimiento gaussiano aun con los nuevos factores polinómicos. Los dos primeros términos del producto son precisamente $\partial_t[e^E(1+\varepsilon J_a)]$. El resto integrado es $O(\varepsilon^2)$. Queda probado (R1) con los datos de borde para §2.2 y de forma independiente el signo contrario de las correcciones para las dos funciones de Hermite.

## 6. Mejora adicional a la diferencia de densidades

Se deduce incluso que las leyes de [65] tienen densidades continuas $f_N,f_\infty$ tales que, con ciertas constantes absolutas $c,C>0$,
$$
 \sup_{s\in\mathbb R} e^{c|s|^{3/2}}|f_N(s)-f_\infty(s)|
                       \le C N^{-2/3} .                         \tag{R2}
$$
En particular se puede usar en [65, (1)] el peso $\exp(c'|s|^{3/2})$ con $0<c'<c$. Explico el argumento completo para distinguirlo del dictamen sobre el texto.

### 6.1. Decaimiento para $t$ positivo

Para $t\ge1$ y las dos funciones $p_\pm$ fijemos $q(t)=t\mp\varepsilon/2+\varepsilon^2t^2/4\ge t/2$, $h=h_\pm$ de §2.1. La solución $r(t)=p_\pm(t)-A(t+h)$ satisface
$$
 -r''+q r=(t+h-q)A(t+h),\qquad |r(1)|\le C\varepsilon^2,\qquad
 \lim_{t\to\infty}r(t)=0 .
$$
El dato en uno se deduce de (R1) o de JM. El límite a derecha se toma para cada $N$ por el factor gaussiano y el decaimiento de Airy. Para $u\ge1$ la integral de Airy en la vertical $\Re v=\sqrt u$ da $|A(u)|+|A'(u)|+|A''(u)|\le C e^{-c_0u^{3/2}}$, pues allí el exponente tiene parte real $-2u^{3/2}/3-\sqrt u\,y^2$. Se absorben los factores polinómicos reduciendo $c_0$. La estimación vale también para $u\ge1/2$ aumentando $C$. Como $h=\mp\varepsilon/2+O(\varepsilon^4)$, el forzamiento tiene módulo $\le C\varepsilon^2(1+t^2)e^{-c_1t^{3/2}}$.

Con $\kappa>0$ suficientemente pequeño y $C_0$ grande, $w(t)=C_0\varepsilon^2 e^{-\kappa t^{3/2}}$ cumple
$$
 -w''+qw=\left(q-\tfrac94\kappa^2 t+
                  \tfrac34\kappa t^{-1/2}\right)w
 \ge \tfrac14 t w\ge |(t+h-q)A(t+h)|,\qquad w(1)\ge |r(1)|.
$$
Si $\pm r-w$ fuese positiva en algún punto, por su límite cero tendría un máximo positivo interior, incompatible con la desigualdad diferencial y $q>0$. Por tanto $|r|\le w$. Taylor de $A(t+h)$ y los dos valores de $h$ dan (3) de [65] con $e^{-c t_+^{3/2}}$ en lugar de $e^{-t_+/2}$, ajustando constantes en $[-1,1]$ y conservando las cotas de §2.2. El cálculo de §3.1 se mantiene con $e^{-c' s_+^{3/2}}$ en (4), ya que $(s+x)^{3/2}\ge s^{3/2}+x^{3/2}$ para $s,x\ge0$.

### 6.2. Crecimiento de la traza de Airy a la izquierda

Sea $u(x)=A(-x)$, de modo que $u''+xu=0$. Para $x\ge1$ defínanse
$$
 Z(x)=\sqrt x\,u^2+x^{-1/2}u'^2,\qquad
 W(x)=Z(x)+\frac{u u'}{2x^{3/2}} .
$$
Se tiene $2|u u'|\le Z$, $3Z/4\le W\le5Z/4$, y por derivación
$$
 Z'=-\frac{(u u')'}{2x^{3/2}},\qquad
 W'=-\frac{3u u'}{4x^{5/2}}.
$$
La solución es no trivial y $Z$ nunca se anula por unicidad de la ecuación. Como $|(\log W)'|\le Cx^{-5/2}$, resulta $Z(x)\asymp1$ para $x\ge1$. Además $(u'^2+xu^2)'=u^2$, luego
$$
 \int_0^X u(x)^2\,dx=\sqrt X\,Z(X)-u'(0)^2\ge c\sqrt X
$$
para $X$ suficientemente grande. Restringiendo la traza a $[-X/2,0]$ se deduce $\operatorname{tr}K_\infty(-X)\ge c X^{3/2}$ para $X$ grande. Por (4) de [65] se obtiene en $s\ge-R_N$
$$
 \min(\operatorname{tr}K_N,\operatorname{tr}K_\infty)\ge c s_-^{3/2}-C .
$$
Repitiendo §§3–4 con este control y §6.1, y absorbiendo las potencias de $1+s_-$ en la exponencial, se obtiene
$$
 |f_N(s)-f_\infty(s)|\le C N^{-2/3}e^{-c|s|^{3/2}}
          \quad\text{casi en todas partes en }s\ge-R_N .         \tag{R3}
$$
Aquí se puede tomar cualquier densidad del límite. Su existencia y su cota individual se obtienen aplicando la primera derivada de (6) a las compresiones de $K_\infty$ solo y pasando al límite como en §4.1. Así
$$
 0\le f_\infty(s)\le e^{1-\operatorname{tr}K_\infty(s)}
                  \|K_\infty'(s)\|_1
              \le C e^{-c|s|^{3/2}}\qquad\text{casi en todas partes}.
$$
Para $s<0$ arbitrario, las cotas para Airy y su traza no tienen la restricción $s\ge-R_N$. Basta $q=x$ en la energía de §2.2 para tener acotación de $A(-x)$ a toda distancia.

### 6.3. Densidades a la izquierda de $-R_N$

En la franja de [28, (1)] proyectemos los movimientos estándar en $[0,1]$ sobre
$$
 Z_0=N^{-1/2}\sum_{j=1}^N B_j(1).
$$
Es una normal estándar. Para cada fila queda $B_j(t)=\widehat B_j(t)+t Z_0/\sqrt N$ con toda la familia residual independiente de $Z_0$, por gaussianidad y covarianza nula. Toda trayectoria recibe la misma suma adicional $Z_0/\sqrt N$ al recorrer $[0,1]$. Por tanto $Y_N=U_N+N^{-1/3}Z_0$ con $U_N$ independiente de $Z_0$. La convolución gaussiana da una densidad continua $f_N$ con constante de Lipschitz $\le C N^{2/3}$ por la norma uniforme de la derivada del núcleo gaussiano.

Si una densidad $f$ tiene constante de Lipschitz $L>0$, entonces $F(s)\ge f(s)^2/(2L)$ integrando $(f(s)-Lr)_+$ para $r\ge0$ a la izquierda de $s$. Para $s\le-R_N$, por [DOV, Teorema 2.5](https://arxiv.org/pdf/1812.00309v7#page=16),
$$
 f_N(s)\le C N^{1/3}e^{-c|s|^{3/2}} .
$$
En este rango $|s|^{3/2}\ge N^{3/64}$, de modo que se absorbe un factor $N$ en la exponencial disminuyendo $c$. La cota individual de $f_\infty$ permite la misma absorción. Junto con (R3) se obtiene (R2) en supremo esencial. Los pocos tamaños iniciales admiten la misma conclusión aumentando $C$, usando para la derecha la cota simétrica $1-F(s)\ge f(s)^2/(2L)$ y la otra cola de DOV.

Las funciones $f_N$ son continuas y forman una sucesión de Cauchy en norma uniforme por el resultado en supremo esencial, aplicado a sus diferencias a través de $f_\infty$. El límite uniforme da una versión continua de $f_\infty$. La desigualdad ponderada pasa entonces de casi todo $s$ a todo $s$. Esto concluye (R2), que refuerza la cota puntual de la referencia y conserva la restricción de §4.3 sobre las leyes discretas.
