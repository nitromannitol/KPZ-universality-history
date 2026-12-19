# 046 · Actualización simétrica de dos alturas y movilidad de discrepancias

14 de diciembre de 2026, versión 1 con precisión editorial del 15 de diciembre de 2026. BD bilateral lateral de tasa uno en la recta. Se usan 001 v2 §§1,4, 007 v2 §§1–3, 010 v2 §2, 022 v1 §1 y 038 v1 §1. La primera parte entrelaza exactamente la regla clásica con una regla de pares. La segunda cuantifica la cantidad de movimiento de dos equilibrios aun si la velocidad secante se anula. Se incluyen las fórmulas de covarianza necesarias para precisar lo que sigue faltando en la dirección vertical.

## 1. Dos factores de la transformación del origen

Para alturas $h$ pongamos
$$
  (L h)_i=\max(h_i,h_{i-1}-1),\qquad
  (R h)_i=\max(h_i,h_{i+1}-1) .
$$
Aquí $R$ sólo en la aplicación a perfiles denota este operador. Se tiene $\mathcal B h=1+R L h=1+L R h$ con la notación de (219). Denotemos por $V_i$ la aplicación que reemplaza únicamente las coordenadas $i,i+1$ mediante
$$
       (x,y)\longmapsto(\max(x+1,y),\ \max(x,y)).
$$
Si $U_i$ es la actualización original en $i$, entonces
$$
             L U_i=V_i L,\qquad V_i^*=V_i,\qquad
             R V_i=U_i^* R .
 \tag{273}
$$
El adjunto es el traspuesto para el máximo de sumas de 002. En la primera igualdad, la nueva coordenada $i$ vale $\max(h_{i-1},h_i+1,h_{i+1})$ en ambos miembros y la $i+1$ vale $\max(h_{i+1},h_i,h_{i-1}-1)$. Las restantes no cambian. El cuadro de $V_i$ tiene diagonal $1,0$ y dos entradas cero fuera de la diagonal, luego es simétrico. Como $L^*=R$ se obtiene la tercera igualdad. Una conexión ausente tiene valor $-\infty$ en estas identidades y en cada composición. Al prolongar el intervalo pueden hacerse accesibles sitios antes inaccesibles. La composición en la recta se obtiene por los conos finitos de dependencia. Para $V$ el alcance a un lado sólo crece en la marca de la arista exterior siguiente, también a tasa uno.

En particular bajo las mismas marcas y desde el plano el primer componente de $V_i$ justo después del anillo coincide con la **altura clásica recién actualizada** en $i$. En cualquier lectura $g=Lh$ se tiene
$$
   g_i-h_i=(\eta_i-1)^+,\qquad
   m_i=g_{i-1}-g_i=\min(\eta_i,1)+(\eta_{i-1}-1)^+ .
 \tag{274}
$$
En equilibrio o desde recta de pendiente en un compacto interior, la diferencia entre alturas tiene cola exponencial uniforme por 010 §2 y 007. El núcleo de $V$ tiene la misma ley que su traspuesto para cada duración fija, por inversión del orden de las marcas y (273). La relación entre núcleos, para el original $H$ y el de pares $P$ a igual duración, es
$$
      \max\{H(x,y),H(x,y-1)-1\}
          =\max\{P(x,y),P(x+1,y)-1\}.
 \tag{275}
$$
Se aplica la primera identidad de (273) a una semilla en $x$. No se identifican los núcleos término a término.

## 2. Regla de transferencia desde un único gradiente

El reloj de $i-1$ es el de la pareja que contiene el gradiente $m_i$. Escribamos
$$
        a(z)=\max(1,-z),\qquad b(z)=z^+,\qquad
        d(z)=z+a(z)-b(z).
$$
Para $z$ entero, $d(z)=\mathbf1_{\{z\ge0\}}$. Por (273) los dos aumentos de altura son $a(m_i),b(m_i)$ en ese orden. En gradientes la marca sustituye
$$
 (m_{i-1},m_i,m_{i+1})
    \ \longmapsto\
     (m_{i-1}-a(m_i),\ d(m_i),\ m_{i+1}+b(m_i)).
 \tag{276}
$$
Cada salida es no decreciente en cada entrada, la suma se conserva y las dos transferencias sólo dependen de $m_i$.

