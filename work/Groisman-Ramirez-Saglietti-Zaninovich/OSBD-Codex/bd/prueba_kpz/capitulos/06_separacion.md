# 06 · Una columna libre entre dos destinos

## 1. Qué cambia al aumentar la distancia

El objetivo espacial es una cota de orden raíz sin pérdidas, uniforme en las edades. Primero permitiremos un logaritmo de la edad. Obtendremos los dos controles con la misma cuenta local. Cambia la manera de elegir y de pagar los gradientes que aparecen en ella.

Tomamos dos destinos enteros $a<b$ a tiempo $T$, con $n=b-a$, en la evolución desde la recta de precio $r$. Sean $F=h_a(T)$, $G=h_b(T)$ y $X_n=G-F+rn$. En $X_{n+1}$ se conserva $a$ y se incrementa $b$. Ambas variables están centradas. Para $0\le u\le T$ y un parámetro $z\in\mathbb R$ escribimos
$$
   P_i=H_{u,T}(i,a),\quad Q_i=H_{u,T}(i,b),\quad
   p_i=P_i,\qquad q_i=Q_i+rn-z .
$$
Llamamos filas a los sitios en el corte $u$. Entre las que tienen acceso a algún destino, las de clase A satisfacen $p_i>q_i$, las de clase B, $p_i\le q_i$. Por (1.4) toda A precede a toda B. Se dejan sin clase las filas vacías. Con $h=h(u)$ ponemos
$$
         R_z(u)=R(h,p,q)=
      \max\{\max_{i\in{\rm A}}(h_i+p_i),
                           \max_{i\in{\rm B}}(h_{i+1}+q_i)\}.
 \tag{6.1}
$$
Aquí $R$ aplicado a tres perfiles designa sólo ese máximo. Al final $R_z(T)=F+(X_{n+1}-z-r)^+$. Al comienzo $R_z(0)\le F+(X_n-z-r)^+$, pues se descartan opciones y el cambio de sitio en las B resta exactamente $r$.

Denotemos por $U_i$ la actualización (1.1) y por $U_i^*$ la operación adjunta sobre las ofertas futuras, que suma uno en $i$ y envía a ambos vecinos el valor anterior en $i$ por máximo. Escribimos
$$
 \begin{aligned}
     \mathcal D R&=\sum_i [R(U_i h,p,q)-R(h,U_i^*p,U_i^*q)],\\
     \mathbb E[R_z(T)-R_z(0)]&=\int_0^T\mathbb E\mathcal D R\,du .
 \end{aligned}
 \tag{6.2}
$$
Al adelantar el corte a través de una marca, la marca sale del futuro y entra en el pasado. Sumamos los saltos y usamos (1.5). En cada realización bastan los dos conos retrospectivos ampliados una columna. A corte fijo la respuesta a una inserción se anula salvo en el soporte futuro y sus vecinos derechos. Para la integrabilidad absoluta se ancla el perfil en $a$ y se acotan las alturas pertinentes por sumas de módulos de gradientes, independientes del radio del cono futuro y de primer momento acotado. Los premios y el radio tienen todos los momentos por (1.2). Esto basta también uniformemente en $z$ acotado a $n,T$ fijos.


## 2. La identidad local

**Lema 10.** Si falta una clase, $\mathcal D R=0$. De otro modo sean $k$ la última A, $j=k+1$, $e=p_k$, $f=q_j$, con $f=-\infty$ en una fila vacía, y sea $R_{\ne i}$ el máximo de (6.1) omitiendo la fila $i$. Escribamos $x=h_k$, $y=h_j$, $w=h_{j+1}$ y
$$
 \begin{aligned}
       A&=\max(h_{k-1},x+1)+e,\quad&A'&=\max(A,y+e),\\
       B&=\max(w+1,h_{j+2})+f,&B'&=\max(B,y+f).
 \end{aligned}
