# Energía de la barrera y profundidad crítica

## 1. Una transformada de Laplace

Con $U,F_b,G$ de [colas](colas.md), para $s\ge2$ definimos la energía aleatoria
$$
  E_s=\inf_f\ \frac14\int_{-s^2}^{s^2}|f'(x)|^2\,dx,\qquad
      f(0)=0,\quad U+f\le -s\quad\text{en }[-s^2,s^2].
$$
Se usan funciones absolutamente continuas y el ínfimo vacío es infinito. Para $\lambda>0$ sean
$$
 \begin{aligned}
  b_s(\lambda)&=\lambda^{-1/2}s^{-3/4},\\
  J_s(\lambda)&=-s^{-3}\log F_{b_s(\lambda)}(s),\\
  L_s(\lambda)&=-s^{-3}\log\mathbb E\exp(-\lambda s^{3/2}E_s).
 \end{aligned}
$$
Entonces, uniformemente sobre compactos de $\lambda>0$,
$$
        0\le J_s(\lambda)-L_s(\lambda)
                                \le C s^{-3/2}\sqrt{\log s}.
 \tag{CostoEnergia}
$$
Cada $L_s$ es cóncava no decreciente con $L_s(0+)=-s^{-3}\log G(s)$.

En efecto los mínimos de energía en mallas anidadas que incluyen las puntas y el cero aumentan a $E_s$ cuando la unión es densa. Los mínimos discretos son medibles pues se pueden tomar valores racionales estrictamente bajo la barrera en todos los nodos distintos de cero, comprobando en cero la condición por separado. Si los costos se mantienen acotados, los interpolantes lineales admiten límite uniforme por una subsucesión, con convergencia débil de derivadas como en [ruido §4](ruido.md). La continuidad da la admisibilidad y la semicontinuidad inferior da la igualdad y la existencia de minimizador. Si $U(0)<-s$, una función $-M|x|$ con $M$ suficientemente grande es admisible. Así $\mathbb P(E_s<\infty)=G(s)$ por continuidad de la ley GUE, lo que da el valor lateral. La concavidad se sigue de Hölder y la monotonía es inmediata.

Sea $b=b_s(\lambda)$ y $p$ la probabilidad de la condición a nivel $-s$ en toda la recta dado $U$, para la amplitud $b$. Por [colas §3](colas.md), en cada malla la media de $\sqrt 2 b B$ bajo esa condición, si $p>0$, es una función admisible a costo $\le b^2\log(1/p)$ en la malla. Al pasar al límite $p\le \exp(-E_s/b^2)$, también si $p=0$. Esto prueba la desigualdad del primer lado.

## 2. La desigualdad inversa

Para $0\le b\le A$, la función $H_b(x)=-\log F_b(x)$ es convexa en $x>0$ y
$$
                 0\le H_b(x)\le C_A(1+x^3).
$$
La convexidad sigue de [ruido §2](ruido.md) incorporando los incrementos gaussianos del browniano a las restricciones afines y agotando la recta. La cota uniforme para $x$ grande se obtiene en [ruido §5](ruido.md) usando $\theta=0$, pues el dato plano en la ventana basta, junto con una cota de amplitud para $B$ y correlación positiva con el exterior. Luego se usa monotonía. Así para $h=s^{-2}$, por comparación con la secante entre $s$ y $2s$,
$$
                 0\le H_b(s)-H_b(s-h)\le C_A.
$$
Dado $U$ con energía finita, trasladamos el browniano de varianza $2b^2$ por la función minimizante en $[-s^2,s^2]$. Bajo esa traslación la probabilidad interior a nivel $-s+h$ es al menos la de que el supremo del browniano sin trasladar sea a lo sumo $h$, que es $\ge c_A s^{-6}$ por reflexión en las dos ramas. Por Cameron–Martin y Hölder, como en [colas §3](colas.md), la probabilidad condicional interior sin trasladar es al menos
$$
           \exp\left(-C_A(1+1/\epsilon)\log s
                              -(1+\epsilon)E_s/b^2\right)
$$
para todo $\epsilon>0$. La desigualdad es puntual en $U$ y sólo se integra la cota medible. Usando Jensen y el recorte exterior del mismo §3, ahora a distancia $s^2$, obtenemos
$$
     F_b(s-h)\ge \exp\big(-C_A(1+1/\epsilon)\log s
                       -(1+\epsilon)s^3 L_s(\lambda)\big)-C_A e^{-d_A s^6}.
$$
Tomamos $\epsilon=s^{-3/2}\sqrt{\log s}$. Como $0\le L_s\le J_s\le C_A$, el término sustraído no afecta el orden del error. La cota de la secante termina (CostoEnergia). De hecho la prueba vale con la misma constante para $0<b_s(\lambda)\le A$.

## 3. La función inferior de tasa

Definamos
$$
    L(\lambda)=\liminf_{s\to\infty}L_s(\lambda)
            =\liminf_{s\to\infty}J_s(\lambda),\qquad L(0)=1/12.
$$
La función $L$ es cóncava no decreciente, por la desigualdad para el límite inferior de una suma y las propiedades de $L_s$ extendidas a cero. Por (VentanaRuido) de [ruido](ruido.md) para todo $0<\lambda<\infty$ vale
$$
       1/12<L(\lambda)<1/6,\qquad L(\lambda)\le1/12+c_*\lambda .
$$
En el extremo infinito se tiene
$$
        \frac{1}{576 c_*\lambda}
           \le \frac16-L(\lambda)\le\frac1{8\lambda}
                     \qquad(\lambda\ge1).
 \tag{LimitesEnergia}
