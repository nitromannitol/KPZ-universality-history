# 053 · Relojes anteriores bajo una selección por déficit

14 de diciembre de 2026, versión 1. BD bilateral lateral a tasa uno en la recta. Usamos 001 v2 §§1,4, 002 v2 §§1–4, 004 v1 §§2–4, 007 v2 §§2–3, 009 v2, 010 v2 §2, 030 v1 §1, 031 v1 §2, 032 v1 §§1–3 y 035 v1 §1. Adaptamos avances/objetivo_2/forma/testigos.md §§1–4 y bandas.md §§1–3 de densidad fija, copia del 14 de diciembre. El peso es polinómico. Trabajamos con una cota de tangencia en una sola pendiente $r$ y permitimos variar la pendiente efectiva del equilibrio en función del horizonte.

## 1. Medida de las pruebas

El campo de gradientes tiene la ley minimizante estacionaria de pendiente $q$ en un compacto interior $K$, con los mismos relojes en toda la construcción. Las alturas se anclan antes de las operaciones que se comparan. A un corte determinista $u$ asociamos, para cada sitio $i$, un suceso $J_i$ y en él una lista de precios $b_{i,k}$, determinados por los relojes posteriores a $u$. Se pide soporte finito no vacío, precio $-\infty$ fuera y $b_{i,i}\ge0$. Toda elección es medible conjuntamente en los parámetros. Definimos sobre un intervalo finito de tiempos
$$
 \begin{aligned}
     \Lambda(X)&=\int \mathbb E\sum_i\mathbf1_{J_i}X_i(u)\,du,
       &D_i&=\max_k(h_k(u)+b_{i,k})-h_i(u),\\
     w(z)&=(1+z)^b,
       &A&=\sup_{z\ge0}\frac{\Lambda(D_i\le z)}{w(z)} .
 \end{aligned}
$$
Aquí $b\ge1$ es fijo y suponemos $\Lambda(1)<\infty$. En las expresiones con eventos se integra su indicador. En particular el suceso $D_i\le z$ se evalúa en el sitio y tiempo de cada prueba.

Sea $E$ un suceso al que, dados los relojes posteriores a $u$ y toda la información hasta $u-L$ con $L\ge1$, se le asigna probabilidad condicional a lo sumo $\delta$ en $J_i$. Puede usar auxiliares independientes. Para cualquier sitio $k$ elegido por el futuro posterior a $u$, antigüedad determinista $\ell\ge0$ y $x,z\ge0$ se tienen
$$
 \begin{aligned}
  \Lambda(D_i\le z,E)&\le C A w(z)(1+L)^{b+1}\sqrt\delta,\\
  \Lambda(D_i\le z,|\eta_k(u-\ell)|>x)
                 &\le C A w(z)(1+\ell)^{b+1}e^{-d x}.
 \end{aligned}
 \tag{317}
$$
Las constantes de §1 y §2 dependen de $K,b$.

## 2. Retroceso y cierre

Pongamos $\Phi(y)=(1+y)^{b+3}$ y
$$
              A_*=\sup_{z\ge0,k}
       \frac{\Lambda(\mathbf1_{\{D_i\le z\}}\Phi(|\eta_k(u)|))}{w(z)} .
$$
El supremo sobre sitios admite las elecciones de §1. Se tiene $A\le A_*<\infty$ por independencia entre entrada y futuro, y los momentos de (24) extendidos a $K$ por 010 §2 y (39).

Separamos las listas que llegan a $i$ en duración $L$ por su longitud máxima. Tomamos la clase hasta $a_0=\lceil16 L\rceil$ y las de máximo en $(a/2,a]$, $a=2^j a_0$, $j\ge1$. En la clase de cota $a$, el aumento de $h_i$ es a lo sumo $a(1+Y)$ para
$$
              Y=\max_{|l-i|\le a+1}|\eta_l(u-L)| ,
