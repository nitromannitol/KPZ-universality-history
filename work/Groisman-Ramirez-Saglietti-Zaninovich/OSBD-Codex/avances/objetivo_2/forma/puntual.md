# Comprobación de las estimaciones elementales para la forma

**Sin (CU).** En las pruebas cuantitativas usamos de [C, §§2–3](../../../notas/C/OSBD_covarianzas_KPZ.md) las cotas
$$
 \begin{aligned}
 \log\mathbb E e^{\theta(W_t(r)-v(r)t)}&\le C_K\theta^2 t
 \quad(r\in K,\quad 0\le\theta\le d_K),\\
 \|H^+(t,m)-tg(m/t)\|_q&\le C_{J,q}\sqrt{t\log(\mathrm e+t)}
 \end{aligned}
 \tag{ControlInicial}
$$
para compactos $K$ de pendientes, $J\subset(0,1)$ de direcciones, $m/t\in J$, $t\ge1$, $q\ge1$ fijo. También la probabilidad de error $>z$ con $H$ en la segunda, para $0\le z\le t$, es $\le C_J(1+t)e^{-d_J z^2/t}$. Registramos la verificación de los pasos y el rango de los parámetros.

## 1. Cuánto pierde el máximo afín

Para apoyos interiores el primer control se obtiene directamente por (UnDestino) de [conectores](conectores.md), sin usar (Cara) salvo para la existencia de la medida. La prueba de [C] da además uniformidad para todas las pendientes tras dividir el premio por $1+|r|$. Sean $a=(1+|r|)^{-1}$, $\lambda=ar$, $m(t)=\mathbb E[aW_t(r)]$, $J(r)=v(r)-r/2\asymp1+|r|$. Los gradientes desde la recta de pendiente $\lambda$ en el modelo escalado se acoplan con los de un equilibrio de media fija existente escalados por $a$. La discrepancia absoluta media sólo disminuye por cancelación, por el mismo argumento de [límite de colas §1](limite_colas.md) con tamaños reales. Los momentos a tiempos acotados se justifican con (Cam). Esto da $a\le m'(t)\le C$ con la cota superior absoluta. En efecto la derivada es el incremento medio $a+\eta_0^+$ en una marca, continuo por el cono y la ausencia de marcas a tiempos dados.


