# Auditoría de la rama constante y la disyunción

**Dictamen favorable.** En la ley ordinaria del BD bilateral clásico con perfil plano, la rama constante de [006] v2 prueba (36) y cierra (41) de [008] v1 junto a la rama variable. El argumento sigue siendo válido con el insumo interior de error $t^{4/5}$ y las cuatro escalas propuestas. Recomiendo la prueba más breve de §§1–2 de este dictamen. Combina la codificación de [006] con una comparación exponencial de dos tiras, inspirada en el comienzo de [009]. Bajo constancia da incluso $\operatorname{Var}B_T\le CT^{1-1/150}$. Esa potencia es **condicional a una hipótesis que [009] refuta**. En la disyunción queda la cota incondicional $CT/\log(2+T)$.

**Fecha y alcance.** 15 de diciembre de 2026, Santiago de Chile (UTC−03). Revisión adversarial interna independiente, reconstruida desde los argumentos de las notas. Se verifican [006] y [009], el enlace con [008] §1 y el carácter auxiliar de [007] y [008] §§2–4. Las verificaciones separadas de la geometría de la rama variable y las influencias son indispensables para certificar la otra rama. Aquí no se presupone la conclusión de ningún dictamen anterior.

**Fuentes de esta lectura.** Las referencias entre corchetes identifican los archivos de avances. Se consignan los prefijos SHA-256 para fijar las versiones.

| Fuente | Versión | Prefijo | Uso |
|---|---|---|---|
| [001] inserción | 2 | 94519088611d | §§1, 4. Caminos, alcance, contracción y corriente. §§2–5 para interpretar las consecuencias. |
| [002] afín | 2 | 5157999baea6 | §§1–3. Dualidad y concentración. §4 para la versión original. |
| [003] coronas | 1 | c51ffdfb78be | §§1–6. Entrada de la rama variable. |
| [003b] diferenciabilidad | 2 | 375a0c50f867 | §2. Sólo para [007] y sus consecuencias. |
| [004] gradientes | 1 | 28b4934d4359 | §§1–4. Segunda etapa de la rama variable. |
| [005] influencias | 2 | 21fab073cf51 | §§1–3. Conclusión (31) en esa rama. |
| [006] constante | 2 | f5b04b9aa87a | §§1–4, (32)–(36). |
| [007] equilibrio | 2 | 43e15dbe86d2 | §§1–4, (37)–(40). |
| [008] disyunción | 1 | e547635b0b68 | §§1–4, (41)–(45). |
| [009] frente | 2 | 88d2fc1df6e0 | §§1–5, (46)–(52). |

En toda la prueba cada reloj de sitio en $\mathbb Z$ tiene tasa uno, independiente de los demás. Cada retorno usa el mismo reloj. La regla en la marca de $i$ es $h_i\gets\max(h_i+1,h_{i-1},h_{i+1})$. Los premios de las listas de marcas son los de [001] §1. Al cortar en un anillo se lo atribuye al tramo anterior. $B_T=h_0(T)$ en el plano y $b(T)=\mathbb E B_T$ para $T$ real determinista. $\operatorname{Var}B_T$ siempre se centra en $b(T)$. Escribo $j=v(0)$ para la velocidad asintótica del plano, distinta en la notación de la corriente instantánea $j_T=b'(T)$. La semilla tiene premio $-\infty$ en la falta de acceso. No se identifica ese valor con cero en un evento que requiere una trayectoria.

## 1. Ruta larga y entropía de las posiciones

Esta sección y la siguiente dan una prueba alternativa completa de la rama de forma constante. Supongamos que $g=j$ en $(-1,1)$. Por [002] §1, $v(1)=j+1$, incluso tomando el supremo sólo sobre las direcciones interiores. De [002] §§1–2 usamos $b(t)\le jt$, $m_1(t)/t\to v(1)$ y la concentración (8). En particular para $t\ge1$
$$
 \log\mathbb E e^{\theta(B_t-b(t))}\le C\theta^2 t
 \quad (|\theta|\le1),\qquad
 \|B_t-b(t)\|_4\le C\sqrt t.
 \tag{D1}
$$
La segunda desigualdad sale integrando la cola que se obtiene con $\theta$ de ambos signos, de orden $\min(x/t,1)$ a desviación $x$. La misma concentración con constantes absolutas vale para $W_t(1;0)$ centrado en $m_1(t)$, con intervalo de parámetros reducido a $|\theta|\le1/2$.

El único insumo puntual inferior que necesitaremos es el siguiente. Para $d$ grande y $|p|\le d/2$, con constantes uniformes,
$$
 \mathbb P\{H_{0,d}(p,0)<jd-C d^{4/5}\}\le d^{-20}.
 \tag{D2}
$$
El fallo incluye la inaccesibilidad. Esto sigue de la versión debilitada de (10) propuesta en la auditoría, sólo en $[-1/2,1/2]$. En §3 doy también una prueba desde (9) específica de la alternativa constante. Todas las decisiones de esta sección preceden a la losa de (D2).

Fijemos $L$ real grande y escribamos
$$
 w=L^{11/20},\qquad d=L^{3/5},\qquad
 \mu=L^{-12/25},\qquad r=\frac{\mu L}{w}=L^{-3/100}.
$$
Hacemos tender el entero $N$ a infinito a $L$ fijo y escribimos $S=NL$. Elegimos un óptimo medible del premio afín $W_S(1;0)$, con posiciones $X(u)$, inicio $x_0$ y cobro $P$. Su destino es cero. Se tiene
$$
 P-x_0=W_S(1;0),\qquad P\le B_S,\qquad -x_0\le R_S,
$$
donde $R_S$ es el alcance retrospectivo hacia la izquierda desde cero, de ley Poisson de media $S$. Las razones $W_S(1;0)/S,B_S/S,R_S/S$ convergen en probabilidad a $j+1,j,1$ por (D1), la definición de $v$ y la ley de Poisson. En consecuencia
$$
                    P/S\to j,\qquad -x_0/S\to1 .
 \tag{D3}
$$
Este paso evita prescribir un origen al borde. El signo de la pendiente es positivo porque el desplazamiento es $0-x_0$.

**Desvío acumulado.** Sea $x_k=X(kL)$, $0\le k\le N$. Con probabilidad que tiende a uno, la lista óptima tiene a lo sumo $DS$ marcas para una constante $D$ por [001] §1 y por tanto variación total en los cortes a lo sumo $DS$. Contadas hacia atrás desde $x_N=0$, hay a lo sumo
$$
 2^N\binom{\lfloor DS\rfloor+N}{N}\le [C_D(1+L)]^N
$$
listas enteras de posiciones con esa propiedad. No se condiciona el ambiente en ninguna de sus elecciones.

