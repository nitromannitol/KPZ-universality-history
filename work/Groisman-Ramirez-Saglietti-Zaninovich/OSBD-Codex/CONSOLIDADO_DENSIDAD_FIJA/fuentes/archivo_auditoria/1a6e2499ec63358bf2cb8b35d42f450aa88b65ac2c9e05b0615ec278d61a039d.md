# Franja lineal por comparación con un competidor de la misma entrada

**Propuesta separada para revisión, 15 de diciembre de 2026.** Tomo [N361](../alternativas/trasladar_hoja.md), §§1–6, versión 2026-12-15 05:45:26 −03, SHA-256 `f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4`. Las fuentes externas y las huellas de los extractos de DOV v7 y O'Connell y Yor se detallan en [la lectura de N361, §7](revisar_traslacion.md). La propuesta busca el exponente uno para la franja superior de N361 §7 mediante una comparación local. No interviene en el dictamen de esa lectura.

## 1. Objetivo y segundo momento truncado

Para cada compacto $\mathcal K\subset\{s<t\}$, familia determinista no vacía de consultas $q_i\in\mathcal K$ y niveles reales $a_i$, se propone
$$
 \mathbb P\{b<\sup_i(\mathcal L(q_i)-a_i)\le b+h\}\le C_{\mathcal K}h
      \qquad(h>0,\ b\in\mathbb R).
 \tag{FL}
$$
La constante no depende de los niveles ni de la familia. Tratamos primero listas finitas. La clave es usar la rampa sólo en un cuadrado unitario con un competidor que conserva la entrada. Basta controlar $K_n$ para **un único cuadrado fijo**.

En las convenciones de N361, para cualesquiera $X,Y,a$ fijos con $X>0$ y $a<Y$ afirmo
$$
       \sup_m\limsup_{n\to\infty}\mathbb E (K_n\wedge m)^2<\infty .
 \tag{P2}
