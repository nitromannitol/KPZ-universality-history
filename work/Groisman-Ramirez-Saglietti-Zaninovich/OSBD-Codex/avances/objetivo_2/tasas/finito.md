# Momento puntual en volumen finito y cola derecha

Mantenemos las convenciones de [semilla](../semilla.md), con premio $H=-\infty$ sin acceso. Tomamos $c=n/T$ en un compacto de $(0,1)$, $r=-g'(c)$, con $n$ entero. Escribimos
$$
          A(r)=\chi(r)^2v''(r)/24=\sigma(r)^3/12 .
$$
Para $b$ chico y $X=T b^3\ge1$, con $\epsilon>0$ como en [PresionPotencia](presion.md) en una ampliación compacta fija, reduciéndolo si hace falta de modo que no exceda el exponente de [CurvaturaPotencia](curvatura.md),
$$
 \boxed{\quad
 \left|\log\mathbb E\exp\{b[H(T,n)-Tg(c)]\}-X A(r)\right|
                      \le C\big(\log^2(2+X)+X b^\epsilon\big).
 \quad}
 \tag{PuntualPotencia}
$$
El argumento usará sucesivamente bloques con buen momento en aproximadamente la mitad de la duración restante. Se conserva la contribución exponencial de la otra mitad al corregir la dirección.

## 1. Una buena pareja de bloques

Para una duración $t$, $Y=t b^3$ grande, $N=\lceil b^{-2}\rceil$, $n_t=\lfloor ct\rfloor$, $I_j=[jN,(j+1)N)\cap\mathbb Z$, ponemos
$$
        Z_j^*=\max_{i\in I_j,\ x\in I_0}
           \exp\{b[H_{0,t}(i,n_t+x)+r(n_t+x-i)-tv(r)]\}.
$$
Por (Blo) de [coeficiente §4](../coeficiente.md) la suma de las esperanzas es al menos $e^{t\Delta_b(r)}$. Afirmamos que hay algún $j$ determinista con
$$
     |j|\le C\sqrt{Y E_Y},\qquad
     \log\mathbb E Z_j^*\ge Y A(r)-C E_Y,\qquad
          E_Y=\log(2+Y)+Y b^\epsilon.
 \tag{BloqueCercano}