Fijemos $r<s$ en un compacto interior y tomemos los equilibrios ordenados de 007 en los mismos relojes, con ley ordinaria. Los gradientes transformados $m^r,m^s$ por (274) son ordenados, estacionarios en espacio y tiempo e íntegros, con medias $r,s$. Sean $z_i=m_i^s-m_i^r$ y
$$
 \begin{aligned}
    l_i&=a(m_i^r)-a(m_i^s),\qquad
    p_i=b(m_i^s)-b(m_i^r),\\
    e_i&=d(m_i^s)-d(m_i^r),\qquad
                     z_i=l_i+e_i+p_i .
 \end{aligned}
$$
En el anillo de $m_i$ van $l_i$ unidades a la izquierda, $p_i$ a la derecha y $e_i\in\{0,1\}$ permanecen en $i$. El movimiento se realiza por orden dentro de la clase. Si $K_i=g_i^r-g_i^s$ con anclas mantenidas en el tiempo, las etiquetas del sitio $i$ son los enteros en $(K_{i-1},K_i]$. Al sonar su reloj aumenta $K_{i-1}$ en $l_i$ y disminuye $K_i$ en $p_i$, lo que da precisamente esa regla. Las fronteras en los extremos de la recta divergen con pendiente $s-r$ en todo intervalo de tiempo acotado por la ley espacial de 007, (274) y los momentos de las corrientes de 022 §1, aplicando suma de probabilidades al máximo de cada corriente en ese tiempo. Para esto basta comparar los aumentos de $g_i$ con los de $h_i,h_{i-1}$.

Con $\delta=s-r$ y $u=(v(s)-v(r))/\delta$, se tiene
$$
 \mathbb E(p_0-l_0)=\delta u,\qquad
         \frac{\delta}{4}\le\mathbb E(p_0+l_0)\le\delta .
 \tag{277}
$$
En efecto $\mathbb E[a(m_0^r)+b(m_0^r)]=v(r)$, pues es la tasa media de aumento de una altura transformada por traslación y por estacionariedad de la corrección en (274). Restar las tasas da la primera igualdad. En cuanto a la segunda, el anillo propio hace que $e_i$ se anule, ya que ambos valores nuevos pertenecen a $\{0,1\}$. Un anillo vecino sólo puede incrementar $e_i$ si había alguna unidad móvil en $i$ o entra al menos una unidad desde el vecino. En efecto si $e_i=1$ no puede aumentar y, si $e_i=l_i=p_i=0$, los gradientes son iguales antes de la marca. El incremento es a lo sumo uno. Así, por compensación a tasa uno y estacionariedad,
$$
              \mathbb E e_i\le
       \mathbb E[2(l_i+p_i)+p_{i-1}+l_{i+1}]
                         =3\mathbb E(l_i+p_i).
$$
Esto da (277). Además
$$
   \mathbb E p_0
      =\mathbb E_{\nu^s}(\eta_0-1)^+
                   -\mathbb E_{\nu^r}(\eta_0-1)^+ .
 \tag{278}
$$
En efecto la corrección $g_i-h_i$ se anula en una marca de $i$ y aumenta en $b(m_i)$ en una de $i-1$. Es estacionaria e integrable. En particular entre pendientes $-h,h$ se tiene $\mathbb E p_0=\mathbb E l_0\ge h/4$ por simetría de $v$. Si $c_*=0$, por convexidad para todo par de pendientes suficientemente cercanas a cero se tiene $|u|\le1/8$ y quedan ambas medias $\ge\delta/16$. Se miden tasas sin condicionar en que haya una discrepancia.

## 3. Trayectorias y muestreo de una unidad