Para una lista fija sea $U_k$ el supremo en $0\le u\le L$ del alcance derecho desde $x_k$ en la losa $k$ menos $u$, y $V_k$ el supremo del alcance retrospectivo izquierdo desde $x_{k+1}$ menos el tiempo retrocedido. Cada frente tiene proceso marginal de Poisson de tasa uno. Para el retrospectivo se puede incluir una marca en el instante de observación al tomar la versión de mayor alcance. Los extremos deterministas de las losas carecen de marcas casi seguramente. Para un proceso de Poisson $Q_u$, la exponencial $\exp(\alpha(Q_u-u)-u(e^\alpha-1-\alpha))$ es una martingala por incrementos independientes. Parar en el primer cruce de $Q_u-u>x$ hasta $L$ con $\alpha=\min(x/(2L),1/2)$ da cola $\le e^{-c\min(x^2/L,x)}$. La misma cota controla el supremo con la convención de límites laterales. Para $0<\theta<c_0$,
$$
 \mathbb E e^{\theta(U_k+V_k)}\le C e^{C\theta^2 L}.
$$
En efecto, en la integral de cola de cada marginal a $2\theta$ se completa el cuadrado hasta $L$, se absorbe el factor $1+\theta\sqrt L$ en $C e^{C\theta^2L}$ y después de $L$ se integra la cola exponencial. Se aplica Cauchy al par. Sólo los pares de losas distintas requieren independencia, cierta para cada lista fija.

