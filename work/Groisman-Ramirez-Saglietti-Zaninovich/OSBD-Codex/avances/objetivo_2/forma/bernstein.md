# Cola de Bernstein para el equilibrio en las escalas variables

**Sin (CU).** Se puede obtener la cota de [F, §5](../../../notas/F/OSBD_Bernstein_apertura.md) a potencia tres después de (Duplicacion), (PuentesLibres) y (Multiescala), antes de conocer el orden cúbico de la presión. En todo compacto de pendientes interiores la ley ordinaria satisface para $n\ge1$, $x\ge0$,
$$
 \begin{aligned}
    \mathbb P\{|S_n-nr|>x\}&\le C\exp\{-d\min(x^2/n,x)\},\\
    \log\mathbb E e^{u(S_n-nr)}&\le C n u^2\qquad(|u|\le d').
 \end{aligned}
 \tag{BernsteinLibre}
$$
Adaptamos la comparación de horizontes de [F]. Usaremos el costo del desvío en la trayectoria completa, aun para el control en un corte de la losa final.

## 1. Desvío y precio de los óptimos con entrada afín

Para $0<a\le a_0$ pequeño, abreviamos $w=w_a(r)$ y $N=s a^2 w$. Sea $z$ con $|z-r|\le a$. Dadas constantes $L\ge1$ y $\varepsilon>0$ fijas y duración $s\le T\le Ls$, para cualquier fila final $i$ fija y entrada afín de pendiente $z$ a tiempo $-T$, se cumple salvo probabilidad $\le C_{L,\varepsilon}\exp(-d_{L,\varepsilon}N)$
$$
      |W_T^i(z)-Tv(z)|\le\varepsilon s a w,\qquad
      \sup_{0\le u\le T}|i(-u)-i+u v'(z)|\le\varepsilon s w
 \tag{RectaLibre}
$$
para todos los óptimos, con llegada a $i$ en tiempo cero. Aquí $W_T^i(z)$ incluye el premio $z$ por avance.

**El piso del precio.** Escribamos $D_t=(t v(z)-W_t^0(z))^+$. Por (PuentesLibres) con avance más próximo a $t v'(z)$, $\mathbb E D_t\le C B_t(z)$, pagando $O(t)$ en falta de acceso de probabilidad exponencial para tiempos grandes, ya que $W_t^0(z)\ge0$. Se tiene
$$
                     \mathbb E e^{d_1 D_t/B_t(z)}\le2
                            \qquad(t\ge1)
$$
con $d_1>0$ uniforme. En efecto la división en $m$ partes iguales da $D_t\le\sum_{i=1}^m D_{t/m}^{(i)}$ con copias independientes por exploración desde el ganador de cada tramo. Se elige $m$ fijo con $B_t/B_{t/m}\ge2$ para $t\ge m$ por (Reloj). Si la cota vale a $t/m$, la esperanza al doble del exponente deseado es $\le2^m$. Se separa en $D_t/B_t\le A$ y su complemento, acotando la esperanza al exponente deseado por $e^{d_1 A}+2^{m/2}\sqrt{C/A}$ por Cauchy–Schwarz. Se toma $A$ grande y luego $d_1$ pequeño que sirva también para $1\le t\le m$. La inducción concluye.

**Elección del paso auxiliar.** Fijemos $M$ grande, $b=M/a$, $t'=t_z(b)$. Por (RadiosRelativos) y comparación de centros,
$$
      d M^{-\beta}w\le w_{a/M}(z)\le C M^{-\alpha}w,\qquad
     d N M^{-2-\beta}\le T/t'\le C L N M^{-2-\alpha}.
$$
Basta trabajar a $N$ suficientemente grande tras fijar las constantes, de modo que $T/t'\ge2$. Por (Multiescala) a pendiente $z$, salvo probabilidad $\le C e^{-d T/t'}$ todo camino a $i$ de duración $T$ cumple
$$
          \frac{Z_z}{b}+k\frac{\operatorname{osc}(i(u)-u v'(z))}{b^2}
                       \le C_0 T/t'.
$$
Para el déficit de $W_T^i(z)$ dividimos en $\lfloor T/t'\rfloor$ pasos y usamos la cota exponencial anterior y $B_{T/\lfloor T/t'\rfloor}(z)\le C b$. Por Chernoff, salvo esa misma clase de excepción,
$$
                      W_T^i(z)-Tv(z)\ge -C b T/t' .
$$
En consecuencia los errores de premio son $\le C' L M^{-1-\alpha}s a w$ y el radio de los óptimos es $\le C' L M^{-\alpha}s w$. Fijar $M$ según $L,\varepsilon$ prueba (RectaLibre).


## 2. Orden de las diferencias entre dos destinos

Sea $Y_T^z$ la altura en cero menos la de $n$ desde la entrada $-zi$ a edad $T$. Fijamos el paso de inclinaciones $a_j=2^{-j}a$, $w_j=w_{a_j}(r)$ y las edades $s_j=L^j s$ con $L$ fijo suficientemente grande para que
$$
              s_{j+1}a_{j+1}^2 w_{j+1}\ge2s_j a_j^2 w_j
$$
por (Duplicacion). La diferencia de velocidades de $r\pm a_j$ y $r\pm a_{j+1}$ en cada signo es de módulo al menos $d_2 w_j$ por comparación de masas. Lo mismo vale al comparar $r\pm a_j$ con $r$. Supongamos $n\le d_2 s w/4$. Esta condición sigue valiendo a cada paso.

Aplicamos (RectaLibre) a los dos horizontes $s_j,s_{j+1}$ con $a_j$ y $\varepsilon<d_2/8$. En el corte a edad $s_j$ el óptimo de pendiente mayor hacia $n$ está a la izquierda del de pendiente menor hacia cero. Se usa para el horizonte largo el control en ese corte interior dado por la segunda desigualdad de (RectaLibre). El cruce implica
$$
       Y_{s_j}^{r-a_j}\le Y_{s_{j+1}}^{r-a_{j+1}},
                 \qquad Y_{s_j}^{r+a_j}\ge Y_{s_{j+1}}^{r+a_{j+1}} .
$$
En efecto al intercambiar destinos en el encuentro se conserva la suma de los premios con las respectivas entradas. La suma de las probabilidades de fallo para $j\ge0$ es $\le C e^{-d N}$ si $N\ge1$.

A edad $s_j$ comparamos también con el verdadero equilibrio de pendiente $r$ en los mismos relojes. Para el control de sus dos orígenes a distancia $\varepsilon s_j w_j$ el costo tiende a cero por (EscalaPropia), pues
$$
 \frac{R_{s_j}(r)}{s_j w_j}
       \le C(s_j a_j^2 w_j)^{2\Theta-1}\longrightarrow0 .
$$
Se usó (Reloj) desde $t_r(1/a_j)$ y $2\Theta<1$. A ese nivel el fallo para las entradas afines también tiende a cero. Por cruce y encadenamiento hasta el nivel $j$ y dejando $j\to\infty$,
$$
                      Y_s^{r-a}\le S_n\le Y_s^{r+a}
$$
salvo costo $\le C e^{-d N}$. No se necesita convergencia conjunta en ley de los perfiles afines.

Para $x>0$ tomamos $a=\min(a_0,x/(4n))$, $s=C_3 x/(a w)$, con $C_3$ suficientemente grande para $n\le d_2 s w/4$. Entonces $N=C_3 x a\asymp\min(x^2/n,x)$. Para $N\ge1$ usamos (RectaLibre) en las dos puntas de cada una de las entradas afines a este horizonte con $\varepsilon\le1/(4C_3)$. Como $Y_s^{r\pm a}=(r\pm a)n+W_s^0(r\pm a)-W_s^n(r\pm a)$, el error total respecto de $rn$ es a lo sumo $x/4+x/2$. Esto da la cola de (BernsteinLibre), ampliando $C$ para $N<1$ y para $x=0$.

Para el momento exponencial escribimos $Y=S_n-rn$. Si $|u|\sqrt n$ es suficientemente pequeño, la cola da $\mathbb E Y^2 e^{|uY|}\le C n$ y se usa Taylor con $\mathbb E Y=0$. Para $|u|\le d/4$ en el resto del rango, integrando la cola hasta $n$ por compleción del cuadrado y después por la parte exponencial, se obtiene $\mathbb E e^{uY}\le C(1+|u|\sqrt n)e^{Cnu^2}$. En este rango el prefactor se absorbe en la exponencial. Concluye la demostración.


## 3. La corriente y el primer desacuerdo

En particular, todavía antes de (CU), para $t\ge1$,
$$
    \mathbb P\{|J_0(t)-t v(r)|>x\}
             \le C \exp(-d\min(x^2/t,x)).
 \tag{CorrienteLibre}
$$
Para demostrarlo primero obtenemos de (BernsteinLibre), con $Y_i=S_i-ri$ y $m\ge1$,
$$
          \left\|\max_{1\le i\le m}|Y_i|\right\|_p
                        \le C(\sqrt{m p}+p),\qquad p\ge1.
$$
En efecto la cota de una suma sigue por integración. Para $p\ge\log(2+m)$ basta la unión en norma $p$. En caso contrario ampliamos $m$ a la potencia de dos inmediata y descomponemos cada prefijo en a lo sumo un intervalo diádico por nivel $l$. A cada nivel se controla el máximo de los $2^l$ incrementos por unión a orden $p+l$. La suma de las cotas es a lo sumo
$$
    C\sum_{l=0}^{\log_2 m}(\sqrt{2^{-l}m(p+l)}+p+l)
             \le C'(\sqrt{mp}+\log^2(2+m))\le C''\sqrt{mp}.
$$
Por Markov el máximo tiene entonces la cola de (BernsteinLibre), tomando $p$ una constante pequeña por $\min(x^2/m,x)$ cuando el mínimo es grande. Vale por traslación y reflexión de la lista de incrementos en el sentido de tomar sufijos, sin requerir simetría de la ley.

Para $W_t(r)-t v(r)$ la cola superior a escala $\sqrt t$ se tiene por (ControlInicial) de [puntual](puntual.md) y Chernoff. Para la inferior, §1 da $\mathbb E\exp(d_3 D_t/\sqrt t)\le2$ por $B_t(r)\le C\sqrt t$. Si $x\le t\sup_K v$, para $x^2/t$ suficientemente grande se divide en $m'=\lfloor\epsilon x^2/t\rfloor$ losas independientes de duración $\ge1$. Se tiene
$$
             \mathbb P(D_t>x)\le
                 \exp\{m'\log2-d_3 x\sqrt{m'/t}\}\le e^{-d_4 x^2/t}
