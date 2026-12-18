# El sesgo afín depende del número efectivo de filas

**15 de diciembre de 2026. Objetivos A y B.** Para aplicar el método de [330] simultáneamente a todas las sucesiones de [326], interesa pagar un logaritmo de $t/\ell$, aunque $\ell$ crezca mucho más que cualquier función prefijada de ese cociente. Reducimos el costo de los orígenes lejanos dentro de la desigualdad submultiplicativa, antes de estimar la concentración.

## 1. Dos precios en la suma exponencial

Para $p\ge1$ y precio $s=-p$ consideramos el máximo de semilla $W_t(s)$ de [329], $m_s(t)=\mathbb E W_t(s)$, $t>0$, y definimos
$$
    U(p)=1+1/p,\qquad D(p,t)=\log(16(1+t/p^2)),\qquad
    C(p)=5(1+2/p)/2 .
$$
Se tiene
$$
 \boxed{\displaystyle 0\le tv(-p)-m_{-p}(t)
       \le 2\sqrt{C(p)tD(p,t)}+(5/2)D(p,t).}                       \tag{1}
$$
En la cota superior puede aumentarse $D$. La cota análoga en [329, (1)] usa el logaritmo del número de filas al que puede acceder algún camino, sin condición de ganancia.

En efecto, sea $Z_t$ la suma con esperanza de [329, §4] a precio $-p$ y parámetro $0<\theta<2/5$. Para cada origen $-n$,
$$
 H_{0,t}(-n,0)-pn\le
          \min\{W_t(-p), W_t(-p/2)-pn/2\}.
$$
Por [329, (4)], $m_{-p}(t)\ge t$ y $m_{-p/2}(t)\le t(1+2/p)$, usando la cota libre de [330, §2]. De [329, (7)] en ambos precios, al tomar el menor de los dos mayorantes de la esperanza exponencial, resulta
$$
 \begin{aligned}
  e^{\theta tv(-p)}\le Z_t &\le
   \exp\left(\theta m_{-p}(t)+
                 \frac{C(p)t\theta^2}{1-5\theta/2}\right)
          \sum_{n\ge0}\min\{1,e^{\theta(2t/p-pn/2)}\},\\
  \sum_{n\ge0}\min\{1,e^{\theta(2t/p-pn/2)}\}
       &\le 1+4t/p^2+2/(\theta p).
 \end{aligned}
$$
Se sumó el primer término más la integral de una función decreciente. La primera desigualdad es la consecuencia de concatenación e independencia ya probada en [329, §4]. Elegimos
$$
                  1/\theta=5/2+\sqrt{C(p)t/D},\qquad D=D(p,t).
$$
Con $x=t/p^2$, la última suma es $\le6+4x+\sqrt{30x}\le16(1+x)$ pues $D\ge1$. Al tomar logaritmos y dividir por $\theta$ obtenemos (1). El otro signo proviene de superaditividad.

En particular para $u>0$, cada una de las dos afirmaciones
$$
 \begin{aligned}
   W_t(-p)&\le v(-p) Q,\qquad Q=t+\sqrt{2tu}+u/3,\\
   W_t(-p)&\ge tv(-p)-E(p),\\
   E(p)&=2\sqrt{C(p)tD(p,t)}+(5/2)D(p,t)+\sqrt{10 U(p)tu}
 \end{aligned}                                                     \tag{2}
$$
falla con probabilidad a lo sumo $e^{-u}$, por [330, (5)] y [329, (2)]. Son cotas a precio determinista.

## 2. Inversión con comprobación del extremo

Para $A\ge4$ sea $R=\lceil\sqrt A\rceil$, $a=\lfloor\sqrt A\rfloor/3$, $z=-2a$. Usamos una malla finita determinista $\mathcal S$ en $[-4R,z]$ con ambos extremos incluidos y paso máximo $h>0$. Así $p=-s\ge1$ en toda la malla. Observamos la lista de $d\ge1$ filas de [330, §1]. Definimos
$$
 \begin{aligned}
  V_s&=\max\{W^d(s),(1+1/a)Q-(-a-s)d\},\\
  L(\lambda)&=\min_{s\in\mathcal S}\{\lambda W^d(s)/Q-s\}-h,\\
  B(\lambda)&=\min_{s\in\mathcal S}
                     \{\lambda(V_s+E(-s))/t-s\},\\
  F(\lambda)&=\lambda W^d(z)/Q-z,\qquad A\le\lambda\le4A.
 \end{aligned}                                                     \tag{3}