$$
pues los orígenes están en ese radio y el premio es a lo sumo $a$. Todas las alturas son no decrecientes en tiempo. Por tanto $D_i\le z$ exige que el mismo déficit con las mismas listas, usando las alturas a tiempo $u-L$, sea $\le z+a(1+Y)$. Ésta ya es una prueba de la información condicionante. Para $E$ y la clase juntos la probabilidad condicional es $\le\sqrt\delta$ en la primera clase y $\le C\sqrt\delta e^{-d a}$ en las demás, por la cota factorial de listas de 001 y el mínimo con $\delta$.

Al integrar la condición sobre el perfil anterior podemos reemplazar su ley por la de $u$, independiente de las mismas listas futuras. Para $Y\le1$ pagamos $A w(z+2a)$. En $2^{m-1}<Y\le2^m$, $m\ge1$, se paga a lo sumo
$$
     (2a+3) A_* w(z+a(1+2^m))/\Phi(2^{m-1}) .
$$
Al dividir por $w(z)$ y sumar se obtiene $C A_*(1+a)^{b+1}$. Después de multiplicar por la probabilidad condicional correspondiente y sumar en $a$ queda la primera línea de (317) con $A_*$.

Para la segunda línea usamos los ensayos concretos de (23)–(25) antes de agruparlos en celdas. Para $x$ grande la excedencia de $|\eta_k|$ está cubierta, salvo suceso nulo, por un ensayo de duración $C n$ y probabilidad $\le C e^{-d n}$, y ensayos de duración $s_{j+1}=n C_0^{(3/2)^{j+1}}$ y probabilidad $\le C\exp(-d n C_0^{(3/2)^j/3})$, $j\ge0$, con $C_0>1$ fijo y $n$ comparable a $x$. Se toman los dos signos. Para ver la cobertura en el equilibrio mismo, en el tiempo de prueba se arranca en los horizontes $s_j$ desde la recta de pendiente $q$ sobre los mismos relojes. Por (39) estas pendientes de salida convergen en primera media a las de equilibrio, pues la entrada estacionaria en cada inicio es independiente de esas marcas. En una subsucesión se tiene convergencia casi segura. Por el orden de 001 y las pendientes auxiliares de 004, si no falla ninguna comparación consecutiva, cada gradiente de esa sucesión está por debajo del gradiente del primer ensayo de horizonte $s_0$ con precio mayor. Para la cota inferior se refleja. Se escoge $n$ de manera que el control de $s_0$ quede por debajo de $x$. La extensión de las pendientes auxiliares a $K$ es la de 010 §2. Esta cobertura a sitio y tiempo fijos se aplica a la elección medible en el futuro por independencia, numerabilidad y Tonelli.

Todas estas excepciones son de relojes, por lo que se aplica la primera cota con $A_*$ y con las duraciones aumentadas en $\ell$. La suma conserva $C(1+\ell)^{b+1}e^{-d'x}$ pues los costes de duración son polinomios fijos. Así resulta la segunda cota con $A_*$. Tomamos ahora $\ell=0$ e integramos contra $\Phi'(x)$ desde $x_0$ grande para que el coeficiente de $A_*$ sea $\le1/2$. Hasta $x_0$ basta $A\Phi(x_0)$. Tomando supremos se obtiene $A_*\le2A\Phi(x_0)$ y quedan ambas cotas de (317).

## 3. Oscilaciones de entrada

En adelante suponemos (168) en un compacto ampliado $K'$ con margen alrededor de $K$. Se tienen entonces (184)–(185) con un margen intermedio. No se pide aún ninguna cota superior de curvatura. Para $s\ge2$, $1\le n\le C_1 s$, $k$ elegido por el futuro y $\epsilon>0$, $m>0$ fijos, se tiene
$$
 \begin{aligned}
    S&=h_k(u-\ell)-h_{k+n}(u-\ell)-qn,\\
    \Lambda(D_i\le z,|S|>s^\epsilon\sqrt n)
             &\le C_{\epsilon,m,C_1} A w(z)(1+\ell)^{b+1}s^{-m}.
 \end{aligned}
 \tag{318}
$$
También vale hacia la izquierda, centrando con el desplazamiento con signo. Damos el detalle del paso a pruebas de relojes.

Sean $\Delta=s^{-2}$, $t_0=s^{100}$ y $t_j=t_0^{(3/2)^j}$. Para el signo superior elegimos las rectas de precios $q+\Delta/(j+1)$ en los horizontes $t_j$ anteriores al corte observado. Afirmamos que salvo excepciones de relojes de duraciones $t_{j+1}$ y probabilidades $\le C\exp(-d t_j^{1/4})$, la diferencia de alturas en $k,k+n$ desde la recta más antigua de dos consecutivas es a lo sumo la de la más reciente. Usamos la prueba de (23) con destinos separados por $n$. Para precios $p>p'$ separados en $a=\Delta/((j+1)(j+2))$, (184) en el punto medio da
$$
       v(p)+v(p')-2v((p+p')/2)\ge c_1 a^4 .