Con $\theta=c_1\mu$, $c_1>0$ suficientemente pequeño, la probabilidad de que alguna lista considerada tenga $\sum_k(U_k+V_k)>\mu S/10$ es a lo sumo
$$
 \exp\{N[\log(C'(1+L))-c'\mu^2 L]\}=o_N(1),
$$
pues $\mu^2 L=L^{1/25}$ domina al logaritmo. Para cualquier ruta realizadora, $D_k=x_{k+1}-x_k-L$ y $f_k(u)=X(kL+u)-x_k-u$ satisfacen
$$
 D_k-V_k\le f_k(u)\le U_k,\quad D_k\le U_k,\quad
 \sup|f_k|\le2U_k+V_k-D_k.
$$
La primera desigualdad expresa el desplazamiento aún posible hasta el destino de la losa y la última usa $U_k,V_k\ge0$. Como $-\sum D_k=S+x_0=o_{\mathbb P}(S)$ por (D3), con probabilidad tendiente a uno hay una ruta terminada en cero con
$$
                 P\ge jS-rN\sqrt L,\qquad
                 \sum_k\sup|f_k|\le\mu S .
 \tag{D4}
$$
Aquí $r/\sqrt L>0$ se fijó antes de enviar $N$ al infinito.

**Centros discretizados.** Escribamos $y_k=x_k-kL$. Elegimos $z_N$ como el múltiplo de $w$ más próximo a $-NL$, con desempate fijo. Para $k=N-1,\ldots,0$ conservamos $z_{k+1}$ si $|y_k-z_{k+1}|\le w$ y si no tomamos el múltiplo más próximo a $y_k$. Se tiene $|y_k-z_k|\le w$. Entre actualizaciones, empezando en $N$, la posición antigua difería de su centro en a lo sumo $w/2$ cuando se eligió. Por lo tanto la variación $V$ de $y$ hasta el cambio siguiente supera $w/2$ y el salto del centro es a lo sumo $V+w\le3V$. Sumando intervalos disjuntos se obtiene
$$
 \sum_{k=0}^{N-1}|z_{k+1}-z_k|\le3\sum_{k=0}^{N-1}|D_k|
           \le3\mu S .
$$
La orientación del algoritmo de elección es irrelevante para el control geométrico, pues la tira de la losa $k$ se centra en **su inicio** $kL+z_k$. Para $k$ fuera del conjunto $E$ de losas con $\sup|f_k|>w$, la ruta está a distancia $\le2w$ de $kL+z_k+u$. En $E$ sólo se usa que termina a distancia $\le w$ de $(k+1)L+z_{k+1}$. Hay a lo sumo $rN$ excepciones.

La lista de centros divididos por $w$ tiene incrementos enteros y extremo final fijo. Sumando composiciones con signos y los posibles $E$, el número de elecciones es a lo sumo
$$
 2^a\binom{N+a}{N}\sum_{l\le rN}\binom Nl,\qquad a=\lfloor3rN\rfloor .
$$
Su logaritmo dividido por $N$ tiene límite superior $\le C r\log(1/r)$ para $L$ grande, por $\binom nk\le(\mathrm e n/k)^k$. Así se han sustituido elecciones dependientes de todo el ambiente por una unión sobre listas deterministas. No se usa independencia después de condicionar en la lista del óptimo.


## 2. Comparación exponencial de dos tiras

Tomemos $\lambda=L^{-1/100}$ y $T=L+d$. Sea $W$ el mayor premio en duración $L$ entre caminos de extremos libres contenidos en $|X(u)-u+L|\le4w$. Escribimos
$$
 A=\exp(\lambda(W-jL)/\sqrt L),\qquad m=\mathbb E A ,
$$
con $A=0$ si no hay camino. La tira intercepta sólo un conjunto acotado de sitios y marcas para cada $L$. La permanencia en una posición es posible aunque no se cobre. La admisibilidad se verifica sobre la posición de cada marca usada, las posiciones entre usos y los dos extremos de tiempo. Por ello se pueden elegir mediblemente los ganadores y basta la restricción de los relojes al interior de la tira incluidos sus bordes. Los anillos omitidos no exigen inspección del exterior.

Para cada lista determinista de §1 definimos $A_k$ con la misma normalización a partir del máximo en la tira de radio $2w$ correspondiente en la losa ordinaria $k$, o del máximo con destino restringido y origen libre si $k\in E$. En una losa ordinaria, una traslación espacial **entera** que acerca los centros a distancia $\le1/2$ lleva la tira de radio $2w$ dentro de la de radio $4w$. Luego $\mathbb E A_k\le m$. En una losa excepcional el premio máximo es el máximo de las lecturas planas en a lo sumo $2w+2$ destinos. Como $b(L)\le jL$, por (D1) y la suma de exponenciales en esos destinos
$$
                   \mathbb E A_k\le(2w+2)e^{C\lambda^2}\le C'L.
$$
El mismo argumento con $8w+2$ destinos verifica $m<\infty$. Las $A_k$ son independientes para la lista fija. En (D4) para alguna de esas listas se tiene $\prod_k A_k\ge e^{-\lambda rN}$. Si $m<1$, la probabilidad para cada lista es a lo sumo
$$
           e^{\lambda rN}m^{(1-r)N}(C'L)^{rN}.
$$
Si $m=0$ la probabilidad es cero, incompatible con (D4). Por unión y luego $N\to\infty$ a $L$ fijo,
$$
 0\le C r\log(1/r)+\lambda r+(1-r)\log m+r\log(C'L).
$$
Por tanto, incluyendo el caso $m\ge1$,
$$
                 m\ge1-Cr\log L\ge1-C\lambda^2.
 \tag{D5}
$$
El último paso usa $r\log L=L^{-3/100}\log L=o(\lambda^2)$. Sólo se necesita esta cota de primer momento de la exponencial.

**Dos copias y un único conector.** Trasladamos la tira una distancia entera $\lceil10w\rceil$ en la misma losa. Las variables $A,A'$ son independientes e idénticas. A cada instante los intervalos espaciales de sus marcas son disjuntos. Que una columna se use en ambas en tiempos distintos no afecta la independencia de las restricciones de Poisson. Sean
$$
         M=\max(A,A'),\qquad Z=\exp\{\lambda(B_T-jT)/\sqrt L\}.
$$
Escogemos el mejor de ambos premios a partir de los relojes de las tiras. Si sólo hay una tira viable se elige ésa. Su extremo $p$ satisface $|p|\le14w+1\le d/2$ al crecer $L$. Si las dos carecen de camino tomamos $p=0$ y $M=0$. Condicionalmente en la primera losa la probabilidad de fallo del conector de $p$ a cero en $[L,T]$ es a lo sumo $\delta=d^{-20}=L^{-12}$ por (D2). En el éxito la concatenación desde el plano garantiza
$$
 Z\ge e^{-\beta} M,\qquad
 \beta=C\lambda d^{4/5}/\sqrt L=C L^{-3/100}.
$$
Así, sin independencia entre $Z$ y $M$,
$$
  (1-\delta)e^{-\beta}\mathbb E M\le\mathbb E Z
    \le \exp\{\lambda(b(T)-jT)/\sqrt L+C\lambda^2\}\le e^{C\lambda^2}.
 \tag{D6}
$$
Se usó $T/L\le2$ en (D1). La falta de conexión no se trata como premio cero de una ruta viable. En ese caso sólo se emplea $Z\ge0$.

Por (D5)–(D6), $1-C\lambda^2\le m\le\mathbb EM\le1+C\lambda^2$ y $\mathbb E Z=1+O(\lambda^2)$. Además
$$
 \mathbb E|A-A'|=2(\mathbb E M-m)\le C\lambda^2,\qquad
 \mathbb E|A-m|\le\mathbb E|A-A'|
$$
por Jensen condicional e independencia. Como $\mathbb E(M-A)=\mathbb E M-m$, resulta $\mathbb E|M-1|\le C\lambda^2$. La pérdida al conectar cumple
$$
 \mathbb E(M-Z)^+\le (1-e^{-\beta}+\delta)\mathbb E M\le C\lambda^2 .
$$
Esto da $\mathbb E(1-Z)^+\le C\lambda^2$, y con la cota superior de la media de $Z$,
$$
                     \mathbb E|Z-1|\le C\lambda^2.
 \tag{D7}
$$
El hecho de que una variable positiva tenga media cerca de uno por sí solo no daría (D7). La independencia de las dos tiras y el control de su máximo aportan el paso faltante.

**Regreso a alturas.** Tomando logaritmos en la cota superior intermedia de (D6) y usando su cota inferior se deduce
$$
         0\le jT-b(T)\le C\lambda\sqrt L .
$$
Por $e^x\ge1+x$, (D7) implica $\mathbb E(B_T-jT)^+\le C\lambda\sqrt L$. Por tanto
$$
 \mathbb E|B_T-jT|=2\mathbb E(B_T-jT)^++jT-b(T)
             \le C\lambda\sqrt L,\qquad
 \|B_T-b(T)\|_1\le C\lambda\sqrt L .
$$
Se evita estimar el logaritmo aleatorio de $Z$ cuando es muy pequeño. Para $Y=B_T-b(T)$, Hölder da
$$
    \mathbb E Y^2\le\|Y\|_1^{2/3}\|Y\|_4^{4/3}
             \le C T\lambda^{2/3}\le C' T^{1-1/150}.
 \tag{D8}
$$
La ecuación $T=L+L^{3/5}$ tiene solución real única para todo $T>0$ y $L\asymp T$ para $T$ grande. Para el intervalo acotado $2\le T\le T_0$ se amplía la constante por (D1). Para $0<T<2$ basta $\mathbb E B_T^2\le CT$ por la cola factorial de [001] §1. Los actos de selección en esta prueba se realizaron siempre antes de la losa que se usó como independiente, o se pagaron mediante una unión sobre todos los códigos posibles.

## 3. Alternativa a las conexiones puntuales en esta rama

La prueba de §§1–2 es suficiente con (D2). Si se desea prescindir incluso de la inducción geométrica de [002] §4 en el caso constante, la siguiente construcción da (D2) desde [001] §1 y [002] §§1–3.

A duración $a$ y signo $e=\pm1$ elegimos un óptimo de $W_a(e;y)$ hacia $y$. Denotemos por $q$ su desplazamiento y $P$ su premio. Por paridad y constancia $v(e)=j+1$. Fuera de un evento de probabilidad a lo sumo $a^{-m}$, para $u=C_m\sqrt{a\log a}$ con $C_m$ grande y $a$ grande, valen a la vez
$$
   P+e q\ge(j+1)a-u,\qquad P\le ja+u,\qquad eq\le a+u .
$$
Las dos primeras cotas son (9) aplicada a $W_a(e;y)$ y $W_a(0;y)$, la tercera es la cola del alcance retrospectivo. Así $P\ge ja-2u$ y $a-2u\le eq\le a+u$.

Para obtener una ruta desde cero usamos en la losa invertida en tiempo el óptimo que termina en cero con $e=-1$. Si su origen es $x$ entonces $x=a+O(u)$. Para $a$ grande en el evento anterior usa al menos una marca. Su lista de columnas es $i_1,\ldots,i_l=0$ con $|i_1-x|\le1$. En la losa original la lista inversa comienza con una permanencia en cero, continúa por los sitios indicados y termina en $i_1=x+O(1)$. Todos los cobros salvo el inicial corresponden a igualdades entre columnas consecutivas, que se preservan. La nueva primera permanencia paga uno, al menos lo que pagaba el primer uso de la lista original. La reflexión temporal preserva la ley de los relojes y casi seguramente no encuentra anillos en los cortes deterministas. **No** se invirtió sin cambios la trayectoria en el tiempo. Ese intento haría saltar en la marca del origen en vez de la del destino.

Para $|n|\le t/2$, sea $b=t^{2/3}$ y pongamos $a_+=(t-b+n)/2$, $a_-=(t-b-n)/2$, ambas de orden $t$. Tomemos la ruta anterior desde cero en la primera losa de duración $a_+$ y un óptimo hacia $n$ con $e=-1$ en la última de duración $a_-$. El extremo de la primera está en $a_++O_m(\sqrt{t\log t})$, el comienzo de la última en $n+a_-+O_m(\sqrt{t\log t})$. Como $a_+-a_-=n$, sus distancias son menores que $b/2$ en el evento bueno. Dados los dos extremos, la losa intermedia independiente permite acceder con fallo $\le C e^{-cb}$ por la cola de Poisson. Su cobro es no negativo. Obtenemos con fallo menor que $t^{-20}$ el premio $jt-jb-O_m(\sqrt{t\log t})$, que da (D2) por traslación. El exponente $m$ se elige mayor que 20 para absorber constantes.

Con $b=A_m\sqrt{t\log t}$ en lugar de $t^{2/3}$ y $A_m$ suficientemente grande después de la elección de las tolerancias se obtiene error $O_m(\sqrt{t\log t})$. El mismo argumento vale si $t-|n|\gg\sqrt{t\log t}$ y ambos largos son potencias positivas de $t$ aplicando (9) con tolerancia $C_m\sqrt{t\log t}$ en cada losa. En particular cubre el destino de [009] §4 sin pedir uniformidad de (10) en una familia de compactos que se acerca al borde.


## 4. Verificación de [006] v2 y del cambio de escalas solicitado

El texto original emplea $w=L^{9/10}$, $d=L^{19/20}$, $\mu=L^{-1/4}$, $\epsilon=L^{-1/1000}$. La propuesta usa los parámetros de §1 y conserva $\epsilon$. En ambas columnas de la tabla cada entrada es el exponente de $L$.

| Cantidad | [006] v2 | Propuesta |
|---|---:|---:|
| $d/w$ | $1/20$ | $1/20$ |
| $\mu^2 L$ | $1/2$ | $1/25$ |
| $\mu L/w$ | $-3/20$ | $-3/100$ |
| $\epsilon^2$ | $-1/500$ | $-1/500$ |
| $\epsilon^3\sqrt L$ | $497/1000$ | $497/1000$ |
| $d^{4/5}$ | $19/25$ | $12/25$ |
| $(\epsilon^3\sqrt L)^2/d$ | $44/1000$ | $394/1000$ |
| $(\epsilon\sqrt L)^2/d$ | $48/1000$ | $398/1000$ |

Con el error debilitado $d^{4/5}$, las escalas originales **no justifican** (33), ya que $19/25>497/1000$. En las nuevas, $12/25<497/1000$ y el factor constante se absorbe. Los restantes márgenes también sobreviven.

**(32).** Para los máximos con destino en un intervalo de radio $3L$ o menor, el exceso $Y$ en unidades de $\sqrt L$ está dominado por el máximo de los excesos planos en esos destinos. La cola de (8), con $b(L)\le jL$, es a lo sumo $CL\exp(-c\min(x^2,x\sqrt L))$ para $x>0$ tras la unión. En la integral de $a e^{ax}\mathbb P(Y>x)$, hasta $K\sqrt{\log L}$ basta la cota uno. Desde allí hasta $\sqrt L$ se usa el término cuadrático y después el lineal. Para $K$ grande a $a$ fijo queda $\mathbb E e^{aY}\le C_a e^{aK\sqrt{\log L}}=L^{o(1)}$. No se requieren elecciones de destinos independientes.

**(33).** Se pueden tomar traslaciones enteras con separación $\lceil5w\rceil$ dentro de distancia $d/4$ del centro y obtener $M\ge c d/w$ copias idénticas e independientes por la disjunción de sus regiones de marcas. Todo extremo dista a lo sumo $d/4+2w+1$ del destino elegido en la losa siguiente. Para $L$ grande es $\le d/2$, incluyendo redondeos y centros reales arbitrarios. La unión sobre todos los posibles extremos es polinómica. Con las escalas originales (10) da el error $\epsilon^3\sqrt L/2$ con fallo menor que toda potencia inversa. Con las nuevas se usa (D2) o la versión de fallo menor que toda potencia.

Pongamos $p=\mathbb P(Y>\epsilon^3)$. Salvo fallo de conexión, cualquier éxito obliga a $B_{L+d}$ en el destino fijo a superar $j(L+d)+\epsilon^3\sqrt L/2$. Para esa desviación la cota **sin prefactor** por (8) y $b(L+d)\le j(L+d)$ es $\exp(-c\epsilon^6)\le1-c'\epsilon^6$. La cola bilateral con prefactor polinómico de (9), usada sin esta precisión, sería insuficiente. Se obtiene $(1-p)^M\ge c''\epsilon^6$ y por tanto $p\le C L^{-1/20}\log L$. Al partir $\mathbb E e^Y$ en el umbral $\epsilon^3$, la parte baja contribuye a lo sumo $e^{\epsilon^3}$ y la alta a lo sumo $(\mathbb E e^{2Y})^{1/2}\sqrt p=L^{-1/40+o(1)}$. Esto da $\log\mathbb E e^Y=o(\epsilon^2)$.

**(34).** La estimación de las listas exactas y los dos máximos de alcance se demostró en §1. En [006] se cuenta hacia adelante desde $x_0=0$ y se usa el signo $e$, lo cual no cambia los controles por reflexión. El destino redondeado en dirección $e(1-\mu/10)$ da $-\sum_k D_k\le\mu NL/10+1$. Junto con $\sum(U_k+V_k)\le\mu NL/10$ basta para (34). Aquí $L$ se fija antes de $N\to\infty$. La cota debilitada con un compacto interior que depende de $L$ da premio $\ge jNL-\omega NL$ para cualquier $\omega>0$ fijo después de $L$, porque $C_L(NL)^{4/5}/(NL)\to0$. Es improcedente pedir una constante única para todos los compactos en ese paso. Las estimaciones que necesitan uniformidad en $L$ ya son las de las listas y las de los conectores con direcciones en $[-1/2,1/2]$.

**(35).** Si fracasa una tira de radio $4w$ con probabilidad al menos $\epsilon$, toda tira del mismo signo de radio $2w$ tiene probabilidad de fallo al menos $\epsilon$ por traslación entera e inclusión. No es preciso que los centros reales tengan la misma parte fraccionaria. La codificación del §1 aplicada en sentido directo da variación de los índices enteros $\le3rN$, con $r=\mu L/w$, y a lo sumo $rN$ excepciones. Los fallos de las $N$ tiras de cada lista fija, contando también los índices que luego podrán declararse excepcionales, son independientes y tienen probabilidad al menos $\epsilon$. La cola inferior hasta $\epsilon N/2$ es $\le e^{-c\epsilon N}$ por el momento de la suma de Bernoulli. Tras quitar las excepciones quedan al menos $\epsilon N/4$ fallos ordinarios para $L$ grande, porque $r=o(\epsilon)$.

Los excesos positivos de esa misma lista con conjunto excepcional fijo tienen logaritmo del momento a parámetro uno a lo sumo $No(\epsilon^2)+O(Nr\log L)$ por (32)–(33) e independencia entre losas. Para las excepciones basta la restricción del punto final con el **centro siguiente**, ya conocido en la lista. En ambas escalas $r\log L=o(\epsilon^2)$ y $r\log(1/r)=o(\epsilon^2)$. La cola a partir de $\epsilon^2N/8$ es $\le e^{-\epsilon^2 N/16}$ una vez elegido $L$ grande. Las dos cotas permiten la unión sobre todos los códigos al crecer $N$. No se requiere que el exceso sea independiente del fallo en una misma losa. El premio total de cualquier ruta con ese límite de desvío queda como máximo en $jNL-\epsilon^2 N\sqrt L/8$, incompatible con (34) para $\omega=\epsilon^2/(16\sqrt L)$. Esta contradicción es uniforme en el centro y signo. Los caminos vacíos no introducen un éxito ficticio, pues el exceso positivo es cero cuando no hay trayectoria y las losas ordinarias de la ruta sí contienen una.

**(36).** Los extremos de las dos tiras de [006] §4 se conectan con distancias $\le8w$, y los inicial y final con distancias $\le4w$. Están en el compacto fijo al dividir por $d$. Las uniones sobre pares enteros posibles son polinómicas. Se usa $T=2L+3d$ con el $d$ que corresponda. La cota de fallo $3\epsilon$ sale de dos fallos de tiras y el error de los tres conectores. La primera norma respecto a $jT$ satisface $\mathbb E|B_T-jT|\le2\mathbb E(jT-B_T)^+$ por $b(T)\le jT$. Usando $\|B_T-jT\|_2\le C\sqrt{T\log(\mathrm e+T)}$ por (9), Cauchy en el fallo da la pérdida de $T^{-1/2000}\sqrt{\log(\mathrm e+T)}$ en esa norma tras dividir por $\sqrt T$. Hölder como en (D8) da el exponente $1-1/3000$ y factor $\log^{1/3}(\mathrm e+T)$, absorbible en $T^{1-1/5000}$.

Hay dos simplificaciones adicionales si se conserva (35). Para el plano basta una tira de signo positivo centrada en $-L$ y un solo conector con $T=L+d$. Su inicio es libre. Se obtiene $\mathbb P(B_T<jT-2\epsilon\sqrt L)\le2\epsilon$. Además, si el fallo tiene probabilidad $p\le3\epsilon$, entonces $D=\mathbb E(jT-B_T)^+$ satisface
$$
 D\le 5\epsilon\sqrt L+pD+\sqrt p\,\|B_T-b(T)\|_2,
$$
pues $jT-b(T)\le D$. Absorber $pD$ da el exponente $1-1/3000$ sin logaritmo, aun con la concatenación original. La variante exponencial de §2 evita por completo los pasos de réplicas múltiples y recuento de fallos.


## 5. Evaluación de [009] v2 y prueba de independencia lógica

**Veredicto sobre la sustitución.** [009] demuestra $g(1)<g(0)$ sin invocar (41). Por continuidad en los extremos de [002] §1 ello fuerza variación en el intervalo abierto. Por tanto es lícito demostrar [009] antes de [004] y concluir (41) por [005]. La mención de [008] §3 en [009] sólo identifica la notación $c_*$. La demostración de [009] usa efectivamente de [006] la obtención de (34) y el conteo de centros en §3, sin necesitar ni (33), ni (35), ni (36). El acceso a esas dos partes de [006] debe conservarse si se suprime el resto. El procedimiento completo supone más trabajo que la disyunción con §§1–2 de este dictamen. La primera idea de [009] sí acorta la rama constante, al cambiar la comparación de muchos sucesos por la de dos momentos exponenciales.

**(46).** Bajo la hipótesis contraria, paridad, concavidad y $g\le j$ implican $g=j$ en $[-1,1]$. Para $a=\exp\sqrt{\log t}$, $w=t/a$, $F=A\sqrt{t\log t}$, $\mu=K\sqrt{\log t/t}$ y $t/5\le\ell\le t$, la estimación simultánea de los alcances exige $c\mu^2\ell>\log(C(1+\ell))$ con margen. Se satisface a $K$ fijo suficientemente grande. Se fija $t,\ell$ antes de hacer crecer $N$. Se tiene
$$
 r=\mu\ell/w\asymp K a\sqrt{\log t/t},\qquad
 r\log(1/r)\le C a(\log t)^{3/2}/\sqrt t=C\psi .
$$
Para $u\ge1$, $\min(u^2 F^2/\ell,uF)\ge A^2u\log t$ cuando $t$ es grande a $A$ fijo. La unión en $O(t)$ destinos con la cola superior de (8) da $Ct\,e^{-cA^2u\log t}$. Integrar contra $\lambda e^{\lambda u}$, $\lambda=1/10$, da momento acotado en las excepciones con pérdida al recortar por arriba $\le t^{-10}$ para $A$ grande. Las traslaciones enteras a centros reales arbitrarios se justifican por inclusión de la tira de radio $2w$ en la de $4w$. El argumento de (D5) con la tolerancia $\psi F$ por losa y esta nueva normalización da (46) con constantes independientes de $e,z,\ell$. La convergencia inicial en $N$ puede depender de esos parámetros.

**(47).** Para $X$ recortado a $[-1,1]$, el recorte inferior sólo aumenta el momento y el superior pierde $\le t^{-10}$. La segunda tira está a distancia entera $\lceil10w\rceil$, luego hay independencia plena de las restricciones. En la losa siguiente, $d=200w$, el conector elegido antes de sus marcas se desplaza menos de $d/2$, incluyendo redondeos. Su costo medio positivo no excede $b_-(d)$ bajo la ley condicional y su inaccesibilidad es exponencialmente improbable por el alcance de Poisson. Para la lectura plana normalizada $Y$ el extremo inferior $Y<-1$ tiene probabilidad $\le t^{-10}$ por (9) con $A$ grande. En ese caso se usa $Y\ge-j(\ell+d)/F$. Si faltan ambas trayectorias, el recorte $-1$ está por debajo de $Y$ en el evento bueno. En los demás casos la concatenación basta salvo si el mejor recorte es $-1$, cuando vale el mismo argumento. Esto prueba
$$
 \mathbb E\max(X,X')\le q=b_-(d)/F+Ct^{-8}.
$$
Con $s=\mathbb E X$ y $D=\mathbb E|X|$, independencia y Jensen dan
$$
 D\le |s|+\mathbb E|X-X'|\le |s|+2q-2s\le2q+3s^-.
$$
Taylor con $X^2\le|X|$ da $s^-\le C\psi+(\lambda e^\lambda/2)D$. El coeficiente $3\lambda e^\lambda/2<1$ se absorbe. El factor $F$ restituye (47).

**(48).** Para $|n|\le t/2$, $\ell_\pm=(t-3d\pm n)/2$ pertenecen a $[t/5,t]$ cuando $3d\le t/10$, cierto finalmente. La diferencia de duraciones es $n$ y sus signos en los desplazamientos son opuestos. Las tres distancias de conexión son a lo sumo $8w+2$, aun con el reemplazo de extremos indefinidos por enteros próximos. Se eligen las dos tiras antes de consultar cualquiera de los conectores. Si hay un recorte inferior, el déficit se cubre por $F$ en el evento $H_{0,t}(0,n)\ge jt-F$ de alta probabilidad por (10). Un recorte superior descarta una contribución positiva y no perjudica el control del déficit. Si alguna conexión es imposible o el evento de control del premio total falla, se usa la cota $jt$ sobre el déficit de $H^+$. Esta cota no valdría para el déficit de $H$ sin truncar. Se obtiene
$$
 b_-(t)\le C\{e^{\sqrt{\log t}}(\log t)^2+b_-(200t e^{-\sqrt{\log t}})\}.
$$
La inducción vale en tiempos reales. En efecto $d\le t/2$ y
$$
 \sqrt{\log t}-\sqrt{\log d}
   =\frac{\sqrt{\log t}-\log 200}{\sqrt{\log t}+\sqrt{\log d}}\to\tfrac12 .
$$
Se toma $C_2>2$ con $Ce^{-C_2/4}\le1/2$, se absorbe el primer término con $C_1$ grande y se usan bandas diádicas, con $b_-(t)\le jt$ en la banda inicial. Esto verifica (48). El insumo (10) en este paso a escala $\sqrt{t\log t}$ no se desprende del solo error $t^{4/5}$. La construcción de §3 sí lo repone bajo constancia.

**(49).** Los $M_0$ planos restringidos a cajas disjuntas son independientes. Sus centros distan del origen menos de $s/2$, pues $s=10M_0R$ y el más lejano está en $(M_0-1)(2R+1)$. El conector de la mejor caja tiene costo esperado $\le b_-(s)$ y fallo de acceso exponencial a posición ya elegida. La cota de la media plana y la comparación con la semilla vertical dan
$$
 \mathbb E(B_v-jv)^+\le\mathbb E(jv-B_v)^+\le b_-(v).
$$
Markov en el conector y en el premio plano al tiempo $s+t$ da la desigualdad del §3 de [009]. No se separan como independientes el premio final y la conexión. Para $M_0=\lceil t^{m+2}\rceil$ el tiempo $s$ es polinómico en $t$, así que (48) hace $b_-(s)+b_-(s+t)=t^{o(1)}$ como cota superior. A $u=t^\gamma$ la probabilidad de éxito de alguna caja es finalmente $\le1/2$, lo que implica $p\le(\log 2)/M_0$ para una copia, pues $(1-p)^{M_0}\ge1/2$. El error al volver a la recta es exponencial por [001] §1. Esto demuestra (49) para todo $m,\gamma>0$ fijos.

**(50)–(51).** Aquí $N=t^3$ y $T=t^4$. El destino prescrito a distancia del frente $T-|n|\asymp t^{15/4}$ no admite aplicar sin más un resultado para compactos interiores. La versión original usa (11) con parámetro $\log T$, cuya erosión $O(\sqrt{T\log T})$ es $o(N)$ y $o(T-|n|)$. Por constancia de $g$, el premio garantizado es al menos $jT-N$. La alternativa de §3 da el mismo resultado. El control de las listas de [006] §2 tiene exponente de fallo $N[\log(C(1+t))-c t^{1/2}]$, además del error del cono. El margen funciona para $N=t^3$ sin intercambiar límites. Los pares de losa y destino en la caja del cono son $O(NT)=O(t^7)$, de modo que (49) con $m=12$ permite la unión sobre todos ellos. Las losas con desvío mayor que $w_0=t^{4/5}$ son a lo sumo $N t^{-1/20}$. Si todas las restantes cobran menos de $jt-2$, el máximo total queda por debajo de $jT-N$ porque $t^{-1/20}(2+t^{1/40})\to0$. Hay entonces una tira favorable iniciada en un entero de la caja. Al unir los $O(t^7)$ pares posibles de losa y centro se obtiene la probabilidad ordinaria $\ge c t^{-7}$ en la tira fija. No se ha sustituido una ley condicional sobre un recorrido optimizado por una ley fresca.

**(52).** En una región determinista de volumen $V$, la superposición de intensidad $\delta$ tiene densidad $L=e^{-\delta V}(1+\delta)^Q$ frente a la ley original, con $\mathbb E L^2=e^{\delta^2 V}$ por el momento generador de $Q\sim\mathrm{Pois}(V)$. Se elige una trayectoria con las marcas originales en caso de éxito. En la región que ocupa en el tiempo, los intervalos correspondientes a retornos a una misma columna son disjuntos salvo en sus extremos. La duración total de ocupación sumada sobre columnas es $t$. Condicionalmente en las marcas originales se añaden $\mathrm{Pois}(\delta t)$ permanencias cobrables, pues no hay empates con los saltos. Luego la probabilidad bajo superposición se minora por $p(b)\,\mathbb P(\mathrm{Pois}(\delta t)\ge u)$. Cauchy respecto de la ley original da (52) con el cuadrado correcto. La desigualdad es válida para restricciones conservadas al añadir permanencias, como las geométricas utilizadas aquí.

Para la tira de (51), $V\le3tw_0$, $\delta=(tw_0)^{-1/2}$, $\delta^2 V\le3$, $\delta t=t^{1/10}$. Tomando $u=\delta t/2$, el umbral $jt-2+u$ supera $jt+t^{1/40}$ para $t$ grande. Así hay probabilidad $\ge c' t^{-14}$ de exceder el último umbral. Por (49) con $m=20$ y a lo sumo $3w_0$ destinos la probabilidad es $\le3t^{4/5-20}=o(t^{-14})$, contradicción. Esto prueba el teorema de [009]. Los cálculos (46)–(51) no se pueden aplicar como cotas incondicionales al plano real. (52) sí es independiente de la hipótesis de constancia.


## 6. Qué necesita (41) de [007] y de [008]

**La cota superior no requiere ningún equilibrio.** [001] §§1, 4 y [002] §§1–3 dan la definición determinista de $g$ y el control afín. La cota de [001] §4 se obtiene por contracción de dos entradas y un promedio de tiempos, antes de cualquier argumento de varianza sublineal. El control lineal de varianza de (8) deriva de la exploración inversa. No se presupone (41) para la isometría (2), que a tiempo fijo se justifica por los conos. La rama variable necesita las estimaciones de conexiones y de coronas de [002] §4 y [003] §§1–6 en la formulación original, la construcción de [004] y luego [005]. La rama constante original sólo requiere [001] y [002]. La rama de §§1–2 de este dictamen puede usar (D2), o bien sólo [001] y [002] §§1–3 con §3 de este dictamen.

Un modelo con $g$ constante en el interior y distinta sólo en el borde no escapa a la clasificación. La clasificación ya se hace en el interior y, además, [002] §1 demuestra continuidad en los extremos. El caso es determinista. En ambas alternativas existe una constante finita para (41), pues para todo $\alpha>0$ es finito $\sup_{T\ge2} T^{-\alpha}\log(2+T)$. No se exige uniformidad en un conjunto de modelos que se aproximen al caso constante. [008] §1 es por tanto una disyunción válida. Usar [009] como una prueba separada de no constancia tampoco genera ciclo. El uso inverso de (41) para deducir los insumos de las dos ramas sí sería circular y no aparece en estas derivaciones.

**Consecuencias para la masa.** Con $q_i(s)$ definido como la media de la respuesta sobre el futuro fresco, (3) normaliza la densidad $q_i(s)/(Tj_T)$ respecto de tiempo por conteo por ley del pasado y (5) garantiza $j_T\ge1$. La media de $q_i(s)$ bajo esa ley es $\operatorname{Var}B_T/(Tj_T)$ por (2). La cota de cardinalidad en [008] §1 se obtiene de $\mathbf1_{\{q_i>\lambda\}}\le q_i^2/\lambda^2$. La última contribución de (6) es a lo sumo la integral total de $q_i^2/T$ y por tanto queda acotada sin elegir $A$. Estas afirmaciones siguen de (41). No sustituyen al control de las influencias brutas de [005] ni afirman dispersión puntual uniforme para todo pasado o para toda edad.

**[007] §§1–2, existencia y orden.** El insumo separado aquí es la diferenciabilidad de $g$ en el interior de [003b] §2, que da un único minimizador $r=R(c)$ de $v(r)-cr$. [003] (13) por sí sola no la aporta. Para cada ley espacialmente invariante de gradientes de primer momento finito e independiente de los relojes frescos, las corrientes tienen media finita por independencia del cono y suma de los módulos de las diferencias iniciales en él. Su traslación espacial conserva la media del gradiente. En equilibrio temporal, la compensación da $\mathbb E J_0(t)=t\mathbb E a_0$. Condicionando en los relojes futuros, el máximo sobre los orígenes accesibles es finito y la esperanza de la altura inicial anclada en $i$ es $-ri$. Jensen da $\mathbb E J_0(t)\ge m_r(t)$. En esta parte escribo $j_\nu=\mathbb E_\nu a_0$ para distinguir el flujo de una ley del $j=v(0)$ de la rama plana.

El costo $C_c$ de [007] §1 es al menos $(1-c)\eta_0/2$ si $\eta_0\ge0$ y al menos $(1+c)|\eta_0|/2$ si $\eta_0<0$. Así hay coercividad para $|c|<1$ y $\mathbb E C_c=j_\nu-cr\ge v(r)-cr\ge g(c)$. El redondeo con fase uniforme da gradientes invariantes por traslación y error de altura acotado por uno respecto de la recta en todos los sitios. La composición por máximo mantiene ese error. El promedio de tiempo del costo tiende por tanto a $g(c)$. La coercividad da ajuste en cada coordenada y en el producto por una unión de errores sumables. El semigrupo es de Feller porque con las mismas marcas cada conjunto finito de salidas depende continuamente de sólo finitas entradas casi seguramente. Se puede tomar simultáneamente el evento para todas las coordenadas por numerabilidad. Todo límite de promedios temporales queda estacionario y por truncación del costo tiene esperanza de costo $\le g(c)$. La coercividad da integrabilidad y (37) obliga a igualdad. La convergencia en distribución del costo no negativo junto con la convergencia de medias da integrabilidad uniforme a lo largo de la subsucesión, transmitida a cada módulo de gradiente.

Para dos leyes admisibles en acoplamiento estacionario común, las evoluciones desde los mínimos y máximos coordenados se mantienen por orden debajo y encima de las correspondientes operaciones sobre las evoluciones. La conservación de las medias y la estacionariedad **conjunta** dan igualdad de esperanzas y por tanto igualdad casi segura. Se pasa de racionales a todos los tiempos por continuidad por la derecha, también a los límites por la izquierda. Antes y después de cada marca la suma de los dos campos extremos coincide con la suma de los dos originales en la coordenada que envía la masa. Restando se obtiene la identidad de los cuatro pagos en esa marca. La compensación da (38). Afirmar la misma identidad directamente para cuatro valores locales arbitrarios sería erróneo. Por ejemplo, para los pares $(u,v)=(4,-4),(0,0)$ los pagos suman cinco y los del mínimo y máximo suman ocho. Esto muestra por qué la igualdad en el acoplamiento es esencial.

Para minimizantes en $c_1\le c_2$ la diferencia de costos sumados frente a los mínimos es $-(c_2-c_1)(r_\eta-r_l)$, no positiva. Por (37) ambas leyes extremas minimizan, también si $c_1=c_2$. La unicidad de la pendiente minimizante da $r_l=r_\eta$ y por orden $l=\eta$. Cuando las direcciones coinciden las dos entradas son iguales por simetría. El acoplamiento estacionario existe por ajuste de las marginales fijas y promedios temporales con los mismos relojes. La construcción entera es admisible en el espacio real, así que la minimizante real es entera. No se ha usado unicidad para todas las leyes con una media dada.

**[007] §§3–4.** Los límites de Cesàro del acoplamiento entre la entrada y una copia estacionaria tienen marginales minimizantes y por ende son diagonales. La integrabilidad uniforme anterior permite pasar la primera media de la distancia. La contracción (4) para datos conjuntamente invariantes en espacio la hace no creciente en el tiempo y da (39) sin promediar. Para dos copias independientes al tiempo $-t$, dados los relojes de $(-t,0]$, las coordenadas finales son réplicas independientes condicionadas en esos relojes. El segundo momento de la diferencia de indicadores de un valor entero es dos veces la varianza condicional del indicador en media y se acota por la distancia media entre gradientes. En una realización temporal bilateral estacionaria, obtenida por consistencia de la ley invariante con ventanas sucesivas de relojes independientes, la convergencia de martingalas identifica entonces el campo con una función de los relojes pasados. La elección de versiones trasladadas es posible por numerabilidad. La mezcla espacial sigue por aproximación con eventos de conjuntos finitos de columnas disjuntas al separar los traslados. Para uniformidad en un compacto de direcciones, el acoplamiento ordenado da distancia media $|R(c)-R(c')|$ y las entradas afines o redondeadas con la misma fase son continuas en primera media en cada caja. Truncar el cono a tiempo fijo y aplicar monotonía temporal hacia la función límite cero justifica la uniformidad. En cero, $R(0)=0$ por simetría y diferenciabilidad, de modo que (39) aplicado a las dos coordenadas de $a_0$ da $j_T\to v(0)$. El piso (40) sigue de (7) de [001]. El límite de $j_T$ no es un dato necesario para la cota superior.

**[008] §2, (42).** Si las medias empíricas en ambos semiejes convergen casi seguramente a la misma constante $r$, las desviaciones iniciales máximas respecto de la recta en $[-Dt,Dt]$ son $o(t)$ casi seguramente. La suma de $|\eta_i|+|r|$ en esa caja, dividida por $t$, es uniformemente integrable por truncación término a término y traslación. El mismo control justifica $\mathbb E\eta_0=r$. La caja aleatoria del cono se trata con independencia de los relojes futuros y la cola factorial más allá de $Dt$. Por composición se concluye $\mathbb E J_0(t)/t\to v(r)$. Se recupera la minimización por promedios temporales y (39) da (42). La hipótesis de densidad empírica determinista es material para esta deducción. No se la reemplazó por una simple igualdad de medias.

**[008] §3, (43)–(44).** En volumen finito las dos formas de derivar el semigrupo aplicado a la altura en cero dan (43) al condicionar en todo el pasado. Para un instante determinista $s$, (1) está dominada por $(1+h_{i-1}(s-)+h_{i+1}(s-))\mathbf1_{\{K_i>-\infty\}}$ bajo el plano. Por independencia entre pasado y futuro y suma de accesos $1+2(T-s)$ se pasa en primera media por la suma al agotar las cajas. La actividad final converge en primera media por el cono. Se obtiene (43) para cada $s$ determinista, con el dato inicial en $s=0$. Para su uso integral basta una versión casi en todo punto. La familia de actividades finales es uniformemente integrable por (39) en tiempos grandes y por los conos en tiempo acotado. Las esperanzas condicionales preservan esa propiedad, truncando primero el integrando. No se desprendería de la sola cota de sus medias.

La estimación espacial del buen pasado se obtiene para $s$ grande mediante el acoplamiento de (39), la suma de los errores absolutos en una caja de radio $Du+2$ y el teorema ergódico para la ley mezclante. Se fija primero el umbral de $s$, después se envía $u$ a infinito y al final se reduce el error del acoplamiento. Para $s$ por debajo del umbral la monotonía de las alturas planas y la cola del cono en el umbral fijo permiten la unión en $O(u)$ sitios. Así el control de la probabilidad es uniforme en $s$.

Si $c_*<d\le1$, $d'\in(c_*,d)$ y $v(r)-rd'<v(0)$, se puede tomar $r>0$ por paridad y por la desigualdad estricta. Para $|i|>du$ se tiene $K_i+r|i|\le\max(W_u(r;0),W_u(-r;0))$ en el futuro. Con (9)–(10) esto da la separación requerida frente a $K_0$ con fallo exponencial, para $\epsilon$ suficientemente pequeño. En el pasado bueno $h_i+a_i=\max(h_i+1,h_{i-1},h_{i+1})\le h_0+\epsilon u+1$ para $|i|\le2u$. La diferencia de $4\epsilon u$ entre el control de $K_0$ y el de los otros premios compensa holgadamente ese error. En el pasado malo se usa la integrabilidad uniforme de (43). El fallo del futuro se integra por independencia con las amplitudes previas y (5) sobre $O(u)$ sitios. Para $|i|>2u$ o directamente cuando $d>1$ basta la suma de las colas del alcance de Poisson. Queda (44) con la uniformidad anunciada.

**[008] §4, (45).** A $u$ grande la suma de medias en $2\lfloor du\rfloor+1$ sitios es al menos $(j_T-\epsilon)_+$ por (3) y (44). Jensen y Cauchy dan el cuadrado de esa cota dividido por $2du+1$ en el integrando de (2). La integral desde el umbral fijo hasta $T$, dividida por $\log T$, tiene factor límite $1/(2d)$. Se usa $j_T\to v(0)$ y se envía $\epsilon\downarrow0$ y luego $d\downarrow c_*$. Cuando $c_*=0$ el resultado es divergencia en la escala logarítmica. [009] sólo garantiza $c_*<1$, insuficiente para esa divergencia.

## 7. Recomendación para el artículo

Conservar la disyunción de [008] §1. Para la rama constante usar una sola orientación, los extremos libres de la tira sobre el plano, dos traslados independientes y el conector de §§1–2. Mantener explícitos el paso $N\to\infty$ a $L$ fijo, la unión sobre listas deterministas, la pérdida al condicionar el último conector y el paso de (D7) a la media exacta. Evitar incorporar al artículo dedicado a (41) la construcción de equilibrios, el piso y la refutación completa de la rama constante. Todos ellos tienen objetivos adicionales y añaden dependencias. La nueva prueba exponencial está propuesta y verificada aquí dentro de la auditoría interna. Su versión incorporada al artículo merece cotejo independiente.


### Cotejo del borrador independiente a las 00:31 de Santiago

En la versión de Prueba_varianza_sublineal.md disponible al cerrar, el segmento desde el título de §3.2 hasta el título de §5, ambos incluidos, tiene prefijo SHA-256 500e841d0a59. Corresponde a la nueva prueba exponencial, conservando la ruta desde origen fijo de [006] §2 y la elección de centros hacia delante. Cotejé los dos cambios.

* En (12) del artículo, la minimización de $m_r(\ell)-rc\ell$ se hace en un compacto uniforme por la cota inferior $m_r(\ell)\ge |r|\ell$. Para cada ambiente el máximo afín es finito sobre el cono y sus derivadas laterales son los extremos de los desplazamientos ganadores. Los cocientes incrementales están dominados por la longitud del cono y las derivadas bajo la esperanza encierran $c\ell$. Una moneda con mezcla determinista produce la media prescrita. En el caso de derivadas iguales se elige cualquiera. Al leer las losas a la inversa se consulta cada vez una nueva losa con destino fijado por las ya leídas. Esto da parejas independientes de la misma ley. El momento exponencial uniforme de la longitud dividida por $\ell\ge1$ se obtiene integrando la cola factorial desde un múltiplo grande de $\ell$. De ahí la concentración a tolerancia $\delta b$ mediante Taylor y Markov. Como $b\asymp t^{4/5}$, $k\asymp\sqrt t$ y $\ell=\sqrt t$, el menor de $b^2/(k\ell^2)$ y $b/\ell$ es de orden $t^{1/10}$. El sitio que queda al principio está dentro de $\delta b$ de $cb$, con distancia al origen menor que $(1-\delta)b$ al elegir $\delta$ según el compacto. El tramo fresco inicial accede con fallo exponencial. El costo $O_J(t^{3/4}\sqrt{\log t})$ es $o(t^{4/5})$. Si la conexión de premio suficiente es imposible en el ambiente, todo resultado de las monedas auxiliares fracasa. Así el fallo bajo la ley ordinaria se acota por el fallo bajo la ampliada.
* En §4.1 de ese borrador, a $L$ fijo el error $C_L(NL)^{4/5}$ de (12) es $o(NL)$ y, al multiplicarlo por $\lambda/\sqrt L$, es $o(N)$. Por eso el producto mínimo $e^{-o(N)}$ en §4.2 es válido. Se verifica (14) con el argumento de §4 de este dictamen. La codificación parte de $x_0=0$ y el conteo es el mismo de §1, en sentido directo. En §4.2 las variables $Y,Y',A$ corresponden a $A,A',M$ de §2 de este dictamen. Se obtiene el mismo (D7) con fallo condicional $L^{-10}$ en lugar de $L^{-12}$, lo que no afecta $O(\lambda^2)$. El argumento de interpolación lleva al exponente anunciado en (15). El cotejo de este segmento es favorable y no constituye una revisión del resto del borrador ni un arbitraje externo.

