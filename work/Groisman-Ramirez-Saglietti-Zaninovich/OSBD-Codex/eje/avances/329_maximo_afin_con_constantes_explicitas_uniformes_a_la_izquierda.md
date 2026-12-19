# Máximo afín con constantes explícitas uniformes a la izquierda

**15 de diciembre de 2026. Objetivo A.** Para calcular por azar la forma a una precisión dada se necesitan desigualdades a tamaño finito con constantes conocidas. Obtenemos un sesgo explícito y concentración de los dos signos sin factor de pérdida cuando el precio tiende a menos infinito. La prueba también da intervalos deterministas en términos de esperanzas.

## 1. Enunciado

Consideremos la semilla en las convenciones de [208, (1)] con relojes ordinarios de tasa uno. Para $r\in\mathbb R$, $t>0$, sean
$$
 \begin{aligned}
     W_t(r)&=\max_{n\ge0}\{H_{0,t}(-n,0)+rn\},&
     m_r(t)&=\mathbb E W_t(r),\\
     L&=5+r^+,&
     U&=3+r^+,\qquad A_t=\log(t+2).
 \end{aligned}
$$
Los premios inviables valen $-\infty$ y el término de la vertical es no negativo. Denotemos por $v$ el flujo de [208], de modo que $m_r(t)/t\to v(r)$ a $r$ fijo. Entonces
$$
 \boxed{\displaystyle
     m_r(t)\le t v(r)\le \left(\sqrt{m_r(t)}+\sqrt{L A_t}\right)^2,
             \qquad 1\le v(r)\le U .}                              \tag{1}
$$
Para $u>0$, cada una de las desigualdades siguientes falla con probabilidad a lo sumo $e^{-u}$,
$$
 \begin{aligned}
        W_t(r)&\le m_r(t)+\sqrt{2L m_r(t) u}+(L/2)u,\\
        W_t(r)&\ge m_r(t)-\sqrt{2L m_r(t)u}.
 \end{aligned}                                                     \tag{2}
$$
En particular a costo de excepción $2e^{-u}$,
$$
          |W_t(r)-t v(r)|
           \le 2\sqrt{L U t}\,(\sqrt{A_t}+\sqrt u)+L(A_t+u).
                                                                    \tag{3}
$$
En (1)–(3) se pueden aumentar $L,U$. Son cotas puntuales con constantes comunes en todo $r\le r_*$ para $r_*$ finito arbitrario.

Adaptamos el cambio de tiempo del [texto C de densidad fija](../../notas/C/OSBD_covarianzas_KPZ.md), SHA-256 abreviado 980be04acc11db79, §2, líneas 95–187, cotejado el 15 de diciembre. El resultado (Gauss) figura como [223, (2)] con las referencias de revisión de su §2, incluido el dictamen 02cb90f8783215c3 de la edición del tomo III. Aquí demostramos de nuevo las desigualdades en unidades físicas. La estimación de la actividad usa el perfil plano comparado con una copia de edad distinta. No se necesita un equilibrio con constantes conocidas.

## 2. Cota de actividad

Sea $h$ la evolución desde $h_i(0)=-ri$. Por traslación $h_i(t)+ri$ tiene la ley de $W_t(r)$. Los conos son finitos y la cantidad máxima de marcas cobrables desde un destino en una duración $t$ tiene cola a nivel $k\ge1$ a lo sumo $(2t)^k/k!$ por enumeración de permanencias y avances hacia atrás. Estas cotas valen para cualquier precio ya que contamos independientemente de la optimización. En particular los incrementos absolutos de una altura en un compacto temporal desde la inicial tienen todas las normas finitas, con constante que en este paso puede depender de $r$. Para $\eta_i=h_{i-1}-h_i$ y $f(x)=1+x^+$, por compensación
$$
               m_r'(t)=\mathbb E f(\eta_i(t)),\qquad
               \mathbb E\eta_i(t)=r.
$$
La derivada es continua por dominación a horizonte fijo y ausencia de marcas en un instante determinista. En una marca de $i$, el gradiente $\eta_i$ se transforma en $g_0(\eta_i)=\min(0,\eta_i)-1$, y $\eta_{i+1}$ recibe $f(\eta_i)$. Ambas funciones son no decrecientes y $g_0+f$ es la identidad. Se conserva por ello el orden de dos perfiles de gradientes.