$$
eligiendo $\epsilon\sup_K v^2\le1$ y $\epsilon\log2<d_3\sqrt{\epsilon/2}$, y usando $x^2/t\ge2/\epsilon$. Para $x$ mayor la probabilidad es cero. Pasamos al equilibrio ordinario en $(0,t]$ desde el perfil anclado en cero. El cono de orígenes hacia cero está en $[-m,0]$ con $m=\lceil4(t+x)\rceil$ salvo probabilidad $\le C e^{-d(t+x)}$ por la cola de Poisson de los avances. En ese intervalo el cambio del máximo se domina por el máximo anterior para las sumas hacia la izquierda. Como $\min(x^2/m,x)\ge d\min(x^2/t,x)$ esto prueba (CorrienteLibre).

Finalmente, para $r,r+\delta\in K$, $0<\delta\le1$, en el acoplamiento ordenado ordinario de [I], desde sitio e instante deterministas,
$$
     \mathbb P(J_\delta>n)+\mathbb P(\mathcal T_\delta>n)
                          \le C e^{-d n\delta^2}
                     \qquad(n\ge1).
 \tag{VacioExponencialLibre}
$$
Aquí $J_\delta$ es la espera espacial de la primera discrepancia y $\mathcal T_\delta$ la espera temporal de la primera diferencia de corriente de salida. La convención del sitio inicial sólo puede cambiar la longitud del bloque en una unidad. En cada vacío las sumas correspondientes coinciden mientras sus medias se separan por $\delta n$ en espacio y por al menos $\inf v'\,\delta n$ en tiempo, con el ínfimo sobre el casco convexo de $K$. Se usan (BernsteinLibre) y (CorrienteLibre) en cada marginal a un tercio de la separación de las medias, ajustando la constante por el redondeo.

