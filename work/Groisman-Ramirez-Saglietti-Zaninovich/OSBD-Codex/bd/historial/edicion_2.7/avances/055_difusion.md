# 055 · Corriente e incrementos espaciales sin logaritmos

14 de diciembre de 2026, versión 1. BD bilateral lateral de tasa uno sobre la recta, entrada estacionaria minimizante, ley ordinaria. Se usan 001 v2 §§1–3, 002 v2 §§1–4, 007 v2, 010 v2 §2, 013 v2 §§1,3, 015 v2 §2, 022–024 v1, 025 v2, 029–031 v1 y 054 v1 §§1,7. Tomamos de avances/objetivo_2/forma/difusivo.md §1 de densidad fija, copia del 14 de diciembre, el uso del coste de contactos. Lo combinamos con pruebas de exceso a umbral variable manteniendo el error del corte pasado.

## 1. Alcance y resultados

Sean $K,K'$ como en 054 y $r\in K$, con (168) en $K'$ y (176) en $r$, para parámetros fijos $0<\alpha\le1$, $M,d_0$. Fijemos $\epsilon>0$. Para $U\ge2$ y $q\in K$ con $|q-r|\le U^{-\epsilon}$, sean $J(t)=h_0(t)-h_0(0)$ en el equilibrio de pendiente $q$, $j=v(q)$ e $Y_t=J(t)-jt$. Para cada $A>0$, todo $1\le T\le U$ y $x\ge1$,
$$
     \sup_{0\le t\le T}\mathbb P(|Y_t|>x\sqrt T)
                       \le C_A e^{-d_A \sqrt x}+C_A U^{-A}.
 \tag{331}
$$
Así en $q=r$ se puede eliminar el último término, tomando $A=1$ y luego $U\to\infty$ para cada duración. Para cada orden $p\ge1$,
$$
      \left\|\sup_{0\le t\le T}|Y_t|\right\|_p
                       \le C_p\sqrt T .
 \tag{332}
$$
También vale para duraciones contadas hacia atrás desde un instante fijo. Si además $K$ está separado de cero, para $1\le n\le U$ se tiene
$$
       \left\|\max_{0\le k\le n}|S_k^q|\right\|_p
                          \le C_p\sqrt n,\qquad
       S_k^q=h_0(0)-h_k(0)-qk .
 \tag{333}
$$
La separación de cero hace automática (168) en un compacto ligeramente ampliado. Las constantes dependen de las condiciones uniformes indicadas, sin exigir (176) en las pendientes vecinas. Los horizontes $U$ limitan duraciones y longitudes, sin restringir los tiempos absolutos ni las ubicaciones por estacionariedad.

## 2. La prueba de exceso con truncamiento libre

Para $h\ge0$ sean $\Phi_h(x)=\tfrac12((|x|-h)^+)^2$ y $\phi_h=\Phi'_h$. Para cada $D>0$ fijo, todo entero $l\ge2$ y casi todo $t\in(0,T)$,
$$
 \left|\frac d{dt}\mathbb E\Phi_h(Y_t)\right|
 \le C_D l^3\,\mathbb P(|Y_t|>h-C_D l)
                   +C_D e^{-d_D l}+C_D U^{-D}.
 \tag{334}
$$
En efecto se usa la prueba de (164) tomando como horizonte de sus parámetros $U$ y exponente $D$. Las lecturas de 024 son $F=h_0(t)$, $G=h_0(0)$ y $R=h_m(t+s)$, con $H=(2+U)^{48(D+3)}$, $0<s\le H$, $m=\lceil8(U+H+2)\rceil$. Para la resta de los potenciales en el pasado se usa antigüedad $N=(2+m)^{300}$. El error del promedio en $s$, el de la resta pasada y el del intercambio en tiempos positivos son $\le C_D U^{-D}$ por 029 §1, uniformes en $h$ porque $|\phi_h(x)|\le|x|$ y su constante Lipschitz es uno. Para el intercambio en las edades hasta $N$ se puede aplicar (330). En efecto $N+t+H\le U^{C(D)}$ con $C(D)$ fijo y se tiene $|q-r|\le (N+t+H)^{-\epsilon/C(D)}$. Se aplica por pareja de lecturas, siempre antes de la más temprana.

En el tramo anterior a cero, por (129) con constante Lipschitz uno la variación por arista se acota por las áreas $I_{ak}+I_{ka}$ sumadas en las lecturas pertinentes. Para que contribuya $I_{ak}$ se requiere $X_a>0$ y $d_k>d_a$. Además $I_{ak}\le m_i^2$ con la notación de 054 §7. Por tanto las aristas con $m_i+k_i>l$ cuestan $\le C_D e^{-d_D l}$ por (330), disminuyendo el exponente. La antigüedad se mide desde la lectura más temprana de cada par y queda acotada por $N+t+H$.

En el resto se aplica la compresión de 022 §4 con truncamiento $l$, como en 029 §1. La contribución se anula si $|Y_t|\le h-C l$, pues ambas curvas permanecen en la zona nula de $\phi_h$. En la realización con las dos marcas el valor de $Y_t$ dista a lo sumo $C l$ del anterior. Por tanto el indicador de $|Y_t|>h-C'l$ en la realización modificada sirve de peso común al contar todos los niveles. El jacobiano inverso cuesta a lo sumo $\mathrm e$, la primera marca cuesta $l+1$, hay a lo sumo dos primeras posibles por segunda, el área cuesta $l$ por nivel y se cuentan a lo sumo $2l+1$ niveles distintos por par. Esto da el primer término de (334). En los cruces de los tiempos cero y $t$ basta truncar las actividades locales a $l$. La parte retenida cuesta $C l^2$ por el mismo indicador con constante ampliada, la otra cuesta $C e^{-d l}$ por (24) ya que la diferencia de los dos integrandos usa sólo la constante Lipschitz. La fórmula de saltos de 029 concluye la prueba.