Para dos evoluciones con relojes comunes, con inicialización conjuntamente invariante por traslación en los gradientes y del tipo descrito en la frase siguiente, escribamos $\Delta$ para sus diferencias. En las aplicaciones siguientes las dos entradas son deterministas o una procede de evolucionar una recta durante un tiempo fijo anterior, independientemente de los relojes futuros. Por compensación, casi en todo tiempo
$$
   \frac{d}{dt}\mathbb E|\Delta\eta_i|
       \le \mathbb E\{|\Delta g_0(\eta_i)|-|\Delta\eta_i|
                          +|\Delta f(\eta_{i-1})|\}=0.
$$
Se usa la desigualdad triangular en la recepción y luego traslación y monotonía. Los momentos para integrar se obtienen por la cuenta de palabras en el horizonte total. Se sigue contracción en primera norma y, entre las rectas de pendientes $r$ y cero, $m'_r(t)\le m'_0(t)+r^+$ por orden, cambio de media y la propiedad 1-Lipschitz de $f$.

En el perfil plano sea $b(t)=\mathbb E|\eta_i(t)|=2(m'_0(t)-1)$. Acoplamos con otra evolución plana que ya tiene edad $s$ al inicio de la primera. Por la contracción y la desigualdad triangular,
$$
               b(t)\le b(t+s)+b(s).
$$
Promediando en $0\le s\le R$ y enviando $R$ a infinito, ambos términos de la derecha dan $2(v(0)-1)$ por [208, (2)]. Así $m'_0(t)\le1+2(v(0)-1)\le5$, pues $G(c)\le1+2\sqrt c$ por [67]. En general $1\le v(r)\le3+r^+$ por [208] y su definición. Además $m_r$ es superaditiva, por concatenar en un origen óptimo de la última losa y usar la independencia de la primera, con la media de la recta trasladada. Se deduce
$$
             1\le m'_r(t)\le L,\qquad t\le m_r(t)\le tv(r) .       \tag{4}
$$

## 3. Semigrupo y cambio de tiempo

Abreviamos $m=m_r$. Para una lista $A$ finita de premios enteros en soporte no vacío, con $-\infty$ fuera del soporte, sea
$$
        F_A(h)=\max_i(A_i+h_i),\qquad V_s(A)=\mathbb E F_A(h(s)).
$$
El operador $R_i$ antepone una marca de $i$. Reemplaza $A_i$ por $A_i+1$ y $A_{i-1}$ por $\max(A_{i-1},A_i+1)$ con los valores anteriores. Los demás valores no cambian. $F_{R_i A}(h)$ es el funcional $F_A$ tras actualizar $i$ en $h$. Con $p_i(s,A)=V_s(R_i A)-V_s(A)$, por crecimiento de la altura y compensación,
$$
       0\le p_i(s,A)\le m'(s),\qquad \sum_i p_i(s,A)=\partial_s V_s(A).
                                                                    \tag{5}
$$
Es una suma finita en el soporte. La variación de $F_A$ no supera el incremento de la fila actualizada. La derivación se justifica como en §2.

Sea $\theta\ne0$. Definimos
$$
     c_s=\frac{e^{\theta m'(s)}-1}{\theta m'(s)},\qquad
     \tau(s)=\int_0^s\frac{da}{c_a}.
$$
$\tau$ es una biyección creciente de $[0,\infty)$ por (4). Para el generador $\mathcal A$ de las actualizaciones $R_i$ de tasa uno, la convexidad de $e^{\theta x}$ en $0\le x\le m'(s)$ y (5) dan en ambos signos
$$
      \mathcal A e^{\theta V_s}(A)
          \le e^{\theta V_s(A)}\frac{e^{\theta m'(s)}-1}{m'(s)}
                            \partial_s V_s(A)
          = c_s\,\partial_s e^{\theta V_s(A)} .
$$
Partimos de la lista $A_0$ con el único premio cero en la fila cero. Leemos los relojes hacia atrás durante $t$ unidades, obteniendo las listas $A_u$, $0\le u\le t$. La deriva de $\exp\{\theta V_{\tau^{-1}(t-u)}(A_u)\}$ es no positiva. Se detiene al alcanzar un número fijo de marcas en el soporte activo. Las listas anteriores a la parada están en un conjunto finito y se aplica compensación. Hay casi seguramente sólo un número finito de marcas activas a horizonte fijo, pues el alcance máximo es finito por la cuenta de palabras y los relojes son localmente finitos. Retirando la parada por Fatou y usando $V_0(A_t)=W_t(r)$, $V_s(A_0)=m(s)$, se obtiene
$$
                 \mathbb E e^{\theta W_t(r)}
                                 \le e^{\theta m(\tau^{-1}(t))}.    \tag{6}
$$

Para $x>0$ tenemos $1-x/2\le x/(e^x-1)\le1$. La primera cota se deduce de $(x/2)\coth(x/2)\ge1$. Con $s=\tau^{-1}(t)$, en $\theta>0$ se sigue $0\le s-t\le\theta m(s)/2$. De (4) se deduce $m(s)-m(t)\le (\theta L/2)m(s)$. Así
$$
 \log\mathbb E e^{\theta(W_t(r)-m(t))}
                   \le \frac{L m(t)\theta^2}{2-L\theta},
                     \qquad 0<\theta<2/L.                         \tag{7}
$$
Para $\theta=-a<0$ tenemos $s\le t$. Cuando $aL<2$ usamos
$$
       0\le\frac{x}{1-e^{-x}}-1\le\frac{x}{2-x},\qquad 0<x<2,
$$
pues $1-e^{-x}\ge x-x^2/2$. Resulta $t-s\le a m(s)/(2-aL)$ y $m(t)-m(s)\le a L m(s)/(2-aL)$. Despejando, $m(t)-m(s)\le (aL/2)m(t)$, válido también para $aL\ge2$ por no negatividad. Por tanto
$$
      \log\mathbb E e^{-a(W_t(r)-m(t))}
                    \le L m(t)a^2/2,\qquad a>0.                   \tag{8}
$$
Para (2) aplicamos Markov a (7) con $\theta=z/(1+Lz/2)$ y a (8) con $a=z$, donde $z=\sqrt{2u/(L m(t))}$. Los dos exponentes resultan $-u$.

## 4. Sesgo

Sea $D_t$ la cantidad máxima de avances de un camino hacia el destino en la lectura inversa. Tiene ley Poisson de media $t$ por [208, §1]. Para $\theta>0$ sea
$$
       Z_t=\mathbb E\sum_{n\ge0} e^{\theta(H_{0,t}(-n,0)+rn)} .
$$
Es finito por la cuenta del número de marcas y Cauchy–Schwarz, pues se suman a lo sumo $1+D_t$ términos no nulos y el máximo del exponente está controlado por la cuenta factorial de §2. Al cortar en épocas deterministas, sustituir el máximo de productos sobre la fila intermedia por la suma y usar traslación e independencia, se obtiene $Z_{jt}\le Z_t^j$ para todo entero $j\ge1$. Por Jensen $Z_{jt}\ge\exp(\theta m(jt))$. Enviando $j\to\infty$ y usando Cauchy–Schwarz,
$$
       e^{\theta t v(r)}\le Z_t\le
             (t+2)(\mathbb E e^{2\theta W_t(r)})^{1/2}
$$
por $\|1+D_t\|_2\le t+2$. Aplicando (7) con $2\theta<2/L$ queda
$$
             tv(r)-m(t)\le A_t/\theta+
                               \frac{L m(t)\theta}{1-L\theta}.
$$
Con $\theta=1/(L+\sqrt{L m(t)/A_t})$ la derecha es $L A_t+2\sqrt{L m(t) A_t}$. Esto prueba (1) y por (2) también (3). $\square$

La cota (3) a precio fijo negativo es uniforme hasta $-\infty$ sin suponer régimen alguno de $t$ respecto de $|r|$. Al evaluar en precios elegidos por la realización se necesita controlar la selección. En particular no se puede insertar el minimizador empírico en esa cota puntual.