$$
Para $0<\lambda\le1$ ponemos $r'=r-\lambda b\,{\rm sgn}(j)$ en cada una de las dos semirrectas de índices no nulos. Como en [semilla §2](../semilla.md), el regreso a $r$ cuesta en el exponente a lo sumo $-\lambda |j|+C\lambda+C\lambda^2Y$ por la cota cuadrática superior de $v$. Para el máximo de la entrada afín a $r'$ sobre el intervalo de salidas se prolonga desde su ganador con una losa independiente de longitud $s=b^{-3}$ hacia $n_t+\lfloor cs\rfloor$. A la pendiente $r'$ la pérdida en el exponente es a lo sumo $C$ con probabilidad condicional $\ge 1/2$ por (Puente), ya que el desplazamiento dista a lo sumo $C N$ del característico de $r'$ y $s^{2/3}=b^{-2}$. Por la supermultiplicatividad a pendiente $r'$,
$$
       \log \mathbb E Z_j^*
             \le -\lambda |j|+C+C\lambda^2 Y+(t+s)\Delta_b(r')
             \le Y A(r)-\lambda|j|+C(E_Y+\lambda^2Y).
$$
Usamos (PresionPotencia) y el módulo de $A$ sobre desplazamientos $\le b$. Todos los precios quedan en una ampliación compacta.

Elegimos $\lambda=\sqrt{E_Y/Y}\le1$ para $Y$ grande y $b$ pequeño. Sumando las dos colas geométricas desde $|j|>C_0\sqrt{Y E_Y}$ se paga el factor $C/\lambda$, de logaritmo $O(E_Y)$. Tomando $C_0$ grande se obtiene a lo sumo $e^{t\Delta_b(r)}/2$ por la cota inferior de esa presión. Entre los $O(1+Y)$ índices restantes alguno satisface (BloqueCercano).

## 2. Corregir el desplazamiento con otra mitad

Sea $F(T,n)=\log\mathbb E\exp\{b[H(T,n)-Tg(n/T)]\}$ con $b$ común a todas las escalas. El mayorante en (PuntualPotencia) se sigue de la entrada afín a pendiente $r$, su cota exponencial y (PresionPotencia).

Para el minorante, si $X$ supera un umbral fijo grande, tomamos $s=b^{-3}$, $T'=T/2$, $t=T/2-s$, de modo que $Y=X/2-1$. En la losa de duración $t$ elegimos la pareja de (BloqueCercano) trasladando horizontalmente los dos bloques en $\lfloor cs\rfloor-jN$. Fijamos en sus relojes la pareja de puntas ganadoras si hay acceso. El origen trasladado está a distancia $\le N+1$ de $cs$, por lo que se le llega desde cero en la primera losa de duración $s$ con pérdida en el exponente acotada por $C$ con probabilidad condicional $\ge1/2$. Para la última losa, de duración $T'$, queda un desplazamiento $n'$ que satisface
$$
       |n'-cT'|\le C(1+|j|)N,\qquad
       |c'-c|\le C b\sqrt{E_X/X},\qquad c'=n'/T'.
$$
Aquí $E_X=\log(2+X)+X b^\epsilon$. La discrepancia en el centrado con este nuevo precio tangente cuesta
$$
                 bT'[v(r)-r c'-g(c')]\le C E_X
$$
por (CU). Además $X|A(-g'(c'))-A(r)|\le C X b^\epsilon$. La losa final tiene relojes independientes de los de la elección y su ley sólo depende del desplazamiento. Para
$$
        D(T,n)=X A(-g'(n/T))-F(T,n)
$$
la concatenación da en consecuencia
$$
 D(T,n)\le C E_X+
   \sup_{\substack{n'\in\mathbb Z\\ |n'/T'-c|\le C b\sqrt{E_X/X}}}
                               D(T',n').
 \tag{Mitad}
$$
En efecto las dos partes de buena tasa suman $Y+X/2=X-1$ en las unidades elegidas, y la unidad que falta y los factores de probabilidad se absorben en $C E_X$. Cuando no hay acceso entre bloques se usa su peso cero. No se toma ningún promedio con respecto a la ley ordinaria de la punta seleccionada.

Iteramos hasta entrar bajo el umbral de $X$, que fijamos mayor que cuatro, o durante $\lceil\epsilon\log_2(1/b)\rceil$ pasos como máximo. Cada cambio de dirección cuesta a lo sumo $C b$ y la suma es $O(b\log(1/b))$, de modo que basta fijar de antemano una ampliación compacta y trabajar con sus constantes a $b$ suficientemente chico. El tamaño restante $X_*$ satisface $1\le X_*\le C+X b^\epsilon$. El costo terminal es $D\le C(1+X_*)$ por (Puente) en la dirección exacta, pues su pérdida en el exponente es $O(X_*^{1/3})$. Finalmente la suma de $E_{2^{-j}X}$ hasta la parada es $O(\log^2(2+X)+X b^\epsilon)$. Esto prueba el minorante de (PuntualPotencia) incluso para secuencias en que $X$ crece arbitrariamente rápido o despacio.

## 3. Desviaciones moderadas con error

Para $x$ grande y $d=\sqrt x/T^{1/3}$ suficientemente pequeño,
$$
 \left|x^{-3/2}\log\mathbb P
    \{H(T,n)-Tg(c)\ge \sigma(r)xT^{1/3}\}+\frac43\right|
      \le C\left(\frac{\log(2+x)}{x^{3/4}}+d^{\epsilon/2}\right).
 \tag{ColaDerechaPotencia}
$$
Aquí la dirección se sigue tomando exacta. En efecto para $Z=(H-Tg(c))/(\sigma x T^{1/3})$, $s=x^{3/2}$ y $1\le u\le3$, (PuntualPotencia) a $b=u d/\sigma$ da
$$
     \left|s^{-1}\log\mathbb E e^{us Z}-u^3/12\right|
          \le C e,\qquad e=s^{-1}\log^2(2+s)+d^\epsilon .
$$
Markov a $u=2$ da un error superior $Ce$. Para el minorante se usa $u=2+4\xi$, $\xi=C_1\sqrt e$ con $C_1$ grande fijo y $e$ pequeño. Bajo la inclinación normalizada por $e^{usZ}$ se tiene
$$
         \mathbb P_u\{|Z-u^2/4|>\xi\}
                      \le 2\exp\{s(2Ce-d_1\xi^2)\}\le 1/2
$$
por Chernoff con parámetros $u\pm c_1\xi$ en $[1,3]$. Se elige $c_1>0$ pequeño por la cota de la derivada segunda del polinomio y después $C_1$ grande, usando $s e\ge\log^2(2+s)$. La inclinación asigna masa cero a la falta de acceso. En la ventana restante $Z\ge1$ y $Z\le u^2/4+\xi$. Al volver a la ley original el exponente dividido por $s$ es al menos $u^3/12-Ce-u(u^2/4+\xi)-s^{-1}\log 2\ge-4/3-C'\sqrt e$. Queda probada (ColaDerechaPotencia).

Con una pendiente inicial $r$ y $c=v'(r)$, si $n$ satisface
$$
              z=\frac{n-cT}{\tau(r)\sqrt x\,T^{2/3}},
                         \qquad |z|\le A ,
$$
la misma cota con $C_A$ y umbrales de $x,d$ que pueden depender de $A$ vale al reemplazar el centrado $Tg(c)$ por $Tv(r)-rn$ y la constante $4/3$ por $4(1+z^2)^{3/2}/3$. En efecto $c_*=n/T=c+\tau z d$ y, con $r_*'=-g'(c_*)$,
$$
 \frac{Tv(r)-rn-Tg(c_*)+\sigma(r)xT^{1/3}}{\sigma(r_*')T^{1/3}}
             = x\big(1+z^2+O_A(d^{a_1})\big)
$$
por (CurvaturaPotencia) y $\tau^2=2\sigma v''$. Se aplica la cota de dirección exacta con ese parámetro. El fallo de acceso no contribuye en ninguno de los dos casos, tampoco si se cambia $H$ por $H^+$.