En la evolución inversa de (UnDestino) con marcas que pagan $a$, se usa $V_s(A)$ igual a la esperanza del máximo contra el perfil lineal escalado evolucionado durante $s$. Cada marca inversa tiene incremento $0\le p_i\le m'(s)$ y $\sum_i p_i=\partial_s V_s(A)$, por compensación para el perfil directo y traslación de los gradientes. Para $\theta$ real pequeño no nulo, la convexidad acota
$$
  \mathcal L e^{\theta V_s}\le c_s\partial_s e^{\theta V_s},
  \qquad c_s=(e^{\theta m'(s)}-1)/(\theta m'(s))
$$
con $\mathcal L$ el generador inverso. El signo de la desigualdad no cambia para $\theta<0$, pues la cuerda de la exponencial sigue siendo un mayorante. Con $T(s)=\int_0^s c_u^{-1}\,du$ se usa el parámetro $T^{-1}(t-u)$ en tiempo inverso $u$. La deriva queda no positiva. La localización en el cono y Fatou dan $\mathbb E e^{\theta aW_t(r)}\le e^{\theta m(T^{-1}(t))}$. El cambio de tiempo cuesta $O(|\theta|t)$ por la cota de $m'$. Esto da la concentración en ambos signos alrededor de la media con cota del logaritmo del momento centrado por $C\theta^2t$.

Para el sesgo, la suma de las medias de $e^{\theta a(H(t,n)+rn)}$ sobre $n\ge0$ es submultiplicativa en tiempo por descomposición en el corte y domina la media del máximo. Así es al menos $e^{\theta a v(r)t}$ para $\theta>0$ por Jensen y la ley del máximo afín a tiempos múltiplos de $t$. Para $n>Dt$ la contribución total es $\le e^{-t}$ con $D$ grande uniforme, pues en la realización desde un destino común exige $M_t>Dt$ y está acotada por $(1+M_t)e^{\theta M_t}$ en ese suceso, con $M_t$ el máximo de cobros de (Cam). El resto se paga por $(1+Dt)\mathbb E e^{\theta a W_t(r)}$. Tomar $\theta$ proporcional a $\sqrt{\log(\mathrm e+t)/t}$ para $t\ge1$ da $0\le tav(r)-m(t)\le C\sqrt{t\log(\mathrm e+t)}$. La misma cota de cumulantes para ambos signos y Chernoff dan (Gauss) de [C].

## 2. Del máximo a la semilla

Para fijar la entrada cuantitativa verificamos la inducción de [C, §3]. Escribimos $G(t,x)=\inf_r(tv(r)-rx)$, con valor $-\infty$ para $x\notin[0,t]$. Fijados $T$ grande, $0\le u\le b_0T$, ponemos $L=\sqrt{\log(\mathrm e+T)+u}$ y $\delta_t=L\sqrt t$. En los tiempos $t=T,(2/3)T,\ldots$ hasta el primero $\le100C_0^2 L^2$ inclusive se exige para cada par ordenado de filas de $[0,\lceil T\rceil]$ con separación $n$,
$$
               H(t,n)\ge G(t-C_0\delta_t,n-C_0\delta_t/2).
 \tag{Erosion}
$$
Aquí $C_0$ es grande y $b_0$ suficientemente pequeño para que el primer tiempo sea superior al umbral. En el último tiempo, si el lado derecho es finito se tiene $1/20\le n/t\le19/20$ y dicho lado es a lo sumo $G(t,n)-t/10$, porque $J(r)\ge1$. El caso base, salvo probabilidad $C e^{-u}$ tras unión, se sigue de (PuenteForma) de [cruces](cruces.md) a tolerancia fija y $t\ge(200/3)C_0^2L^2$.

En cada tiempo anterior usamos la losa final de duración $\tau=t/3$ desde cada destino de la ventana, y asimismo la losa completa de duración $T$ para la cota superior. A duración $\tau$, para toda pendiente real simultáneamente,
$$
             |W_\tau(r)-\tau v(r)|\le e J(r),\qquad e=K_0\delta_\tau,
$$
salvo probabilidad total $\le C e^{-u}$. En efecto se usa §1 en una malla de $\lambda=r/(1+|r|)$ de paso a lo sumo $T^{-2}$ con $O(T^2)$ puntos. El máximo afín dividido por $1+|r|$ tiene constante Lipschitz en $\lambda$ acotada por $2M_\tau$, y $v/(1+|r|)$ tiene constante acotada por paso al límite en las medias normalizadas. Las cotas de (Cam) y (Gauss) permiten la unión sobre todas las pruebas eligiendo $K_0$ grande, luego $C_0$ grande en comparación.

En el paso inductivo ponemos $h=2t/3$, $A=\tau+e$, $B=h-C_0\delta_h$. Entonces $A\le B\le 2A$ y $C_0(\delta_t-\delta_h)\ge(1+2B/A)e$ por elección de las constantes. Cuando el lado derecho de (Erosion) es finito,
$$
 x=\frac{n-C_0\delta_h/2+e/2}{A+B},\qquad
 \min(x,1-x)\ge\frac{C_0(\delta_t-\delta_h)+e}{2(A+B)}\ge e/A .
$$
Así $q_*=Ax-e/2\in[e/2,\tau-e/2]$. El máximo desplazamiento viable es al menos $\tau-e/2$ por la cota inferior del máximo afín al dividir por $r\to+\infty$. Luego $W_\tau(r)-rq_*$ alcanza su mínimo por ser máximo de un número finito de funciones afines con desplazamientos a ambos lados en sentido débil. Para un minimizador $r$, dos desplazamientos óptimos encierran a $q_*$. Al elegir el más cercano $q$, el punto $y=q_*+(A/B)(q_*-q)$ sigue en el intervalo entre ambos. Para cada extremo $q'$ de ese intervalo la cota superior afín a todas las pendientes da $W_\tau(r)-rq'\le G(A,q'+e/2)$, y por concavidad lo mismo vale en $y$. Se verifica $y+e/2=(A/B)(n-q-C_0\delta_h/2)$. En particular el corte cae dentro de la ventana. La inducción y la homogeneidad dan
$$
 \begin{aligned}
 H(t,n)&\ge W_\tau(r)-rq+(B/A)G(A,y+e/2)\\
 &\ge tv(r)-rn-\{C_0\delta_h+(1+2B/A)e\}J(r)
 \ \ge\ G(t-C_0\delta_t,n-C_0\delta_t/2).
 \end{aligned}
$$
Así (Erosion) usa sólo un subproblema por nivel. A tiempo $T$, por Lipschitz local de $g$ y reduciendo $b_0$ según el compacto interior, el lado derecho difiere de $Tg(n/T)$ en $O_J(\delta_T)$. Para arriba se usa el máximo afín de duración $T$ con minimizador de pendiente acotada uniformemente por coercividad. Esto da (ControlInicial) y la cota de cola por tomar $u=d z^2/T-\log(\mathrm e+T)$ si es positivo, con $d$ pequeño. Para $H^+$ entre errores de $T$ y $C T$ basta la misma cota a error $T$. Más allá de $C T$ con $C$ grande sirve (Cam), lo que permite integrar a cualquier orden fijo.