$$
En efecto en la cota superior para la tasa tomamos $\theta=1/(24c_*\lambda)$. En la inferior usamos $(1-z)^3/6\ge1/6-z/2$ y el sumando cuadrático $\ge\lambda z^2/2$. Se sigue que $L$ es continua desde cero y estrictamente creciente, ya que si tuviera un intervalo constante sería constante hasta infinito. En particular $L'(0+)$ existe y está en $(0,c_*]$. No usamos que el límite inferior sea límite.

Para $u,q>0$ pongamos
$$
 R_q(u)=\liminf_{r\to\infty} -\frac1r
                 \log F_{q r^{-1/4}}(u r^{1/3})
               = u^3 L\left(\frac1{q^2 u^{3/2}}\right).
$$
Aquí $s=u r^{1/3}$ recorre todos los tamaños suficientemente grandes. La función es continua, estrictamente decreciente en $q$ y estrictamente creciente en $u$. Para esto último, si $v>u$, por concavidad y $L(0)>0$ se tiene $R_q(v)>(v/u)^{3/2}R_q(u)$. Luego
$$
                  R_q(D(q))=1
 \tag{RaizCritica}
$$
define un único $D(q)$, continuo y estrictamente creciente desde $6^{1/3}$ hasta $12^{1/3}$. Además por (LimitesEnergia) y el desarrollo a derecha en cero,
$$
 \begin{aligned}
           D(q)-6^{1/3}&\asymp q^2 &&(q\downarrow0),\\
    12^{1/3}-D(q)&\sim\frac{4 L'(0+)}{12^{1/6}}\,q^{-2}
                                                  &&(q\to\infty).
 \end{aligned}
$$
En efecto $1=D^3/12+L'(0+)D^{3/2}q^{-2}+o(q^{-2})$ en el segundo extremo.

## 4. Identificación simultánea de los mínimos

En el acoplamiento de [iterado](iterado.md), casi seguramente para **todo** $q>0$ a la vez,
$$
       \limsup_{t\to\infty}
       \frac{-X_{q(\log\log t)^{-1/4}}(t)}{(\log\log t)^{1/3}}
                         =D(q).
 \tag{Profundidad}
$$
Con esto se identifica el valor determinista de (IteradoVariable) en el caso crítico mediante (RaizCritica).

Para demostrarlo fijemos $0<a<b$ y usemos $q\in[a,b]$. Dado $u>D(b)$, elijamos $D(b)<u'<u$. En la banda $[e^n,e^{n+1}]$, congelamos $r=\log n$. Por (CostoEnergia) y la monotonía de $L_s$, para $s=u'r^{1/3}$ se tiene uniformemente
$$
    -r^{-1}\log F_{q r^{-1/4}}(s)
       \ge -r^{-1}\log F_{b r^{-1/4}}(s)-o(1)
       \ge 1+\epsilon
$$
para $n$ suficientemente grande, con algún $\epsilon>0$ pues $R_b(u')>1$. Usamos las mallas de tiempo de [iterado §2](iterado.md) y una malla de $O_{a,b}(1+r)$ puntos en $[a,b]$ con paso $\le r^{-1}$. El costo en los nodos es sumable. Casi seguramente para todo $n$ grande, por (ModuloLog) y (RecorteLog) con radio $C_{a,b}r^{1/3}$, el error en $X$ entre tiempos de la malla y tiempos intermedios, y al restituir el parámetro, es a lo sumo
$$
        C_{a,b}\left(r^{-1/3}+r^{2/3} r^{-5/4}\right).
$$
Aquí usamos $0\le\log\log t-r\le1/n$ y la constante Lipschitz en amplitud de [tiempo logarítmico](logaritmo.md). Se obtiene la cota simultánea por arriba con $u$.

Para $0<u<D(a)$ tomemos $u<u'<D(a)$. Como $R_a(u')<1$ existen $\epsilon>0$ y $r_k\ge k$ crecientes tales que
$$
     F_{q r_k^{-1/4}}(u'r_k^{1/3})
                         \ge e^{-(1-\epsilon)r_k}
                     \qquad(q\in[a,b]).
$$
En efecto se escoge la lista con $2\epsilon$ en vez de $\epsilon$ para $q=a$ y se usa la misma comparación uniforme de costos para todos los $q$ mayores. Para cada valor de la malla de parámetros ahora de paso $r_k^{-1}$ o menor, con $O_{a,b}(1+r_k)$ puntos, usamos el índice congelado en todos los tiempos $e^n$ con $n$ entero entre $e^{r_k}$ y $2e^{r_k}$. El número esperado de descensos al umbral indicado es $\ge c e^{\epsilon r_k}$. Por el cálculo de varianza de (Visitas), la probabilidad de que no haya ninguno es $\le C r_k e^{-\epsilon r_k}$ para cada valor de la malla. La unión es sumable en $k$. Al usar la amplitud exacta a cada tiempo y quitar la malla, el cambio de amplitud es $O_{a,b}(r_k^{-5/4})$, pues $\log n=r_k+O(1)$. Por (RecorteLog), que vale eventualmente sobre todas las bandas enteras con el radio del párrafo anterior, el cambio en la lectura es $o(r_k^{1/3})$. Por tanto se alcanza la profundidad $u$ para todos los $q$ y cada bloque suficientemente tardío, pudiendo variar el tiempo del descenso con $q$.

Con extremos y umbrales racionales obtenemos simultáneamente para cada $q\in[a,b]$ una profundidad en $[D(a),D(b)]$. Se concluye por continuidad. La misma prueba vale al tender $t$ a cero con $\log\log(1/t)$, usando las bandas de tiempos pequeños.
