# 085 · Separación hacia afuera y coste de una sola marca

15 de diciembre de 2026, versión 1 con precisión bibliográfica del 15 de diciembre de 2026. BD bilateral clásico, tasa uno en la recta y adhesión lateral, datos $h_i(0)=-ri$ con $r$ en un compacto $K$ de pendientes interiores. En equilibrio usamos la ley minimizante $\nu^r$. Sitios y tiempos son deterministas, bajo los relojes ordinarios independientes de la entrada. Usamos 001 v2 §§1–4, 004 v1 §3, 007 v2 §3, 010 v2 §2, 013 v2 §1, 032 v1 §3 con el control de perfiles de 081, 053 v1 §§1–2, 077 v1 §1 y 081 v1 §§1–6. El cálculo local usa la adenda B de revisiones/traslacion_vertical.md. La prueba por retroceso de §5 se obtuvo también en la investigación paralela de los contactos para la regla de pares.

El cambio de sentido en 081 permite pasar de una distancia $n$ a $n+1$ pagando una sola marca por término. Obtenemos para $\ell(s)=\log(2+s)$ y $p\ge1$ fijo
$$
 \sup_{T\ge0,\ r\in K}
 \left\|\max_{0\le j\le n}|h_0(T)-h_j(T)-rj|\right\|_p
                       \le C_p\sqrt n\,\ell(n),\qquad n\ge1 .
 \tag{553}
$$
La primera prueba no requiere un insumo de contactos posterior a 081. Damos además un criterio para sustituir $\ell(n)$ por uno. Basta verificar una estimación para **las entradas sin traslación**. La dificultad en esa reducción es que la ganancia podría provenir de un gradiente grande muy alejado de la interfaz.

## 1. Una columna libre

Adoptamos 081 §2 con $a<b$, $n=b-a\ge1$, $F=h_a(T)$, $G=h_b(T)$, $X=G-F+rn$. A tiempo $u$ sea $P_i=H_{u,T}(i,a)$ y $Q_i=H_{u,T}(i,b)$, con los inaccesibles a $-\infty$.
Para un precio $z\in\mathbb R$, ponemos $p_i=P_i$ y $q_i=Q_i+rn-z$. Entre las filas con acceso a algún destino llamaremos A a las de $p_i>q_i$ y B a las demás. Las A preceden a las B por el cruce de caminos. Con $h=h(u)$ definimos
$$
         R= \max\{\max_{i\in{\rm A}}(h_i+p_i),
                       \max_{i\in{\rm B}}(h_{i+1}+q_i)\}.