$$
En (23) el desplazamiento sobre la última losa de la ruta de precio alto a $k+n$ excede al de la ruta de precio bajo a $k$ en al menos $c_2 t_j a^4$, con fallo $\le C(1+t_{j+1})^C\exp(-d t_j^{1/2}a^8)$. En efecto basta restar los dos controles a precio medio de los pisos a precios propios, usando la cota uniforme superior del paso de pendiente para la ganancia en desplazamiento. Se tiene $c_2 t_j a^4>n$ y $t_j^{1/2}a^8\ge t_j^{1/4}$ uniformemente para $s$ grande, por las potencias elegidas. Las rutas invierten el orden y el intercambio da la comparación de diferencias. La versión inferior usa $q-\Delta/(j+1)$ y el mismo argumento con el papel del horizonte más largo invertido. En ese caso se descuentan del piso largo las cotas superiores de prefijo para el precio alto. Todas las pruebas son de relojes.

Por (39) y el orden de las rectas a pendiente $q$, usando como en §2 una subsucesión casi segura, los dos precios iniciales $q\pm\Delta$ de horizonte $t_0$ encierran la diferencia de equilibrio salvo esas excepciones. Para acotar la probabilidad ordinaria de la prueba de exceso de las propias rectas iniciales, las comparamos por fuera con los equilibrios de precios $q\pm2\Delta$. En cada signo hacemos arrancar la recta inicial de precio $q\pm\Delta$ a $t_0$ y las rectas de precios $q\pm(2\Delta-\Delta/(j+1))$ a $t_j$. Cada comparación consecutiva vale en el sentido que da un límite exterior, con las mismas excepciones. Las diferencias desde estas últimas rectas convergen en primera media a las de los equilibrios exteriores. En efecto por el orden y la conservación de la media, cambiar la pendiente de una recta en $a'$ cuesta $n|a'|$ en primera media para la diferencia del bloque a cualquier horizonte. Basta aplicar después (39) a la pendiente exterior fija. Se concluye que la probabilidad ordinaria de sobrepasar la cota del signo correspondiente en la recta inicial es $\le C_m s^{-m}$ para cada $m$, por (168) en orden suficientemente alto y $2\Delta n=o(1)$.

Se ha acotado así la probabilidad de una prueba que sólo usa relojes en duración $t_0$. Se aplica (317) con duración $t_0+\ell$, aumentando antes el orden de la probabilidad ordinaria. Para las demás excepciones se usa (317) con $t_{j+1}+\ell$ y se suma. Esto prueba (318), incluyendo el rango acotado de $s$ por $A w(z)$.

## 4. Un tubo y un ahorro de potencia

Fijemos $r$ en $K$, $c\in\partial v(r)$, con (176) para parámetros fijos $0<\alpha\le1$, $M,d_0$. Escribimos
$$
   \theta=1/(2+\alpha),\qquad
   \tau=(1/2-\theta)/20,\quad
   R_s=s^{1-8\tau},\qquad E_s=s^{1/2-2\tau}.