$$
Cuando $B(\lambda)<F(\lambda)$, se usa el intervalo $[L(\lambda),B(\lambda)]$ intersecado con la banda elemental $[\lambda,\lambda+2\sqrt\lambda]$. De lo contrario se usa la banda elemental sola. Para intersecciones vacías se aplica la convención de [330]. Los apoyos se calculan por [330, (4)] con los intervalos efectivamente usados, **intersecando siempre** con $[1,1+2\sqrt\lambda/(\lambda-1)]$, o con la versión redondeada hacia afuera del §3. Si la intersección es vacía se devuelve la banda elemental.

**Cobertura.** La probabilidad de que falle alguna de las cotas de valor o apoyo es a lo sumo $2(|\mathcal S|+1)e^{-u}$ con la lista ideal. En efecto se usa (2) en la malla junto con la primera línea para el precio $-a$ según [330, (5)], aplicable también a $a<1$. En el acierto, como en [330, §2], simultáneamente
$$
       W^d(s)/Q\le v(s)\le(V_s+E(-s))/t,\qquad
              W^d(s)\le W_t(s)\le V_s .
$$
En particular $g(\lambda)\le B(\lambda)$. El criterio estricto asegura que en algún punto de la malla $\lambda v(s)-s$ es menor que su valor en $z$. Por convexidad, todos sus minimizadores están a la izquierda de $z$. El minimizador procedente de un apoyo satisface además $s_*\ge-2\sqrt\lambda$ como en [330, §2]. Basta usar un precio de la malla entre $s_*-h$ y $s_*$ para obtener $L(\lambda)\le g(\lambda)$. La concavidad de $g$ da las secantes. Así la decisión de usar la malla restringida se toma con la misma muestra, sin hipótesis sobre un umbral de validez de la expansión.

## 3. Ancho sin logaritmos de la razón de aspecto

Supongamos ahora que $A$ es racional. Tomemos $m,b_0$ enteros positivos, $t=\lceil Am\rceil$, $d$ la primera potencia de dos al menos $16t/A$, $h=A/\lceil\sqrt t\rceil$, la progresión desde $-4R$ de paso $h$ hasta antes de $z$ completada con $z$, y $u=b_0+2+\lceil\log_2(|\mathcal S|+1)\rceil$. Al simular por [331] el riesgo es $\le2^{-b_0}$. Podemos aumentar $D$ hasta $\lceil\log_2(16(1+t/p^2))\rceil$ en (1)–(3). Con este cambio sólo se necesitan raíces cuadradas y racionales. Se puede redondear $Q,E$ por exceso a error absoluto a lo sumo uno, como en [330, §4].

Escribamos
$$
           \eta=\frac{b_0+\log(2+m)}m .
$$
En toda sucesión $A,m\to\infty$, $\eta\to0$, en el acierto de §2 se cumple el criterio de (3) simultáneamente para toda $\lambda$ en la banda, a partir de cierto índice. Los anchos en valor de toda la banda y en apoyo en $\ell=2A$, este último con $y\asymp A\eta^{1/4}$, son respectivamente
$$
               O(\sqrt A\,\eta^{1/2}),\qquad
               O(A^{-1/2}\eta^{1/4}).                              \tag{4}
$$
Al hablar del acierto para una cinta finita se toma un acoplamiento de la palabra ideal con la simulada en que coinciden salvo el presupuesto de variación de [331]. El acierto incluye esa coincidencia.

En efecto, $|\mathcal S|=O(1+\sqrt m)$, $p\ge2a\asymp\sqrt A$, $t/p^2=O(m)$. Resulta
$$
         \max_{s\in\mathcal S} E(-s)/t+Q/t-1
                                      =O(\sqrt{\eta/A}) .
$$
De aquí que el segundo término del máximo en $V_s$ sea a lo sumo $t-(7/3+o(1))t/\sqrt A$ por la cuenta de [330, §3]. En la malla $W_t(s)\ge t-o(t/\sqrt A)$ y así $W^d(s)=W_t(s)=V_s$. Como $W_t(s)/Q\le v(s)\le1+1/(-s)$, se sigue
$$
       0\le B(\lambda)-L(\lambda)
          \le h+4A\max_{s\in\mathcal S}
               \{E(-s)/t+U(-s)(Q/t-1)\}
          =O(\sqrt{A\eta}).
$$
Además $s_*=-\sqrt\lambda+O(\lambda^{-1})<z$ por [208, (4)], y por tanto $L(\lambda)\le g(\lambda)$ sin necesidad de usar el criterio. Se tiene $F(\lambda)\ge\lambda v(z)-z-O(\sqrt{A\eta})\ge g(\lambda)+(1/6+o(1))\sqrt A$ por [330, §3]. Esto prueba la afirmación uniforme del criterio y el primer ancho. Para el segundo se usa [325, (9)] y la concavidad como en [330, §4], con costo $O(yA^{-3/2}+\sqrt{A\eta}/y)$. Se puede aumentar hacia afuera la raíz de la banda elemental, como en [331]. Su uso para intersecar no ensancha estas cotas.

