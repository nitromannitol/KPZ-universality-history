# 002 · Concentración afín y premio entre dos puntos

14 de diciembre de 2026, versión 2. BD bilateral clásico, ley ordinaria, relojes comunes de tasa uno. Usamos 001 v2 §§1 y 4. El método de cambio de tiempo e inducción adapta `../avances/objetivo_2/forma/puntual.md` §§1–2 y `../notas/C/OSBD_covarianzas_KPZ.md` §§2–3, copias consultadas el 14 de diciembre. Aquí se prueba lo necesario con desplazamientos de ambos signos y sin hipótesis de equilibrio.

## 1. Premios afines

Para la recta inicial $h_i(0)=-ri$ y un destino fijo $y$ sea
$$
 W_t(r;y)=h_y(t)+ry=\max_x\{H_{0,t}(x,y)+r(y-x)\},\qquad
 m_r(t)=\mathbb E W_t(r;0).
$$
Una traslación de todos los sitios no cambia la ley. El cono de 001 da todos los momentos a tiempo finito. Eligiendo un óptimo en el último tramo y promediando la continuación anterior independiente se obtiene superaditividad de $m_r$. Por el conteo de listas y compensación, $m_r(t)\le C(1+|r|)t$. Así existe
$$
 v(r)=\lim_{t\to\infty}m_r(t)/t=\sup_{t>0}m_r(t)/t .
$$
Para verlo se divide el tiempo en tramos iguales y se usa la no negatividad en el resto. Es convexa, par y 1-Lipschitz, esto último porque la distancia máxima accesible desde un destino hacia atrás dividida por $t$ converge a uno en media por las dos fronteras de Poisson. Quedarse quieto o ir al extremo de signo favorable da
$$
 \max(1,|r|)\le v(r)\le v(0)+|r|,\qquad v(0)\le 3\mathrm e<9.
$$
La última cota se obtiene sumando la cola de las listas desde $(3\mathrm e+\epsilon)t$ y haciendo tender $\epsilon$ a cero. La forma dual
$$
 g(c)=\inf_{r\in\mathbb R}(v(r)-rc),\qquad
 G(t,x)=\inf_r(tv(r)-rx),\quad t>0
$$
es par y cóncava en la dirección, con $0\le g\le v(0)$ en $[-1,1]$, $g(0)=v(0)$ y $g=-\infty$ fuera. Se tiene $G(t,x)=tg(x/t)$. En cada compacto interior los minimizadores están en un compacto por coercividad y $g$ es Lipschitz. Por la recta de apoyo de la convexa $v$, $v(r)=\sup_{|c|\le1}(g(c)+rc)$. Los extremos de $g$ coinciden con los límites interiores por concavidad y semicontinuidad superior.

## 2. Cambio de tiempo en la exploración inversa

Escalamos alturas y pagos por $a=(1+|r|)^{-1}$. Sea $X_i(s)=a h_i(s)$ con entrada afín escalada y $m(s)=a m_r(s)$. Por 001 §4,
$$
       a\le m'(s)=a\,\mathbb E a_i(h(s))\le C .
