# OSBD a densidad fija · I. Equilibrio y presión

Cómo las respuestas a dos marcas consecutivas determinan la varianza del equilibrio, su límite browniano y el coeficiente cúbico de las presiones.

## Resultados del primer tomo

**Teorema de equilibrio.** Supongamos (CU) en un intervalo abierto $I$. En la ley ordinaria $\mu_\rho$ a tiempo fijo, con $S_n=h_0-h_n$, existe una función continua y positiva $\chi$ tal que
$$
  \chi(\rho)=\lim_{n\to\infty}\frac{\operatorname{Var}_{\mu_\rho}S_n}{n},
  \qquad v'(\rho)\chi(\rho)\ge v(\rho)+2d_K,\qquad d_K>0
$$
en cada compacto $K\Subset I$. Para $\rho_n\to\rho$ interior, el perfil linealmente interpolado en la malla $y=i/n$ cumple
$$
   \frac{h_i-h_0+\rho_n i}{\sqrt n}
      \quad\Longrightarrow\quad\sqrt{\chi(\rho)}B(y)
      \qquad\text{en }C_{\rm loc}(\mathbb R),
$$
donde la entrada tiene ley $\mu_{\rho_n}$ y $B$ es browniano bilateral estándar con ramas independientes. El error de la varianza por sitio y la distancia acotada Lipschitz a la ley browniana de varianza $\chi(\rho_n)$ en cada intervalo compacto son $O_{K,p}((\log(2+n))^{-p})$ para todo $p>0$. La constante para el perfil también depende del intervalo de observación.

**Teorema de la forma y de la presión.** En el mismo intervalo se tiene $v\in C^2(I)$ con $v''$ localmente acotada por arriba y separada de cero. Si $c=v'(\rho)$, entonces $g''(c)=-1/v''(\rho)$ y
$$
 \boxed{\displaystyle
  \lim_{b\downarrow0}\frac{P(b,\rho)-bv(\rho)}{b^3}
   =\lim_{b\downarrow0}\frac{L_c(b)-bg(c)}{b^3}
   =\frac{\chi(\rho)^2v''(\rho)}{24}.}
$$
Ambos límites son locales uniformes. El resultado vale en cada pendiente interior. Primero se demuestra una versión promediada que prescinde del desarrollo de segundo orden.

**Cómo leer estas afirmaciones.** El piso de varianza proviene de una identidad entera. La identificación de la varianza requiere comparar masas de contacto en escalas distintas. La ley gaussiana requiere además separar la respuesta local a una inserción del perfil visible a gran distancia. En particular, conocer la varianza no basta para determinar esa ley. Los capítulos 19 a 23 reúnen estos pasos. Los tres últimos estudian predicción espacial, desviaciones de la semilla y corrientes de equilibrio.

## Hipótesis, modelo y normalización

**Relojes y trayectorias.** Las filas de la recta entera llevan procesos de Poisson independientes de tasa uno. En una marca de la fila $i$ la altura cambia según
$$
       h_i\gets 1+\max\{h_{i-1},h_i\},\qquad
       \eta_i=h_{i-1}-h_i,\qquad f_i=1+\eta_i^+ .
$$
Desde el destino se lee la lista de marcas hacia atrás. En cada marca de la fila activa se cobra una unidad y se puede seguir en ella o retroceder una fila. El premio máximo entre $(i,s)$ y $(j,t)$ se escribe $H_{s,t}(i,j)$. En la composición por máximos y sumas se mantiene el valor $-\infty$ si falta acceso. Para los momentos ordinarios de la semilla $H(t,n)=H_{0,t}(0,n)$ se usa $H^+=\max(0,H)$.

**Forma y presiones.** Para la entrada afín $h_i(0)=-ri$ definimos
$$
 \begin{aligned}
 W_t(r)&=\max_i\big\{H_{0,t}(i,0)-ri\big\},&
 v(r)&=\lim_{t\to\infty}t^{-1}\mathbb E W_t(r),\\
 P(b,r)&=\lim_{t\to\infty}t^{-1}\log\mathbb E e^{bW_t(r)},&
 g(c)&=\min_r\{v(r)-cr\}.
 \end{aligned}
$$
La presión puntual $L_c(b)$ es el límite de $t^{-1}\log\mathbb E e^{bH(t,n)}$ cuando $t\to\infty$ y $n/t\to c$. Se toma $b>0$. La pendiente de los gradientes es $\rho$ y su característica avanza con velocidad $c=v'(\rho)$.

**Hipótesis de curvatura.** En un intervalo abierto $I$ se supone $v$ diferenciable, $0<v'<1$ y para cada intervalo compacto $K\Subset I$
$$
  0<\kappa_K\le\frac{v'(r')-v'(r)}{r'-r}\le\Gamma_K<\infty
      \quad (r,r'\in K,\ r\ne r').
  \tag{CU}
$$
Esta hipótesis es común a los resultados sobre OSBD. Las cotas se entienden localmente uniformes en la pendiente salvo indicación expresa. El equilibrio de gradientes $\mu_\rho$ de [A, §3](../../notas/A/OSBD_integrabilidad_bulk.md) se muestrea a tiempo y sitio fijos. Las leyes vistas desde una marca, un salto o una discrepancia se indican por separado.

**Fuentes.** Se conservan las siglas de [A] a [I] del [mapa](../../MAPA.md) y los rótulos del [Objetivo 1](../prueba_objetivo.md). Las secciones sin referencia externa se numeran dentro de cada capítulo. Las letras auxiliares se definen localmente. El índice de rótulos al final permite distinguir nombres repetidos.

## Recorrido de la prueba

**1. Una identidad con signo.** Escribimos $V_n=\operatorname{Var}S_n$. El capítulo 1 verifica que al comparar el orden de dos marcas aparece una suma discreta no negativa $D_m$. Con la masa $M_m=v/2+D_m$ queda
$$
            c\,\frac{V_n}{n}=\frac2n\sum_{m=1}^n M_m+o(1).
$$
Los capítulos 2 a 5 usan la cota de presión del Objetivo 1 y obtienen un control de máximos y premios altos sin usar el límite gaussiano. En el capítulo 3 se define la ley ponderada por el contacto. Una parte de la masa tiene integral conocida, lo que normalizará la comparación.

**2. Separar los caminos.** Los capítulos 6 a 11 limitan la probabilidad de que dos competidores disjuntos tengan premios casi iguales y acotan la cantidad de orígenes. Para utilizar esas estimaciones en un punto aleatorio de separación se pasa de los caminos ordinarios a la integral ponderada por una palabra de marcas de costo controlado.

**3. Repetir la comparación entre dos exteriores.** Los capítulos 12 a 18 son el paso central de la identificación. Después de la bifurcación se cuantifica la pérdida por seguir una de las ramas y dirigirse al otro destino. En dos cajas con distintos datos exteriores se fuerza una región interior común donde coinciden las respuestas a las inserciones. La exploración sucesiva conserva las leyes ponderadas. Se obtienen a la vez
$$
 \sup_{n\le m\le2n}|M_n-M_m|=O_{K,p}\big((\log n)^{-p}\big)
$$
para todo $p>0$ y una factorización contra tests Lipschitz del perfil.

**4. Determinar la ley y la constante.** El capítulo 19 suma las diferencias de masas, obtiene $\chi=2M_\infty/c$ e identifica el núcleo de una ecuación para las funciones características. El 20 abre los intervalos de uno en uno mediante convoluciones gaussianas, con control del error. El 21 prueba la desigualdad estricta en el piso de varianza. El 22 compara diferencias segundas a dos pasos en una misma ventana. El 23 aplica [E, §10](../../notas/E/OSBD_limite_singular.md) y la dualidad para la presión puntual.

**Controles.** Los [dictámenes de revisión](revision.md) y los [ensayos preliminares](programa_contacto.md) se conservan aparte. La identificación del paisaje del segundo tomo no interviene en ninguna de estas inferencias.

## Índice de la demostración

### I. La varianza y el contacto de dos caminos

- [1 · OSBD a densidad fija · Una cota inferior para la varianza de equilibrio](#capitulo-1)
- [2 · Consecuencias del piso de varianza bajo (CU)](#capitulo-2)
- [3 · Inserciones con varios destinos y una desigualdad triangular](#capitulo-3)
- [4 · Tres posiciones y máximos del perfil límite](#capitulo-4)
- [5 · Orden cúbico en la pendiente central sin suponer (IB)](#capitulo-5)

### II. Alturas, orígenes y bifurcaciones

- [6 · Regularidad vertical de máximos en una losa a densidad fija](#capitulo-6)
- [7 · Celdas cercanas al máximo en la escala difusiva exacta](#capitulo-7)
- [8 · Caminos disjuntos y coalescencia en la escala transversal](#capitulo-8)
- [9 · De la integral de contacto a la separación de dos caminos ordinarios](#capitulo-9)
- [10 · Estabilidad en un corte para trayectorias que continúan](#capitulo-10)
- [11 · Control simultáneo en coronas temporales](#capitulo-11)

### III. Comparación de las masas de contacto

- [12 · Sustitución localizada con un paso común](#capitulo-12)
- [13 · La pérdida por cambiar de destino después de una bifurcación](#capitulo-13)
- [14 · El peso de un contacto domina una separación elegida](#capitulo-14)
- [15 · Imponer premios localizados en una losa breve](#capitulo-15)
- [16 · Datos exteriores en una sucesión de cajas anidadas](#capitulo-16)
- [17 · Dos exteriores y una zona común de separación](#capitulo-17)
- [18 · Comparación de la etiqueta del contacto entre escalas](#capitulo-18)

### IV. El límite browniano y la forma

- [19 · Coeficiente de varianza e identificación del perfil de equilibrio](#capitulo-19)
- [20 · Abrir los intervalos de uno en uno · Prueba directa y tasa de (IB)](#capitulo-20)
- [21 · La cota de varianza por integralidad es estricta](#capitulo-21)
- [22 · La segunda derivada de la velocidad en todas las pendientes interiores](#capitulo-22)
- [23 · Promedio local y coeficiente cúbico de las dos presiones](#capitulo-23)

### V. Predicción, desviaciones y corrientes

- [24 · Predicción de un sitio y series de covarianzas de los gradientes](#capitulo-24)
- [25 · Semilla a tiempo finito y tasa exacta de la cola derecha](#capitulo-25)
- [26 · Ley de la corriente y respuesta espacial de la altura](#capitulo-26)

---

<a id="capitulo-1"></a>

## 1 · OSBD a densidad fija · Una cota inferior para la varianza de equilibrio

[Nota original](varianza.md) · [Índice](#índice-de-la-demostración)

**13 de diciembre de 2026. Demostración bajo (CU).** Incorporamos la [propuesta de trabajo](../../OSBD_2_varianza.md) tras revisar sus deducciones y los insumos que se indican más abajo. Los §§1–4 siguen la nota original, con precisiones y vías alternativas en §5. Las fuentes principales son [Objetivo 1](../prueba_objetivo.md), [predicción del bit](../prediccion_bit.md), [borde y actividad](../borde_actividad.md) y [F](../../notas/F/OSBD_Bernstein_apertura.md). Se usan los máximos con premio $H=-\infty$ en ausencia de acceso y los momentos de la semilla con $H^+=0$ en ese caso.

### 1. Enunciado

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

### 2. El término que aporta la integralidad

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

### 3. Suma exacta de la covarianza mixta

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

### 4. Del flujo a la varianza en un intervalo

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

### 5. Verificaciones alternativas y mejora del resto

#### 5.1. Dos comprobaciones locales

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

#### 5.2. Estimaciones de intervalo

Para todo $\epsilon>0$ y $1\le q<\infty$ fijos se tiene
$$
 \|X_l\|_2\le C_{K,\epsilon} l^{1/2+\epsilon},\quad
 \|Y_l\|_q\le C_{K,q}\sqrt l,\quad
 \|Z_i(t)\|_q\le C_{K,q}(1+t)^{1/3}.
 \tag{Transporte}
$$
La segunda cota es (EspP) con $p=3$. Para la primera basta [Objetivo 1] §80.1 con $p<3$ tan próximo a tres que $\nu=2/(p+1)<1/2+\epsilon$, y pérdida $\delta>0$ con $\nu+\delta<1/2+\epsilon$. En el cálculo a distancia $j$ se usan tiempo $\lfloor j^{1/\xi-\delta}\rfloor$, $\xi=(p+1)/(2p)$, y desplazamientos de pendiente $\pm j^{-(1-\nu)+\delta}$. La separación típica de orígenes y el radio disponible en los dos tubos disjuntos, divididos por la escala transversal, son de orden $j^{\xi\delta}$, pues $1/\xi=2-\nu$. El error en el producto por cambiar independientemente los relojes exteriores a los tubos es menor que cualquier potencia inversa por [G] (TubM) y Hölder. Condicionalmente al pasado los dos cálculos modificados son independientes. Por el cruce con los dos comparadores de entradas independientes de ese pasado, [G] (OriM) y la cota local de Lipschitz de $v$, cada media condicional centrada tiene segunda norma $O(j^{-(1-\nu)+\delta})$. Sumar la cota $C(1+j)^{-2(1-\nu)+2\delta}$ con las multiplicidades del intervalo da el resultado.

Para la tercera cota se emplea el argumento de [Objetivo 1] §§83.2 y 84. El puente desde $i-\lfloor ct\rfloor$ de [F] (Pu) controla la parte negativa. En el fallo de acceso, exponencialmente raro, se puede usar la altura inicial en $i$ y los momentos espaciales. Para la parte positiva, en las dos rectas de pendientes $\rho\pm t^{-1/3}$ el exceso positivo sobre la velocidad respectiva tiene cola exponencial a escala $t^{1/3}$ por (PresionFinal) a parámetro $t^{-1/3}$ y supermultiplicatividad. A distancia $d$ del origen característico se gana $d t^{-1/3}$ salvo un costo $O_K(t^{1/3})$ por (CU). En cada lado de la entrada, el máximo de las sumas centradas hasta largo $l$ tiene norma $q'>2$ a lo sumo $C_{q'}\sqrt l$ por descomposición diádica y (EspP). En las coronas $2^j t^{2/3}\le d<2^{j+1}t^{2/3}$ se resta $2^j t^{1/3}$, de modo que los momentos positivos de orden $q$ del exceso son sumables tomando $q'>2q+2$. La zona central obedece a la misma cota maximal. Para tiempos acotados bastan la compensación a momentos altos y los momentos locales.

#### 5.3. Aprovechar las cancelaciones del borde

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

### 6. Lectura de la fórmula

Por (1), para cada pendiente interior, la existencia de $\chi=\lim V_n/n$ equivale a la convergencia de las medias de Cesàro de los $D_m$. Si su límite es $D$, entonces $\chi=(v+2D)/c\ge v/c>0$. Todos los puntos de acumulación están entre $v/c$ y una constante localmente uniforme. Esta información no da convergencia de las medias ni independencia de incrementos. Las consecuencias para los campos y las corrientes se tratan en [la nota siguiente](#capitulo-2).

<a id="capitulo-2"></a>

## 2 · Consecuencias del piso de varianza bajo (CU)

[Nota original](consecuencias.md) · [Índice](#índice-de-la-demostración)

**13 de diciembre de 2026.** Se usan la ley ordinaria de la recta, [varianza](#capitulo-1) §§1–5, las notaciones de [G](../../notas/G/OSBD_RepQ_mejora_polinomica.md) §§11–14 y la potencia tres de [Objetivo 1](../prueba_objetivo.md) §84. Las constantes son uniformes sobre compactos interiores de pendientes. En particular se permiten sucesiones de pendientes $\rho_T\in K$. Al usar campos de premio, $H^+$ se reserva a los momentos y a la interpolación, y en las composiciones se mantiene $H=-\infty$ cuando falta acceso.

### 1. Perfil inicial, corrientes y dispersión de los incrementos

Escribimos $c=v'(\rho)$, $v=v(\rho)$ y $J_i(t)=h_i(t)-h_i(0)$, con tiempos bilaterales. (EspP) a potencia tres da los momentos de toda norma fija de los incrementos centrados de longitud $l$ acotados por $C_q\sqrt{l}$. En la interpolación espacial a escala $n$, el incremento de $x$ a $y$ dividido por $\sqrt n$ queda acotado en esa norma por $C_q\sqrt{|y-x|}$, usando la linealidad dentro de cada celda y separando a lo sumo dos fragmentos. Así hay ajuste en $C_{\rm loc}(\mathbb R)$. Si $X$ es cualquier límite de los perfiles centrados, tras extraer $\rho_n\to\rho_*$,
$$
 \frac{v(\rho_*)}{v'(\rho_*)}|y-x|
 \ \le\ \mathbb E(X(y)-X(x))^2\ \le\ C_K |y-x|,\qquad
 \|X(y)-X(x)\|_q\le C_{K,q}\sqrt{|y-x|} .
 \tag{Rugosidad}
$$
Se usa (2) de [varianza](#capitulo-1) con largo $\lfloor ny\rfloor-\lfloor nx\rfloor$ para $y>x$ e integrabilidad uniforme. Los incrementos son estacionarios y centrados. Por interpolación entre la primera y la cuarta norma, su primera norma es al menos $d_K\sqrt{|y-x|}$. Por centrado, cada una de las partes positiva y negativa tiene la mitad de esa esperanza. Para $x\ne y$, Cauchy–Schwarz implica que superan $\delta_K\sqrt{|y-x|}$ con probabilidad al menos $\delta_K>0$, por separado.

En la misma realización (Transporte) da para $t\ge1$
$$
 \left\|J_0(t)-tv-\sum_{i=1-\lfloor ct\rfloor}^0 T_i(0)\right\|_q
 \le C_{K,q}t^{1/3}.
$$
En particular $\operatorname{Var}J_0(t)=V_{\lfloor ct\rfloor}+O_K(t^{5/6})$ por Cauchy–Schwarz. Por (VarEntera), con $m=\lfloor ct\rfloor$ grande,
$$
 \frac{\operatorname{Var}J_0(t)}{t}
 = v+2m^{-1}\sum_{j=1}^m D_j+O_{K,\epsilon}(t^{-1/8+\epsilon}).
 \tag{VarCorriente}
$$
El piso temporal es $v$. El campo espacial se recupera en los incrementos temporales hacia adelante con inversión del argumento espacial. Con $B_n$ de (IB), para cada $A<\infty$,
$$
 \sup_{0\le s\le A}
 \left|\frac{J_0(ns)-nsv}{\sqrt n}- B_n(-cs)\right|\longrightarrow0
$$
en toda norma fija. En la malla de tiempos enteros físicos se aplica una unión en norma $q>6$ a (Transporte), con error $O(n^{-1/6+1/q})$. Redondeo e interpolación cuestan $O(n^{-1/2+1/q})$ por los momentos locales, monotonía de la corriente en una unidad y la cota para los gradientes. Se puede aumentar $q$ arbitrariamente. Para una lista bilateral se desplaza el origen al primer tiempo y se resta la lectura correspondiente al tiempo cero, por estacionariedad de los incrementos. Así, en ley, (IB) equivale a (IBQ) de [G] §11.1, con varianza temporal $c\chi$. Esta afirmación bilateral no identifica los tiempos negativos y positivos con una misma realización espacial a tiempo cero.

### 2. Campo límite y no degeneración

Tomamos $B=T^{1/3}$, $R=T^{2/3}=B^2$ y las coordenadas $i=\lfloor cTa+Rx\rfloor$, $j=\lfloor cTd+Ry\rfloor$. Por [G] §§14.1–14.3 los campos
$$
 \mathcal L_T(x,a;y,d)=
 \big[H^+_{Ta,Td}(i,j)+\rho(j-i)-T(d-a)v\big]/B,\qquad a<d,
$$
admiten límites continuos tras interpolación en compactos. Cada límite posee composición por el máximo, traslaciones en ley y losas de interiores disjuntos independientes. Para especificar las dependencias usadas aquí, (EscL) se cumple con $B^3/T=1$ por (PresionFinal) en una ampliación fija. El margen $T^{-1/4000}$ para los cambios de pendiente y las duraciones mínimas de orden $T^{9/20}$ de [G] §14.1 entran en [F] (Pu). En la malla de paso $\delta$ se emplean (IncL) a orden $q>64$ para sus $O(\delta^{-4})$ aristas y conectores en la última malla de paso comparable con $T^{-1/10}$. Su tolerancia $\delta^{1/4}B$ es mayor que la escala $(\delta T)^{1/3}$ por un factor de orden $T^{1/120}$. Acortando por dentro a tiempos enteros hay $O(T^4)$ pares de extremos posibles. Para esos conectores se toma un orden separado $Q>480$ en [F] (Pu), con error de unión $O(T^{4-Q/120})$ además del fallo exponencial de acceso. El cambio acotado del centro y el desplazamiento adicional de orden $\delta R$ cuestan $O(1+\delta B)$ en la tangente. En ésta se trunca primero el corte por (LocBl), después se usa la cola parabólica (ColL) en el límite. Desplazar tiempo y espacio puede mover una fila por redondeo, sin efecto por la aproximación uniforme. Estas estimaciones siguen válidas para pendientes variables en $K$.

En toda subsucesión se puede extraer
$$
 q_T(w)=\frac TB\left[v-\rho(c+wR/T)-g(c+wR/T)\right]
 \longrightarrow q(w)
$$
en $C^1$ local, con $q(0)=q'(0)=0$ y secantes de $q'$ entre $1/\Gamma$ y $1/\kappa$, siendo $\kappa,\Gamma$ los extremos para las secantes de $v'$ en (CU). Por dualidad y [F] (Pu) junto con el mayorante lineal,
$$
 \mathbb E|\mathcal L(x,a;y,a+s)+s q((y-x)/s)|\le C_K s^{1/3}.
 \tag{FormaL}
$$
Se fija primero $s>0$ y $x,y$ finitos. Se centra al desplazamiento exacto con su pendiente dual, eventualmente en la misma ampliación. El costo de redondeo dividido por $B$ desaparece. La constante es independiente de los valores fijados, permitiendo después tomar $s$ grande. El argumento da momentos de cada orden con la misma escala.

Por (Rugosidad) vale (AleL) con $2\alpha=1$. Recordamos el paso del §14.7. Si un límite fuese determinista sería de la forma $K_s(y-x)$. Componer $n$ veces el mismo desplazamiento y usar (FormaL) da $K_s(z)\le-sq(z/s)$. Si fuese estricta en $z$, por continuidad y convexidad uniforme el defecto frente a la tangente
$$
 -s q(z/s)-q'(z/s)(u-z)-K_s(u)
$$
tendría mínimo estrictamente positivo sobre $u$. Sumando en los $n$ desplazamientos de una descomposición de $nz$ se perdería una cantidad lineal en $n$, en contradicción con (FormaL). Por tanto el campo sería la forma completa.

Desde el equilibrio con ancla cero consideremos $Y=(h_{\lfloor csT\rfloor}(sT)+\rho\lfloor csT\rfloor-sTv)/B$, de media cero. La competencia desde cero y (Transporte) implican $\mathbb E Y^-\to0$ en tal subsucesión. Con acceso se usa el convergente $\mathcal L_T(0,0;0,s)\to0$, y sin él se usa Hölder y el fallo exponencial. Así $\mathbb E|Y|\to0$. Con el competidor desde $\lfloor R\rfloor$ se obtiene para todo $s>0$
$$
 \mathbb E X(1)^+\le s q(-1/s)\le1/(2\kappa s).
$$
Esto contradice (Rugosidad) al crecer $s$. **Ningún límite del campo es determinista.** No se presupone una ley para esos límites.

### 3. La ventana de presión y un conjunto excepcional

Bajo (CU) se cumple
$$
 \max_{|z-\rho|\le A_K b}\Delta_b(z)\ \ge\ d_K b^3 ,
 \qquad 0<b<b_K,\quad \rho\in K .
 \tag{VentL}
$$
Revisamos [G] §14.8. Si fallase elegiríamos $b\downarrow0$, $\rho\in K$ variable, $A_b\to\infty$ y $\epsilon_b\to0$ con $\Delta_b\le\epsilon_b b^3$ en la ventana. Se puede exigir $A_b b\to0$. Elegimos $l_b\to\infty$ con $\epsilon_b l_b^2\to0$ y ponemos $B=l_b/b$, $T=B^3$, $R=B^2$. Para $\theta>0$ fijo la convexidad en el parámetro y $\Delta_0=0$ dan
$$
 T\Delta_{\theta/B}(z)\le\theta\epsilon_b l_b^2\longrightarrow0 .
$$
En una cuádrupla fija la pendiente dual exacta se aparta de $\rho$ en $O(1/B)$, dentro de la ventana. La cota exponencial del premio lineal y el fallo de acceso despreciable dan, en cualquier límite extraído como en §2,
$$
 D(x,a;y,a+s)=-s q((y-x)/s)-\mathcal L(x,a;y,a+s)\ge0
$$
casi seguramente. En efecto, para un exceso $u>0$ antes del límite se paga a lo sumo $\exp(-\theta u+Ts\Delta_{\theta/B})$ más el error de acceso, con el centrado dual exacto. Se pasa al límite y después se toma $\theta\to\infty$. Basta continuidad desde puntos racionales.

Si $D$ fuese positivo con probabilidad positiva en algún punto, por traslación y continuidad existirían $s>0,w\in\mathbb R$ y $a_0,h,\pi>0$ tales que con probabilidad al menos $\pi$,
$$
 D(x,0;y,s)\ge h\quad (|x|\le a_0,\ |y-w|\le a_0).
$$
Para $n$ tramos de duración $s$ desde cero hasta $nw$, una lista óptima $x_j=jw+u_j$ satisface
$$
 D(0,0;nw,ns)\ \ge\
 \sum_{j=1}^n D(x_{j-1},(j-1)s;x_j,js)
       +(2\Gamma s)^{-1}\sum_{j=1}^n|u_j-u_{j-1}|^2 .
$$
Un defecto menor que $\delta n$ daría variación total de la lista $u$ a lo sumo $n\sqrt{2\Gamma s\delta}$. Desde cero se conserva el último redondeo en $(a_0/4)\mathbb Z$ mientras la distancia sea a lo sumo $a_0/2$, y al excederla se toma el punto de malla más cercano. Cada cambio consume al menos $3a_0/8$ de variación y su tamaño es a lo sumo la variación consumida más $a_0/4$. La variación de la lista redondeada en unidades de malla es a lo sumo $m=\lfloor C n\sqrt\delta\rfloor$, y hay a lo sumo $2^m\binom{n+m}{m}$ listas, distribuyendo módulos y signos.

Para cada lista determinista se trasladan las cajas al sitio $(j-1)w$ más el redondeo anterior y al tiempo $(j-1)s$. Por independencia de las losas, menos de $\pi n/2$ éxitos cuestan $e^{-c_\pi n}$. El logaritmo del número de listas dividido por $n$ tiende uniformemente a cero con $\delta$. Si $\delta$ es suficientemente pequeño, con probabilidad tendiente a uno todas tienen al menos $\pi n/2$ éxitos y a lo sumo $m\le\pi n/4$ cambios. En los éxitos sin cambio la caja contiene los dos sitios reales. El defecto excede entonces $\delta n$ para $\delta<h\pi/4$, lo que contradice (FormaL). Así $D=0$ y se contradice el §2.

Por convexidad de $P(b,\cdot)$ y secantes a paso $b$, (CU) y $0\le\Delta_b\le C b^3$ dan $|\partial_z\Delta_b|\le C_K b^2$ casi en todas partes, luego la cota de Lipschitz por integración. Por tanto en cada ventana de radio $(A_K+1)b$ hay un intervalo de largo al menos $d'_K b$ donde $\Delta_b(z)\ge d_K b^3/2$. En particular
$$
 \limsup_{b\downarrow0}\Delta_b(\rho)/b^3\ge d_K/2
 \quad\text{para casi todo }\rho\in K .
$$
Para justificarlo, donde falla esta última afirmación hay un entero $m$ tal que para todo $0<b<1/m$ se tiene $\Delta_b< d_K b^3/2$. Se puede cubrir este conjunto por conjuntos medibles usando umbrales racionales estrictamente inferiores a $d_K/2$, con desigualdad débil y $b$ racional por continuidad. Cada uno tiene en todo punto, a toda escala suficientemente pequeña, un agujero relativo uniforme por la ventana. No tiene puntos de densidad. La conclusión del límite superior vale a lo largo de cualquier sucesión prefijada $b_j\downarrow0$. Para excluir un punto de densidad bastan los agujeros relativos a los radios $(A_K+1)b_j$ y se usa la misma descomposición numerable con umbrales racionales. El conjunto excepcional puede depender de la sucesión. Esta prueba de (VentL) no da el inferior central para cada $b$.

### 4. Relojes futuros y colas en tándem

Con $\mathcal V(T)=\mathbb E\operatorname{Var}(J_0(T)\mid\eta(0))$ y
$K_m=\mathbb E\operatorname{Var}(h_{-m}(0)-h_0(0)\mid \mathcal A_m)$, donde $\mathcal A_m$ es la trayectoria bilateral de la corriente de entrada en $-m$, se cumple
$$
 \boxed{\quad\mathcal V(T)\asymp_K T^{2/3},\qquad K_m\asymp_K m^{2/3}.\quad}
 \tag{RuF}
$$
La cota superior de $\mathcal V$ usa la predicción de §1 y (Transporte). Para $K_m$ usamos $\rho m+J_{-m}(-m/c,0]-vm/c$ como predictor de la suma sin centrar, con la misma estimación característica entre $(-m,-m/c)$ y $(0,0)$. En ambos casos el error en cualquier norma fija $q\ge1$ es $O_{K,q}(T^{1/3})$ o $O_{K,q}(m^{1/3})$, también al usar la mejor predicción en segunda media, por Jensen y la desigualdad triangular.

Para el minorante seguimos [G] §14.9. Si $\mathcal V(T)/B^2\to0$, tomemos dos futuros independientes desde un mismo perfil anclado y $Y_T,\widetilde Y_T$ como $Y$ de §2 a $s=1$. Por traslación se tiene
$\mathbb E|Y_T-\widetilde Y_T|^2=2\mathcal V(T)/B^2$.
El par del primer $Y_T$ y el perfil inicial es independiente del campo de premios del segundo futuro. Para hacer bilateral este último campo, prolongamos sus relojes a tiempos negativos con una familia independiente de todo lo anterior. Extrayendo un límite conjunto, por la competencia de cada sitio inicial $\lfloor -Rz\rfloor$ y el acceso para cada $z$ racional fijo, se obtiene
$$
 \mathcal L(-z,0;0,1)\le Y-X(-z)
$$
simultáneamente en los racionales, con independencia de $\mathcal L$ respecto del par $(Y,X)$. Por tanto, si $-D(z)$ es el supremo esencial del miembro izquierdo, es finito, $Y-X(-z)\ge-D(z)$ casi seguramente y $D(z)\ge0$ por centrado. Se deduce
$$
 2(D(z)+D(w))\ \ge\ \mathbb E|X(-z)-X(-w)|
 \ \ge\ d_K\sqrt{|z-w|}.
$$
Una sucesión minimizante de $D$ es acotada al comparar con $w=0$. Pasando a un punto de acumulación $z_*$ y usando $\inf D\le D(z)$, por traslaciones racionales y continuidad,
$$
 \mathcal L(x,l;y,l+1)\le -d\sqrt{|y-x-z_*|}
      \qquad(x,y\in\mathbb R,\ l\in\mathbb Z).
 \tag{Restriccion}
$$

Para controlar los saltos grandes de un óptimo, sea $U_{i,j}$ el supremo de $\mathcal L(x,0;y,1)$ en $[i,i+1]\times[j,j+1]$. Se tiene $\mathbb E e^{U_{i,j}}\le C e^{-d(j-i)^2}$ uniformemente. En efecto para $i,j$ fijos se usa la pendiente dual de $c+(j-i)R/T$ en el campo discreto. Al volver a la central, la pérdida en unidades $B$ es al menos $d'(j-i)^2-C'|j-i|-o(1)$ por (CU). El máximo sobre destinos de la recta centrada en la nueva pendiente tiene momento exponencial uniforme, prolongando el ganador durante $T$ a un destino fijo a distancia $O(R)$ de su característica. El puente independiente pierde a lo sumo $CB$ con probabilidad condicional al menos $1/2$ por [F] (Pu) y (CU). El premio lineal prolongado está controlado por $2T\Delta_{1/B}=O_K(1)$. Se usa $-\infty$ en falta de acceso y se pasa al límite con exponencial truncada. Las constantes valen tras tomar el límite a índices fijos y después se puede sumar en ellos.

Por independencia de las losas, para etiquetas enteras $i_l$, $i_0=0$, se tiene
$$
 \mathbb E\exp\left\{\sup_{i_1,\ldots,i_n}
 \sum_{l=1}^n[U^{(l)}_{i_{l-1},i_l}+(d/2)|i_l-i_{l-1}|^2]\right\}
 \le e^{Cn}.
$$
Basta sumar sobre los incrementos. Así el supremo es a lo sumo $(C+1)n$ salvo probabilidad $e^{-n}$. Para $0<|w|\le1$ fijo, (FormaL) da $\mathcal L(0,0;nw,n)\ge-C_2 nw^2$ con probabilidad tendiente a uno al crecer $n$. Tomando un óptimo por (CompL) y sus sitios redondeados hacia abajo como etiquetas, los incrementos reales $u_l$ cumplen, con probabilidad tendiente a uno,
$$
 \frac1n\sum_l u_l^2\le C_3,\qquad
 \frac1n\sum_l|u_l-z_*|^{1/2}\le C_4 w^2 .
$$
La segunda cota usa (Restriccion). Interpolando con pesos $2/3,1/3$ en los momentos de orden $1/2,2$, resulta $|w-z_*|\le C_5 |w|^{4/3}$. Las constantes son independientes de $w$, pudiendo depender de $z_*$. La desigualdad determinista para cada $w$ obliga primero a $z_*=0$ y después es imposible. Esto da el minorante de $\mathcal V$ incluso en pendientes variables.

Para transferirlo basta la mitad superior de [G] (FutQ). Fijemos $\varepsilon>0$ con $c+\varepsilon<1$ uniformemente y $T=m/(c+\varepsilon)$. Condicionamos en todos los relojes hasta cero y además en la trayectoria de los relojes en filas $i\le-m$ a todo tiempo. El incremento $J_{-m}(T)$ y la suma inicial en $(-m,0]$ están fijados. Por conservación, la varianza condicional media de $J_0(T)$ es la de la suma final, a lo sumo $K_m$ por unilateralidad y estacionariedad. Por otro lado restringir el cálculo de $J_0(T)$ a orígenes entre $-m+1$ y $0$ da una variable con la misma proyección sobre esta información que sobre la historia hasta cero, pues sólo usa las últimas $m$ filas en el futuro. El reemplazo cuesta menos que cualquier potencia inversa en segunda norma, por (OriM) a distancia $\varepsilon T$ y $0\le J_0^{\rm restr}\le J_0$ con momentos polinómicos. La proyección sobre la historia hasta cero coincide con la condicionada en $\eta(0)$ por independencia de los relojes futuros. Pitágoras aplicado a las dos proyecciones da $\mathcal V(T)\le K_m+O_{K,q}(T^{-q})$ para cada $q$ fijo. Esto prueba (RuF).

En particular dos futuros independientes con entrada común presentan una diferencia de corrientes de módulo al menos $d_K T^{1/3}$ con probabilidad al menos $d_K$, por el segundo momento y el cuarto momento. Lo mismo vale para las dos salidas espaciales en tándem al fijar la trayectoria de entrada común, en probabilidad promediada en la entrada. Como $v>1$ por $v\ge1$ y $v'(\rho)>0$ en un punto interior, por (Cola) de [A] el condicionamiento se puede realizar repitiendo independientemente los relojes de las últimas filas. Las conclusiones no requieren una cota inferior para cada realización de la entrada.

<a id="capitulo-3"></a>

## 3 · Inserciones con varios destinos y una desigualdad triangular

[Nota original](contactos.md) · [Índice](#índice-de-la-demostración)

**Marco.** Suponemos (CU) en un intervalo abierto. Usamos la medida ordinaria estacionaria $\mu_\rho$, en un tiempo determinista y con destinos espaciales deterministas. Las constantes se pueden elegir uniformes para $\rho$ en un compacto interior $K$. En todo lo que sigue $v=v(\rho)$, $c=v'(\rho)$ y $f_a=1+\eta_a^+$. Usamos la [prueba del Objetivo 1](../prueba_objetivo.md) y [la identidad entera](../prediccion_bit.md) §12. El antecedente de mover una marca es [predicción del bit](../prediccion_bit.md) §§8–9, inspirado en [Gu, Quastel y Xian](https://arxiv.org/abs/2611.33444) para un modelo diferente.

### 1. El integrando para una pareja

Sea $h=(h_a)$ el vector de alturas en una lista finita de destinos distintos a tiempo cero. Anclamos las alturas al comienzo de cada cálculo en una losa y trabajamos con observables invariantes por suma de constantes. Para $u<0$, $i\in\mathbb Z$, $j=i+1$, sea $h^i$ el vector final con una marca de prueba añadida en $i$ al tiempo $u$. Para dos marcas escribimos los índices en el orden de procesamiento. Usamos
$$
 H=h^{ji}=h^i\vee h^j,\quad U=H-h^i,\quad X=H-h^j,\quad d=h^{ij}-H,\quad W=X+d .
$$
Estas letras son locales a la nota. En la notación de (DeslizarActividad) se tiene $U_a=(g_i^a)^+$ y $X_a=(g_i^a)^-$. La medida de integración es
$$
 \int D\,d\lambda=\int_{-\infty}^0\mathbb E\sum_{i\in\mathbb Z}D(u,i)\,du .
$$
Para $a<b$ sean $r=(d_b-d_a)^+$ y
$$
 I_{ab}=\int_0^r\min(X_a,X_b+z)\,dz,\quad
 D_{ab}=\sum_{z=0}^{r-1}\min(X_a,X_b+z),\quad
 B_{ab}=\min\{r,(X_a-X_b)^+\}.
$$
Entonces $I_{ab}=D_{ab}+B_{ab}/2$, $\int B_{ab}\,d\lambda=v$ e $\int D_{ab}\,d\lambda=D_{b-a}(\rho)$ con la notación de [varianza](#capitulo-1). Es útil la versión siguiente de la acotación de esas integrales. Ponemos $m_i=f(\eta_i(u-))+f(\eta_j(u-))$. Para $q\ge0$ fijo,
$$
 \sup_{a<b}\int \mathbf1_{\{X_a>0,\ d_b>d_a\}}(1+m_i)^q\,d\lambda\le C_{K,q}.
 \tag{Peso}
$$
En efecto en ese suceso la arista es estricta y su déficit $D_i$ de §81.1 de la prueba reunida cumple $D_i\le f(\eta_i(u-))$ por §82. Para $m_i=l$ se aplica (AristaCercana) a déficit $l$ y (GradienteEstricto) en $i$ o en $j$ con umbral $l/2-2$, que cuesta $C_K(1+l)^{30000}e^{-c_K l}$ para $l$ grande. Para valores acotados basta (AristaCercana). Ambas filas son fijas en el cálculo de esa arista, antes de cualquier condicionamiento en ganadores. Se suma y se quita el horizonte por monotonía.

### 2. Geometría de tres destinos

Se escribe $P_k^a$ para el premio futuro desde $k$ al destino $a$, con $-\infty$ en falta de acceso, $b_k$ para las alturas a $u-$, $b_i'=1+\max(b_i,b_{i-1})$, $b_j'=1+\max(b_j,b_i)$. Entonces
$$
 Z_a=h^j_a,\quad L_a=b_i'+P_i^a,\quad R_a=1+b_i'+P_j^a,\qquad
 X_a=(L_a-Z_a)^+,\quad W_a=\max(0,L_a-Z_a,R_a-Z_a).
$$
En particular $d_a=(R_a-\max(Z_a,L_a))^+$. Si $U_a>0$, $d_a=\tau$ donde $\tau=(1+b_i'-b_j')^+$ es un mayorante global de $d$. Si $a<b$ y $d_a>d_b$, entonces $X_b=0$ por [predicción del bit](../prediccion_bit.md) §8.3. Para verlo directamente, si $X_b>0$, $L_b>Z_b$ y $d_a>0$ implican los dos accesos cruzados. Monge da
$d_a\le(R_a-L_a)^+\le(R_b-L_b)^+=d_b$.

**Lema.** Si $a<b<e$ y $I_{ae}>0$, se verifica al menos una de las alternativas
$$
                     X_b\ge X_a,\qquad W_b\ge W_e .
 \tag{Medio}
$$
Para toda terna ordenada se tiene
$$
 \boxed{\quad D_{ab}+D_{be}\ge D_{ae},\qquad I_{ab}+I_{be}\ge I_{ae}.\quad}
 \tag{Triangulo}
$$

**Prueba.** Elegimos un origen que realice $Z_b$. Si es $k\le i$, el acceso de $i$ a $a$ y el de $k$ a $b$ dan por intercambio $L_b-Z_b\ge L_a-Z_a=X_a$. Aquí se compara al mismo competidor $k$ en $Z_a$. Si es $k\ge j$, usando ahora que $d_e>0$ se tiene $R_b-Z_b\ge R_e-Z_e=W_e$ por intercambio con el camino desde $j$ a $e$. Vale también cuando gana $k=i$ o $k=j$ respectivamente. No quedan sitios entre las dos filas.

Supongamos $d_e>d_a$ y $X_a>0$, pues lo demás es inmediato. Sean $r=d_e-d_a$ y $s=d_b-d_a$. Comparamos las listas de sumandos, o los integrandos en los intervalos correspondientes.

* Si $X_b\ge X_a$, la lista de $be$ domina el comienzo de la de $ae$ hasta longitud $\min(r,(r-s)^+)$. La de $ab$ vale $X_a$ en toda su longitud $s^+$, que alcanza para el resto.
* Si $W_b\ge W_e$, entonces $X_b\ge X_e+r-s$. Para $0\le s\le r$ la lista de $be$ domina la de $ae$ en $[0,r-s)$, y la de $ab$ en $[0,s)$ domina a la de $ae$ trasladada de $[r-s,r)$. Para $s<0$ basta la de $be$ en $[0,r)$, y para $s>r$ basta la de $ab$ en $[s-r,s)$.

Todos los cambios de variable trasladan por enteros. Esto prueba las dos desigualdades. En particular se obtiene el minorante con signo
$$
 I_{ab}+I_{be}-I_{ae}\ \ge\ (B_{ab}+B_{be}-B_{ae})/2.
 \tag{RestoEntero}
$$
No usamos una desigualdad triangular para $B$.

### 3. Integrar por capas

Sea $\phi$ una función Lipschitz del vector, invariante por constantes. Para $A\ge0$ definimos
$$
 \mathcal P_a(h,A)=\int_0^{A_a}\phi(h+(A-w)^+)\,dw ,
 \qquad
 \mathcal P_{b\setminus a}(h,A)=\int_0^{A_b}
             \mathbf1_{\{w\ge A_a\}}\phi(h+(A-w)^+)\,dw .
$$
La integral recorre los niveles en orden decreciente de $w$. En la primera se cuenta el incremento de la coordenada $a$ y en la segunda el de $b$ cuando $a$ no cambia.

Para cualquiera de las dos integrales $\mathcal P$, al mover la inserción de $-T$ a cero la diferencia de las esperanzas de $\sum_i\mathcal P(h,h^i-h)$ es la integral en $\lambda$ restringida a $[-T,0)$ de
$$
 \mathcal P(H-U,U+d)-\mathcal P(H-U,U)
 -\mathcal P(H-X,X+d)+\mathcal P(H-X,X).
$$
En efecto, al cruzar la marca real en $i$ se evalúa en $h^i=H-U$ y al cruzar la real en $j$ se evalúa en $h^j=H-X$. Es la cuenta de Mecke de (IntercambiarMarca). El cono a $T$ fijo con dos pasos gratuitos y los momentos locales de todos los órdenes justifican el cálculo también para $\phi$ de crecimiento lineal, pues los cambios del vector están acotados por $m_i$. Como $U_k>0$ implica $d_k=\tau=\max_\ell d_\ell$, en el camino para $U+d$ se acumula primero $U$ y después $d$. Si $U=0$ esto es inmediato. Por tanto el integrando es
$$
  \mathcal P(H-X,X)+\mathcal P(H,d)-\mathcal P(H-X,X+d).
  \tag{DosCaminos}
$$

Para $\mathcal P_a$ leemos ambos caminos con la coordenada $a$ a altura $H_a+z$, $-X_a<z<d_a$. Descontando $H_k$, sus valores en la coordenada $k$ son respectivamente
$$
 C_k(z)=
 \begin{cases}
 \max(-X_k,z),&z<0,\\
 (d_k-d_a+z)^+,&z>0,
 \end{cases}
 \qquad
 A_k(z)=\max(-X_k,d_k-d_a+z).
$$
Las partes en que la coordenada $a$ se mantiene fija no contribuyen a $\mathcal P_a$. Para $k>a$ vale $A_k\ge C_k$. Si $d_k>d_a$ la diferencia se concentra en $z<0$ y se obtiene por integración
$$
 \int_{-X_a}^{d_a}(A_k-C_k)\,dz
 =\int_0^{d_k-d_a}\!\!\int_{-X_a}^0\mathbf1_{\{z+s>-X_k\}}\,dz\,ds=I_{ak}.
$$
Si $d_k<d_a$ entonces $X_k=0$ y no hay diferencia. Para $k<a$ vale $C_k\ge A_k$ y la integral de $C_k-A_k$ es $I_{ka}$. En efecto si $d_k>d_a$ se tiene $X_a=0$. En el caso $d_k<d_a$, poniendo $l=d_a-d_k$, la integral es
$$
 \int_0^l\left[\int_{-X_a}^0\mathbf1_{\{z-s>-X_k\}}\,dz
        +\int_0^{d_a}\mathbf1_{\{-X_k<z-s<0\}}\,dz\right]ds
 =\int_0^l \min(X_k,X_a+s)\,ds .
$$
En la segunda integral se usa $s\le d_a$. La coordenada propia coincide siempre.

Escribimos $I_{ka}^\circ=I_{\min(k,a),\max(k,a)}$ si $k\ne a$. Para $\phi$ de clase $C^2$ con derivadas acotadas, (DosCaminos) para $a$ es por lo tanto
$$
 \sum_{k\ne a}\operatorname{sgn}(a-k) I_{ka}^\circ \partial_k\phi(h)
       +O\left(m_i\|D^2\phi\|_\infty\sum_{k\ne a} I_{ka}^\circ\right).
 \tag{Area}
$$
Aquí y en lo que sigue se admite dependencia de las constantes en el número de destinos. Para obtener el resto se integra el gradiente de $\phi$ por el segmento entre ambos valores a cada $z$. Cada valor está a distancia en norma sup a lo sumo $m_i$ de $h$. No se pagan errores en ausencia de área.

### 4. Los extremos y la ley con el peso de una unidad

En el presente $\sum_i\mathcal P_a(h,h^i-h)$ es
$$
                    \int_0^{f_a}\phi(h+w\mathbf e_a)\,dw .
$$
En el extremo $-T$, su esperanza tiende a $v\mathbb E\phi(h)$. En efecto, en la comparación con $\phi(h)\sum_i(h^i_a-h_a)$ se resta la constante $(h^i_a-h_a-w)^+$ a todos los argumentos de la función y se usa (DosDestinosMarca) junto con (MomentosCorte) por interpolación. Para el término restante se aplica §9.2 de [predicción del bit](../prediccion_bit.md) a $\phi-\mathbb E\phi$, aproximando en segunda norma por los relojes recientes. La esperanza del costo total de las marcas es $v$ a todo corte por (IntercambiarMarca) con potencial lineal. Los destinos se mantienen fijos al hacer $T\to\infty$. Las integrales de los errores en (Area) están acotadas por (Peso). Así,
$$
 \mathbb E\int_0^{f_a}\phi(h+w\mathbf e_a)\,dw-v\mathbb E\phi(h)
 =\sum_{k\ne a}\operatorname{sgn}(a-k)\int I_{ka}^\circ\,\partial_k\phi(h)\,d\lambda
     +O_K(\|D^2\phi\|_\infty).
 \tag{FlujoVarios}
$$
La $h$ en la derecha es la del ambiente sin las inserciones. Para $\phi$ Lipschitz, el módulo del lado izquierdo es a lo sumo $C_K\operatorname{Lip}(\phi)$ por las áreas absolutas.

Fijamos $a<b$ y tomamos ahora $\mathcal P_{b\setminus a}$. El extremo inicial tiende a cero en esperanza por (DosDestinosMarca), Hölder y (MomentosCorte). El final es la misma integral que para $\mathcal P_b$. En las fórmulas de §3 ancladas ahora en $b$, los indicadores de inactividad de $a$ son
$$
 \mathbf1_{\{X_a\le -z\}}\ (z<0),\qquad
 \mathbf1_{\{d_a\le d_b-z\}}\ (z>0)
 \quad\text{en el primer camino},\qquad
 \mathbf1_{\{X_a+d_a\le d_b-z\}}
 \quad\text{en el segundo}.
$$
Si $d_b<d_a$ no hay tramo negativo porque $X_b=0$. Si $X_a=0$ y $d_b\ge d_a$ los indicadores también coinciden. En general su diferencia integrada es $B_{ab}$, por (IntercambiarMarca) con potencial $(A_b-A_a)^+$ o por las tres longitudes anteriores. Su diferencia absoluta integrada es a lo sumo $2m_i\mathbf1_{\{X_a>0,\,d_b>d_a\}}$. Cuando los indicadores coinciden, basta para la diferencia de las funciones la cota de áreas de §3 anclada en $b$. Cuando difieren se puede reemplazar la función por $\phi(h)$ a costo $m_i\operatorname{Lip}(\phi)$ por unidad de longitud. Por (Peso) y la cota Lipschitz para $\mathcal P_b$ resulta
$$
 \boxed{\displaystyle
  \left|\int B_{ab}\phi(h)\,d\lambda-v\mathbb E\phi(h)\right|
                  \le C_K\operatorname{Lip}(\phi).}
 \tag{UnidadTest}
$$
Para una función Lipschitz no acotada se justifica primero la integrabilidad ponderada aplicando el argumento a $|\phi|\wedge l$ y pasando al límite monótono, y luego se trunca con signo. En particular, contra funciones de las alturas centradas en unidades de $\sqrt n$ con norma Lipschitz fija, la ley de la lista con peso $B_{ab}/v$ difiere de la ordinaria por $O_K(n^{-1/2})$ en cada uno de esos tests. No se ha demostrado esta sustitución para $D_{ab}$.

### 5. Control de los pesos vistos por el perfil macroscópico

Para un entero $n$ sea $B_n$ el perfil de la consigna, anclado en cero e interpolado, con el **signo de las alturas**. Elegimos en $C_{\rm loc}$ la métrica acotada usual de suma de supremos truncados a uno en $[-l,l]$ con pesos $2^{-l}$, $l\ge1$. Para $0\le F\le1$ Lipschitz, uniformemente en $a<b$ y $n$, y $l$ entero suficientemente grande, se cumple
$$
 \int I_{ab}F(B_n)\,d\lambda
 \le C_K l^{90000}\big(\mathbb E F(B_n)+ n^{-1/2}\operatorname{Lip}(F)\big)
                    +C_{K,q}l^{-q}
 \qquad(q>0).
 \tag{PerfilPeso}
$$
La constante enorme de la potencia es inofensiva aquí.

**Justificación.** Se restringe primero el corte a $[-N,0)$, $N$ finito arbitrario. Por (Peso) podemos pagar $O_{K,q}(l^{-q})$ cuando $m_i>l$. Para el resto, por §1, basta multiplicar por $l^2$ la medida de las aristas estrictas con déficit $\le l$, ponderada por $F(B_n)$. Usamos la prueba de (AristaCercana) §§81.1–81.8 con $z=l$, $r=r_0\lceil 1+l\rceil$ y sus mismos parámetros $P,W,Z,L,S$. Ya se sabe $A\le C_K$ en §81.1, por lo que todos los errores de esa prueba siguen siendo $O_{K,q}(l^{-q})$ para cada $q$, aun al multiplicarlos por potencias fijas.

En (AcercarArista) no hay una inclusión para los relojes originales. Seguimos la **adición** de §81.2 para cada arista. En el éxito, fuera de los errores integrados, se cumplen (RestriccionesArista) en el ambiente aumentado, la densidad $D_+$ allí es a lo sumo dos y en el corte las alturas de toda la recta difieren de las originales en a lo sumo $C P^2$. Esta última afirmación usa la propagación hasta distancia $W$ de §81.2 y la comparación con la vertical dentro de esa ventana. Hacia tiempo cero los mismos relojes preservan esta cota por contracción en norma sup. Las anclas se toman antes de las adiciones y después se reancla en la fila cero. Por tanto se puede cambiar $F$ al perfil aumentado con error a lo sumo $2CP^2 n^{-1/2}\operatorname{Lip}(F)$ por prueba. El costo integrado de esta diferencia se multiplica a lo sumo por $C(1+l)^{30000}$ por (AristaCercana). El éxito de cobro de al menos $6r$ tiene probabilidad condicional $\ge3/4$ antes de descontar los errores, por lo que el cálculo de §81.2 da el mayorante
$$
 C\mu(\mathbf1_E F(B_n))
 + C_K(1+l)^{30000}P^2 n^{-1/2}\operatorname{Lip}(F)+O_{K,q}(l^{-q})
$$
en la notación $\mu,E$ de esa prueba. Al volver a la ley ordinaria se utiliza la densidad acotada también para $F$. En §81.4, (ExteriorArista) sólo es una comparación de masas. Para conservar $F$ hacemos lo siguiente. La versión sin peso ya da $\mu(E)\le C_K S Z^2+O_{K,q}(l^{-q})$ por §§81.4–81.8. En el cálculo de Mecke, para cada lista fija $\pi$ acoplamos el fondo ordinario y el aumentado como en (AumentoExterior). Denotamos por $F_0,F_+$ las pruebas de los ambientes completos reintegrando en ambos los puntos de la lista. Usamos que si $D_\pi$ ocurre tras la adición ya ocurría antes. Así
$$
 \mathbb E_+[\mathbf1_{D_\pi} F]
 \le \mathbb E[\mathbf1_{D_\pi\cap Q_\pi^c} F_0]
    +C e^{-kZ}\mathbb P(D_\pi)
    +\mathbb E[\mathbf1_{D_\pi}|F_+-F_0|].
$$
El miembro izquierdo reintegrado vale el peso con la densidad $\mathcal Z_\chi$ y se minora por $\mu(\mathbf1_E F)/2$ menos errores como en §81.4, usando la concentración de conteos de cajas y listas regulares.

Para estimar la última diferencia se pueden generar los puntos auxiliares en toda $\mathcal B$, independiente del fondo, y usar sólo los que caen en $\mathcal R_\pi$. Tras reintegrar con $D_\pi$, la modificación se domina por la que añade **todos** los auxiliares a la configuración completa. El soporte inicial de las adiciones está a distancia $\le2S$ de $i$ en una losa de duración $S$. Fuera de errores rápidos bajo $E$ la variación de todas las alturas en el corte es $\le CS^2$. En efecto, en los relojes aumentados de tasa a lo sumo dos se excluyen avances de $8S$ desde la banda y más de $40S$ cobros hacia cualquier destino a distancia $\le10S$, mediante la cadena de primeras llegadas y la cuenta de palabras de §81.2. Los gradientes al principio de la losa se acotan por $S$ en radio $60S$. Las primeras exclusiones son pruebas recientes y la última es (GradienteEstricto), todas aplicadas con $D_i\le Z$ en el ambiente ordinario de §81.1. Se compara con la vertical y se usa la contracción hasta cero. El costo integrado de la diferencia es a lo sumo $C S^2 n^{-1/2}\operatorname{Lip}(F)\mu(E)$ más errores de todo orden. Así se obtiene la comparación ponderada con $Q_\chi^c$ sin descartar $Q_\chi$ por una supuesta rareza.

Los fallos de §§81.5–81.6 sí cuestan los mismos errores porque $F\le1$. El conteo de §81.8 para los restantes cortes tiene cota **por realización** $CSZ^2\le C_K(1+l)^{28960}$. Ahora $F(B_n)$ es el mismo en todos esos cortes de una realización. Si intervienen auxiliares, los cortes buenos están contenidos en la condición necesaria de aumento de alguno de los dos máximos, expresada en el ambiente ordinario. Por tanto el primer término se acota por $C_K(1+l)^{28960}\mathbb E F(B_n)$ más errores. Multiplicar por $l^2$, usar $P=r^{20}$, $S=O_K(l^{28800})$, $l^2 S^3Z^2=O_K(l^{86562})$ y quitar el horizonte demuestra (PerfilPeso).

### 6. Un núcleo en cada límite de perfiles

Sean $\rho_n\to\rho$ en $K$ y $B_n\Rightarrow B_*$ en una subsucesión. Usamos $\mathbb P_*$ para la ley del perfil límite. Tras otra extracción existe un núcleo simétrico $\mathcal K(x,y,B_*)$, definido casi por doquier en $dx\,dy\,\mathbb P_*$, con las siguientes propiedades, donde $v,c$ corresponden a $\rho$.

1. Sus normas $L^p(\mathbb P_*)$ son esencialmente acotadas en $(x,y)$ por constantes $C_{K,p}$ para todo $p<\infty$.
2. Casi por doquier respecto del producto de Lebesgue y $\mathbb P_*$ se cumple
$$
 \mathcal K(x,y)\ge v/2,\qquad
 \mathcal K(x,y)+\mathcal K(y,z)-\mathcal K(x,z)\ge v/2 \quad(x<y<z).
 \tag{Nucleo}
$$
3. Para cualquier número fijo $m$ de puntos $x=(x_1,\ldots,x_m)$ y función $G$ de clase $C^2$ en las alturas, invariante por suma de constantes, acotada y con derivadas acotadas hasta orden dos, se cumple en distribuciones en $\mathbb R^m$, con $Z=(B_*(x_j))_{j\le m}$,
$$
 \boxed{\displaystyle
 c\,\partial_{x_i}\mathbb E_*G(Z)
 =\sum_{j\ne i}\operatorname{sgn}(x_j-x_i)\,
                \mathbb E_*[\mathcal K(x_i,x_j)\,\partial_{ij} G(Z)].}
 \tag{Derivar}
$$
En particular la esperanza es localmente Lipschitz en las posiciones. La orientación de (Derivar) usa $\eta_i=h_{i-1}-h_i$.

**Extracción.** Para $x<y$ tomamos la medida
$$
 dx\,dy\int I_{\lfloor nx\rfloor,\lfloor ny\rfloor}
                      \,\delta_{B_n}\,d\lambda ,
$$
asignando peso cero a índices coincidentes. Trabajamos en cuadrados compactos simetrizando y después por diagonal. Las masas espaciales están dominadas por $C_K dx\,dy$. Para la tensión en perfiles, a cada radio $\delta>0$ y tolerancia $\epsilon>0$ se toma primero $l$ grande en (PerfilPeso). Por tensión ordinaria hay un compacto $C$ con $\mathbb P(B_n\notin C)$ tan pequeña como se quiera, uniformemente. Aplicar (PerfilPeso) a $\min(1,\operatorname{dist}(\cdot,C)/\delta)$ hace la masa fuera del $\delta$-entorno menor que $\epsilon$ para $n$ grande. Los primeros índices se tratan ampliando $C$. Se intersectan entornos cerrados de radios tendiendo a cero y tolerancias sumables para obtener un compacto por completitud y acotación total.

En el límite, al probar (PerfilPeso) también contra una función continua no negativa en $(x,y)$, resulta para las medidas condicionales sin normalizar $\nu_{x,y}$ respecto de $dx\,dy$
$$
 \nu_{x,y}(E)\le C_K l^{90000}\mathbb P_*(E)+ C_{K,q}l^{-q}.
$$
Para precisar la simultaneidad, se puede empezar por una base numerable de abiertos y sus uniones finitas, aproximando sus indicadores desde abajo por funciones Lipschitz. Se pasa a todos los abiertos, después a los borelianos por regularidad exterior. Basta tomar $q,l$ enteros. Así existe la densidad conjunta $\mathcal K$ y la última cota con $E=\{\mathcal K>2C_K l^{90000}\}$ implica los momentos anunciados. Para $B_{ab}$ la extracción análoga da la densidad constante $v$ por (UnidadTest) aplicado a tests cilíndricos Lipschitz, con tensión por $B_{ab}\le 2 I_{ab}$. El límite para $D_{ab}$ tiene pues densidad $\mathcal K-v/2$. Al integrar (Triangulo) contra un test continuo no negativo de tres posiciones ordenadas y del perfil se obtiene (Nucleo), pues las medidas para cada pareja se extienden por Lebesgue en la posición restante. Las diagonales tienen masa nula.

No se afirma regularidad de $\mathcal K$ en puntos prescritos, ni que sea constante. El paso del flujo a (Derivar) se detalla a continuación.


### 7. Derivada respecto de una posición

Fijamos $0<\delta<1$, $l=\lfloor \delta n\rfloor$ y $a_j=\lfloor nx_j\rfloor$. Con $Z_k=h_k+\rho_n k$ escribimos
$$
 Q_j=\frac1{l\sqrt n}\sum_{k\in A_j} Z_k,\qquad A_j=(a_j,a_j+l]\cap\mathbb Z .
$$
Se pueden anclar todos los $Z_k$ restando $h_0$. Las funciones que usamos no dependen del ancla. Al mover $a_i$ una unidad, la diferencia de $Q_i$ es $-Y(A_i+1)/(l\sqrt n)$, con $Y$ la suma centrada de gradientes. Por Taylor y (EspP), $n$ veces la diferencia esperada de $G(Q)$ es
$$
 -\frac{\sqrt n}{l}\mathbb E[Y(A_i)\partial_iG(Q)]+o(1)
 \tag{Malla}
$$
a $\delta$ fijo, uniformemente en los puntos. El error del cambio de bloque cuesta $O_K(\sqrt n/l)$ y el cuadrático $O_K(1/l)$.

Para el argumento con el generador empezamos con $G$ suave, con derivadas acotadas hasta orden tres. Para $A=A_i$, $X(A)=\sum_{k\in A}(f_k-v(\rho_n))$ y $\phi=\partial_iG(Q)$ se tiene
$$
 \mathbb E[(X(A)-v'(\rho_n)Y(A))\phi]=o(\sqrt n).
 \tag{Reemplazo}
$$
En efecto por [varianza](#capitulo-1) §5.3 la primitiva temporal $R_A$ de la primera variable tiene norma dos a lo sumo $C_K l^{4/3}$ hasta tiempo $l$. La derivada $\mathcal L Q_j$ con ancla fija en el tiempo es $v(\rho_n)/\sqrt n+X(A_j)/(l\sqrt n)$. La parte común se cancela al calcular $\mathcal L\phi$. El resto de Taylor para las marcas tiene norma dos a lo sumo $C/(ln)$ sumando las normas de los $f_k^2/(l^2 n)$ con multiplicidades. Por (Transporte)
$$
 \|\mathcal L\phi\|_2\le C_{K,G,m,\epsilon}
                 \big(l^{-1/2+\epsilon} n^{-1/2}+1/(ln)\big).
$$
Integrando el producto $R_A\phi$ hasta $l$ y dividiendo por $l$ el costo es $O_{\delta,K,G,m,\epsilon}(n^{1/3+\epsilon})$ como en [varianza](#capitulo-1) §4. Se toma $\epsilon<1/6$.

Para aplicar (FlujoVarios) a $\phi$ con $a\in A_i$, aunque ahora haya muchos destinos, la suma de las cotas de las derivadas primeras en las alturas es $O_{m,G}(1/\sqrt n)$ y la de las segundas es $O_{m,G}(1/n)$. Para cada fila $k$ la suma de sus segundas derivadas en valor absoluto está acotada por $C_{m,G}\sum_j\mathbf1_{k\in A_j}/(ln)$. Se usa esta cota para el término correspondiente a $I_{ka}^\circ$ en la prueba de (Area), y (Peso) para cada pareja. Es decir, se integra primero en el segmento en cada coordenada y se suman las cotas, sin introducir un factor por el número de filas. El resto es $O_{m,G,K}(1/n)$ por $a$. En el extremo terminal cambiar $\phi(h+w\mathbf e_a)$ por $\phi(h)$ cuesta $O_{m,G,K}(1/(l\sqrt n))$ en media.

Se escribe $\mathscr I_{ak}=\int_{-\infty}^0\sum_p I_{ak}^\circ(u,p)\,du$ en el ambiente ordinario, para $a\ne k$, y cero en la diagonal. Por (Peso) existe en primera norma. Así (Malla) multiplicada por $v'(\rho_n)$ queda
$$
 \sum_{j\ne i}\frac1{l^2}
 \sum_{a\in A_i,\ k\in A_j}
 \operatorname{sgn}(k-a)\mathbb E[\mathscr I_{ak}\partial_{ij}G(Q)]+o(1)
$$
para la variación de $G$ en (Malla). Se anuló exactamente la suma con $j=i$ por antisimetría.

Para pasar a distribuciones se integra contra una función suave de soporte compacto de $x$. El lado izquierdo converge por sumación por partes a la derivada de la esperanza para las medias de $B_*$ sobre $[x_j,x_j+\delta]$. En el derecho se usan dos variables de Lebesgue auxiliares $s,t$ en las celdas de las sumas sobre $a,k$, con la medida de §6 sobre $s,t,B_n$. Los indicadores de ventana convergen fuera de sus fronteras y de las diagonales, nulas por la dominación espacial. Sobre compactos de perfiles las medias discretas convergen uniformemente a las continuas. El límite del factor con signo es por ello el promedio de $\operatorname{sgn}(t-s)\mathcal K(s,t)$ en el rectángulo $[x_i,x_i+\delta]\times[x_j,x_j+\delta]$, dentro de la esperanza con $\partial_{ij}G$. Al hacer $\delta\downarrow0$ esos promedios convergen en $L^1_{\rm loc}(dx_i\,dx_j\,\mathbb P_*)$ a su integrando por continuidad de traslaciones en $L^1$. La continuidad del perfil, las cotas de momentos y la aproximación por convolución para $G$ de clase $C^2$ concluyen.

**Versión para campos de pruebas.** La cuenta anterior calcula separadamente cada derivada espacial. Una formulación más flexible para funciones $\psi_i$ de clase $C_b^2$ invariantes por constantes es
$$
 c\,\mathbb E_*\big[\psi_i(Z)\, d_{x_i}B_*(x_i)\big]
  =\sum_{j\ne i}\operatorname{sgn}(x_j-x_i)\mathbb E_*[\mathcal K(x_i,x_j)
                      \partial_j\psi_i(Z)]\,dx_i .
 \tag{Campo}
$$
Aquí el miembro izquierdo se define mediante las medias de ventana de §7 y su derivada espacial ordinaria antes de tomar el límite en distribuciones. Cuando $\psi_i=\partial_i G_i$ con $G_i$ también invariante por constantes se interpreta como $c\,\partial_{x_i}\mathbb E_*G_i(Z)$ en distribuciones de todas las posiciones, o para casi todas las elecciones de las demás posiciones. No se usa una integral estocástica respecto de $B_*$. Para esta última interpretación basta también que $G_i$ tenga crecimiento a lo sumo lineal y derivadas de órdenes uno y dos acotadas, por (EspP) en el paso al límite.


En particular para $\delta>0$ fijo menor que uno se tiene, **incluso en puntos prescritos**, con $Q_\delta(s)=\delta^{-1}\int_s^{s+\delta}B_*(t)\,dt$,
$$
 \begin{aligned}
 A(s,t)&=\operatorname{sgn}(t-s)\mathcal K(s,t),\\
 A_\delta(s,t)&=\delta^{-2}\int_s^{s+\delta}\int_t^{t+\delta}A(u,w)\,dw\,du,\\
 c\,\mathbb E_*[\psi(Q_\delta(x_1),\ldots,Q_\delta(x_m)) Q'_\delta(x_i)]
 &=\sum_j\mathbb E_*[A_\delta(x_i,x_j)
              \partial_j\psi(Q_\delta(x_1),\ldots,Q_\delta(x_m))].
 \end{aligned}
 \tag{CampoSuave}
$$
Basta $\psi$ suave y acotada, invariante por constantes, con derivadas acotadas hasta orden dos. Para verlo se reemplaza $\partial_iG$ por $\psi$ en (Reemplazo) y en el cálculo posterior. El miembro izquierdo se obtiene directamente porque $-\sqrt n Y(A_i)/l$ tiende conjuntamente al cociente de incrementos $Q'_\delta(x_i)$ y está acotado en segunda norma para $\delta$ fijo. En el miembro derecho ya no se necesita integrar en las posiciones $x$. Las discontinuidades en las dos variables auxiliares de integración están en las fronteras de rectángulos fijos y en la diagonal, de masa límite nula. Vale también para posiciones repetidas.

### 8. Una consecuencia marginal

Para $t>0$ y $\varphi$ convexa suave con derivadas primera y segunda acotadas,
$$
 \frac d{dt}\mathbb E_*\varphi(B_*(t))\ge
                 \frac v{2c}\mathbb E_*\varphi''(B_*(t))
 \quad\text{en distribuciones}.
$$
En efecto se aplica (Derivar) a la segunda posición de $\varphi(Z_2-Z_1)$ y se usa (Nucleo) y la estacionariedad de los incrementos. Integrar primero contra un test de la primera posición de integral uno evita evaluar el núcleo en cero. Aplicando la desigualdad a la convolución de $\varphi$ con el calor de varianza $(t_0-t)v/c$ entre cero y $t_0$ se concluye
$$
           \mathbb E_*\varphi(B_*(t_0))
              \ge \mathbb E\varphi(\sqrt{v t_0/c}\,N),\qquad N\sim N(0,1).
 \tag{OrdenConvexo}
$$
Para el test dependiente del tiempo se incluye la derivada explícita a ambos lados de la derivación inicial, o se aproxima por sumas finitas en el interior y se pasa por continuidad a los extremos. Se puede empezar con todas las derivadas acotadas a partir del primer orden y pasar por convolución. Las funciones $(x-u)^+$ se obtienen por aproximación. Al tener las dos variables la misma media se obtiene el orden convexo usual. En particular las colas en las dos direcciones son no acotadas y los momentos exponenciales dominan los gaussianos. Esto no implica una convolución independiente ni la igualdad de los momentos.

<a id="capitulo-4"></a>

## 4 · Tres posiciones y máximos del perfil límite

[Nota original](maximos.md) · [Índice](#índice-de-la-demostración)

**Proposición bajo (CU).** Sea $X=B_*$ cualquier límite espacial de [contactos](#capitulo-3) §6, con la ley de muestreo ordinaria indicada allí. Para todo $N>0$ sea
$$
 U(x)=\max_{x\le s\le x+1}X(s),\quad 0\le x\le N,\qquad
 M=\max_{0\le s\le N+1}X(s),\qquad
 Z_N=\int_0^N e^{U(x)-M}\,dx .
$$
Hay constantes absolutas $C<\infty$, $\pi>0$ tales que
$$
                  \mathbb P_*(Z_N\le C)\ge\pi .
 \tag{Pocos}
$$
En este suceso, para cada $h\ge0$ hay a lo sumo $C'e^h$ celdas unitarias de la malla entera que tocan el conjunto $\{X\ge M-h\}$ en el intervalo. No se necesita independencia de los incrementos del perfil ni un límite único.

### 1. Un cálculo con dos temperaturas

Fijamos $\alpha,\beta>0$, $d>1$ y $g(t)=\max(-1,\min(1,t/d))$. Para $Q=Q_\delta$ de (CampoSuave), $0<\delta<1$, ponemos
$$
 \begin{aligned}
 F(x)&=\alpha^{-1}\log\int_x^{x+1}e^{\alpha Q(s)}\,ds,
 & w_x(s)&=\mathbf1_{[x,x+1]}(s)e^{\alpha(Q(s)-F(x))},\\
 p_x&=\frac{e^{\beta F(x)}}{\int_0^N e^{\beta F(y)}\,dy},
 & V_x&=\int_0^N g(x-y)p_y\,dy .
 \end{aligned}
$$
Los centros $x,y,z$ varían en $[0,N]$. Las letras $s,t$ de los pesos $w$ varían en $[0,N+1]$. Las integrales usan Lebesgue. Escribimos
$$
 \bar A_\delta(x,y)=\iint w_x(s)w_y(t) A_\delta(s,t)\,ds\,dt .
$$
Por antisimetría vale $\bar A_\delta(x,x)=0$. La ley del perfil se conserva en la esperanza de todos los términos.

Aplicando (CampoSuave) resulta
$$
 c\,\mathbb E_*\int p_xV_x F'(x)\,dx
 =\beta\,\mathbb E_*\iint p_x p_y\bar A_\delta(x,y)
                              [g(x-y)-2V_x]\,dx\,dy .
 \tag{TresPesos}
$$
En efecto $F'(x)=\int w_x(s)Q'(s)\,ds$ por traslación. Para ensayar $Q'(s)$ se usa el producto $p_xV_x w_x(s)$. La derivada de $w_x(s)$ aporta un término diagonal y uno proporcional a $w_x(s)w_x(t)$, ambos nulos por antisimetría al integrar. La derivada de $p_xV_x$ en $Q(t)$ tiene densidad
$$
 \beta p_x\left[V_x w_x(t)+\int p_y(g(x-y)-2V_x)w_y(t)\,dy\right].
$$
También se anula la primera parte al integrar contra $w_x(s)A_\delta(s,t)$.

Se puede efectuar todo el cálculo con cuadraturas uniformes finitas de los centros y de los desplazamientos en $[0,1]$, incluyendo los pesos de cuadratura en las probabilidades. Cada función ensayada es suave, invariante por constantes y tiene derivadas acotadas a cuadratura fija. El primer miembro antes de usar (CampoSuave) es entonces la suma con el promedio ponderado de $Q'(x+u)$, donde $u$ recorre los desplazamientos. Los medios cuadráticos de los supremos de $Q'$ están acotados para $\delta$ fijo por los momentos de la oscilación de $X$. Esta oscilación en compactos tiene momentos exponenciales de todo parámetro fijo ya en el límite. En efecto por (BEu) todo incremento límite de longitud $l$ tiene transformada acotada por $\exp(C\lambda^2 l)$ para cada $\lambda$ real, por reescalado y Fatou. En una malla diádica de un intervalo fijo se suman los máximos de incrementos usando umbrales proporcionales a $u\,2^{-j/4}$ en el nivel $j$ y la unión de las colas gaussianas para $u\ge1$. Los cocientes de los pesos respecto de las medidas uniformes de cuadratura están acotados por exponenciales de esa oscilación. Para $\delta$ fijo, $A_\delta$ es continuo en $s,t$ para casi todo perfil y su supremo tiene momentos de todo orden por la integral de $|A|$ en un compacto ampliado. Esto justifica las cuadraturas y el paso a la esperanza.


Por otra parte,
$$
 \int p_x V_x F'(x)\,dx
 =\beta^{-1}\left[p_N V_N-p_0 V_0-\iint p_xp_y g'(x-y)\,dx\,dy\right].
$$
El borde es no negativo. Como $g'(t)=\mathbf1_{\{|t|<d\}}/d$ casi por doquier, esto da un minorante para el primer miembro de (TresPesos).

### 2. El signo de la integral triple

Se sustituye $V_x$ en el segundo miembro de (TresPesos), se introduce una tercera muestra $z$ y se antisimetriza en $x,y$. El corchete se reemplaza por $g(x-y)+g(y-z)+g(z-x)$. Promediando las tres permutaciones cíclicas queda
$$
 \frac{\beta}3\mathbb E_*\iiint p_xp_yp_z\,
  [\bar A_\delta(x,y)+\bar A_\delta(y,z)+\bar A_\delta(z,x)]
  [g(x-y)+g(y-z)+g(z-x)]\,dx\,dy\,dz .
 \tag{Ciclo}
$$
Pasamos $\delta\downarrow0$ en el minorante y en (Ciclo), a $\alpha,\beta,d,N$ fijos. Así $Q$ se sustituye por $X$ y $A_\delta$ por $A$. En efecto $A_\delta\to A$ en $L^2_{\rm loc}(ds\,dt\,\mathbb P_*)$ por promedios de traslaciones y los pesos convergen puntualmente con dominación exponencial como en §1. Denotamos por $\bar A$ la nueva integral de los núcleos.

El producto de los dos corchetes es simétrico. Supongamos $x<y<z$. El corchete con $g$ es no positivo por subaditividad en los positivos, vale cero si $z-x\le d$ y vale $-1$ cuando ambos espacios consecutivos son al menos $d$. Cuando $z-x>d$, el primer corchete es no negativo. Para verlo, definimos
$$
 J(s,t,u)=A(s,t)+A(t,u)+A(u,s).
$$
Es alternante y por (Nucleo) vale al menos $v/2$ para casi todo $s<t<u$, casi seguramente. Integrando con tres muestras de $w_x,w_y,w_z$ y ordenándolas, el corchete de $\bar A$ es
$$
 \int_{s<t<u} J(s,t,u)
   \det\begin{pmatrix}w_x(s)&w_x(t)&w_x(u)\\
                       w_y(s)&w_y(t)&w_y(u)\\
                       w_z(s)&w_z(t)&w_z(u)\end{pmatrix}\,ds\,dt\,du .
$$
El determinante tiene el signo del de los indicadores de los tres intervalos. Las filas extremas tienen soportes disjuntos y ordenados, ya que $z-x>d>1$. Si alguna es cero el resultado es inmediato. De lo contrario al menos una de las filas extremas tiene una sola entrada uno, forzosamente en la primera columna si es la primera fila o en la última si es la última, salvo una columna entera nula. Al expandir, el menor de dos filas ordenadas y columnas ordenadas es no negativo. En efecto si existen los dos accesos cruzados entre intervalos y puntos, existen los dos directos. Esto prueba el signo. Si las tres ventanas están separadas, los puntos muestreados están ya ordenados y el primer corchete vale al menos $v/2$. No se ha usado positividad de todos los menores de tres intervalos superpuestos.

### 3. Estimación de concentración

Dado el perfil, tomamos tres centros independientes con densidad $p$, ahora construida desde $X$. Sean $P_2$ la probabilidad promediada de que los dos primeros estén a distancia menor que $d$, y $P_3$ la de que los tres se encuentren dos a dos a distancia al menos $d$. Del minorante del §1 y del mayorante de (Ciclo) del §2,
$$
 -\frac c{\beta d}P_2\le-\frac{\beta v}6 P_3,
 \qquad P_3\ge1-3P_2 .
$$
Por tanto
$$
             P_2\ge\left(3+\frac{6c}{v\beta^2d}\right)^{-1}.
 \tag{Cerca}
$$
Mandar $\alpha\to\infty$ a $N$ fijo da la misma cota para la densidad proporcional a $e^{\beta U(x)}$, por continuidad y convergencia acotada de las probabilidades. Tomando $\beta=1,d=2$ obtenemos $P_2\ge1/6$, ya que $0<c<1\le v$. Condicionalmente al perfil la probabilidad es a lo sumo $\min(1,4/Z_N)$. De aquí se puede tomar $C=48$, $\pi=1/12$ en (Pocos).

Para contar las celdas con un punto a distancia de altura $\le h$ del máximo se separan las que tocan las dos franjas de borde de longitud uno. Por cada celda restante elegimos uno de esos puntos $s$. Todos los centros en $[s-1,s]$ aportan al menos $e^{-h}$ al integrando de $Z_N$. Esos intervalos tienen superposición de multiplicidad a lo sumo tres. Se obtiene la conclusión con una constante absoluta, también cuando $N$ es pequeño.

**Alcance.** La probabilidad positiva en (Pocos) es uniforme en el ancho de la ventana. La proposición no afirma una cota superior para la esperanza de $Z_N$. En la aplicación a la presión se usa sólo el suceso de probabilidad positiva.

<a id="capitulo-5"></a>

## 5 · Orden cúbico en la pendiente central sin suponer (IB)

[Nota original](presion.md) · [Índice](#índice-de-la-demostración)

**Teorema bajo (CU).** Para cada compacto interior $K$, con constantes positivas locales, se tiene
$$
 \boxed{\displaystyle
 d_K b^3\ \le\ L_c(b)-bg(c)\ \le\ \Delta_b(\rho)\ \le\ C_K b^3,\qquad
 \rho\in K,\quad c=v'(\rho),\quad 0<b<b_K .}
 \tag{Centro}
$$
El orden inferior se obtiene sin saber si hay límite de las razones. Los insumos son [varianza](#capitulo-1), [consecuencias](#capitulo-2) §2, [contactos](#capitulo-3) y [máximos](#capitulo-4). La ley de equilibrio es la ordinaria a tiempo estacionario.

### 1. La losa límite

En una sucesión de pendientes de $K$, extraídas convergentes, y escalas $B\to\infty$, usamos $T=B^3$, $R=B^2$ y la dirección $c$ de cada pendiente. Consideramos el perfil inicial centrado anclado, dividido por $B$, en escala espacial $R$, y los premios del futuro de duración $T$ en coordenadas $(x,0;y,1)$ de [consecuencias](#capitulo-2) §2. Tras extraer conjuntamente escribimos $X(x)$ y $L(x,y)$ para un límite. Son independientes. Se puede tomar $n=\lfloor R\rfloor$ en las notas espaciales, por ajuste, continuidad límite y cambio de escala por un factor tendiendo a uno.

Precisamos las propiedades utilizadas.

* $X$ tiene incrementos estacionarios centrados, $X(0)=0$ y las estimaciones de [contactos](#capitulo-3) y [máximos](#capitulo-4). Sus incrementos sobre todo intervalo de longitud positiva tienen soporte no acotado en ambas direcciones por (OrdenConvexo). Se tiene $\mathbb E\sup_{|s|\le D}|X(s)|^q\le C_{q}D^{q/2}$ para $D>0$, $q>2$, por (EspP) y encadenamiento.
* El campo $L$ es continuo, estacionario bajo traslación simultánea de los dos argumentos y asociado. Para funciones continuas acotadas crecientes de un número finito de entradas la asociación pasa al límite desde los relojes de Poisson. En efecto, añadir marcas sólo aumenta los premios $H^+$ y la interpolación puede tomarse por combinaciones convexas. Por aproximación monótona y continuidad se aplica también a intersecciones finitas de condiciones decrecientes $L\le u$ en conjuntos cerrados, usando listas densas y pasando por límites numerables.
* Hay $a>0$ tal que, en dos celdas unitarias de índices enteros $i,j$,
$$
 \mathbb P\{\sup_{[i,i+1]\times[j,j+1]}L>-a|j-i|^2\}
                 \le C_q(1+|j-i|)^{-q}\qquad(q<\infty).
 \tag{Celda}
$$
También el máximo positivo de $L$ en esas celdas tiene momentos de cada orden acotados uniformemente. Es el cambio de pendiente de [G] §14.3 (ColL). A diferencia $m=j-i$ fija, se centra en la dirección $c+mR/T$ al pasar al límite. Las posiciones relativas en las dos celdas quedan en un compacto fijo de las nuevas coordenadas, los momentos de los supremos centrados son uniformes por [G] §§14.1–14.3, y el cambio de tangente resta al menos $a_1m^2-C(1+|m|)$ por (CU). El margen se comprueba a $m$ fijo antes de sacar el límite superior, con constantes independientes de $m$. Se aplica Markov a orden arbitrario y se disminuye $a$. En particular los supremos sobre un argumento libre se alcanzan y son localmente continuos en el otro.
* Para la evolución
$$
                 Y(y)=\max_{x\in\mathbb R}\{X(x)+L(x,y)\}
 \tag{Evol}
$$
se tiene $\mathbb E Y(0)=0$ y $Y-Y(0)\overset{\rm ley}=X$. En efecto en una lista fija de destinos se restringen los orígenes a una ventana de radio $D R$ por (OriM) de [G] y [Objetivo 1] §84, con costo de probabilidad que se anula al crecer $D$. En cada ventana fija el fallo de acceso tiene probabilidad tendiente a cero incluso uniendo toda la malla, y las correcciones afines se suman exactamente. En el límite, (Celda) y la cota maximal de $X$ dan la localización simultánea en compactos y la continuidad de $Y$. En la aproximación microscópica la ley de los incrementos finales es estacionaria y la media en la característica es cero. Los momentos de (Transporte) dan integrabilidad uniforme para pasar la media. Esto prueba las afirmaciones, incluidas las leyes de procesos por continuidad.

Una propiedad útil de la losa es
$$
                \big(L(x,y)\big)_{x,y}\ \overset{\rm ley}=
                \big(L(-y,-x)\big)_{x,y}.
 \tag{Reflejar}
$$
La comprobamos para el convenio de OSBD. Para $j>i+1$, $\max\{H(i,j),H(i,j-1)\}$ es el largo máximo de una palabra de marcas ordenadas en tiempo, con primer índice en $\{i,i+1\}$, último en $\{j-1,j\}$ y pasos de tamaño cero o uno. Se permiten cobros verticales adicionales y la ausencia de palabra da $-\infty$. Invirtiendo tiempo y negando los índices se obtiene exactamente la clase de palabras para $\max\{H'(-j,-i),H'(-j,-i-1)\}$ en los relojes transformados. Se pueden usar los mismos relojes transformados para todas las parejas y trasladar todas las filas por $\lfloor cT\rfloor$. En coordenadas centradas las parejas transformadas son $(-y,-x)$ salvo redondeos. La diferencia de una fila en cada máximo cuesta $o_{\mathbb P}(1)$ tras escalar por el ajuste local en compactos, y el cambio de centrado cuesta $O_K(B^{-1})$. Se usa $j-i\sim cT$ y el acceso con probabilidad tendiendo a uno. Así se prueba (Reflejar) sin postular simetría para el premio discreto de una única pareja.


### 2. Pérdida estricta si todos los premios son no positivos

Vamos a excluir
$$
          \mathbb P\{ L(x,y)\le0\text{ para todos }x,y\}=1 .
 \tag{Techo}
$$
Supongámoslo. Primero probamos que con probabilidad positiva $\sup_y L(0,y)<0$. Si el supremo fuese cero casi seguramente, por (Reflejar) también $\max_x L(x,0)=0$ casi seguramente. Se toma el primer punto $x_*$ de máximo, medible por continuidad y (Celda). Su módulo tiene momentos de todo orden pues si está lejos alguna celda lejana alcanza cero. Por independencia,
$$
             Y(0)\ge X(x_*),\qquad \mathbb E X(x_*)=\mathbb E Y(0)=0 .
$$
Por tanto hay igualdad casi segura. El competidor $x_*+1$ implica
$$
             X(x_*+1)-X(x_*)\le -L(x_*+1,0)
$$
casi seguramente. Condicionando en $L$, el miembro izquierdo tiene la ley de $X(1)$ y el derecho es finito. Esto contradice (OrdenConvexo).

Por continuidad local del supremo y traslación se obtienen $h>0$, $r>0$ tales que con probabilidad positiva $L(x,y)\le-h$ para $|x|\le r$ y todo $y$. Cubriendo una celda por una cantidad finita de tales intervalos y usando asociación de sucesos decrecientes resulta para algún $\epsilon>0$
$$
       \mathbb P\{\sup_{x\in[i,i+1],\,y\in\mathbb R} L(x,y)\le-h\}
                     \ge\epsilon\quad(i\in\mathbb Z).
 \tag{Perder}
$$
Las constantes en este paso pueden depender de la ley límite.

Para un entero $D\ge2$ sea $M_D=\max_{[0,D]}X$. En el suceso (Pocos) para $N=D-1$, de probabilidad al menos $\pi$, los puntos con $X\ge M_D-h$ están cubiertos por $\le k_h$ celdas unitarias con $k_h$ fijo. Fijamos esas celdas por el perfil. Por independencia de $L$ y asociación, con probabilidad condicional al menos $\epsilon^{k_h}$ todas cumplen (Perder). En los demás puntos basta (Techo). Por tanto
$$
 \mathbb P\left\{\sup_{x,y\in[0,D]}(X(x)+L(x,y))\le M_D-h\right\}
                        \ge\pi\epsilon^{k_h}.
 \tag{Bajar}
$$
Fuera del evento siempre hay la cota superior $M_D$ con los dos argumentos restringidos.

### 3. El aporte exterior se anula

Los incrementos de $X$ son ergódicos para la traslación entera y reanclaje. En efecto para dos funciones cilíndricas Lipschitz acotadas de incrementos en compactos separados por $m$ grande, se aplica [G] (Mix) en la malla como en [G] §12.3. La constante de Lipschitz de la primera en gradientes es $O(n^{-1/2})$, la longitud de su soporte $O(n)$ y el radio de exclusión proporcional a $mn$. Se obtiene $O(m^{-1/2})$ después de pasar al límite. Estas funciones generan la sigma álgebra del perfil anclado y son densas en segunda norma, por lo que hay mezcla para la acción.

En particular $\sup_{x\ge0}X(x)=+\infty$ casi seguramente. La finitud es un suceso invariante, y si tuviera probabilidad uno los $X(D)^+$ estarían acotados en probabilidad, incompatible con (OrdenConvexo) y los momentos de (EspP). En detalle $\mathbb E X(D)^+\ge k\sqrt D$ y $\mathbb E X(D)^2\le CD$ implican una probabilidad positiva uniforme de superar $k\sqrt D/2$. Lo mismo vale hacia la izquierda. Por tanto
$$
                M_D-X(0)\to+\infty,\qquad M_D-X(D)\to+\infty
                         \quad\text{en probabilidad}.
$$

Consideremos
$$
 U_-=\sup_{x\le0,\ y\ge0}\{X(x)-X(0)+L(x,y)\},
 \qquad
 U_{+,D}=\sup_{x\ge D,\ y\le D}\{X(x)-X(D)+L(x,y)\}.
$$
El segundo tiene ley independiente de $D$ y ambos tienen partes positivas integrables. Para verificarlo, en los pares opuestos de celdas a distancia de índices $j$ hay $O(1+j)$ términos, con norma $q$ de la oscilación desde la frontera $O_q(\sqrt{1+j})$. En el éxito de (Celda) se resta $a j^2$, por lo que el exceso positivo tiene esperanza sumable a orden $q$ grande. En el fallo se usa Cauchy–Schwarz, los momentos del máximo positivo de $L$ y la probabilidad de (Celda) a orden grande. Los pares próximos no requieren sustracción. Por lo tanto
$$
 \mathbb E\left(\sup_{x\notin[0,D],\,y\in[0,D]}(X(x)+L(x,y))-M_D+h\right)^+
                      \longrightarrow0 .
$$
En efecto sean $G_-=M_D-X(0)$ y $G_+=M_D-X(D)$. Los dos excesos $(U_-+h-G_-)^+$ y $(U_{+,D}+h-G_+)^+$ se anulan en probabilidad por ajuste de $U_-,U_{+,D}$ y divergencia de $G_-,G_+$. Son uniformemente integrables por dominación por $(U_-+h)^+$ y $(U_{+,D}+h)^+$ de leyes fijas, sin ninguna independencia.

Al combinar con (Bajar) resulta $\mathbb E\max_{[0,D]} Y\le\mathbb E M_D-h\pi\epsilon^{k_h}+o(1)$. Pero (Evol) da igualdad de ambas esperanzas de máximos para todo $D$. Esto excluye (Techo).

### 4. Paso a las presiones

Si fallara el minorante para $\Delta_b(\rho)$ habría $\rho\in K$ móviles, $b\downarrow0$, con $\Delta_b(\rho)\le\epsilon_b b^3$ y $\epsilon_b\to0$. Elegimos $l_b\to\infty$ con $\epsilon_b l_b^2\to0$ y usamos $B=l_b/b$. A todo $\theta>0$ fijo la convexidad de la presión centrada en el parámetro y su valor cero en el origen dan
$$
 T\Delta_{\theta/B}(\rho)\le \theta\epsilon_b l_b^2\longrightarrow0 .
$$
Cada premio centrado a extremos fijos en acceso se mayoriza por el premio de entrada lineal de pendiente $\rho$ centrado. Por supermultiplicatividad su cola positiva a altura $uB$ se acota por $\exp(-\theta u+T\Delta_{\theta/B}(\rho))$. El fallo de acceso cuesta $o(1)$. Pasando al límite y luego a $\theta\to\infty$ se obtiene (Techo) por densidad y continuidad, contradicción. Por consiguiente $\Delta_b(\rho)\ge d_K b^3$ para $b$ pequeño en todo compacto interior.

Por dualidad de [A] §§2 y 11.3, $g(c)=v(\rho)-c\rho$ y
$$
 L_c(b)-bg(c)=\min_r\left(\Delta_b(r)+
                    b[v(r)-v(\rho)-c(r-\rho)]\right).
$$
La evaluación en $\rho$ y (PresionFinal) dan las dos cotas superiores de (Centro). En una ampliación compacta con margen se aplica el minorante recién probado a $\Delta_b(r)$. Fuera de la ampliación la pérdida respecto de la tangente es uniformemente positiva por (CU) hasta el margen y convexidad global más allá. Como $\Delta_b(r)\ge0$, esto concluye (Centro). De hecho cada minimizador cumple $|r-\rho|\le C_K b$.

La prueba no identifica el coeficiente de $b^3$. Sí excluye una pérdida de orden en la pendiente prescrita, aun al tomar pendientes móviles. En particular el supuesto de segundo orden de [E] §10 sigue siendo necesario en esa ruta para la fórmula puntual (CLP), no para (Centro).


### 5. Puentes positivos y cola de la semilla

La exclusión de (Techo) da información a tiempo finito. Para todo compacto interior $K$ hay $a,d,C>0$ tales que, uniformemente en $\rho\in K$, $c=v'(\rho)$, $|n-cT|\le1$, $T$ grande y $1\le u\le aT^{2/3}$,
$$
 \boxed{\quad
 e^{-C u^{3/2}}\le
 \mathbb P\{H(T,n)+\rho n-Tv(\rho)\ge u T^{1/3}\}
       \le e^{-d u^{3/2}} .
 \quad}
 \tag{Derecha}
$$
El evento exige acceso. Además
$$
                  \operatorname{Var}H^+(T,n)\asymp_K T^{2/3}.
 \tag{VarSemilla}
$$

**Prueba.** Para $t$ suficientemente grande existen $A,\delta,p>0$ uniformes y un desplazamiento determinista $m=m(\rho,t)$ tales que
$$
 |m-ct|\le A t^{2/3},\qquad
 \mathbb P\{H(t,m)+\rho m-tv(\rho)\ge\delta t^{1/3}\}\ge p.
 \tag{Subir}
$$
De lo contrario se pueden tomar $A=j,\ \delta=p=1/j$ y una sucesión de fallos a tiempos tendiendo a infinito. A extremos reescalados fijos se aplica el fallo con $m$ igual al desplazamiento exacto, por traslación. El acceso falla con probabilidad que se anula. Extrayendo un límite como en §1, pasando primero en cada pareja racional y luego por continuidad se obtiene (Techo). Este argumento usa que los §§1–3 excluyen (Techo) en **todo** límite, independientemente del §4.

Fijamos un factor $L$ grande, un entero $q\ge q_0$ y $t=T/(q(1+L))$. Aprovechamos $q$ éxitos independientes de (Subir) en losas consecutivas y una última losa de duración $s=Lqt$ y desplazamiento $k=n-qm$. Si $t$ es suficientemente grande, $k/s$ pertenece al interior de la imagen por $v'$ de una ampliación del compacto con margen fijo. Allí (ParPu) de [F] da
$$
 0\le sv(\rho)-\rho k-sg(k/s)
 \le C(k-cs)^2/s \le 2CA^2 q t^{1/3}/L+2C/(Lqt).
$$
Elegimos $L$ para que esto cueste a lo sumo $\delta q t^{1/3}/4$ para $t$ grande. Por [F] (Pu) con (PresionFinal), el déficit respecto de $s g(k/s)$ de $H^+(s,k)$ tiene primera media positiva a lo sumo $C(Lq)^{1/3}t^{1/3}$. En (SupPu) se toma $M$ constante uniforme y corte inferior $(Ms)^{-1/3}$, con margen fijo de dirección. Para $q_0$ suficientemente grande, por Markov y descontando el fallo exponencial de acceso, la conexión tiene premio respecto de la tangente al menos $-\delta q t^{1/3}/2$ con probabilidad al menos $1/2$. La concatenación tiene ganancia
$$
       \ge \frac{\delta q^{2/3}}{2(1+L)^{1/3}}T^{1/3}
$$
con probabilidad al menos $p^q/2$. Tomando $q=\lceil C_* u^{3/2}\rceil$ con $C_*$ suficientemente grande y después $a$ pequeño para mantener $t$ grande, se obtiene el minorante. El mayorante es Chernoff con el premio de entrada lineal, (Sand) de [A] y (PresionFinal) a parámetro $\lambda\sqrt u/T^{1/3}$ con $\lambda$ pequeño.

La media de $H^+(T,n)+\rho n-Tv(\rho)$ es a lo sumo $O_K(T e^{-d'T})$. En efecto con acceso se compara con $W_T^n(\rho)-Tv(\rho)$ y en el fallo la corrección en el premio es a lo sumo $(\rho n)^+$ porque $W_T^n\ge0$. Jensen y (Sand) dan $\mathbb E W_T^n\le Tv(\rho)$ dejando tender el parámetro a cero. Por lo tanto (Derecha) con $u=1$ da el minorante de (VarSemilla). Para el mayorante se usa (Pu) con (ParPu) para la parte negativa y (Sand) a parámetro $T^{-1/3}$ para la positiva. El fallo de acceso cuesta un error exponencial multiplicado por una potencia de $T$.

Esto también da un segundo camino al minorante de (Centro). Para $M$ grande fijo se toma $n=\lceil c(M/b)^3\rceil$, $T=n/c$. El éxito a $u=1$ y [A] (LPt) dan $L_c(b)-b g(c)\ge (b T^{1/3}-C)/T$. Vale uniformemente en el compacto. En la escala de desviaciones moderadas el exponente de $u$ de (Derecha) está identificado, sin la constante exacta de la tasa.

**Direcciones próximas.** Para $A_0$ fijo, $|n-cT|\le A_0T^{2/3}$, el mismo minorante de (Derecha) vale con constantes que pueden depender de $A_0$. Basta trabajar en la dirección $n/T$ dentro de la ampliación y gastar $C A_0^2 T^{1/3}$ por (ParPu), reduciendo $a$ si hace falta. En particular cada variable $L(x,y)$ de §1 tiene soporte superior no acotado en cualquier límite, por la versión de Portmanteau para intervalos cerrados.

<a id="capitulo-6"></a>

## 6 · Regularidad vertical de máximos en una losa a densidad fija

[Nota original](anticoncentracion.md) · [Índice](#índice-de-la-demostración)

**Comparación con la línea del eje.** En [eje, 76, (1)](../../eje/avances/76_traslacion_de_la_hoja.md), del 13 de diciembre de 2026, se controla la variación al trasladar verticalmente la hoja browniana. [Eje, 77, (2)](../../eje/avances/77_cuenta_de_salidas.md) emplea una aproximación que mejora al crecer $\ell$ y sólo se enuncia hasta $\ell^\nu$. A densidad fija $\ell\to1/c$, por lo que ese error no tiende a cero y el horizonte escapa al rango. Aquí damos un sustituto para la probabilidad de intervalos en la salida de un máximo. Empleamos losas independientes, la cola [Derecha](#capitulo-5) y una modificación de la **ley de una caja entera**. No se supone convergencia a una hoja de Airy. A escala discreta una traslación vertical no entera de un premio de extremos fijos incluso puede dar leyes mutuamente singulares.

### 1. Enunciado e insumos

Bajo (CU) en un intervalo abierto, tomamos $\rho$ en un compacto interior $K$, $c=v'(\rho)$ y $v=v(\rho)$. Usamos $B_t=t^{1/3}$, $R_t=t^{2/3}$, y para la altura de un camino desde $i$ a $j$ en tiempo $t$ incluimos el centrado $\rho(j-i)-tv$. Escribimos $\mathcal H_t(i,j)$ para el máximo centrado y mantenemos $-\infty$ si no hay acceso.

Para $D$ fijo se admiten pares deterministas
$$
                 |i|\le D R_T,\qquad |j-cT|\le D R_T,
$$
con precios $b_{ij}\in\mathbb R\cup\{-\infty\}$, al menos uno finito. La variable es
$$
                  M=\max_{i,j}\{\mathcal H_T(i,j)+b_{ij}\}.
$$
Se admiten restricciones de parejas, sin exigir separación de los precios en una suma. Para todo $0<\gamma\le1/2$ (el extremo se trata en §8),
$$
 \boxed{\quad
 \sup_{z\in\mathbb R}\mathbb P(M\in[z,z+h])
          \le C_{K,D,\gamma}\left(\frac{1+h}{T^{1/3}}\right)^\gamma
          \quad(T\ge1,\ h\ge0).
 \quad}
 \tag{Intervalo}
$$
Los precios también pueden ser independientes de los relojes de la losa, en cuyo caso vale condicionalmente en ellos. El máximo se puede trasladar horizontalmente de manera determinista junto con sus pares.

**Cotas de puente.** Usaremos (Sand), (PresionFinal), [F] (Pu), (ParPu) y [presión](#capitulo-5) §§1–5. En toda ampliación interior fija, para duración $s$ grande y destino fijo, el máximo centrado desde orígenes libres tiene momento exponencial acotado a parámetro $a/B_s$, para cada $a>0$ fijo. También para un origen fijo y destinos libres, por la identidad de dos destinos vecinos en (Reflejar), que añade en el centrado a lo sumo $|\rho|$ y un factor dos en el momento. A distancia uno se admite la palabra vacía en el máximo de vecinos y a distancia cero basta el camino vertical reflejado. Para extremos de desplazamiento $cs+O(R_s)$, el déficit centrado con $H^+$ tiene todas las normas fijas $O(B_s)$, con fallo de acceso exponencial. Todas las constantes pueden depender del múltiplo fijo de $R_s$. En los argumentos siguientes se usa el máximo libre con un destino fijo, incluso si se ha seleccionado un camino hasta un punto intermedio.

Para un origen y un destino en esas ventanas, y $1\ll A\le k_0 T^{1/3}$ con $k_0$ suficientemente pequeño, salvo probabilidad $C_q A^{-q}$ para cada $q$ fijo, hay acceso y sus óptimos están en el tubo
$$
                   |x-cu|\le A R_T\qquad (0\le u\le T).
 \tag{Tubo}
$$
Se recuerda la comprobación de [TuboBit](../bit_puente.md) a potencia tres. En un cruce por $i=\lfloor cu\rfloor+\sigma\lceil A R_T\rceil+O(1)$, $\sigma=\pm1$, el valor centrado del tramo final es a lo sumo el máximo centrado de entrada libre al destino a pendiente $\rho-\sigma\theta A R_T/T$, menos $4eA^2 B_T$ para $\theta$ pequeña y cierto $e>0$. Esto se sigue de (CU) y de que el destino está a distancia $\le D R_T$ de $cT$. La nueva pendiente entra en la ampliación. Para una lista finita de tiempos racionales se para hacia atrás al superar ese máximo libre centrado $2eA^2 B_T$. Se extiende desde el origen ganador hasta tiempo $-T$ con desplazamiento característico a la nueva pendiente redondeado y costo $\le C B_T$ con probabilidad condicional $\ge1/2$ por (Pu). El máximo libre en duración $2T$ a la nueva pendiente acota la probabilidad de parada por $C e^{-k A^2}$. Hacia adelante se para si el tramo inicial al cruce supera $eA^2 B_T$. Se prolonga hacia $2T$ a la fila $\lfloor2cT\rfloor+\sigma\lceil A R_T\rceil$, usando (Pu) a desplazamiento característico salvo redondeo y el máximo libre allí. La misma cota controla esa parada. Los horizontes de las dos extensiones son entre $T$ y $2T$ y sus relojes son independientes tras la parada respectiva. Se agotan los racionales. Cualquier salida del tubo visita alguna de las filas de cruce en un tiempo racional, ampliando la tolerancia entera fija por los saltos de a uno. El déficit mayor o igual que $eA^2 B_T$ se cubre por (Pu) a orden arbitrario y el fallo de acceso. Esto demuestra (Tubo).

Para conservar simultáneamente todos los valores de los pares del enunciado basta aplicar (Tubo) a dos pares extremos, del menor origen al menor destino y del mayor al mayor, incluyendo toda la ventana. En el éxito se pueden restringir los óptimos intermedios entre ambos caminos por intercambio en encuentros, eligiendo ordenados los extremos. En detalle, el mínimo y el máximo posición a posición de dos caminos tienen entre ambos el mismo premio total, ya que en cada marca se reordenan los dos pasos y sólo se puede cambiar de orden pasando por un sitio común. Para datos iniciales y finales ordenados los dos caminos reordenados conservan por optimalidad los premios individuales. Esto permite encajar cada óptimo entre los dos extremos sin unir fallos por los pares.


### 2. Una caja y un itinerario

En duración $s$ grande, para $a,b\in\mathbb Z$ usemos celdas de entrada y salida de ancho $R_s$ con coordenadas relativas a la característica en $[a,a+1)$, $[b,b+1)$, respectivamente. Se permite una traslación real común. Sea $U_{ab}$ el máximo de $\mathcal H_s/B_s$ entre ambas. Existen $\lambda,k>0$ uniformes con
$$
           \mathbb E e^{\lambda(U_{ab}+k|b-a|)}\le C.
 \tag{CeldaUna}
$$
En efecto tomamos $\rho'=\rho+\operatorname{sgn}(b-a)/B_s$ y $c'=v'(\rho')$. Cambiar a este centrado da la cota superior del centrado original por el nuevo más $[C-|b-a|]B_s$. Para el nuevo máximo se elige un ganador y se prolonga en una losa independiente de duración $s$ hacia una fila fija a desplazamiento $c's+O(R_s)$ desde toda la celda de salida. Por (Pu) y (ParPu) se pierde a lo sumo $C B_s$ con probabilidad condicional al menos $1/2$. En caso de inaccesibilidad en la primera parte su exponencial vale cero. Usando el momento del máximo libre a esa fila en duración $2s$ se prueba (CeldaUna).

Dividimos $T$ en $m$ losas independientes de duración $s=T/m$ y en cada corte usamos la malla anterior respecto de la misma recta de velocidad $c$. A cada itinerario $a_0,\ldots,a_m$ le corresponden los $U_l=U^{(l)}_{a_{l-1},a_l}$ en sus losas. Con $k$ disminuido, existen $C_0,\lambda_0>0$ tales que salvo probabilidad $C_D e^{-\lambda_0 m}$ para **todo** itinerario que comienza en la ventana inicial
$$
             U_l\le V_l-2k|a_l-a_{l-1}|,\qquad
             \sum_{l=1}^m (V_l-k|a_l-a_{l-1}|)\le C_0m,\qquad
 V_l=(U_l+2k|a_l-a_{l-1}|)^+ .
 \tag{Itinerario}
$$
Por (CeldaUna) las exponenciales de $\lambda V_l$ tienen media uniforme y para cada itinerario son independientes. Se aplica Chernoff y se suman por los $O_D(1+m^{2/3})$ índices iniciales y los incrementos enteros con factor $e^{-\lambda k|a_l-a_{l-1}|}$ por paso. La serie por incremento es finita y se elige $C_0$ grande. Se conserva la penalización en el sumando para que la unión valga incluso con incrementos arbitrarios.


Por (Itinerario), todo camino con premio centrado sin precios $\ge-mB_s$ tiene $\sum_l |a_l-a_{l-1}|\le (C_0+1)m/k$ y después $\sum_l V_l\le (2C_0+1)m$. Para cierto $J$ fijo uniforme en la pendiente al menos $m/2$ de sus pasos satisfacen
$$
                 |a_l-a_{l-1}|\le J,\qquad U_l\le J .
 \tag{Moderado}
$$

Por otra parte, en cada losa y alrededor de cada celda inicial $a$, existe una caja de radio $D_0 R_s$ sobre la recta característica de esa celda tal que con probabilidad al menos $p>0$ se pueden unir **todas** las entradas de la celda a **todas** las salidas con $|b-a|\le J$, con ganancia centrada $\ge(J+1) B_s$ en cada pareja dentro de la caja. Denotamos el suceso creciente por $E_a$. Los caminos no necesitan ser simultáneamente disjuntos. Para verlo sin la restricción a la caja, si fallara la cota positiva uniforme tomaríamos una subsucesión con probabilidad tendiendo a cero. Por traslación y ampliando un margen fijo en ambas puntas, basta cubrir un compacto fijo en las dos coordenadas centradas. En la losa límite cada punto tiene probabilidad positiva de superar $J+3$ por (Derecha) a direcciones próximas. Por continuidad existe un entorno abierto de ese punto en que el ínfimo supera $J+2$ con probabilidad positiva. Se toman entornos con cierres compactos donde valga lo mismo, una subcubierta finita y asociación para imponerlos a la vez. El paso a la malla se hace por convergencia en compactos y acceso simultáneo con fallo exponencial multiplicado por un polinomio. Esto contradice la subsucesión. Finalmente (Tubo) en los extremos, a $D_0$ fijo grande, conserva esta cota reducida por un factor dos dentro de la caja. Todas las afirmaciones valen para $s\ge s_0(K,J)$ suficientemente grande.

### 3. Acoplamiento creciente

Para un evento creciente $E$ de probabilidad $p_E>0$ de una caja acotada de Poisson, la ley $\mathbb P(\cdot\mid E)$ se acopla por encima de la ordinaria, en el orden de inclusión de marcas. Damos una justificación para no exigir continuidad del evento. Por asociación, la ley condicional domina a la original sobre conjuntos crecientes. Para una partición finita en intervalos de las filas, los vectores de conteos recortados a un nivel finito admiten un acoplamiento ordenado por el teorema de flujo máximo o el criterio de Hall con masas. En efecto el vecindario de un conjunto de valores inferiores es su clausura superior y la masa disponible arriba es al menos la masa del conjunto original. Se completan las dos configuraciones con sus leyes condicionales dadas las cuentas. En particiones encajadas de malla tendiendo a cero y recortes tendiendo a infinito se toma un límite de los acoplamientos por tensión de ambas marginales de medidas puntuales en la caja cerrada. Para toda partición fija, las fronteras tienen masa cero bajo ambas leyes, y la desigualdad de los conteos a nivel fijo se preserva al pasar al límite. Así se obtiene la inclusión casi segura.

En cada una de las $m$ losas tomamos al azar una clase de residuos de celdas iniciales, uniforme módulo $b_0>2D_0+4$ fijo e independiente entre losas. En esa clase conservamos las cajas centradas en celdas que tocan el tubo global de radio $A R_T$ del §1, con
$$
              A=C_D m^\epsilon,\qquad 0<\epsilon<1/3.
$$
Condicionalmente en las clases son cajas disjuntas. Se cuenta a lo sumo $C_D m^{5/3+\epsilon}$ cajas en total. En cada una con probabilidad $\tau$ realizamos el acoplamiento anterior con el evento $E_a$ de la caja y en caso contrario dejamos todo igual, de manera independiente entre cajas. La configuración original se puede muestrear antes de las clases, los indicadores de cambio y las variables auxiliares de los acoplamientos. La configuración nueva contiene a la original y su ley condicional en las clases tiene densidad
$$
                     \prod_a(1-\tau+\tau\mathbf1_{E_a}/p_{E_a})
$$
respecto de la original, recorriendo todas las cajas utilizadas, con sus losas respectivas. La segunda norma al cuadrado es a lo sumo $\exp(C m^{5/3+\epsilon}\tau^2)$. Por tanto para $\tau=\tau_0 m^{-5/6-\epsilon/2}$, $0<\tau_0\le1$ fijo, esa ley tiene segunda norma acotada uniformemente.


Para (Intervalo) basta la elección menor $\tau=1/m$. Por Cauchy–Schwarz la distancia en variación a la ley original es entonces $\le C m^{-1/6+\epsilon/2}$, también después de promediar las clases. Para $s\ge s_0$ aumentando $s_0$ si hace falta, $A\le k_0 T^{1/3}$.

### 4. Ganar con una sola sustitución

Restamos el máximo de los precios de todos ellos. Para una pareja que lo alcanza la parte de puente es $\ge-m B_s$ salvo probabilidad $O_{K,D,q}(m^{-q})$ para cada $q$, por (Pu), (ParPu) y acceso. Aquí $m B_s=m^{2/3}B_T$. Por tanto el óptimo global también tiene un premio sin precios $\ge-mB_s$. Por (Tubo) se puede seleccionar en el tubo global y por (Itinerario) tiene al menos $m/2$ pasos moderados, todo salvo probabilidad $O_{K,D,q,\epsilon}(m^{-q})$. La selección es anterior a la elección de clases y cajas. Se fijan los dos extremos de cada uno de esos pasos en su losa.

Condicionalmente en la configuración inicial, en cada paso moderado con probabilidad al menos $1/(b_0m)$ se selecciona su caja de entrada para el acoplamiento con $E_a$, independientemente entre pasos porque pertenecen a losas distintas. En ese caso se asegura una trayectoria mejor por al menos $B_s$ entre los mismos extremos. Se puede conservar el resto del camino, pues se añaden marcas. En consecuencia, con probabilidad condicional al menos $p_0=1-\exp(-1/(2b_0))$, el nuevo máximo $M'$ excede al original en al menos $B_s$. Siempre $M'\ge M$.

Para $h<B_s$, esto implica
$$
 p_0\big[\mathbb P(M\in[z,z+h])-O(m^{-q})\big]
   \le\mathbb P(M\le z+h)-\mathbb P(M'\le z+h)
   \le C m^{-1/6+\epsilon/2} .
$$
Tomamos $m=\lfloor T/(s_1(1+h)^3)\rfloor$, con $s_1>s_0+1$ fijo. Cuando $m<2$ basta la cota trivial. En el resto del rango $s\ge s_0$ y $h<B_s$. Se obtiene (Intervalo) con $\gamma=1/2-3\epsilon/2$. En particular el valor en cualquier punto de una losa límite de [presión](#capitulo-5) §1 tiene ley sin átomos. Para precios continuos fijos de las coordenadas reescaladas en un compacto de pares se aproxima por redes finitas fijas, sin error dependiente de su cardinal en (Intervalo), y se pasa al máximo en el compacto por continuidad. La misma conclusión vale para precios semicontinuos superiores acotados por arriba con algún valor finito, tomando una lista densa en el hipógrafo de valores finitos. El paso a intervalos de la ley límite usa intervalos abiertos algo mayores.


### 5. Módulo común para trayectorias casi óptimas

Usamos coordenada transversal $(x-cu)/R_T$ en tiempo físico $u$. Para $T\ge1$, $\lambda\ge1$, salvo probabilidad $C_D e^{-d\lambda}$, **todo camino** que comience en la ventana de §1 y tenga premio centrado sin precios al menos $-\lambda B_T$ satisface
$$
 |x(u)-x(v)-c(u-v)|\le C_D\lambda R_T
              \left((|u-v|+1)/T\right)^{1/3}\qquad(0\le u,v\le T).
 \tag{ModuloCamino}
$$
Se admite cualquiera de las dos posiciones en un salto, aumentando la constante.

En efecto usamos los niveles diádicos $m=2^l$ hasta que $s=T/m$ queda en $[s_0,2s_0)$. Aumentamos el umbral de (Itinerario) a $C_0(m+\lambda)$, con fallo $\le C_D e^{-k_1(m+\lambda)}$ por la misma suma. En un camino del enunciado se deduce
$$
        \sum |a_j-a_{j-1}|\le C_D(m+\lambda m^{1/3}),
$$
pues su premio total en unidades de $B_s$ es al menos $-\lambda m^{1/3}$. Así los índices están acotados por $C_D(1+\lambda)m$. Por (CeldaUna) y unión sobre los $m$ pasos, los pares en ese rango y los niveles, con fallo $\le C_D e^{-k_2\lambda}$ todos esos premios de celda satisfacen
$$
                U_{ab}\le C_D(\lambda+l)-k|b-a|.
$$
El complemento temporal de cualquier intervalo diádico es unión de a lo sumo dos intervalos por nivel. Sumando sus cotas superiores sin el término negativo se obtiene a lo sumo $C'_D\lambda B_T$ porque $\sum_l (1+l)2^{-l/3}<\infty$. Por tanto en cada intervalo diádico del nivel $l$ recorrido por el camino, el desplazamiento centrado tiene módulo a lo sumo $C_D\lambda 2^{-l/3}R_T$, usando la penalización y $B_s=B_T2^{-l/3}$. En los intervalos más finos la monotonía espacial acota también la oscilación interna por el desplazamiento de las puntas más dos veces su duración. La descomposición de un intervalo arbitrario en diádicos, dejando a lo sumo dos fragmentos del nivel más fino, demuestra (ModuloCamino). Para $T$ acotado se agranda la constante si los extremos están en las dos ventanas. Con sólo la restricción inicial se puede usar la cola de Poisson de la primera llegada a desplazamientos $\gg T$ desde el origen inicial más avanzado, por lo que se mantiene el enunciado de probabilidad.

### 6. Separar varios aspirantes

Este paso adapta el uso de intervalos separados de [eje, 78, §§2–3](../../eje/avances/78_separacion_de_salidas.md), 13 de diciembre de 2026. En lugar de emplear una referencia browniana y una comparación de las leyes de máximos se usa la sustitución de §3, exclusivamente dentro de cada región. La estimación incluye a los casi óptimos del premio con precios a ambos extremos. Las dos puntas de la trayectoria se pueden imponer fijas si se desea observarla en un corte interior.

Fijamos un entero $k\ge2$, un tiempo relativo $a\in[0,1]$, $h\ge0$, $\theta=(1+h)/B_T$, $0<r<r_0$, y pedimos $r^4 T\ge C_1(1+h)^3$ para una constante suficientemente grande. Sea $E_k$ el suceso de que haya $k$ caminos con acceso, de premio con precios al menos $M-h$, que en el corte $aT$ estén a distancias dos a dos $\ge r R_T$. Entonces para cada $q>0$,
$$
 \mathbb P(E_k)\le C_{K,D,k,q} r^q+
      C_{K,D,k}\, r^{-11k/10}
           \left(C_{K,D}\theta^{1/2}r^{-3/2}\right)^{k-1} .
 \tag{Varios}
$$

**Localización.** Normalizamos de nuevo el mejor precio a cero. Con $\lambda=r^{-1/10}$, (Pu) en esa pareja y (ModuloCamino) con $2\lambda$ aseguran, fuera de una probabilidad $O_q(r^q)$, que los candidatos quedan en un compacto transversal de radio $C_D\lambda$ y su coordenada varía en menos de $r/100$ durante la losa de duración $t=r^4T$ a un lado del corte. Elegimos el lado de mayor longitud disponible. Se usa $r^{-1/10}r^{4/3}=o(r)$ y $\theta\le C_1^{-1/3}r^{4/3}$. Partimos el compacto en intervalos de ancho $r/50$, en número $O_D(r^{-11/10})$. Alrededor de cada uno consideramos la franja espacio-temporal de la losa de radio transversal $r/5$ respecto de su centro. Para los $k$ intervalos de $E_k$ las franjas son disjuntas. Cada camino en consideración está en el tercio central de su franja durante toda la losa.

Dividimos ésta a su vez en $m=\lfloor t/[s_2(1+h)^3]\rfloor$ sublosas de duración $s=t/m$, con $s_2$ fijo suficientemente grande, $B_s>3h$, y $C_1\ge2s_2$. Utilizamos de nuevo la malla de ancho $R_s$ respecto de la recta global. Todo candidato tiene premio centrado **sin precios en la losa de duración $t$** al menos $-m B_s$, salvo error rápido en $r$, en el régimen en que el lado derecho de (Varios) es pequeño. Precisamos esto y (Itinerario) sin condicionar en la selección.


Es suficiente considerar $\theta\le r^3$, disminuyendo $r_0$ si hace falta, pues en el otro caso basta la cota trivial. Entonces $m\ge c r^{-5}$ y $m B_s/B_T=m^{2/3}r^{4/3}\ge c r^{-2}$. En la prueba del §5 el premio de cualquier prefijo o sufijo del camino se mayora por $C_D\lambda B_T$ sumando los tramos diádicos completos sin las penalizaciones. Para cubrir también los fragmentos de la última malla se usa que, en cada intervalo final de duración entre $s_0$ y $2s_0$, cualquier segmento en el rango de posiciones del tubo global cobra y avanza a lo sumo $C_D(\lambda+\log(2+T))$ salvo probabilidad $C_D e^{-d\lambda}$. Basta extender verticalmente el segmento dentro de esa celda temporal y usar la cuenta de palabras hacia atrás desde todas las posibles filas terminales. Para una palabra con $j$ decisiones de predecesor la probabilidad de cobrarla en tiempo $2s_0$ es $\mathbb P(\operatorname{Pois}(2s_0)\ge j)$, y hay $2^j$ palabras. El número de sitios y de intervalos es polinómico en $T,\lambda$. Como $\log(2+T)\le C B_T$, se obtiene el mayorante. Restar el prefijo y sufijo al premio del candidato demuestra la cota de la losa.

En (Itinerario) sobre las $m$ sublosas se permite el rango de índices iniciales $|a_0|\le C_D \lambda R_T/R_s+2$. La unión cuesta un factor polinómico en $r^{-1},m$, absorbido por $e^{-\lambda_0m}$. Por tanto todos los candidatos tienen al menos $m/2$ pasos (Moderado). Sólo se necesita que su premio efectivo en cada uno de esos pasos sea $\le J B_s$ y sus celdas estén a distancia de índices $\le J$. Ambas propiedades se pueden leer en el propio camino dentro de la franja.

**Estimación condicional.** Para una lista prefijada de $k$ intervalos separados, revelamos todo excepto los relojes interiores de sus franjas en la losa. Definimos el máximo de cada franja permitiendo todos los caminos que en la losa se mantienen dentro de ella, sin restricciones adicionales antes o después. Estos máximos son independientes condicionalmente en lo revelado. Se puede exigir permanencia en el intervalo en ambos lados de cada salto, con las fronteras incluidas, pues las franjas están separadas. Se revela también la primera franja. Denotamos por $z$ su máximo, que debe ser finito para el evento buscado.

En cada una de las otras franjas es necesario que su máximo sea $\le z+h$ y que haya una trayectoria confinada al tercio central durante la losa, de valor total $\ge z-h$, con al menos $m/2$ pasos de las características indicadas. Es una prueba sólo de esa franja, dados los datos exteriores y $z$. No se condiciona en los éxitos de localización. En el suceso de la prueba se elige tal trayectoria antes de los cambios. Aplicamos §3 sólo a las cajas de la franja que tocan su tercio central por la celda de entrada, ampliando el rango de celdas en dos por los redondeos. Las cajas están íntegramente dentro de la franja porque $R_s/R_T=r^{8/3}m^{-2/3}=o(r)$. En total son a lo sumo $C m (1+r R_T/R_s)\le C m^{5/3}r^{-5/3}$. Con $\tau=1/m$ el producto de densidades da distancia en variación a lo sumo
$$
 C m^{-1/6}r^{-5/6}\le C\theta^{1/2} r^{-3/2}.
$$
Si la suma de los costos cuadráticos excede uno, la misma desigualdad se entiende aumentando $C$ y usando la cota trivial. Con probabilidad condicional al menos $p_0$ la trayectoria elegida mejora por $B_s>2h$, lo cual lleva el máximo de la franja de $\le z+h$ a $>z+h$. El máximo es siempre no decreciente. Así la probabilidad de la prueba está acotada por la distancia de variación dividida por $p_0$, uniformemente en lo revelado. Multiplicamos las $k-1$ cotas condicionales y unimos sobre las listas. Junto con los fallos ya estimados esto prueba (Varios).


### 7. Consecuencias para ganadores y contactos

1. A tiempo prescrito se puede tomar $k=2$, $r=\theta^{1/8}$ cuando $\theta$ es pequeña, con probabilidad de fallo $O(\theta^{3/80})$. En toda la duración se compara con una malla temporal de paso $r^4$ en coordenadas reescaladas y se usa (ModuloCamino) como en §6 para transferir separaciones a mitad de umbral. Ahora basta por ejemplo $r=\theta^{1/16}$, con probabilidad de fallo $O(\theta^{3/160})$. En ambos casos $r^4 T/(1+h)^3$ tiende a infinito. Las elecciones de constantes se modifican si se compara con $r/2$. Así todos los casi óptimos de tolerancia $o(B_T)$ coinciden entre sí a escala transversal macroscópica, en probabilidad, con precios deterministas arbitrarios en las dos ventanas.
2. Para $0<\alpha<5/26$, $r=\theta^\alpha$ y $p$ prefijado, se puede tomar $k=k(\alpha,p)$ de modo que aun sumando la malla temporal el fallo cueste $O(\theta^p)$. En efecto el exponente de $\theta$ crece con $k$ a razón $1/2-(13/5)\alpha>0$. Se toma $q$ grande para el primer término. En particular a cada corte bastan $k$ intervalos de largo $2rR_T$ para cubrir todas las posiciones, con la probabilidad indicada.
3. En toda losa límite, para un precio determinista semicontinuo superior, acotado superiormente y finito en algún punto de un compacto de pares, el par que maximiza el premio con ese precio es casi seguramente único. Para ver esto se toma una lista numerable de puntos de la gráfica cuyos supremos sobre abiertos recuperan los del precio. Se obtiene por una lista densa en el hipógrafo finito y levantando cada precio a su valor real sobre la misma abscisa. En una lista finita se aproxima en la malla, conservando sus precios en unidades de $B_T$. El suceso de dos candidatos a distancia estrictamente mayor que $\epsilon$ en una de las puntas y déficit estrictamente menor que $\delta$ respecto del máximo de esa lista es abierto en los premios, para puntos prefijados. Por Portmanteau y la primera cota, a $\delta$ suficientemente chico según $\epsilon$, su probabilidad en el límite es $\le C\delta^{3/80}$, independiente de la lista. Si hubiera dos máximos separados por más de $\epsilon$, para toda $\delta>0$ el suceso se daría eventualmente en las listas crecientes. Se concluye por Fatou y $\delta\downarrow0$. Se permite precio aleatorio independiente condicionando en él con la medibilidad usual del hipógrafo.
4. Por composición, (Celda) de [presión](#capitulo-5) y losas independientes, para un par fijo de puntas y un corte determinista interior en todo campo límite, el punto de corte óptimo es único casi seguramente. Al fijar la segunda losa se usa su premio al destino como precio sobre los extremos de la primera en cada compacto, reescalando la duración fija de ésta. Los pesos parabólicos permiten unión numerable de los compactos. Se aplica simultáneamente en cortes racionales para ese par. Análogamente para la entrada $X$ de (Evol) y destino fijo hay un solo origen óptimo. Estas pruebas no implican unicidad simultánea para todas las parejas aleatorias de un mismo campo.


### 8. El exponente extremo

Se puede tomar $\gamma=1/2$ en (Intervalo). Volvemos al §4, con las mismas $m,s$, suponiendo $m$ grande y los precios normalizados. El costo del fallo de (Itinerario) o $M<-m B_s$ se descuenta una vez. Elegimos un ganador medible antes de las clases. Por (ModuloCamino) existen $a_0,d_0>0$ tales que
$$
 \mathbb P\left\{\begin{aligned}
 &\text{algún camino desde la ventana sale de }|x-cu|\le A R_T\\
 &\text{y tiene premio centrado sin precios }\ge -a_0 A B_T
 \end{aligned}\right\}
       \le C e^{-d_0 A}
$$
para $A$ suficientemente grande. Basta tomar $\lambda=a_0 A$ en §5. Por (Pu) en la pareja de mejor precio, $\mathbb P(M\le -a_0 A B_T)\le C_q A^{-q}$ para todo $q$ fijo y $A\le 2m^{1/3}$, incluyendo el fallo exponencial de acceso.

En el tubo central de radio $A_0 R_T$ con $A_0$ fijo grande se hace el acoplamiento de §3 con $\tau=1/m$, sin el factor $m^\epsilon$. El argumento de §4 acota por $C m^{-1/6}$ la probabilidad del intervalo pedido en el suceso de que el ganador elegido se quede ahí y se verifiquen los éxitos comunes. Para los demás ganadores separamos coronas según el máximo transversal en unidades de $R_T$, con rangos $(A,2A]$, $A=A_0 2^l\le m^{1/3}$. Lo que queda cuesta $O_q(m^{-q})$ por las dos estimaciones anteriores en $A=m^{1/3}$.

Para cada corona aplicamos el acoplamiento en radio $2A R_T$. La densidad promediada sobre las clases satisface $\|Z_A-1\|_2^2\le \exp(C A m^{-1/3})-1\le C' A m^{-1/3}$. Se conserva una visita a distancia $>A R_T$ excluyendo de las mejoras el paso que contiene un instante de esa visita y los pasos vecinos necesarios si cae en una frontera. Quedan al menos $m/4$ pasos moderados para $m$ grande. Por tanto con probabilidad condicional positiva uniforme se gana más de $h$ conservando una trayectoria que sale del tubo de radio $A R_T$. Las adiciones en otras cajas no invalidan el resto de esa trayectoria.

Sea $w=z+h$. Si $w\ge-a_0 A B_T$, tomamos el evento creciente $F$ de que alguna trayectoria salga de ese tubo y tenga valor con precios $>w$. Si $w<-a_0 A B_T$, tomamos el evento decreciente $F=\{M\le w\}$. En ambos casos, en el evento estudiado de la corona y del intervalo $[z,w]$, el éxito del acoplamiento cambia el indicador. En el resto nunca puede cambiar en sentido contrario. La diferencia de probabilidades en módulo es a lo sumo
$$
        \|Z_A-1\|_2\sqrt{\mathbb P(F)}
                       \le C_q m^{-1/6} A^{1/2-q}.
$$
La suma diádica y la elección de $m$ de §4 demuestran el refuerzo.

<a id="capitulo-7"></a>

## 7 · Celdas cercanas al máximo en la escala difusiva exacta

[Nota original](celdas.md) · [Índice](#índice-de-la-demostración)

**Objetivo intermedio.** Usamos el equilibrio ordinario de OSBD en la recta a tiempo fijo y $\rho$ en un compacto interior $K$ de (CU). Para una lista finita no vacía de sitios con precios reales $b_x$, ponemos
$$
 Z_x(t)=h_x(t)+\rho x,\quad W_x=Z_x(0)+b_x,\qquad M=\max_x W_x.
$$
Partimos la recta en celdas enteras $I_i=[a+id,a+(i+1)d)$, de longitud $d\ge1$ entera y fase entera $a$ cualquiera. Sea $C_i(u)$ el evento de que la celda contenga un punto de la lista con $W_x\ge M-u\sqrt d$. Entonces, uniformemente en todos los datos deterministas,
$$
              \mathbb E\sum_i\mathbf1_{C_i(u)}\le C_K(1+u)^2,\qquad u\ge0.
 \tag{Celdas}
$$
Los precios y la lista pueden tomarse independientes del perfil, condicionando en ellos. Para ello basta integrar la estimación para datos deterministas respecto de su ley, sin condicionar la historia original de los relojes. Se trata de la tolerancia $\sqrt d$ para celdas de longitud $d$, en la malla original. Interesa la uniformidad incluso cuando el diámetro de la lista crece sin límite en comparación con $d$.

La pregunta está emparentada con [eje, 77](../../eje/avances/77_cuenta_de_salidas.md), 13 de diciembre de 2026, sobre salidas de un prefijo y con [competencia uniforme](../competencia_uniforme.md) sobre corrientes. Aquí la entrada a un corte anterior es estacionaria. Esto permite reintroducir exactamente el mismo problema con la lista trasladada. La mejora de un candidato a escala $\sqrt d$ se realiza con [Derecha](#capitulo-5), sin una aproximación browniana. Usaremos [anticoncentración](#capitulo-6) §§1–3 para el acoplamiento en una caja y la cota de puentes. Se mantienen las convenciones $B_t=t^{1/3}$, $R_t=t^{2/3}$.

### 1. Dos cantidades auxiliares

Fijamos un cardinal máximo $N$ que finalmente se quitará. Basta $d\ge d_0(K)$, pues una celda más grande se divide cubriendo con una cantidad acotada de las menores si $d<d_0$. Para el borde izquierdo $x_i=a+id$ de cada celda definimos
$$
 O_i=\sup_{y\in\mathbb Z}
     \frac{|Z_y(0)-Z_{x_i}(0)|}{\sqrt d\,(1+|y-x_i|/d)^{3/4}} .
$$
Sus momentos de todo orden están uniformemente acotados por (EspP) y la cota maximal por coronas diádicas. Esto se refiere a una celda determinista. Usamos los supremos sobre los datos anteriores, $d\ge d_0$, y listas de cardinal a lo sumo $N$,
$$
 A=\sup\mathbb E\sum_i\mathbf1_{C_i(1)},\qquad
 D=\sup_{u\ge0,\,\mathrm{datos}}
          (1+u)^{-2}\mathbb E\sum_i \mathbf1_{C_i(u)}O_i^{32}.
$$
Son finitos a $N$ fijo. Al reagrupar las celdas en grupos de $\lceil(1+u)^2\rceil$, la nueva tolerancia a parámetro uno domina $u\sqrt d$. Luego
$$
           \mathbb E\sum_i\mathbf1_{C_i(u)}\le 2(1+u)^2 A.
 \tag{Reagrupar}
$$


### 2. Cargar una rareza reciente

Para $t=\tau d^{3/2}$, $\tau\ge1$, escribimos $\mathcal F_{-t}$ para la sigma álgebra de los gradientes y los relojes del pasado hasta $-t$. En cada comparación se toma $h_0(-t)=0$ y se propaga la misma entrada en las versiones consideradas. Los sucesos de candidatos son invariantes por constantes, así que el ancla puede renovarse en cada corte sin cambiar la torre. Se permiten pruebas $E_i$ distintas por celda, con variables auxiliares y probabilidad condicional a lo sumo $\delta\le1$ dadas $\mathcal F_{-t}$. A tiempos anteriores se mantiene esa cota por la torre. Afirmamos
$$
 \sum_i\mathbb P(C_i(u),E_i)
      \le C_K(1+u)^2\tau^4\delta^{1/4}(A+D).
 \tag{Reciente}
$$

Sea $m=\lfloor ct\rfloor$. Trasladamos los sitios, las celdas y los precios en $-m$ al tiempo $-t$. Denotamos por $M^-,C_i^-(\cdot),O_i^-$ los datos correspondientes. Para la parte superior de cada celda existe $V_i\ge0$ de todos los momentos acotados dados $\mathcal F_{-t}$ tal que para todo $x\in I_i$ y todo origen $y$,
$$
 H_{-t,0}(y,x)+\rho(x-y)-tv
 \le\sqrt d\,[C_K\tau+V_i-|x-y-ct|/d] .
 \tag{MaxCelda}
$$
En efecto se usan las dos pendientes $\rho\pm d^{-1/2}$ y (CU). En cada una, para el máximo centrado de entrada libre sobre los destinos de la celda se prolonga el ganador hasta una fila fija tras duración adicional $d^{3/2}$ con desplazamiento característico a esa pendiente salvo $O(d)$. Por (Pu) y (ParPu) la pérdida es $O(\sqrt d)$ con probabilidad condicional al menos $1/2$. Por (Sand) y (PresionFinal) en duración $t+d^{3/2}$ a parámetro $d^{-1/2}$ la cola a altura $(C_K\tau+z)\sqrt d$ es $\le C_K e^{-z}$ para $z\ge0$, tomando $C_K$ grande. Todo el cálculo es en relojes independientes del pasado.

Por la definición de $O_i^-$ y $\sup_{b\ge0}[a(1+b)^{3/4}-b]\le C(1+a^4)$, (MaxCelda) da
$$
 Z_x(0)-tv-Z_{x-m}(-t)
       \le\sqrt d\, [C_K\tau+V_i+C(O_i^-)^4]\qquad(x\in I_i).
 \tag{Arriba}
$$
Se comparan $y$ y $x-m$ con $x_i-m$ y se usa $|y-(x_i-m)|\le |x-y-ct|+d+1$.

Para el minorante del máximo elegimos un ganador de $M^-$ con el pasado y lo conectamos al sitio correspondiente en la lista actual, a desplazamiento $m$. Sea $G(t)$ el acceso de ese puente. Su fallo tiene probabilidad condicional $\le C e^{-kt}$, y en el éxito
$$
                 M-tv\ge M^--\sqrt d\,\tau^{1/3}V_*,
$$
con $V_*\ge0$ de momentos uniformes dados $\mathcal F_{-t}$, por (Pu) y (ParPu), definiendo $V_*=0$ en el fallo. Así, en $G(t)$,
$$
            C_i(u)\ \Longrightarrow\ C_i^-(u+Q_i),\qquad
 Q_i=C_K[\tau+V_i+\tau^{1/3}V_*+(O_i^-)^4].
$$
Podemos tomar $Q_i\ge1$. Si $E$ tiene probabilidad condicional a lo sumo $\delta'$ en ese mismo corte, entonces
$$
 \mathbb P(E,\ Q_i\ge b\mid\mathcal F_{-t})
       \le C_K(\delta')^{1/2}\tau^4 b^{-4}(1+(O_i^-)^{16})
       \quad(b\ge1)
$$
por Cauchy–Schwarz y el momento octavo. Se particiona $Q_i$ en $[b,2b)$ con $b$ diádico, se usa $C_i^-(u+2b)$ ya medible en el corte, y se suma sobre celdas con (Reagrupar) y la definición de $D$. La serie $\sum_b b^{-4}(1+u+2b)^2$ sobre diádicos cuesta $O((1+u)^2)$.

Para incluir fallos de acceso se usan los cortes $t_l=2^l t$, con sus listas trasladadas respectivas. Casi seguramente alguno tiene éxito. En el primero se usa $\delta'=\delta$. Si el primero exitoso es $l\ge1$, usamos como prueba $E_i\cap G(t_{l-1})^c$, de probabilidad condicional en $-t_l$ a lo sumo $\min(\delta,Ce^{-kt_{l-1}})$ por la torre. Su raíz se mayora por $C\delta^{1/4}e^{-kt_{l-1}/4}$. Esto permite sumar $(2^l\tau)^4$ y prueba (Reciente).

La misma prueba en el primer corte, restringida a $G(t)$, permite exigir además $O_i^->b_0$ con $b_0\ge1$, a costo
$$
 \sum_i\mathbb P(C_i(u),G(t),O_i^->b_0)
 \le C_K b_0^{-16}(1+u)^2\tau^4 D.
 \tag{Entrada}
$$
En efecto $(1+w^{16})\mathbf1_{w>b_0}\le2 b_0^{-16} w^{32}$. Es importante mantener aquí la restricción $G(t)$.


### 3. Pruebas que sólo usan una duración determinada de relojes

Damos dos hechos en la ley ordinaria. Sus excepciones se cubren por sucesos de relojes recientes para poder aplicar (Reciente). Por $v$ y $c$ se entienden $v(\rho)$ y $v'(\rho)$.

**Localización hacia atrás.** Fijemos un destino determinista $b$ en tiempo cero. Para tiempos
$t_j=2^j t_0$ y radios $a_j=2^{3j/4}a_0$, supongamos $t_0$ grande, $a_0/t_0$ suficientemente pequeño en función de $K$ y $a_0/R_{t_0}$ grande. Si un óptimo de equilibrio hacia $b$ no está en $b-ct_0\pm a_0$ a tiempo $-t_0$, salvo un conjunto nulo se da alguna de las siguientes pruebas, indexadas por $j\ge0$. La prueba $j$ sólo utiliza los relojes de $[-t_{j+1},0]$ y tiene probabilidad
$$
                  \le C_{K,q}(2^{j/12}a_0/R_{t_0})^{-q}
                      \qquad(q>0).
 \tag{HaciaAtras}
$$
En efecto por (OriM) a potencia tres, unión y Borel–Cantelli, todos los orígenes están en sus franjas eventualmente, para un destino fijo. Si se usa (OriM) para los extremos de la lista de maximizadores basta acotar ambos extremos. Los óptimos hacia $b$ se pueden prolongar hacia atrás a cada horizonte por prefijos óptimos desde el equilibrio. Por tanto alguna vez se pasa de estar dentro a tiempo $-t_{j+1}$ a estar fuera a tiempo $-t_j$, avanzando hacia el destino. Para excluir esto basta probar los puentes al destino desde las dos posiciones extremas de la franja anterior. Se utiliza acceso y la permanencia de todos sus óptimos a distancia menor que $\epsilon a_j$ de su propia interpolación. Por ordenamiento de caminos la restricción en el corte intermedio se extiende a todos los orígenes intermedios y todos sus óptimos, pues de salirse alguno se podría empujar un óptimo extremo hasta esa misma posición o más allá. En el punto medio el desplazamiento transversal de la recta es a lo sumo $a_{j+1}/2+1$, que deja el margen para $\epsilon$ fijo pequeño. A las direcciones exactas se aplica (Tubo) de [anticoncentración](#capitulo-6) §1 dentro de la ampliación. Esto da (HaciaAtras), ya que $a_j/R_{t_j}=2^{j/12}a_0/R_{t_0}$.

**Oscilación.** Para cada intervalo determinista de longitud $L\ge d_0$ y $z$ grande, la excepción a
$$
         \operatorname{osc}_{[b,b+L]} Z(0)\le z\sqrt L
$$
se cubre por pruebas que sólo usan las últimas $2^{j+1}z L^{3/2}$ unidades de relojes y tienen probabilidades $\le C_{K,q} z^{-q}2^{-jq}$ para todo $q$ y $j\ge0$. Para ello se usa (HaciaAtras) para los dos extremos con
$$
              t_0=z L^{3/2},\qquad a_0=z^{5/6}L .
$$
Los cocientes son $a_0/t_0=z^{-1/6}/\sqrt L$ y $a_0/R_{t_0}=z^{1/6}$. Por el mismo ordenamiento, para todos los destinos del intervalo bastan los orígenes a distancia $\le 2a_0$ de $b-ct_0$. Pedimos además que todos los puentes entre estos orígenes y destinos tengan acceso y premio centrado de módulo menor que $z\sqrt L/3$. Esta prueba adicional entra en el término $j=0$. En efecto se cubre el rango de orígenes por $O(1+z^{1/6})$ bloques de ancho $R_{t_0}$. Para cada bloque se centra a la dirección exacta entre los centros. En ella, en ventanas de radio $2R_{t_0}$, el máximo del módulo del error en unidades de $B_{t_0}$ tiene momentos de todo orden con $H^+$. Se usa [G] (Todos) para el déficit y (CeldaUna) para la parte positiva en acceso. En (Todos) basta la prueba por árboles de [G] con (PresionFinal), margen de velocidad fijo y (Pu) en todas las duraciones desde un múltiplo de $\sqrt{t_0}$ hasta $t_0$. El fallo de acceso en la ventana cuesta un polinomio por $e^{-k t_0}$. Al regresar a la tangente de $\rho$, el costo es $O_K(a_0^2/t_0)=O_K(z^{2/3}\sqrt L)$, y $B_{t_0}=z^{1/3}\sqrt L$. Aumentando el orden de los momentos se obtiene la probabilidad requerida. Con esos controles, los máximos que dan $Z_x(0)$ usan una lista común de valores iniciales y premios centrados de módulo $\le z\sqrt L/3$, lo que da la oscilación.

**Última losa de un óptimo.** Para $t=d^{3/2}$, un destino fijo $b$ y $H$ grande, la excepción a que todos los óptimos de equilibrio permanezcan en $b-cu\pm Hd$ a tiempos $-u$, $0\le u\le t$, se cubre por pruebas que usan las últimas $2^{j+1}H^{5/4}d^{3/2}$ unidades de relojes, con probabilidades $\le C_{K,q} H^{-q}2^{-jq}$. Se usa (HaciaAtras) con $t_0=H^{5/4}d^{3/2}$ y $a_0=Hd/4$. Se agrega para $j=0$ el fallo de los dos puentes extremos hasta cero en (Tubo) con tolerancia $Hd/3$ respecto de sus propias rectas. Los cocientes relevantes son $a_0/t_0=H^{-1/4}/(4\sqrt d)$ y $a_0/R_{t_0}=H^{1/6}/4$. La prueba vale para toda la duración menor indicada, sin discretizar los tiempos de cruce.


### 4. Los momentos con el peso de un candidato

En cada corona de distancias a $x_i$ comparables a $2^l d$, $l\ge0$, el suceso $O_i>w$ por un punto en esa corona obliga a una oscilación del §3 con $L=2^{l+1}d$ y $z=k w 2^{l/4}$ para una constante $k>0$. Se incluye el centro en la primera corona. Al aplicar (Reciente) a cada prueba del recubrimiento, $\tau\le C2^j z\,2^{3l/2}$ y la probabilidad decrece más rápido que cualquier potencia de $2^j z$. Por suma geométrica para todo $p$ fijo y $w$ grande,
$$
 \sum_i\mathbb P(C_i(u),O_i>w)
          \le C_{K,p}(1+u)^2 w^{-p}(A+D).
$$
Por integración desde un umbral fijo grande, tomando por ejemplo $p=40$, se paga a lo sumo $(1+u)^2(A+D)/2$ en la cola del momento de orden $32$. Hasta ese umbral se usa (Reagrupar). Al tomar el supremo se concluye
$$
                               D\le C_K A .
 \tag{OscElegida}
$$
Ahora (Reciente) y (Entrada) se pueden escribir con sólo $A$ a la derecha.

### 5. Mejorar una celda y no favorecer a sus rivales lejanos

Usamos $t=d^{3/2}$ y las notaciones de §2. Se puede elegir $J$ grande y después $d_0$ suficientemente grande de modo que salvo un costo sumado a lo sumo $A/4$, en las celdas de $C_i(1)$ se tenga
$$
             Z_x(0)-tv-Z_{x-m}(-t)\le J\sqrt d
                              \qquad(x\in I_i).
 \tag{SinExceso}
$$
En efecto (Reciente) descuenta el fallo de $G(t)$ con factor $C_K e^{-k' d_0^{3/2}}$ y $V_i$ grande con factor arbitrariamente pequeño. En el éxito de $G(t)$ se aplica (Entrada) para $O_i^-$ grande y luego (Arriba). Las constantes hasta aquí son uniformes en $d_0$ sobre un umbral fijo, aunque los supremos $A,D$ se definan con el mismo $d_0$. Se puede aumentar ese umbral y volver a aplicar las estimaciones.

En un experimento por celda $i$, cambiamos sólo los relojes de una caja de radio $D_0 d$ en torno a la recta de velocidad $c$ hacia $x_i$ en la última losa. Usamos la ley condicionada en que para todo $x\in I_i$ haya un puente dentro de la caja desde $x-m$ con ganancia centrada al menos $(J+3)\sqrt d$. Por [anticoncentración](#capitulo-6) §2 el evento tiene probabilidad $\ge p>0$ para $D_0$ fijo grande según $J$ y $d_0$ suficientemente grande. Usamos el acoplamiento creciente de su §3, con aleatoriedad auxiliar independiente del pasado, y escribimos prima para el ambiente resultante. En el éxito de (SinExceso),
$$
                      Z'_x(0)\ge Z_x(0)+3\sqrt d
                                      \qquad(x\in I_i).
$$

Tomemos $H$ grande respecto de $D_0$. Exigimos que en el ambiente nuevo los óptimos hacia los dos sitios $x_i\pm\lceil 3Hd\rceil$ permanezcan en sus respectivos tubos de radio $Hd$ en la última losa. El costo sumado del fallo junto con $C_i(1)$ es a lo sumo $C_{K,p,q}H^{-q}A$ para todo $q$ fijo. En efecto usamos la última parte de §3 para cada uno de los dos destinos. Las pruebas de relojes recientes se leen en el ambiente nuevo. En el original, cada una de ellas junto con la aleatoriedad auxiliar sólo usa la duración indicada, que incluye toda la caja. Su probabilidad condicional dado el pasado anterior a esa duración es a lo sumo $1/p$ veces la ordinaria. Los nulos siguen siendo nulos por absoluta continuidad. Aplicamos (Reciente) y sumamos en $j$ aumentando el orden. No se estima la probabilidad condicional después de elegir un candidato.

En el éxito, todas las alturas finales a distancia mayor que $\lceil3Hd\rceil$ de $x_i$ quedan iguales en los dos ambientes. En efecto para cada destino exterior se puede elegir un óptimo del ambiente nuevo que quede por el lado exterior del óptimo al sitio de control de ese lado. Se aplica ordenamiento de caminos con la misma entrada en $-t$, usando el mínimo y el máximo de los dos óptimos. El óptimo exterior así obtenido evita todas las adiciones, por lo que ya era viable en el ambiente original con el mismo premio. La desigualdad opuesta se debe a la monotonía.

Por tanto si $C_i(1)$ y los dos éxitos se cumplen, en el ambiente nuevo todo ganador de la lista está a distancia a lo sumo $\lceil3Hd\rceil$ de $x_i$. La probabilidad de esta conclusión para cada $i$ es a lo sumo $1/p$ veces la ordinaria, por la densidad del ambiente nuevo. En la misma realización ordinaria fijamos un único ganador de toda la lista, con una regla determinista de desempate. Está en a lo sumo $6H+5$ de esos intervalos ampliados. Escogiendo $H$ para pagar a lo sumo $A/4$ en los últimos fallos, obtenemos
$$
        \mathbb E\sum_i\mathbf1_{C_i(1)}\le A/2+(6H+5)/p .
$$
Al tomar el supremo queda una constante independiente de $N$. Se quita el corte de cardinalidad, se aplica (Reagrupar) y se incluyen $d<d_0$ por cobertura. Esto prueba (Celdas).


### 6. Diámetro en una lista arbitraria

Escribimos $\mathcal G_h=\{x:W_x\ge M-h\}$. Para $0<\gamma<1/2$ y $R\ge1$,
$$
 \boxed{\displaystyle
 \mathbb P\{\operatorname{diam}\mathcal G_h\ge R\}
       \le C_{K,\gamma}\left(\frac{1+h}{\sqrt R}\right)^\gamma .}
 \tag{Diametro}
$$
Primero observamos que se puede sustituir el orden $32$ de $D$ por cualquier orden fijo $p\ge32$. En (Reciente) se conserva la potencia $16$ del momento requerido en el pasado, en (Entrada) se obtiene $b_0^{16-p}$ y en §4 se integra usando cualquier exponente mayor que $p$. La prueba de (OscElegida) vale a cada uno de esos órdenes. Aquí (Celdas) ya se probó con $32$.

Sea $\zeta=(1+h)/\sqrt R$, suficientemente pequeña. Tomamos $\epsilon>0$ pequeña, a lo sumo $1/10$, $d=\lfloor R\zeta^\epsilon\rfloor$, $t=d^{3/2}$ y $H=\zeta^{-\epsilon/4}$. Así $d\to\infty$, $h\le\sqrt d$ y $Hd=o(R)$ al bajar $\zeta$. En este apartado un error rápido cuesta $\le C_{K,\epsilon,q}\zeta^q$ por cada $q$ fijo. Todos los errores siguientes se descuentan **sumando sobre las celdas de $C_i(1)$**, no multiplicando por la longitud de la lista.

* Por §2 y §4 podemos exigir $G(t)$ y $Q_i\le C H$. Se usan (Reciente) para el acceso y las colas de $V_i,V_*$ y (Entrada) de orden grande para $(O_i^-)^4$. Las celdas en cuestión pertenecen así al conjunto
$$
                \mathcal I=\{i:C_i^-(1+CH)\},\qquad
                \mathbb E|\mathcal I|\le C_K H^2 ,
$$
determinado por el pasado al inicio de la losa.
* Por §3 y (Reciente), como al final de §5 pero sin cambios de ley, los óptimos hacia la celda $I_i$ se pueden elegir en el tubo de radio $2Hd$ centrado en la característica de $x_i$. Basta solicitar la confinación a radio $Hd$ en los dos sitios extremos y ordenar los caminos. También se pueden elegir óptimos hacia **todos** los destinos a distancia $\ge R/2$ de $x_i$ que eviten el tubo de radio $5Hd$. Para ello basta pedir la confinación a radio $Hd$ hacia los sitios $x_i\pm\lceil 8Hd\rceil$ y elegir los óptimos exteriores por orden. Ambos controles tienen fallo rápido tras la suma.

Fijamos $i$ y el pasado. En la losa definimos el máximo local para la lista en $I_i$ computando desde todas las alturas iniciales, con trayectorias confinadas al tubo de radio $5Hd$. Definimos el máximo exterior para los sitios de la lista a distancia $\ge R/2$, con trayectorias que evitan el mismo tubo. Se usan las mismas alturas absolutas para ambos, con ancla cero en la fila cero al inicio de la losa, sin volver a anclar en el tiempo final. El máximo exterior se determina sin los relojes del tubo. Si el diámetro es $\ge R$, para una celda con uno de los dos candidatos extremos, fuera de los fallos anteriores, los máximos son finitos y a distancia a lo sumo $h$. Además hay un ganador local realizable en el tubo de radio $2Hd$. Se trata aquí del ganador de toda la celda, cuya altura es al menos la del candidato de la celda.

Sea $z$ el máximo exterior, fijado con el pasado y el exterior. Para la comparación basta considerar $z$ finito. Usamos el argumento de [anticoncentración](#capitulo-6) §§2–4 dentro del tubo. Dividimos la duración $t$ en
$$
        m_1=\left\lfloor t/[s_2(1+h)^3]\right\rfloor,\qquad
        s=t/m_1,\qquad B_s>3h
$$
con $s_2$ fijo grande. En particular $m_1\asymp \zeta^{-3+3\epsilon/2}$. Salvo error rápido todo óptimo de equilibrio hacia los extremos de $I_i$ o su interior, confinado al tubo de radio $2Hd$, tiene al menos $m_1/2$ pasos con desplazamiento de celdas y premio efectivo acotados como en (Moderado). Para comprobarlo se aplica (Itinerario) uniendo los $O(Hm_1^{2/3})$ índices iniciales. Al condicionar en el exterior se pueden usar las cotas con los premios de celda restringidos al tubo de radio $5Hd$, dominados en ley por los irrestrictos, pues sólo se usan sus incrementos positivos en la unión. Alternativamente se descuentan los fallos de los itinerarios ordinarios **antes** de fijar el exterior, multiplicando la probabilidad fresca por $\mathbb E|\mathcal I|$. Es esta segunda opción la que usaremos.


Para el piso requerido por (Itinerario), en las celdas consideradas se puede pedir $O_i^-\le C H^{1/4}$ por la inclusión $C_i^-(1+CH)$ y la restricción previa sobre $Q_i$, o directamente por (Entrada). Desde el origen $x-\lfloor ct\rfloor$ a cada $x\in I_i$ hay un puente con pérdida centrada $\le H\sqrt d$ salvo error rápido por [G] (Todos), con los parámetros de §3 y acceso. Este último error se descuenta antes de revelar el exterior, usando de nuevo $\mathbb E|\mathcal I|$. Cualquier inicio del tubo de radio $2Hd$ difiere en altura centrada de ese origen en a lo sumo $C H\sqrt d$ por definición de $O_i^-$. Por optimalidad, el tramo ganador tiene premio centrado sin entrada al menos $-C H\sqrt d\ge -m_1 B_s$, pues $m_1 B_s=m_1^{2/3}\sqrt d$. La restricción a $Q_i$ se usa sólo para la inclusión de sucesos, sin condicionar en ella.

Después de fijar el exterior, probamos únicamente que el máximo local es $\le z+h$ y hay en el tubo central un camino de valor con entrada y precios $\ge z-h$, con al menos $m_1/2$ pasos moderados en el sentido de su propio premio. Este evento es del interior. Como en [anticoncentración](#capitulo-6) §6, los acoplamientos de tasa $1/m_1$ para $O(H m_1^{5/3})$ cajas interiores en las clases sorteadas dan una probabilidad condicional a lo sumo $C H^{1/2}m_1^{-1/6}$. La mejora preserva el máximo exterior y lleva el local por encima de $z+h$. Se une sobre las celdas de $\mathcal I$ que se había fijado con el pasado, con costo total
$$
          C_K H^{5/2}m_1^{-1/6}\le C_{K,\epsilon}
                          \zeta^{1/2-7\epsilon/8}.
$$
Se toma $\epsilon$ suficientemente pequeña para (Diametro). Para $\zeta$ separada de cero basta aumentar la constante.

En particular desde una lista arbitraria de precios independientes, los casi óptimos de tolerancia $h$ en el equilibrio están localizados en probabilidad a escala $(1+h)^2$. Esta afirmación no acota la media del diámetro a esa escala.

<a id="capitulo-8"></a>

## 8 · Caminos disjuntos y coalescencia en la escala transversal

[Nota original](coalescencia.md) · [Índice](#índice-de-la-demostración)

Se supone (CU) en un intervalo abierto, con pendiente $\rho$ en un compacto interior $K$, $v=v(\rho)$ y dirección $c=v'(\rho)$. Usamos $B_t=t^{1/3}$, $R_t=t^{2/3}$, y el premio centrado $\mathcal H_t$ de [anticoncentración](#capitulo-6), igual a $-\infty$ sin acceso. Los resultados sobre orígenes de equilibrio usan la ley ordinaria y un desempate consistente.

### 1. Costo de un paso con extremos en celdas estrechas

Existen $\delta,\lambda,\kappa>0$ y $s_0$ uniformes en $K$ tales que para $s\ge s_0$ y cualesquiera dos intervalos $I,J$ de longitud $\le\delta R_s$ de posiciones de entrada y salida
$$
     \mathbb E\exp\left\{\frac\lambda{B_s}
              \max_{i\in I,\,j\in J}\mathcal H_s(i,j)\right\}\le e^{-\kappa}.
 \tag{PasoNegativo}
$$
La posición relativa de los intervalos es arbitraria. El exponencial del máximo vacío vale cero.

En efecto (CeldaUna) permite reducir a desplazamientos $cs+O(R_s)$, usando primero su parámetro fijo y después Jensen para todos los menores. En este régimen, al hacer $s\to\infty$, $\delta\downarrow0$ y extraer, los máximos normalizados con $H^+$ convergen en ley a alguna evaluación $L(0,w)$ de [presión](#capitulo-5) §1. Tienen segundos momentos acotados por [G] (Todos), (CeldaUna) y el error de acceso, y momentos exponenciales positivos uniformes a un parámetro fijo. Basta para el déficit comparar con una pareja fija de los intervalos y usar (Pu). La diferencia entre usar $H^+$ y exigir acceso se anula en probabilidad. Se excluyen los casos vacíos. La uniformidad en compactos para la interpolación es la de [G] §§14.1–14.3.

Cada una de esas evaluaciones tiene media **estrictamente negativa**. En efecto $Y(w)\ge L(0,w)$ y $\mathbb E Y(w)=0$ por (Evol) en la misma nota. La igualdad de medias implicaría $X(1)\le L(0,w)-L(1,w)$ casi seguramente. Esto contradice (OrdenConvexo) y la independencia entre $X$ y la losa. Por compacidad se obtiene una media uniformemente separada de cero por abajo para el máximo normalizado con piso en el premio crudo, en el sentido $\mathbb E[\max \mathcal H_s^+/B_s]\le-d<0$ para $\delta$ pequeño y $s$ grande. Aquí $\mathcal H_s^+$ significa $H^++\rho(j-i)-sv$. Taylor en un parámetro suficientemente pequeño, con resto acotado por los momentos indicados, demuestra (PasoNegativo) también en este régimen.

### 2. Ocurrencia disjunta y orden

Un itinerario de celdas en $m$ losas de igual duración $s$ prescribe una celda a cada corte. Se acepta si la suma sobre las losas de los máximos centrados entre sus dos celdas consecutivas supera o iguala un umbral. No exigimos coincidencia de los dos sitios dentro de la celda en un corte. Para itinerarios prescritos, la probabilidad de que se cumplan con listas de marcas cobradas dos a dos disjuntas es a lo sumo el producto de sus probabilidades de aceptación.

Damos el argumento de ocurrencia disjunta para esta aplicación. Sólo se necesita un número finito de filas, por la orientación espacial entre las celdas. En cada losa discretizamos en intervalos temporales, usando los indicadores Bernoulli independientes de presencia de marcas por fila con parámetros $\le1/2$. Se coloca una marca representativa por indicador positivo, con posiciones prefijadas distintas. Con probabilidad tendiendo a uno no hay dos marcas en el mismo intervalo temporal de todas las filas consideradas juntas. En ese caso el orden total es el original. Se admiten como certificados las palabras de marcas con los sitios extremos especificados, pues añadir marcas nunca reduce el premio. La exigencia usa sucesos crecientes en los bits.

Para dos sucesos crecientes $A,B$ de una familia finita de bits, $A\mathbin\Box B$ significa que existen conjuntos disjuntos de unos que garantizan cada suceso. En la última coordenada, de parámetro $p$, las secciones son $A_0\subset A_1$, $B_0\subset B_1$. La sección cero de la ocurrencia disjunta es $A_0\Box B_0$. La sección uno está contenida en la unión de $A_1\Box B_0$ y $A_0\Box B_1$, cuya intersección contiene $A_0\Box B_0$. Por ello la probabilidad se mayora por
$$
 (1-2p)\mathbb P(A_0\Box B_0)+p\mathbb P(A_1\Box B_0)+p\mathbb P(A_0\Box B_1).
$$
Por inducción y $p\le1/2$, se reemplazan las probabilidades por los productos. La diferencia de $\mathbb P(A)\mathbb P(B)$ menos este mayorante es entonces
$p^2(\mathbb P(A_1)-\mathbb P(A_0))(\mathbb P(B_1)-\mathbb P(B_0))\ge0$. El caso sin bits es inmediato. Se itera agrupando los certificados anteriores, y se quita la discretización. La eventual existencia de una pareja vertical sin marcas y certificado vacío no afecta la demostración.

### 3. Número de trayectorias

Para $A,D\ge1$ sea $\mathcal N_T(A,D)$ el máximo número de caminos ordenados de duración $T$ que permanecen en $|x-cu|\le D R_T$ a tiempo $u$, con premios centrados individuales al menos $-A B_T$ y sin compartir **marcas cobradas**. En particular se permiten caminos disjuntos en posiciones. Para todo $m$ con $s=T/m\ge s_0$,
$$
 \mathbb P\{\mathcal N_T(A,D)\ge k\}
 \le \binom{k+N_m}{N_m}^{m+1}
        \exp\{k(\lambda A m^{1/3}-\kappa m)\},
 \qquad N_m=\lceil C_K(1+D m^{2/3})\rceil .
 \tag{Paquete}
$$
Se usa una malla de celdas de longitud $\delta R_s$ en cada corte, que tiene a lo sumo $N_m$ celdas relevantes. Para un itinerario la probabilidad de aceptación a umbral $-A B_T$ es a lo sumo $\exp(\lambda A m^{1/3}-\kappa m)$ por independencia, (PasoNegativo) y Chernoff. Los caminos dan certificados disjuntos. En cada corte las celdas constituyen una sucesión no decreciente de $k$ índices, con a lo sumo $\binom{k+N_m}{N_m}$ posibilidades. Multiplicar y unir prueba (Paquete).


La cuenta se entiende como supremo, admitiendo valor infinito si se pudieran repetir certificados vacíos sin restricción. En las aplicaciones los caminos no coinciden en ningún corte interior. Para $A,D\le C_* k^{1/4}$ y $k$ suficientemente grande tomamos $m=\lceil k^{1/2}\rceil$. Entonces $N_m=O_{K,C_*}(k^{7/12})$ y el logaritmo de la binomial es $o(k)$, mientras que $A m^{1/3}=o(m)$. Se obtiene una probabilidad $\le e^{-\kappa k m/2}$ siempre que $T\ge m s_0$. Para esta conclusión la ordenación en **todos** los cortes es esencial.

### 4. Familias en equilibrio

Desde la entrada ordinaria en tiempo cero se elige siempre el predecesor izquierdo en empates. Para destinos en $1,\dots,l$ a tiempo $T$, con $1\le l\le R_T+1$, sea $K_l(T)$ el número de orígenes distintos de los óptimos elegidos. Para $T\ge1$,
$$
  \boxed{\qquad \|K_l(T)\|_p\le C_{K,p},\qquad 1\le p<\infty .\qquad}
 \tag{Familias}
$$
Elegimos un destino por origen. Por consistencia hacia atrás, si dos de sus trayectorias se encuentran coinciden hasta el origen al retroceder. Los distintos orígenes dan por tanto caminos ordenados que no comparten marcas cobradas.

Para $k\le l$ grande, salvo probabilidad $C_q k^{-q}$ para todo $q$, se tiene simultáneamente lo siguiente, con $a=k^{1/4}$ y coordenada de fila trasladada para poner el tubo alrededor de $cu$.

* Por [G] (TubM) aplicado a los dos extremos de los destinos, todas las trayectorias elegidas permanecen en un tubo de radio $C a R_T$. Se usa el orden y la traslación por un entero a distancia a lo sumo uno de $cT$.
* Todos sus premios centrados, **sin** las alturas de entrada, valen al menos $-C a B_T$. Para verlo se usa el origen fijo del centro del tubo y los puentes desde él hacia la ventana de destinos. Simultáneamente tienen acceso y pérdida centrada $\le a B_T$ salvo el fallo indicado, por [G] §14.1 (Todos) y (ParPu), con constantes aumentadas. El fallo de acceso se acota por $C(1+R_T)e^{-d T}$. En el origen de un óptimo elegido la altura inicial centrada difiere de la de aquel centro en a lo sumo $a B_T$ salvo el mismo orden de fallo, pues el máximo de las oscilaciones iniciales en radio $C aR_T$ tiene norma de cada orden $p>2$ a lo sumo $C_p\sqrt a B_T$ por (EspP). Para una probabilidad de fallo $O(k^{-q})$ en esta oscilación basta tomar $p>\max(2,8q)$. Se compara con el competidor fijo.

Si $K_l(T)\ge k$ en este éxito ocurre (Paquete) con $A,D\le C_* k^{1/4}$. Como $k\le R_T+1$, para $k$ suficientemente grande se tiene $T\ge s_0\lceil k^{1/2}\rceil$. Sumando las colas se prueba (Familias). El otro desempate consistente por la derecha admite el mismo argumento.

Escribimos $\lambda_\rho(T)$ para la probabilidad de que la fila cero en el origen del tiempo tenga algún descendiente elegido en toda la recta. Por el transporte de [Objetivo 1] §22, también es la probabilidad de que los destinos $0,1$ tengan distintos orígenes. En efecto se envía una unidad de masa de cada origen utilizado a su primer destino, bien definido por el cono. La monotonía identifica a los receptores con los cambios de origen. Entonces
$$
 \mathbb E K_l(T)=1+(l-1)\lambda_\rho(T),\qquad
 \boxed{\quad \lambda_\rho(T)\asymp_K T^{-2/3} .\quad}
 \tag{Sobrevive}
$$
El mayorante usa (Familias) con $l=1+\lfloor R_T\rfloor$. Para el minorante consideramos dos destinos a distancia $\lceil C R_T\rceil$. Por (OriM), si $C$ es suficientemente grande, con probabilidad al menos $1/2$ tienen orígenes distintos, y entre ambos hay al menos un cambio.

Hay también comparabilidad para dos destinos a distancia $d\ge1$,
$$
 \mathbb P\{\text{orígenes elegidos distintos a duración }T\}
                  \asymp_K \min(1,d/T^{2/3}).
 \tag{DosOrigenes}
$$
El menor de uno y $d\lambda_\rho(T)$ da el mayorante. Para el minorante se subdivide el intervalo de largo $\lceil C R_T\rceil$ en $\lceil\lceil C R_T\rceil/d\rceil$ intervalos de largo a lo sumo $d$. Si hay un cambio en el intervalo grande lo hay en alguna pieza. Por monotonía en la longitud y estacionariedad, la probabilidad del evento para $d$ es al menos $1/2$ dividido por la cantidad de piezas. Esta afirmación es para las trayectorias simultáneas en el **mismo** equilibrio. No estima el desacuerdo entre dos entradas independientes propagadas por los mismos relojes.


### 5. Una losa que fuerza el paso por un sitio común

Para $D<\infty$ fijo, consideramos los sitios iniciales $|x|\le D R_T$ y finales $|y-cT|\le D R_T$. Dado $J>0$ fijo, existen $p>0$, $T_0<\infty$ uniformes en $\rho\in K$ tales que con probabilidad al menos $p$, para $T\ge T_0$ se cumplen simultáneamente los siguientes hechos.

1. Todas las parejas tienen caminos de premio centrado $\ge J B_T$.
2. No hay dos caminos en esas ventanas de premio centrado al menos su máximo respectivo menos $B_T$ que cobren listas disjuntas de marcas en el tercio temporal central.
3. Para algún punto $(z,u)$ en ese tercio, simultáneamente para todas las parejas
$$
       H_{0,T}(x,y)=H_{0,u}(x,z)+H_{u,T}(z,y).
 \tag{PuntoComun}
$$
Se usa la altura después de la marca en tiempo $u$ si es una época de actualización. El punto puede ser aleatorio. Se puede tomar un mismo sitio común a **todos los óptimos exactos**, incluidos los distintos desempates. Para los casi óptimos el segundo apartado sólo afirma una intersección por pares.

**Preparación.** Usamos $s=T/3$, $B=B_s,\ R=R_s$. Las cuatro posiciones $(x,i,j,y)$ son las de tiempos $0,s,2s,3s$ y se usan coordenadas $x/R$, $w_i=(i-cs)/R$, $w_j=(j-2cs)/R$, $(y-3cs)/R$. Para $l$ grande y una constante $A$ grande fija, en la losa central definimos la variable
$$
 U_l=\max_{|w_i|,|w_j|\le A\sqrt l}
       \left\{\mathcal H_{s,2s}(i,j)/B-f_i-g_j\right\},
$$
donde, escribiendo $y_0=\lfloor3cs\rfloor$ y $\mathfrak d(z)=v-\rho z-g(z)$ para el costo de tangencia de la forma de [A],
$$
        f_i=s\mathfrak d(i/s)/B,\qquad
        g_j=s\mathfrak d((y_0-j)/s)/B .
$$
Sólo se usarán $l$ en una lista finita elegida antes de aumentar $T_0$. Las direcciones de las tres losas tienen margen fijo para $T$ suficientemente grande según esa lista. Los costos son deterministas no negativos. Sea $p_l=\mathbb P(U_l\ge l)$. Con constantes independientes de $A\ge1$, a $l$ fijo grande y $s$ suficientemente grande,
$$
             e^{-C l^{3/2}}\le p_l\le C e^{-d l^{3/2}} .
 \tag{VentanaAlta}
$$
En el minorante basta una pareja próxima a $cs,2cs$ y (Derecha), con las correcciones acotadas. Para el mayorante fijamos el ganador de la losa central. En las dos losas externas independientes se puede llegar a él desde cero y prolongarlo hasta $y_0$ con costos respectivos $\le(f_i+C)B,(g_j+C)B$ con probabilidad condicional al menos $1/2$ por (Pu) y acceso. De este modo se obtiene un puente completo de premio centrado al menos $(l-2C)B$. Se usa (Sand) con (PresionFinal) a parámetro $\epsilon\sqrt l/B$, $\epsilon$ pequeña fija.

Fijemos $\eta=1/50$ y $b=6/5$. Con probabilidad al menos $1/2$, en las dos losas externas se tiene
$$
 \begin{aligned}
  |\mathcal H_{0,s}(x,i)/B+f_i|&\le\eta l,\\
  |\mathcal H_{2s,3s}(j,y)/B+g_j|&\le\eta l
 \end{aligned}
 \qquad (|w_i|,|w_j|\le A\sqrt{bl})
 \tag{ExtremosBuenos}
$$
simultáneamente en todas las entradas y salidas, si $l\ge l_0(K,D,A)$ y $s$ es suficientemente grande. Se cubren las dos ventanas intermedias por $O(1+A\sqrt l)$ celdas de ancho $R$. En cada bloque de parejas se usa la tangente a la dirección de los centros y [G] (Todos) para la parte inferior, y (CeldaUna) para la superior. La ventana exterior de ancho $2D R_T$ se cubre por un número fijo de celdas. Los errores tienen momentos normalizados de todo orden, con la falta de acceso aparte. Pasar de la tangente local a la forma exacta cuesta $O_K(1)$ en unidades de $B$. Cambiar los desplazamientos por los que parten en cero o terminan en $y_0$ dentro del costo $\mathfrak d$ cuesta $O_{K,D}(1+A\sqrt l)$, pues la derivada de ese costo se anula en $c$ y es localmente Lipschitz por (CU). Así se obtiene (ExtremosBuenos) por Markov y unión. Es un suceso independiente de toda la losa central.


**Excursiones.** Para cada una de las dos parejas extremas (menor con menor y mayor con mayor), la probabilidad de que exista un camino centrado no negativo con $|w_i|$ o $|w_j|>A\sqrt l$ es a lo sumo $C e^{-d A^3 l^{3/2}}$. De hecho la misma cota vale simultáneamente para todos los pares de las ventanas. Para ver esto a un corte de duración $t=s$ o $2s$ e índice $k$ con $\sigma(k-ct)>A\sqrt l R$, se mayoriza el tramo inicial por el máximo libre con origen en la ventana a pendiente $\rho+\sigma\theta A\sqrt l/B$ y el final por el máximo libre hacia la ventana de destinos a pendiente $\rho-\sigma\theta A\sqrt l/B$. Descontando sus velocidades, el costo combinado en unidades de $B$ es a lo menos
$$
        2\theta A^2 l-O_D(\theta A\sqrt l)-C_K\theta^2 A^2 l
        \ \ge\ \theta A^2 l
$$
para $\theta>0$ suficientemente pequeña y $l$ grande. Cada máximo centrado sobre la ventana exterior tiene logaritmo del momento a parámetro $\epsilon A\sqrt l/B$ a lo sumo
$$
          C_{K,D}+C_{K,D}\epsilon A\sqrt l+C_K\epsilon^3 A^3 l^{3/2}.
$$
Para destino en ventana y origen libre se prolonga el ganador a un destino fijo en duración adicional $s$ como en (CeldaUna), con pérdida $\le C_{K,D}B$ con probabilidad condicional al menos $1/2$, y se usa (Sand). Para origen en ventana y destino libre se invierte usando el máximo de vecinos de (Reflejar), ampliando la ventana en una fila y admitiendo un error de centrado acotado. Si el tramo no avanza basta el premio vertical en la ventana reflejada. Las inclinaciones y el parámetro están en el margen al aumentar $s$ a $A,l$ fijos. Chernoff con $\epsilon$ suficientemente pequeño da la cota por unión sobre cortes y signos, sin unir sobre los índices $k$.

**Comparación de niveles.** Elegimos $A$ suficientemente grande para que el costo de las excursiones sea $\le e^{-C(bl)^{3/2}}/8$ a $l$ grande, con $C$ del minorante de (VentanaAlta). Elevamos $l_0$ si es necesario según $J,A,D$. En una lista fija $l_0,b l_0,\ldots,b^n l_0$ existe un par $l,bl$ consecutivo con
$$
                             p_l^2\le p_{bl}/8.
$$
En efecto si no se tiene $-\log p_{bl}>2(-\log p_l)-\log8$ en cada paso. Como $-\log p_{l_0}-\log8$ se puede minorar por una constante positiva por (VentanaAlta), la iteración contradice $-\log p_{b^n l_0}\le C b^{3n/2}l_0^{3/2}$ al tomar $n$ grande fijo, pues $b^{3/2}<2$. Las constantes se eligieron uniformes aunque el par de niveles pueda depender de $T,\rho$.

En (ExtremosBuenos) y $U_{bl}\ge bl$, de probabilidad al menos $p_{bl}/2$, **todas** las parejas alcanzan premio centrado al menos $(b-2\eta)lB$. Se elige $l_0$ para que sea mayor que $J B_T$. Un camino a distancia de altura a lo sumo $B_T$ de su óptimo tiene premio centrado no negativo. Fuera de las excursiones, el premio de su trozo central con los costos restados en $U_l$ es al menos
$$
                     (b-4\eta)l-3^{1/3}>l
$$
en unidades de $B$. Si hubiera dos de tales caminos con cobros disjuntos en el tercio medio, darían ocurrencia disjunta de dos copias de $U_l\ge l$. La demostración del §2 vale para ese suceso creciente con pagos deterministas por pareja. Su probabilidad es a lo sumo $p_l^2$. Descontando ambos costos queda al menos $p_{bl}/4$, uniformemente positivo por el carácter finito de la lista. Esto prueba los dos primeros puntos.

Los óptimos de las parejas extremas comparten entonces una marca en el tercio medio. Sea $(z,u)$ su posición justo después de cobrarla. El intercambio allí da igualdad de Monge para el rectángulo completo de las esquinas. Alternativamente, en el corte $u$, los pesos hacia una pareja intermedia son las sumas del premio desde su entrada y el premio a su salida. El sitio $z$ gana para ambas parejas extremas. Contra un rival $z'<z$ su ventaja es al menos la que tenía para la pareja inferior, y contra $z'>z$ al menos la que tenía para la superior, por Monge en cada tramo. Si falta un acceso a través del rival no hay nada que probar. Si existen los accesos a través de $z'$ para la pareja intermedia, Monge con los extremos correspondientes garantiza los accesos que entran en la comparación. Los accesos a través de $z$ para todas las parejas se siguen por el orden de los accesos en cada tramo. Esto prueba (PuntoComun).

Para el refuerzo tómense el óptimo punto a punto mínimo de la pareja mínima y el máximo de la máxima. Existen por finitud y por el cierre bajo mínimo y máximo en [anticoncentración](#capitulo-6) §1. Para cualquier óptimo de una pareja intermedia, su mínimo con el primero es un óptimo de la pareja mínima y su máximo con el segundo es un óptimo de la máxima. Luego está entre ellos en todo instante. En la marca compartida por los extremos ocupa por tanto el mismo sitio después de la actualización. Todos los óptimos la cobran, pues los que permanecen en esa fila también deben cobrarla para maximizar.

<a id="capitulo-9"></a>

## 9 · De la integral de contacto a la separación de dos caminos ordinarios

[Nota original](palabra_marcada.md) · [Índice](#índice-de-la-demostración)

**Hipótesis.** (CU) en un intervalo abierto. Las constantes son uniformes en $\rho$ en cada compacto interior $K$. Se usan el sistema estacionario ordinario, los relojes que lo construyen y la notación de [contactos §1](#capitulo-3) para dos destinos $0,n$ a tiempo cero. Se desempata por la izquierda hacia atrás. Ponemos $c=v'(\rho)$ y
$$
 M_n=\int I_{0,n}\,d\lambda,\qquad
 d\nu_n=M_n^{-1} I_{0,n}\,d\lambda,\qquad
 Z=B_{0,n}/(2I_{0,n})\quad\text{bajo }\nu_n.
$$
Aquí $d\lambda$ es la ley ordinaria por Lebesgue en $u<0$ por conteo en $i\in\mathbb Z$. Tenemos $v/2\le M_n\le C_K$ y $0\le Z\le1$. La ley $\nu_n$ es una probabilidad de ambiente con fila y tiempo marcados. La comparación siguiente no supone una densidad acotada del ambiente sin la marca.

### 1. Una palabra aleatoria con preimagen controlada

Por (DosOrigenes) de [coalescencia](#capitulo-8), casi seguramente los dos caminos elegidos coinciden en el pasado remoto. Hacia adelante se separan una sola vez, en una marca de fila $b+1$ a tiempo $s<0$, quedando el de la izquierda en $b$. En efecto, al encontrarse al retroceder los dos emplean el mismo predecesor desde entonces. Llamamos $(b,s)$ a la separación, y valoramos las posiciones de las trayectorias después de la marca cuando hay un salto.

Sea $A$ un suceso de la ley ordinaria, pudiendo usar la separación, las trayectorias y datos auxiliares independientes. En el espacio marcado, para $l\ge 2$ entero y $0<\tau<1$, sea $E$ una prueba tal que se satisfaga la implicación siguiente.

* Si $I_{0,n}>0$, $m_i\le l$, en $(u-\tau,u)$ no hay marcas en $i-1,i,i+1,i+2$ y ocurre $E$, al agregar la palabra de [predicción del bit §10](../prediccion_bit.md) en orden, a tiempos uniformes ordenados en ese intervalo, independientes de los relojes y de todos los demás datos condicionalmente en el intervalo y la longitud de la palabra, se cumple $A$ casi seguramente. Se mantienen los datos auxiliares. El ambiente con la palabra usa la misma entrada antes del intervalo.

Entonces con $d=30000$,
$$
 \boxed{\displaystyle
 \nu_n(E)\le C_K\left(e^{-c_K l}+(1+l)^{d+2}\sqrt\tau+
          (1+l)^3((l+2)/\tau)^{l+2}\,\mathbb P(A)\right).}
 \tag{Palabra}
$$

**Prueba.** El costo de $m_i>l$ es exponencial por la prueba de (Peso), absorbiendo un polinomio. La masa del fallo de vacío con $m_i\le l$ es a lo sumo $C_K l^2(1+l)^d\sqrt\tau$ por (RecienteEstricto) con longitud uno, (AristaCercana), y §82 de la [prueba reunida](../prueba_objetivo.md). En efecto en la arista estricta el déficit es a lo sumo $l$ y la probabilidad condicional de ese fallo es a lo sumo $\min(1,4\tau)$. Aplicamos primero a un horizonte finito y luego lo quitamos.

En el resto se usa $I_{0,n}\le l^2$. Sean $j=i+1$, $d_0$ la componente de $d$ de [contactos](#capitulo-3) en el primer destino y $b'=d_0+2\le l+2$. La palabra es $i,j$ y después $d_0$ veces $i$. El vacío hace que el resultado en el corte $u$ sea el mismo que para la palabra instantánea. En efecto las actualizaciones de las demás filas en el intervalo conmutan con la palabra. Es importante verificar la separación con el desempate estipulado. En la notación de [predicción del bit §10](../prediccion_bit.md), $e>d_0$, $x<0$, $a_F>0$. Después de la palabra se tienen las alturas $H_i+d_0,1+H_i$ en $i,j$, con $H_i>h_j$ antes de la segunda letra. El primer destino prefiere estrictamente el paso por $i$ a cualquier competidor salvo $j$, con el que podría empatar. El segundo prefiere estrictamente $j$ a todos. En el primer destino el menor origen ganador en ese corte es $i$, por ordenamiento y elección del camino inferior en empates. En cada actualización el mapa de predecesores es monótono y se elige el menor admisible. En las marcas suplementarias de $i$ su predecesor es la misma fila, pues la primera actualización la deja por encima de su vecino izquierdo. En la letra $j$ el segundo pasa desde $i$ y el primero se queda allí. Por tanto $(b,s)$ es precisamente $(i,\text{tiempo de la segunda letra})$.

Para cada valor de $b'$ fijamos la lista de filas de la palabra. La densidad temporal de los puntos ordenados es $b'!/\tau^{b'}$. Por Mecke multivariado las sumas e integrales de la adición se escriben en la configuración ordinaria con la palabra ya presente, sumando las listas de marcas que podrían borrarse para obtener los datos de partida. En esa configuración sólo puede valer $i=b$ y $s<u<s+\tau$. Para cada $u$ y $b'$ hay **a lo sumo una** lista, pues debe contener exactamente todas las marcas de las cuatro filas en $(u-\tau,u)$. Por tanto la integral, sin la densidad temporal y el factor $l^2/M_n$, es a lo sumo $\tau\mathbb P(A)$. Esto vale también con datos auxiliares por integración. Se puede aplicar Mecke en cajas, condicionando primero hasta $-N-1$ para $-N\le u<0$ y con el ancla de alturas allí. La construcción ordinaria es causal y al retirar un número finito de puntos la evolución posterior se calcula con esa misma ancla. La unión de los horizontes usa monotonía de las integrales de las pruebas no negativas. Sumando en $b'$ se obtiene (Palabra).

En particular, para $l=\lceil(\log n)^{1/3}\rceil$ y $\tau=\exp(-(\log n)^{1/3})$, el costo de densidad es $n^{o(1)}$ y los errores son menores que toda potencia inversa de $\log n$. Un fallo de probabilidad $O(n^{-\alpha})$, $\alpha>0$ fijo, se transfiere con errores de esa clase si se verifica la implicación. Esta elección no conserva una tasa que sólo sea de potencia del logaritmo.

### 2. Escala del punto marcado

Sea $T_n=n^{3/2}$. Para $\varepsilon>0$ y $q>0$ fijos se tiene
$$
 \nu_n\left(\{|u|\notin [n^{-\varepsilon}T_n,n^\varepsilon T_n]\}
           \cup\{|i-cu|>n^{1+\varepsilon}\}\right)
     \le C_{K,\varepsilon,q}(\log n)^{-q}\qquad (n\ge 3).
 \tag{RangoMarca}
$$
Además, uniformemente para $L\ge 2$,
$$
 \sup_{n\ge1}\sup_{\rho\in K}
 \nu_n\left(\{|u|\notin [T_n/L,LT_n]\}\cup\{|i-cu|>Ln\}\right)
 \le C_K e^{-k_K\sqrt{\log L}}.
 \tag{AjusteMarca}
$$

En efecto en la ley ordinaria la probabilidad de $|s|>LT_n$ es $\le C_K L^{-2/3}$ por (DosOrigenes). Para $|s|<T_n/L$ los dos orígenes a duración $T_n/L$ coinciden. Si $T_n/L\ge1$, por (OriM) con momentos a la escala $t^{2/3}$ para los dos destinos, la probabilidad es $O_{K,p}(L^{-p})$ para cada $p$.  En $|s|\le LT_n$, (TubM) para el primer destino en esa duración da que la probabilidad de $|b-cs|>Ln/2$ es $O_{K,p}(L^{-p})$, pues el radio natural es $L^{2/3}n$. Se usa también la posición anterior a la marca, permitiendo un error de uno. Al agregar la palabra, $i=b$ y $|s-u|\le\tau$. Sea $t=T_n/L$. En la cola corta $|u|<t$, si $t\ge1$ se usa $|s|<2t$, con la cota anterior ampliando la constante. Si $t<1$ se conserva en Mecke la longitud $\min(t,\tau)$ en lugar de $\tau$. Se tiene $|s|<t+\tau$ y un origen común a esa duración requiere una cadena de marcas en las filas $1,\ldots,n$. La probabilidad de esa cadena es $\mathbb P(\operatorname{Pois}(t+\tau)\ge n)\le (t+\tau)/n$. Con el factor adicional $\min(1,t/\tau)$ en la cuenta de Mecke cuesta a lo sumo $2t/n=2\sqrt n/L\le2L^{-2/3}$. En la cola larga se aplica la cota ordinaria directamente. El fallo espacial con $|s|\le LT_n$ queda cubierto por $|b-cs|>Ln/2$ salvo tamaños acotados. Tomando en los tres casos $l=\max(2,\lceil\sqrt{\log L}/2\rceil)$, $\tau=\exp(-\sqrt{\log L}/2)$, el costo de densidad antes del factor adicional es a lo sumo $L^{1/4+o(1)}$. Esto da (AjusteMarca), y $L=n^\varepsilon$ da (RangoMarca).

<a id="capitulo-10"></a>

## 10 · Estabilidad en un corte para trayectorias que continúan

[Nota original](estabilidad.md) · [Índice](#índice-de-la-demostración)

**Régimen.** Suponemos (CU) con $\rho$ en un compacto interior $K$. Valen $c=v'(\rho)$, $v=v(\rho)$, $R=T^{2/3}$ y $B=T^{1/3}$. Se mide el espacio en la coordenada $x-ct$ en tiempo físico, con una traslación fija común a voluntad. La ley es la de una losa fresca de duración $T$. La entrada puede ser determinista o se puede condicionar en datos exteriores independientes. No se requiere estacionariedad en esta nota.

Admitimos las dos orientaciones de lectura de la losa, hacia adelante y hacia atrás. En la segunda, la entrada es un premio terminal y se optimiza desde cada sitio en un corte anterior hacia esa entrada. La coordenada transversal sigue referida al tiempo físico y se usan las mismas palabras, leídas en orden inverso. En ambas orientaciones el máximo del peso centrado entre dos extremos es $H+\rho(x_{\rm tarde}-x_{\rm temprano})-v(t_{\rm tarde}-t_{\rm temprano})$, con $-\infty$ sin acceso. Para el peso de un camino se reemplaza $H$ por sus cobros efectivos. Se maximiza la suma del dato de entrada y el peso centrado. Todos los desempates toman la trayectoria inferior en el orden de filas a cada tiempo, incluidas ambas posiciones en una marca. Existe por mínimo y máximo como en [anticoncentración §1](#capitulo-6). La trayectoria elegida comparte el prefijo con la elegida hacia cada uno de sus puntos, en el sentido de la lectura. Esto usa el desempate consistente y vale en ambas orientaciones. No se intercambia la distribución de premios de una sola pareja con su reflejada.

### 1. Enunciados

En coordenadas transversales fijamos una entrada $f$ en cualquier conjunto no vacío de sitios de $[-D R,D R]$, con precios reales arbitrarios. Los demás se prohíben. Se consideran los óptimos elegidos desde ella hacia **todos** los sitios en $[-D R,D R]$ del corte de salida a duración $T$ que tengan acceso. Sea $p_z(f)$ su posición en el corte de duración $\theta T$ desde la entrada, $0<\theta<1$. Para otra entrada $g$ del mismo tipo y un sitio $w$ de ese corte, sea $q_w(g)$ la posición del elegido desde $g$ hacia $w$ a duración $\theta' T$ desde la entrada, $0<\theta'<\theta$. Aquí $D$ y las fracciones son constantes. Usamos los mismos relojes para ambas entradas.

Entonces, con límites uniformes en $f,g,\rho$ y en la traslación,
$$
 \boxed{\displaystyle
 \lim_{r\downarrow0}\limsup_{T\to\infty}
 \mathbb P\{\exists z,\ w,w':\
   |w-p_z(f)|,\ |w'-p_z(f)|\le rR,\quad q_w(g)\ne q_{w'}(g)\}=0 .}
 \tag{Estabilidad}
$$
La falta de acceso en alguna de las dos consultas a $g$ se considera fallo. El evento sólo usa $z$ en la ventana de salida. En particular se puede usar $f=g$. Valen las afirmaciones si las dos fracciones y sus separaciones de cero, de uno y entre sí varían en compactos admisibles. Con lectura hacia atrás se aplica, por ejemplo, a dos listas de precios futuros.

Usaremos también la siguiente propiedad sin la segunda entrada. Para $0<\alpha<\beta<1$, $A$ fijo, es posible excluir, con probabilidad de fallo que tiende a cero en el mismo orden, la existencia de uno de los óptimos elegidos y de un camino en el tramo $[\alpha T,\beta T]$ que

1. permanezca estrictamente de un lado del óptimo todo el tramo a distancia a lo sumo $rR$,
2. tenga premio centrado al menos $-A B$ en ese tramo.

Se designa esta exclusión por (SinParCercano). El otro camino no necesita optimizar. Basta la disyunción en posiciones durante el tramo, incluyendo antes y después de cada marca.

### 2. Estimaciones uniformes para una entrada

Restamos el máximo a los precios de entrada. Elegimos un sitio que lo logra. Por [G] §14.1 (Todos), (CeldaUna) y acceso, las parejas desde ese sitio a la ventana de destinos dan simultáneamente valores centrados $\ge -L B$ salvo probabilidad $C_{D,p}L^{-p}+C_D(1+R)^2e^{-dT}$, $p$ arbitrario, $L\ge1$. Las mismas cotas de puente sirven con las dos ventanas intercambiadas y con ventanas compactas mayores. Para el valor absoluto simultáneo basta (Todos) para la parte inferior y (CeldaUna) en un número fijo de pares de celdas para la superior. El fallo de acceso se cuenta por separado.

Por comparación y los precios no positivos, los óptimos elegidos tienen premio centrado sin precios al menos $-L B$. El (ModuloCamino) de [anticoncentración §5](#capitulo-6) da confinamiento en radio $C_D L R$ y módulo común para esos óptimos, salvo errores del mismo tipo. También tienen premios centrados $\ge-C_D L B$ en cada uno de un número fijo de subintervalos prefijados que dejan trozos complementarios de longitud positiva comparable a $T$, o de longitud cero. En efecto en los complementos se usa (CeldaUna) en $O_D((1+L)^2)$ pares de celdas para las puntas en el tubo y una cota superior de orden $L B$. Se aumenta $C_D$ si hace falta. El módulo y los premios se usan en las dos orientaciones con extremos en compactos, de modo que el extremo en tiempo físico inicial también está en una ventana determinista.

En particular el número $N$ de posiciones diferentes en el corte de duración $\beta T$ sobre la lista al tiempo de salida tiene
$$
                       \sup_{f,T\ge1}\mathbb E N^p\le C_{K,D,\beta,p}
                       \qquad (p<\infty).
 \tag{Ramas}
$$
Se toma un destino por posición y se observan desde ese corte hasta la salida. En ese tramo son ordenados y disjuntos en posiciones por la propiedad de los prefijos. No comparten cobros, pues la marca cobrada prescribe el mismo sitio justo después de ella en tiempo físico. Con $L=k^{1/4}$, si $N\ge k$, fuera de los fallos anteriores se da (Paquete) de [coalescencia §§2–3](#capitulo-8) para $k$ rutas de duración $(1-\beta)T$ con ambos parámetros $O_{D,\beta}(k^{1/4})$. Como $k\le C_D(1+R)$, para $k$ grande se pueden tomar $\lceil k^{1/2}\rceil$ pasos. La cota rápida de (Paquete) y los fallos a orden arbitrario bastan. Que la prueba de (Paquete) enumere los itinerarios en tiempo físico creciente no exige que el árbol haya sido elegido en esa dirección.

### 3. Condicionar en el primer destino con un antepasado dado

Fijemos una trayectoria elegida hacia un destino $z$, especificando su punto inicial y la lista de todas las marcas cobradas con los pasos de avance o permanencia, en tiempo físico. Una trayectoria óptima cobra todas las marcas verticales disponibles. En Mecke multivariado la lista especificada $\pi$ se reinserta en un Poisson de fondo. Se puede confinar el cálculo a un número finito de filas entre las dos ventanas extremas, pues el movimiento físico es a la derecha. Para una prueba adicional en un lateral ampliamos el rango o tomamos el resto del Poisson independiente. Las reglas siguientes son para cada lista admisible prefijada, también si es vacía.

La condición de que se elija exactamente $\pi$ es decreciente en el fondo. Una trayectoria factible con un certificado de marcas sigue siendo factible si se agregan otras, admitiendo omitir cobros verticales. Si la nueva configuración elige la lista especificada, antes también la elegía, pues no puede aparecer un competidor mejor o un empate con un camino más bajo al quitar marcas del fondo. En el mismo sitio de $\pi$ se exige ausencia de marcas de fondo que permitieran un cobro vertical adicional. El uso de listas completas hace único el certificado elegido.


Imponemos además que $z$ sea el **primer** destino de la lista con la posición de $\pi$ a duración $\beta T$. Una vez elegida $\pi$, la verificación de esta condición sólo necesita las marcas de la lista y las de fondo estrictamente a la izquierda de $\pi$. En efecto para destinos menores, los caminos elegidos están débilmente a su izquierda. Esto se sigue por mínimo y máximo, que intercambian los precios iniciales sin alterar su suma. Se puede calcular ese árbol restringiendo a caminos $\le\pi$, pues incluye al elegido para cada uno. Ninguna marca de fondo a la derecha puede ser cobrada por un camino así, ya que en el instante físico posterior el sitio de esa marca está a la derecha, y la posición de $\pi$ no cambia allí. En ausencia de camino el destino se omite. La condición de ser el último se comprueba simétricamente con las marcas a la derecha.

Fijamos por tanto el fondo a la izquierda y sobre la trayectoria y conservamos fresco el sector estrictamente derecho, definido por la lista antes de observar el fondo. Para la condición de elección y primer destino basta la condición decreciente y el indicador de la comprobación ya fijada. Por Harris el costo de imponer a la vez una prueba creciente del sector derecho se acota por el de la elección con primer destino multiplicado por su probabilidad fresca. Si la prueba exige sólo un camino estrictamente a la derecha en el tramo, sin cobrar marcas de la lista, se puede mayorizar la probabilidad fresca por la de un Poisson ordinario sin la lista en todo el tramo. La misma cuenta sirve al otro lado con el último destino. No se supone que toda la condición adicional sea decreciente en el conjunto de los relojes.

**Prueba de (SinParCercano).** Cualquier testigo a la derecha también lo es para el primer destino de su clase de posición en $\beta T$, porque comparte el mismo prefijo hasta ese corte. Para una lista fija dividimos el tramo en $m$ partes iguales de duración $s$. En cada corte, la posición del rival está en un intervalo prescrito de largo $\le2rR+2$ alrededor de la lista. Por (PasoNegativo), si $r$ es suficientemente chico según $m$ y después $T$ suficientemente grande, el costo fresco de una trayectoria así de premio al menos $-AB$ es a lo sumo
$$
            \exp\{\lambda A(m/(\beta-\alpha))^{1/3}-\kappa m\}.
$$
Sólo se acotan los máximos de cada paso entre los intervalos y se usa independencia. La existencia de tal trayectoria en el sector con la restricción de permanencia es creciente. Al reintegrar las listas, la suma de costos de elección con primer destino es $\mathbb E N$, acotada por (Ramas). Se cuenta el otro lado con el último destino. Hacer crecer $m$ prueba la afirmación en el orden de límites fijado. Incluso el fallo es $\le C e^{-d r^{-3/2}}$. Si $rR<1$ no hay rival estrictamente separado en ese radio. De lo contrario se toma
$m=\lfloor(\beta-\alpha)(\delta_0/(4r))^{3/2}\rfloor$ con $\delta_0$ de (PasoNegativo) reducida para que $\delta_0\le4s_0^{-2/3}$. Así $s\ge s_0$ y $2rR+2\le\delta_0 R_s$. La pérdida positiva del exponente es $O(m^{1/3})$.

### 4. Separar un rival de otros dos

Tomemos $f,g$ y los cortes de §1. Para cada $\epsilon>0$ se puede elegir un compacto transversal y una cota $L$ tales que, salvo probabilidad $\epsilon$ para $T$ suficientemente grande, se cumplen los hechos siguientes.

* Todas las posiciones $p_z(f)$ y sus vecindarios de radio $R$ entran en una ventana compacta $C_1$ en unidades de $R$. Todos los sitios de esa ventana se consultan en $g$ al tiempo $\theta T$. Tienen acceso. Los caminos elegidos de ambas listas permanecen en un compacto $C_2$ y tienen módulo (ModuloCamino) con constante $L$ y premios sin precios $\ge-L B$ en sus respectivas duraciones. También se puede pedir esa cota en cualquier número fijo de trozos comparables especificados de antemano, cambiando $L$. Es §2, eligiendo primero $C_1$ y luego las otras constantes.
* En un subintervalo fijo $[aT,bT]$ con $\theta'<a<b<\theta$ los dos caminos hacia $w,w'$ con $q_w(g)\ne q_{w'}(g)$ tienen separación mayor que $dR$ en algún punto, con $d>0$ suficientemente chico. En efecto son disjuntos allí por el prefijo elegido, así que se aplica (SinParCercano) **para $g$** con ventana final $C_1$ y duración total $\theta T$. Se permite otro error $\epsilon$.

Por el módulo, en una de una cantidad fija de losas dentro de $(\theta',\theta)$, de una longitud $\zeta T$ suficientemente pequeña pero fija, se puede aislar uno de los dos caminos de $g$ tanto del otro como del camino de $f$ que pasa por $y=p_z(f)$. Precisamente se usan intervalos espaciales en la coordenada transversal de radio $dR/10$ centrados en puntos de malla de paso a lo sumo $dR/100$ en $C_2$. En el momento de separación uno de los dos caminos está a distancia $\ge dR/2$ de la referencia. Durante la losa elegida la variación transversal de cada uno es menor que $dR/100$ al tomar $\zeta$ chica. Se usa una malla de tiempos de paso $\zeta T$, con una losa que toca ese momento, dejando margen fijo hasta los bordes del intervalo mayor. Así el camino aislado queda en el tercio central de una franja mientras que los otros dos la evitan. Se trabaja con ambas posiciones en los saltos. Todas las listas de tiempos y centros son deterministas.

Para tal franja, llamamos $M_1(y)$ al valor máximo desde $g$ hacia $y$ con permanencia en la franja durante esa losa y $M_0(y)$ al máximo evitándola durante la losa. Si el camino de referencia pasa por $y$ y la evita, se tiene una lista de posibilidades para $y$ que se puede obtener **sólo con el exterior**. Se eligen por el mismo desempate los óptimos desde $f$ a la salida con la restricción de evitar la franja, se conservan los que en el tramo desde $\theta T$ a la salida permanecen en $C_2$ y tienen premio centrado al menos $-L'B$, y se enumeran sus posiciones distintas en $\theta T$. Aquí $L'$ se puede elegir al principio para que pasen todos los óptimos no restringidos en el éxito anterior. El árbol restringido comparte prefijos, incluso si hay más de una componente admisible. Por (Paquete) aplicado al tramo posterior, el número de posiciones a enumerar tiene esperanza acotada uniformemente. En efecto se aplica la misma cuenta del §2, ahora con parámetros fijos en lugar de $O(k^{1/4})$. No se requiere cota de la probabilidad de acceso al problema restringido. El óptimo considerado en el suceso original sigue elegido al restringirlo, así que su $y$ figura ahí.


### 5. La comparación en una franja fija

Fijemos un corte entre el fin de la losa de aislamiento y $\theta T$ con margen positivo a ambos lados. En el tramo de ese corte hasta $\theta T$, por acceso y el módulo espacial del campo de premios de [G] §§14.1–14.3, para toda $\delta>0$, salvo error que se hace menor que $\epsilon$ al tomar $r$ suficientemente chico y después $T$ grande, se puede reemplazar cualquiera de los extremos $w,w'$ por $y$ al costo de $\delta B$, si distan a lo sumo $rR$ de $y$. Esto vale para los sitios del corte auxiliar en $C_2$, simultáneamente en los pares. Se usa el módulo del premio centrado al variar la coordenada final en el sentido de la lectura, que puede ser la inicial en tiempo físico. Se impone también el acceso y el módulo en las parejas entre los sitios de entrada $g$ y $C_1$ para el tramo completo, lo que da una diferencia $\le\delta B$ entre los valores sin restricción a $y$ y a $w,w'$. El número de franjas a probar se fijó antes de elegir $\delta,r$.

En consecuencia en el evento a descartar, para algún $y$ enumerado, $M_0(y)$ es finito, $M_1(y)\le M_0(y)+2\delta B$ y hay un testigo del primer tipo, en el tercio central de la franja, con valor al menos $M_0(y)-2\delta B$. En efecto se prolonga de nuevo cada uno de los dos prefijos de $g$ desde el corte auxiliar hasta $y$. El valor irrestricto a $y$ es un mayorante común. No se necesita que el testigo alcance $M_1$.

Usamos la sustitución de [anticoncentración §§2–3,6](#capitulo-6) dentro de la franja. Detallamos las condiciones para no condicionar erróneamente en los buenos eventos. A las trayectorias originales aisladas se les pide un premio efectivo centrado $\ge-L'' B$ en la losa de aislamiento, salvo otro fallo $\epsilon$ aumentando $L''$ tras fijar las losas. Se obtiene por §2 para todas las posibilidades. Ponemos
$$
 m=\left\lfloor\frac{\zeta T}{s_2(1+4\delta B)^3}\right\rfloor,\qquad
 s=\zeta T/m .
$$
Aquí $s_2$ es fijo suficientemente grande para tener $B_s>4\delta B$ y usar (Moderado). Para $\delta$ pequeño y luego $T$ grande, $m$ es comparable a $\zeta\delta^{-3}$ y $mB_s\ge L'' B$. Por (Itinerario) salvo probabilidad $C e^{-k m}$, todos esos testigos tienen al menos $m/2$ pasos con desplazamiento de índices acotado y **premio efectivo** $\le J B_s$. La cantidad de índices iniciales en la unión es $O_{C_2,\zeta}(1+m^{2/3})$. La lectura en tiempo físico es válida en las dos orientaciones. Las prolongaciones no cambian los pasos de esa losa.

Ahora se revela el exterior. Para cada $y$ enumerado y con $M_0(y)$ ya fijo, se ensaya únicamente la condición sobre $M_1$, el testigo en el tercio central y los pasos efectivos moderados. Las cajas que se pueden utilizar están en la franja para $\delta$ chico. Hay $O_{d,\zeta}(m^{5/3})$ de ellas. Con parámetro de sustitución $1/m$ la distancia de variación es $\le C_{d,\zeta}m^{-1/6}$. Cuando se cumple la prueba, con probabilidad condicional al menos $p>0$ se eleva el valor de ese testigo en más de $4\delta B$ conservando la restricción, de modo que $M_1$ cruza $M_0(y)+2\delta B$. Como $M_1$ nunca baja, el costo condicional de la prueba es $\le C_{d,\zeta}m^{-1/6}/p$. No se condicionó en la validez de ningún módulo, premio o control de itinerario no observable en esta prueba.

Se multiplica por la cota de la esperanza del número de posiciones enumeradas y se suma sobre las franjas. Después de fijar $\epsilon$ y la geometría, se elige $\delta$ suficientemente pequeño y luego $r$ suficientemente pequeño. El error total se puede hacer arbitrariamente chico. Esto concluye (Estabilidad).

<a id="capitulo-11"></a>

## 11 · Control simultáneo en coronas temporales

[Nota original](coronas.md) · [Índice](#índice-de-la-demostración)

Suponemos (CU), uniformemente para $\rho$ en un compacto interior $K$. Usamos la ley ordinaria de equilibrio y los relojes bilaterales. En torno a un punto determinista $o=(z,u_0)$, la coordenada transversal en $t$ es $x=i-z-c(t-u_0)$, $c=v'(\rho)$, $v=v(\rho)$. Se escribe $h(t,x)$ para la altura **centrada** $h_i(t)+\rho i-vt$ en esa posición, con una única ancla al comparar tiempos. Se usa $\mathcal H$ para el premio centrado $H+\rho(i_1-i_0)-v(t_1-t_0)$ de una pareja con acceso, o el análogo para un camino. Los radios y unidades de altura son $R_s=s^{2/3}$ y $B_s=s^{1/3}$.

### 1. Una losa, todos los subintervalos

Fijemos $\xi=1/20$. En una losa determinista de duración $T\ge1$ hay una variable $V\ge1$, de sólo esos relojes, con momentos uniformes de todos los órdenes. Simultáneamente en todo subintervalo de longitud $l$, con $\delta=(1+l)/T$, valen las siguientes estimaciones. Se pueden usar posiciones a ambos lados de una época de actualización, en orden temporal.

* Para cualquier camino con posiciones extremas $x,y$, y $D$ la oscilación de su coordenada transversal dividida por $R_T$,
$$
 \frac{\mathcal H}{B_T}\le
 V\delta^{1/4}(1+|y|/R_T)^\xi-k\delta^{-1/3}D .
 \tag{Trayecto}
$$
Se puede usar $x$ en lugar de $y$.
* Para cada $y$ en el extremo final existe un camino hacia él, con inicio libre y
$$
        -\mathcal H/B_T+\delta^{-1/3}D
             \le V\delta^{1/4}(1+|y|/R_T)^\xi .
 \tag{Enlace}
$$
También hay uno con $x$ prescrito en el extremo inicial, usando $x$ en la cota.

**Prueba.** Dividimos diádicamente hasta una longitud entre uno y dos. En cada pieza completa de longitud $s=2^{-a}T$ usamos celdas de ancho $R_s$ e índices $b,d\in\mathbb Z$ al comienzo y al final. Por (CeldaUna) de [anticoncentración](#capitulo-6), para los caminos de esa pieza,
$$
        \mathcal H/B_s\le W\,2^{a/100}(1+|d|)^\xi-k_0|b-d|.
 \tag{Pieza}
$$
En efecto reduciendo $k_0$ a la mitad se puede unir primero sobre $b$ por la cola exponencial con penalización. Se une sobre $d$, las $2^a$ piezas y los niveles a un orden de momento suficientemente grande. Así el mínimo $W\ge1$ necesario para todas tiene momentos uniformes de cada orden. También se usa la versión con $b$ por $d$. Para las duraciones acotadas a las que no se aplicó (CeldaUna) el número de cobros y el avance de cualquier camino a una fila fija se dominan en cola por la cuenta de palabras hacia atrás en tiempo acotado. Hay un número acotado de filas finales por celda. Desde una fila inicial fija se usa la cola de la cadena de primeras llegadas para el avance y la unión sobre filas finales para los cobros. Esta prueba da además (Pieza) para **cualquier parte** de una pieza del último nivel, extendiendo verticalmente al intervalo completo con costo acotado en el centrado.

En la misma pieza completa para cualquier fila de salida podemos conseguir un camino con
$$
        -\mathcal H/B_s+|b-d|\le W\,2^{a/100}(1+|d|)^\xi .
 \tag{PiezaInf}
$$
Se prueba la conexión con desplazamiento característico entero más próximo. El peor déficit en la celda tiene momentos normalizados uniformes en acceso por [G] §14.1 (Todos). En fallo se usa la vertical, de costo $O_K(1+s^{2/3})$ en esta desigualdad, con probabilidad de algún fallo por celda $\le C(1+R_s)e^{-ks}$ para $s$ grande. Para $s$ acotado o parte de una última pieza basta la vertical. La prueba con inicio prescrito es la misma. Agrandamos $W$ por la misma unión.

Descomponemos el intervalo pedido en a lo sumo dos piezas completas por nivel y dos fragmentos finales. Sea $D_*$ la suma de módulos de los desplazamientos transversales en dichas piezas dividida por $R_T$. Para acotar la oscilación de un camino arbitrario se puede partir además en los dos cortes de sus extremos transversales, o en aproximaciones a esos extremos, con un número todavía acotado de piezas por nivel. Así $D_*\ge D$ en la cota superior. Para el camino construido con (PiezaInf) la oscilación interna de cada pieza se trata abajo.

Las posiciones en los cortes son de módulo $\le|y|+D_*R_T$. En (Pieza), $|b-d|$ domina el desplazamiento dividido por $R_s$ menos uno. Al sumar los premios en unidades de $B_T$, el costo de los términos positivos es a lo sumo
$$
 C W(1+|y|/R_T+D_*)^\xi
       \sum_{2^{-a}\le\delta} 2^{-a(1/3-1/100-2\xi/3)}
 \le C' W\delta^{1/4}(1+|y|/R_T+D_*)^\xi .
$$
La penalización recupera $k_0\delta^{-1/3}D_*$, absorbiendo el redondeo en las constantes del primer término. Para los fragmentos se usa el tamaño del último nivel, que podría superar $\delta T$ por factor dos, sin alterar el resultado salvo constantes. Se absorbe $D_*^\xi$ con la mitad de la penalización, dejando un factor a lo sumo $C(1+W)^2$. Esto da (Trayecto). Al construir hacia atrás con (PiezaInf) se obtiene por la misma suma
$$
 -\mathcal H/B_T+k_1\delta^{-1/3}D_*
 \le C(1+W)^2\delta^{1/4}(1+|y|/R_T)^\xi .
$$
Esto da el minorante de premio requerido. Para la oscilación interna de ese mismo camino se combina ese minorante con (Trayecto), ya demostrado para todos los caminos. Agrandar $V$ absorbe constantes en (Enlace). Se puede proceder desde el extremo inicial en los dos cálculos. Las afirmaciones simultáneas son medibles por restricción a filas finitas y las posiciones entre épocas de marcas, o por los mayorantes numerables construidos.


### 2. Un centro y sus escalas

Para $a_1,a_2,A_0,M,\epsilon$ positivos, $a_1<a_2$, sea
$$
 \mathcal J_n=[a_1\log_2 n,a_2\log_2 n]\cap\mathbb Z,\quad
 S_j=2^j,\quad R_j=S_j^{2/3},\quad B_j=S_j^{1/3}.
$$
En esta página los subíndices $j$ en $R_j,B_j$ se refieren al índice diádico cuando $S_j$ está en uso. Consideramos una familia determinista de a lo sumo $n^{A_0}$ centros, permitiendo traslaciones reales. Con probabilidad $1-O(n^{-M})$, para cada uno de ellos, con a lo sumo $\epsilon\log_2 n$ excepciones entre los índices, se tienen a la vez, para $S=S_j$, $B=B_j$, $R=R_j$,

1. (Trayecto) y (Enlace) en **toda** la caja temporal $[u_0-4S,u_0+4S]$ con $T$ sustituido por $S$ y $V$ por una constante $C$.
2. Para cierta constante aditiva $b$ común a la caja y todos los sitios y tiempos de la misma,
$$
               |h(t,x)-b|\le C B(1+|x|/R)^{3/4}.
 \tag{Entorno}
$$

La constante $C$ puede depender de todos los parámetros fijos anteriores y de $K$. Los mismos hechos valen sumando una cantidad fija de otras pruebas de coronas según §3.

**Primera parte.** Para un centro, se usan las losas de duraciones $2^k$ a distancias temporales entre $2^k$ y $2^{k+1}$ del centro, a cada lado, $k\ge0$, más la parte interna de duración dos, que se incluye en $k=0$. Sus variables de §1 son independientes en $k$, tomando máximos $W_k$ para los dos lados y el centro cuando corresponda. Para el índice $j$ pedimos
$$
       W_k\le L\,2^{(j+2-k)/100}\qquad(0\le k\le j+1)
 \tag{Interior}
$$
con $L$ constante grande. Para conservar el exponente $1/4$ al combinar las losas se usa en §1 la cota con $1/4$ mejorado a $27/100$, válida por la misma suma, ya que $1/3-1/100-2\xi/3>27/100$.

En detalle, al cortar un subintervalo en esas losas y sumar como al final de §1, la parte positiva lleva, aparte de $C L (1+|y|/R+D_*)^\xi$, a lo sumo la suma sobre $k$ de
$$
      \sigma_k^{1/3-1/100-2\xi/3}
                \min(1,\delta/\sigma_k)^{27/100},
        \qquad \sigma_k=2^k/S,\qquad \delta=(1+l)/S .
$$
En efecto $\min(1,\delta/\sigma_k)$ acota salvo factor constante la duración relativa más el redondeo en cada trozo. La suma es $O(\delta^{1/4})$. La penalización de cada trozo controla su desplazamiento en unidades de $R$ multiplicado por $k_2\delta^{-1/3}$ porque
$\sigma_k^{-1/3}((1+l_k)/2^k)^{-1/3}\ge\delta^{-1/3}$ con $l_k$ la longitud del trozo. Por las mismas absorciones y construcciones de §1 resulta el punto 1. Esto evita usar independencia de eventos de losas encajadas.

Por (Interior) el número de fallos es a lo sumo una suma sobre $0\le k\le\max\mathcal J_n+1$ de variables independientes dominadas por
$$
       (3+100\log_2^+(W_k/L))\mathbf1_{\{W_k>L\}} .
$$
Para cualquier parámetro exponencial fijo las esperanzas de sus exponenciales tienden uniformemente a uno al aumentar $L$, por los momentos de cada orden. Chernoff da una probabilidad menor que $O(n^{-M-A_0-2})$ de exceder $\epsilon(\log_2 n)/3$, eligiendo primero el parámetro y después $L$.

**Alturas al principio de la caja.** En $u_0-4S$ fijamos una fila de coordenada transversal más cercana a cero y llamamos $b$ a su altura centrada. La excepción a (Entorno) allí con constante $L$ se cubre por sucesos en los relojes anteriores a ese tiempo por [celdas §3](#capitulo-7), apartado de oscilación. En la corona espacial de radio comparable a $2^m R$ para $m\ge0$, incluyendo el centro en la primera, se usa un intervalo de longitud comparable a $2^m R$ y parámetro $z=k_3 L 2^{m/4}$. Así los sucesos están en las últimas
$$
                  C 2^p L\, 2^{7m/4} S
$$
unidades antes de $u_0-4S$, con probabilidades $\le C_q(2^p L 2^{m/4})^{-q}$ para todo $q$, $p,m\ge0$. A cada uno corresponde un intervalo de índices $[j,j+l]$ de longitud entera en cantidad de sitios $l+1$, con $l=\lceil C_4+\log_2 L+p+7m/4\rceil$. Tomamos $C_4$ grande para que las pruebas correspondientes a intervalos disjuntos usen relojes disjuntos. Agrupadas por $j,l$ tienen probabilidad $\le C_q'2^{-q(l+1)}$ para todo $q$, con $l\ge\log_2 L$.

Si hay más de $\epsilon(\log_2 n)/3$ índices con fallo, se elige un testigo por índice fallido y después una subfamilia disjunta en orden decreciente de longitud, cuya suma de longitudes es al menos $\epsilon(\log_2 n)/9$. En efecto al triplicar los intervalos elegidos se cubren todos los originales, contando las celdas enteras. Para cada subfamilia fija se multiplican las probabilidades. Para la unión, con parámetro $a$ fijo grande se multiplica por $2^{a(l+1)}$ cada probabilidad y se paga el prefactor $n^{-a\epsilon/9}$. La suma restante es a lo sumo
$$
 \left(1+\sum_{l\ge\log_2 L} C_q' 2^{-(q-a)(l+1)}\right)^{|\mathcal J_n|}.
$$
Se toman $a$ grande, $q>a+1$ y después $L$ suficientemente grande. Esto da otra excepción $O(n^{-M-A_0-2})$.

**Propagación.** Para $t\ge u_0-4S$ en la caja, la cota superior de $h(t,y)$ resulta maximizando desde el corte inicial. Si $D$ es la distancia transversal de las puntas en unidades de $R$, por el punto 1 basta mayorizar
$$
 L(1+|y|/R+D)^{3/4}+ C'(1+|y|/R)^\xi-k'D,
$$
lo que da el resultado. Para la cota inferior (Enlace) y (Trayecto) dan un origen a distancia $\le C R(1+|y|/R)^\xi$ con pérdida $\le C B(1+|y|/R)^\xi$. Esto implica (Entorno). La unión sobre los centros completa la demostración.


### 3. Pruebas adicionales

En el mismo enunciado se puede gastar una fracción prefijada del presupuesto de excepciones en cualquier número fijo de grupos de pruebas. Para cada grupo e índice los relojes nuevos están entre $u_0+dS$ y $u_0+D S$ con $0<d<D$ fijos, o en la reflexión temporal de ese intervalo respecto de $u_0$. Se admite una probabilidad condicional de fallo $\le p$ dada toda la historia hasta el comienzo de la losa, o dados todos los relojes desde su fin, con la misma orientación en cada grupo. Basta tener $p$ tan pequeño como se necesite, a partir de $n$ suficientemente grande. Los extremos $d,D$ de la losa que contiene las pruebas deben mantenerse fijos al reducir $p$.

En efecto se divide en clases módulo un entero $k_0$ con $2^{k_0}>D/d$. Por la torre, en una clase la probabilidad de que fallen $m$ índices prescritos es a lo sumo $p^m$. Los eventos de la versión con pasado deben ser medibles hasta el fin de su losa, y análogamente para la otra orientación. Uniendo sobre subconjuntos y las clases, un fallo de más de $\epsilon' \log_2 n$ índices cuesta a lo sumo $k_0 2^{|\mathcal J_n|}p^{\epsilon'(\log_2 n)/k_0}$ por centro. Esto permite escoger $p$ según el costo de la unión. Se pueden fijar los parámetros sucesivamente para cada grupo sin condicionar en los éxitos anteriores. El número de ensayos dentro de un grupo puede depender de constantes ya fijadas, pagando la unión dentro de su $p$.

Estas son aplicaciones que usaremos.

1. En una ventana transversal compacta y en cualquiera de esas losas se puede pedir acceso y módulo espacial arbitrariamente pequeño en unidades de $B$ a distancia $rR$, escogiendo $r$ pequeño, para todos los puentes de duraciones comparables a $S$ con las puntas allí. Es [G] §14.1–14.2, incluyendo el encaje entre tiempos de malla. Se puede exigir una cota fija suficientemente grande del módulo del premio centrado en esa región. Si se necesita probar sólo un número fijo de cortes, bastan las estimaciones en esos cortes. Con (Entorno) y (Trayecto), para evaluar $h$ en una ventana compacta desde un corte anterior a distancia comparable basta restringir los orígenes a una ventana compacta mayor, pues la penalización lineal domina el crecimiento de potencia $3/4$. Así en la ventana se obtiene también un módulo espacial pequeño para $h$. Para la franja positiva completa se usa el corte a desplazamiento $d S/2$ y para la negativa a $-2D S$, ampliando la caja por un factor fijo si hace falta, lo que se obtiene desplazando $j$ un número fijo de índices. El ensayo de relojes frescos debe quedar de un solo lado del tiempo central.
2. En tiempo positivo relativo al centro se puede truncar la entrada $h$ al corte inferior de una de esas losas en una ventana compacta y aplicar (Estabilidad) y (SinParCercano) de [estabilidad](#capitulo-10) hacia adelante. Se resta en la entrada una altura de ese mismo corte, evitando que el ancla incluya información posterior. Hacia atrás pueden usarse dos premios futuros, con sus restricciones conjuntamente medibles en ese futuro, truncados en el corte superior, con valores $-\infty$ permitidos. Si una lista está vacía, se pone en su lugar un dato fijo no vacío para el ensayo, y sólo se usa la conclusión en presencia del candidato requerido. En ambos casos las pruebas condicionales son uniformes sobre los datos. El truncamiento conserva un camino elegido si su extremo de entrada está en la ventana, por el desempate y la conservación del valor.
3. En toda la caja, sea una trayectoria desde un sitio de un compacto transversal hasta un tiempo posterior, de déficit a lo sumo $A B$ respecto de las alturas $h$ en sus extremos, es decir,
$$
     h(t,y)-h(s,x)-\mathcal H(\text{trayectoria})\le A B.
$$
Entonces permanece en un compacto mayor y tiene módulo
$$
        |x(t')-x(s')|\le C_A R ((1+|t'-s'|)/S)^{1/3}
 \tag{ControlCamino}
$$
en todos sus subintervalos. En efecto los déficits son aditivos y no negativos. Para el tramo entero (Trayecto) con extremo inicial y (Entorno) acotan su oscilación $D$ por $C_A+C'(1+D)^{3/4}$ y por tanto por una constante. En cada subintervalo dentro del compacto el premio es ahora $\ge-C_A B$. (Trayecto) da el módulo. El argumento también funciona si es el extremo final el que está prefijado en el compacto.

Esto último resulta importante para un camino que continúa desde la rama de un destino hacia otro con costo de cambio pequeño. No se utiliza (Estabilidad) para seleccionar las puntas de una losa de la cual dependan sus precios de entrada.

<a id="capitulo-12"></a>

## 12 · Sustitución localizada con un paso común

[Nota original](relleno.md) · [Índice](#índice-de-la-demostración)

**Marco.** Se trabaja bajo (CU), localmente en la pendiente, con $R=S^{2/3},B=S^{1/3}$ y $S$ grande. El centro espacial de la prueba es determinista, en la coordenada transversal de [coronas](#capitulo-11). Los relojes de una losa de duración $t=\alpha S$ son inicialmente ordinarios. Dentro de ella sea $K_0$ la franja de radio $rR$, $0<r<1$ fijo, y $K_1$ la de radio $10rR$ con igual centro. Usamos $x,y$ para las posiciones en la entrada y salida respecto del centro. Visitar una franja incluye estar en ella en una de las dos posiciones de un salto.

Esta prueba y la recuperación posterior usan la idea de reconocer en el óptimo modificado el lugar de la sustitución, también presente en [eje, 94, §§4–5](../../eje/avances/94_minoracion_de_la_perdida_por_intervalos.md), versión consultada el 13 de diciembre de 2026. Allí se recupera una terna de filas con multiplicidad a lo sumo tres usando un óptimo que visita dos de ellas. La cota de reparación de las filas omitidas, que usa $\ell\to\infty$, no está disponible a densidad fija. Aquí usamos la intersección de dos óptimos impuesta por ocurrencia disjunta y el costo de una excursión transversal.

### 1. Lema de relleno

Fijemos $C\ge1$, $a>0$. Hay $J_1,M$ fijos tales que para todo $\alpha$ suficientemente chico existe $p>0$ con la siguiente propiedad para $S$ suficientemente grande. Se puede elegir determinísticamente $J\in[100(C+1),J_1]$ según los parámetros, el centro y $S,\rho$. Salvo un evento de probabilidad a lo sumo $\alpha^a$ en los relojes de la losa **exteriores a $K_0$**, resorteando sólo $K_0$ con su ley ordinaria se consigue con probabilidad condicional al menos $p$ que

1. Algún camino enteramente en $K_0$ tiene premio centrado al menos $1.2 J B$.
2. Entre las parejas de puntas en $K_1$ no hay dos caminos de premio centrado al menos $J B$ cada uno con listas disjuntas de cobros.
3. Todo camino que visite $K_0$ y tenga alguna punta fuera de $K_1$ satisface
$$
 \mathcal H<-10C B\left[(1+|x|/R)^{3/4}+(1+|y|/R)^{3/4}\right].
 \tag{Desvío}
$$
4. Entre las parejas de puntas en $K_1$ todos los premios centrados están acotados por arriba por $M B$.

Los radios se usan dentro de la losa y no incluyen información de las alturas. Se puede aumentar la constante $100$ del rango de $J$ por cualquier constante prefijada.

**Prueba.** Sea $p_l$ la probabilidad de un camino contenido en $K_0$ con premio $\ge l B$ y $q_l$ la de un camino con las puntas en $K_1$ al mismo umbral, sin la restricción interior. Para $l\ge1$ en cualquier lista fija finita, con $S$ suficientemente grande según $\alpha$ y la lista, y $\alpha$ suficientemente chico según dicha lista,
$$
 e^{-C_0 l^{3/2}/\sqrt\alpha}\le p_l\le q_l
             \le e^{-d_0 l^{3/2}/\sqrt\alpha},\qquad
                 q_l\le C_1 p_l .
 \tag{Costos}
$$
Aquí $C_0,d_0,C_1$ no dependen de la lista. En efecto, entre los sitios más próximos al centro en ambas puntas se aplica (Derecha) de [presión §5](#capitulo-5) al umbral $l/\alpha^{1/3}$ en unidades de $B_t$. El desajuste de filas es a lo sumo uno. Para el límite superior se cubre la salida por $O(1+r\alpha^{-2/3})$ celdas de ancho $R_t$. En cada una se toma entrada libre. Se prolonga el ganador desde su celda hasta una fila fija por una losa independiente de duración $t$ con pérdida a lo sumo $C_K B_t$ con probabilidad condicional al menos $1/2$, como en (CeldaUna). El uso de (Sand) y (PresionFinal) en tiempo $2t$ con parámetro $\epsilon\sqrt{l/\alpha^{1/3}}/B_t$ da el exponente indicado, tomando $\epsilon$ pequeña y absorbiendo el costo de la unión al reducir $\alpha$.

Por (ModuloCamino), la probabilidad de algún camino de premio no negativo que comience en $K_1$ y tenga oscilación transversal mayor que $rR/4$ es a lo sumo $C_r e^{-d_r\alpha^{-2/3}}$. Se cubren las entradas por celdas de ancho $R_t$ y se usa parámetro $k r\alpha^{-2/3}$ pequeño en su factor $k$, absorbiendo el polinomio de la unión. Esto conserva el minorante anterior al exigir confinamiento en $K_0$. Además, en el complemento del fallo, se cubren las entradas de $K_1$ por un número acotado de intervalos de longitud $\le rR/2$. Desde cada uno, todos los caminos observados de premio no negativo están en una traslación entera de $K_0$ que se fija por el intervalo. Esto da $q_l\le C p_l+C_r e^{-d_r\alpha^{-2/3}}$, y por tanto la última desigualdad de (Costos).

El fallo de (Desvío) tiene el mismo mayorante $C_r' e^{-d'_r\alpha^{-2/3}}$. Para verlo, sea $b$ el índice de la celda inicial de ancho $R_t$ centrando la malla en el eje de las franjas, y $d$ el de la final. Para visitar $K_0$ con una de las dos puntas fuera de $K_1$ es necesaria una oscilación al menos
$$
               k'(r\alpha^{-2/3}+|b|+|d|)\,R_t .
$$
En unidades de $B_t$ la pérdida permitida para fallar (Desvío) es a lo sumo
$$
 C' \alpha^{-1/3}\left[1+\alpha^{2/3}(|b|+|d|)\right]^{3/4}
                   =o_\alpha(1)\,(r\alpha^{-2/3}+|b|+|d|)
$$
uniformemente. Con parámetro $k''(r\alpha^{-2/3}+|b|+|d|)$ y $k''$ suficientemente chico, (ModuloCamino) permite la unión sobre los dos índices.


Tomamos $\beta=1.2$, $l_0=100(C+1)$ y la lista $l_0,\beta l_0,\ldots,\beta^{N}l_0$. Como $\beta^{3/2}<2$, se fija $N$ de manera que para algún $J,\beta J$ consecutivos se satisfaga
$$
                     q_J^2\le e^{-d_1/\sqrt\alpha} p_{\beta J}
$$
con $d_1>0$ fijo. De hecho si fallara para todos, con $x_l=-\sqrt\alpha\log p_l$ tendríamos $x_{\beta l}>2 x_l-d_1-2\sqrt\alpha\log C_1$ en cada par. Se elige $d_1<d_0 l_0^{3/2}/4$ y luego $\alpha$ pequeño y se usa $d_0 l^{3/2}\le x_l\le C_0 l^{3/2}$, contradicción para $N$ fijo suficientemente grande. Se puede fijar $N$ por esas constantes antes de exigir (Costos). Tomamos $J_1=\beta^N l_0$ y $M$ suficientemente grande para que $q_M\le e^{-d_1/\sqrt\alpha}p_{\beta J}$, incluyendo $M$ en la lista de (Costos).

El fallo del segundo punto cuesta a lo sumo $q_J^2$ por [coalescencia §2](#capitulo-8). El primer suceso sólo usa $K_0$ y tiene probabilidad $p_{\beta J}$. La suma de probabilidades ordinarias de fallo de los otros tres puntos es a lo sumo $3 e^{-d_2/\sqrt\alpha}p_{\beta J}$. Por Markov sobre su probabilidad condicional de fallo dado el exterior, salvo probabilidad $\le6 e^{-d_2/\sqrt\alpha}\le\alpha^a$, el costo condicional sumado es $\le p_{\beta J}/2$. Basta tomar $p=\tfrac12 e^{-C_0(\beta J_1)^{3/2}/\sqrt\alpha}$.

### 2. Comparación determinista con el ambiente inicial

Sean $h_-,h_+$ las alturas centradas de entrada y de salida en el ambiente original, con la misma ancla. Supongamos que para una constante $b$
$$
 |h_-(x)-b|,\ |h_+(x)-b|\ \le C B(1+|x|/R)^{3/4} .
 \tag{Datos}
$$
Por claridad, si se usa $r<1$ se tiene $(1+10r)^{3/4}<7$. Consideramos una lista de premios posteriores $P$ en la salida y
$$
             F=\max_y(h_+(y)+P(y))\quad\text{finito}.
$$
Las prohibiciones en el futuro se permiten en la definición de $P$. Suponemos
$$
     h_+(y)+P(y)\ge F-CB\qquad(|y|\le r R).
 \tag{Salida}
$$
Se pueden aumentar las constantes de (Datos) y (Salida) antes de aplicar §1. Al rellenar la franja con los cuatro éxitos y variar la entrada en norma sup en a lo sumo $B$, cualquier ganador para la misma lista $P$ tiene ambas puntas en $K_1$, visita $K_0$ y su premio centrado en la losa es al menos $J B$. Para dos perfiles futuros con (Salida) y la misma entrada cambiada los ganadores cobran alguna marca común.

En efecto el camino de §1.1, entendiendo por ello el primer éxito del §1, da valor $\ge F+(1.2J-5C-1)B$ en el nuevo ambiente. Un camino que evita la franja sólo puede dar $F+B$. Cualquiera que la visite con una punta fuera de $K_1$ da menos por (Desvío), usando $P(y)\le F-h_+(y)$. Entre las puntas en $K_1$ el aporte fuera del premio de la losa es a lo sumo $F+(14C+1)B$. Por $0.2J\ge 20(C+1)$ se obtiene el umbral $J B$ y se aplica el segundo éxito.

Si se exige también (Desvío) y la cota superior $M B$ del §1 en la losa original y el éxito adicional de conexión inferior descrito abajo en la nueva, para la entrada **sin** variar el efecto de la sustitución sobre el perfil completo de salida es a lo sumo $(M+14 C)B$ en norma sup. En la dirección de aumento esto se sigue igual que antes, sin precio posterior. Para la disminución hay que conservar un candidato en el nuevo ambiente. Basta exigir en el éxito del §1 que para cada sitio de salida de $K_1$ haya un camino desde un sitio de entrada de $K_1$ con premio centrado $\ge-M B$. Para las salidas exteriores un ganador original evita la franja por (Desvío) y (Datos).

Verificamos que esta exigencia adicional es legítima, aumentando $M$ si hace falta. El suceso de disponer de esos caminos es creciente y tiene probabilidad tendiendo a uno al reducir $\alpha$ y tomar $S$ grande. Basta usar desde cada sitio de salida el desplazamiento característico redondeado hacia dentro de la ventana inicial. Por [G] (Todos) y acceso en $O(1+r\alpha^{-2/3})$ bloques de ancho $R_t$, el fallo es $O_{K,r,q}(\alpha^q)$ para cada $q$, para $S$ suficientemente grande según $\alpha,q$. Por Markov el costo **condicional** de ese fallo es a lo sumo $1/4$ salvo otra excepción exterior menor que toda potencia de $\alpha$. Por Harris en los nuevos relojes de $K_0$ la intersección de esta exigencia con el primer éxito tiene probabilidad condicional $\ge3p_{\beta J}/4$. Se pueden descontar los otros tres fallos como antes y reducir $p$ a la mitad. Las excepciones exteriores combinadas se mantienen por debajo de $\alpha^a$ eligiendo un exponente algo mayor antes. Así se obtiene el control de la disminución también. La contracción en norma sup permite acumular estas cotas para varias sustituciones en losas temporalmente disjuntas usando siempre las entradas **originales** en las estimaciones locales.

<a id="capitulo-13"></a>

## 13 · La pérdida por cambiar de destino después de una bifurcación

[Nota original](cambio_destino.md) · [Índice](#índice-de-la-demostración)

Se supone (CU) en un intervalo abierto. Todos los parámetros se eligen uniformemente para $\rho$ en un compacto interior $K$. Usamos los relojes ordinarios bilaterales y su equilibrio estacionario. Las alturas $h$ se centran por $+\rho x-vt$, los premios de camino llevan la diferencia de esos centrados. El premio de cada trayectoria usa el número efectivo de cobros. El valor en ausencia de camino es $-\infty$. La coordenada transversal absoluta es $x-ct$, $c=v'(\rho)$. En empates elegimos siempre el camino inferior.

### 1. Resultado

Sean $X,Y$ los caminos elegidos a los destinos $0,n$ a tiempo cero, con separación $(i,u)$ en el sentido de [palabra marcada](#capitulo-9). Usamos $(F,G)$ para las dos alturas finales y $P_t,Q_t$ para los premios futuros respectivos desde el corte $t$. Escribimos $X_t,Y_t$ en coordenadas físicas, tomando la posición posterior en épocas de marca. Para $u\le t\le0$ definimos
$$
                 D(t)=F-h(t,Y_t)-P_t(Y_t).
$$
Esta cantidad es no negativa, no decreciente y $D(0)=+\infty$. En efecto se puede seguir $Y$ entre dos cortes y luego cambiar de destino. La evolución de $h$ sobre $Y$ es exacta. Si $D(t')>D(t)$ con $D(t)<\infty$, todo óptimo desde $Y_t$ a $0$ debe estar separado de $Y$ desde $t'$ en adelante. De lo contrario se podría seguir $Y$ hasta el encuentro y ganar al menos lo mismo hacia $0$, por optimalidad de $Y$ en sus segmentos. Por orden, el camino inferior desde $Y_t$ hacia $0$ está entre $X$ e $Y$ siempre que tenga acceso.

**Teorema.** Sea $N=\log_2 n$ y $S_j=2^j$, $B_j=S_j^{1/3}$, $R_j=S_j^{2/3}$. Para cualesquiera $0<a<b<3/2$ y $\eta>0$ existen $\delta,\kappa>0$ tales que con probabilidad $\ge1-O(n^{-\kappa})$ se tiene $u+2^{bN}<0$ y
$$
 \boxed{\displaystyle
  \#\{j\in[aN,bN]\cap\mathbb Z:\ D(u+S_j)<\delta B_j\}\le\eta N.}
 \tag{Cambio}
$$
Los índices usan tiempo transcurrido desde la separación hacia el presente. El resultado es de frecuencia en las escalas de un punto aleatorio. No es una probabilidad de fallo de potencia en cada escala por separado.

### 2. Preparación de ensayos

Haremos la cuenta hasta $J_*=\lfloor(3/2-\epsilon)N\rfloor$ con $\epsilon>0$ chico, $3/2-\epsilon>b$. Su tamaño según $\eta$ se precisa al final y se fija **antes** de elegir las constantes de regularidad. Podemos suponer
$$
       n^{3/2-\epsilon/2}\le |u|\le n^{3/2+\epsilon},
                    \qquad |i-cu|\le n^{1+\epsilon}
 \tag{Zona}
$$
salvo probabilidad $O(n^{-\kappa_0})$ con $\kappa_0>0$ por (DosOrigenes), (OriM) y (TubM), como en [palabra marcada §2](#capitulo-9) para la ley ordinaria.

Fijemos primero centros deterministas $(z,u_0)$ de coordenadas enteras en volumen polinómico que incluyen $(i,\lfloor u\rfloor)$ en (Zona). Para éstos aplicamos [coronas §§2–3](#capitulo-11) en $aN\le j\le J_*$, salvo probabilidad $O(n^{-2})$ y exceptuando para cada centro a lo sumo $\epsilon N$ índices. Se repartirá ese presupuesto entre un número fijo de grupos. Los parámetros de los grupos se eligen sucesivamente. En lo que sigue se describe lo que se garantiza en los índices restantes, usando el centro de la separación. Sean $S=S_j,R=R_j,B=B_j$. Al dar fracciones temporales en esta preparación nos referimos a $u_0+\theta S$. La diferencia $|u-u_0|<1$ deja todos los márgenes utilizados para $n$ grande.

Llamamos **ensayables** a índices restantes con $D(u+S)\le B$. En tales índices se usará la losa de fracciones $[.2,.9]$. La rama $Y$ y la rama $X$ están en una ventana transversal compacta en unidades de $R$, y tienen módulo (ControlCamino), por el punto de partida en $i,i+1$ y sus déficits nulos. Esto se aplica también a los óptimos hacia $0$ desde puntos de $Y$ a tiempos entre $u$ y la fracción $.7$, cuando se miran desde su punto de partida hasta $.9$. En efecto se concatena la rama $Y$ anterior y el déficit hasta cualquier corte posterior es a lo sumo $D(u+S)\le B$. El control de los premios efectivos centrados en todo subintervalo de estos caminos es $\ge-C B$ por (Entorno) y el déficit. Todas las ventanas y constantes de esta etapa se fijan por las cotas de [coronas §2](#capitulo-11).

**Accesos y precios.** Se usan estas tres consecuencias en cualquier corte $t$ de fracción en $[.4,.65]$.

* Para los sitios a distancia $\le R$ de $Y_t$, tanto el puntaje $h(t,z')+P_t(z')$ como el análogo con $Q$ son al menos los máximos correspondientes menos $C B$. Para verlo se conserva la continuación desde la fracción $.9$ del óptimo que sale de $Y_t$ hacia cada destino. El tramo de $t$ a $.9$ tiene sus puntas en un compacto. Se requiere acceso y cota del valor absoluto centrado por $C B$ para todas las parejas en esas ventanas, por [coronas §3.1](#capitulo-11) en la losa $[.2,.9]$. Cambiar el sitio de partida en $t$ y mantener el de llegada en $.9$ cuesta a lo sumo $C B$ incluyendo las alturas en $t$. La cota análoga vale con $Q$ para **otro destino posterior** si su óptimo desde $h$ coincide con $Y$ por lo menos hasta $.9$. En este último caso se usa el sitio de $Y$ en $.9$.
* Todo óptimo hacia $0$ o $n$ desde esos sitios alcanza $.9$ en un compacto mayor prefijado, por el déficit $C B$ y (ControlCamino). Así, para ellos se conservan simultáneamente los óptimos al restringir los precios a ese compacto en $.9$. La altura en $.2$ puede truncarse en otra ventana compacta para los prefijos hacia esos mismos sitios en $t$, por (ControlCamino) hacia atrás. También se conservan los segmentos de $Y$ de $.2$ a $.9$ en las dos lecturas.
* Se fija una constante $C$ del tamaño necesario para (Datos) y (Salida) de [relleno §2](#capitulo-12) en torno a cualquier centro transversal de distancia a lo sumo $R/2$ de la rama en los cortes indicados, en una losa contenida en esas fracciones. Se usa la constante aditiva de (Entorno) y se aumenta la multiplicativa por la traslación. Todos estos parámetros se fijan antes de elegir la anchura y la duración de las franjas.


**Disponibilidad de franjas.** En el ensayo en la escala $S$ puede haber un camino $W$ hacia $0$ que salió de $Y$ en un ensayo anterior más pequeño, con déficit $\le B$ desde su partida. Suponemos que la partida y un aumento estricto de $D$ respecto de su valor al partir ya han ocurrido antes de la fracción $.2$. En ausencia de tal camino se pone $W=X$. En presencia de varios se puede tomar el que partió último, con desempate inferior. Desde su partida todos los anteriores están a su izquierda en sentido amplio por orden hacia $0$. Entonces $W$ queda estrictamente a la izquierda de $Y$ en $[.2,.9]$ y cumple todos los controles de camino anteriores, al prolongar desde la separación por $Y$.

Aplicamos (SinParCercano) de [estabilidad](#capitulo-10) en el tramo de fracciones $[.47,.54]$ para la altura truncada en $.2$, con la ventana de llegada en $.9$ que incluye a $Y$. El rival $W$ tiene premio en dicho tramo $\ge-C'B$ con $C'$ fijo por la primera parte de la preparación. Se puede garantizar, reduciendo $d>0$, una separación de al menos $dR$ en algún instante del tramo. Se usa [coronas §3](#capitulo-11), condicionando sólo en el pasado hasta $.2$. El ensayo cubre a la vez a todos los rivales con esas características. Se fija un paso global pequeño $\omega S$, con $\omega>0$ fijo según $d$ y (ControlCamino), para que en algún intervalo de la forma
$$
              [t_-,t_+]=[m\omega S,m\omega S+\alpha S],
       \quad m\in\mathbb Z,\quad 0<\alpha<\omega
$$
en las fracciones $[.4,.65]$ se conserve una separación mayor que $dR/2$. Basta un comienzo de la malla inmediatamente anterior a ese instante y usar el módulo. Para cada centro determinista hay sólo un número acotado de posibilidades, aun cuando se admite toda la recta en la malla global.

A todos estos comienzos aplicamos (Estabilidad), para la altura truncada en $.2$ como ambas entradas y pasando por el punto de $Y$ en $t_-$. La conclusión exigida es que los óptimos elegidos de equilibrio hasta los sitios en radio $20rR$ del punto de $Y$ en $t_-$ coincidan con $Y$ hasta la fracción $.3$. En efecto a ese tiempo tienen la misma posición por (Estabilidad), y se usa el prefijo común en la ley sin truncar. En cada $t_+$ aplicamos la versión inversa con entrada de referencia $Q$ y segunda entrada $P$ en $.9$, y también con $Q$ en ambas, con los truncamientos ya descritos. Pedimos que las continuaciones elegidas desde el radio $20rR$ de $Y_{t_+}$ hacia $0$ y hacia $n$ coincidan, a partir de la fracción $.8$, con las correspondientes desde $Y_{t_+}$. Se usa que $Y$ es también la trayectoria inferior leída hacia atrás desde los precios de $n$ hasta su punto en $.2$. La parte no truncada después de $.8$ se recupera por el sufijo elegido. Estas pruebas son de [coronas §3](#capitulo-11) con los pasados y los futuros por separado. Se fija $r$ suficientemente chico, $20r<\min(1,d/4)$, antes de fijar $\alpha$. La uniformidad de (Estabilidad) en fracciones en compactos lo permite. Se pide la prueba sólo para el $\alpha$ determinista que se utilizará.

Tomamos como centros de las franjas de radio $rR$ de [relleno](#capitulo-12) los múltiplos enteros de $rR/20$ en la coordenada transversal absoluta. Disminuyendo $\alpha$ según $r$ y el módulo, para una de las franjas $K_j$ en la losa indicada $Y$ permanece en su tercio central todo el tiempo y $W$ y todos los caminos a su izquierda la evitan. Para ello se elige el centro de malla más próximo a $Y$ en $t_-$. Las posiciones de $K_1$ del lema de relleno en ambos extremos están en los vecindarios de estabilidad. La lista determinista de franjas a ensayar por centro y escala tiene cardinal acotado independientemente de $\alpha$, pues $\omega$ ya está fijo.

Imponemos las propiedades siguientes a **toda** esa lista, antes de escoger la franja efectiva.

* En los relojes originales se tienen (Desvío) y el máximo superior $M B$ en $K_1$. Además se tienen las condiciones exteriores de [relleno §§1–2](#capitulo-12) para que al sustituir sólo la franja se logren los éxitos, incluido el adicional del final, con probabilidad $\ge p>0$. En efecto las probabilidades de fallo de los tres requisitos se hacen arbitrariamente chicas al elegir $\alpha$ pequeño por esa nota. Se vuelve a usar [coronas §3](#capitulo-11). La misma probabilidad condicional sigue valiendo dados todos los relojes exteriores a cualquier lista fija de esas franjas en tiempos disjuntos, con independencia de los rellenos.
* Para los niveles enteros $w\ge w_0$ con $\theta=2^{-w}$ y $\theta B\ge1$, ponemos
$$
       m_w=\left\lfloor \alpha S/[s_2(1+2\theta B)^3]\right\rfloor,
                \qquad s_w=\alpha S/m_w .
$$
Se usa $s_2$ grande fijo como en [estabilidad §5](#capitulo-10). Todo camino en el tercio central de una de esas franjas de premio centrado al menos $-C'B$ en su duración tiene al menos $m_w/2$ pasos de desplazamiento de índices acotado y premio efectivo $\le J_0 B_{s_w}$, en la malla de ancho $R_{s_w}$ y pasos temporales $s_w$. Los subíndices $s_w$ aquí son **duraciones**. Tomamos $C'$ suficientemente grande para $Y$ en cualquier subtramo de la preparación. Esto es (Moderado) de [anticoncentración §2](#capitulo-6). En efecto $m_w\asymp_{\alpha,s_2} 2^{3w}$, $m_w B_{s_w}\ge C'B$ para $w_0$ grande, y el número de índices iniciales en la unión es $O_{r,\alpha}(1+m_w^{2/3})$. El fallo $C e^{-k m_w}$ se suma en $w$. El costo es arbitrariamente chico para $w_0$ grande, de modo que esto también entra en el presupuesto de [coronas §3](#capitulo-11).

Llamamos **regulares** a los índices que pasaron las pruebas, incluida la parte no condicionada en $D$. En los ensayos sólo se usan las implicaciones anteriores cuando el índice regular cumple $D(u+S)\le B$. Quedan así a lo sumo $\epsilon N$ índices irregulares por centro en el éxito de probabilidad $1-O(n^{-2})$.


### 3. Costo conjunto de una lista fija

Fijemos índices $j_1<\cdots<j_k$ en el rango de §2. Para cada uno se fijan enteros $w_j\ge w_0$ y $l_j\ge1$ con $2^{-w_j}B_j\ge1$. Para índices seleccionados consecutivos $j<j'$ exigimos
$$
       j'-j\ge H,\qquad j+l_j\le j'-4
 \tag{Espacio}
$$
con $H\ge6$ suficientemente grande según las constantes ya fijadas. Fijemos también las $k$ franjas $K_j$ de la malla global de §2, con losas en orden y disjuntas. Se trata de datos deterministas, sin especificar el punto de separación.

Consideramos el suceso $E$ de que se den (Zona), el éxito de las pruebas de §2 con esos índices regulares, y para cada uno, escribiendo $D_j=D(u+S_j)$,
$$
        1+D_j\le 2^{-w_j}B_j,\qquad
        D(\min(0,u+2^{j+l_j}))>D_j ,
 \tag{Ensayo}
$$
y que las franjas prefijadas cumplan la selección de §2. Para cada $j$ se incluye como camino $W$ el óptimo inferior hacia $0$ desde la salida del ensayo inmediatamente anterior por $Y_{t_+}$ si hay tal ensayo. En efecto (Espacio) deja el aumento anterior antes de $.2$ del siguiente. La selección se entiende por las propiedades indicadas y puede ser determinista por primera elección en un orden fijo. En particular $X$ evita todas las franjas y cada continuación elegida desde $Y_{t_+}$ hacia $0$ evita todas las posteriores. Se escribe $t_\pm(j)$ para las fechas de la franja $j$.

Denotamos por $\mathcal O$ los relojes fuera de la unión de las franjas. Sea $\widehat E=\{\mathbb P(E\mid\mathcal O)>0\}$. Entonces
$$
                 \mathbb P(E)\le\mathbb P(\widehat E)
                          \prod_j C_* 2^{-w_j/2}.
 \tag{Cobro}
$$
Para probarlo, en el problema hacia $0$ prohibimos las franjas **posteriores** a la presente. Usamos los dos máximos con esas prohibiciones, uno $F_0$ evitando también la franja presente, otro $F_1$ con permanencia en ella de $t_-$ a $t_+$. En $E$ se tiene $F_0=F$ por $X$. Se tiene $F_1\le F_0$ y hay un testigo para $F_1$ de valor al menos $F_0-2^{-w_j} B_j$ que permanece en el tercio central, con la condición sobre sus pasos efectivos del §2. Basta tomar $Y$ hasta $t_+$, después la continuación inferior hasta $0$. Su pérdida es $D(t_+)\le D_j$. Para todas las listas se usa la misma ancla determinista anterior al rango de (Zona) ampliado, por [A] §3.2.

Estas condiciones sobre $F_0,F_1$ y el testigo se ensayan sin las demás condiciones de $E$. Se exige $F_0$ finito. No usan los relojes de las franjas posteriores. Fijados todos los relojes fuera de la presente, el umbral $F_0$ está fijado. Dentro de ella se aplica [anticoncentración §§2–3,6](#capitulo-6) como en [estabilidad §5](#capitulo-10). Se reemplaza cada una de las $O_{r,\alpha}(m_w^{5/3})$ cajas disponibles en su clase con probabilidad $1/m_w$. Se elige $w_0$ grande para que quepan las cajas. La mejora de un paso efectivo moderado produce una ganancia $\ge B_{s_w}>2^{-w}B_j$, con probabilidad de algún éxito $\ge p_0>0$ sobre el testigo. Se conserva el resto del camino y $F_1$ cruza $F_0$. El evento $F_1>F_0$ es creciente en estos relojes. Por la distancia de variación el costo de la prueba es a lo sumo $C m_w^{-1/6}\le C_*2^{-w/2}$. La constante no depende de la geometría fuera de la franja ni del número de prohibiciones futuras. Como se evita una franja exigiendo permanecer fuera en ambas posiciones de cada salto, no se mira ningún reloj de su interior.

Integramos primero la última franja, después la penúltima, etc., quedándonos siempre con $\mathbf1_{\widehat E}$ y las pruebas de índices menores, que son medibles fuera de lo que se integra. Esto prueba (Cobro). Aplicar directamente un producto de cotas condicionales en ambos lados habría sido injustificado.

### 4. Recuperación en orden inverso

Para cada exterior de $\widehat E$ salvo conjuntos nulos, tomemos una realización admisible de los interiores que da $E$. Basta razonar para cada realización original y después usar probabilidades condicionales, sin elegir un representante medible. En esta realización nos referimos a los caminos y datos como **originales**. Sustituimos las $k$ franjas por rellenos frescos independientes. Por §2, con probabilidad condicional al menos $p^k$ se obtienen todos los éxitos de [relleno](#capitulo-12) en las losas respectivas. En el argumento que sigue se usan esos éxitos, incluidos los del final del §2 de dicha nota. En la entrada de cada ensayo $j$, la alteración de todo el perfil tiene norma sup a lo sumo
$$
 (M+14 C)\sum_{i<j\text{ elegido}} B_i\le B_j
 \tag{Presupuesto}
$$
tomando $H$ grande por la progresión geométrica. La cota usa la contracción y las comparaciones para la entrada original, con la misma ancla.

Se conocen en el nuevo ambiente sólo las escalas y los enteros $l_j,w_j$, además de los destinos iniciales. Vamos a mostrar que la lista de posiciones y tiempos de las franjas pertenece a una lista calculable de a lo sumo
$$
                         \prod_j C_2\,2^{l_j}
 \tag{Listas}
$$
posibilidades. Al elegir una rama del procedimiento en la franja mayor se usan luego todas las franjas ya halladas en esa rama, aunque todavía no se conozca si fueron realmente las sustituidas.

**Problemas de recuperación.** Para el último ensayo los destinos son $0,n$. En general, una vez adivinadas las franjas superiores, en el ensayo $j$ usamos como primer problema el destino $0$ evitando todas las franjas adivinadas, con su premio completo en los demás lugares. Como segundo problema, si existe un siguiente ensayo $j'$, se usa una fila determinista en $t_-(j')$ cuya coordenada transversal está a $2rR_{j'}$ a la derecha del centro de la franja $j'$, redondeada al entero de fila inmediato superior. No se imponen restricciones al segundo problema. Su horizonte termina al comenzar la losa siguiente. Si falta acceso en alguna consulta se descarta esa rama de la enumeración.

Afirmamos lo siguiente sobre la rama de elecciones verdaderas.

* En el ambiente original, el ganador del primer problema sigue siendo $X$ y el valor sigue siendo $F$. El segundo ganador original coincide con $Y$ hasta la fracción $.3$ del ensayo siguiente, en particular hasta después de la fracción $.9$ del ensayo actual. Esto es la estabilidad hacia el pasado en $t_-(j')$, pues el destino auxiliar está dentro del radio $20rR_{j'}$ y a la derecha de $Y$ allí. Para el ensayo mayor se usa $Y$ directamente.
* En la salida $t_+(j)$, para los sitios a distancia $\le10rR_j$ del centro, las continuaciones inferiores originales hacia $0$ desde esos sitios coinciden desde $.8$ con la que parte de $Y_{t_+}$ hacia $0$, por estabilidad hacia el futuro. Por lo tanto evitan las franjas posteriores. Conservan el premio y la elección al imponer las prohibiciones. Los dos problemas cumplen (Salida) para la franja actual por §2, usando para el segundo la coincidencia de la rama original que se acaba de probar.
* En los relojes rellenados, **los datos futuros de los dos problemas de recuperación a partir de $t_+(j)$ son exactamente los mismos** que en los originales, incluidas las elecciones para los accesos posibles. En el primero todas las modificaciones posteriores ocurren dentro de regiones prohibidas. En el segundo no hay ninguna antes del destino. Así, por (Presupuesto), [relleno §2](#capitulo-12) obliga a ambos ganadores nuevos a visitar $K_j$, a tener sus puntas en $K_1$ durante la losa y a cobrar una marca común en la losa. No precisamos que esa marca esté en $K_j$.


**Cuándo se separan.** Sea $\tau=\min(0,u+2^{j+l_j})$. Es posterior a la fracción $.8$ y, si hay un ensayo siguiente, anterior al segundo destino. Desde $.8$ el primer ganador nuevo coincide con el óptimo inferior original hacia $0$ desde $Y_{t_+}$, pues la posición de salida está en la zona de estabilidad y el sufijo elegido es el mismo con las prohibiciones posteriores. En $\tau$ está estrictamente a la izquierda de $Y$ por (Ensayo) y $D(t_+)\le D_j$.

El segundo ganador nuevo, en cambio, está a la derecha de $Y$ en sentido amplio a tiempo $\tau$. Para el ensayo mayor es la estabilidad hacia $n$ desde la salida, pues la posición de salida está en el mismo vecindario. Para los otros, desde su posición nueva de salida consideremos en los relojes **originales** el óptimo inferior hacia $n$. Desde $.8$ coincide con $Y$ por la misma estabilidad. En el tiempo del destino auxiliar pasa por tanto a la izquierda de éste. El óptimo inferior desde esa posición de salida al destino auxiliar queda a la derecha en sentido amplio por orden de caminos con inicio común. Es precisamente la continuación del segundo ganador nuevo, ya que ese segmento no usa las sustituciones posteriores. La comparación se hace sólo hasta el destino auxiliar.

Las dos comparaciones valen desde $\tau$ hasta el segundo destino, incluida su época. En todo ese intervalo el primer camino está estrictamente a la izquierda de $Y$ y el segundo débilmente a su derecha. Se usa como separación observada $s'$ el supremo de los tiempos de coincidencia de los dos nuevos caminos hasta la época del segundo destino, descartando la rama si no se observó ninguno. Por el cobro común
$$
              t_-(j)\le s'\le\tau,\qquad
              0\le s'-t_-(j)\le 2^{l_j}S_j .
$$
Se pueden buscar estos caminos con el equilibrio ordinario nuevo, o desde una entrada común anterior al rango de tiempos de (Zona). Basta conservar las ramas del procedimiento con una separación observable en ese rango ampliado. En la rama verdadera la marca común en la losa garantiza esa separación.

**Cuenta.** La posición temporal inicial de la franja está en una lista de a lo sumo $2+\omega^{-1}2^{l_j}$ épocas de la malla global, leyendo $s'$. Para cada época basta mirar la posición del primer ganador nuevo en ella. El centro de la franja está a distancia a lo sumo $10rR_j$ de esa posición transversal, con paso de malla $rR_j/20$. Se retienen todas las posibilidades y se pasa al ensayo menor. Esto prueba (Listas). El procedimiento no usa la ubicación del centro original de la bifurcación, ni tiene que reconstruir los relojes anteriores a las sustituciones.

En particular, para escalas y niveles fijos, al sumar sobre las listas de franjas de malla que pueden intervenir,
$$
 \sum_{\text{franjas}}\mathbb P(\widehat E)
                    \le p^{-k}\prod_j C_2\,2^{l_j}.
 \tag{Recuperar}
$$
En efecto para cada lista fija sean $e=\mathbb P(E\mid\mathcal O)$ y $q$ la probabilidad condicional de que la enumeración la incluya en una realización ordinaria dado el mismo exterior. Con dos sorteos condicionales independientes, el argumento de recuperación da $e q\ge p^k e$. Luego $q\ge p^k\mathbf1_{\widehat E}$ y la probabilidad ordinaria de inclusión es al menos $p^k\mathbb P(\widehat E)$. El procedimiento es el mismo para todas las listas. Se suma y se usa (Listas) por realización, incluso si se cuenta toda la malla numerable. El desempate y las lecturas en conos finitos permiten las elecciones medibles. Si se incluye una rama imposible en una enumeración, se le exige igualmente el tope de opciones calculado desde una separación observada.

### 5. Selección de escalas

Fijamos $w_*$ grande respecto de $w_0$ y de las constantes finales de §§3–4. El entero $H$ de (Espacio) se escoge una vez y puede suponerse al menos seis. Ni $H$ ni las constantes de los costos en (Cobro) y (Recuperar) dependen de $w_*$. Supongamos que hay más de $\eta N$ índices en $[aN,bN]$ con $D_j<2^{-w_*-2}B_j$. Para $n$ grande los índices correspondientes cumplen $1+D_j\le2^{-w_*}B_j$. En todo el rango hasta $J_*$ consideramos los índices regulares que cumplen esta última cota. Hay más de $(\eta-\epsilon)N$.

Dividimos el rango completo en grupos máximos consecutivos con $D_j$ constante, incluyendo los índices descartados en la prueba de regularidad. En cada grupo que contenga algún índice regular con la cota, tomamos el **último** de ellos y ponemos
$$
             w_j=\left\lfloor\log_2\frac{B_j}{1+D_j}\right\rfloor.
$$
Si el grupo tiene $m$ índices regulares con la cota, $w_j\ge w_*+\lfloor(m-1)/3\rfloor\ge m/3$, pues dentro del grupo la razón crece por $2^{1/3}$ a cada paso. Así la suma de los $w_j$ tomados es al menos $(\eta-\epsilon)N/3$.

Para cada elegido se toma $l_j$ como el número de pasos hasta el primer índice con valor estrictamente mayor. En el grupo final, si se eligió un índice suyo, se usa como extremo $\lceil(3/2+\epsilon)N\rceil+1$, de modo que $\tau=0$ por (Zona). Dentro de un grupo seleccionado, detrás del último índice tomado sólo hay irregulares porque la razón allí sigue aumentando. En particular
$$
                \sum (l_j-1)\le3\epsilon N+3.
$$
Descartamos los grupos con $l_j>w_j/16$. Si $w_*\ge32$, esto elimina peso a lo sumo $32(3\epsilon N+3)$, ya que allí $w_j<32(l_j-1)$. Fijando desde el comienzo $\epsilon<\eta/2000$ además del margen de §2, para $N$ suficiente queda una suma de al menos $\eta N/5$. Esta eliminación **precede** a la elección de la clase espaciada. Se enumeran los grupos restantes en orden y se toma la clase de su número de orden módulo $H$ con mayor suma de $w_j$. Hay al menos $H-1$ grupos intermedios entre elegidos consecutivos de esta clase. Esto asegura (Espacio), incluida la holgura después del aumento. La suma seleccionada es al menos $\eta N/(5H)$.

Las franjas requeridas para esa lista existen por §2, ahora de menor a mayor índice. En particular (Ensayo) asegura la separación del rival del ensayo anterior antes de buscar la franja siguiente. Para cualquier lista de índices y niveles, uniendo ya sobre las franjas, (Cobro) y (Recuperar) dan la cota
$$
                 \prod_j C_3\,2^{l_j-w_j/2}
                 \ \le\ \prod_j C_3\,2^{-7w_j/16}.
$$
Se retira el factor $2^{-\sum w_j/8}\le2^{-\eta N/(40H)}$. La unión restante se acota por
$$
         \left(1+\sum_{w\ge w_*} C_3 w\,2^{-5w/16}\right)^{2N}
$$
contando incluso todos los subconjuntos del rango, y a lo sumo $w$ retrasos por nivel. Tomamos $w_*$ suficientemente grande para que el producto sea $O(n^{-\kappa})$ con $\kappa>0$. Al agregar los fallos de regularidad y de (Zona) se concluye (Cambio) con $\delta=2^{-w_*-2}$. La elección de $\epsilon$ no necesita conocer el valor de $H$, que puede depender de las constantes obtenidas después de fijar $\epsilon$.

<a id="capitulo-14"></a>

## 14 · El peso de un contacto domina una separación elegida

[Nota original](inversa.md) · [Índice](#índice-de-la-demostración)

Supongamos (CU) y usemos las convenciones de [palabra marcada](#capitulo-9) y [contactos §1](#capitulo-3). Aquí el paso de una separación a un contacto es exacto y no cuesta la densidad de (Palabra).

En una losa finita con entrada entera cualquiera, considérese una marca real en $j=i+1$ que separa los óptimos elegidos a dos destinos ordenados $a<b$, en el sentido siguiente. Justo antes ambos caminos elegidos están en $i$. Justo después el dirigido a $a$ permanece en $i$ y el dirigido a $b$ está en $j$. Se elige la trayectoria inferior en empates. Se retira la marca real y se evalúan $I_{ab},B_{ab}$ en el ambiente sin ella, con arista $(i,j)$ en ese tiempo. Entonces
$$
        \boxed{\qquad B_{ab}\ge1,\qquad I_{ab}\ge1/2.\qquad}
 \tag{Borrar}
$$
El argumento también vale para dos terminales con precios enteros en un mismo corte siempre que se verifique la separación indicada y que un empate para el segundo destino prefiera el sitio $i$ a $j$.

En efecto sean $h$ las alturas sin centrar antes de la marca, $P,Q$ los premios futuros a los dos destinos y $F',G'$ los valores **con** ella. Entonces
$$
 h_i\ge h_j,\quad F'=h_i+P_i,\quad G'=1+h_i+Q_j,\quad
 P_i\ge1+P_j,\quad Q_i<1+Q_j .
$$
La primera desigualdad usa el predecesor elegido en la marca y la última el sitio elegido inmediatamente después. Se permiten $P_j,Q_i=-\infty$. Como los premios y las alturas de OSBD son enteros, $1+Q_j-Q_i\ge1$. Con $f=1+(h_{i-1}-h_i)^+$ la altura tras la prueba en $i$ es $h_i+f$. Los vectores de [contactos](#capitulo-3) en el ambiente sin la marca satisfacen
$$
         X_a=f,\quad d_a=0,\qquad
         X_b=(f-(1+Q_j-Q_i))^+\le f-1,\quad d_b=f-X_b .
$$
Basta usar que el vector $h^j$ de esa nota en los dos destinos es $(F',G')$. Así $B_{ab}=f-X_b$ e $I_{ab}=(f^2-X_b^2)/2$. Esto prueba (Borrar), incluida la igualdad $P_i=1+P_j$.


**Consecuencia de Mecke.** Sea $\mathcal C$ un conjunto determinista de aristas y tiempos de la losa, y para cada uno de sus puntos una prueba no negativa $U(i,t,\omega)$ en la configuración sin la marca. Sea $\omega\setminus j_t$ el ambiente que omite la marca de $j$ a tiempo $t$. Bajo relojes independientes de tasa uno,
$$
 \int \mathbb E\sum_{i:(i,t)\in\mathcal C} I_{ab}(i,t) U(i,t,\omega)\,dt
 \ \ge\ \frac12\,\mathbb E
        \sum_{\substack{(i,t)\in\mathcal C:\\
             j_t\ \mathrm{separa}}} U(i,t,\omega\setminus j_t).
 \tag{SeparacionInterior}
$$
Se aplica Mecke en $j=i+1$ y (Borrar) a cada término. La versión con $B_{ab}$ usa factor uno. El cálculo se puede condicionar en todos los relojes exteriores a una región determinista que contenga los sitios de inserción $j_t$ consultados, manteniendo cualquier entrada fijada antes de la losa y datos futuros exteriores. Para la ley ordinaria se toma un ancla anterior y se quita el horizonte como en (Palabra). Hacia dos destinos fijos de la misma realización, con el desempate indicado hay a lo sumo una separación por consistencia. En equilibrio bilateral existe casi seguramente por (DosOrigenes). En particular la integral de $I$ sobre un conjunto de aristas y tiempos es al menos la mitad de la probabilidad de que la separación caiga en él.

Esta dirección aprovecha la elección de predecesores. En [predicción del bit §11](../prediccion_bit.md) se contaba la desaparición de **todo** origen óptimo común, lo que imponía una desigualdad estricta adicional. Aquí basta reconocer la separación elegida.

<a id="capitulo-15"></a>

## 15 · Imponer premios localizados en una losa breve

[Nota original](premios_locales.md) · [Índice](#índice-de-la-demostración)

**Propósito.** Se construye un evento de probabilidad positiva uniforme en los relojes de OSBD en que se pueden cobrar premios de tamaño prescrito en una o dos regiones separadas. Se consigue un cobro común para cada pareja de caminos que obtienen casi todo el premio en la misma región. No hace falta conocer la densidad de una ley límite.

Suponemos (CU) uniformemente en un compacto interior $K$. Usamos la coordenada transversal respecto de una característica, en unidades de $R=S^{2/3}$, y los premios centrados físicos en unidades de $B=S^{1/3}$. En esta página $x,y$ son coordenadas **ya divididas por $R$**, $U$ el premio de un camino **dividido por $B$** y $D$ la oscilación de su coordenada transversal en las mismas unidades de espacio. Las traslaciones y las fases fraccionarias son arbitrarias deterministas. En una losa de duración $\sigma S$ se trata de todas las trayectorias que atraviesan la losa. Usamos $\xi=1/20$.

### 1. Enunciado

Existe $H_0$ fijo según $K$ con la siguiente propiedad. Dados
$$
  H_{\max}\ge H_0,\quad L\ge1,\quad 0<\varepsilon<1/10,\quad
             A\ge1,\quad 0<r<1,\quad 0<\pi<1,
$$
consideramos uno o dos centros en $[-A,A]$ separados por al menos $10r$ y una asignación de valores $H_i\in[H_0,H_{\max}]$ a los centros. Para **todo** $\sigma$ suficientemente pequeño y $S$ suficientemente grande según $\sigma$ existen un evento $E$ de sólo los relojes en los radios $r$ de los centros y un evento $G$ de la losa completa tales que
$$
                \mathbb P(E)\ge p>0,\qquad
                \mathbb P(G^c\mid E)\le\pi .
 \tag{Premios}
$$
El número $p$ puede depender de los parámetros fijos y de $\sigma$, sin depender de $S$, centros, alturas ni $\rho$. En $E\cap G$ se cumplen estas condiciones.

* Cada camino pertenece a una de dos clases. Si es activo en $i$, permanece en el radio $r$ de ese centro y tiene $U\le H_i+\varepsilon$. Si es inactivo, tiene
$$
             U\le\varepsilon(1+|x|)^\xi-L D
 \tag{Inactivo}
$$
para su extremo inicial $x$. La cota con el extremo final también vale.
* Para cada centro hay un camino activo con $U\ge H_i-\varepsilon$.
* Dos caminos activos en el mismo centro $i$, ambos con $U\ge H_i-1$, cobran al menos una marca común. Tanto la clasificación activa como la intersección para esos caminos se pueden verificar con los relojes en el radio $r$ de $i$.

La distinción local del último punto se usa como sigue. En dos ambientes con los mismos relojes en esos radios y el mismo evento $E$, las conclusiones sobre cobros comunes incluyen las parejas formadas por un camino de cada ambiente si se dan los éxitos $G$ en ambos. La asignación $H_i$ y los parámetros de la construcción se mantienen iguales en ese uso.

### 2. Un componente de altura grande o pequeña

Dividiremos la losa en una cantidad fija de componentes muy breves separados por conectores. Un componente dura $\alpha S$, con $\alpha$ positivo muy pequeño. En este apartado trabajamos con un solo centro y un radio auxiliar $b>0$ mucho menor que $r$. Sea el núcleo la banda de radio $b/10$ y la banda de control la de radio $b$.

Sea $p_l$ la probabilidad de un camino de premio $U\ge l$ contenido en el núcleo y $q_l$ la de uno de ese umbral con las dos puntas en la banda de control. Para cualquier lista finita de $l>0$ fijos, para $\alpha$ suficientemente chico y $S$ suficientemente grande según $\alpha$, por [relleno §1](#capitulo-12), (Costos), se tiene
$$
 e^{-C_0 l^{3/2}/\sqrt\alpha}\le p_l\le q_l
                 \le e^{-d_0 l^{3/2}/\sqrt\alpha},\qquad
                         q_l\le C_1 p_l .
$$
El argumento allí con $l\ge1$ sirve para todo $l>0$ fijo, pues el umbral en unidades propias $l/\alpha^{1/3}$ se hace grande. Para el máximo con las puntas en la banda de control, la ocurrencia disjunta tiene probabilidad $\le q_l^2$ por [coalescencia §2](#capitulo-8). Así, para cada $l_0>0$ fijo, se puede tomar un $J\in[l_0,C_2 l_0]$ tal que
$$
                  q_J^2+q_{C_3 l_0}=o_\alpha(1)\,p_{1.2J}.
 \tag{Eleccion}
$$
Las constantes $C_2,C_3$ son uniformes, incluso en $l_0$ y $b$, aunque los umbrales para $\alpha,S$ sí dependen de ellos. En efecto se usa la lista geométrica de razón $1.2$ de la prueba de (Costos) con $d_1$ proporcional a $l_0^{3/2}$. Se toma luego $C_3$ suficientemente grande según $C_2,C_0,d_0$. La notación $o_\alpha(1)$ indica que primero se toma $S$ grande y la cota se puede hacer arbitrariamente pequeña con $\alpha$.

Imponemos inicialmente sólo el suceso creciente del núcleo a nivel $1.2J$. Dentro de la banda de control definimos $V$ como el máximo de $U$ sobre caminos contenidos en ella que **visitan el núcleo**. En ese suceso $V\ge1.2J$. Salvo una fracción $o_\alpha(1)$ de su probabilidad, $V\le C_3 l_0$ y no hay dos caminos contenidos en la banda con cobros disjuntos que alcancen $J$ cada uno. Por (Eleccion) y una partición del rango de $V$, para cada precisión $\lambda>0$ se puede pedir todo esto y
$$
                       v_*\le V\le v_*+\lambda
$$
para algún $v_*\in[1.2J,C_3 l_0]$ determinista, conservando al menos una fracción $c_{\lambda,l_0}>0$ de $p_{1.2J}$. El evento es local a la banda de control. Se puede elegir la primera de las opciones de una lista finita que tenga la masa pedida. Todas las estimaciones se pueden hacer para centros deterministas, sin requerir que la elección de $J$ sea la misma en distintas fases de la malla.

Para el primer componente tomamos $l_0=20$. Su premio representativo $v_*$ supera su nivel $J$ en al menos cuatro. Tomamos $H_0>20C_3+2$. Para los componentes pequeños tomamos $l_0=\varepsilon/(100C_3)$, de manera que cada premio representativo sea positivo, al menos $1.2 l_0$ y a lo sumo $\varepsilon/100$. También admitimos omitir un componente pequeño en alguno de los centros. En ese caso pedimos solamente un puente de premio $U\ge-\lambda$ entre los dos sitios de sus puntas más próximos al centro, confinado a la banda de control. Su probabilidad es al menos $1/2$ por (Pu), acceso y (Tubo) de [anticoncentración](#capitulo-6), a $\alpha$ pequeño con los demás parámetros fijos. No se designa núcleo para el componente omitido en ese centro.


### 3. Composición de los componentes

Usamos $m$ componentes, el primero grande y $m-1$ pequeños, con $m\ge2$ suficientemente grande para que $(m-1)1.2l_0>H_{\max}$ con el $l_0$ pequeño. El número de trozos contando los conectores intermedios es $d=2m-1$. Elegimos $\lambda>0$ tan pequeña que $d\lambda\le\varepsilon/100$. Los conectores tienen duración $(\sigma-m\alpha)S/(m-1)$, con $\alpha\le\sigma/(2m)$. Tomaremos $\sigma$ chico, después $b$ chico, después $\alpha$ chico y por último $S$ grande. En los conectores exigimos en $E$ que se puedan unir todas las parejas de la banda de control de cada centro con pérdida a lo sumo $\lambda$, permaneciendo dentro de su radio $r$. La probabilidad de cada exigencia es al menos $1/2$. Basta tomar $b$ mucho menor que $(\sigma/(2m))^{2/3}$. Por [G] §14.1 y acceso el déficit simultáneo en unidades de altura de cada conector es ajustado. Su unidad de altura dividida por $B$ es $O(\sigma^{1/3})$. El confinamiento se obtiene por (Tubo) en las dos parejas extremas como en [anticoncentración §1](#capitulo-6), tomando $\sigma$ suficientemente chico según $r$.

Para cada centro elegimos los representantes de §2 en todos los componentes. Después del primero, tomamos los componentes pequeños sucesivos hasta que la suma de representantes iguale o supere $H_i$, omitiendo los demás. La suma queda entre $H_i$ y $H_i+\varepsilon/100$. Se hace por separado para los dos centros, si los hay. Las reglas de tiempos y los valores representativos pueden fijarse antes de pedir las alturas $H_i$. La intersección de los sucesos elegidos en los componentes y de las conexiones es $E$. Los dominios son disjuntos salvo extremos deterministas y la probabilidad es al menos una constante positiva por §2. En $E$ concatenamos los ganadores de $V$ de los componentes elegidos y los puentes designados de los omitidos a través de las conexiones pedidas. El premio es $\ge H_i-d\lambda$. El camino permanece en el radio $r$ y visita al menos el núcleo del primer componente.

### 4. Control del complemento de los núcleos

Precisamos $G$ y sus costos. Elegimos una pérdida de error $e>0$ suficientemente pequeña y una penalización $L'$ suficientemente grande según $m,L,H_{\max},A,\varepsilon,r$, con las condiciones explícitas del §5. Queremos en cada trozo el siguiente control para cada camino que no visite los núcleos que se han designado en ese trozo,
$$
                     U\le e(1+|x|)^\xi-L'D ,
 \tag{Fondo}
$$
con ambos convenios para la punta de referencia. En un conector no hay núcleos. Por (Trayecto) de [coronas §1](#capitulo-11) en un trozo de duración $sS$ con $s$ fijo chico, en unidades de la losa total de referencia $S$ la cota disponible es
$$
       C V_0\,s^{1/3-2\xi/3}(1+|x|)^\xi-k s^{-1/3}D
$$
con $V_0$ de momentos uniformes. En los conectores se hace el fallo tan chico como se necesite tomando $\sigma$ chico. El condicionamiento en sus éxitos locales cuesta un factor a lo sumo cuatro por conector.

Dentro de cada componente reemplazamos provisionalmente los relojes de los núcleos designados por otros ordinarios independientes. Condicionalmente en el evento $E$, la ley del fondo así completado tiene densidad acotada por una constante independiente de $\alpha,\sigma,b,S$. En efecto, en cada componente y centro no omitido, al olvidar la restricción adicional del máximo y la de cobros disjuntos queda sólo el suceso de probabilidad $p_{1.2J}$ del núcleo, independiente de todos los relojes restantes. Se pierde a lo sumo $c_{\lambda,l_0}^{-1}$ en el condicionamiento. Para los omitidos basta un factor dos. Estos argumentos se pueden aplicar por separado en cada trozo. En el fondo ordinario completo vale (Fondo) salvo un fallo tan chico como se necesite al tomar $\alpha$ chico. Por lo tanto vale para todos los caminos que evitan los núcleos designados en el componente original, salvo un fallo condicional igualmente pequeño. Se puede definir la prueba de éxito directamente por la desigualdad en esos caminos, sin retener el fondo auxiliar.

Falta controlar en cada componente los caminos que visitan algún núcleo designado y tienen oscilación $D\ge b/2$. Les exigimos (Fondo) también. El costo ordinario de un fallo es $\le C_b e^{-d_b\alpha^{-2/3}}$ a $\alpha$ chico. En efecto una oscilación entre $a$ y $2a$, $a=2^k b/2$, $k\ge0$, que visita uno de los núcleos limita el inicio a $O(1+a\alpha^{-2/3})$ celdas de ancho $R_{\alpha S}$ alrededor de ese centro. La cota que se quiere es inmediata si $U\le-2L'a$. En caso contrario el premio en unidades del componente es $\ge-2L'a\alpha^{-1/3}$ y la oscilación en unidades propias es por lo menos $a\alpha^{-2/3}$. Se aplica (ModuloCamino) con parámetro $k' a\alpha^{-2/3}$ y se suma en las celdas y en $k$, tomando $\alpha$ suficientemente chico según $L'$ y $b$. Al condicionar en los sucesos locales del componente se pierde a lo sumo $C\exp(C'/\sqrt\alpha)$ por (Costos), incluso si hay dos núcleos. El fallo sigue siendo arbitrariamente chico.

Por unión estas exigencias simultáneas dan $G$ con $\mathbb P(G^c\mid E)\le\pi$ para las elecciones en el orden indicado. Todo trozo que no está cubierto por la cota (Fondo) en esta clasificación visita un núcleo, tiene oscilación menor que $b/2$, está en la banda de control de ese centro y tiene premio a lo sumo $v_*+\lambda$ del componente correspondiente. Diremos que es un cobro localizado. La clasificación de trozos por visita y oscilación no depende de ningún reloj añadido.


### 5. Suma y marca común

Se declara activo en $i$ cualquier camino enteramente en su radio $r$ que tenga algún cobro localizado en ese centro. Los demás son inactivos. Sea $D_b$ la suma de las oscilaciones de los trozos sometidos a (Fondo). La oscilación de la trayectoria completa satisface $D\le D_b+mb$. Escribimos
$$
             M_0=2(H_{\max}+\varepsilon)+2 .
$$
El total de los mayorantes en los cobros localizados es a lo sumo $M_0$, por la elección de los representantes. Fijamos
$$
 L'\ge 10L+100(M_0+1)/r,\qquad
 d e (3+A)^\xi\le\min(\varepsilon/100,1.2l_0/10),\qquad
                 de\le\min(1,\varepsilon/100)
$$
usando el $l_0$ pequeño y $mb\le r/10$. En $E\cap G$ los ganadores de $V$ usados en §3 tienen oscilación $< b/2$ por (Fondo) y la cota inferior $1.2l_0$. Luego la concatenación del §3 es activa.

Para un camino activo en $i$ sólo hay cobros localizados en $i$. Aun omitiendo todos los términos negativos, su premio es a lo sumo $H_i+\varepsilon/100+d\lambda+de(3+A)^\xi\le H_i+\varepsilon$. Si alcanza $H_i-1$, tiene que cobrar en el componente grande de ese centro y hacerlo a nivel al menos $J$. En efecto de faltar ese aporte, o de ser menor que $J$, se perderían al menos cuatro frente a la suma de representantes, salvo el error ya acotado. Por la condición de §2 en este componente se obtiene el cobro común de cualquier pareja, incluso entre dos ambientes que comparten los relojes locales.

Para un camino sin cobros localizados, $D_b\ge D$, y se suma (Fondo) usando $|x'|\le |x|+D$ en cada punta intermedia. Basta $(1+|x|+D)^\xi\le (1+|x|)^\xi+1+D$ para obtener (Inactivo). Si tiene un cobro localizado y es inactivo tuvo que abandonar el radio $r$ de ese centro, luego $D\ge r-b$ y $D_b\ge D-mb\ge 3D/4$. Ahora
$$
 U\le M_0+de[(1+|x|)^\xi+1+D]-3L'D/4
          \le \varepsilon(1+|x|)^\xi-LD .
$$
Las mismas cotas valen con el otro extremo. Esto concluye (Premios).

**Uso condicional.** Dada una región de relojes que contenga los radios $r$ de los centros, se puede condicionar en su exterior dentro de la losa. El costo de $E$ no cambia, y salvo probabilidad exterior $\le\sqrt\pi$ el fallo condicional de $G$ dado también $E$ es a lo sumo $\sqrt\pi$, por Markov. Para opciones finitas de centros y alturas basta una unión. Se admiten además dos exteriores en los que se imponga el mismo evento local compartiendo el interior y acoplando por identidad en la región común, con cada marginal ordinaria condicional. Para los dos fallos se usa la suma. No se afirma el control para cada valor arbitrario del exterior.

<a id="capitulo-16"></a>

## 16 · Datos exteriores en una sucesión de cajas anidadas

[Nota original](datos_exteriores.md) · [Índice](#índice-de-la-demostración)

Se mantienen (CU), $\rho$ en un compacto interior, $c=v'(\rho)$, $v=v(\rho)$ y los destinos $0,n$ en el presente. Usaremos tanto la ley ordinaria como $\nu_n$ de [palabra marcada](#capitulo-9). En todo el argumento las constantes de las probabilidades son locales en la pendiente.

### 1. La partición y las condiciones

Con $N=\log_2 n$, usaremos por concreción los índices
$$
    \mathcal J=\{j\in\mathbb Z:N/4\le 3j\le N/2\}.
$$
A cada $j$ corresponden
$$
 S=8^j/c,\qquad R=S^{2/3},\qquad B=S^{1/3},\qquad w=c^{2/3}.
$$
La partición en $(t,x_{\text{físico}}-ct)$ tiene lados $S,4^j=wR$ con bordes en sus múltiplos enteros, intervalos cerrados a la izquierda y abiertos a la derecha. Se asigna al punto marcado la celda de $(u,i-cu)$. Si $C$ es una celda con centro $(t_C,x_C)$ usamos coordenadas
$$
       s=(t-t_C)/S,\qquad x=(x_{\text{físico}}-ct-x_C)/R.
$$
Los centros físicos $ct_C+x_C$ son enteros a $j\ge1$. Por eso el traslado entre dos celdas al mismo índice y la misma pendiente conserva exactamente la malla de sitios, las actualizaciones y las subdivisiones en celdas de cualquier índice inferior positivo. Hay $w\ge w_*>0$ uniformemente.

Para $W\ge2$ fijo, sea $U_C$ el dominio de relojes $|s|\le2,\ |x|\le W$. Esos dominios se anidan a lo largo de una descendencia, aunque los de celdas vecinas pueden intersectarse. Se revelan la celda y **todos los relojes fuera de $U_C$**. Para una celda determinista denotamos esa última información por $\mathcal O_C$. Los bordes a tiempos fijos no llevan marcas casi seguramente, y las fronteras inclinadas deterministas tampoco lo hacen en esta familia numerable. Los ensayos de visita o de evitación de un recinto se hacen con ambas posiciones en los saltos.

Cuando el corte superior $s=2$ es anterior al presente, usando el centrado de [coronas](#capitulo-11) en unidades de $B$, sean

* $f(x)$ la altura de entrada en $s=-2$, restándole su valor en $x=0$,
* $P(x),Q(x)$ los premios futuros hacia $0,n$ desde $s=2$, restándole a cada lista su valor en $x=0$ cuando esos valores sean finitos.

Los tres datos son exteriores. Los premios de parejas en la caja se suman con su centrado afín en las mismas unidades, con $-\infty$ sin acceso. Al comparar resultados de inserciones con el mismo exterior, las constantes restadas se mantienen.

Fijada una tolerancia $\eta>0$ suficientemente pequeña, diremos que se tiene la **frecuencia requerida** si bajo $\nu_n$ fuera de probabilidad $O_{K,q}((\log n)^{-q})$ para todo $q>0$, el requisito se cumple en las celdas del punto marcado para todos los índices de $\mathcal J$ con a lo sumo $\eta N$ excepciones. Para la ley ordinaria la formulación correspondiente usa el punto de separación y una probabilidad de fallo $O_K(n^{-\kappa})$, $\kappa>0$. El presupuesto de excepciones se puede dividir entre un número fijo de pruebas.

**Datos de entrada y salida.** Existen $D\ge2$ y $d>0$ pequeño con la siguiente propiedad. Fijada una precisión $\lambda>0$ suficientemente pequeña respecto de $d$, se puede fijar $\zeta>0$ y una malla finita de puntos en $[-D,D]$ para que con la frecuencia requerida se cumpla lo siguiente.

1. El corte superior es anterior al presente y los tres datos en cero están definidos. Para todo sitio
$$
            |f(x)|,\ P(x),\ Q(x)\ \le D(1+|x|)^{3/4}.
$$
Los caminos desde la entrada que evitan $U_C$ dan para ambos destinos, con sus respectivos precios, valor $\le D$.
2. Hay dos puntos de malla $p<q$ con $q-p\ge d$. En radios $\zeta$ de cada uno ambas listas de salida son finitas, tienen módulo $\le D$ y oscilación $\le\lambda$. Se usan como sitios centrales los más próximos a los puntos de malla, resolviendo redondeos por la izquierda. En ellos
$$
                P(p)-Q(p)-P(q)+Q(q)\ge d.
 \tag{Puertos}
$$

La malla y las constantes anteriores se pueden usar para **cualquier** $W\ge2$. Esto se entiende en cuanto a la cota para el camino que evita la caja, que sólo mejora con $W$.

### 2. Justificación de los datos

Trabajamos primero en la ley ordinaria, con punto $(i,u)$ de separación. Podemos usar (Zona) de [cambio de destino](#capitulo-13) y centros deterministas $(i,\lfloor u\rfloor)$ en volumen polinómico. El mismo argumento cubre **todas** las celdas de un índice que contengan un punto de fila $i$ a tiempo entre $u$ y $u+1$. Para cada centro hay una cantidad acotada de tales candidatos a priori, tomando la fila fija y tiempo en $[\lfloor u\rfloor,\lfloor u\rfloor+2]$. Su centro está a distancia temporal $\le S/2+2$ y transversal $\le wR/2+2$ del centro determinista.

Aplicamos (Cambio) en el rango $[N/4,N/2]$. El tiempo del corte superior está al menos $8^j$ después de la separación, y queda más de $2S$ hasta el presente para todo $n$ suficientemente grande en (Zona). Por monotonía y la comparabilidad de unidades, salvo las excepciones permitidas el déficit de continuar a $0$ desde la posición de $Y$ en el corte superior es al menos $d_0 B$, $d_0>0$. Aquí $Y$ es la rama derecha. La rama izquierda $X$ tiene déficit cero hacia $0$ en ese corte. El déficit hacia $n$ desde $X$ es no negativo. La diferencia de $P-Q$ entre $X$ e $Y$ es la suma de esos dos déficits dividida por $B$, con margen $d_0=\delta\min_{\rho\in K}c^{1/3}$ por (Cambio), una vez comprobados los accesos.

Por [coronas §§2–3](#capitulo-11) se tienen (Entorno) en los cortes $s=-2,2,3$ y (ControlCamino) para las dos ramas desde la separación hasta $s=3$. Se puede usar el índice diádico $3j+k_0$ con $k_0$ fijo bastante grande según el mínimo de $c$ para incluir el intervalo, cambiando unidades por factores acotados. Así las posiciones de ambas ramas a las fracciones citadas posteriores a la separación están en un compacto determinista. Se elige una ventana $[-D_0,D_0]$ que las contenga con margen y también al cero.


En el tramo de $2$ a $3$ se pide la cota uniforme de premios sobre las parejas en la ventana, con acceso. Es una prueba en corona positiva como en [coronas §3.1](#capitulo-11) para cada uno de los candidatos de celda, pues el tramo queda entre dos fracciones positivas fijas de $8^j$ desde el centro determinista. Siguiendo a cada rama desde $s=3$ se obtiene que, en $[-D_0,D_0]$, toda altura de equilibrio al corte $2$ más el premio futuro a cada destino difiere en a lo sumo una constante del máximo respectivo. En efecto el costo de llegar a la posición de la rama en $3$ y las variaciones de las alturas en $2$ están acotados. En particular hay acceso. Restando el premio desde cero se obtienen las dos cotas globales superiores por (Entorno) en $2$, pues el puntaje en cualquier sitio está por debajo de su máximo. También se obtiene una cota absoluta en el compacto, y los dos máximos completos desde $f$ con los precios normalizados están acotados por arriba por (Entorno) entre los cortes $-2$ y $2$. Esto último da el requisito de evitación.

En la misma ventana todos los óptimos hacia los destinos desde $s=2$ tienen déficit acotado para la altura de equilibrio y por eso llegan a $s=3$ en un compacto más grande por (ControlCamino). Entonces los dos premios desde $s=2$ se pueden evaluar con esa restricción del extremo en $3$. Se pide el módulo espacial de [G] sobre esos puentes como otra prueba en corona positiva. Por máximo sobre la lista común, ambas funciones tienen en el compacto el mismo módulo superior. Primero se pide una oscilación menor que $d_0/8$ a un radio fijo pequeño. Esto separa las posiciones $X,Y$ en el corte en al menos ese radio. Luego se fijan $d$ y $D$, después la precisión $\lambda$, y se pide una oscilación $\le\min(\lambda,d_0/8)$ a otro radio fijo según esa precisión. Tomando una malla fija suficientemente fina y $\zeta$ suficientemente chico se obtienen las dos posiciones de malla y (Puertos), con holgura para el redondeo de fila.

Así el fallo de la frecuencia para los requisitos **exteriores** es de probabilidad de potencia en la ley ordinaria, permitiendo el intervalo de tiempos de una unidad. La palabra de (Palabra) va dentro de todas las cajas consideradas en el punto marcado. De no cumplirse algún requisito exterior allí, seguiría fallando para una de las celdas candidatas de la separación en la realización con la palabra. Esto prueba la frecuencia bajo $\nu_n$. En particular, el uso de las alturas en los cortes $2$ y $3$ y de las ramas fue sólo en la prueba de la probabilidad ordinaria. No se afirma que esas alturas o las elecciones globales se lean en $\mathcal O_C$.

### 3. Relleno ordinario de la caja

Para $p_0>0$ fijo se puede escoger $L$ sin depender de $W$ de modo que con la frecuencia requerida el siguiente evento tenga probabilidad condicional al menos $1-p_0$ cuando se completa $U_C$ con relojes ordinarios, dado $\mathcal O_C$.

En todo subintervalo de $[-2,2]$ de longitud normalizada $\Delta$, con $\Delta'=\Delta+S^{-1}$, valen (Trayecto) y (Enlace) de [coronas §1](#capitulo-11) en las coordenadas de la caja, con constantes uniformes en las escalas. En particular todo camino de oscilación transversal $D'$ y premio centrado $U$ en esas unidades satisface
$$
          U\le L(\Delta')^{1/4}(1+|x|)^\xi
                            -k(\Delta')^{-1/3}D',
 \qquad \xi=1/20 ,
 \tag{FondoCaja}
$$
para cualquiera de sus extremos $x$. No se restringe al camino a permanecer en el recinto.

**Prueba.** Para los centros deterministas de §2 y cada celda candidata se usa (Interior) de [coronas §2](#capitulo-11) al índice $J=3j+k_0$. Ese evento implica las cotas pedidas, con constantes aumentadas por las traslaciones y la comparabilidad de las unidades. Para cada corona $k\le J+1$ de aquella prueba, pedimos
$$
 \mathbb P\{W_k>L_0 2^{(J+2-k)/100}\mid\mathcal O_C\}
                     \le p_0\,2^{-(J+2-k)} .
$$
La suma de los miembros derechos no supera $p_0$. La probabilidad de que falle la desigualdad, por Markov y los momentos de $W_k$, es a lo sumo
$$
             C_m p_0^{-1} L_0^{-m}
                        2^{-(m/100-1)(J+2-k)}
$$
para todo $m$ grande fijo. Para $k$ fijo, cada una de esas probabilidades condicionales, como variable aleatoria, sólo depende de los relojes de la corona $k$ que son exteriores a la caja correspondiente. Es consecuencia de que la partición del Poisson en recintos deterministas da procesos independientes. Se incluye la parte central en $k=0$ como en la prueba citada. Agrupamos para ese $k$ sobre $j$ y las opciones de celda, tomando el mayor $J+2-k$ cuando haya fallo y cero si no. Esta variable mayoriza el número de índices que pueden fallar por $k$. La cota anterior sumada implica que sus momentos exponenciales a cada parámetro prefijado tienden a uno uniformemente al tomar $L_0$ grande, eligiendo antes $m$ suficientemente grande. Estas variables son independientes en $k$ a centro determinista fijo. Con Chernoff y unión sobre centros como en [coronas §2](#capitulo-11) se obtiene el resultado ordinario y se transfiere por (Palabra). Se usa para cada probabilidad condicional la versión por integración del interior determinista con ley de Poisson ordinaria. La elección de $L$ es uniforme en $W$ fijo, sin imponer simultaneidad para todos los $W$. El requisito transferido es el valor de la probabilidad condicional de (FondoCaja) y (Enlace), medible en el exterior.

### 4. Pruebas exteriores en las franjas de sustitución

Se consideran tres opciones deterministas de fechas de una cantidad fija de losas breves de [premios locales](#capitulo-15) dentro de $[-2,2]$. Los tiempos en opciones diferentes están separados por una distancia fija $\sigma_0>0$ en las unidades de la caja, aun incluyendo las breves duraciones. En cada losa se pueden indicar una cantidad fija de eventos locales $E,G$ de (Premios) con las regiones de los $E$ contenidas en $U_C$. Las listas de geometrías y alturas a probar son deterministas una vez dados $C,S,\rho$. Para consultar las mismas pruebas entre celdas se eligen primero en una celda canónica y se transportan por la traslación del §1. Para una colección finita de alturas se toma la unión, o se redondea antes en una malla finita. En particular la cantidad de pruebas se puede mantener fija al reducir el parámetro $\pi$ de (Premios) y la duración de las losas. Las fechas centrales se pueden fijar antes de esa reducción.

Con la frecuencia requerida, para **al menos dos** de las tres opciones, todas sus pruebas satisfacen
$$
                       \mathbb P(G^c\mid E,\mathcal O_C)\le\sqrt\pi .
 \tag{ExteriorPremio}
$$
Aquí $\pi$ se toma suficientemente pequeño según las fechas y el presupuesto de índices excepcionales. En efecto, para cada centro determinista inicial y candidata de celda, al menos dos opciones tienen todas sus losas a distancia al menos $\sigma_0 S/3$ del tiempo del centro determinista. Para cada prueba en tales opciones la probabilidad ordinaria de fallar (ExteriorPremio) es $\le\sqrt\pi$ por [premios locales §5](#capitulo-15). El evento de fallo sólo requiere el exterior en esa losa. Se usa [coronas §3](#capitulo-11) para las losas a tiempos positivos y negativos por separado, con márgenes fijos y uniendo sobre el número prefijado de pruebas por índice del centro determinista. Se elige $\pi$ al final para que el costo permita la unión sobre los centros. Se vuelve a transferir sólo la frecuencia del requisito exterior por (Palabra).

La posibilidad de elegir una opción común entre dos cajas se sigue de $2+2>3$. No se requiere unir sobre la posición desconocida de la bifurcación en ningún ensayo condicionado en sus propios relojes.

<a id="capitulo-17"></a>

## 17 · Dos exteriores y una zona común de separación

[Nota original](empalme.md) · [Índice](#índice-de-la-demostración)

**Hipótesis y escala.** Rige (CU) en un intervalo abierto y usamos una misma pendiente $\rho$ en un compacto interior. Dos experimentos de equilibrio ordinario pueden tener distintos destinos y tamaños. Usamos las unidades y las celdas $C$ de [datos exteriores](#capitulo-16) en un mismo índice $j$. En cada uno se fijan los relojes exteriores a $U_C=\{|s|\le2,\ |x|\le W\}$ y se pide un relleno con los relojes de tasa uno en $U_C$. Los valores de las alturas y premios de caminos en la prueba geométrica están centrados y divididos por $B$. Los de $I,B_{ab}$ al final se calculan en unidades originales, con el convenio de [contactos](#capitulo-3).

### 1. Afirmación de empalme

Para una tolerancia de frecuencia $\eta>0$ fija se pueden escoger los parámetros de [datos exteriores](#capitulo-16), $W$ fijo y una constante $p_*>0$ de modo que valga lo siguiente para todo $S$ suficientemente grande. A las celdas cuyo corte superior es anterior al presente se les pone una condición de su **exterior**, con la frecuencia requerida en esa nota. Dados dos exteriores que pasen la condición, se pueden acoplar los rellenos ordinarios con estas propiedades.

1. Los relojes de las cajas se identifican por la traslación de los centros en una sublosa que incluye un intervalo medio $[s_-,s_+]$ de longitud fija pequeña. Se trata de una traslación entera de filas. En la sublosa las dos versiones usan el mismo Poisson en todo $|x|\le W$. En el resto se toman independientes.
2. Con probabilidad $\ge p_*$ hay una separación elegida en cada ambiente y los dos puntos de separación son iguales en las coordenadas trasladadas. Sus tiempos distan de los dos extremos $s_-,s_+$ al menos una constante $\beta>0$ y sus posiciones cumplen $|x|\le w_*/4$. Se usa la fila del camino izquierdo en la separación.
3. En el mismo éxito vale una propiedad estable. Si una celda descendiente de razón temporal $q$ suficientemente chica contiene ese punto de separación, se pueden reemplazar los relojes de su caja (de radio $W q^{2/3}$ y duración $4q$ en estas unidades) por otros cualesquiera comunes a ambas versiones. Exigimos una condición de regularidad en la losa temporal de la hija, descrita en §2, que se lee sólo en $|x|\le2$ en la caja madre. Con esta condición se obtiene simultáneamente para todos los ensayos en la celda hija
$$
           I^{(1)}=I^{(2)},\qquad B_{ab}^{(1)}=B_{a'b'}^{(2)}.
 \tag{Coincidencia}
$$
Se sobreentienden las parejas respectivas en $I$, y se excluyen tiempos de relojes ordinarios en cada ensayo, de medida de Lebesgue cero. El éxito previo no necesita la condición de regularidad de la hija. Las afirmaciones sobre reemplazos se entienden en configuraciones localmente finitas con la evolución definida y sin simultaneidades no prescritas. Se excluyen marcas de los reemplazos en los dos cortes exactos de su losa temporal, una condición de probabilidad uno simultánea en todos los rellenos frescos consultados. En la afirmación se requiere $q S$ suficientemente grande y $S^{-1/3}\le q^{1/4}$ como en §2.

La igualdad para cada ensayo no exige un único sitio que todos los caminos casi óptimos deban atravesar. Se intercambiarán segmentos entre ganadores de dos problemas distintos en dos encuentros, uno a cada lado del ensayo.

### 2. Una sustitución en la losa media

Describimos primero los cálculos de estabilidad que se usarán. La losa media tiene longitud $2a$, $0<a<1/20$, $s_\pm=s_0\pm a$ con $|s_0|<1/8$. En la caja original se dispone en la losa media de (FondoCaja) y (Enlace) con constante fija $L$, en todos los subintervalos. En la losa temporal de la hija, que queda a distancia $\ge\beta/2$ de ambos extremos, imponemos en los relojes **después** de la sustitución la prueba siguiente.

* Cada trayectoria de cualquier subintervalo de esa losa que permanezca en $|x|\le2$ tiene premio centrado
$$
               U\le q^{1/8}-k_1 q^{-1/3}D',
 \tag{HijaSup}
$$
con $D'$ su oscilación espacial en unidades de la madre y $k_1>0$ suficientemente pequeño fijo.
* Para cada sitio de salida de la losa en $|x|\le1/2$ hay un camino a ese sitio en la losa de la hija, contenido en $|x|\le2$, de premio $\ge-q^{1/8}$ y oscilación $\le q^{1/4}$. Llamamos (HijaInf) a este requisito.

Se supondrá $q S$ grande, $S^{-1/3}\le q^{1/4}$ y $W q^{2/3}$ pequeño. Se usarán razones subpolinómicas en la escala grande. Los dos ambientes dan la misma prueba porque el exterior de la hija dentro de la zona consultada era común.

**Control de todas las posiciones.** En las trayectorias de la losa de la hija admitimos también ninguna, una o las dos inserciones de un ensayo, en cualquiera de los órdenes. Se obtiene en la losa completa
$$
      U\le o_q(1)(1+|x|)^\xi-k_2 q^{-1/3}D'
 \tag{HijaTotal}
$$
para cualquiera de las dos puntas $x$. Las constantes de los errores son uniformes en la celda, siendo $L,W$ fijos. En efecto la región alterada queda en $|x|\le 1/2$ pues el punto de separación está en $|x|\le w_*/4\le1/4$. En ausencia de inserciones se parte el recorrido en tramos interiores a $|x|\le2$ y tramos que evitan $|x|\le1/2$. Se comienza con el interior si se está en $|x|\le1$, cambiando al exterior al alcanzar distancia $3/2$ del cero. Desde el exterior se cambia al interior al alcanzar distancia uno. Salvo los dos tramos de borde, cada tramo consume al menos $1/3$ de oscilación, por el tamaño de los saltos para $S$ grande. Se puede asignar el salto de cruce al tramo anterior. Para coincidencias con tiempos de cruce sin salto se parte en ese instante. El número de tramos es finito en el recorrido considerado. En el exterior vale (FondoCaja) original, con error $\le C L q^{1/4}(1+|x'|)^\xi$ y penalización $\ge k' q^{-1/3}$ por unidad de oscilación. En un tramo exterior de la partición con algún cambio de tipo, la punta de cambio $x'$ es acotada. En el interior se usa (HijaSup). Sumando, salvo los bordes, se absorben los errores con la mitad de la penalización y queda ésta para la oscilación total. Si sólo hay un tramo exterior se usa directamente la punta elegida en (FondoCaja). Para las inserciones se parte además en los tiempos anterior y posterior a ellas, admitiendo la opción de ignorarlas. Los nuevos bordes están en el compacto si se usa la marca y el aporte en premio y penalización es $O_K(B^{-1}+q^{-1/3}/R)$. Por tanto el mismo cálculo da (HijaTotal) con o sin inserciones.

Al sumar (FondoCaja) antes y después de la losa de la hija con (HijaTotal), se obtiene en la losa media
$$
        U\le C_L a^{1/4}(1+|x|)^\xi-k_3 a^{-1/3}D'
 \tag{MediaSup}
$$
para $q$ suficientemente chico según $a,L$ y $S$ grande. Se acota cada posición intermedia por $|x|+D'$ y se absorbe el término en $(D')^\xi$ con la mitad de la penalización. La misma cota sin cambios vale en la losa original.


**Preservación del valor en el medio.** Se toma $a$ suficientemente chico según $L,w_*$. Nos restringimos ahora a puntas de la losa media de coordenadas $|x|,|y|\le 2a^{2/3}$. Suponemos que los máximos originales para todas esas parejas son al menos $0$. Por (MediaSup), en todas las versiones del cálculo, incluso las de prueba, un camino de valor $\ge-1$ entre esas puntas permanece en $|x|<w_*/4$ reduciendo $a$ si hace falta. Esto usa $w_*>0$ fijo antes de elegir $a$.

En la losa media se completa el Poisson compartido con uno auxiliar, también común, fuera de $|x|\le W$. Se supone que para los pares anteriores la realización auxiliar da los mismos máximos que las originales, con óptimos interiores. Se pide además el módulo espacial del campo auxiliar sobre los tramos de longitud $\ge\beta/2$ de la losa, en compactos de ambas puntas que incluyen $[-1,1]$, y que todos los óptimos de esos tramos en ese compacto queden en $|x|<W$. Bastará una cota de módulo $\varepsilon_0$ a un radio suficientemente pequeño, para cualquier $\varepsilon_0$ fijo elegido más adelante. Entonces para $q$ suficientemente chico según ese radio
$$
                 |H_{\rm nuevo}-H_{\rm original}|\le 3\varepsilon_0
 \tag{Media}
$$
para los máximos centrados y normalizados en esas parejas.

Para el minorante fijamos un óptimo original y su punto en el corte superior de la losa de la hija. Usamos (HijaInf) para llegar a él. Su origen inferior se aparta $o_q(1)$ del punto correspondiente del óptimo original. En efecto la oscilación de éste en la losa hija es $O_L(q^{1/3})$. Su premio allí está acotado por abajo por una constante negativa porque los dos complementos se acotan por arriba por (FondoCaja) en el compacto y el total es no negativo. Se aplica (FondoCaja) a la losa hija. El premio original allí es también a lo sumo $O_L(q^{1/4})$. En el prefijo se usa el módulo del campo auxiliar para llegar al nuevo sitio de corte, conservando el sufijo. Las inserciones no reducen el premio. Se obtiene pérdida a lo sumo $\varepsilon_0+o_q(1)$.

Para el mayorante se parte de un ganador nuevo, de valor $\ge-1$ por el minorante. Su premio en la losa de la hija está acotado por abajo por una constante por la misma comparación con los complementos. Por (HijaTotal) su oscilación allí es $O(q^{1/3})$ y su premio es $\le o_q(1)$. Se conserva el punto de corte superior y se llega a él en el ambiente original por (Enlace) de la madre, con pérdida $O_L(q^{1/4})$ y oscilación $o_q(1)$. El nuevo sitio de inicio de ese enlace se une como antes mediante el campo auxiliar, pues el prefijo del ganador nuevo circula en la zona común. Los óptimos auxiliares de comparación son realizables en ambos ambientes. Esto prueba (Media). No se pide un mínimo punto a punto entre sitios arbitrariamente próximos en la duración $4q$.

### 3. Fechas y posiciones

Usamos los requisitos de [datos exteriores](#capitulo-16). Se empieza por $D,d$ para (Puertos), tomando $d<1$ y después $\lambda<d/1000$ y el radio $\zeta$ de esa nota. En cada exterior se elige la primera pareja admisible $p<q'$ en la malla de puertos. Reservamos $q$ para la razón de la hija. Todos los tamaños y probabilidades a continuación son uniformes sobre los exteriores admisibles.

En la losa media queremos un sitio común en el tercio temporal central para los óptimos originales entre todos los pares de §2. Por (PuntoComun) de [coalescencia §5](#capitulo-8) con radio en unidades propias fijo, hay probabilidad $\ge p_c>0$ de ello y de que todos los premios máximos sean positivos en el ambiente auxiliar. Por ejemplo se puede tomar el parámetro de altura uno en ese lema. Este $p_c$ es independiente de $a$, aumentando después el umbral de $S$. Elegimos el costo de fallo de (FondoCaja) en cada exterior menor que $p_c/100$ y con ello fijamos $L$. Podemos por tanto fijar $a$ como en §2 y $a<1/20$. Exigimos (FondoCaja) también para el ambiente auxiliar en la losa media, con probabilidad de fallo $<p_c/100$, aumentando previamente $L$ si hace falta. Basta [coronas §1](#capitulo-11) en una losa ampliada de duración comparable a $S$, extendiendo con relojes auxiliares. De este modo, en el evento solicitado de (PuntoComun), los ganadores auxiliares cercanos no salen de $|x|<w_*/4$. Los originales en ambos ambientes alcanzan al menos ese premio y tampoco salen, de modo que valen la igualdad de máximos y la conclusión sobre los óptimos, con las mismas opciones de camino.

Usamos las siguientes losas breves, todas de duración $\sigma$ en unidades de la madre.

* Una losa con un solo centro $0$, que termina en $s_-=s_0-a$.
* Una losa con dos centros $z^-_0=-a^{2/3}$ y $z^+_0=a^{2/3}$, que comienza en $s_+=s_0+a$.
* Una sucesión de $m$ losas de dos centros entre la anterior y el borde superior. La última empieza en $2-b$, donde $b>0$ será fijo pequeño. Las fechas de comienzo se interpolan linealmente entre $s_+$ y $2-b$ y los centros se interpolan también linealmente,
$$
    z^-_l=(1-l/m)z^-_0+(l/m)p,\qquad
    z^+_l=(1-l/m)z^+_0+(l/m)q',\quad 1\le l\le m .
$$
Las dos hileras están separadas por al menos $d_1=\min(2a^{2/3},d)>0$.

Damos el orden de elección de las constantes geométricas. En el último tramo hasta $s=2$, para cualquiera de los dos precios $P,Q$, desde un sitio en radio $r$ del último centro el máximo de premio más precio es el precio del centro con error $\le 3\lambda$. En efecto se impone $r<\zeta/4$. Para desplazamiento mayor que $\zeta/2$ el costo de (FondoCaja) domina la cota superior $D(1+|y|)^{3/4}$ del precio en el extremo libre y deja menos de $-D-1$, tomando $b$ pequeño. Para los menores se usa el módulo de los puertos y el mismo mayorante del premio con error $\le\lambda$. Para el minorante se usa (Enlace) desde el inicio prescrito con pérdida $\le\lambda$ y desplazamiento menor que $\zeta/2$. Se toma siempre $\sigma<b/2$. Llamamos $T^-=p,T^+=q'$ a esos puertos.


Entre las losas de dos centros la duración sin intervenir es comparable a $1/m$ al tomar $\sigma$ suficientemente chico. Si se pasa de una hilera a otra entre dos losas consecutivas, con puntas en los radios $r<d_1/20$, el desplazamiento es $\ge d_1/2$ para $m$ grande. (FondoCaja) impone en tal caso premio $\le-10-2A_0$, donde $A_0$ es una cota fija para los tramos inicial y medio de §4, independiente de $m$. Si se conserva la hilera, en cambio, el premio entre los sitios más próximos a los centros es de módulo $\le1$ en el evento de regularidad que usaremos. Para justificar este último requisito, completamos los relojes en esos tramos por Poisson auxiliar en $|x|>W$. A cada par de centros el desplazamiento transversal es $O_D(1/m)$ y por tanto $O_D(m^{-1/3})$ en unidades propias. Por (Todos), (CeldaUna) y acceso, para $\sigma$ suficientemente chico y $S$ grande, el fallo en la completación tiene probabilidad $O_{K,D,h}(m^{-h/3})$ para cada $h$ fijo. Se toman $h>6$ y $m$ suficientemente grande para que la suma de esos costos, incluso en las dos versiones, sea $<p_c/100$. Esta estimación no requiere una unión sobre los datos de la caja, porque los centros ya están fijados por el exterior y la completación tiene la ley ordinaria.

Se necesitan tres opciones de fechas como en [datos exteriores §4](#capitulo-16). Se eligen tres valores distintos de $s_0$ en $(-1/8,1/8)$ y tres de $b$ en un intervalo compacto de longitudes admisibles pequeñas. Los tiempos de los $m+2$ impulsos de cada opción, tomando por el momento $\sigma=0$, se pueden escoger sin coincidencias entre opciones, evitando una lista finita de rectas en $(s_0,b)$. Las estimaciones de $m$ se han elegido uniformes en esas ventanas. La distancia mínima entre fechas de opciones distintas es positiva y se conserva al menos su mitad para $\sigma$ pequeño. En cada par de exteriores que cumple los requisitos se escogerá una opción común, sin mirar los rellenos. Los tiempos centrales $s_\pm$ pueden depender así del par de exteriores.

### 4. Regularidad de los conectores

Llamamos conectores a los tramos entre las losas breves, y a los dos tramos de borde, incluyendo entre los conectores la losa media. Se completa primero con relojes ordinarios toda la caja en cada exterior, idénticos desde el comienzo de la losa de centro único hasta el fin de la primera de dos centros. Esta primera muestra es la de referencia de los conectores. Después se sustituirá dentro de la caja el contenido de cada losa breve por otro independiente, conservando la identidad entre los dos ambientes en las dos primeras. Las decisiones sobre los premios a pedir podrán usar la primera muestra completa. La segunda muestra es ordinaria, y el éxito será un evento en los sorteos, sin cambiar sus leyes.

Precisamos el uso de compactos y constantes. En el conector inicial de duración comparable a uno, maximizar desde $f$ hacia un compacto de salida $|x|\le1$ da un resultado acotado en módulo por una constante $A_0$ y basta un compacto prefijado para los sitios de entrada. Esto se sigue de (FondoCaja), (Enlace), la cota sublineal de $f$ y la penalización lineal. Sea $V$ el máximo al sitio de salida más próximo a cero. Usamos $A_0$ también para los valores en la losa media al unir desde el sitio más próximo a cero hasta los más próximos a $z^\pm_0$. Los denotamos $M^\pm$, los mismos en las dos cajas. Son no negativos por el evento de §3 y se acotan por arriba por (FondoCaja).

Para los dos extremos superiores de la losa media cercanos a $z^\pm_0$, tomaremos $r<a^{2/3}/10$. Cualquier pareja de óptimos con esos extremos distintos y puntas inferiores en la ventana de §2, en el ambiente original, está separada en las últimas $2\beta$ unidades de la losa media, con $\beta>0$ fijo, $\beta<a/10$. En efecto las puntas distan más de $a^{2/3}$. Las oscilaciones en los tramos finales de longitud $2\beta$ se acotan por $C_L(2\beta+S^{-1})^{1/3}$ usando (FondoCaja) y el costo en el complemento, pues el premio total es no negativo y el camino está en el compacto de §2. Se elige $\beta$ suficientemente chico.

Para todos los conectores salvo el último exigimos el módulo espacial simultáneo en sus puntas en los compactos indicados, a precisión $\varepsilon_0>0$ que puede fijarse tan chica como se quiera según $m,\lambda$. Ello permite tomar $r$ chico, de manera que variar cada punta alrededor de un centro en radio $r$ cambie el premio óptimo del conector en a lo sumo $\varepsilon_0$. En el conector inicial se aplica al máximo desde el compacto de sitios y en los intermedios entre hileras basta hacerlo en las conexiones de la misma hilera. Para la losa media pedimos además el módulo y el confinamiento de §2 para todos los tramos auxiliares de longitud $\ge\beta/2$ en esa losa, con precisión $\varepsilon_0$ a radio pequeño fijo.

Damos la justificación simultánea condicional en los exteriores. Completamos cada conector por un Poisson auxiliar como en §3, con la misma completación para la losa media en los dos ambientes. Los premios auxiliares en cada compacto de pares con longitud separada de cero tienen acceso y están ajustados en módulo y en valor absoluto por [G] §§14.1–14.2. Las estimaciones son uniformes en $\sigma$ suficientemente chico porque las longitudes de los conectores quedan en compactos admisibles. En las pruebas auxiliares para todos los tiempos se puede extender el campo de una losa con Poisson fresco en otros tiempos. Por (Trayecto) en la ley auxiliar, el minorante uniforme y las ventanas de las puntas, todos los óptimos auxiliares están en un compacto con probabilidad tan alta como se quiera. En la realización efectiva las conexiones no pueden mejorar saliéndose de un compacto suficientemente grande, por (FondoCaja) y el minorante auxiliar interior. Elegimos $W$ mayor que esos radios, que $D+4$ y que $4$. Se puede elegir $W$ antes de aplicar (FondoCaja) porque la constante $L$ de [datos exteriores §3](#capitulo-16) no depende de $W$. Por tanto los valores necesarios de los conectores coinciden con los auxiliares y se heredan sus módulos. Todas las exigencias adicionales de este párrafo se pueden hacer con costo total de fallo $<p_c/10$. No se exige un módulo de los precios de entrada $f$.

Así las exigencias de referencia de §§2–4 tienen probabilidad condicional conjunta $\ge p_c/2$ para la opción de fechas elegida al inicio, usando la unión de los fallos con el evento de paso común del §3. No hay afirmación condicional de probabilidad grande de (PuntoComun) dado un perfil. Se aplica el resultado a la completación auxiliar con ley ordinaria. El evento de referencia puede incluir restricciones a la muestra preliminar de relojes en las losas breves. Cuando se sustituyen, se conservan sólo las conclusiones sobre los conectores.


### 5. Ajustar los premios

Fijamos $\varepsilon_0<\lambda/[100(m+3)]$. Sea $U_l^\pm$ el premio del conector de la hilera indicada desde el centro $l-1$ al $l$, $1\le l\le m$, con los redondeos ya indicados. Estos valores pueden ser distintos en las dos cajas y satisfacen $|U_l^\pm|\le1$. Para cada exterior elegimos
$$
       Z^+=0,\qquad Z^-=\tfrac12[P(q')+Q(q')-P(p)-Q(p)] .
$$
Se tiene $|Z^-|\le2D$. Entre las cantidades $Z^\pm+P(T^\pm)$ se prefiere estrictamente el signo menos, con ventaja al menos $d/2$, y para $Z^\pm+Q(T^\pm)$ se prefiere el signo más con la misma ventaja mínima.

Imponemos en cada losa breve los premios de [premios locales](#capitulo-15), con precisión $\le\varepsilon_0$, parámetro de penalización $\ge1$ y radios $r$. Usamos una altura grande $H$ que se fija enseguida. El premio pedido, con tolerancia $\varepsilon_0$, es $H$ en el centro único y en los dos centros $z_0^\pm$, usando en ambas cajas los mismos relojes y los mismos eventos para esas losas. Para las dos primeras losas se fija una vez la elección de los eventos locales y de fondo en una celda canónica para cada índice y cada opción de fechas, y se transportan esas mismas pruebas por traslación a todas las celdas. En las siguientes se piden las alturas
$$
     H-U_l^\pm -\mathbf1_{\{l=1\}}M^\pm
                                +\mathbf1_{\{l=m\}} Z^\pm
 \tag{Ajuste}
$$
redondeadas en una malla fija con error a lo sumo $\varepsilon_0$. Los valores de (Ajuste) se toman en la muestra de referencia. El propósito de sustraer $U_l^\pm$ es que el costo de pasar de una hilera a la otra no se pueda compensar con una secuencia posterior de premios mayores.

Todos los premios pedidos difieren de $H$ en a lo sumo $C_0=A_0+2D+3$. Escogeremos $H\ge H_0+C_0$ y $H_{\max}=H+C_0$ en (Premios). Aun antes de elegir $\sigma$, el número de consultas posibles del evento (ExteriorPremio) por opción está acotado por la geometría, las mallas de alturas y de puertos y el número de losas. Tomamos $\pi$ tan chico que se pueda imponer la frecuencia de [datos exteriores §4](#capitulo-16) y que $2(m+2)\sqrt\pi<1/2$. Fijamos luego $\sigma$ suficientemente chico para aplicar (Premios) y todos los requisitos geométricos precedentes. Así, al hacer la segunda muestra, con probabilidad condicional uniformemente positiva se consiguen los éxitos de todas las losas breves. En efecto, para una losa común el evento local $E$ es el mismo y tiene probabilidad $\ge p$, y dado $E$ la unión de los dos fallos de $G$ cuesta a lo sumo $2\sqrt\pi$. El evento común controla incluso la intersección de caminos de ambientes distintos. Para las otras losas se usan muestras independientes. Las fechas, centros y alturas en estos razonamientos están fijos al condicionar en la primera muestra. La cota de probabilidad puede ser muy pequeña y sólo debe ser uniforme en los tamaños y los exteriores que pasan la condición.

### 6. Qué caminos ganan

Consideramos a la vez la configuración después de las sustituciones de §5 y cualquiera de las versiones de prueba del §1. En éstas se reemplaza una caja hija situada con el margen indicado, cumpliendo la prueba de §2, y se aplican las inserciones que correspondan. En la primera configuración todavía no se conoce la separación. La demostración se aplica primero sin el reemplazo de hija y luego a todo reemplazo en una posición admisible. La losa media satisface (MediaSup) y (Media) en ambos pasos.

Para cualquiera de los dos destinos, digamos con precio $P_e=P$ o $Q$, se puede conseguir, usando todas las losas breves y una misma hilera $\nu\in\{-,+\}$, al menos
$$
      V+(m+2)H+Z^\nu+P_e(T^\nu)-E_0,\qquad
       E_0=3\lambda+10(m+3)\varepsilon_0<d/100.
 \tag{Candidato}
$$
En efecto se concatenan los caminos activos de premio a distancia a lo sumo $\varepsilon_0$ por debajo de lo pedido, los óptimos de los conectores y la continuación por la ventana del puerto final. El máximo de entrada aporta $V$ con error $\le\varepsilon_0$, la losa media $M^\nu$ con error a lo sumo $4\varepsilon_0$ por el módulo y (Media), y los siguientes conectores $U_l^\nu$ con error a lo sumo $\varepsilon_0$ en cada uno. Esto absorbe los redondeos y usa la cota de §3 para el conector final.

**Forzar todos los pasos.** Un camino que evita $U_C$ vale a lo sumo $D$ por el dato exterior. Para cualquier otro camino sea $Z_*$ el máximo del módulo de su coordenada transversal mientras está entre $-2$ y $2$. El costo de los dos datos de borde está acotado por arriba por $2D(1+Z_*)^{3/4}$. En cada losa breve que no usa activamente se aplica (Inactivo). En los conectores se aplica (FondoCaja) o (MediaSup). De este modo, si usa activamente $b_*$ de las $m+2$ losas, el valor total se mayora por
$$
       b_*(H+C_0+1)+2D(1+Z_*)^{3/4}
           +C'(1+Z_*)^\xi-k'[Z_*-W-2(m+2)]^+ .
$$
En efecto visita $|x|\le W$, la oscilación en cada losa activa es a lo sumo $2r$, y todos los demás trozos conservan una penalización por su oscilación con coeficiente acotado por abajo. Las constantes de este mayorante son independientes de $H,\pi,\sigma$ y del $q$ suficientemente chico. El supremo de los últimos tres términos es finito. Por (Candidato) basta tomar $H$ grande para que **todo** ganador sea activo en todas las losas. Esta elección se puede hacer antes de tomar $\pi,\sigma$.

**Forzar la hilera.** Supongamos que las hileras usadas en las losas de dos centros son $\nu_0,\ldots,\nu_m$. Sumando los mayorantes de premios y los de conectores como en (Candidato), resulta
$$
   \text{valor}\ \le\
     V+(m+2)H+Z^{\nu_m}+P_e(T^{\nu_m})+E_0
       +M^{\nu_0}-M^{\nu_1}
       -9\sum_{l=1}^m \mathbf1_{\{\nu_l\ne\nu_{l-1}\}} .
$$
La pérdida de nueve resulta del costo $\le-10$ en un cruce y $|U_l^{\nu_l}|\le1$. Si hay cruce en el primer paso se conserva además la pérdida $2A_0$ provista por el umbral de §3, que absorbe $M^{\nu_0}-M^{\nu_1}$. Es posible porque el coeficiente frente a $d_1$ diverge al aumentar $m$, y $A_0$ sólo usa $D,L$ y la geometría inicial y media, independientemente de $m$. Así el término con las dos $M$ queda absorbido y subsiste la pérdida de nueve por cruce. Se concluye que no hay cambio de hilera y que se usa la prescrita por el destino. Además en cada losa activa el premio está a lo sumo $2E_0$ por debajo del pedido. Para verlo, si en una losa se descuenta la diferencia al pedido del mayorante individual $H_i+\varepsilon_0$, se conserva la misma cota superior total con ese descuento. Se compara con (Candidato) en la hilera ganadora. En particular se supera el umbral $H_i-1$ del cobro común.


### 7. Identidad de la separación y de las inserciones

Consideremos primero los óptimos elegidos **sin** alterar una hija. En la losa media pasan por una marca común en el tercio central por (PuntoComun). Sus puntas superiores son de hileras distintas. Permanecen separados en las últimas $2\beta$ unidades de esa losa por §4. Hacia atrás, al coincidir siguen el mismo prefijo por el desempate. Por tanto el momento de separación está en la losa media con margen al menos $\beta$ de los extremos. La coordenada exigida de fila se cumple por el confinamiento de §2.

Para un mismo destino relativo, por ejemplo el izquierdo, los dos ganadores elegidos en los dos ambientes tienen un cobro común en la primera losa de centro único y otro en la primera de dos centros. En efecto para ese destino relativo siempre usan la misma hilera y los dos premios superan el umbral de [premios locales](#capitulo-15) en ambas losas. Entre los dos encuentros indicados las rutas quedan en los relojes comunes. En las losas breves esto se sigue de la definición de activo y en la media de la cota para ganadores entre puntas en las ventanas, pues el segmento es óptimo entre sus puntas. Se pueden intercambiar los segmentos. Cada uno es el camino inferior óptimo entre los encuentros en su propio ambiente. El intercambio da primero igualdad de los premios de los segmentos y después, por minimalidad en ambos sentidos, igualdad de las trayectorias entre ellos. La misma prueba vale para el destino derecho. Así los puntos de separación son idénticos. La reducción de $q$ necesaria para contener los recintos de las hijas se puede hacer por constantes fijas.

Para el tercer punto del §1 consideremos dos versiones de prueba, una en cada ambiente, con un mismo reemplazo de la hija. Se permite que una de ellas no tenga inserciones y la otra tenga cualquiera de las palabras requeridas por $I,B_{ab}$. Los segmentos de los ganadores en la losa media tienen valor $\ge-1$ por (Media), por lo cual quedan dentro del espacio compartido. Por el mismo argumento de cobro común hay un encuentro inferior y uno superior, antes y después del ensayo, para los dos ganadores de un mismo destino relativo. No se afirma que las trayectorias intermedias sean iguales en presencia de palabras distintas. Sí podemos intercambiarlas junto con las palabras de prueba. Si $F_i(\sigma)$ denota el valor del problema en el ambiente $i$ con palabra $\sigma$, se deduce
$$
               F_1(\varnothing)+F_2(\sigma)
                 \le F_1(\sigma)+F_2(\varnothing).
$$
Se usan las posiciones justo después de las marcas de encuentro para cortar. La suma de los premios de los dos segmentos tras el intercambio es la misma, porque sólo se atribuye la palabra al otro ambiente y los relojes de fondo son iguales allí. Los precios de borde y los centrados tampoco cambian la suma. Intercambiando los papeles de las palabras se prueba la desigualdad opuesta. Así coinciden los incrementos individuales, y al volver a unidades enteras, $X,d$ y los pesos calculados con ellos. Esto prueba (Coincidencia).

### 8. Condicionamientos y orden de constantes

En resumen, se eligen las ventanas y sus márgenes por [datos exteriores §§1–2](#capitulo-16). Se fija la cota $p_c$ para la losa media a radio propio constante y por ella se fija $L$ para las cotas de fondo. Luego se toman $a,A_0,\beta$, la ventana de $b$, el número $m$ de conectores y las tres opciones de fechas. Se fijan $\varepsilon_0,r$ y $W$ por los módulos y los compactos necesarios. Las cotas de fondo no dependen de $W$. Se toma la altura $H$ por el mayorante del §6, se enumeran las opciones redondeadas y se eligen $\pi,\sigma$. Los controles de los módulos se usaron uniformemente para $\sigma$ en un intervalo con extremo cero. Los ensayos de (ExteriorPremio) usan losas que siguen a distancia positiva fija de las de otras opciones, aun al reducir $\sigma$. Por último se reducen $q$ y los errores de malla, y se toma $S$ suficientemente grande.

La condición del exterior de §1 es la conjunción de [datos exteriores §§1–4](#capitulo-16) con esos parámetros. En los dos experimentos que pasan la condición se elige la primera opción de fechas que ambos admitan. Se hacen los dos sorteos de §§4–5 con traslación común de la zona central. En cada experimento el relleno final es de Poisson ordinario condicional en su exterior. La muestra de referencia se usó como variable auxiliar y la selección de premios no cambia la ley de la segunda muestra. El suceso explícito de éxitos en que se demostró la afirmación tiene probabilidad $\ge p_*>0$ por los dos minorantes condicionales. Por ejemplo sirve $p_*=(p_c/2)p^{2m+2}(1-2(m+2)\sqrt\pi)$ tomando $p$ común a las pruebas locales. Esto termina la prueba.

<a id="capitulo-18"></a>

## 18 · Comparación de la etiqueta del contacto entre escalas

[Nota original](comparacion.md) · [Índice](#índice-de-la-demostración)

Suponemos (CU), con la misma pendiente $\rho$ en un compacto interior para las dos experiencias. Mantenemos las definiciones de [palabra marcada](#capitulo-9),
$$
 d\nu_n=M_n^{-1}I_{0,n}\,d\lambda,\quad
 M_n=v/2+D_n,\quad Z=B_{0,n}/(2 I_{0,n}),\qquad
             \mathbb E_{\nu_n}Z=v/(2M_n).
$$
Bajo la probabilidad $\nu_n$ se tiene $0\le Z\le1$, y tanto $M_n$ como su inversa están acotados uniformemente. En la expresión de $M_n$, $D_n$ es el de [varianza](#capitulo-1), sin relación con la pérdida $D(t)$ de [cambio de destino](#capitulo-13).

### 1. Datos revelados y masas de las celdas

Usamos la partición y cajas $U_C$ de [datos exteriores §1](#capitulo-16) con los parámetros de [empalme](#capitulo-17). Para una celda determinista $C$ al índice $j$ la masa exterior es
$$
 m_C=\int\mathbb E\left[\sum_{i:(i,t)\in C} I_{0,n}(i,t)
                                \ \bigg|\ \mathcal O_C\right] dt .
$$
Aquí se entiende $(i,t)\in C$ en la convención de las coordenadas transversales y la integral se limita a $t<0$. La esperanza usa la ley ordinaria y las versiones naturales dadas por relleno independiente. Se tiene $\sum_C\mathbb E m_C=M_n$ en cada nivel. El dato $G_j$ de $\nu_n$ consiste en la celda del punto marcado y los relojes exteriores a su caja. Al reducir $j$ los datos se refinan. La ley del dato se obtiene multiplicando, para cada celda, la ley ordinaria del exterior por $m_C/M_n$. Dado el dato, la ley del interior con marca es el relleno ordinario con conteo y Lebesgue en la celda, ponderado por $I_{0,n}/m_C$. Sólo usamos masas finitas positivas. Los espacios de puntos de Poisson localmente finitos y los espacios de datos son borelianos estándar. Estas desintegraciones también se siguen directamente por Tonelli y producto. Se escribe
$$
           g_j(G_j)=\mathbb E_{\nu_n}(Z\mid G_j).
$$

**Masa grande.** Para $N=\log_2 n$, $j\in\mathcal J$, todo $p>0$ y cada $\gamma>0$ fijo,
$$
              \nu_n\{m_{C_j}>N^\gamma\}\le C_{K,p,\gamma}N^{-p},
 \tag{Masa}
$$
donde $C_j$ es la celda del dato. Es importante que el muestreo de esa celda está sesgado por su masa.

Damos la extensión necesaria de (PerfilPeso) de [contactos §5](#capitulo-3). Para cada celda sea $A_C$ un evento de su exterior. Si $l\ge2$ es entero, suficientemente grande y $l^{30000}=o(R)$ en las escalas consideradas, se tiene
$$
          \nu_n\{A_{C_j}\}
             \le C_K l^{90000}\mathbb P\left(\bigcup_C A_C\right)
                      +C_{K,q}l^{-q}\qquad(q>0).
 \tag{ExteriorPeso}
$$
En efecto, con horizonte truncado se eliminan los puntos con $m_i>l$ en la notación de [contactos §1](#capitulo-3) para los dos gradientes locales, usando (Peso). Para el resto se acota $I\le l^2$ y se usa la prueba de (AristaCercana) de [Objetivo 1 §§81–82](../prueba_objetivo.md) con déficit $z=l$. En la comparación de §81.2 se añade sólo en la banda de la arista. En la comparación de §81.4 realizada en el fondo de la lista de Mecke se altera sólo la región $\mathcal R_\pi$. Ambas modificaciones están en las últimas $O_K((1+l)^{28800})$ unidades antes del corte y a distancia a lo sumo $O_K((1+l)^{28800})$ de su fila. Es consecuencia de (EscalasArista), con $r=r_0\lceil1+l\rceil$ en la notación de esa nota. Para toda arista en $C$ esas regiones quedan dentro de $U_C$, porque hay margen temporal de orden $S$ y espacial de orden $R$ incluso en el borde de la celda. La lista de Mecke $\pi$ puede tener puntos arbitrariamente lejos. Se reinserta idéntica en ambos ambientes, incluidos esos puntos exteriores. Sólo se modifica el fondo en $\mathcal R_\pi\subset U_C$. Por tanto se conserva el indicador **de esa celda** exactamente.

En particular, en §81.4 el acoplamiento de [contactos §5](#capitulo-3) tiene $F_0=F_+$ para la prueba $\mathbf1_{A_C}$, y se puede multiplicar la comparación de masas por ese indicador en ambas configuraciones. En §81.5 no hace falta introducir ninguna prueba adicional en Harris. Allí y en los errores absolutos se descarta el indicador por la cota uno. Las masas de los errores siguen siendo $O_{K,q}(l^{-q})$ para cada $q$, pues ya se dispone de (AristaCercana). En la cuenta final de §81.8 para los cortes restantes se usa el mayorante común $\mathbf1_{\cup_C A_C}$ y el tope por realización $C_K(1+l)^{28960}$. Se quita el horizonte por monotonía. Esto da (ExteriorPeso) incluso con la potencia holgada escrita allí. No se multiplicó (ExteriorArista) ya integrado por una variable arbitraria.

Se toma $A_C=\{m_C>N^\gamma\}$. La unión cuesta $\le C_K N^{-\gamma}$. Tomando $l=\lceil N^{\gamma/180000}\rceil$, (ExteriorPeso) da en principio sólo una potencia. Para obtener todas las potencias se aplica el mismo razonamiento al **pago de masa en la unión** como se precisa a continuación.


En efecto
$$
  \mathbb P\left(\bigcup_C A_C\right)
     \le N^{-\gamma}\sum_C\mathbb E[m_C\mathbf1_{A_C}]
     =N^{-\gamma}M_n\,\nu_n\{A_{C_j}\}.
$$
Con la elección anterior de $l$, el término de (ExteriorPeso) que contiene esa misma probabilidad marcada se absorbe por la izquierda. Eligiendo $q$ suficientemente grande resulta (Masa).


### 2. Costo de una hija irregular

Para $k=\lceil N^{1/3}\rceil$ ponemos $q=8^{-k}$ y consultamos $j$ y $j-k$ dentro del rango de escalas. La hija es la celda del nivel $j-k$ que contiene el punto. Se verifica $S^{-1/3}\le q^{1/4}$ y $q S\to\infty$. Definimos el fallo $F_j$ de (HijaSup) o (HijaInf) en [empalme §2](#capitulo-17) para esa hija, usando los relojes de la configuración sin las marcas de prueba. El fallo se define para todas las hijas, sin exigir que sigan conteniendo una separación tras el nuevo relleno. Para todo $b_0>0$ fijo
$$
        \nu_n\{m_{C_j}\ge b_0,\ F_j\}=O_{K,b_0,p}(N^{-p})
                    \qquad(p>0).
 \tag{FalloHija}
$$

Para una celda madre fija $C$ y una hija fija $D$ en ese nivel, ensayamos en la losa temporal de $U_D$ una prueba usando **sólo** los relojes de allí con $|x|\le2$ en coordenadas de la madre. Pedimos las siguientes propiedades reforzadas.

* Para todas las trayectorias de todos los subintervalos de esa losa contenidas en $|x|\le2$, (HijaSup) con término positivo $q^{1/8}/10$ y el mismo $k_1$.
* En todo subintervalo y hacia toda posición final con $|x|\le1$ hay un camino contenido en $|x|\le2$ con pérdida $\le q^{1/8}/10$ y oscilación $\le q^{1/4}/10$.

Se incluyen posiciones a ambos lados de las épocas de marca. El fallo cuesta $O_h(q^h)$ para cada $h>0$ bajo la ley ordinaria. Basta aplicar [coronas §1](#capitulo-11) a una losa de duración $4q S$, con la misma característica de referencia. En unidades de la madre y con $|x|\le 2$ el error es a lo sumo
$$
        C V\,q^{1/3-2\xi/3}
$$
y la penalización de la oscilación en (Trayecto) es al menos $k' q^{-1/3}$. Elegimos $k_1\le k'$ al formular las pruebas. En (Enlace) la oscilación del camino construido es a lo sumo $C V q^{2/3-2\xi/3}$. En ambos casos basta $V\le q^{-1/16}$ y $n$ grande. Para el segundo requisito esto asegura la permanencia en la región permitida. Así la probabilidad se estima en una losa completa pero el evento mismo usa sólo los relojes indicados. Esa región está dentro de $U_C$.


Si se borran de esa realización reforzada cualesquiera marcas en un intervalo de longitud física $\le1$ se mantienen (HijaSup) y (HijaInf) sin el refuerzo. La cota superior se conserva por inclusión de trayectorias con sus cobros. Para llegar a un sitio de salida en $|x|\le1/2$ se recorre hacia atrás el intervalo posterior al borrado con el segundo requisito, se conecta verticalmente al otro lado del intervalo borrado y se aplica el mismo requisito al tramo anterior, cuando exista. Los dos desplazamientos acumulados más el costo de la vertical quedan dentro de las tolerancias, pues $1/B\le q^{1/4}$ y $1/R\le q^{1/2}$. Se permite que el intervalo corte el borde de la losa. El resto del borrado fuera de la región de prueba no interviene.

Por ello se puede usar (Palabra) con
$l=\lceil N^{1/8}\rceil$, $\tau=\exp(-N^{1/8})$ para transferir el evento $E$ de que la madre del punto marcado tenga $m_{C_j}\ge b_0$ y falle la prueba ordinaria de su hija marcada ($F_j$). Como evento $A$ en la configuración aumentada tomamos la unión sobre todas las madres $C$ con $m_C\ge b_0$ de los fallos de la prueba reforzada en alguna de sus hijas. La palabra del punto marcado queda en $U_C$ de manera que $m_C$ no cambia. Si fallaba la prueba ordinaria de la hija, en el ambiente con la palabra no puede satisfacerse la reforzada para esa misma hija, por el argumento de borrado. Aquí no se exige que la separación misma se siga encontrando en la hija. La probabilidad ordinaria de la unión sobre madres e hijas es a lo sumo
$$
     C_h q^{h-5/3}\sum_C\mathbb P(m_C\ge b_0)
             \le C_h q^{h-5/3} M_n/b_0 .
$$
Se usó que son $q^{-5/3}$ celdas hijas por madre y que la prueba local reforzada de cada hija es independiente de $\mathcal O_C$. La densidad en (Palabra) es a lo sumo $\exp(O(N^{1/4}))$, absorbida por la cota anterior con $h>5/3$. Los términos restantes son menores que toda potencia inversa de $N$. Esto demuestra (FalloHija).


### 3. Una transición con probabilidad positiva de éxito

Dados dos datos al índice $j$, con la misma pendiente y tamaños de destino $n,n'$ tales que $n\le n'\le2n$, supongamos que ambos pasan la condición exterior de [empalme](#capitulo-17). A todos los efectos se usa $N=\log_2 n$ para las dos experiencias. Podemos trabajar en el rango común de índices, pues el desplazamiento de los extremos del rango es acotado. La prueba de §2 vale para las dos con el mismo $k$.

Denotamos por $\Pi_1,\Pi_2$ las probabilidades de transición a los datos del nivel $j-k$ dadas las madres, bajo las respectivas leyes marcadas. Para una madre $C$ fija de masa $m_C>0$, la transición tiene sobre cada hija $D\subset C$ la expresión
$$
             \frac{m_D}{m_C}\,d\mathbb P_{U_C\setminus U_D}
$$
en los relojes ordinarios recién revelados, manteniendo el exterior anterior. Se suma sobre todas las hijas y la normalización vale por Tonelli y la partición de la celda. Conocido el dato hijo, el relleno con punto en $D$ usa $I/m_D$ respecto del Poisson fresco, Lebesgue y el conteo en $D$.

Si las masas maternas son $m_1,m_2$, hay una medida conjunta de masa al menos
$$
                     \frac{p_*}{2\max(m_1,m_2)}
 \tag{Porcion}
$$
con marginales dominadas por $\Pi_1,\Pi_2$, sobre la que los promedios condicionales de la etiqueta en los datos hijos cumplen
$$
        |g_{j-k}^{(1)}-g_{j-k}^{(2)}|\le r_1+r_2,\qquad
           r_i=\nu^{(i)}(F_j\mid G_{j-k}^{(i)}).
 \tag{Proximidad}
$$
En particular $m_i\ge p_*/2$ en cada tal pareja de madres. Las afirmaciones se entienden para los exteriores en los conjuntos de probabilidad plena en los que las desintegraciones son válidas.

**Construcción.** Hacemos en las madres el acoplamiento de rellenos **ordinarios** de [empalme §1](#capitulo-17). En el éxito guardamos la hija que contiene el punto de separación común y los relojes exteriores a esa hija en cada versión. El punto es $(i,t)$ para la separación en la marca de $i+1$. Esa marca cae dentro de $U_D$ de la hija $D$ para $n$ grande, incluso si el punto está en el borde de $D$. Los dos datos hijos usan la misma posición relativa de celda por el alineamiento exacto de la partición. La medida de esos dos datos, restringida al éxito y sin normalizar, tiene masa al menos $p_*$.

Para cualquier test no negativo del dato hijo, en cada marginal la integral es a lo sumo la esperanza ordinaria en la madre de la suma del test para las separaciones en su celda. Por [inversa](#capitulo-14), (SeparacionInterior), ésta se acota por $2m_i$ veces la integral del test respecto de $\Pi_i$. En efecto borrar la marca no cambia los relojes exteriores a la caja hija consultada por el test. También da $m_i\ge p_*/2$. Dividimos la submedida conjunta por $2\max(m_1,m_2)$, lo que da (Porcion). No invocamos una cota de densidad para la marca observada en el interior de la hija.

**Comparación de las leyes restantes.** Dado un par de datos hijos obtenido en el éxito, se rellenan sus cajas con **los mismos** relojes frescos ordinarios, para comparar las medidas antes de ponderar. En la parte $|x|\le2$ de la losa temporal de la hija, el exterior que se conservó en esa losa ya era común. La prueba de §2 toma por tanto el mismo valor. Sobre el conjunto en que no falla, por (Coincidencia) y por el traslado entre celdas, coinciden las masas no normalizadas de las integrales de $I$ y de $IZ=B_{ab}/2$ sobre las celdas hijas. El relleno usado al producir la separación del éxito sólo proporciona la garantía determinista para cambios en esa caja. No se condiciona el nuevo relleno en esa separación. Formalmente se integra la garantía para cada realización que dio el éxito, y las integrales resultantes son funciones de los dos datos hijos.

Al normalizar, las partes buenas tienen la misma media de $Z$ si su masa es positiva, y en la ley de cada hijo ha quedado una parte mala de probabilidad $r_i$. Puesto que $0\le Z\le1$, se obtiene (Proximidad), trivial si la masa buena común es cero. Las marginales dominadas aseguran que las masas de los hijos son positivas y finitas casi seguramente para la submedida.

Se completa la submedida hasta un acoplamiento de las dos transiciones por producto normalizado de los restos si éstos tienen masa positiva. Se distingue con un indicador cuál de las dos partes se usó. Todas las elecciones de mallas y de sucesos locales son finitas o numerables con orden prefijado. Las integrales de rellenos, comparaciones y restricciones de la construcción son medibles en los exteriores. Se obtiene así un núcleo de transición conjunto. El indicador de éxito sólo decide si se detiene la comparación. No se afirma que después de exigir fracaso cada marginal tenga todavía su ley de transición original.


### 4. Repetir sobre las escalas

Tomamos $\eta<1/1000$ en la condición de frecuencia del empalme, $j_0=\lfloor(2/5)N/3\rfloor$ y $j_1=\lceil (N+1)/(4\cdot3)\rceil$. Para $n$ suficientemente grande ambos pertenecen al rango común y $j_0-j_1=N/20+O(1)$. El dato se llama admisible si cumple el requisito exterior del empalme y $m_{C_j}\le N^{1/4}$. Por (Masa) y la frecuencia exterior, para cada una de las leyes marcadas hay a lo sumo $2\eta N$ índices no admisibles salvo probabilidad $O_p(N^{-p})$ para todo $p>0$. Se puede usar el mismo umbral $N^{1/4}$ en ambos tamaños por el mismo cálculo de (Masa) o tomando una potencia ligeramente menor en el segundo.

Comenzamos con datos independientes de las dos leyes al nivel $j_0$. Para cada par de datos al índice actual $j$, mientras $j-j_1\ge k$, se hace lo siguiente.

* Si falla la admisibilidad de al menos uno, bajamos un solo índice con las dos transiciones independientes.
* Si son admisibles ambos, hacemos el intento de §3 a $j-k$. Detenemos la comparación en el nuevo índice si se usó la parte de éxito. En los demás casos continuamos desde el nuevo par.

Si no se puede seguir detenemos la comparación. Denotamos por $J$ el nivel de parada. Condicionalmente en la historia conjunta previa a cada paso, y antes de mirar el indicador del paso, la ley marginal del nuevo dato es la verdadera transición de cada uno a la distancia elegida. En particular las dos medias condicionales $g_j$ observadas al final de cada paso son martingalas acotadas en el número de pasos, aun conservando en la historia los indicadores ya revelados.

Justificamos también el uso de las frecuencias y de (FalloHija) en esta exploración. Después de parar podemos completar hasta $j_1$ con las dos transiciones verdaderas. El dato final de cada marginal tiene su ley prescrita. En efecto, para cualquier función acotada del dato de $j_1$ su esperanza condicional según la ley original en cada dato $G_j$ es una martingala en los pasos de la exploración conjunta, por la propiedad marginal anterior y la torre. Aplicamos parada acotada a la exploración completada. Además ese dato final determina todos sus datos de índices superiores por restricción. En particular la lista completa de cada marginal, incluidos los índices saltados, tiene su ley original y los datos visitados coinciden con los de esa lista. Esto evita un sesgo por el número de pasos o por los fracasos.

En el evento de ambas frecuencias, si no se logró éxito se debieron hacer al menos
$$
                 \frac{j_0-j_1-k-4\eta N}{k}\ \ge c_0 N^{2/3}
$$
intentos. Cada intento, dada la historia que lo inicia, tiene probabilidad de éxito al menos $p_*/(2N^{1/4})$ por (Porcion). Por la torre sobre los instantes de intento, el costo de completar esa cantidad sin éxito es a lo sumo $\exp(-c_1 N^{5/12})$. Se suman aparte los fallos de frecuencia. En particular no se condicionó un intento en la frecuencia futura.

En éxito, la esperanza del costo de (Proximidad) es a lo sumo
$$
  \sum_{j=j_1+k}^{j_0}\sum_{i=1,2}
       \mathbb E_{\nu^{(i)}}\left[
           \mathbf1_{\{m_{C_j}\ge p_*/2\}}\,
                  \nu^{(i)}(F_j\mid G_{j-k})\right] .
$$
En efecto para tener éxito en ese salto se necesita la cota inferior de la masa materna. Se descarta el resto del evento y se usa la ley de cada lista completada. La condición de la masa se lee en el dato hijo y la torre y (FalloHija) acotan la suma por $O_p(N^{-p})$ para cada $p$. En la falta de éxito la diferencia es a lo sumo uno. Finalmente, por la martingala de las medias condicionales y Jensen,
$$
 \mathbb E|g_{j_0}^{(1)}-g_{j_0}^{(2)}|
    \le\mathbb E|g_J^{(1)}-g_J^{(2)}|\le C_{K,p}N^{-p}.
 \tag{Etiqueta}
$$
La esperanza izquierda usa datos iniciales independientes. Tomando primero las medias y luego dos veces la misma experiencia, se concluye, para $n\le n'\le 2n$,
$$
 \boxed{\displaystyle
  |M_n-M_{n'}|+
   \mathbb E_{\nu_n}|g_{j_0}-v/(2M_n)|
        \le C_{K,p}(\log n)^{-p}.}
 \tag{Comparar}
$$
Se usó la cota superior uniforme de $M_n$ y $v\ge1$ al pasar de las medias a las masas.

### 5. La prueba de un perfil a escala difusiva

Consideramos una función acotada por uno de un número fijo de diferencias de alturas en el presente, centradas, divididas por $\sqrt n$ y luego evaluadas por una función Lipschitz de constante acotada. Denotamos el test por $\Phi$. Las posiciones pueden ser cualesquiera filas deterministas en un radio $A n$, con $A$ fijo. Bajo $\nu_n$ hay una aproximación $\widehat\Phi$ acotada por uno, medible en $G_{j_0}$, tal que para todo $p>0$
$$
               \mathbb E_{\nu_n}|\Phi-\widehat\Phi|
                                 \le C_{K,p,A,\Phi}(\log n)^{-p}.
 \tag{TestExterior}
$$
La constante puede tomarse uniforme en el número prefijado de filas y la cota de Lipschitz.

Para verlo, por (RangoMarca) nos restringimos a tiempos de antigüedad entre $n$ y $n^2$, y coordenadas transversales del punto de módulo $\le n^{3/2}$, pagando el error indicado. Las celdas pertinentes de $j_0$ son una lista de tamaño polinómico, con corte superior anterior al presente y duración entre ambos cortes $4S=O_K(n^{2/5})$. En cada una calculamos $\widehat\Phi$ con la entrada en el corte inferior, **omitiendo todos los relojes** entre los dos cortes a lo ancho de la recta y continuando con los ordinarios desde el superior. Esto se calcula con el exterior. Fuera de la lista se usa cero.

Para cada celda determinista de la lista, la probabilidad ordinaria de que el cono hacia atrás de alguna posición consultada en el presente rebase el radio $n^4$ al corte superior tiene caída más rápida que toda potencia por la cola de la cadena de primeras llegadas. Por otra parte, simultáneamente en todas las celdas y sitios de ese radio, los aumentos de altura sin centrar entre los cortes son $\le n^{9/20}$ salvo el mismo tipo de fallo. Una comprobación usa la norma de orden arbitrario del aumento de una altura de equilibrio en cualquier duración $t$, acotada por $C_p t$ para $t\ge1$ por estacionariedad y desigualdad triangular sobre unidades. En una unidad el momento es finito por [F] o directamente por la cuenta de palabras y los momentos de los gradientes en la entrada. Se aplica Markov a orden suficientemente grande y se une sobre la lista polinómica.

El fallo para la celda marcada se transfiere por (Palabra) a costo menor que cualquier potencia inversa de $\log n$. En efecto el cono posterior no cambia al añadir la palabra en esa celda y los aumentos entre cortes sólo pueden crecer. Se usa como suceso ordinario la unión sobre las celdas de la lista. En el complemento la contracción para el cálculo en cada cono da error $O(n^{-1/20})$ en los argumentos reescalados, lo que prueba (TestExterior).

De (Comparar), (TestExterior) y $0\le Z\le1$ resulta
$$
          |\operatorname{Cov}_{\nu_n}(Z,\Phi)|
                         \le C_{K,p,A,\Phi}(\log n)^{-p}.
$$
Por (UnidadTest) en [contactos §4](#capitulo-3), para esas pruebas
$$
 \boxed{\displaystyle
 \left|\int I_{0,n}\Phi\,d\lambda-M_n\mathbb E\Phi\right|
                    \le C_{K,p,A,\Phi}(\log n)^{-p}.}
 \tag{Factorizar}
$$
En efecto $2M_n\mathbb E_{\nu_n}Z\Phi=\int B_{0,n}\Phi\,d\lambda =v\mathbb E\Phi+O(n^{-1/2})$ y $2M_n\mathbb E_{\nu_n}Z=v$. A la derecha de (Factorizar) la esperanza del perfil inicial es la ordinaria. Las dos fórmulas se aplican también por traslación espacial y para longitudes y normalizaciones comparables, ajustando el compacto de posiciones y la constante de Lipschitz.

<a id="capitulo-19"></a>

## 19 · Coeficiente de varianza e identificación del perfil de equilibrio

[Nota original](browniano.md) · [Índice](#índice-de-la-demostración)

Trabajamos bajo (CU) en un intervalo abierto, siempre en la ley **ordinaria** de [A, §3](../../notas/A/OSBD_integrabilidad_bulk.md) en un tiempo determinista y desde un sitio fijo. Las cotas son uniformes en $\rho$ en un compacto interior $K$. Escribimos $c=v'(\rho)\in(0,1)$. Las constantes $c$ y $1-c$ están separadas de cero en $K$. Usamos las notaciones de [varianza](#capitulo-1), [contactos](#capitulo-3) y [comparación](#capitulo-18).

### 1. La varianza y dos series de covarianzas

La masa de contacto para los destinos $0,m$ cumple
$$
 M_m=\int I_{0,m}\,d\lambda=\frac v2+D_m
     =\frac12\mathbb E f_0^2+\sum_{j=1}^m\operatorname{Cov}(f_0,\eta_j),
 \qquad \frac v2\le M_m\le C_K .
$$
Por (Comparar), para cada $p>0$,
$$
      \sup_{n\le m\le2n}|M_m-M_n|
                  \le C_{K,p}(\log(2+n))^{-p-2}.
$$
Al sumar sobre $n=2^j$, $j\ge j_0$, se obtiene la convergencia uniforme a un mismo $M_\infty(\rho)$ de la sucesión diádica, con resto $O_{K,p}((1+j_0)^{-p-1})$. Comparando un entero cualquiera con la potencia de dos inmediatamente inferior se extiende a todos los tamaños. En particular converge $D_m$ mismo. Por (VarEntera) y separando $m<\sqrt n$ en la media de Cesàro,
$$
 \boxed{\begin{gathered}
 \chi(\rho)=\frac{2M_\infty(\rho)}{c}
   =\lim_{n\to\infty}\frac{V_n}{n}\ge\frac{v(\rho)}{v'(\rho)}>0,\\
 \left|M_n-M_\infty\right|+\left|V_n/n-\chi\right|
      \le C_{K,p}(\log(2+n))^{-p}.
 \end{gathered}}
 \tag{VarLim}
$$
En particular $\chi$ es finita localmente acotada. El argumento no extrae una subsucesión de pendientes para definirla.

El acoplamiento ordenado de [A] §3.2 da $\mathbb E|\eta_i^r-\eta_i^s|=|r-s|$. Por ello $Y_n^r/\sqrt n$ e $Y_n^s/\sqrt n$ difieren en primera norma a lo sumo en $2\sqrt n|r-s|$. Tienen norma cuarta acotada por [F, §5](../../notas/F/OSBD_Bernstein_apertura.md), (EspP), aplicado con (PresionFinal) del [Objetivo 1](../prueba_objetivo.md). Interpolando se obtiene
$$
       |V_n(r)/n-V_n(s)/n|\le C_K(\sqrt n|r-s|)^{1/3}.
$$
Así $\chi$ es continua. Tomando $n=\lceil|r-s|^{-1}\rceil$ para $0<|r-s|\le1$ en (VarLim) da incluso, para cada $p>0$,
$$
 |\chi(r)-\chi(s)|\le C_{K,p}(\log(2+|r-s|^{-1}))^{-p}.
 \tag{Continuidad}
$$

Por la simetría $a_{-j}=a_{j+1}$ para $j\ge1$, $a_0-a_1=\mathbb E f_0^2$ de [varianza §3](#capitulo-1), se deduce la regla
$$
  \sum_{j\in\mathbb Z}\operatorname{Cov}(f_0,\eta_j)
          =2 M_\infty=c\,\chi .
 \tag{SumaMixta}
$$
Las dos series laterales convergen por separado, con el resto de (VarLim). No se afirma convergencia absoluta en los sitios. Sí se tiene convergencia absoluta, uniforme en $K$, de la suma diádica
$$
 \sum_{j\ge0}\frac{|\operatorname{Cov}(Y_{2^j},Y_{2^{j+1}}-Y_{2^j})|}{2^j}
$$
por (VarLim) aplicado a la diferencia de las varianzas normalizadas, con $p>1$.

### 2. El núcleo es constante

En la malla ponemos
$$
 B_n(k/n)=\frac{h_k(0)-h_0(0)+\rho k}{\sqrt n},\qquad k\in\mathbb Z,
$$
con interpolación lineal. Para cada $q>2$, por (EspP),
$\|B_n(x)-B_n(y)\|_q\le C_{K,q}|x-y|^{1/2}$. Dentro de una arista se usa linealidad y entre aristas se quitan los dos trozos extremos. Esto da ajuste en $C_{\rm loc}(\mathbb R)$ y momentos uniformes de los supremos en compactos a cualquier orden fijo, por encadenamiento diádico tomando $q$ suficientemente grande.

Tomamos cualquier $\rho_n\to\rho$ en $K$ y cualquier límite subsecuencial $X$ de esos perfiles con pendientes $\rho_n$. Usamos [contactos §§6–7](#capitulo-3) con una extracción adicional. Para $x<y$, la medida antes de la extracción es
$$
 dx\,dy\int I_{\lfloor nx\rfloor,\lfloor ny\rfloor}\,\delta_{B_n}\,d\lambda ,
$$
con peso cero para índices coincidentes. Su límite tiene densidad $\mathcal K(x,y,X)$ con respecto a $dx\,dy$ por la ley de $X$. Entonces
$$
                      \mathcal K(x,y,X)=M_\infty(\rho)
                \quad\text{casi en todas partes}.
 \tag{Constante}
$$

En efecto, probamos primero contra un test espacial continuo de soporte compacto alejado de la diagonal, y una función cilíndrica acotada Lipschitz de un número fijo de valores del perfil. En dicho soporte $d=\lfloor ny\rfloor-\lfloor nx\rfloor$ es comparable a $n$. Trasladando los dos destinos a $0,d$, los valores y el ancla del perfil se calculan por diferencias de alturas a distancia $O(d)$ de esos destinos. La interpolación usa a lo sumo dos filas por posición. La constante de Lipschitz en unidades de $\sqrt d$ se mantiene acotada. Por (Factorizar) el test del perfil sale de la integral como su esperanza ordinaria multiplicada por $M_d(\rho_n)$, con error $o(1)$ uniforme. Por (VarLim) y continuidad de $c,\chi$, $M_d(\rho_n)\to M_\infty(\rho)$ uniformemente. El límite ordinario del test es el correspondiente a $X$. Esto identifica las medidas, pues las evaluaciones racionales generan la $\sigma$-álgebra boreliana de los perfiles continuos y se puede usar una clase numerable determinante. La diagonal es nula. Simetrizamos para $y<x$.

### 3. Ley conjunta, con las dos semirrectas

Fijamos $m\ge2$, $u\in\mathbb R^m$ con $\sum_i u_i=0$, y escribimos
$$
 \varphi(x)=\mathbb E\exp\left(\mathrm i\sum_j u_j X(x_j)\right).
$$
La función del vector de alturas es invariante por constantes y tiene todas las derivadas acotadas. Por (Derivar) aplicado a sus partes real e imaginaria y (Constante),
$$
 \partial_{x_i}\varphi
   =\frac{\chi(\rho)}2\sum_{j\ne i}
        u_i u_j\operatorname{sgn}(x_i-x_j)\,\varphi
       \quad\text{en distribuciones}.
$$
En cada región abierta de orden estricto de las posiciones el miembro derecho es $\varphi$ por la derivada en $x_i$ de
$$
              A(x)=\frac{\chi(\rho)}2\sum_{i<j}u_i u_j|x_i-x_j|.
$$
Luego $\varphi e^{-A}$ tiene gradiente nulo y es constante en esa región conexa. La igualdad es puntual por continuidad. Haciendo tender las posiciones juntas a cero desde cada región se obtiene constante uno. La continuidad extiende $\varphi=e^A$ a todas las posiciones, incluidas las repetidas.

Si $B$ es browniano bilateral estándar anclado en cero, con ramas independientes, su covarianza es $(|x|+|y|-|x-y|)/2$. Como $\sum u_i=0$, la función característica de $\sqrt{\chi(\rho)}B$ es precisamente $e^A$ para estos tests. Añadiendo una posición cero con coeficiente opuesto a la suma de los demás se quita la restricción, pues $X(0)=0$. Se han identificado **todas** las leyes conjuntas. No se usa una hipótesis de martingala del perfil, ni se deduce independencia de una mera ortogonalidad.

### 4. Principio de invariancia y controles por bloques

Por ajuste e identificación de todo límite subsecuencial, para cualquier $\rho_n\to\rho$ interior,
$$
     \boxed{\displaystyle B_n^{\rho_n}\ \Longrightarrow\
                  \sqrt{\chi(\rho)} B\quad\text{en }C_{\rm loc}(\mathbb R).}
 \tag{IB}
$$
En cualquier métrica de convergencia débil la distancia de las leyes a las correspondientes de $\sqrt{\chi(\rho_n)}B$ tiende a cero uniformemente en $\rho_n\in K$, por compacidad y continuidad. La misma prueba da convergencia de momentos de funciones continuas de crecimiento polinómico en el supremo de cualquier compacto fijo. Para $b\downarrow0$ se usa $n=\lfloor b^{-2}\rfloor$, $b\sqrt n\to1$ y el cambio espacial $y\mapsto y/(nb^2)$ para obtener exactamente la versión interpolada de [E, §10](../../notas/E/OSBD_limite_singular.md).

En particular (TB) de la consigna vale uniformemente para un número fijo de intervalos con extremos y frecuencias en compactos, siempre que los del pasado y el bloque ensayado tengan interiores disjuntos y estén en el orden indicado. En efecto se extraen extremos y frecuencias convergentes y se usan la continuidad de la evaluación, los momentos de §2 y la independencia del incremento browniano respecto de los del pasado. La suma centrada de gradientes corresponde al **opuesto** del incremento de $B_n$. Esto cubre incluso extremos contiguos. No se separan los dos límites necesarios para convertir un bloque en un solo sitio, por lo que este argumento no da por sí solo (T).

Las conclusiones dependen de (CU). La gaussianidad obtenida es espacial y estacionaria. La aplicación a la presión de la semilla requiere todavía el argumento dinámico de [E].

<a id="capitulo-20"></a>

## 20 · Abrir los intervalos de uno en uno · Prueba directa y tasa de (IB)

[Nota original](tasa.md) · [Índice](#índice-de-la-demostración)

Bajo (CU), en el equilibrio ordinario a pendiente $\rho\in K$ compacto interior y con las convenciones de [browniano §1](#capitulo-19), para cada $A,p>0$ tenemos
$$
 \boxed{\displaystyle
   d_{\rm BL}\big(\mathcal L(B_n|_{[-A,A]}),
           \mathcal L(\sqrt{\chi(\rho)} B|_{[-A,A]})\big)
                 \le C_{K,A,p}\,(\log(2+n))^{-p}.}
 \tag{IBcuantitativo}
$$
Aquí $d_{\rm BL}$ usa el supremo sobre funciones acotadas en módulo por uno y de constante Lipschitz a lo sumo uno para la distancia uniforme. Esta demostración usa (VarLim), (Comparar) y el argumento de (Factorizar). Evita la extracción de núcleos y la ecuación límite de [contactos](#capitulo-3). Se trata de otra identificación de la ley a partir de los mismos lemas de comparación.

### 1. Pruebas de muchas filas

Para una función acotada $F(h)$ de una lista finita de alturas, invariante por constantes, sean $L_k$ constantes de Lipschitz en cada coordenada por separado. Entonces
$$
      \left|\int B_{ab}F\,d\lambda-v\mathbb E F\right|
                \le C_K \sum_k L_k,\qquad a<b .
 \tag{UnidadLista}
$$
Si hace falta se agregan los destinos $a,b$ con constantes cero. En [contactos §§3–4](#capitulo-3), al integrar la diferencia de funciones con la coordenada $b$ activa se paga $\sum_{k\ne b} L_k I_{kb}^\circ$ por la cuenta de áreas. Al cambiar a $F(h)$ en los tramos donde difieren los indicadores se paga a lo sumo
$2m_i^2\mathbf1_{\{X_a>0,\ d_b>d_a\}}\sum_k L_k$. La sustitución final en la integral de $0$ a $f_b$ cuesta $L_b\mathbb E f_b^2/2$. El paso al pasado infinito se hace a lista fija y el término de borde inicial se anula en ese límite. Por (Peso), el resultado es independiente de la longitud de la lista.

Sea $d=b-a$, $n^{4/5}\le d\le C_A n$, con todas las filas de $F$ a distancia a lo sumo $C_A n$ de $a$. Para $n$ grande, por traslación caben en $[-d^2,d^2]$. Para todo $p>0$,
$$
 \left|\int I_{ab}F\,d\lambda-M_\infty(\rho)\mathbb E F\right|
 \le C_{K,A,p}(\log n)^{-p}
               \left(\|F\|_\infty+\sqrt n\sum_k L_k\right).
 \tag{Lista}
$$
En efecto el argumento de (TestExterior) de [comparación §5](#capitulo-18) se aplica simultáneamente a todas las filas en $[-d^2,d^2]$. La unión para el cono sigue siendo polinómica, usando si hace falta el radio $2d^4$ al corte superior. Las alturas en las dos actualizaciones se anclan en el mismo corte inferior, por lo que el error al omitir la losa es $\le d^{9/20}\sum_k L_k$ en el buen suceso. Los fallos cuestan $O_{K,p}((\log d)^{-p})$ por la misma transferencia (Palabra). Como $d^{9/20}/\sqrt n=O_A(n^{-1/20})$, con (Comparar), (UnidadLista) y (VarLim) resulta (Lista) por la cuenta de covarianza de (Factorizar). Estas cotas valen también para $F$ dependiente de $n$.

### 2. Desplazar a la derecha parte de los argumentos

Fijamos $l=\lfloor n^{9/10}\rfloor$, $m$ filas ordenadas $a_1\le\ldots\le a_m$ en $[-(A+1)n,(A+1)n]$ con repeticiones permitidas. Para $a=(a_i)$ ponemos
$$
 A_i=(a_i,a_i+l]\cap\mathbb Z,\qquad
 Q_i(a)=\frac{1}{l\sqrt n}\sum_{k\in A_i}(h_k+\rho k).
$$
Las alturas pueden llevar un ancla común. Sea $G$ de clase $C_b^3$ en $\mathbb R^m$, invariante por suma de constantes. Para $0\le r\le3$, sean $H_r$ los supremos de los valores absolutos de las derivadas parciales de orden $r$, incluyendo repeticiones, y $H_0=\|G\|_\infty$. Usamos $D_G=\sum_{r=0}^3 m^r H_r$. Para un grupo derecho $J=\{i_0+1,\ldots,m\}$, $1\le i_0<m$, ponemos $\partial_J=\sum_{i\in J}\partial_i$ y
$$
       s_{ij}=\frac1{l^2}\sum_{u\in A_i,\ k\in A_j}\operatorname{sgn}(k-u).
$$
Tomamos signo cero en la diagonal. Vamos a probar
$$
\begin{aligned}
 c n\,\mathbb E\big[G(Q(a+\mathbf1_J))-G(Q(a))\big]
  &= M_\infty\sum_{i\in J,\, j\le m}s_{ij}\mathbb E\partial_{ij}G(Q(a))
                  +O_{K,A,p}\big(D_G(\log n)^{-p}\big).
\end{aligned}
 \tag{Grupo}
$$
Las constantes en esta nota son independientes de $m$.

**Transporte.** El incremento de $Q_i$ para $i\in J$ es $-Y(A_i+1)/(l\sqrt n)$, donde $Y(A)$ suma los gradientes centrados de $A$. Por Taylor y (EspP), $n$ veces el incremento esperado de $G$ es
$$
       -\frac{\sqrt n}{l}\sum_{i\in J}
           \mathbb E[Y(A_i)\phi_i]+O_K\left(D_G(\sqrt n/l+1/l)\right),
       \qquad \phi_i=\partial_iG(Q(a)).
$$
El primer error viene de los dos bordes al trasladar $Y$. Denotamos por $X(A)$ la suma de $f_k-v$ sobre $A$. Para reemplazar $cY(A_i)$ por $X(A_i)$ usamos la primitiva
$R_i(t)=\int_0^t(X(A_i)-cY(A_i))(s)\,ds$. Por [varianza §§4 y 5.3](#capitulo-1),
$\sup_{t\le l}\|R_i(t)\|_2\le C_K l^{4/3}$. El generador en tiempo satisface
$$
 \|\mathcal L\phi_i\|_2
   \le C_{K,\epsilon}
   \left(\frac{m H_2}{\sqrt n}\,l^{-1/2+\epsilon}
                           +\frac{m^2 H_3}{ln}\right).
$$
En el término de primer orden la parte común $v/\sqrt n$ se cancela por invariancia. El resto usa (Transporte). En el de segundo orden cada pareja de ventanas tiene a lo sumo $l$ filas comunes y $\|f_k^2\|_2\le C_K$. Podemos calcular con ancla fija al inicio del tramo de tiempo, pues los tests son invariantes. Integrando $R_i\phi_i$ por partes hasta $l$ y usando estacionariedad se obtiene
$$
 |\mathbb E[(X(A_i)-cY(A_i))\phi_i]|
 \le C_K l^{1/3} H_1+C_K l^{4/3}\|\mathcal L\phi_i\|_2 .
$$
Como en [varianza §4](#capitulo-1) los términos compensados tienen media cero, con momentos finitos a lista y tiempo fijos. Tras sumar y multiplicar por $\sqrt n/l$ el costo es a lo sumo
$$
 C_{K,\epsilon} D_G\left(\sqrt n\,l^{-2/3}
                       +l^{-1/6+\epsilon}+n^{-1/2} l^{-2/3}\right).
$$

**Inserciones.** Para cada $u\in A_i$ aplicamos (FlujoVarios) de [contactos §4](#capitulo-3) a $\phi_i$. El error al cambiar el extremo terminal por $f_u\phi_i$ cuesta en esperanza a lo sumo $C_K m H_2/(l\sqrt n)$. La suma sobre las filas $v_0$ de los supremos de las derivadas $\partial_{h_k h_{v_0}}\phi_i$ está acotada por
$$
              \frac{m H_3}{ln}\sum_j\mathbf1_{k\in A_j}.
$$
Por (Area) se multiplica esta cota por $m_{\rm loc} I_{ku}^\circ$ y se suma sobre $k\ne u$, con $m_{\rm loc}$ el peso local de las dos filas de prueba en (Peso). Por tanto el resto integrado es $\le C_K m^2 H_3/n$ por $u$. El término principal, ya con el signo menos del traslado y el factor $\sqrt n/l$, es
$$
       \frac1{l^2}\sum_{i\in J,\,j\le m}
         \sum_{u\in A_i,\,k\in A_j,\ k\ne u}
         \operatorname{sgn}(k-u)\int I_{ku}^\circ\,\partial_{ij}G(Q(a))\,d\lambda .
$$
El costo total de los dos errores es $O_K(D_G(1/l+1/\sqrt n))$. Para $\partial_{ij}G(Q(a))$ la suma de constantes de Lipschitz en las alturas es $\le mH_3/\sqrt n$. Usamos (Lista) cuando $|k-u|\ge n^{4/5}$. En cada pareja de ventanas la proporción restante es $O(n^{4/5}/l)$ y allí basta $M_{|k-u|}\le C_K$ para $k\ne u$. Esto prueba (Grupo) eligiendo por ejemplo $\epsilon=1/24$. Todos los errores que son potencias negativas de $n$ se absorben en la cota escrita.

### 3. Abrir un hueco equivale a añadir un incremento independiente

Por antisimetría de $s_{ij}$, los términos con $i,j\in J$ se cancelan en (Grupo). Si $a_{i_0+1}-a_{i_0}\ge l$, entonces $s_{ij}=-1$ para $i\in J$, $j\notin J$. Por invariancia de $G$,
$$
       -\sum_{i\in J,\,j\notin J}\partial_{ij}G=\partial_J^2 G.
$$
Sea $T_J G(z)=\mathbb E G(z+\sqrt{\chi/n}\,N\mathbf1_J)$, donde $N$ es normal estándar independiente. Taylor hasta segundo orden cuesta $O_K(D_G n^{-3/2})$. Puesto que $M_\infty/c=\chi/2$, para cualquier hueco inicial $d=a_{i_0+1}-a_{i_0}\ge0$ se obtiene
$$
  |\mathbb E G(Q(a+\mathbf1_J))-\mathbb E T_JG(Q(a))|
    \le \frac{C_{K,A,p}D_G}{n}
                \big((\log n)^{-p}+\mathbf1_{\{d<l\}}\big).
 \tag{Abrir}
$$
Para $d<l$ basta $|s_{ij}|\le1$. La comparación es de esperanzas. No se supone independencia condicional de los bloques originales.

Comenzamos con todos los índices en el menor de los índices finales. En cada corte $i_0$ desplazamos sucesivamente el grupo derecho tantas unidades como la brecha final prescrita en ese corte. Los demás huecos no cambian. Hay $\le 2(A+1)n$ pasos y $\le ml$ con hueco previo menor que $l$. Cada operador $T_J$ preserva la invariancia y no aumenta $D_G$. Telescopamos (Abrir), usando en cada paso el test ya promediado por los incrementos de los pasos posteriores. Al inicio todas las coordenadas de $Q$ son iguales y su valor común desaparece del test. Los normales independientes acumulados dan exactamente los incrementos de un browniano en las posiciones $a_i/n$, desde la primera de ellas. Por invariancia se obtiene
$$
 \left|\mathbb E G(Q(a))
       -\mathbb E G\big((\sqrt\chi B(a_i/n))_{i\le m}\big)\right|
 \le C_{K,A,p}D_G\big((\log n)^{-p}+ml/n\big).
 \tag{NormalLista}
$$

### 4. Interpolar el perfil

Se fija el exponente final $p>0$ y se pone $L=\log(2+n)$. En $[-A,A]$ elegimos una malla de puntos $a_i/n$ que contenga el cero, cubra los dos extremos por fuera y tenga paso a lo sumo $2L^{-4p-4}$ y $m=O_A(L^{4p+4})$ para $n$ grande. Para las dos leyes de perfiles la esperanza de la seminorma de Hölder de exponente $1/4$ en $[-A-1,A+1]$ está uniformemente acotada. Basta sumar $2^{k/4}$ por el máximo de los incrementos de malla a nivel $k$ en la prueba diádica con momento ocho de §2 de [browniano](#capitulo-19). El error esperado de interpolar en la malla elegida es por tanto $O_{K,A}(L^{-p-1})$.

Aplicamos una función del test de $d_{\rm BL}$ al perfil interpolado con la coordenada de cero restada en todas las posiciones. La función de los $m$ argumentos así obtenida es invariante, acotada por uno y $2$-Lipschitz para la norma uniforme. Reemplazar los valores de la malla por las medias $Q$ en esta función cuesta $O_K(m\sqrt{l/n})$ por (EspP), tomando la misma ancla. Suavizamos la función de $m$ argumentos por convolución con gaussianas independientes de desviación $\epsilon=L^{-p-2}/m$. El error uniforme es $O(m\epsilon)$ y, para la función resultante $G$, $H_r\le C_r\epsilon^{-r}$, $r=1,2,3$, por las normas integrales de las derivadas de los factores gaussianos. Se conserva la invariancia. Así $D_G$ es a lo sumo una potencia fija de $L$. Se usa (NormalLista) con un exponente mayor que esa potencia más $p$. Todos los errores están acotados por $C_{K,A,p}L^{-p}$, lo que prueba (IBcuantitativo).

<a id="capitulo-21"></a>

## 21 · La cota de varianza por integralidad es estricta

[Nota original](estricta.md) · [Índice](#índice-de-la-demostración)

Bajo (CU), en el equilibrio ordinario y uniformemente para $\rho\in K\Subset I$, se tiene
$$
  \boxed{\displaystyle \inf_{n\ge1}D_n(\rho)\ge d_K>0,\qquad
           c\chi(\rho)\ge v(\rho)+2d_K.}
 \tag{Estricta}
$$
La constante se obtiene por una palabra fija de relojes. Usamos [contactos §1](#capitulo-3), [coalescencia §4](#capitulo-8) e [inversa](#capitulo-14), con el desempate inferior. El enunciado para $D_n$ no depende de haber probado (IB).

### 1. Un corte de partida con masa uniforme

Trabajamos con la medida $d\lambda$ de relojes ordinarios por conteo en $i$ y Lebesgue en $u<0$ para los destinos $a=0,b=n$. Escribimos $j=i+1$. Sea $E$ el evento de que, al añadir una marca en $j$ al tiempo $u$, resulte la separación elegida en esa marca. Por Mecke en la losa $[-T,0]$ la masa de $E$ en ese horizonte es la probabilidad de que los orígenes en $-T$ coincidan. En efecto se cuenta una sola separación cuando hay coincidencia por el desempate consistente. Al dejar $T\to\infty$ para cada $n$ fijo se obtiene $\int\mathbf1_E\,d\lambda=1$ por (DosOrigenes). Aquí basta incluso la prueba de (DensidadMonge) en [Objetivo 1 §22](../objetivo.md) para el árbol inferior y la unión sobre $n$ parejas vecinas. En el ambiente anterior a la adición, (Precios) de abajo implica directamente $J_i(u)$ y $D_i\le1$ de [Objetivo 1 §81.1](../prueba_objetivo.md), pues los máximos tras restar $P_i,Q_j$ quedan acotados por $0,1$ respectivamente cuando $h_i=0$.

Normalizamos las alturas en el corte restando la de $i$. Se pueden fijar un entero $C\ge1$ grande y $\tau\in(0,1/2)$ chico de modo que, con masa $\ge1/2$, se cumpla además
$$
       |h_k|\le C\quad(i-3\le k\le i+1),\qquad
       \text{no hay marcas en }[i-3,i+2]\times(u-2\tau,u).
 \tag{Inicio}
$$
En efecto se aplican (GradienteEstricto) a los cuatro gradientes y (RecienteEstricto) con duración uno al fallo del vacío, de probabilidad ordinaria $\le12\tau$ dados el futuro y la entrada a esa duración. Por (AristaCercana) se paga $O_K(e^{-k_K C}+\sqrt\tau)$, quitando el horizonte por monotonía. Sea $E_0$ el evento de todas las restricciones, incluyendo $E$.

Con $P,Q$ los precios futuros a los dos destinos desde $u$, en $E_0$ se tiene por [inversa](#capitulo-14)
$$
 h_j\le 0,\quad P_i\ge 1+P_j,\qquad Q_j\ge Q_i,\qquad
 h_k+P_k\le P_i,\quad h_k+Q_k\le1+Q_j\quad(\text{todo }k).
 \tag{Precios}
$$
Se usa la integralidad para $Q$. Son finitos $P_i,Q_j$, pudiendo ser $-\infty$ los precios de otros sitios. La marca que definía $E$ era hipotética y no se incluye en lo que sigue.

### 2. Desplazar el ensayo una fila y un poco hacia el pasado

En vez de intentar subir el gradiente en la propia fila de separación, ensayaremos el par $i-1,i$ en $u'=u-\tau$. En la caja vacía de (Inicio) imponemos exactamente estas marcas ordinarias, sin añadir la marca que definía $E$.

* Durante la primera mitad, $R=3C+10$ marcas en $i-2$.
* Durante la segunda mitad, $L+1$ marcas en $j$, seguidas de $L$ marcas en $i$, con $L=R+3C+10$.

Los demás relojes se conservan. En la caja se han incluido las filas de guarda, de modo que hasta $u$ ni el orden relativo con las marcas exteriores ni la posición temporal exacta de las nuevas letras importan. Las alturas fuera de las filas actualizadas no cambian respecto del caso vacío. Justo antes del ensayo la altura en $i-2$ es $H-1=R+\max(h_{i-3},h_{i-2})$. La marca de prueba en $i-1$ elevaría la altura de esa fila a $H$. Ponemos $B_0=1+\max(h_{i-1},0)$, la altura que daría la prueba sola en $i$. Así $H-B_0\ge3$.

Sea $Z$ el vector de alturas en los dos destinos con una sola marca de prueba en $i$, $\mathcal H$ con las marcas en orden $i,i-1$ y $\mathcal J$ en orden $i-1,i$. Las inserciones de prueba son al tiempo $u'$ para el cálculo con la palabra ordinaria recién descrita. Justo al llegar a $u$ las alturas en $(i-1,i,j)$ son respectivamente
$$
\begin{array}{c|ccc}
 &i-1&i&j\\ \hline
 Z&h_{i-1}&L+B_0&L+B_0+1\\
 \mathcal H&H&L+H&L+B_0+1\\
 \mathcal J&H&L+H+1&L+H+2 .
\end{array}
$$
La altura en $i-2$ es $H-1$ en los tres casos. En particular importa que las letras de $j$ precedan a las de $i$ en la segunda mitad. Las filas $i-2,i-1$ han crecido a lo sumo $R+2C+1<L$ respecto del ambiente vacío. Por (Precios) no pueden mejorar el máximo logrado desde $i,j$, y tampoco lo pueden hacer las otras filas no alteradas. Resulta
$$
\begin{array}{c|cc}
 & a & b\\ \hline
 Z & L+B_0+P_i & L+B_0+1+Q_j\\
 \mathcal H & L+H+P_i & L+\max(H+Q_i,B_0+1+Q_j)\\
 \mathcal J & L+H+1+P_i & L+H+2+Q_j .
\end{array}
$$
Con $h=H-B_0$ se sigue para el ensayo en $i-1,u'$ que
$$
 X_a=h,\quad d_a=1,\quad X_b=(h-1+Q_i-Q_j)^+\le h-1,\quad
 d_b=h+1-X_b .
$$
Luego $r=d_b-d_a=h-X_b$ y
$$
         D_{ab}=\sum_{z=0}^{r-1}\min(h,X_b+z)
                 =\sum_{z=X_b}^{h-1}z\ge h-1\ge1 .
$$

### 3. Costo bajo la ley ordinaria

Para cada $i,u$ fijos se condiciona en el exterior de la caja de (Inicio). La razón de la probabilidad de la palabra prescrita a la de la caja vacía es
$$
        \gamma_K=\frac{\tau^R}{R!}\frac{\tau^{2L+1}}{(2L+1)!}>0.
$$
La segunda fracción pide un orden fijo de las filas. El mismo exterior determina si, con la caja vacía, se tenía $E_0$. Se toma un ancla antes de la caja en ambos casos, restando la misma altura original en $i$. Por causalidad de la construcción ordinaria y por §2,
$$
 \mathbb E D_{ab}(i-1,u-\tau)\ge\gamma_K\,\mathbb P(E_0(i,u)).
$$
No se cambió la ley global del ambiente con una sustitución elegida después de ver los caminos. Se compararon dos eventos a índice y fecha fijos. Al integrar, el traslado $(i,u)\mapsto(i-1,u-\tau)$ es inyectivo y conserva conteo por Lebesgue en su imagen. Por positividad $D_n\ge \gamma_K/2$. Aplicar (VarEntera) y (VarLim) da (Estricta). En particular el coeficiente de la varianza temporal por unidad de tiempo excede al flujo medio en todos los compactos interiores.

<a id="capitulo-22"></a>

## 22 · La segunda derivada de la velocidad en todas las pendientes interiores

[Nota original](curvatura.md) · [Índice](#índice-de-la-demostración)

Suponemos (CU) en un intervalo abierto $I$, con $\rho$ en un compacto interior $K$ y las ampliaciones necesarias contenidas en $I$. Sean $\kappa,\Gamma$ constantes positiva inferior y finita superior para las secantes de $v'$ en una ampliación. Usamos las estimaciones **cuantitativas** (Continuidad) de [browniano §1](#capitulo-19) e (IBcuantitativo) de [tasa](#capitulo-20). El resultado es
$$
 \boxed{\begin{gathered}
 v\in C^2(I),\qquad \kappa\le v''(\rho)\le\Gamma,\\
 |v''(r)-v''(s)|\le C_{K,p}(\log(2+|r-s|^{-1}))^{-p}\\
 (r,s\in K,\ r\ne s,\ p>0).
 \end{gathered}}
 \tag{Curvatura}
$$
La prueba usa sólo la media exacta de una altura de equilibrio y suavizado por una entrada auxiliar gaussiana. No usa una expansión de la presión ni presupone que los límites de la forma reescalada sean cuadráticos.

### 1. Variar la pendiente manteniendo fijos el tiempo y la salida

Sean $n$ entero grande, $t=n^{3/2}$, $m=\lfloor ct\rfloor$, $c=v'(\rho)$ y $r=\rho+z/\sqrt n$ con $|z|\le1$. Ponemos
$$
 q_{\rho,n}(z)=n[v(r)-v(\rho)-cz/\sqrt n],\qquad
 A_i=\frac{A_{0,t}(i,m)+\rho(m-i)-t v(\rho)}{\sqrt n}.
$$
El premio $A_{0,t}(i,m)$ es $-\infty$ sin acceso. Sólo depende de los relojes futuros, independientes del perfil de equilibrio $\mu_r$ anclado en cero. Entonces
$$
 X(z)=\max_i\left\{A_i+B_n^r(i/n)-z i/n\right\}
     =\frac{h_m^r(t)+\rho m-t v(\rho)}{\sqrt n},\qquad
 q_{\rho,n}(z)=\mathbb E X(z)+\frac{z(m-ct)}{n}.
 \tag{Media}
$$
En efecto $\mathbb E h_m^r(t)=tv(r)-rm$. La altura de la derecha se mide desde $h_0^r(0)$. No es necesario construir las entradas de todas las pendientes en un mismo ambiente.

Se tiene $\sup_{|z|\le1}\|X(z)\|_a\le C_{K,a}$ para todo $a\ge1$. Por (CU), $q_{\rho,n}(z)$ está acotado y $m$ se aparta de $\lfloor v'(r)t\rfloor$ en $O_K(n)$. Se aplica (Transporte) de [varianza §5.2](#capitulo-1) a la altura característica a pendiente $r$ y (EspP) al desplazamiento adicional centrado en el mismo tiempo.

### 2. Una aproximación uniforme y suave

Sea $L=\lceil\log(2+n)\rceil$. Para entradas $Z$ definimos
$$
 F(Z)=\max\{-L,\ \max_{|i|\le nL}(A_i+Z(i/n))\}.
$$
Esta función aleatoria es 1-Lipschitz en el perfil de entrada para la norma uniforme en $[-L,L]$, incluso si la restricción deja la lista de accesos vacía. Afirmamos que con $B$ un browniano bilateral estándar independiente de los relojes,
$$
 f_{\rho,n}(z)=\mathbb E F\big(\sqrt{\chi(\rho)} B(\cdot)-z\,\cdot\big)
$$
satisface
$$
 \sup_{|z|\le1}|f_{\rho,n}(z)-q_{\rho,n}(z)|
       \le C_{K,p}L^{-p}\quad(p>0),\qquad
 \sup_{|z|\le1}|f_{\rho,n}'''(z)|\le C_K L^{5/2}.
 \tag{Suave}
$$

**Recorte.** Reemplazamos $X(z)$ por $F(B_n^r-z\,\cdot)$. Para todo $i$ se tiene
$$
 A_i\le \max_{\pm}
       \frac{W_t^m(\rho\pm 5/\sqrt n)-t v(\rho\pm5/\sqrt n)}{\sqrt n}
                    +C_K-5|i|/n .
$$
Se toma el signo opuesto al de $i$, usando $|m-ct|\le1$ y (CU). Aquí $W_t^m(s)=\max_i(A_{0,t}(i,m)+s(m-i))$. La parte positiva del máximo centrado y normalizado de la derecha tiene cola exponencial uniforme por (PresionFinal) y supermultiplicatividad al parámetro $1/\sqrt n$. Además
$$
 \mathbb P\{\exists |i|>nL:\ |B_n^r(i/n)|>|i|/n\}\le C_{K,p}L^{-p}
$$
para todo $p>0$, por la cota maximal de (EspP) en radios $2^j nL$ con momentos de orden arbitrario, sumando las coronas. Así, salvo errores de esa magnitud, todo candidato exterior es inferior a $-L$. También $X(z)\ge -L$ salvo errores del mismo orden por §1. En el fallo, la diferencia absoluta es a lo sumo $|X(z)|+L$ porque el máximo restringido y recortado está entre $-L$ y $\max(-L,X(z))$. Cauchy–Schwarz a orden de error suficientemente grande prueba el recorte en media con resto $O_{K,p}(L^{-p})$.

**Cambiar la ley de entrada.** En $[-L,L]$ el proceso $B_n^r(y)$ es exactamente $\sqrt L\, B_{nL}^r(y/L)$ con la misma entrada. Para los perfiles auxiliares gaussianos la misma identidad vale en ley. Con los relojes fijados, la diferencia
$$
 F\big(\sqrt L\,U(\cdot/L)-z\,\cdot\big)-F(-z\,\cdot)
$$
es $\sqrt L$-Lipschitz en $U$ sobre $[-1,1]$, acotada en módulo por $\sqrt L\|U\|_\infty$. Truncándola entre $-L^2$ y $L^2$, se usa (IBcuantitativo) a tamaño $nL$, pendiente $r$ y radio uno, pagando a lo sumo $C_{K,a} L^2(\log(nL))^{-a}$ para cada $a>0$. El costo de truncación es $O_{K,p}(L^{-p})$ por los momentos de orden arbitrario de los supremos del perfil y del browniano. Las cotas no dependen de los relojes fijados. Para sustituir $\sqrt{\chi(r)}$ por $\sqrt{\chi(\rho)}$ se usa el mismo browniano, con costo en media $\le C_K\sqrt L\,|\chi(r)-\chi(\rho)|=O_{K,p}(L^{-p})$ por (Continuidad) y la cota inferior de $\chi$. Con (Media) resulta la primera mitad de (Suave). Sólo se ha aplicado el principio de invariancia cuantitativo en un compacto espacial fijo.

**Derivar.** Fijamos $\chi=\chi(\rho)$ y $Z=\sqrt\chi B$. Por traslado de los incrementos gaussianos en la malla desde $-L$ hasta $L$, la ley de $Z(y)-zy$ en los nodos es la de $Z$ con densidad
$$
       D_z=\exp\{z S-z^2 V/2\},\qquad
       S=\frac{Z(-L)-Z(L)}{\chi},\qquad V=\frac{2L}{\chi}.
$$
En efecto cada incremento orientado de izquierda a derecha tiene media trasladada $-z/n$ y varianza $\chi/n$, y el perfil se reconstruye fijando el cero. Por tanto
$$
 f_{\rho,n}'''(z)=
        \mathbb E\left[D_z F(Z)
                 \left((S-zV)^3-3V(S-zV)\right)\right].
$$
A $n$ fijo se puede derivar bajo la integral en cada compacto por integrabilidad gaussiana del factor de densidad y la cota de $F$ por el recorte inferior, el máximo inclinado a $\rho$ y el supremo del perfil. Bajo la densidad $D_z$, $S-zV$ es normal centrada de varianza $V$ y la norma dos de $F(Z)$ es $\le C_K L$ para $|z|\le1$ por esas mismas cotas. Cauchy–Schwarz da $C_K L V^{3/2}\le C_K L^{5/2}$. Esto concluye (Suave).

### 3. Comparar dos pasos de diferencias finitas

Para $h>0$ sea $D_h^2v(\rho)=[v(\rho+h)+v(\rho-h)-2v(\rho)]/h^2$. Por (Suave), para $s>0$ y $0<z=s\sqrt n\le1$,
$$
 |D_s^2v(\rho)-f_{\rho,n}''(0)|
    \le C_{K,p}L^{-p} z^{-2}+C_K L^{5/2}z .
$$
En efecto $D_s^2v(\rho)$ es la diferencia segunda de $q_{\rho,n}$ con paso $z$, y se usa Taylor para $f_{\rho,n}$.

Fijamos $a>0$, $\ell=\log(1/h)$ y elegimos, para $h$ pequeño,
$$
 M>a+3,\qquad n=\lfloor h^{-2}\ell^{-2M}\rfloor,\qquad p>2M+a.
$$
Para todo $h/2\le s\le h$ tenemos $z\asymp\ell^{-M}$ y $L\asymp\ell$, uniformemente en $s$. **La misma función** $f_{\rho,n}$ sirve para todos esos pasos. Así
$$
 \sup_{\rho\in K,\ h/2\le s\le h}|D_s^2v(\rho)-D_h^2v(\rho)|
                \le C_{K,a}(\log(1/h))^{-a}.
 \tag{DosPasos}
$$
Con $a>1$ la cota es sumable en escalas diádicas. Por telescopio, uniformemente en cada compacto, $D_h^2v$ converge a una función continua $\lambda$ con error $O_{K,p}((\log(1/h))^{-p})$ para cada $p>0$. En distribuciones estas diferencias tienden a $v''$, pues contra un test suave de soporte compacto se traslada la diferencia al test. Así $v''=\lambda$ clásicamente, integrando dos veces en cada intervalo compacto. Las cotas $\kappa,\Gamma$ se heredan de (CU).

Finalmente, el teorema fundamental del cálculo y la cota Lipschitz de $v'$ dan
$|D_h^2v(r)-D_h^2v(s)|\le 2\Gamma |r-s|/h$ para $r,s$ suficientemente próximos en $K$. Tomar $h=\sqrt{|r-s|}$ en la comparación con $\lambda$ da (Curvatura). En particular el desarrollo cuadrático con resto $o(h^2)$ es uniforme en compactos interiores. Por $g(c)=v(\rho)-\rho c$ e inversión de $v'$, también $g\in C^2(v'(I))$ y
$$
     g'(c)=-\rho,\qquad g''(c)=-1/v''(\rho).
$$
Se mantiene (CU) como hipótesis en todo el argumento.

<a id="capitulo-23"></a>

## 23 · Promedio local y coeficiente cúbico de las dos presiones

[Nota original](coeficiente.md) · [Índice](#índice-de-la-demostración)

Se aplica y se verifica [E, §§10.1–10.6](../../notas/E/OSBD_limite_singular.md) con las hipótesis del Objetivo 2. La versión que sigue permite pendientes móviles. El insumo espacial es [browniano](#capitulo-19). Para la uniformidad del coeficiente final se aplica además [curvatura](#capitulo-22), sólo en el último paso.

### 1. Presiones, hipótesis y conclusiones

Se mantiene (CU) en un intervalo abierto $I$. Sea $\rho\in K\Subset I$, $c=v'(\rho)$, $\chi=\chi(\rho)$, y escribamos $A_{s,t}(i,j)$ para el máximo entre los puntos, con valor $-\infty$ cuando no hay acceso. Para la semilla $H(t,n)=A_{0,t}(0,n)$, se usa $e^{bH}=0$ en falta de acceso, $b>0$. Mantenemos
$$
\begin{aligned}
 W_t^x(r)&=\max_i\{A_{0,t}(i,x)+r(x-i)\},\\
 P(b,r)&=\Phi(b,br)=\lim_{t\to\infty}t^{-1}\log\mathbb E e^{b W_t^x(r)},\\
 L_c(b)&=\lim_{n/t\to c,\,t\to\infty}t^{-1}\log\mathbb E e^{b H(t,n)},\\
 \Delta_b(r)&=P(b,r)-bv(r).
\end{aligned}
$$
La ley de las alturas de equilibrio es $\mu_r$ ordinaria en un instante fijo, salvo las inclinaciones finitas que se especifican abajo. Los relojes del futuro son independientes de la entrada.

Recordamos las dualidades de [A, §§2 y 11.3](../../notas/A/OSBD_integrabilidad_bulk.md),
$$
 g(c)=\min_r\{v(r)-cr\}=v(\rho)-c\rho,\qquad
 L_c(b)=\inf_r\{P(b,r)-bcr\}.
 \tag{Dual}
$$
Para la segunda, concatenar en rectas de velocidad $x>0$ da el supremo de las tasas puntuales a tiempo $k/x$ con $k$ avances. Los extremos redondeados se completan con fracción de tiempo $\epsilon$ y costo logarítmico por tiempo $O_x(\epsilon)$ por la cota inferior de una masa de Poisson. De ahí la extensión del límite y su concavidad en $x$ por concatenación, incluyendo el tramo vertical en cero. El máximo de los pesos con extremo común domina cada sumando y está dominado por su suma. A $b,r$ fijos se recorta en $n\le Dt$ con error exponencial arbitrariamente pequeño en tasa al crecer $D$, por la cota factorial $(2t)^l/l!$ para cobrar $l\ge n$ marcas. Para esos $O(t)$ sumandos basta el supremo sobre rectas exactas. Se obtiene $P(b,r)=\sup_{x\ge0}\{L_x(b)+brx\}$, y una recta de soporte en $c$ da (Dual).

Verificamos las cuatro hipótesis de [E] en una ampliación compacta fija de $K$.

* **(CS).** Se cumple $\kappa h^2/2\le v(r+h)-v(r)-v'(r)h\le\Gamma h^2/2$ por integración de las cotas de secantes de (CU). Además $v'(r)$ está separado de cero y uno.
* **(BE).** Por [Objetivo 1, §84](../prueba_objetivo.md), (PresionFinal), y [F, §5](../../notas/F/OSBD_Bernstein_apertura.md), (EspP) a potencia tres, $\log\mathbb E_{\mu_r} e^{a(h_i-h_j+r(i-j))}\le C_K a^2|i-j|$ para $|a|\le a_K$. Es un enunciado en tiempo ordinario.
* **(UC).** Para $0<a<a_K$,
$$
 0\le\Delta_a(r)\le C_K a^3,\qquad
 \log\mathbb E e^{a(W_t^x(r)-t v(r))}\le t\Delta_a(r).
$$
La primera cota inferior se obtiene por Jensen y la definición de $v$. La superior es (PresionFinal). La última desigualdad vale por supermultiplicatividad, prolongando desde el ganador de la losa posterior por una losa independiente. Esto evita el término mixto de [E].
* **(IB).** Por [browniano §§2–4](#capitulo-19) vale en la malla $i b^2$ para $b(h_i-h_0+ri)$ con interpolación. El coeficiente $\chi(r)$ es continuo, finito y separado de cero. Se permite $r\to r_*$ dentro de la ampliación.

Probaremos, uniformemente en $\rho\in K$ y $|\theta|\le U$ fijo, que
$$
 \boxed{\displaystyle
 P(b,\rho+b\theta)=
       b\int_{-1/2}^{1/2}v(\rho+b\theta+\chi b y)\,dy+o_{K,U}(b^3).}
 \tag{Prom}
$$
El promedio no requiere usar una derivada segunda. El último paso dará
$$
 \boxed{\displaystyle
 \frac{\Delta_b(\rho)}{b^3},\quad
 \frac{L_c(b)-bg(c)}{b^3}
     \ \longrightarrow\ \frac{\chi(\rho)^2 v''(\rho)}{24}}
 \tag{CLP}
$$
localmente uniformemente en $\rho$.

### 2. Separar los tres tubos antes de inclinar

Damos las estimaciones de [E, §§10.1–10.2] en la versión usada aquí. Escribimos $Z_i=h_i-h_0+ri$ para el ruido espacial en $\mu_r$ y
$Y_s^x=h_x(s)-h_{x-\lfloor s v'(r)\rfloor}(0)+r\lfloor s v'(r)\rfloor-sv(r)$.
Este último tiene media cero. Para $m\ge1$, $0<\alpha\le1$, $s>0$, $y\ge1$ e intervalo $J$ con a lo sumo $m$ sitios,
$$
\begin{aligned}
 \mathbb P\{\max_{|i|\le m}|Z_i|>y\}
    &\le C e^{-k\min(y^2/m,y)},\\
 \mathbb P\{\sup_i(|Z_i|-\alpha |i|)>y\}
    &\le C e^{-k\alpha y},\\
 \mathbb P\{Y_s^x>y\}
    &\le C e^{-k\min(y^{3/2}/\sqrt s,y)},\\
 \mathbb P\{\max_{x\in J}(W_s^x(r)-sv(r))>y\}
    &\le C e^{-k\min(y^{3/2}/\sqrt s,y^2/m,y)} .
\end{aligned}
 \tag{Ventanas}
$$
Para la primera se encadena (BE) en una malla diádica con umbrales $C(\sqrt{m2^{-j}(u+j)}+u+j)$ a nivel $j$, con fallo total $\le C e^{-ku}$ para $1\le u\le\log(e+m)$. La suma es $O(\sqrt{mu})$, pues $\log^2(e+m)\le C\sqrt m$. Para $u$ mayor basta unir directamente sobre sitios con umbral $C(\sqrt{mu}+u)$. La segunda sale por coronas desde radio $\lceil y/\alpha\rceil$ para $\alpha y\ge1$, y aumentando $C$ en el resto. Para la tercera se comparan los premios con las dos pendientes $r\pm\alpha$ desde el ancla característica. El error de centrado es a lo sumo $C s\alpha^2+\alpha$, la entrada se paga con la segunda cota y los dos máximos con (UC) a parámetro $\alpha$, eligiendo $\alpha=\gamma\min(1,\sqrt{y/s})$ con $\gamma$ pequeño. La última línea se obtiene para el máximo de los $Y$ usando diferencias espaciales a ambos tiempos. Para los $W$ se usa Jensen en el perfil inicial, pues el máximo de las medias es menor o igual a la media del máximo. La cola se transfiere integrándola desde $y/2$ y dividiendo por $y/2$ cuando el exponente es al menos uno. Usaremos la última cota directamente en cada pendiente vecina con su propio equilibrio auxiliar, permitido por la uniformidad de las hipótesis.

Fijamos $T\ge1$ y $A$ suficientemente grande. Sean
$$
 t=T b^{-3},\quad n=\lfloor ct\rfloor,\quad N=\lceil b^{-2}\rceil,\quad
 D=\lceil ATN\rceil,\quad H_*=\epsilon_0 A^2 T,\quad M=8D .
$$
En $\mu_\rho$, $X_j=bY_t^{j+n}$. Para $\widehat X_j$ se restringen las trayectorias a $|x-j-cs|\le D$ y se recorta el resultado entre $\pm H_*$, asignando $-H_*$ si no hay acceso. Con $\epsilon_0$ pequeño fijo,
$$
    \limsup_{b\downarrow0}\sup_{\rho\in K}
            \mathbb P\{\widehat X_j\ne X_j\}\le C e^{-k A^3T}.
 \tag{Rec}
$$

**Trayectorias altas.** Basta $j=0$. Para el nivel diádico $l$ de $[0,t]$ ponemos $u=t2^{-l}$, $d=\alpha_0 D2^{-l/4}$, eligiendo $\sum_l d<D/8$. Se detiene en el primer $d/u\ge8$, con $d/u\le16$ y duración final comparable con $A^{4/3}T b^{-5/3}$. Si los incrementos centrados no exceden $d$ en módulo en cada nivel, todos los nodos quedan en el tubo por suma desde el extremo final, y entre los últimos nodos por monotonía. En el primer nivel que falla se puede tomar una celda $[s,s+u]$ con posiciones $i,y$ en los extremos, $|\Delta|=|y-i-cu|>d$ y $|y-c(s+u)|\le D/2$. En efecto se prefiere la mitad derecha si falla, y si sólo falla la izquierda la derecha da la cota del extremo. En nivel cero se usa el destino.

Para esa celda se acota la altura centrada sin factor $b$ por la suma de
$$
 h_i(s)-h_0(0)+\rho i-sv(\rho),\quad
 A_{s,s+u}(i,y)+\rho(y-i)-uv(\rho),\quad
 W_{t-s-u}^n(\rho)-(t-s-u)v(\rho)
$$
con los relojes de cada tramo. Sea $a=\gamma d/u$ con $\gamma$ pequeño. En el segundo término se cambia a $\rho\pm a$ con el signo de $\Delta$, a costo $ad/16-a|\Delta|$ además del máximo lineal centrado en esa pendiente. El primer término es una corriente característica y un incremento espacial a tiempo $s$ desde $\lfloor cs\rfloor$. Las dos primeras cotas de (Ventanas) dan para todos los $i$ el mayorante del ruido
$ad/16+(a/4)(|i-\lfloor cs\rfloor|-D)^+\le ad/16+a|\Delta|/4$, usando el radio $D$ y la penalización desde sus extremos. Para la corriente inicial, los máximos centrales en toda la ventana de $y$ y el último término se usa umbral $ad/16$. Omitimos tramos vacíos. Todas las excepciones juntas cuestan $\le C e^{-kA^3T2^{l/2}}$ por (Ventanas), pues $ad\asymp A^2 T b^{-1}2^{l/2}$ y cada uno de $(ad)^2/D,(ad)^{3/2}/\sqrt t,a^2d,ad$ domina $A^3T2^{l/2}$ salvo constantes. La suma buena es $\le 5ad/16-3a|\Delta|/4<-ad/4$, incompatible con $X_0\ge-H_*$ para $\epsilon_0$ pequeño. La unión sobre $2^l$ celdas y los niveles es sumable.

**Recorte inferior.** Para el segundo tubo en $M$ usamos otro perfil inicial independiente con ley $\mu_\rho$. Su máximo restringido sin recorte es independiente del primero y vale al menos $-H_*/8$ con probabilidad $\ge1/2$ para $A$ grande, por la estimación anterior y $\mathbb E X_M^-\le CT^{1/3}$ por media cero y (Ventanas). Al restituir el perfil original en ese tubo se conserva $X_M\ge-H_*/4$ salvo errores de ruido inicial $>H_*/16$ en uno de los dos perfiles en unidades de $b$. Si simultáneamente el primer máximo restringido es menor que $-H_*$, o falló la estimación de trayectorias altas, o $X_M-X_0>H_*/2$. Esta última diferencia se calcula con el mismo perfil y los mismos relojes y se controla por (BE) a ambos tiempos. Los errores tienen límite superior $\le C e^{-kA^3T}$ por $H_*^2/(b^2D)\asymp A^3T$. La independencia inicial de los dos cálculos restringidos da el mismo costo para la cola inferior del primero. Para la superior basta (Ventanas). Esto prueba (Rec).

### 3. Balance de tres fronteras

Sean $|u|,|w|\le U$ y $A$ suficientemente grande según $U$. En el perfil de entrada ponemos $B_b(i b^2)=b(h_i-h_0+\rho i)$, e inclinamos la ley de entrada con la densidad normalizada
$$
      D_{u,w}\ \propto\ \exp\{-u B_b(-Mb^2)+w B_b(Mb^2)\}.
$$
La norma de cada orden fijo $p\ge1$ de esta densidad es $\le e^{C_{U,p}AT}$ por (BE), Hölder y Jensen. Escribimos $\mathbb E_{u,w}$ para la esperanza inclinada. El perfil reanclado en $n$ al tiempo $t$ cumple
$B_{b,t}(jb^2)=B_b(jb^2)+X_j-X_0$. Por estacionariedad de la ley ordinaria, la densidad análoga en el perfil final tiene la misma normalización. Por tanto
$$
        \mathbb E_{u,w} e^{-uX_{-M}+(u-w)X_0+wX_M}=1 .
 \tag{Mov}
$$
En el fallo de cualquiera de los tres recortes se controla **todo el integrando con la densidad inicial** por la densidad final en segunda norma. Para los términos recortados basta la densidad inicial y el factor $e^{4U H_*}$. Por (Rec) el costo de hacer los tres recortes en (Mov) tiene límite superior $C e^{-k A^3T}$, aumentando $A$ si hace falta.

Con entrada browniana en la malla $ib^2$, de varianza $\chi$ y derivas $\chi u$ en la rama izquierda y $\chi w$ en la derecha, escribimos
$$
       M_b(u,w)=\mathbb E_{\rm Br}^{u,w} e^{(u-w)\widehat X_0},
         \qquad F_b(u,w)=\log M_b(u,w).
$$
La entrada es el ruido sobre $-\rho i$, en unidades de $b$, y se conservan los relojes. En (Mov) recortada podemos reemplazar la entrada inclinada por la browniana con esas derivas en $[-Mb^2,0]$, $[0,Mb^2]$ y deriva cero fuera de ambos tramos. El error es $o_b(1)$ para $T,A$ fijos. En efecto, en cualquier sucesión de pendientes y parámetros podemos extraer límites. Por (IB) se acopla la entrada ordinaria en un compacto fijo que contiene las tres ventanas con $\sqrt{\chi(\rho)}B$, usando la continuidad de $\chi$ si la pendiente se mueve. Las densidades convergen en primera norma por (BE) y la continuidad en los valores de los dos extremos. Bajo la densidad gaussiana se obtienen las derivas indicadas por traslación de los incrementos. Los máximos recortados son 2-Lipschitz en las alturas reescaladas al incluir el ancla, o constantes sin acceso. Sólo se integran funciones acotadas con constantes uniformes para $A,T,U$ fijos.

En los tubos disjuntos los relojes y los incrementos brownianos son independientes. En las fronteras de izquierda a derecha las parejas de derivas divididas por $\chi$ son $(0,u),(u,w),(w,0)$. Resulta
$$
 \limsup_{b\downarrow0}|M_b(0,u)M_b(u,w)M_b(w,0)-1|
     \le C e^{-k A^3T}.
$$
Tomando logaritmos y restando el caso $w=0$,
$$
 \limsup_{b\downarrow0}|F_b(u,w)-F_b(u,0)+F_b(w,0)|
     \le C e^{-k A^3T}.
 \tag{Adit}
$$
Aquí y en adelante el límite superior incluye el supremo en $\rho\in K$ y en los parámetros acotados indicados, manteniendo fijas las longitudes positivas de los intervalos cuando se especifique.

### 4. Comparar momentos positivos y presión

Sean $d=u-w>0$ fijo, $m=(u+w)/2$, $r=\rho-\chi m b$, y
$$
 Q_b(s)=\frac{v(\rho-\chi b s)-v(\rho)+c\chi b s}{b^2}.
$$
Por (CU) estas funciones son no negativas y equi-Lipschitz en compactos. Para el ruido browniano con derivas de §3 se tiene, en $|y|\le M b^2$,
$$
         \mathbb E_{\rm Br}^{u,w}e^{dZ(y)}=e^{d\chi m y}.
 \tag{Med}
$$
Para $y<0$ el logaritmo es $d\chi u y+d^2\chi|y|/2$, y para $y>0$ se cambia $u$ por $w$. En la entrada real bajo $\mathbb E_{u,w}$ vale la misma identidad con error relativo $o_b(1)$ uniforme a $T,A$ fijos, por (IB) y (BE) a lo largo de cualquier sucesión de posiciones con límite reescalado, pues la referencia es uniformemente positiva en esa ventana.

**Cota por arriba.** En el tubo central se divide el conjunto de orígenes en $O(1+AT)$ bloques de $N$ sitios, separando en cero. En cada uno el máximo de $e^{d(Z(y)-\chi m y)}$ tiene media $\le C_U$, por (Med) en el extremo más próximo a cero, independencia hacia fuera y la cota del supremo browniano en longitud $\le2$. Para el resto del premio se usa
$$
\begin{aligned}
 &b[A_{0,t}(i,n+x)+\rho(n+x-i)-tv(\rho)]+\chi m b^2 i\\
 &=b[A_{0,t}(i,n+x)+r(n+x-i)-tv(r)]
             +TQ_b(m)+\chi m b^2(n+x-ct).
\end{aligned}
 \tag{Pendiente}
$$
Tomando $x=0$, maximizando sin restricción e integrando en los relojes con (UC),
$$
 M_b(u,w)\le e^{-dH_*}+C_U(1+AT)
           \exp\{dTQ_b(m)+O_U(b^2)+t\Delta_{db}(r)\}.
 \tag{Arr}
$$
Por otra parte (Ventanas) da $\mathbb E e^{q X_0}\le C_q e^{C_q T}$ para cada $q>0$ fijo y $b$ chico, integrando la cola con exponente $\min(y^{3/2}/\sqrt T,y/b)$ en unidades de $b$. Usando Hölder, (Rec), la densidad y el paso browniano del §3 se tiene
$$
     \limsup_{b\downarrow0}|M_b(u,w)-\mathbb E_{u,w}e^{dX_0}|
        \le C e^{-k A^3T}.
 \tag{Pos}
$$

**Cota por abajo.** Sean $I_j=[jN,(j+1)N)\cap\mathbb Z$ y
$$
 Z_j^*=\max_{i\in I_j,\,x\in I_0}
       \exp\{db[A_{0,t}(i,n+x)+r(n+x-i)-tv(r)]\}.
$$
Al componer $l$ losas, usamos en tiempo $jt$ los bloques trasladados por $jn$. Para un extremo final fijo se suma sobre las secuencias de bloques anteriores y se domina cada tramo por su máximo de bloque. Por Tonelli, traslación e independencia temporal, el momento lineal centrado a tiempo $lt$ es a lo sumo $(\sum_j\mathbb E Z_j^*)^l$. Dejando $l\to\infty$ se obtiene
$$
             e^{t\Delta_{db}(r)}\le\sum_j\mathbb E Z_j^* .
 \tag{Blo}
$$
Importa pagar por bloques y evitar una pérdida $\log N$ al bajar $b$.

Para $|j|>2AT$ usamos $r'=r-b\,\operatorname{sgn}(j)$. El costo de volver a $r$ en el exponente dividido por $d$ es
$$
 b^2\operatorname{sgn}(j)(n+x-i)+bt[v(r')-v(r)]
              \le -|j|+C_U(T+1)
$$
por $b^2 N\ge1$ y (CS) alrededor de $\rho$. Por (Ventanas) en $r'$, el máximo sobre $x\in I_0$ de $b(W_t^{n+x}(r')-tv(r'))$ tiene momento exponencial a parámetro $d$ a lo sumo $C_U e^{C_U dT}$. Basta integrar por encima de $C_U T$, donde la tasa lineal en el umbral supera $2U+1$ para $b$ pequeño. Así los lejanos suman a lo sumo $C_{d,U}e^{(C_U-2A)dT}$. Se fija $A$ según $U$, independientemente de $d$, y se toma $T$ grande para $d$ fijo.

Para $|j|\le2AT$ todos los orígenes están en $[-M,M]$. Elegimos los ganadores $i,x$ por los relojes antes de integrar la entrada. Sin acceso el peso vale cero. Por (Med) real y (Pendiente), evaluando desde ese origen hacia el sitio $n+x$ y comparando con la altura en $n$,
$$
\begin{aligned}
 \mathbb E Z_j^*
   &\le(1+o_b(1)) e^{-dTQ_b(m)+C_U}\,
                \mathbb E_{u,w} e^{dX_0+dV_b},\\
 V_b&=b\max_{x\in I_0}|h_{n+x}(t)-h_n(t)+\rho x|.
\end{aligned}
$$
Aquí $b^2|n+x-ct|=O(1)$. Para $0<\delta<1/2$, Hölder con pesos $1-\delta,\delta/2,\delta/2$ sobre $e^{dX_0},e^{2dX_0},e^{2dV_b/\delta}$ da
$$
 \log\mathbb E_{u,w}e^{dX_0+dV_b}
 \le (1-\delta)\log\mathbb E_{u,w}e^{dX_0}
                        +C_U\delta AT+C_{\delta,U}.
$$
En los dos últimos momentos se paga la densidad en segunda norma y se usa (Ventanas) en la ley original, para $V_b$ a tiempo final por estacionariedad. El logaritmo de la derecha se sustituye por $F_b$ con error en límite superior $O(e^{-k'A^3T})$ por (Pos) y $M_b\ge e^{-dH_*}$, aumentando $A$.

Los lejanos aportan a lo sumo la mitad de (Blo) para $T$ grande pues su miembro izquierdo es al menos uno. Los cercanos son $O(1+AT)$. Tomando logaritmos, dividiendo por $T$, usando $|F_b|\le d H_*$ y (Arr) para la otra dirección, el límite superior del error absoluto en la fórmula siguiente es a lo sumo
$C_U\delta(A+A^2)+C_U(\log(2+AT)+C_{\delta,U})/T+C_Ue^{-k'A^3T}$.
Se deja primero $T\to\infty$ y luego $\delta\downarrow0$, a $A$ fijo. Resulta
$$
 \lim_{T\to\infty}\limsup_{b\downarrow0}
 \left|\frac{F_b(u,w)}T-dQ_b(m)-\frac{\Delta_{db}(r)}{b^3}\right|=0 .
 \tag{TransB}
$$

### 5. Subdivisión y minimización

Por (Adit) el error al reemplazar $F_b(u,w)$ por la suma sobre $p$ subintervalos iguales es $O((p+1)e^{-kA^3T})$ en límite superior. Para cada $p$ fijo aplicamos (TransB) al intervalo entero y a sus partes, manteniendo $A$ fijo. La suma de las presiones residuales de las partes dividida por $b^3$ es $\le C_K d^3/p^2$ por (UC). La suma de puntos medios para $Q_b$ tiene error $O_U(d^2/p)$. Los términos restantes ya son independientes de $T$. Tomando finalmente $p\to\infty$,
$$
     dQ_b(m)+\frac{\Delta_{db}(\rho-\chi m b)}{b^3}
                   =\int_w^u Q_b(s)\,ds+o_{K,U,d}(1).
 \tag{Int}
$$
Con $d=1$, $m=-\theta/\chi$ (para $|\theta|\le U$ tomamos en §§3–4 la cota auxiliar $U/\inf_K\chi+1/2$ sobre $|u|,|w|$), se cancelan las partes afines y se obtiene (Prom). La uniformidad también se deduce por convexidad en $\theta$ de ambas expresiones centradas y divididas por $b^3$, acotadas en compactos y por ello equi-Lipschitz localmente. En la prueba, (IB) se usó siempre con $T,A,p$ fijos al hacer $b\downarrow0$.

Para separar lo que da el promedio por sí solo definimos
$$
 q_{\rho,b}(z)=\frac{v(\rho+bz)-v(\rho)-bc z}{b^2},
 \qquad G_{\rho,b}(\theta)=\int_{-1/2}^{1/2}q_{\rho,b}(\theta+\chi y)\,dy .
$$
Aun sin desarrollo de segundo orden, (Prom) implica
$$
\begin{aligned}
 \frac{\Delta_b(\rho+b\theta)}{b^3}
    &=G_{\rho,b}(\theta)-q_{\rho,b}(\theta)+o_{K,U}(1),\\
 \frac{L_c(b)-b g(c)}{b^3}
    &=\min_{|\theta|\le R_K}G_{\rho,b}(\theta)+o_K(1).
\end{aligned}
 \tag{SinTaylor}
$$
En efecto, por (Dual) se minimiza en toda la recta la función convexa
$[P(b,\rho+b\theta)-bv(\rho)-b^2 c\theta]/b^3$.
En cero está acotada por (UC). En $\pm R_K$ está por encima de $\kappa R_K^2/2$ por $P\ge bv$ y (CU), tomando $b$ suficientemente pequeño. Fijar $R_K$ grande confina el mínimo a ese compacto. El error uniforme de (Prom) se conserva al minimizar. En ambas fórmulas de (SinTaylor) la parte principal está entre $\kappa\chi^2/24$ y $\Gamma\chi^2/24$ por las cotas cuadráticas, usando centrado en $\theta$ en la primera y evaluando en cero para el mayorante de la segunda.

En un punto con desarrollo cuadrático, $q_{\rho,b}(z)\to v''(\rho)z^2/2$ uniformemente en $z$ acotado. Así $G_{\rho,b}(\theta)\to v''(\rho)(\theta^2+\chi^2/12)/2$. La diferencia de la primera línea y el mínimo de la segunda dan la misma constante $\chi^2v''(\rho)/24$. Esta deducción puntual ya valdría casi en todas partes por (CU). Por [curvatura, (Curvatura)](#capitulo-22) vale en **cada** pendiente interior, uniformemente en compactos, pues el módulo de continuidad de $v''$ hace uniforme el resto de Taylor. Concluimos (CLP), incluso con el desplazamiento $\rho+b\theta$ en $\Delta_b$ para $\theta$ en compactos.

La ley puntual de la semilla no se identifica mediante esta dualidad de presiones. La diferenciabilidad de $v$ de segundo orden se demostró a partir de (IBcuantitativo), antes de utilizar (Prom).

<a id="capitulo-24"></a>

## 24 · Predicción de un sitio y series de covarianzas de los gradientes

[Nota original](prediccion.md) · [Índice](#índice-de-la-demostración)

Bajo (CU), $T_j=\eta_j-\rho$ e $Y(I)=\sum_{j\in I}T_j$ en el equilibrio ordinario $\mu_\rho$ a tiempo fijo, con $\rho$ en un compacto interior $K$. Para $A>1$ y $R$ entero grande se miran los dos tramos $[-AR,-R]$, $[R,AR]$. En cada uno se observan todas las sumas sobre intervalos enteros contenidos en el tramo, divididas por $\sqrt R$. Denotamos por $U$ la lista resultante, con distancia uniforme sobre las coordenadas. Sea $F$ de constante Lipschitz a lo sumo uno, con $F(0)=0$. Las cotas incluyen funciones reales o complejas y se permiten tests distintos en cada tamaño. Entonces
$$
 \boxed{\displaystyle
 \sup_F\left|\mathbb E_{\mu_\rho}\,T_0 F(U)\right|
        \le C_{K,A,p} R^{-1/2}(\log R)^{-p}\qquad(p>0).}
 \tag{Sitio}
$$
En particular se cumple (T) de [la consigna](../../GOAL_OSBD_2.md) para cualquier número fijo de intervalos y frecuencias acotadas, restando uno a la exponencial y ajustando la constante de Lipschitz. La prueba usa (IBcuantitativo) de [tasa](#capitulo-20). Esta consecuencia no se emplea en la identificación browniana.

### 1. El orden sin ahorro

Se usa [G, §§12.1–12.2](../../notas/G/OSBD_RepQ_mejora_polinomica.md), (Mix), en un solo sitio,
$$
 \left\|\mathbb E[T_j\mid(\eta_i)_{|i-j|\ge R/2}]\right\|_1
                      \le C_K R^{-1/2}.
 \tag{Exterior}
$$
Recordamos la verificación de la tasa. Por (CU) y (PresionFinal) se tienen (Q) y (PotE) a potencia tres. Las escalas de [G] son $B_s=s^{1/3},R_s=s^{2/3}$, $s\ge1$. (DisM) da norma dos $O_K(B_s)$ del total de diferencias absolutas en una ventana de longitud $\lfloor R_s\rfloor$ después de usar los mismos relojes desde dos equilibrios de ley $\mu_\rho$ con acoplamiento arbitrario independiente del futuro. (TubM) tiene error $O_{K,q}(D^{-q})$ para radio $D R_s$ a un extremo fijo. En (DisM) se comparan las dos entradas con rectas inclinadas en $\rho\pm C k s^{-1/3}$ hasta $k$ del orden de $s^{1/3}$ con coeficiente pequeño. Los perfiles de entrada centrados $h_i+\rho i$ tienen oscilación en radio $kR_s$ de orden $\sqrt k B_s$ en cada norma fija por (EspP). La separación de los orígenes de las rectas por las cotas cuadráticas y la comparación por cruce dan el intervalo de gradientes común. Su ancho agregado cuesta $O_K((1+k)^2B_s)$ en cada norma fija por telescopía en las dos alturas extremas. Los fallos se suman en el primer éxito diádico usando el decaimiento de todo orden de [G] (OriM) y la cota para los máximos lineales. En (TubM) se aplican esas cotas a extremos en una malla en cada celda diádica, usando la ley estacionaria en su borde inicial y que el antepasado extremo es monótono en el destino.

Para un test de módulo $\le1$ del exterior, se cambia el sitio a una entrada independiente de ley $\mu_\rho$ en tiempo $-s$ y se mantienen los relojes posteriores. A horizonte máximo, el mayor $s$ diádico con $R_s\le R/64$, este cambio cuesta $O_K(B_s/R_s)$ por (DisM) y promediar en traslaciones comunes de longitud $\lfloor R_s\rfloor$. Para comparar los horizontes $s,s/2$ se dejan los relojes del tubo $\{|y-j+cu|\le R/4,\ 0\le u\le s\}$ para el sitio, con $u$ medido hacia atrás desde el tiempo final, y se sustituyen los de fuera. Para el exterior se hace lo complementario con nuevas copias independientes. Se usan los mismos relojes modificados para los dos arranques interiores en la losa común. La diferencia de esperanzas contra el exterior modificado es cero por independencia. Para todas las traslaciones indicadas se conservan los valores salvo un fallo de probabilidad $O_{K,q}((R_s/R)^{2q})$ por (TubM) en los extremos de las ventanas antes y después del cambio y la planaridad en cada lado. En el fallo, el costo agregado de la diferencia entre los dos horizontes tiene segunda norma $O_K(B_s)$ por (DisM) en la losa común de duración $s/2$, tanto antes como después. Por Cauchy–Schwarz el costo medio es $O_{K,q}((B_s/R_s)(R_s/R)^q)$. A horizonte uno se compara con un sitio independiente a tiempo cero por el mismo cálculo de cono y momentos locales. Sumar con $q=2$ da (Exterior). Ningún ahorro sobre $R^{-1/2}$ se usa en este paso.

### 2. Trasladar el test

Escribimos $L=\log R$, $m=\lfloor R L^{-a}\rfloor$ con $a>2p+2$ fijo, y $U_j$ para la misma lista con todos los intervalos trasladados $j$ sitios a la derecha. Por estacionariedad,
$$
 \mathbb E T_0 F(U)=\frac1m\mathbb E[Y((0,m])F(U)]
       +\frac1m\sum_{j=1}^m\mathbb E[T_j(F(U_j)-F(U))].
 \tag{Trasladar}
$$
Para el segundo término, todas las variables de la diferencia de tests son exteriores a radio $R/2$ respecto de $j$. Por (BE) y unión, salvo probabilidad $O(R^{-8})$, todas las sumas centradas de los bloques de longitud $\le m$ en $[-(A+1)R,(A+1)R]$ tienen módulo $\le C_{K,A,a}\sqrt{m L}$. En efecto hay $O_A(R^2)$ bloques y $m\gg L$. Cada diferencia de intervalos se escribe con dos bloques de borde de longitud a lo sumo $m$. Por tanto $\|U_j-U\|_\infty\le C\sqrt{mL/R}$ en el éxito. Truncamos la **diferencia del test** en ese umbral, de modo que la parte truncada siga siendo exterior. (Exterior) da entonces un costo por sumando $\le C R^{-1/2}\sqrt{mL/R}$. La parte descartada cuesta $O(R^{-4})$ por Hölder y las normas cuartas uniformes de $T_j$ y de los supremos de las listas. No se ha condicionado la cota (Exterior) en el éxito de la prueba de todos los bloques.

En el primer término se mira el producto de $Y((0,m])/\sqrt R$ y $F(U)$. Son funciones del perfil $B_R$ en $[-A-1,A+1]$ con constantes de Lipschitz a lo sumo dos para la norma uniforme, pues las listas usan incrementos con signo menos. Se truncan los dos factores en módulo a $L$ por proyección al disco cerrado y se usa (IBcuantitativo). El producto truncado tiene norma de test acotada Lipschitz $O(L^2)$. El costo de quitar los truncamientos es $O_{K,A,q}(L^{-q})$ para todo $q>0$ por los momentos de orden arbitrario de los supremos. Para el browniano el producto sin truncar tiene esperanza cero, por independencia de los incrementos en los dos tramos exteriores respecto de $[0,m/R]$. Resulta para todo $q>0$
$$
       \frac1m|\mathbb E Y((0,m]) F(U)|
                 \le C_{K,A,q}\frac{\sqrt R}{m}L^{-q}.
$$
Se elige $q>a+p$. Ambas contribuciones en (Trasladar) dan (Sitio).

### 3. Suma bilateral

Sean $f_0=1+\eta_0^+$ y $b_j=\operatorname{Cov}(\eta_0,\eta_j)$. En (Sitio) con $A=2$ podemos tomar por test una coordenada de la lista. Por ello para todo intervalo entero $J\subset[R,2R]$,
$$
              \left|\sum_{j\in J} b_j\right|
                       \le C_{K,p}(\log R)^{-p}.
$$
Se aplica con exponente $p+2$ y se suma sobre $R,2R,\ldots$, con el último bloque parcial si corresponde. Así ambas series laterales convergen por separado, con colas $O_{K,p}((\log R)^{-p})$, pues $b_j=b_{-j}$. En particular
$$
 \boxed{\displaystyle
 \sum_{j\in\mathbb Z}\operatorname{Cov}_{\mu_\rho}(\eta_0,\eta_j)
   = \chi(\rho)=\frac1{v'(\rho)}
           \sum_{j\in\mathbb Z}\operatorname{Cov}_{\mu_\rho}(f_0,\eta_j).}
 \tag{Series}
$$
En efecto $V_n/n$ es la media de Cesàro de las sumas simétricas con radios de cero a $n-1$. Se usan (VarLim) y (SumaMixta) de [browniano](#capitulo-19). No se afirma convergencia absoluta en $j$ ni el ahorro de (Sitio) para funciones arbitrarias de todo el exterior.

<a id="capitulo-25"></a>

## 25 · Semilla a tiempo finito y tasa exacta de la cola derecha

[Nota original](semilla.md) · [Índice](#índice-de-la-demostración)

Suponemos (CU) y tomamos $\rho\in K\Subset I$, $c=v'(\rho)$, permitiendo pendientes móviles. Escribimos
$$
          A_0=A_0(\rho)=\frac{\chi(\rho)^2 v''(\rho)}{24},
      \qquad \sigma=\sigma(\rho)=(12 A_0)^{1/3}.
$$
Son continuas, positivas y localmente acotadas con sus inversas. Verificamos [E, §§11.4–11.5](../../notas/E/OSBD_limite_singular.md) usando [coeficiente](#capitulo-23) y los puentes de [F](../../notas/F/OSBD_Bernstein_apertura.md). En toda esta nota $H(T,n)$ es el premio de semilla, $-\infty$ sin acceso. El valor $H^+=0$ en ese caso sólo se usa para momentos ordinarios e interpolación.

### 1. Conectar dos extremos

Para toda duración $s$ grande y desplazamiento entero $k$ con $k/s$ en un entorno fijo suficientemente pequeño de $c$ se tiene
$$
 \mathbb P\left\{H(s,k)+\rho k-sv(\rho)\ge
                  -C_K\left(s^{1/3}+(k-cs)^2/s\right)\right\}
               \ge 1/2.
 \tag{Puente}
$$
En efecto el error de tangencia $sv(\rho)-\rho k-sg(k/s)$ está entre cero y $C_K(k-cs)^2/s$ por (CU) y dualidad. Por [F] (Pu) y (PresionFinal), a dirección exacta $k/s$ en un compacto ampliado, la media de la parte negativa de $H^+(s,k)-sg(k/s)$ es a lo sumo $C_K s^{1/3}$. Aquí (Pu) usa un parámetro auxiliar $\tilde b=(Ms)^{-1/3}$ con $M$ fijo por (PresionFinal) y margen de velocidades fijo en el compacto ampliado. Así $M\tilde b^3s=1$ sin restricción sobre $sb^3$ para el parámetro del momento que se calculará después. Se aumenta la constante por Markov y se descuenta la falta de acceso, de probabilidad exponencialmente pequeña en $s$. Es suficiente para las conexiones independientes. No se necesita una cota exponencial en el déficit en este paso.

### 2. Momento antes del límite de tiempo

En todo el régimen $b\downarrow0$, $T b^3\to\infty$, $n=cT+o(bT)$,
$$
 \boxed{\displaystyle
 \frac1{T b^3}\log\mathbb E
         e^{b[H(T,n)+\rho n-Tv(\rho)]}= A_0(\rho)+o(1).}
 \tag{FinP}
$$
La uniformidad significa que el error tiende a cero para **toda** sucesión de $\rho\in K$ y parámetros que cumplen esas relaciones. El mayorante sale de $W_T^n(\rho)$ por (UC) y (CLP). Para el minorante tomamos $0<\varepsilon<1/4$, $t=(1-2\varepsilon)T$, $X=t b^3$, $N=\lceil b^{-2}\rceil$ y $n_t=\lfloor ct\rfloor$. En la losa central de duración $t$ aplicamos (Blo) de [coeficiente §4](#capitulo-23) con $r=\rho$, $d=1$, extremo central $n_t$, bloques $I_j=[jN,(j+1)N)\cap\mathbb Z$. Sus pesos $Z_j^*$ cumplen
$$
       \sum_j\mathbb E Z_j^*\ge e^{(A_0+o(1))X}.
$$

Fijemos $\delta>0$. Para $|j|\ge\delta X$ se pasa a $r'=\rho-\lambda b\operatorname{sgn}(j)$ con $\lambda>0$ pequeño según $\delta$. Por (CU), el costo al volver a $\rho$ para $i\in I_j,x\in I_0$ es
$$
  \lambda b^2\operatorname{sgn}(j)(n_t+x-i)+bt[v(r')-v(\rho)]
           \le -\lambda |j|+C\lambda+C_K\lambda^2 X.
$$
Para conservar el coeficiente al tomar el máximo sobre $x$, prolongamos el ganador de $\max_{x\in I_0}W_t^{n_t+x}(r')$ hasta el sitio $n_t+\lfloor cs\rfloor$ en una losa independiente de duración $s=\zeta t$ con $\zeta>0$ fijo. El desplazamiento difiere de $cs$ en a lo sumo $N+1=o(s^{2/3})$. Por (Puente) y cambio de la pendiente de centrado, la pérdida del conector en el exponente es $\le C_K(b s^{1/3}+\lambda+\lambda^2 b^3 s)$ con probabilidad condicional $\ge1/2$. Así
$$
 \log\mathbb E\exp\left\{b\max_{x\in I_0}(W_t^{n_t+x}(r')-tv(r'))\right\}
 \le (t+s)\Delta_b(r')+C_K(1+b s^{1/3}+\lambda+\lambda^2 b^3s).
$$
Dividiendo por $X$, aplicando (CLP) a $r'$ y dejando luego $\zeta\downarrow0$, el límite superior de la diferencia con $A_0(\rho)$ es no positivo. Sólo hay dos posibilidades para $r'$. Tomamos $\lambda$ tan pequeño que $C_K\lambda^2\le\lambda\delta/4$. Sumando las dos series geométricas en $|j|$, los lejanos aportan a lo sumo $\exp((A_0-\lambda\delta/2)X)$ para parámetros suficientemente avanzados. Quedan $O(1+\delta X)$ bloques. En alguno de ellos
$$
                   \mathbb E Z_j^*\ge e^{(A_0-o(1))X}.
$$

Trasladamos la losa central para que el bloque de salida comience en $n-\lfloor c\varepsilon T\rfloor$. Elegimos los dos extremos del máximo del bloque según sus relojes si hay acceso. El origen y la salida se unen a la semilla y al destino prescrito con las dos losas independientes restantes, de duración $\varepsilon T$ cada una. Los errores de desplazamiento son $\le |n-cT|+C(\delta bt+N+1)$ y por ello $O(\delta bT)$ para $\delta$ fijo. Por (Puente), con probabilidad condicional al menos $1/4$ el costo en el exponente es a lo sumo
$$
        C_K\big(b(\varepsilon T)^{1/3}+\delta^2 T b^3/\varepsilon\big).
$$
Si el peso del bloque es cero basta la desigualdad trivial. Concatenando, el lado izquierdo de (FinP) es al menos $(1-2\varepsilon)A_0-C_K\delta^2/\varepsilon-o(1)$. Hacer $\delta\downarrow0$ y después $\varepsilon\downarrow0$ prueba (FinP). La pérdida logarítmica de la prueba es $O(\log(2+X))$ antes de dividir por $X$, incluso cuando $T b^3$ crece arbitrariamente despacio.

Para $|n-cT|=O(bT)$, tomando la pendiente $\rho_*=(v')^{-1}(n/T)$ en (FinP) y volviendo al centrado original por Taylor de $g$, se obtiene incluso
$$
 \frac1{T b^3}\log\mathbb E e^{b[H(T,n)+\rho n-Tv(\rho)]}
     = A_0(\rho)-\frac{(n-cT)^2}{2v''(\rho)b^2T^2}+o(1).
$$
En efecto $\rho_*-\rho=O_K(b)$ y $A_0$ es continua.

### 3. Desviaciones moderadas

Sea $x\to\infty$ con $x=o(T^{2/3})$. Escribimos $\tau=2\sigma^2/\chi$, de modo que $\tau^2=2\sigma v''(\rho)$. Si
$$
        \frac{n-cT}{\tau\sqrt x\,T^{2/3}}\longrightarrow z\in\mathbb R,
$$
entonces, permitiendo que $\rho$ varíe en $K$,
$$
 \boxed{\displaystyle
  x^{-3/2}\log\mathbb P\{H(T,n)+\rho n-Tv(\rho)
                       \ge\sigma x T^{1/3}\}
                 \ \longrightarrow\ -\frac43(1+z^2)^{3/2}.}
 \tag{MD}
$$
En particular el coeficiente es $-4/3$ en toda ventana $|n-cT|=O_K(T^{2/3})$.

Para $z=0$, sean $s=x^{3/2}$, $Z=[H(T,n)+\rho n-Tv(\rho)]/(\sigma x T^{1/3})$. Por (FinP) a $b=u\sqrt{x}/(\sigma T^{1/3})$, para cada $u>0$,
$$
        s^{-1}\log\mathbb E e^{usZ}\longrightarrow
                               \Lambda(u)=u^3/12 .
$$
Se tiene $n-cT=o(bT)$. Markov a $u=2$ da el mayorante. Inclinando por $e^{usZ}$ con $u>2$, la probabilidad de $|Z-u^2/4|>\xi$ tiende a cero exponencialmente, por Chernoff con los dos parámetros $u\pm h$ para $h>0$ suficientemente pequeño. Esta probabilidad se entiende bajo la ley inclinada, que asigna peso cero a la falta de acceso. Al volver a la ley original en la ventana $[u^2/4-\xi,u^2/4+\xi]\subset(1,\infty)$ queda exponente inferior $\Lambda(u)-u(u^2/4+\xi)$. Hacer $\xi\downarrow0$, $u\downarrow2$ concluye.

En general se usa la pendiente exacta $\rho_*=(v')^{-1}(n/T)$, con $\rho_*-\rho\to0$ en una ampliación compacta. El umbral de altura se mide ahora desde $Tg(n/T)$. Por [curvatura](#capitulo-22),
$$
 Tv(\rho)-\rho n-Tg(n/T)
       =\frac{(n-cT)^2}{2T v''(\rho)}+
                o_K\big((n-cT)^2/T\big).
$$
Por continuidad de $\sigma$ y la expresión de $\tau$, el nuevo parámetro es $x_*=(1+z^2+o(1))x$ en unidades de $\sigma(\rho_*)T^{1/3}$. Aplicar el caso $z=0$ con los parámetros exactos da (MD).

Si se usa $H^+$, para estas sucesiones la falta de acceso no puede satisfacer el umbral, pues $v(\rho)-\rho c=g(c)>0$ y $n-cT=o(T)$. Condicionar al acceso tampoco cambia la tasa por la probabilidad exponencialmente pequeña del fallo.

### 4. Límite subsecuencial

Si las variables $[H^+(T,n)+\rho n-Tv(\rho)]/(\sigma T^{1/3})$ convergen en ley en una subsucesión con $|n-cT|=O(T^{2/3})$ a $Z_*$, entonces
$$
        \lim_{x\to\infty}x^{-3/2}\log\mathbb P(Z_*\ge x)=-4/3.
$$
De hecho, para cualquier sucesión de niveles crecientes a infinito, se encierra cada nivel entre dos puntos de continuidad de la ley límite a distancia menor que uno. Se elige la subsucesión diagonal con tiempos suficientemente grandes para que $x=o(T^{2/3})$ y los dos errores de las probabilidades sean menores que $e^{-x^2}$. Por (MD) este error es despreciable respecto de cada probabilidad prelimitante. La monotonía da el resultado. Se trata de una propiedad común a todos los límites, sin identificación de su ley en niveles fijos.

<a id="capitulo-26"></a>

## 26 · Ley de la corriente y respuesta espacial de la altura

[Nota original](corrientes.md) · [Índice](#índice-de-la-demostración)

Estamos bajo (CU), con constantes uniformes para $\rho\in K$ compacto interior, $v=v(\rho)$, $c=v'(\rho)$ y $\chi=\chi(\rho)$. Usamos el equilibrio ordinario de la recta con sus tiempos bilaterales. Las alturas se trasladan por una constante común de forma que $h_0(0)=0$. Este cambio de ancla se hace sólo para las diferencias y no para imponer independencia de los relojes de otros tiempos.

### 1. Campo en la escala de Euler

Con interpolación en la malla de espacio y tiempo $1/n$,
$$
 \boxed{\displaystyle
     \frac{h_{\lfloor nx\rfloor}(ns)-h_0(0)+\rho\lfloor nx\rfloor-vns}
          {\sqrt n}
       \ \Longrightarrow\ \sqrt\chi B(x-cs)}
 \tag{Euler}
$$
en compactos de $(x,s)\in\mathbb R^2$, con el mismo browniano bilateral en todas las posiciones y tiempos. La expresión define los valores en la malla. En distancia acotada Lipschitz en cada compacto fijo el error es $O_{K,p}((\log n)^{-p})$ para todo $p>0$ (la constante depende también del compacto).

En efecto fijemos $|x|,|s|\le A$, con $A$ entero positivo, y arranquemos en tiempo $-nA$. En todos los pares enteros de la caja, (Transporte) de [varianza](#capitulo-1) permite reemplazar la altura por la del perfil inicial en la fila trasladada en $-\lfloor c(ns+nA)\rfloor$, con su centrado de transporte. Hacemos lo mismo en $(0,0)$ y restamos. En norma $q$ del máximo el costo después de dividir por $\sqrt n$ es $O_{K,A,q}(n^{-1/6+2/q})$ por unión. El redondeo espacial adicional de una fila cuesta $O_{K,A,q}(n^{-1/2+2/q})$. Hasta estos errores el campo es el perfil $B_n$ del corte inicial evaluado en $x-c(s+A)$ menos su valor en $-cA$. Entre nodos basta interpolar o usar la norma de los gradientes locales. Tomamos $q>12$. La aplicación del perfil continuo al campo tiene constante Lipschitz dos en norma uniforme y se usa [tasa](#capitulo-20) en radio $3A+1$. La ley del límite es la anunciada por estacionariedad de los incrementos brownianos. Esto prueba también la convergencia conjunta con el perfil en tiempo cero para tiempos de ambos signos. El error entre la corriente real y su interpolación en tiempo, en unidades de $\sqrt n$, se anula por la monotonía de las alturas sin centrar y los mismos momentos de los aumentos en una unidad.

Para $J_0(t)=h_0(t)-h_0(0)$ resulta el principio de invariancia temporal bilateral con varianza $c\chi$. Para la tasa de la varianza basta [consecuencias §1](#capitulo-2) y (VarLim),
$$
      \frac{\operatorname{Var}J_0(t)}{t}
         = c\chi+O_{K,p}((\log t)^{-p}),\qquad c\chi>v .
$$
La última desigualdad es [Estricta](#capitulo-21). A lo largo de una dirección $d$ distinta de $c$ la varianza por tiempo de la altura anclada converge a $\chi|d-c|$ por (Euler) y los momentos anteriores. Sobre la característica el límite en esta escala es cero. El siguiente resultado mira allí la escala menor.

### 2. Orígenes y respuesta a un incremento de la entrada

Para $t$ grande ponemos $n=\lceil t^{2/3}\rceil$, $a=\lfloor ct\rfloor$, $L=\lceil\log n\rceil$ y
$$
 X_j=\frac{h_{a+j}(t)-h_j(0)+\rho a-tv}{\sqrt n},\quad
 Z(y)=B_n(y),\quad
 O_j=\frac{I_j-j}{n}.
$$
Aquí $I_j$ es el sitio al tiempo cero de un óptimo para el destino $a+j$ al tiempo $t$ desde el perfil estacionario. Por defecto se elige el óptimo inferior. Los pares $(X_j,O_j)$ tienen ley independiente de $j$ por traslación, sin afirmar independencia entre ellos. Sus momentos de todo orden están acotados por (Transporte) y [G](../../notas/G/OSBD_RepQ_mejora_polinomica.md) (OriM). Además $\mathbb E X_j=0$. Escribiremos $O_p(L^{-p})$ para un resto determinista acotado por $C_{K,p} L^{-p}$ para todo $p>0$, no como símbolo de acotación en probabilidad.

Para $|j|\le 10 n L$ y $u\le v_0$ en la malla $n^{-1}\mathbb Z$ en $[-10L,10L]$ vale
$$
 \boxed{\displaystyle
 \mathbb E[X_j(Z(v_0)-Z(u))]
   =\chi\,\mathbb E\int_{j/n}^{j/n+O_j}\mathbf1_{[u,v_0]}(s)\,ds
                       +O_p(L^{-p}).}
 \tag{Respuesta}
$$
La integral es orientada. El error es uniforme para cualquier elección medible del óptimo.

**Comparación de medias.** Para una entrada $z$ en la escala de $Z$, el máximo para $X_j$ es
$$
 \max_i\left\{
    \frac{A_{0,t}(i,a+j)+\rho(a+j-i)-tv}{\sqrt n}
            +z(i/n)-z(j/n)\right\}.
$$
Lo restringimos al tubo físico $|k-j-cs|\le nL$ en $0\le s\le t$ y lo recortamos entre $-L,L$, con $-L$ sin acceso. Denotamos esta función por $F_j(z)$. Usa sólo incrementos del perfil en la base del tubo y sus relojes. Es 2-Lipschitz y acotada por $L$. Con la entrada ordinaria $Z$, para cada $j$ coinciden $F_j(Z)$ y $X_j$ salvo probabilidad $O_p(L^{-p})$ por (TubM) de [G] para todos los óptimos y los momentos de $X_j$. Podemos exigir en el éxito $|X_j|\le L/2$. El error en cualquier norma fija también es de todo orden en $L^{-1}$ por Hölder. Esto vale uniformemente en los $j$ indicados, sin requerir el éxito simultáneo para todos los $j$.

Sea $Z_B=\sqrt\chi B$ independiente de los relojes. Por (IBcuantitativo), las esperanzas de $F_j$, de productos de dos de estas funciones y de $F_j(z)(z(v_0)-z(u))$ para $z=Z$ y $z=Z_B$ difieren en $O_p(L^{-p})$. El mismo resultado vale al sustituir $F_j(z)$ por $F_j(z+h)$ con cualquier traslación determinista $h$, dejando sin trasladar el incremento en el producto mixto. En efecto usamos [tasa](#capitulo-20) a tamaño $nL$ y radio 12, mediante $z(s)=\sqrt L\,U(s/L)$ como en [curvatura §2](#capitulo-22), condicionando en los relojes. En el producto con el incremento, se trunca sólo el incremento en $\pm L^2$, con el costo indicado por los momentos de ambos perfiles. Los supremos y las constantes de Lipschitz en el perfil a radio fijo crecen a lo sumo polinómicamente en $L$.

**Dos secantes.** Sean
$$
      H(s)=\chi\int_0^s\mathbf1_{[u,v_0]}(r)\,dr,\quad
      W=Z_B(v_0)-Z_B(u),\quad V=\chi(v_0-u).
$$
Tomamos $\epsilon=L^{-d}$ con $d>3$ fijo. En el éxito anterior las perturbaciones $\pm\epsilon H$ conservan la inactividad de ambos recortes verticales porque la oscilación añadida es $\le\epsilon V$. Evaluando en el mismo óptimo antes de perturbar,
$$
 \frac{F_j(Z)-F_j(Z-\epsilon H)}{\epsilon}
       \le H(I_j/n)-H(j/n)
       \le \frac{F_j(Z+\epsilon H)-F_j(Z)}{\epsilon}.
$$
Aun en el fallo los tres términos están acotados en módulo por $V$, por la forma del máximo y la contracción del recorte. En las esperanzas pasamos a $Z_B$ en las dos secantes con error de todo orden en $L^{-1}$ para cada $d$ fijo.

Por traslación de incrementos gaussianos,
$$
    \mathbb E F_j(Z_B+\alpha H)
       =\mathbb E F_j(Z_B)e^{\alpha W-\alpha^2 V/2}.
$$
En los nodos basta cambiar la media de los incrementos en $[u,v_0]$. La derivada en cero es $\mathbb E F_j(Z_B)W$ y la segunda derivada en módulo está acotada por $2 L V$, usando que bajo el peso $W-\alpha V$ es normal centrada de varianza $V$. Así las dos secantes difieren de la derivada en $O(L^2\epsilon)$. Hacemos $d>p+3$ para el error deseado y volvemos al producto con la entrada original. Esto prueba (Respuesta). En particular, usando la ventana $[-10L,10L]$ y $j=0$ con los dos orígenes extremos, y (OriM) para truncar las colas, la esperanza del diámetro de los orígenes dividida por $n$ es $O_p(L^{-p})$.

### 3. Una identidad asintótica para la varianza característica

Se tiene, uniformemente para $|j|\le 8nL$,
$$
 \boxed{\displaystyle
 \frac1n\operatorname{Var}\big(h_{a+j}(t)-h_0(0)\big)
       =\chi\,\mathbb E |j/n+O_0| +O_p(L^{-p}).}
 \tag{OrigenVar}
$$
En particular en la característica, la varianza es $\chi$ por la distancia media absoluta del origen al sitio de anclaje, salvo error $O_{K,p}(n(\log n)^{-p})$. Esta fórmula no presupone que las leyes de los orígenes converjan.

En efecto para $k=8nL$, los tubos de $F_k$ y $F_0$ son disjuntos. Con la entrada browniana los resultados son independientes por los incrementos y los relojes disjuntos. Por las comparaciones de §2 resulta $\mathbb E X_k X_0=O_p(L^{-p})$. A la vez la diferencia espacial centrada en tiempo $t$ entre $a$ y $a+k$ en unidades de $\sqrt n$ es $Z(k/n)+X_k-X_0$. Su varianza es exactamente la de $Z(k/n)$ por estacionariedad. Al expandir,
$$
      \operatorname{Var} X_0
       =\mathbb E X_0 X_k+\mathbb E[Z(k/n)(X_0-X_k)].
$$
Por (Respuesta) los dos términos del último producto con sus signos dan $\chi\mathbb E(\min(8L,O_0^+)+\min(8L,O_k^-))$, salvo errores de todo orden en $L^{-1}$. Las colas se quitan por (OriM). Esto demuestra (OrigenVar) para $j=0$.

En general el valor centrado y normalizado es $X_j+Z(j/n)$. La varianza de $Z(j/n)$ es $\chi|j/n|+O_p(L^{-p})$ por (VarLim) para $|j|\ge\sqrt n$, aumentando el exponente antes de multiplicar por $|j|/n$, y por (EspP) si $|j|<\sqrt n$. Por (Respuesta), con el signo de $j$ al orientar la ventana desde cero, el término doble de covarianza vale
$$
     \chi\mathbb E\big[|j/n+O_j|-|j/n|-|O_j|\big]+O_p(L^{-p}),
$$
por intersección de los dos intervalos orientados. Esto da (OrigenVar).

**Centro de los orígenes.** Además $|\mathbb E O_0|\le C_{K,p}L^{-p}$ para todo $p$. Para verlo en las mismas secantes del §2 se usa ahora la perturbación $-\alpha s$ en lugar de $\alpha H(s)$. La derivada sobre el óptimo sin perturbar es $-O_0$ y en el fallo se paga por sus momentos y la oscilación del test en el tubo. Para $|\alpha|\le1$,
$$
        \mathbb E F_0(Z-\alpha\,\cdot)
     = \frac{t}{\sqrt n}
         [v(\rho+\alpha/\sqrt n)-v(\rho)-c\alpha/\sqrt n]
        +\frac{(ct-a)\alpha}{n}+O_p(L^{-p}).
$$
En efecto por §2 y (Continuidad) se puede sustituir en media el perfil centrado de $\rho$ por el centrado de $\rho+\alpha/\sqrt n$ a costo de todo orden en $L^{-1}$, acoplando los dos brownianos por el mismo $B$. Restar la deriva da el perfil de equilibrio de esta última pendiente en las coordenadas originales. Ahora se quita el recorte y el tubo en esa ley usando (Transporte), (EspP) y (TubM), pues el corrimiento de la característica es $O_K(n)$. Se usa la media exacta como en (Media) de [curvatura](#capitulo-22). Por (CU) el primer término de la derecha es $O_K(\alpha^2)$. Tomar de nuevo las dos secantes con $\epsilon=L^{-d}$ prueba el control de la media.