## 4. Calibración para todas las sucesiones

Sea $K\to\infty$ real, $\ell=2A\to\infty$ racional sin ninguna relación, y para $K\ge2$ hagamos la elección entera
$$
 \begin{aligned}
 j&=\lceil\log_2 K\rceil,\quad J=2^{\lceil j/3\rceil},\quad
 b_0=j^2,\qquad m=J^4 j^4,\qquad
 y=\frac A{J\lceil\sqrt j\rceil}.
 \end{aligned}                                                     \tag{5}
$$
Sean $\widehat g,\widehat b$ los puntos medios racionales para $\ell$, con la banda de emergencia de §2 ante intersecciones vacías. Entonces
$$
 \boxed{\displaystyle
    \frac{K^{2/3}}{\sqrt\ell}|\widehat g-g(\ell)|
        =O_{L^r}(1/j),\qquad
    \sqrt\ell\,K^{1/3}|\widehat b-b_\ell|
        =O_{L^r}(1/\sqrt j) \quad(1\le r<\infty).}                 \tag{6}
$$
Se usan cotas superiores racionales de las raíces de las bandas elementales, exactas cuando sean racionales y en los demás casos con error de hasta uno **en la raíz**. También $Q,E$ se redondean a racionales como en §3. Se intersecan tanto los valores como los apoyos con sus respectivas bandas según §2. De (5) se obtiene $\eta\asymp J^{-4}j^{-2}$, $J\asymp K^{1/3}$, por lo que en el acierto basta aplicar (4). Aun en el fallo se tiene $|\widehat g-g|\le C\sqrt\ell$ y $|\widehat b-b_\ell|\le C/\sqrt\ell$. El presupuesto $2^{-j^2}$ absorbe en cada norma fija las potencias de $K$. Esto prueba (6).

En particular, con $K=k$ para la altura y con los parámetros de [326] para el campo, se pueden sustituir $g,b_\ell$ por las estimaciones y $c_\ell$ por $\widehat g-\ell\widehat b$ en [326, (1)–(5)], usando en (4) de esa nota el avance efectivo. Se conservan las conclusiones en probabilidad y con piso las de momentos. El argumento de [330, §4] acota el cambio de centro en el supremo por la suma de los dos miembros izquierdos de (6) multiplicada por una constante del compacto. Se puede extender el acoplamiento de [326] muestreando la cinta auxiliar condicionalmente a los relojes de cada índice, si se especificó dependencia entre ellos con las marginales prescritas. El resultado de [326] con centro exacto interviene como entrada de este corolario.

Para $\ell$ real basta suministrar al algoritmo un racional $\ell'$ con $|\ell'-\ell|\le 2^{-2j}$ y hacer la calibración en $\ell'$. Basta también que el parámetro entero positivo $j$ satisfaga $j=\log_2 K+O(1)$. Se conservan los tiempos y escalas reales de observación. Por [267, §2] y [325, (9)], los desplazamientos de $g$ y de $b$ por el cambio de argumento son $O(2^{-2j})$ y $O(\ell^{-3/2}2^{-2j})$, respectivamente. No afectan (6). Incluso usando el intercepto racional $\widehat g-\ell'\widehat b$, la diferencia con $\widehat g-\ell\widehat b$ se paga en compactos a costo $O(K^{2/3}2^{-2j}/\sqrt\ell)$ en las unidades del campo, por la banda de apoyos. Los intervalos consultados sólo en $\ell'$ dan cobertura allí. Para el encierro finito en $\ell$, cuando $\ell'\pm2^{-2j}$ admiten las secantes en la banda, se pueden consultar estos dos racionales en la misma lista. Se toma el extremo inferior de valor a izquierda y el superior a derecha por monotonía, y en los apoyos se invierte el orden por concavidad. Se usa el mismo presupuesto de fallo.

Con (5) la cantidad máxima de marcas procesadas es
$$
                 O(\ell K^{8/3}(\log K)^8)
$$
por [331, §3], y el número de filas es $O(K^{4/3}(\log K)^4)$. El costo en bits por marca depende del número de filas, y los índices y contadores físicos pueden necesitar también $\log\ell$ bits. No se requiere $\log\ell$ en los anchos relativos (4). La confianza en tamaño finito se refiere a los intervalos observados, sin asignar una constante efectiva a los términos asintóticos de (6). $\square$