## 3. Iteración y máximos

Aumentemos $C_D$ en (334) para que sea al menos uno y elijamos entero $m\ge1$. Ahora $m$ indica el número de pasos. Tomemos
$$
          l=\lceil C'_D m\rceil,\qquad
          w^2=32 C_D T l^3/m,\qquad
          p_k(t)=\mathbb P(|Y_t|>k(C_D l+w)).
$$
Para $k\ge1$ aplicamos (334) a $h=(k-1)(C_D l+w)+C_D l$. Como $\Phi_h(0)=0$ y en el suceso de $p_k$ cuesta al menos $w^2/2$, integrando se obtiene
$$
      p_k(t)\le\frac{m}{16T}\int_0^t p_{k-1}(s)\,ds+
                 C_D''(e^{-d_D l}+U^{-D}).
$$
Se usó $2C_D T/w^2\le1$ eligiendo $C'_D\ge2$. Por iteración, $p_0\le1$ y $m!\ge(m/e)^m$,
$$
        p_m(t)\le(e/16)^m+
             C_D'' e^{m/16}(e^{-d_D l}+U^{-D}).
$$
Elegimos $C'_D$ para que $d_D l\ge2m$. Para $m\le\lceil 2A\log U\rceil+1$ el último sumando con $U^{-D}$ es $\le C_A U^{-A}$ tomando por ejemplo $D=3A+3$. El término restante es $\le C_A e^{-m}$. Como $m(C_D l+w)\le C_A m^2\sqrt T$, se toma la parte entera de $\sqrt{x/C_A}$ limitada por el máximo permitido de $m$. La cota trivial para valores pequeños de $x$ y la monotonía de la cola dan (331).

Para cada $p$ la contribución de $|Y_t|>U^2$ al momento de orden $p$ es acotada usando (331) y Cauchy con la norma cruda $\|Y_t\|_{2p}\le C_p U$ de 022 §1, con $A$ suficientemente grande. Al integrar hasta $U^2$ se absorbe el resto $C_A U^{-A}$ con $A>2p$. Se tiene por tanto $\sup_{t\le T}\|Y_t\|_p\le C_p\sqrt T$. Para el máximo se usa la suma diádica de 025 §1 a un orden mayor que $\max(p,2)$, ahora sin logaritmos. El tiempo puede extenderse a la siguiente potencia de dos usando, si es necesario, (331) con $2U$ y exponente de proximidad $\epsilon/2$, pues $U^{-\epsilon}\le(2U)^{-\epsilon/2}$. Entre enteros se usa la monotonía de la corriente y una unidad de flujo medio. Esto da (332) en ambas orientaciones temporales.

## 4. Espacio a pendiente no nula

Por simetría basta $q>0$ separado de cero. Entonces $d_q=(v(q)-v(0))/q$ está acotado por debajo uniformemente. Las duraciones que usaremos son a lo sumo $C n$ y, en (332), se puede aumentar $U$ a $C U$ ajustando una vez $\epsilon$ a un valor positivo menor. Para el signo positivo se repite (144) con dirección $s\in\partial v(q)$, $s\ge d_q$. El término de forma es cero y a duración $n/s$ el error de la semilla centrada en la forma tiene norma $p$ a lo sumo $C_p\sqrt n$ por (74) y (84), en acceso. En la falta de acceso se usa (10) y la norma cruda de $S_n^q$. La corriente se controla por (332).

Para el signo negativo tomamos un óptimo estacionario hacia $n$ en tiempo cero desde tiempo $-t$, $t=2n/d_q$. Si su origen es negativo, se usa cualquier paso por cero como en 025 §3, con (332) para el máximo de la corriente hacia atrás y (143) para el máximo afín. Ambos cuestan $C_p\sqrt n$. Mostramos que la probabilidad de que exista un ganador con origen $x\ge0$ es $\le C e^{-d n}$. Acotamos primero el alcance en radio $4t$ con ese tipo de error y, en el perfil de entrada, el máximo de $|h_x(-t)-h_n(-t)-q(n-x)|$ en ese radio por $\delta t$, con $\delta>0$ fijo pequeño, usando (72). El precio de cualquier opción con $x\ge0$, referido a $h_n(-t)$, está acotado por $W_t(0;n)+qn+\delta t$. El máximo de equilibrio es al menos $W_t(q;n)-\delta t$ en el mismo evento. La diferencia entre los centros lineales de las dos rectas es $t(v(q)-v(0))=2qn$. Usando (9) a los dos precios con tolerancia $\delta t$ y $4\delta<\inf q d_q/2$, se excluye ese origen salvo el error exponencial. El fallo se cubre por Cauchy con la norma cruda de los incrementos.

Queda una cota $C_p\sqrt n$ por incremento en las dos orientaciones. La suma diádica del §3 aplicada en espacio prueba (333), conservando la uniformidad. En vertical este argumento de cruce se queda sin separación entre los centros lineales.