$$
Consideremos $s$ grande con $s|q-r|\le1$. Para un destino $y$ elegido por el futuro posterior a $u$ y la losa de longitud $s$ con final $u-\ell$, llamamos fallo a que algún óptimo de equilibrio hacia $y$ no satisfaga
$$
 \begin{aligned}
      |i(u-\ell-v)-y+cv|&\le R_s\quad (0\le v\le s),\\
      |Z_q(\pi)|&\le E_s,\qquad
              Z_q(\pi)=H(\pi)+q\,\Delta i-s v(q) .
 \end{aligned}
 \tag{319}
$$
La primera condición incluye ambos lados de cada marca. La medida del fallo con $D_i\le z$ es
$$
                 \le C_m A w(z)(1+\ell)^{b+1}s^{-m}
                           \qquad(m>0).
 \tag{320}
$$
El premio de las rutas en (319) excluye la altura de entrada.

Para verlo, primero hacemos pruebas sólo de relojes. Por (175)–(177) y (203) a precio $r$, con $h_s=(\log^3(2+s)/s)^\theta$, en la losa de duración $s$ se tiene
$$
  W_s(q;y)-s v(q)\ge -s^{\theta+\tau},\qquad
  Z_q(\pi)+a h_s D(\pi)\le s^{\theta+\tau}
 \tag{321}
$$
para toda ruta de duración completa con ese destino, donde $D$ es el máximo transversal del primer renglón de (319) y $a>0$ fijo. El fallo ordinario es $\le C_m s^{-m}$ para cada $m$. En efecto (203) aplica por (176) y la observación de 035 §1. Los logaritmos de la escala de altura se absorben en $s^\tau$, y cambiar $r$ por $q$ cuesta a lo sumo una constante si el radio retrospectivo está dentro de $4s$, lo cual también se exige con error exponencial. En particular todos los ganadores de recta están dentro de $R_s$ pues $h_s R_s\gg s^{1/2+\tau}$.

Aplicamos (317) a esos fallos y (318) con $\epsilon=\tau$ a las diferencias de entrada desde $y-\lfloor cs\rfloor$, en radio $6s$ alrededor de esa referencia. Se permite la unión de $O(s)$ pruebas aumentando $m$, y la antigüedad de la entrada es $\ell+s$. Fuera de las excepciones el coste de entrada centrado es $O(s^{1/2+\tau})$ en todo el cono y $O(s^{1/2-3\tau})$ dentro de $R_s$ salvo el redondeo de la referencia, absorbido en esta última cota. Usar un ganador de recta como competidor y (321) excluye $D>R_s$ también para el equilibrio. Comparando ahora sólo dentro de ese radio resulta $|Z_q|\le E_s$ para todos sus óptimos, con margen pues $\theta+\tau<1/2-3\tau$. Esto prueba (320).

## 5. Tiempo pasado en una región delgada

Para una región determinista medible con a lo sumo $s^\tau$ sitios por instante y una lista determinista de a lo sumo $s^2$ destinos finales, la probabilidad **ordinaria** de que haya una ruta de duración $s$ con origen libre, destino en la lista, $Z_q\ge-E_s$ y tiempo de ocupación de la región al menos $s/2$, satisface
$$
                         \mathbb P(\text{existe tal ruta})\le C_m s^{-m}
                                    \qquad(m>0).
 \tag{322}
$$
Fijada una ruta testigo por sus marcas antes de usar auxiliares, añadimos en la región relojes independientes de tasa $s^{-1/2-\tau}$. En la posición ocupada se pueden cobrar todas las nuevas marcas, con media condicional al menos $s^{1/2-\tau}/2$ y sin alterar ningún desplazamiento, incluso con retornos. Salvo probabilidad exponencial en esa media, la ganancia supera $3E_s$. El segundo momento de la densidad del ambiente aumentado es a lo sumo $\exp(s^{-\tau})$ por el volumen. En ese ambiente excederíamos el umbral superior de (321) en algún destino. Cauchy con la densidad, la unión sobre la lista y la cota de fallo ordinario de (321) prueban (322). La selección medible se puede hacer por enumeración de las listas finitas en los conos, admitiendo omitir permanencias. En (319)–(322) las constantes son uniformes dados los parámetros enunciados, sin asumir (176) en $q$ distinto de $r$.
