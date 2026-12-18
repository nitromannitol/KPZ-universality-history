# Semilla a tiempo finito y tasa exacta de la cola derecha

Suponemos (CU) y tomamos $\rho\in K\Subset I$, $c=v'(\rho)$, permitiendo pendientes móviles. Escribimos
$$
          A_0=A_0(\rho)=\frac{\chi(\rho)^2 v''(\rho)}{24},
      \qquad \sigma=\sigma(\rho)=(12 A_0)^{1/3}.
$$
Son continuas, positivas y localmente acotadas con sus inversas. Verificamos [E, §§11.4–11.5](../../notas/E/OSBD_limite_singular.md) usando [coeficiente](coeficiente.md) y los puentes de [F](../../notas/F/OSBD_Bernstein_apertura.md). En toda esta nota $H(T,n)$ es el premio de semilla, $-\infty$ sin acceso. El valor $H^+=0$ en ese caso sólo se usa para momentos ordinarios e interpolación.

## 1. Conectar dos extremos

Para toda duración $s$ grande y desplazamiento entero $k$ con $k/s$ en un entorno fijo suficientemente pequeño de $c$ se tiene
$$
 \mathbb P\left\{H(s,k)+\rho k-sv(\rho)\ge
                  -C_K\left(s^{1/3}+(k-cs)^2/s\right)\right\}
               \ge 1/2.
 \tag{Puente}
$$
En efecto el error de tangencia $sv(\rho)-\rho k-sg(k/s)$ está entre cero y $C_K(k-cs)^2/s$ por (CU) y dualidad. Por [F] (Pu) y (PresionFinal), a dirección exacta $k/s$ en un compacto ampliado, la media de la parte negativa de $H^+(s,k)-sg(k/s)$ es a lo sumo $C_K s^{1/3}$. Aquí (Pu) usa un parámetro auxiliar $\tilde b=(Ms)^{-1/3}$ con $M$ fijo por (PresionFinal) y margen de velocidades fijo en el compacto ampliado. Así $M\tilde b^3s=1$ sin restricción sobre $sb^3$ para el parámetro del momento que se calculará después. Se aumenta la constante por Markov y se descuenta la falta de acceso, de probabilidad exponencialmente pequeña en $s$. Es suficiente para las conexiones independientes. No se necesita una cota exponencial en el déficit en este paso.

## 2. Momento antes del límite de tiempo

En todo el régimen $b\downarrow0$, $T b^3\to\infty$, $n=cT+o(bT)$,
$$
 \boxed{\displaystyle
 \frac1{T b^3}\log\mathbb E
         e^{b[H(T,n)+\rho n-Tv(\rho)]}= A_0(\rho)+o(1).}
 \tag{FinP}
$$
La uniformidad significa que el error tiende a cero para **toda** sucesión de $\rho\in K$ y parámetros que cumplen esas relaciones. El mayorante sale de $W_T^n(\rho)$ por (UC) y (CLP). Para el minorante tomamos $0<\varepsilon<1/4$, $t=(1-2\varepsilon)T$, $X=t b^3$, $N=\lceil b^{-2}\rceil$ y $n_t=\lfloor ct\rfloor$. En la losa central de duración $t$ aplicamos (Blo) de [coeficiente §4](coeficiente.md) con $r=\rho$, $d=1$, extremo central $n_t$, bloques $I_j=[jN,(j+1)N)\cap\mathbb Z$. Sus pesos $Z_j^*$ cumplen
$$
       \sum_j\mathbb E Z_j^*\ge e^{(A_0+o(1))X}.
$$