$$
Para cualquier lista determinista $A$ con conjunto finito no vacío de coordenadas reales, las demás en $-\infty$, sea $V_s(A)=\mathbb E\max_i(A_i+X_i(s))$. Retroceder por una marca de $i$ transforma $A$ por $R_i$, sumando $a$ a $A_i$ y llevando cada $A_{i\pm1}$ al máximo entre su valor y el **antiguo** $A_i$. Es el adjunto para el máximo de la suma. En particular, para el generador inverso $\mathcal L$ de las marcas de tasa uno,
$$
 p_i=V_s(R_i A)-V_s(A)\in[0,m'(s)],\qquad
 \sum_i p_i=\mathcal L V_s(A)=\partial_s V_s(A).
$$
En efecto, aplicar la marca en la entrada sólo puede aumentar la lectura en la amplitud de la actualización en $i$, con la media indicada. Sólo importan los sitios del soporte de $A$. La compensación directa en ese conjunto da la derivada, continua por el cono y los momentos locales en intervalos compactos.

Para $0<|\theta|\le1$ sea
$$
 c_s=\frac{e^{\theta m'(s)}-1}{\theta m'(s)},\qquad
 D(s)=\int_0^s c_w^{-1}\,dw.
$$
La cuerda de la exponencial da $\mathcal L e^{\theta V_s}\le c_s\partial_s e^{\theta V_s}$ para ambos signos. Desde la lista $A(0)$ con único cero en el destino cero se procesa el futuro hacia atrás durante $u$, obteniendo $A(u)$. Para $s(u)=D^{-1}(t-u)$, la deriva de $\exp(\theta V_{s(u)}(A(u)))$ es no positiva. Se puede parar al agotar un número fijo de marcas efectivas, pues los soportes y valores son entonces acotados para cada $t,r$. La no explosión sigue del cono. Por Fatou al retirar la parada,
$$
 \mathbb E e^{\theta a W_t(r;0)}
 \le e^{\theta m(D^{-1}(t))},\qquad
 \log\mathbb E e^{\theta a(W_t(r;0)-m_r(t))}
 \le C\theta^2t.
 \tag{8}
$$
Aquí $|D^{-1}(t)-t|\le C|\theta|t$ por las cotas uniformes sobre $m'$. El proceso de listas no requiere que la dinámica directa sea reversible.

## 3. Sesgo e inserciones acumuladas

Sea $\theta>0$ pequeño absoluto y
$$
 Z(t)=\sum_{n\in\mathbb Z}
 \mathbb E\exp\{\theta a(H_{0,t}(-n,0)+rn)\},
$$
usando cero en inaccesibilidad para la **exponencial**. Es submultiplicativa por composición y ventanas independientes. Domina el momento del máximo y por Jensen $Z(t)^k\ge e^{\theta a m_r(kt)}$. Así $Z(t)\ge e^{\theta a t v(r)}$. En el cono común los sumandos con $|n|>Dt$ en total tienen media a lo sumo $\mathbb E[(1+2L_t)e^{\theta L_t}\mathbf1_{\{L_t>Dt\}}]\le e^{-t}$ para $t\ge1$ y $D$ grande fijo. Los restantes se acotan por $(1+2Dt)\exp\{\theta a m_r(t)+C\theta^2t\}$. Elegir $\theta$ múltiplo pequeño de $\sqrt{\log(\mathrm e+t)/t}$ y usar (8) da, para $t\ge1$ y $z\ge0$,
$$
 \begin{split}
 0&\le a(tv(r)-m_r(t))\le C\sqrt{t\log(\mathrm e+t)},\\
 \mathbb P\{a|W_t(r;0)-tv(r)|>z\}
 &\le C(1+t)^C\exp[-d\min(z^2/t,z)] .
 \end{split} \tag{9}
$$
Para el exceso positivo sobra el factor polinómico, y en las unidades escaladas la cota por Chernoff es $\exp[-d\min(z^2/t,z)]$ sin prefactor, porque $m_r(t)\le tv(r)$. Para el plano, (8) implica $\operatorname{Var}B_T\le CT$ y por tanto el mismo control integrado en (2). Se recupera el orden de Sudijono por otro argumento.

## 4. Conexiones en compactos interiores

Para todo compacto $J\subset(-1,1)$ se tiene, uniformemente en $n/t\in J$, para $t\ge1$ y $0\le z\le t$,
$$
 \mathbb P\{|H_{0,t}(0,n)-tg(n/t)|>z\}
       \le C_J(1+t)^{C_J}e^{-d_J z^2/t}.
 \tag{10}
$$
La falta de acceso cuenta como fallo. La cota superior usa el apoyo minimizante en (9). Damos los detalles de la inferior.

Fijemos el destino cero por traslación y el origen $x_0=-n$. Pongamos $T=t$, $L=\sqrt{\log(\mathrm e+T)+u}$, $0\le u\le bT$, con $b$ suficientemente pequeño. Denotemos ahora por $t$ una duración de la lista $T,0.99T,(0.99)^2T,\ldots$ hasta el primer $t\le1.10 C_0^2 L^2$ inclusive. Se trabaja en $[0,t]$ y $T$ grande para que la primera duración supere el umbral. Salvo probabilidad $Ce^{-u}$ probaremos a la vez para cada destino entero $y$ con $|y-x_0|\le t$ que
$$
              H_{0,t}(x_0,y)\ge G(t-C_0L\sqrt t,y-x_0).
 \tag{11}
$$
El coeficiente $C_0$ es absoluto y grande. El último tiempo es mayor que $1.089 C_0^2 L^2$. En él el lado derecho, si es finito, exige $|y-x_0|\le0.047t$ y es menor que $0.43t$. Basta alcanzar el destino monótonamente antes de $t/4$ y cobrar al menos $t/2$ por permanencia en el resto a partir de $t/4$. Los fallos tienen probabilidad $\le Ce^{-dt}$ por las colas de Poisson, absorbibles incluso tras la unión.

Para los demás tiempos, sean $\tau=t/100$, $h=t-\tau$. En la losa final de largo $\tau$ hacia $y$, escribamos $W(r)$ para el premio afín sin escalar. Pedimos simultáneamente para todo $r$ real
$$
       |W(r)-\tau v(r)|\le e v(r),\qquad e=K L\sqrt{\tau}.
 \tag{12}
$$
El fallo de cualquiera de estas pruebas cuesta $\le Ce^{-u}$ en total. En efecto tras dividir por $1+|r|$ se usa $\lambda=r/(1+|r|)\in[-1,1]$. Cada candidato tiene forma $(1-|\lambda|)H+\lambda q$ con $q$ desplazamiento y constante Lipschitz a lo sumo $2L_\tau$ en la notación del cono trasladado. La forma normalizada es Lipschitz con constante absoluta por paso al límite. Basta una malla de nodos interiores a distancia $O(T^{-2})$ de todo punto de $[-1,1]$ y el evento $L_\tau\le C T$ en cada prueba. Aplicamos (9), $v(r)/(1+|r|)\ge1/2$, y unión polinómica. Primero se elige $K$ grande y luego $C_0\ge5000K$ suficientemente grande de modo que $e\le \tau/100$ y que todos los exponentes absorban la unión.

Sea $A=\tau+e$, $B=h-C_0 L\sqrt h$. Por elección de constantes, $A\le B\le100A$ y $C_0 L(\sqrt t-\sqrt h)\ge (1+2B/A)e$. Escribamos $m=y-x_0$. Con lado derecho finito en (11), $|m|\le t-C_0 L\sqrt t$ y
$$
                 q_*=\frac{A m}{A+B},\qquad |q_*|\le \tau-e .
$$
En efecto $A+B-|m|\ge e+C_0L(\sqrt t-\sqrt h)\ge 2e(1+B/A)$. Los desplazamientos viables extremos en la losa final encierran $q_*$, por (12) al dividir por $|r|$ y tomar ambos límites infinitos. Por tanto $W(r)-rq_*$ logra un mínimo, pues es el máximo de finitas funciones afines y está acotado por debajo. En un minimizador $r$ hay dos desplazamientos ganadores $q_1\le q_*\le q_2$, que pueden coincidir. Si $q$ es el más cercano, $z_*=q_*+(A/B)(q_*-q)$ queda entre ambos, pues $A/B\le1$. Para cada $q_i$ el valor $W(r)-rq_i$ es a lo sumo $G(A,q_i)$ al mayorar el mismo camino a toda pendiente por (12). Por concavidad, $G(A,z_*)\ge W(r)-rz_*$. Como $z_*=(A/B)(m-q)$, esto garantiza $|m-q|\le B$ y permite aplicar (11) de duración $h$ al punto $y-q$. Al concatenar resulta
$$
 \begin{aligned}
 H_{0,t}(x_0,y)&\ge W(r)-rq+(B/A)G(A,z_*)\\
 &\ge (1+B/A)W(r)-rm\\
 &\ge [t-C_0L\sqrt h-(1+2B/A)e]v(r)-rm\\
 &\ge G(t-C_0L\sqrt t,m).
 \end{aligned}
$$
Esto cierra la inducción con una sola conexión anterior por nivel.

Para $n/T\in J$ y $b$ pequeño según $J$, la pérdida en (11) respecto de $Tg(n/T)$ es $O_J(L\sqrt T)$ por Lipschitz en un compacto interior ampliado. Tomar $u=d_J z^2/T-\log(\mathrm e+T)$ con $d_J$ pequeño cuando sea positivo y usar la cota uno en otro caso prueba (10). En particular la convergencia en probabilidad es localmente uniforme en dirección y a error lineal fijo se obtiene fallo exponencial. Para $H^+$ los momentos a cualquier orden fijo están controlados por $L_t$ y la convergencia normalizada también vale en esas normas. No se afirma esa convergencia de momentos para $-\infty$.