$$
Por [DOV v7, lema 5.3](https://arxiv.org/pdf/1812.00309v7#page=27) y [su ecuación (34)](https://arxiv.org/pdf/1812.00309v7#page=30), para $x>0,z$ fijos y $k<n$, $\hat z>\bar x$, la ley de $F=F_k^n(x,z)$ es la de
$$
 2xn^{1/3}-n^{1/6}
       \inf_{\pi}\int_{\hat z-\bar x}^{\hat z} dW\circ\pi ,
$$
donde se usan índices no decrecientes de $1$ a $k$ en un ensamble de Dyson. El ensamble invertido de DOV tiene la misma ley porque las líneas originales invertidas y recentradas son brownianos independientes. No se requiere una identidad conjunta para distintos $x,z$.

En una malla que contiene ambos extremos se aproxima el ínfimo permitiendo saltos sólo en nodos y se aproxima la ley de Dyson imponiendo el orden en los nodos, con las dos Vandermondes de N361 §2. Tras pasar a coordenadas gaussianas libres estándar, cada camino da una forma lineal de norma $L=\sqrt{2x}$, pues la suma de las longitudes de los incrementos libres es $\bar x=2xn^{-1/3}$ y la altura se multiplica por $n^{1/6}$. El mínimo y su negativo siguen siendo $L$-Lipschitz. La densidad $\mu$ en esas coordenadas es gaussiana estándar por peso logcóncavo normalizado, y satisface
$$
 \mu((u+v)/2)\ge \sqrt{\mu(u)\mu(v)}e^{\|u-v\|^2/8}.
$$
Por tanto $f=e^{\lambda F}\mu$, $g=e^{-\lambda F}\mu$, $j=e^{\lambda^2L^2/2}\mu$ cumplen $j((u+v)/2)\ge\sqrt{f(u)g(v)}$, usando $|\lambda|Ld/2-d^2/8\le\lambda^2 L^2/2$ con $d=\|u-v\|$.

Esta desigualdad se conserva al integrar una coordenada. En las dos secciones de $f,g$ de masas positivas se transportan las probabilidades por cuantiles crecientes $T$. Para el punto medio el jacobiano $(1+T')/2\ge\sqrt{T'}$ da tras integrar la media geométrica de las masas, como en N361 §2. Basta positividad y continuidad en los interiores de los intervalos de soporte. En cada proyección se conservan esas propiedades porque el soporte es un poliedro abierto convexo común y las secciones se integran por convergencia dominada. En un punto interior de la proyección, las fronteras de las desigualdades que usan alguna coordenada integrada son hiperplanos nulos en la fibra. La dominación local procede de la gaussiana multiplicada por un polinomio y una exponencial de crecimiento a lo sumo lineal en el exponente. Así se puede iterar sin suponer logconcavidad de $f$ o $g$.

Para una copia independiente $F'$ se obtiene
$$
 \mathbb E e^{\lambda(F-F')}\le e^{\lambda^2 L^2},\qquad
 \mathbb P(|F-F'|\ge t)\le 2e^{-t^2/(8x)} .
$$
La primera desigualdad pasa a las curvas en el intervalo por Fatou en el producto de dos leyes libres al densificar las mallas, pues los denominadores convergen a límites positivos, los indicadores al orden estricto casi seguramente y los óptimos discretos a los continuos.

Sea $c_k=2\sqrt{2kx}+2zx$. Por [DOV (32), proposición 6.1](https://arxiv.org/pdf/1812.00309v7#page=30), para $\epsilon>0$ fijo y todo $k$ suficientemente grande, $\mathbb P(|F'-c_k|\le\epsilon\sqrt{k}/2)\ge1/2$ para todo $n$ suficientemente grande según $k$. La independencia da
$$
 \limsup_n\mathbb P(|F-c_k|>\epsilon\sqrt k)
             \le 4e^{-\epsilon^2 k/(32x)} .
$$
Usando el argumento de N361 §3 para $X'>X$, los errores de ambos $F$ son exponenciales en $k$. La diferencia de hojas que debe superar $c\sqrt k$ se controla por Portmanteau y el sexto momento en [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58), con costo $O(k^{-3})$. Entonces $\sum_{k\ge1}(2k+1)\limsup_n\mathbb P(K_n>k)<\infty$. La fórmula de colas para el cuadrado truncado da (P2).

## 2. Comparación localizada en una hoja

Para una hoja de duración uno tomemos dos máximos $M,N$, cada uno dado por el supremo de evaluaciones de la misma hoja más niveles deterministas acotados superiormente. Las familias son no vacías. Las consultas de $M$ están en $[1,2]\times[0,1]$ y las de $N$ en $[1,2]\times J$ con $J$ compacto disjunto de $[-1,2]$. Para $0<h\le1$ se tiene, con constante **independiente de $J$ y los niveles**,
$$
 \mathbb P(b<M\le b+h,\ N\le b+h)
       \le C h\,\mathbb P(M>b,\ N\le b+h)^{1/2}.
 \tag{C}
$$

Sea $M_n,N_n$ la pareja análoga para $S_n$. Para $J$ fijo y $n$ suficientemente grande todas las entradas preceden a todas las salidas. Extendemos el intervalo en (Orden de Dyson) de N361 por la derecha hasta $\widehat{\max(2,\sup J)}$ si hace falta. La rampa $\psi$ es cero fuera de $[-1,2]$, igual a $h$ en $[0,1]$, afín en los dos tramos intermedios. Elegimos $K_n$ por la pareja $(2,1)$ a tiempo $\widehat{-1}$, sin mirar la posición de $J$. Sobre $K_n=k$ la transformación de N361 eleva $M_n$ en $h$ y conserva $K_n$. Para una trayectoria de la otra familia el pago extra es $\psi(y)-\psi(z_*)=-\psi(z_*)\le0$ al entrar en las $k$ curvas en $z_*$. Esta desigualdad vale aunque la salida $y$ esté después de la bajada. Por tanto $N_n$ no aumenta.

Definamos $E_n=\{M_n>b,N_n\le b+h\}$ y $G_n=\{M_n>b+h,N_n\le b+h\}$. La imagen de $E_n\cap\{K_n\le m\}$ está en $G_n$ y las partes tienen imágenes disjuntas. Por (Densidad) de N361,
$$
 \begin{aligned}
 \mathbb P(E_n)-\mathbb P(G_n)
 &\le\mathbb P(K_n>m)
      +Ch\,\mathbb E[\mathbf1_{E_n}((K_n\wedge m)+U_n)]\\
 &\le\mathbb P(K_n>m)
      +Ch\,\mathbb P(E_n)^{1/2}
             \big(\|K_n\wedge m\|_2+\|U_n\|_2\big).
 \end{aligned}
$$
La variable $U_n$ de N361 §5 tiene cola exponencial uniforme. La rampa de norma $\sqrt2h$ permanece en el mismo intervalo fijo. La extensión del intervalo de observación no cambia los incrementos del cociente de densidades ni las marginales de los procesos en la rampa.

Las probabilidades de $E_n,G_n$ convergen por la convergencia uniforme en el compacto fijo y la ausencia de átomos de ambos máximos marginales por N361, aplicada por separado sobre los rectángulos envolventes. Sus constantes de anticoncentración no intervienen en (C). Se pasa primero a $n\to\infty$ y luego a $m\to\infty$, usando (P2) y $\limsup_n\mathbb P(K_n>m)\to0$. Queda (C).

Por estacionariedad de la hoja compensada, [DOV, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54), la primera caja puede ser cualquier cuadrado unitario y el otro conjunto compartir su intervalo de entrada, con salidas separadas a distancia mayor que uno de la proyección terminal del cuadrado. Los dos corrimientos espaciales se aplican a la hoja conjunta y las correcciones deterministas se absorben en cada familia de niveles. Por inversión $(p,r)\mapsto(-r,-p)$ también se permite compartir el intervalo de salida y separar las entradas.

## 3. Competidores y suma sobre todos los cuadrados

Como en N361 §7, se divide el compacto en una cantidad fija de grupos con dos tiempos interiores comunes y márgenes positivos. Si los cortes de un grupo son $u$ y $u+D$, se restan $u$ a los tiempos y se dividen tiempos, posiciones y alturas (incluidos $a_i,b,h$) por $D,D^{2/3},D^{1/3}$ respectivamente. Los cortes pasan a ser $0$ y $1$. Basta $0<h\le1$ en esas unidades. Escribimos
$$
 V_i(p,r)=\mathcal L(x_i,s_i;p,0)+\mathcal L(p,0;r,1)
                  +\mathcal L(r,1;y_i,t_i)-a_i .
$$
La parte parabólica de $V_i+a_i$ es $-Q_i$, donde
$$
 Q_i(p,r)=A_i(p-x_i)^2+(p-r)^2+B_i(r-y_i)^2,\qquad
 A_i=(-s_i)^{-1},\quad B_i=(t_i-1)^{-1}.
$$
Los coeficientes pertenecen a $[\kappa,\Lambda]\subset(0,\infty)$ y los extremos espaciales están acotados. Por [DOV, corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59) se tiene simultáneamente
$$
 |V_i(p,r)+a_i+Q_i(p,r)|\le Z(1+|p|+|r|)^{1/4}
$$
para $Z$ de todos los momentos.

Partimos el plano en cuadrados unitarios cerrados de centros enteros $(P,R)$, admitiendo solapamiento en las fronteras. Sea $d=\max(|P|,|R|)$. Si $|R|\ge |P|$ usamos en el cuadrado $B$ el competidor $(p,r')=(p,(1-\delta)r)$ con $\delta>0$ fijo tan pequeño que $\delta(1+\Lambda)\le\kappa$. Entonces
$$
 \begin{aligned}
 Q_i(p,r)-Q_i(p,r')
 &=2\delta r\big((1+B_i)r-p-B_i y_i\big)
                   -\delta^2(1+B_i)r^2\\
 &\ge \delta\kappa r^2-C\delta |r|
 \ge c d^2
 \end{aligned}
$$
para $d$ grande, ya que $|p|\le|r|+1$. La separación de ambos intervalos de salida es al menos $\delta |R|-1>1$ para $d$ grande. Si $|P|>|R|$ se toma $p'=(1-\delta)p$ y se conserva $r$, usando la misma cuenta con los extremos intercambiados.

En el primer caso sean $M_B=\sup_{i,(p,r)\in B}V_i(p,r)$ y $N_B=\sup_{i,(p,r)\in B}V_i(p,r')$. La definición en el segundo caso usa $V_i(p',r)$ para $N_B$. El evento $E_B=\{M_B>b,N_B\le b+h\}$ obliga a que algún premio del cuadrado supere a su competidor menos $h$. La mejora parabólica y el control anterior fuerzan $Z\ge c'd^{7/4}$. En particular $\mathbb P(E_B)\le C_m d^{-m}$ para cualquier $m$ fijo, uniforme en la lista y los niveles. Esta es una estimación incondicional.

Al fijar las hojas exteriores, la central conserva su ley por [la independencia de los incrementos y la composición](https://arxiv.org/pdf/1812.00309v7#page=54), refinando los intervalos exteriores en tiempos consecutivos. En (C) los niveles incluyen los términos exteriores en el cuadrado y en el competidor. La constante es uniforme en ellos y en la separación. Integrar (C) y aplicar Jensen da
$$
 \mathbb P(b<M_B\le b+h,\ N_B\le b+h)
       \le Ch\,\mathbb P(E_B)^{1/2}\le C_m h d^{-m/2}.
$$
No se fija el evento de buena aproximación parabólica al condicionar.

Si el supremo de todos los premios está en $(b,b+h]$, algún cuadrado tiene $M_B>b$ y todos sus competidores tienen premio a lo sumo $b+h$. Los cuadrados cercanos son una cantidad fija y cuestan en total $O(h)$ por N361 §6 al condicionar en los exteriores. Hay $O(d)$ cuadrados de radio entero $d\ge1$. Sumando con $m>4$ y reuniendo los grupos se obtiene (FL). Para una familia arbitraria basta elegir un subconjunto numerable denso del gráfico de puntos y niveles y pasar a listas crecientes por continuidad de la referencia. Si los niveles no están acotados inferiormente el supremo es infinito.

Bajo [N348, §9](../alternativas/potencia_campo.md), (FL) daría exponente $p\rho_p/(p+1)$ para techos simultáneos en todo compacto, con las convenciones de muestreo, precio, fase y acceso de N361. Esta vía sólo trata el supremo de premios con niveles.