$$
Entonces $\mathcal D R=\Gamma_1+\Gamma_2$, donde
$$
 \begin{aligned}
   e>f:\quad &\Gamma_1=(w+f-\max(R_{\ne j},A'))^+,\quad
             \Gamma_2=(y+f-\max(R,B))^+,\\
   e\le f:\quad &\Gamma_1=(x+e-\max(R_{\ne k},B'))^+,\quad
             \Gamma_2=(y+e-\max(R,A))^+ .
 \end{aligned}
 \tag{6.3}
$$

**Demostración.** Restemos $R$ en cada uno de los dos términos de la suma de (6.2). Una oferta enviada a una fila de igual clase o vacía produce el mismo cambio que la actualización directa en la columna correspondiente, trasladada una unidad en la clase B. Esto da cancelación completa para una sola clase. Con ambas clases, se cancelan las adjuntas a izquierda de $k$ con las directas de igual índice y las de la derecha de $j$ con las directas una columna más allá. En $k,j,j+1$ las directas dan los valores $\max(R,A'),R,\max(R,B')$ pues falta la altura $y$.

Si $e>f$ la adjunta en $k$ incorpora $j$ a izquierda y da $\max(R_{\ne j},A')$. La adjunta en $j$ mantiene $k$ a izquierda y da $\max(R,B)$. Para $f\ge e$ la adjunta en $j$ envía $k$ a derecha y da $\max(R_{\ne k},B')$. La de $k$ deja $j$ a derecha y da $\max(R,A)$. En caso de igualdad se usó la asignación de empates a B. Restando los incrementos resulta (6.3).

Si $\mathcal D R>0$, ambas filas tienen acceso, $P_k+Q_j>P_j+Q_k$ y, con $V_k$ igual a uno más el máximo de los módulos de gradientes entre $k-1$ y $k+3$,
$$
       \mathcal D R+|e-f|+|R-x-e|+|R-w-f|\le C V_k .
 \tag{6.4}
$$
Para $\Gamma_1>0$ vale $R=w+f>y+e$ si $e>f$ y $R=x+e>y+f$ en el otro caso. Para $\Gamma_2>0$ vale $y+\min(e,f)>R\ge\max(x+e,w+f)$. Estas comparaciones dan todas las cotas.

En particular para toda función convexa $g_0$ con derivada absolutamente continua y segunda derivada acotada de soporte compacto se obtiene
$$
 \mathbb E g_0(X_{n+1})-\mathbb E g_0(X_n)
     \le \int_0^T\!\!\int_{\mathbb R}g_0''(z+r)\mathbb E\mathcal D R\,dz\,du .
 \tag{6.5}
$$
En efecto salvo una función afín integramos $(x-s)^+$ contra $g_0''(s)\,ds$ y usamos §1 con $s=z+r$.

## 3. Medir el aporte con una marca

Volvamos al máximo ordinario en que cada fila usa su propia altura $\bar h_i$ de un perfil que evoluciona según (1.1). Sean $M_{\rm A}(u),M_{\rm B}(u)$ los máximos sobre las respectivas clases con los correspondientes premios $p_i,q_i$, con $-\infty$ en vacío.

Ambos son no decrecientes al avanzar el corte. En efecto, al seguir una continuación óptima hasta el destino propio se conserva la clase. Una comparación contraria en el corte siguiente se transmitiría al primero anteponiendo el prefijo usado, incluso en caso de empate por la convención de clase. La altura en el corte siguiente es al menos la obtenida siguiendo ese prefijo. Esto vale también a ambos lados de una marca. En particular los dos máximos están bajo el máximo terminal ordinario.

Para cobrar el valor de cada $\Gamma_i$ usamos un ambiente con una marca añadida en $u$ y los mismos precios del futuro estricto. Si $e>f$ tomamos $\bar h_i=h_{i+1}$ antes de la inserción y si $f\ge e$ tomamos $\bar h=h$. En cada caso por separado se dispone a tiempo fijo, salvo una constante vertical, de la ley ordinaria antes de añadir, pues se puede trasladar todo el pasado una columna independientemente del futuro. Las dos orientaciones se tratan como dos integrales distintas con su restricción correspondiente.

* Si $e>f$, para $\Gamma_1$ añadimos en $k$. La operación adjunta excluye $j$ de B, de modo que antes $M_{\rm B}(u-)\le R_{\ne j}$. Después, la oferta en $j$ alcanza $w+f$. Para $\Gamma_2$ añadimos en $j$. Antes $M_{\rm B}(u-)\le\max(R,B)$ por el incremento propio y la transmisión a $j+1$, conservando $k$ a izquierda. Después en $j$ se alcanza $y+f$.
* Si $f\ge e$, para $\Gamma_1$ añadimos en $j$. La adjunta retira $k$ de A, así que $M_{\rm A}(u-)\le R_{\ne k}$. Después en $k$ se alcanza $x+e$. Para $\Gamma_2$ añadimos en $k$. Antes $M_{\rm A}(u-)\le\max(R,A)$ al conservar $j$ a derecha. Después en $k$ se alcanza $y+e$.

Por (6.3) cada término positivo se paga con un intervalo del salto del máximo de clase. El intervalo puede terminar en $R$ para el primero y en $y+\min(e,f)$ para el segundo.


## 4. Control a edad finita

**Proposición 11.** Con $\ell(T)=\log(2+T)$, para todo $N\ge1$ entero y toda $y\ge1$,
$$
        \mathbb P\{|X_N|\ge C\sqrt{Ny}(\ell(T)+y)\}\le C e^{-d y}.
 \tag{6.6}
$$
En particular $\|X_N\|_p\le C\sqrt{Np}(\ell(T)+p)$ para $p\ge1$, por integración.

Consideremos $1\le y\le N$. Tomamos $B_0=K(\ell(T)+y)$ y $\theta=\alpha\sqrt{y/N}/B_0$ con $K$ grande y $0<\alpha\le1$ pequeño. Sea $g_0(x)=\cosh(\theta x)$ para $|\theta x|\le y$, prolongada por las tangentes en los extremos, y $\psi(x)=\cosh(\min(|\theta x|,y))$. Así
$$
       1\le\psi\le\min(g_0,e^y),\quad g_0''\le\theta^2\psi,\quad
                        \psi(x+t)\le\psi(x)e^{\theta|t|},
$$
con la derivada segunda interpretada casi por doquier. Para $1\le n<N$ probaremos
$$
 \int_0^T\!\!\int_{\mathbb R}\psi(z+r)\mathbb E\mathcal D R\,dz\,du
                       \le C B_0^2\mathbb E g_0(X_n).
 \tag{6.7}
$$

A corte fijo y por orientación, sea $V$ dos más el máximo de los módulos de los gradientes de $\bar h$ en las filas viables y sus vecinas hasta distancia cinco. Se tiene $\mathbb P(V>b')\le C(1+T)e^{-c b'}$ por (5.1) y el número esperado de esas filas, determinado por el alcance desde ambos destinos en el futuro independiente. Al contribuir, $V_k\le V$ y $|z-\bar X_n|\le C V$, siendo $\bar X_n$ la lectura compensada en ese ambiente sin marca añadida. En efecto, cada altura de (6.1) cambia en a lo sumo $V$ al volver al máximo ordinario, y por (6.4) las dos ofertas centrales quedan a distancia $C V$ de ese máximo. Así para $V>B_0$ el coste total es a lo sumo
$$
           C e^y T(1+T)(1+B_0)^2 e^{-c B_0}\le C
$$
eligiendo $K$ grande, pues longitud en precio y contribución están ambas acotadas por $C V$.


Si $V\le B_0$, en la imagen de cada una de las cuatro inserciones del §3 el premio de cualquier lectura aumenta en a lo sumo $C B_0$ por (1.3). Denotando por $X$ la lectura compensada de la imagen, se tiene $|z-X|\le C B_0$ y el intervalo pagado está contenido en la banda de largo $C B_0$ bajo el máximo terminal ordinario de esa imagen, por (6.4). Usamos (1.5) en cada caso. La marca de la imagen determina $k$ y sólo conservamos la condición en $z$ y la longitud del salto de la clase indicada dentro de la banda. A $z$ fijo la suma de esas longitudes en todas las marcas de una realización ordinaria no supera $C B_0$ por monotonía. Además $\psi(z+r)\le C\psi(X)$ en el intervalo permitido porque $\theta B_0\le1$. Integrando en ese intervalo y en la ley ordinaria resulta (6.7).

Por (6.5) queda $\mathbb E g_0(X_{n+1})\le(1+C\theta^2 B_0^2)\mathbb E g_0(X_n)$. En distancia uno se usa (5.1) y $\theta\le1/K$. Obtenemos $\mathbb E g_0(X_N)\le C e^{C\alpha^2 y}\le C e^{y/2}$ al elegir $\alpha$ pequeño. Para $|X_N|\ge y/\theta$ se tiene $g_0(X_N)\ge e^y/2$. Cuando $y>N$ basta (5.1) directamente al nivel $C(N+y)$. Queda probado (6.6).

