# OSBD a densidad fija · Una cota inferior para la varianza de equilibrio

**13 de diciembre de 2026. Demostración bajo (CU).** Incorporamos la [propuesta de trabajo](../../OSBD_2_varianza.md) tras revisar sus deducciones y los insumos que se indican más abajo. Los §§1–4 siguen la nota original, con precisiones y vías alternativas en §5. Las fuentes principales son [Objetivo 1](../prueba_objetivo.md), [predicción del bit](../prediccion_bit.md), [borde y actividad](../borde_actividad.md) y [F](../../notas/F/OSBD_Bernstein_apertura.md). Se usan los máximos con premio $H=-\infty$ en ausencia de acceso y los momentos de la semilla con $H^+=0$ en ese caso.

## 1. Enunciado

Se usa el equilibrio ordinario $\mu_\rho$ de [A] §3 en un instante fijo, con los gradientes enteros $\eta_i=h_{i-1}-h_i$. Escribimos

$$
T_i=\eta_i-\rho,\qquad f_i=1+\eta_i^+,\qquad
v=v(\rho)=\mathbb E f_0,\qquad c=v'(\rho),\qquad M=\mathbb E f_0^2,
$$

$$
S_n=\sum_{i=1}^n\eta_i,\qquad Y_n=S_n-n\rho,\qquad
X_n=\sum_{i=1}^n(f_i-v),\qquad V_n=\mathbb E Y_n^2 .
$$

La corriente de una marca de $i$ mueve $f_i$ unidades de $\eta_i$ a $\eta_{i+1}$. En particular $v\ge1$ y (CU) da $0<c<1$. Se entiende uniformidad sobre cada compacto interior $K$ de pendientes, ampliado dentro del intervalo cuando corresponda. Definimos

$$
a_j=\operatorname{Cov}(f_0,\eta_j),\qquad
C_m=\sum_{j=1}^m a_j,\qquad
D_m=C_m+\tfrac12(M-v),\qquad m\ge1.
$$

El símbolo $D_m$ designa aquí la integral de (DeslizarEntero). Resulta

$$
\boxed{\displaystyle
c\,\frac{V_n}{n}
 = v + \frac2n\sum_{m=1}^n D_m + O_K(n^{-2/77}),
\qquad 0\le D_m\le C_K .}
\tag{1}
$$

En particular,

