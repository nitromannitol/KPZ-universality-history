# Coeficiente de varianza e identificación del perfil de equilibrio

Trabajamos bajo (CU) en un intervalo abierto, siempre en la ley **ordinaria** de [A, §3](../../notas/A/OSBD_integrabilidad_bulk.md) en un tiempo determinista y desde un sitio fijo. Las cotas son uniformes en $\rho$ en un compacto interior $K$. Escribimos $c=v'(\rho)\in(0,1)$. Las constantes $c$ y $1-c$ están separadas de cero en $K$. Usamos las notaciones de [varianza](varianza.md), [contactos](contactos.md) y [comparación](comparacion.md).

## 1. La varianza y dos series de covarianzas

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

Por la simetría $a_{-j}=a_{j+1}$ para $j\ge1$, $a_0-a_1=\mathbb E f_0^2$ de [varianza §3](varianza.md), se deduce la regla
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

## 2. El núcleo es constante

En la malla ponemos
$$
 B_n(k/n)=\frac{h_k(0)-h_0(0)+\rho k}{\sqrt n},\qquad k\in\mathbb Z,
$$
con interpolación lineal. Para cada $q>2$, por (EspP),
$\|B_n(x)-B_n(y)\|_q\le C_{K,q}|x-y|^{1/2}$. Dentro de una arista se usa linealidad y entre aristas se quitan los dos trozos extremos. Esto da ajuste en $C_{\rm loc}(\mathbb R)$ y momentos uniformes de los supremos en compactos a cualquier orden fijo, por encadenamiento diádico tomando $q$ suficientemente grande.

Tomamos cualquier $\rho_n\to\rho$ en $K$ y cualquier límite subsecuencial $X$ de esos perfiles con pendientes $\rho_n$. Usamos [contactos §§6–7](contactos.md) con una extracción adicional. Para $x<y$, la medida antes de la extracción es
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

## 3. Ley conjunta, con las dos semirrectas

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

## 4. Principio de invariancia y controles por bloques

Por ajuste e identificación de todo límite subsecuencial, para cualquier $\rho_n\to\rho$ interior,
$$
     \boxed{\displaystyle B_n^{\rho_n}\ \Longrightarrow\
                  \sqrt{\chi(\rho)} B\quad\text{en }C_{\rm loc}(\mathbb R).}
 \tag{IB}
$$
En cualquier métrica de convergencia débil la distancia de las leyes a las correspondientes de $\sqrt{\chi(\rho_n)}B$ tiende a cero uniformemente en $\rho_n\in K$, por compacidad y continuidad. La misma prueba da convergencia de momentos de funciones continuas de crecimiento polinómico en el supremo de cualquier compacto fijo. Para $b\downarrow0$ se usa $n=\lfloor b^{-2}\rfloor$, $b\sqrt n\to1$ y el cambio espacial $y\mapsto y/(nb^2)$ para obtener exactamente la versión interpolada de [E, §10](../../notas/E/OSBD_limite_singular.md).

En particular (TB) de la consigna vale uniformemente para un número fijo de intervalos con extremos y frecuencias en compactos, siempre que los del pasado y el bloque ensayado tengan interiores disjuntos y estén en el orden indicado. En efecto se extraen extremos y frecuencias convergentes y se usan la continuidad de la evaluación, los momentos de §2 y la independencia del incremento browniano respecto de los del pasado. La suma centrada de gradientes corresponde al **opuesto** del incremento de $B_n$. Esto cubre incluso extremos contiguos. No se separan los dos límites necesarios para convertir un bloque en un solo sitio, por lo que este argumento no da por sí solo (T).

Las conclusiones dependen de (CU). La gaussianidad obtenida es espacial y estacionaria. La aplicación a la presión de la semilla requiere todavía el argumento dinámico de [E].