Fijemos $\delta>0$. Para $|j|\ge\delta X$ se pasa a $r'=\rho-\lambda b\operatorname{sgn}(j)$ con $\lambda>0$ pequeño según $\delta$. Por (CU), el costo al volver a $\rho$ para $i\in I_j,x\in I_0$ es
$$
  \lambda b^2\operatorname{sgn}(j)(n_t+x-i)+bt[v(r')-v(\rho)]
           \le -\lambda |j|+C\lambda+C_K\lambda^2 X.
$$
Para conservar el coeficiente al tomar el máximo sobre $x$, prolongamos el ganador de $\max_{x\in I_0}W_t^{n_t+x}(r')$ hasta el sitio $n_t+\lfloor cs\rfloor$ en una losa independiente de duración $s=\zeta t$ con $\zeta>0$ fijo. El desplazamiento difiere de $cs$ en a lo sumo $N+1=o(s^{2/3})$. Por (Puente) y cambio de la pendiente de centrado, la pérdida del conector en el exponente es $\le C_K(b s^{1/3}+\lambda+\lambda^2 b^3 s)$ con probabilidad condicional $\ge1/2$. Así
$$
 \log\mathbb E\exp\left\{b\max_{x\in I_0}(W_t^{n_t+x}(r')-tv(r'))\right\}
 \le (t+s)\Delta_b(r')+C_K(1+b s^{1/3}+\lambda+\lambda^2 b^3s).
$$
Dividiendo por $X$, aplicando (CLP) a $r'$ y dejando luego $\zeta\downarrow0$, el límite superior de la diferencia con $A_0(\rho)$ es no positivo. Sólo hay dos posibilidades para $r'$. Tomamos $\lambda$ tan pequeño que $C_K\lambda^2\le\lambda\delta/4$. Sumando las dos series geométricas en $|j|$, los lejanos aportan a lo sumo $\exp((A_0-\lambda\delta/2)X)$ para parámetros suficientemente avanzados. Quedan $O(1+\delta X)$ bloques. En alguno de ellos
$$
                   \mathbb E Z_j^*\ge e^{(A_0-o(1))X}.
$$

Trasladamos la losa central para que el bloque de salida comience en $n-\lfloor c\varepsilon T\rfloor$. Elegimos los dos extremos del máximo del bloque según sus relojes si hay acceso. El origen y la salida se unen a la semilla y al destino prescrito con las dos losas independientes restantes, de duración $\varepsilon T$ cada una. Los errores de desplazamiento son $\le |n-cT|+C(\delta bt+N+1)$ y por ello $O(\delta bT)$ para $\delta$ fijo. Por (Puente), con probabilidad condicional al menos $1/4$ el costo en el exponente es a lo sumo
$$
        C_K\big(b(\varepsilon T)^{1/3}+\delta^2 T b^3/\varepsilon\big).
$$
Si el peso del bloque es cero basta la desigualdad trivial. Concatenando, el lado izquierdo de (FinP) es al menos $(1-2\varepsilon)A_0-C_K\delta^2/\varepsilon-o(1)$. Hacer $\delta\downarrow0$ y después $\varepsilon\downarrow0$ prueba (FinP). La pérdida logarítmica de la prueba es $O(\log(2+X))$ antes de dividir por $X$, incluso cuando $T b^3$ crece arbitrariamente despacio.

Para $|n-cT|=O(bT)$, tomando la pendiente $\rho_*=(v')^{-1}(n/T)$ en (FinP) y volviendo al centrado original por Taylor de $g$, se obtiene incluso
$$
 \frac1{T b^3}\log\mathbb E e^{b[H(T,n)+\rho n-Tv(\rho)]}
     = A_0(\rho)-\frac{(n-cT)^2}{2v''(\rho)b^2T^2}+o(1).
$$
En efecto $\rho_*-\rho=O_K(b)$ y $A_0$ es continua.

## 3. Desviaciones moderadas

Sea $x\to\infty$ con $x=o(T^{2/3})$. Escribimos $\tau=2\sigma^2/\chi$, de modo que $\tau^2=2\sigma v''(\rho)$. Si
$$
        \frac{n-cT}{\tau\sqrt x\,T^{2/3}}\longrightarrow z\in\mathbb R,
$$
entonces, permitiendo que $\rho$ varíe en $K$,
$$
 \boxed{\displaystyle
  x^{-3/2}\log\mathbb P\{H(T,n)+\rho n-Tv(\rho)
                       \ge\sigma x T^{1/3}\}
                 \ \longrightarrow\ -\frac43(1+z^2)^{3/2}.}
 \tag{MD}
$$
En particular el coeficiente es $-4/3$ en toda ventana $|n-cT|=O_K(T^{2/3})$.

Para $z=0$, sean $s=x^{3/2}$, $Z=[H(T,n)+\rho n-Tv(\rho)]/(\sigma x T^{1/3})$. Por (FinP) a $b=u\sqrt{x}/(\sigma T^{1/3})$, para cada $u>0$,
$$
        s^{-1}\log\mathbb E e^{usZ}\longrightarrow
                               \Lambda(u)=u^3/12 .
$$
Se tiene $n-cT=o(bT)$. Markov a $u=2$ da el mayorante. Inclinando por $e^{usZ}$ con $u>2$, la probabilidad de $|Z-u^2/4|>\xi$ tiende a cero exponencialmente, por Chernoff con los dos parámetros $u\pm h$ para $h>0$ suficientemente pequeño. Esta probabilidad se entiende bajo la ley inclinada, que asigna peso cero a la falta de acceso. Al volver a la ley original en la ventana $[u^2/4-\xi,u^2/4+\xi]\subset(1,\infty)$ queda exponente inferior $\Lambda(u)-u(u^2/4+\xi)$. Hacer $\xi\downarrow0$, $u\downarrow2$ concluye.

En general se usa la pendiente exacta $\rho_*=(v')^{-1}(n/T)$, con $\rho_*-\rho\to0$ en una ampliación compacta. El umbral de altura se mide ahora desde $Tg(n/T)$. Por [curvatura](curvatura.md),
$$
 Tv(\rho)-\rho n-Tg(n/T)
       =\frac{(n-cT)^2}{2T v''(\rho)}+
                o_K\big((n-cT)^2/T\big).
$$
Por continuidad de $\sigma$ y la expresión de $\tau$, el nuevo parámetro es $x_*=(1+z^2+o(1))x$ en unidades de $\sigma(\rho_*)T^{1/3}$. Aplicar el caso $z=0$ con los parámetros exactos da (MD).

Si se usa $H^+$, para estas sucesiones la falta de acceso no puede satisfacer el umbral, pues $v(\rho)-\rho c=g(c)>0$ y $n-cT=o(T)$. Condicionar al acceso tampoco cambia la tasa por la probabilidad exponencialmente pequeña del fallo.

## 4. Límite subsecuencial

Si las variables $[H^+(T,n)+\rho n-Tv(\rho)]/(\sigma T^{1/3})$ convergen en ley en una subsucesión con $|n-cT|=O(T^{2/3})$ a $Z_*$, entonces
$$
        \lim_{x\to\infty}x^{-3/2}\log\mathbb P(Z_*\ge x)=-4/3.
$$
De hecho, para cualquier sucesión de niveles crecientes a infinito, se encierra cada nivel entre dos puntos de continuidad de la ley límite a distancia menor que uno. Se elige la subsucesión diagonal con tiempos suficientemente grandes para que $x=o(T^{2/3})$ y los dos errores de las probabilidades sean menores que $e^{-x^2}$. Por (MD) este error es despreciable respecto de cada probabilidad prelimitante. La monotonía da el resultado. Se trata de una propiedad común a todos los límites, sin identificación de su ley en niveles fijos.