$$
\boxed{\displaystyle
\liminf_{n\to\infty}\inf_{\rho\in K}
\left(\frac{\operatorname{Var}_{\mu_\rho} S_n}{n}
             -\frac{v(\rho)}{v'(\rho)}\right)\ge0.}
\tag{2}
$$

El §5 mejora el resto de (1). Para (2) basta un error $o_K(1)$. No se estima todavía la velocidad de convergencia de las medias de Cesàro ni se afirma que converjan.

## 2. El término que aporta la integralidad

La cota superior sobre $C_m$ es (ActividadAcotada) de `avances/prueba_objetivo.md` §82. El punto esencial para el otro signo está en `avances/prediccion_bit.md` §12, fuera de los apartados de esa nota reproducidos en la versión reunida. (DeslizarEntero) da

$$
D_m=\int_{-\infty}^0\mathbb E\sum_i
\sum_{z=0}^{(e-d)^+-1}\min\{x^-,y^-+z\}\,du\ \ge 0.
\tag{3}
$$

Verificamos el paso desde la fórmula continua. Para los destinos $F=h_0(0)$ y $G=h_m(0)$, a tiempo de inserción $u<0$, sean $A_i^F,A_i^G$ las ganancias por una inserción en $i$. Sean $x=A_{i+1}^F-A_i^F$ e $y=A_{i+1}^G-A_i^G$. Las cantidades $d,e$ miden para los respectivos destinos la ventaja de insertar en orden $i,i+1$ frente al orden inverso. Todas son enteras, aunque $\rho$ pueda ser real. El centrado $m\rho$ desaparece en las diferencias.

En (IntercambiarMarca) de la prueba reunida §8.2 se sustituye el potencial continuo por

$$
\Psi_{\rm ent}(a,b)=\tfrac12(b^2-a^2)-\Phi(b-a),
\qquad \Phi(l)=\tfrac12 l^+(l^+-1).
$$

En los enteros, $\Phi(l+1)-\Phi(l)=l^+$. Si se requiere definir el potencial en todo el cuadrante se usa la misma fórmula para valores reales. Por §8.3, con $r=e-d$, el integrando residual se convierte en la suma orientada desde $0$ hasta $r-1$ de

$$
-y+(y^+-x^++z)^+-(y^--x^-+z)^+ .
$$

Cuando $r<0$ se tiene $y=0$ y la suma que se resta en $r\le z<0$ es nula. Cuando $r>0$ se tiene $x\le0$ y el sumando coincide con $\min\{x^-,y^-+z\}$ para $z\ge0$. Si $r=0$ la suma es vacía. Las dos implicaciones de signo provienen de las comparaciones de Monge de §8.3.

El potencial entero difiere del continuo en $(b-a)^+/2$. En el extremo inicial $-T$ el módulo en esperanza de la corrección sumada es a lo sumo $\tfrac12\mathbb E\sum_i |A_i^G-A_i^F|$, que tiende a cero por (DosDestinosMarca) y la extinción de marca para cada $m$ fijo. El otro término del extremo inicial es el mismo de §9. En el corte terminal, como $m\ge1$, una marca de prueba afecta instantáneamente sólo a su propia fila. Se tiene $P_0=-f_0^2/2+f_m/2$, por lo que la corrección en $P_0$ tiene media $v/2$. El término de borde de la identidad continua era $M/2$, por lo que queda $(M-v)/2$ en (3). El paso al pasado infinito se hace a $m$ fijo, antes de estimar las sumas en $m$.

Con la identidad continua sola, la cota inmediata sería $C_m\ge-M/2$. La mejora de $v/2$ por cada $m$ es precisamente lo que dará la positividad estricta. La finitud uniforme de $M$ se deduce de [F] (EspP) en una fila.

## 3. Suma exacta de la covarianza mixta

La estacionariedad de $\eta_0^2$ implica

$$
0=2\mathbb E[\eta_0(f_{-1}-f_0)]+\mathbb E[f_{-1}^2+f_0^2]
  =2(a_1-a_0+M).
$$

Por tanto $a_0-a_1=M$. Para $j\ge1$ vale $a_{-j}=a_{j+1}$, por (SimetriaActividad) de `avances/borde_actividad.md` §2. En efecto, para $j\ge2$ la estacionariedad de $\eta_0\eta_j$ da $a_{j+1}-a_j+a_{1-j}-a_{-j}=0$ y la mezcla espacial fija en cero la constante de diferencias. Se puede compensar por los momentos locales. Así,

$$
\begin{aligned}
\mathbb E X_nY_n
 &= n a_0+\sum_{j=1}^{n-1}(n-j)(a_j+a_{j+1})\\
 &=nM+2\sum_{m=1}^n C_m-C_n\\
 &=n v+2\sum_{m=1}^n D_m-C_n.
\end{aligned}
\tag{4}
$$

Esto es exacto, incluido el término de borde $-C_n$. La identidad usa las medias de las covarianzas con la actividad, que pueden tener signo individualmente.

## 4. Del flujo a la varianza en un intervalo

Damos el paso de pesos triangulares a un intervalo de longitud $n$. Usamos (PresionFinal) y [F] (EspP) de la prueba reunida §84, y para la actividad y la característica basta la potencia anterior $p=11/4$ de §§79–80. Operamos en el mismo equilibrio estacionario en todos los tiempos.

**Insumos cuantitativos.** Uniformemente para todo bloque de $l\ge1$ filas consecutivas,

$$
 \|Y_l\|_2\le C_K\sqrt l,\qquad
 \|X_l\|_2\le C_K l^{6/11}.
\tag{5}
$$

La primera cota es la de §84. Para la segunda, §80.1 con $p=11/4$, $\nu=8/15$ y pérdida $\epsilon=2/165$ da
$|\operatorname{Cov}(f_0,f_j)|\le C_K(1+|j|)^{-10/11}$, pues $\nu+\epsilon=6/11$. Si hace falta tomar una pérdida más pequeña, la cota sigue siendo válida. Sumar en los dos índices da (5). También se puede usar (DosPuntos) de `avances/pasado_simetrico.md` §5.

Para $a(t)=\lfloor ct\rfloor$ escribimos

$$
Z_i(t)=h_i(t)-h_{i-a(t)}(0)-tv+\rho a(t).
$$

Por (ViajeActividad) en `avances/borde_actividad.md` §3 y la estimación característica citada en §80.1,

$$
\|Z_i(t)\|_2\le C_K(1+t)^{4/11}.
\tag{6}
$$

La versión a potencia tres de §84 también basta.

**Primitiva para el indicador.** Sea $R_n(t)=\int_0^t (X_n(u)-cY_n(u))\,du$. Para $0\le t\le n$,

$$
\|R_n(t)\|_2\le C_K n^{15/11}.
\tag{7}
$$

En efecto, por compensación de las marcas en $1,\ldots,n$, la integral de $X_n$ difiere de la suma de las corrientes centradas en norma dos en a lo sumo $\sqrt{ntM}$. Por (6) el costo de reemplazar esas corrientes por
$\sum_{i=1}^n\sum_{d=0}^{a(t)-1}T_{i-d}(0)$ es a lo sumo $C_Kn(1+t)^{4/11}$. Por telescopía,

$$
Y_n(u)=\sum_{i=1}^n T_{i-a(u)}(0)+Z_0(u)-Z_n(u).
$$

La integral de los dos últimos términos cuesta a lo sumo $C_K(1+t)^{15/11}$ en norma dos. Multiplicar la integral del primer término por $c$ da la misma suma doble con un resto de a lo sumo un bloque de longitud $n$ multiplicado por una fracción. Su norma dos es $O_K(\sqrt n)$. Esto prueba (7).

**Suavizar sólo el segundo factor.** Para $m=\lceil n^{6/7}\rceil$ sea

$$
G_{n,m}(t)=\frac1m\sum_{q=0}^{m-1}\sum_{i=1}^n T_{i+q}(t).
$$

Por (5) y la desigualdad triangular,
$\|G_{n,m}\|_2\le C_K\sqrt n$ y $\|G_{n,m}-Y_n\|_2\le C_K\sqrt m$, pues sólo cambian dos bloques de largo $q$. Para el generador $\mathcal L$ del proceso de gradientes,

$$
\mathcal L G_{n,m}=\frac1m\sum_{q=0}^{m-1}(f_q-f_{n+q}),
\qquad
\|\mathcal L G_{n,m}\|_2\le C_K m^{-5/11}
$$

por (5). Por estacionariedad y la regla del producto aplicada a $R_nG_{n,m}$,

$$
n\,\mathbb E[(X_n-cY_n)G_{n,m}]
=\mathbb E[R_n(n)G_{n,m}(n)]
 -\int_0^n\mathbb E[R_n(u)\mathcal L G_{n,m}(u)]\,du.
$$

Aquí $R_n$ es continuo y de variación finita. A $n$ fijo, los momentos locales de cuarto orden y Cauchy–Schwarz aseguran la integrabilidad del término martingala compensado. Los corchetes se calculan sobre un número finito de filas. Volviendo a $Y_n$ en el segundo factor obtenemos

$$
\begin{aligned}
|\mathbb E X_nY_n-cV_n|
 &\le C_K\left(n^{15/11-1/2}
     +n^{15/11}m^{-5/11}+n^{6/11}\sqrt m\right)\\
 &\le C'_K n^{75/77}.
\end{aligned}
\tag{8}
$$

Las dos últimas potencias coinciden porque $15/11-30/77=6/11+3/7=75/77$. Insertando (8) en (4), usando la acotación de $C_n$ por ambos lados y dividiendo por $n$, se obtiene (1). La positividad de (3) y la separación de $c$ de cero en $K$ dan (2).

## 5. Verificaciones alternativas y mejora del resto

### 5.1. Dos comprobaciones locales

Otra forma de controlar el cambio de potencial es aplicar (IntercambiarMarca) solamente a $\Psi(a,b)=(b-a)^+$. En la notación del §2 su diferencia es
$$
 (y^+-x^++r)^+-(y^+-x^+)^+-(y^--x^-+r)^++(y^--x^-)^+
   =\min\{r^+,(x^--y^-)^+\}.
$$
Para $r<0$ se usa $y=0$, y para $r>0$ se usa $x\le0$. Estas propiedades de [Objetivo 1] §8.3 incluyen las faltas de acceso. En efecto $x>0$ satura $d$ en $(1+H_i-H_{i+1})^+$, con $H_i=1+\max(h_i,h_{i-1})$ inmediatamente antes de la prueba. Para $e<d$, $y>0$ saturaría $e$, y $y<0$ garantizaría junto con $d>0$ las dos conexiones cruzadas. El intercambio de caminos da entonces una ventaja del origen izquierdo para el primer destino al menos igual a su ventaja positiva para el segundo. La fórmula de $d$ de §8.3 implica $d\le e$.

El extremo final del nuevo potencial sumado es $f_m$. El inicial se anula en primera norma por (DosDestinosMarca). De ahí que la integral del mínimo sea exactamente $v$. En (DeslizarActividad) el integrando en $z$ es afín en cada intervalo unitario de extremos enteros. Su integral menos la suma de valores izquierdos resulta, por telescopía, la mitad del mínimo recién calculado. Restando $v/2$ se recupera (3). Se evita así modificar los términos en $Q L$ de [Objetivo 1] §§8–9.

Para la simetría de §3 basta la pareja vecina. La única marca que cambia a la vez $\eta_0,\eta_1$ es la de cero. El término conjunto es $-f_0^2$. Por estacionariedad,
$$
 0=a_2-a_1+a_0-a_{-1}-M .
$$
Como $a_0-a_1=M$, se obtiene $a_2=a_{-1}$ y la ecuación de diferencias de §3 da toda la simetría. El borde en (4) se comprueba también con $n=1$, para el que $M+2 C_1-C_1=a_0$.

### 5.2. Estimaciones de intervalo

Para todo $\epsilon>0$ y $1\le q<\infty$ fijos se tiene
$$
 \|X_l\|_2\le C_{K,\epsilon} l^{1/2+\epsilon},\quad
 \|Y_l\|_q\le C_{K,q}\sqrt l,\quad
 \|Z_i(t)\|_q\le C_{K,q}(1+t)^{1/3}.
 \tag{Transporte}
$$
La segunda cota es (EspP) con $p=3$. Para la primera basta [Objetivo 1] §80.1 con $p<3$ tan próximo a tres que $\nu=2/(p+1)<1/2+\epsilon$, y pérdida $\delta>0$ con $\nu+\delta<1/2+\epsilon$. En el cálculo a distancia $j$ se usan tiempo $\lfloor j^{1/\xi-\delta}\rfloor$, $\xi=(p+1)/(2p)$, y desplazamientos de pendiente $\pm j^{-(1-\nu)+\delta}$. La separación típica de orígenes y el radio disponible en los dos tubos disjuntos, divididos por la escala transversal, son de orden $j^{\xi\delta}$, pues $1/\xi=2-\nu$. El error en el producto por cambiar independientemente los relojes exteriores a los tubos es menor que cualquier potencia inversa por [G] (TubM) y Hölder. Condicionalmente al pasado los dos cálculos modificados son independientes. Por el cruce con los dos comparadores de entradas independientes de ese pasado, [G] (OriM) y la cota local de Lipschitz de $v$, cada media condicional centrada tiene segunda norma $O(j^{-(1-\nu)+\delta})$. Sumar la cota $C(1+j)^{-2(1-\nu)+2\delta}$ con las multiplicidades del intervalo da el resultado.

Para la tercera cota se emplea el argumento de [Objetivo 1] §§83.2 y 84. El puente desde $i-\lfloor ct\rfloor$ de [F] (Pu) controla la parte negativa. En el fallo de acceso, exponencialmente raro, se puede usar la altura inicial en $i$ y los momentos espaciales. Para la parte positiva, en las dos rectas de pendientes $\rho\pm t^{-1/3}$ el exceso positivo sobre la velocidad respectiva tiene cola exponencial a escala $t^{1/3}$ por (PresionFinal) a parámetro $t^{-1/3}$ y supermultiplicatividad. A distancia $d$ del origen característico se gana $d t^{-1/3}$ salvo un costo $O_K(t^{1/3})$ por (CU). En cada lado de la entrada, el máximo de las sumas centradas hasta largo $l$ tiene norma $q'>2$ a lo sumo $C_{q'}\sqrt l$ por descomposición diádica y (EspP). En las coronas $2^j t^{2/3}\le d<2^{j+1}t^{2/3}$ se resta $2^j t^{1/3}$, de modo que los momentos positivos de orden $q$ del exceso son sumables tomando $q'>2q+2$. La zona central obedece a la misma cota maximal. Para tiempos acotados bastan la compensación a momentos altos y los momentos locales.

### 5.3. Aprovechar las cancelaciones del borde

Al volver de $G_{n,m}$ a $Y_n$ en la esperanza de (8) se puede pagar $O_K(m)$. En efecto, para todo $j$, $|\mathbb E X_n T_j|=|\sum_{i=1}^n a_{j-i}|\le C_K$ por los dos lados de la cota de $C_l$ y la simetría. El costo de trasladar en $q$ la segunda suma es $O_K(q)$ por los dos bloques de borde. En el otro término,
$$
 \mathbb E[Y_n(\tau_qY_n-Y_n)]
       =-\tfrac12\|\tau_qY_n-Y_n\|_2^2=O_K(q)
$$
por estacionariedad espacial y (EspP), con $\tau_q$ la traslación a la derecha. Promediar da el costo anunciado. Con (5)–(7) y $m=\lceil n^{15/16}\rceil$ el error en (1) mejora a $O_K(n^{-1/16})$.

Para $1\le t_*\le n$, (Transporte) en la cuenta de §4 da
$\sup_{0\le t\le t_*}\|R_n(t)\|_2\le C_K n t_*^{1/3}$ y
$\|\mathcal L G_{n,m}\|_2\le C_{K,\epsilon}m^{-1/2+\epsilon}$.
La misma integración por partes hasta $t_*$ da
$$
 |\mathbb E X_nY_n-cV_n|
 \le C_{K,\epsilon}\big(n^{3/2}t_*^{-2/3}
                   +n t_*^{1/3}m^{-1/2+\epsilon}+m\big).
$$
Tomando $t_*=n^{15/16}$ y $m=\lceil n^{7/8}\rceil$ resulta
$$
 cV_n/n=v+2n^{-1}\sum_{l=1}^n D_l+O_{K,\epsilon}(n^{-1/8+\epsilon}).
 \tag{VarEntera}
$$
El minorante (2) sólo usa $o_K(1)$. Incluso en la versión original se puede prescindir de la cota superior de $C_n$ en el último borde, pues $|C_n|\le C_K\sqrt n$ por Cauchy–Schwarz y (EspP). La acotación uniforme de todos los $D_m$ sí usa (ActividadAcotada).

## 6. Lectura de la fórmula

Por (1), para cada pendiente interior, la existencia de $\chi=\lim V_n/n$ equivale a la convergencia de las medias de Cesàro de los $D_m$. Si su límite es $D$, entonces $\chi=(v+2D)/c\ge v/c>0$. Todos los puntos de acumulación están entre $v/c$ y una constante localmente uniforme. Esta información no da convergencia de las medias ni independencia de incrementos. Las consecuencias para los campos y las corrientes se tratan en [la nota siguiente](consecuencias.md).