En el muestreo que pondera la ley inicial por $z_0/\delta$ y elige uniformemente una unidad de las $z_0$ de cero, denotemos por $N_t$ el número de sus pasos hasta $t$. Con relojes independientes del muestreo inicial,
$$
       \mathbb E_{\rm unidad} N_t=\frac{t}{\delta}
                     \mathbb E(l_0+p_0),\qquad
       \mathbb P_{\rm unidad}(N_t<c t)\le C e^{-c' t}
 \tag{279}
$$
para constantes absolutas positivas. Para la media se asigna cada paso a la posición de la unidad al inicio. Por traslación y Tonelli la media por sitio es igual a la obtenida contando en el sitio de partida de cada paso, que es $t\mathbb E(l_0+p_0)$ por compensación. Del mismo modo el desplazamiento medio con signo es $ut$.

Para la probabilidad puede fijarse **cualquier** etiqueta a tiempo cero antes de mirar el futuro. Dado su sitio al comienzo de una unidad de tiempo, pedimos al menos dos marcas de su reloj y ninguna de los dos vecinos durante esa unidad. La probabilidad condicional es la constante $\gamma=e^{-2}(1-2/e)>0$. Si no salta en la primera, los dos valores en el sitio quedan en $\{0,1\}$ y en la segunda no queda ninguna unidad, por (276). Los indicadores de los éxitos en unidades consecutivas son independientes con esa probabilidad por condicionamiento sucesivo. Para la suma sobre $\lfloor t\rfloor$ unidades basta la cota exponencial binomial, tomando $c=\gamma/4$ y ajustando $C$ en tiempos pequeños. Una sola trayectoria no explota, por la cota $2^k t^k/k!$ para una lista de $k$ saltos obtenida enumerando sus signos y las marcas necesarias.

El resultado (279) no acota por debajo el desplazamiento en módulo de la unidad ni las diferencias de velocidades. Los retornos y la dependencia del sentido del siguiente paso siguen siendo posibles.

## 4. Una identidad de covarianza y el ensayo finito

Tomemos un solo equilibrio a pendiente $r$ bajo la ley ordinaria. Escribamos $F_i=a(m_i)+b(m_i)$, $w_i=b(m_i)-a(m_i)=m_i-d(m_i)$, $C(k)=\operatorname{Cov}(m_0,w_k)$ y $Y_n=g_0-g_n-r n$. Para $n\ge1$ se tiene
$$
 \begin{aligned}
 C(n)+C(-n)
   &=2 C(0)-2D_n-
          \mathbb E[Y_n(F_0+F_1-F_n-F_{n+1})],\\
 D_n&=\mathbb E[a(m_0)^2+b(m_0)^2-
                       \mathbf1_{\{n=1\}}a(m_0)b(m_0)] .
 \end{aligned}
 \tag{280}
$$
En efecto, la deriva de $g_i$ es $f_i=a(m_{i+1})+b(m_i)$ y la suma de cuadrados de saltos de $Y_n$ por unidad de tiempo tiene media $2D_n$. Sólo a distancia uno hay un reloj que afecta a ambos extremos. Aplicando estacionariedad a $Y_n^2$ resulta $\mathbb E Y_n(f_0-f_n)=-D_n$. La compensación es integrable por los momentos locales. Se sustituye $2f_i=F_i+F_{i+1}+w_i-w_{i+1}$. Al expandir $Y_n$ en gradientes, los términos de $w$ sumados telescopan y dan $C(n)+C(-n)-2C(0)$.

En la regla original a pendiente cero se tiene además, para todo $n\ne0$, con $f_i^{\rm orig}=\max(1,\eta_i,-\eta_{i+1})$,
$$
          \mathbb E[(h_0-h_n) f_0^{\rm orig}]
                          =-\tfrac12\mathbb E[(f_0^{\rm orig})^2].
 \tag{281}
$$
En este caso los relojes en los dos extremos son distintos incluso para vecinos. La reflexión alrededor de $n/2$ preserva la ley de diferencias de alturas por unicidad de 007 a pendiente cero y da los dos términos iguales en la ecuación de segundo momento. Esto no implica la misma reflexión para $g=Lh$.

Como exploración separada, codigo/covarianza.py usa un anillo de 256 columnas desde el plano, 1536 réplicas independientes, semilla 21893514 en el generador predeterminado de NumPy 2.0.2. En cada lapso se simula por réplica el número total de marcas de Poisson y, dado ese número, sus columnas uniformes en orden temporal. A edad 625, en las distancias uno y dos, las estimaciones de $\mathbb E[\eta_0\eta_k]$ por promedio espacial y de réplicas son $-3.269\pm0.023$ y $-0.445\pm0.017$. Para $\mathbb E[m_0m_k]$ son $-0.305\pm0.007$ y $-0.384\pm0.007$. Las medias de gradiente son cero por traslación y periodicidad. Los márgenes son un error estándar muestral entre réplicas completas redondeado, sin interpretación de cota rigurosa. El borde periódico impone suma espacial cero.

La no positividad de las covarianzas de gradientes a todas las distancias positivas en equilibrio de la recta bastaría para varianza de bloques $O(n)$ por expansión del cuadrado, tanto si se probase para $m$ como para $\eta$, por (274) y las segundas normas de las correcciones en los extremos. Ni (280), que involucra también la actividad y el bit $d$, ni (281), ni el ensayo de anillo prueban esa propiedad.
