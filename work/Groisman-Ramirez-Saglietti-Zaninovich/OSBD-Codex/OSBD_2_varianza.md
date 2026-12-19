# OSBD a densidad fija · Una cota inferior para la varianza de equilibrio

**13 de diciembre de 2026. Nota para revisión.** Se trabaja bajo (CU) en un intervalo abierto. Se toman como insumos los lemas indicados del proyecto. Esta nota da una deducción adicional y precisa qué falta para identificar el límite browniano. La auditoría de los lemas anteriores es una tarea separada.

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

La tasa del resto en (1) es conservadora. Para (2) basta un error $o_K(1)$. No se estima todavía la velocidad de convergencia de las medias de Cesàro ni se afirma que converjan.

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

El potencial entero difiere del continuo en $(b-a)^+/2$. En el extremo inicial $-T$ el módulo en esperanza de la corrección sumada es a lo sumo $\tfrac12\mathbb E\sum_i |A_i^G-A_i^F|$, que tiende a cero por (DosDestinosMarca) y la extinción de marca para cada $m$ fijo. El otro término del extremo inicial es el mismo de §9. En el corte terminal, como $m\ge1$, una marca de prueba afecta instantáneamente sólo a su propia fila. La corrección tiene media $v/2$. El término de borde de la identidad continua era $M/2$, por lo que queda $(M-v)/2$ en (3). El paso al pasado infinito se hace a $m$ fijo, antes de estimar las sumas en $m$.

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

## 5. Consecuencias y puntos abiertos

1. En cada pendiente interior se tendría $0<v/c\le\liminf V_n/n\le\limsup V_n/n<\infty$. La existencia de $\chi(\rho)=\lim V_n/n$ equivale por (1) a la convergencia de las medias de Cesàro de $D_m$ y, en ese caso, $\chi=(v+2\lim_n n^{-1}\sum_{m\le n}D_m)/c$. La positividad de cada $D_m$ por sí sola no garantiza esta convergencia.
2. Con $p=3$, (2) da la condición (AleL) de [G] §14.7. Si se validan los resultados de [G] §§14.7–14.9, se excluyen límites deterministas del campo, se obtiene (VentL) para un máximo en una ventana de pendientes de orden $b$ y (RuF) para la varianza condicional media debida a los relojes futuros desde equilibrio. Conviene auditar estos corolarios por separado. La ventana de (VentL) no implica el minorante cúbico en la pendiente central.
3. La varianza de las sumas **espaciales de equilibrio** es distinta de la varianza de la altura iniciada en semilla. La deducción tampoco prueba (CU), la independencia de los incrementos límite, el coeficiente cúbico exacto, Tracy–Widom ni la identificación del directed landscape.

**Para la revisión independiente.** Verificar en especial la orientación $a_0-a_1=M$, el valor terminal de la corrección del potencial, la diferencia $-C_n$ en (4), la estimación para $X_l$ en intervalos y el suavizado de un único factor en (8). Si se desea evitar la tasa, basta conservar $o_K(n)$ en (8).