$$
En el tiempo terminal se tiene $R(T)=F+(X'-z-r)^+$, $X'=h_{b+1}(T)-F+r(n+1)$. En el inicial, $R(0)\le F+(X-z-r)^+$ pues la traslación resta exactamente $r$ en las filas B y se han descartado opciones antes de trasladar.

Usamos $\mathcal D R=\sum_i[R(U_i h,p,q)-R(h,U_i^*p,U_i^*q)]$ como en 081 §3. La igualdad (510) sigue válida por la misma adición de puntos. Sólo cambian las columnas relevantes, contenidas en el soporte de las dos listas y sus vecinos derechos. Si falta una clase, la deriva es cero por cancelación al mismo índice o con diferencia de uno en la suma de incrementos.

Si hay dos clases sean $k$ la última A, $j=k+1$, $e=p_k$, $f=q_j$ y $x=h_k,y=h_j,w=h_{j+1}$. Se admite $f=-\infty$. Sea $R_{\ne i}$ el máximo omitiendo la fila $i$. Escribimos
$$
 \begin{aligned}
      A&=\max(h_{k-1},x+1)+e,& A'&=\max(A,y+e),\\
      B&=\max(w+1,h_{j+2})+f,& B'&=\max(B,y+f).
 \end{aligned}
$$
La letra que designa una clase se usa aquí también para la oferta de su lado. Se tiene
$$
 \begin{aligned}
  \mathcal D R&=\Gamma_1+\Gamma_2,\\
  (\Gamma_1,\Gamma_2)&=
  \begin{cases}
  ((w+f-\max(R_{\ne j},A'))^+,\ (y+f-\max(R,B))^+),&e>f,\\
  ((x+e-\max(R_{\ne k},B'))^+,\ (y+e-\max(R,A))^+),&f\ge e .
  \end{cases}
 \end{aligned}
 \tag{554}
$$
Para verificarlo, los adjuntos en $i<k$ se cancelan con las directas en $i$ y los de $i>j$ con las directas en $i+1$. Cada oferta a una fila vacía la incorpora a la clase transmisora. Quedan las tres directas en $k,j,j+1$ que dan respectivamente $\max(R,A'),R,\max(R,B')$, pues $y$ falta en $R$. Si $e>f$ el adjunto en $k$ descarta $w+f$, pasa $j$ a izquierda y da $\max(R_{\ne j},A')$. El adjunto de $j$ deja $k$ a izquierda y da $\max(R,B)$. Al restar incrementos se obtiene la primera línea de los casos, nula cuando $j$ era vacía. Si $f\ge e$ el adjunto de $j$ pasa $k$ a derecha y da $\max(R_{\ne k},B')$, y el de $k$ deja $j$ a derecha y da $\max(R,A)$. En el empate la fila que recibe las dos ofertas iguales va a B. Así se obtiene la segunda línea.

Si alguno de los términos es positivo, $k,j$ tienen acceso y $P_k+Q_j>P_j+Q_k$. Sea $V_k$ uno más el máximo de los módulos de los gradientes en las aristas de $[k-1,k+3]$. Entonces
$$
 \mathcal D R+|e-f|+|R-x-e|+|R-w-f|\le C V_k .
 \tag{555}
$$
En efecto para $\Gamma_1>0$, si $e>f$ se tiene $R=w+f>y+e$, y si $f\ge e$ se tiene $R=x+e>y+f$. Para $\Gamma_2>0$ se tiene $y+\min(e,f)>R\ge\max(x+e,w+f)$. Estas desigualdades dan todas las cotas.

## 2. Cuatro cobros

Con una entrada ordinaria $\bar h$ usaremos los máximos no decrecientes $M_A,M_B$ de 081 §4, ahora con los precios de §1. Por la conservación de la clase al seguir un óptimo hacia su destino, ambos están acotados por el valor terminal $\max(F,G+rn-z)$ en su propio ambiente. Cuando $e>f$ tomamos el perfil de cobro $\bar h_i=h_{i+1}$. Si $f\ge e$ tomamos $\bar h=h$. La primera sustitución es lícita a corte fijo porque $(h,\bar h)$ se puede realizar como $(\bar h_{i-1},\bar h_i)_i$ a menos de una constante común, con $\bar h$ desde recta y el futuro independiente. Las comparaciones siguientes añaden una sola marca en $u$, con precios $p,q$ del futuro estricto.

* $e>f$, primer término. Añadir en $k$. Antes, el adjunto excluye $j$ de B y las demás filas que siguen en B conservan sus premios. Por tanto $M_B(u-)\le R_{\ne j}$. Después la fila $j$ ofrece $w+f$.
* $e>f$, segundo término. Añadir en $j$. El adjunto mantiene $k$ a izquierda y $M_B(u-)\le\max(R,B)$ por la oferta a $j+1$ y el aumento propio de $j$. Después la altura en $j$ es $\max(y,w+1,h_{j+2})$ y la oferta alcanza $y+f$.
* $f\ge e$, primer término. Añadir en $j$. El adjunto retira $k$ de A, luego $M_A(u-)\le R_{\ne k}$ y después se consigue $x+e$.
* $f\ge e$, segundo término. Añadir en $k$. El adjunto deja $j$ a derecha y $M_A(u-)\le\max(R,A)$. Después la altura en $k$ es $\max(h_{k-1},x+1,y)$ y se alcanza $y+e$.

En cada caso la longitud $\Gamma_i$ se paga con un salto de su máximo ordinario de clase. En el primer término el intervalo pagado termina en $R$, en el segundo termina en $y+\min(e,f)$.

## 3. Integración con truncamiento

Para $p\ge2$ entero par se obtiene
$$
 \int_0^T\!\!\int_{\mathbb R}|z+r|^{p-2}\mathbb E\mathcal D R\,dz\,du
                  \le C_p\ell(T)^2\mathbb E (|X|+\ell(T))^{p-2}.
 \tag{556}
$$
La potencia cero se interpreta como uno. Sea $V$ dos más el máximo de los módulos de los gradientes de $\bar h$ en todas las filas con acceso futuro y sus vecinas hasta distancia cinco. Se tiene $\mathbb P(V>v)\le C(1+T)e^{-c v}$ a corte fijo, por independencia y los conos de los dos destinos, sin incluir todo el intervalo entre ellos si están separados. En cada orientación, con $\bar F,\bar G,\bar X$ las lecturas ordinarias desde $\bar h$ sin marca, $|R-\max(\bar F,\bar G+rn-z)|\le V$ por el corrimiento de una sola columna, con ancla común. Por (555), cuando se contribuye los dos candidatos $\bar h_k+e,\bar h_j+f$ distan a lo sumo $C V$ del máximo ordinario y por ello $|z-\bar X|\le C V$.

A $V>B_0=\lceil C'_p\ell(T)\rceil$ el coste al integrar en precio es $\le C_p V^2(|\bar X|+V)^{p-2}$. Por la cola de $V$ y las normas de $\bar X$ acotadas por $C_p(1+T)$ por los dos conos, el coste en toda la duración es $O_p(1)$ con $C'_p$ grande.
A $V\le B_0$ la inserción de §2 cambia las alturas de la lectura ordinaria en a lo sumo $C B_0$. En la imagen se cumple $|z-X_{\rm nuevo}|\le C_0 B_0$ y toda la longitud cobrada está entre el máximo terminal nuevo menos $C_0B_0$ y el propio máximo, por §2 y (555). Para cada caso de §2 la columna de la marca determina $k$. Se suma en $k$ y se aplica Mecke con una marca, conservando sólo la banda en precio de la imagen y el salto del máximo de clase recortado por debajo en el nivel indicado. En una única realización ordinaria, a $z$ fijo, la suma de longitudes recortadas es $\le C_0B_0$ por monotonía. Todos los términos son no negativos. El coste queda acotado por
$$
       C B_0\mathbb E\int_{|z-X|\le C_0B_0}|z+r|^{p-2}\,dz ,
$$
lo que da (556) incluso en la primera unidad de tiempo.

Por §1 y (510) a $s=z+r$ se tiene
$$
  \mathbb E[(X'-s)^+-(X-s)^+]\le\int_0^T\mathbb E\mathcal D R\,du.
$$
Ambas variables son centradas. Integrando como en 081 §5, restando el término afín a cada variable antes de agotar los intervalos acotados, obtenemos
$$
 \mathbb E|X'|^p-\mathbb E|X|^p
       \le p(p-1)\int_0^T\!\!\int_{\mathbb R}|z+r|^{p-2}
                           \mathbb E\mathcal D R\,dz\,du .
 \tag{557}
$$
A distancia uno el gradiente tiene todos los momentos uniformes por 010 §2. Induciendo en el orden de dos en dos con (556), el último miembro de (557) es $\le C_p n^{(p-2)/2}\ell(T)^p$. La suma en distancias da $\|X\|_p\le C_p\sqrt n\,\ell(T)$.
Con $T_n=(2+n)^{24p}$ se tiene la cota puntual de (553) hasta esa edad. Desde la edad $T_n$ el coste en norma $p$ de comparar el incremento con el de equilibrio es a lo sumo $C_p n T_n^{-1/(24p)}$ por (515) y la interpolación de 081 §6. Así queda la cota a esa edad, en equilibrio y a edades mayores. Para el máximo se aplica la suma diádica de esa misma sección a un orden mayor que $p$ y que dos.

## 4. Un criterio con la entrada original

Usamos aquí la sugerencia de la revisión de contactos de aplicar una función coseno hiperbólico truncada. Seguimos en la recta a tiempo finito. Fijados $a,b,r$ y un entero $N\ge n$, sea
$$
  f_N(x)=\cosh(x/\sqrt N)\quad (|x|\le A N),
 \qquad w_N(x)=\cosh(\min(|x|,A N)/\sqrt N)
$$
con $A$ grande fijo. Se prolonga $f_N$ por las tangentes en los extremos. Es convexa de clase $C^1$, con $f_N''\le w_N/N$ casi en todas partes. Siempre
$$
             w_N(x+y)\le w_N(x)\exp(C_A\sqrt{|y|}),
$$
pues el cambio en el argumento de coseno hiperbólico tiene módulo a lo sumo $\min(|y|,2AN)/\sqrt N$. Escribamos
$$
  M_n=\sup_{s\ge0}\mathbb E f_N(h_b(s)-h_a(s)+rn).
$$
Es finito por la prolongación lineal y los momentos de un gradiente. Se mantiene fijo $N$ al variar $n$ y se usa la invariancia por traslaciones de los incrementos.
Para $j=k+1$ tomemos
$$
 \begin{aligned}
   J_k&=\{P_k,Q_j>-\infty,\ P_k+Q_j>P_j+Q_k\},\\
   B_{k,i}&=\max(P_i-P_k,Q_i-Q_j),\qquad
   W_k=w_N(Q_j-P_k+rn),\\
   \Lambda(Y)&=\int_0^T\mathbb E\sum_k \mathbf1_{J_k}W_k Y_k\,du .
 \end{aligned}
$$
El peso y el evento son del futuro. Escribimos eventos como argumentos para indicar sus indicadores. Definamos los dos déficits
$$
 \begin{aligned}
     D_k&=\max_i(h_i+B_{k,i})-h_k,\\
     D'_k&=\max_i(h_{\iota_k(i)}+B_{k,i})-h_k,\qquad
           \iota_k(i)=i+\mathbf1_{\{i>k\}}.
 \end{aligned}
$$
Introducimos la siguiente hipótesis, con $C_*\ge e^{201}$ y $w(s)=\exp(s/\log^{100}(C_*+s))$, distinta del peso $w_N$,
$$
           \Lambda(D_k\le z)\le C M_n w(z+1)\qquad(z\ge0).
 \tag{558}
$$
Se pide uniformidad en $N,n,T,r$ para $r\in K$, y se admite otra constante fija en el exponente de $w$. El evento de (558) usa la entrada original, sin trasladar alturas de la clase B. De (558) para $A$ fijo suficientemente grande demostraremos, con $d>0$ uniforme,
$$
 \sup_{r\in K,\ T\ge0,\ n\ge1}
 \mathbb E\exp\!\left(\frac d{\sqrt n}
              \max_{0\le j\le n}|h_0(T)-h_j(T)-rj|\right)\le C
 \tag{559}
$$
para la recta y el equilibrio.

## 5. Retroceso y una transmisión

Damos los detalles del argumento ponderado, también útil para la propia verificación de (558). Fijemos $a,b,r,N$ y una cota arbitraria $T_0$ para $T$. Para un $\gamma>0$ con margen en el compacto de pendientes, escribamos
$$
 \begin{aligned}
 B_k^*(u)&=\sup_m(|h_{k+m}(u)-h_k(u)+rm|-\gamma |m|)^+,\\
 \Phi(y)&=\exp(y/\log^{20}(C_*+y)),\\
 \mathcal A&=1+\sup_{T\le T_0,\ z\ge0}
          \frac{\Lambda(D'_k\le z)}{M_n w(z+1)},\\
 \mathcal A_*&=1+\sup_{T\le T_0,\ z\ge0}
        \frac{\Lambda(\mathbf1_{\{D'_k\le z\}}\Phi(B_k^*(u)))}{M_n w(z+1)} .
 \end{aligned}
$$
Son finitas por el cono, el peso acotado a $N$ fijo, la independencia del perfil y el futuro a corte fijo y (72). Las dos funciones exponenciales son submultiplicativas y crecientes en el semieje positivo. Para cada constante fija $C$, $w(Cy)=\exp(o(y))$ y $\sum_{m\ge0}w(Cm)/\Phi(m)<\infty$.

**Retirar un tramo.** Si $E$ tiene probabilidad condicional $\le\delta$ dados el futuro estricto desde $u$ y el pasado hasta $u-L$, con $L\ge1$ y $u\ge L$, entonces
$$
       \Lambda(D'_k\le z,E,u\ge L)
                \le C\mathcal A_* M_n w(z+1) w(C L)\sqrt\delta .
$$
En efecto, si todas las listas que llegan a $k$ en esas $L$ unidades tienen largo $\le a_0$, la ganancia de $h_k$ en ellas es $\le C a_0+B_k^*(u-L)$.
Por monotonía de todas las alturas, el déficit trasladado con las mismas listas futuras y el perfil de $u-L$ es entonces $\le z+C a_0+B_k^*(u-L)$. En la primera clase tomamos $a_0=\lceil C_0L\rceil$ y en las siguientes duplicamos, exigiendo largo máximo mayor que la mitad de la nueva cota. La probabilidad condicional junto con $E$ es $\le\sqrt\delta$ en la primera y $\le C\sqrt\delta e^{-c a_0}$ en las demás por 001 §1. El peso y los precios no cambian al retirar el tramo. El perfil anterior tiene la ley de la recta a edad $u-L$, así se integra con duración total $T-L$, haciendo $u'=u-L$. Al separar $B_k^*(u-L)\in[m,m+1)$, la condición anterior cuesta a lo sumo
$$
   \mathcal A_* M_n \sum_{m\ge0}
         \frac{w(z+C a_0+m+2)}{\Phi(m)}
       \le C\mathcal A_* M_n w(z+1)w(C a_0).
$$
Sumar las clases da la afirmación.

Para $u<L$ y $E$ con la misma cota condicional dado el futuro usamos las listas hasta el tiempo inicial. De largo $\le a_0$ se sigue $D^0_k\le z+C(1+a_0)$, donde $D^0_k$ es el déficit sin traslación en el perfil de edad cero para ese mismo futuro. En efecto el traslado de la recta cuesta a lo sumo $|r|$. Para todo $z'\ge0$ se tiene a futuro fijo
$$
        \sum_k\mathbf1_{J_k,D^0_k\le z'}W_k
            \le C(1+z') e^{C\sqrt{1+z'}} w_N(X^0),
$$
donde $X^0$ es la lectura compensada de la pareja desde esa recta, de ley marginal a tiempo $T-u$.
Para comprobarlo, escribamos $F^0,G^0$ para las dos alturas.
$F^0-P_k-h_k(0)$ y $G^0-Q_j-h_k(0)$ están en $[-|r|,z']$. Además por $J_k$ hay un entero $m$ en $[Q_k-P_k,Q_j-P_j)$ dentro de $C(1+z')$ de $Q_j-P_k$, pues los precios excedentes $Q_k-Q_j$ y $P_j-P_k$ son $\le z'+|r|$. Se admiten extremos infinitos. Así $|m-(G^0-F^0)|\le C(1+z')$ y $|X^0-(Q_j-P_k+rn)|\le C(1+z')$. Para el precio relativo $z-rn=m+1/2$ las filas $k,j$ son A y B respectivamente, por la integralidad de los umbrales finitos. Por el orden de clases cada $m$ sólo admite una arista. Esto da el conteo y el peso. Integrando las clases de longitud como antes y absorbiendo $L$ y los factores de orden $e^{C\sqrt{1+z+L}}$ en los pesos, obtenemos la misma cota de retroceso para $u<L$, incluso con $\mathcal A_*$ reemplazado por uno. Basta usar $\sup_{x\ge0}(1+x)^b e^{C\sqrt x}/w(x)<\infty$ para todo $b$ fijo.

**Testigos de la envolvente.** Para $a\ge0$, por el mismo mecanismo de 053 §2 con escalas distintas se obtiene
$$
 \Lambda(D'_k\le z,u\ge a,B_k^*(u-a)>x)
       \le C\mathcal A_* M_n w(z+1)w(C(1+a))e^{-c x}.
$$
Detallamos por qué el coste en duración no agota la ganancia exponencial. Para $x$ grande, $m\ne0$, sea $d=\lceil x+|m|\rceil$. Se consideran edades $s_i=2^i d$ con rectas de precios auxiliares $r+\gamma/(4(i+1))$ para el signo superior de las sumas de gradientes y las de precio $r-\gamma/(4(i+1))$ para la cota inferior. Se reduce $\gamma$ para dejar margen en $K$ ampliado.
Por (184) de 032 v1 §3, ahora disponible por 081 sin excluir precio cero, la diferencia simétrica de $v$ entre dos precios consecutivos, respecto de su punto medio, es al menos $c(i+1)^{-8}$. Se usa la separación $\asymp(i+1)^{-2}$ y se debilita la potencia tres con logaritmos a potencia cuatro. Rige también al reemplazar el segundo precio por $r$ por convexidad.

Por (23) de 004 v1 §3, la comparación consecutiva para un gradiente entre los horizontes $s_i$ y $s_{i+1}$ falla con probabilidad a lo sumo
$$
                C(1+s_i)^C e^{-c s_i/(i+1)^{16}}.
$$
En efecto se usa tolerancia $c' s_i/(i+1)^8$ en los dos pisos de precio propio, los techos del prefijo para el dato más antiguo y el techo de precio medio en el último intervalo. La ventaja de desplazamiento supera una unidad para $d$ grande, y el exponente se sigue de (9) porque $s_{i+1}=2s_i$. En la última comparación se usa $r$ al horizonte real, si éste está entre $s_i$ y $s_{i+1}$. El argumento de 013 §1 suma los $|m|$ gradientes, y para el horizonte inicial $d$ o la edad real menor basta la concentración de la diferencia de dos alturas compensadas a tolerancia proporcional a $d$, por (8). Son pruebas de relojes de duración $\le 2s_i$ y de probabilidad inicial $\le Ce^{-c d}$ o la indicada en la comparación.

Aplicamos el retroceso con $L=a+2s_i$ o $a+d$, usando la versión de edad corta si corresponde. El coste $w(C s_i)$ y los polinomios se absorben en la exponencial pues $\log(C_*+s_i)\ge c'(i+1)$ y $s_i/(i+1)^{16}\ge c''2^{i/2}d$. Para índices acotados y $d\to\infty$ se usa también $\log w(C s_i)=o(s_i)$.
Sumando los índices, signos y desplazamientos queda la cota de la envolvente. A $a=0$ integramos contra $\Phi'(x)$ desde $x_0$ tan grande que el factor de $\mathcal A_*$ en la cola sea $\le1/2$. El resto cuesta $\mathcal A\Phi(x_0)$ y resulta $\mathcal A_*\le C\mathcal A$.

**La transmisión.** Tomemos $L$ fijo grande y $u\ge L$. Consideramos $D'_k\le z$ y los mismos precios futuros aplicados al perfil de $u-L$. Elegimos el menor ganador $i$ del máximo **sin** traslado en ese perfil. El índice depende sólo del pasado hasta $u-L$ y del futuro posterior a $u$. Si $i\le k$, su oferta se conserva o mejora en el máximo trasladado de $u$. Si $i>k$, basta que haya una marca en $i+1$ durante el tramo de longitud $L$ para que $h_{i+1}(u)\ge h_i(u-L)$. La probabilidad condicional de fallo es a lo sumo $e^{-L}$. Además pedimos largo máximo de las listas hacia $k$ en ese tramo $\le C_0 L$ y $B_k^*(u-L)\le L$. Por el retroceso y la cota de la envolvente, los tres fallos juntos, por unión, cuestan
$$
              \le C\mathcal A M_n w(z+1) w(C L)e^{-cL}.
$$
En éxito el déficit no trasladado del perfil anterior es $\le z+C L$. Integrando con duración $T-L$ se paga por (558) a lo sumo $C_L M_n w(z+1)$. También vale este coste para $u<L$ por la cuenta de edad corta. Elegimos $L$ tan grande que el coeficiente de $\mathcal A$ tras dividir sea $\le1/2$. Tomar el supremo prueba $\mathcal A\le C$, independientemente de $T_0$.

## 6. Cierre de momentos exponenciales

En (555), cuando hay contribución con interfaz $k$, se tiene
$$
            |z-(Q_j-P_k+rn)|\le C V_k,\qquad D'_k\le C V_k .
$$
La primera desigualdad es la cota de $|e-f|$. Para la segunda, al restar respectivamente $e$ y $f$ en ambas ofertas de cada fila, cambiar el máximo de ellas por el máximo normalizado cuesta a lo sumo $|e-f|$ después de descontar $e$. Las filas a derecha usan exactamente la aplicación $\iota_k$ por el orden de las clases. La cota de $|R-x-e|$ concluye.

Para $m\le V_k<m+1$, al integrar el precio, la longitud posible y la deriva son a lo sumo $C(m+1)$ cada una. El peso $w_N(z+r)$ cuesta $\le W_k\exp(C\sqrt{m+1})$. Por §5 y $V_k\le C(1+B_k^*(u))$, la medida $\Lambda$ de $D'_k\le C(m+1)$ en esta clase está acotada por $C M_n w(C'(m+1))e^{-c m}$. La serie resultante converge. En particular
$$
          \int_0^T\!\!\int_{\mathbb R}w_N(z+r)\,
                 \mathbb E\mathcal D R\,dz\,du\le C M_n.
$$
La integración de §3 con $f_N''(s)$ como peso da ahora
$$
                \mathbb E f_N(X')\le\mathbb E f_N(X)+C M_n/N
$$
por la fórmula integral de Taylor y el centrado. Así $M_{n+1}\le(1+C/N)M_n$ hasta la distancia $N$. El primer término es acotado independientemente de $N$ por $f_N\le\cosh(x/\sqrt N)$, la cola exponencial de un gradiente para $N$ grande y la prolongación lineal para los $N$ restantes. Obtenemos $M_N\le C$.
A distancia $N$, en $|X|\le A N$ esto controla $\exp(|X|/\sqrt N)$. En $|X|>A N$ se usa (72), con $A$ mayor que el doble de la pendiente de tolerancia, para controlar $\exp(d |X|/\sqrt N)$ con $d$ pequeño. Esa misma cota puntual pasa al equilibrio por (515) a distancia fija y Fatou a lo largo de una subsucesión.

Para obtener (559) extendemos $n$ hasta la potencia de dos siguiente $n_0$. Por el control puntual, en la partición de paso $2^{-i}n_0$ la probabilidad de que algún incremento compensado supere en módulo $(v+C_0 i)\sqrt{2^{-i}n_0}$ es $\le C2^i e^{-d(v+C_0 i)}$. Tomando $d C_0>2$, la suma cuesta $C'e^{-d v}$. Fuera de ese fallo todo prefijo tiene módulo $\le C''(1+v)\sqrt n$ por suma geométrica. Integrar con exponente menor prueba (559). La estimación (558) es el único insumo pendiente en esta implicación.
