# Extracción del logaritmo con extremos variables

**14 de diciembre de 2026. Objetivo A.** Extraemos la parte singular de [301, (10)]. El resultado permite sumar todas las vueltas incluso cuando las funciones a ambos lados del puente son distintas.

## 1. Una medida simétrica

Con $U=A,B$ y las convenciones de [301] escribimos
$$
   W_U(t,x;m,n)=q^m h_{\bar U}(m)h_{\bar U}(n) K_{U\bar U}(m,n;t),
   \qquad \mathcal W_U(x)=\int_0^\infty W_U(t,x)\,dt .
$$
El símbolo $W_U$ se refiere sólo al núcleo de esta nota. Se trata de una masa simétrica en $m,n$ por [297, (1)], de masa total $D_U(t,x)$ en [298], con integral de la masa $I_U(x)$. Incluimos el origen. La norma $|\cdot|_1$ suma los valores absolutos de todas las entradas en los dos índices. Sea $w(m)=(1+m)^{-1/4}$. Entonces
$$
\begin{aligned}
   |\mathcal W_U(x)-\mathcal W_U(0)|_1
      &\le C x\log(2/x),\\
 \left|w(m)\left(\mathcal W_U(x)-\mathcal W_U(0)
                       -x\int_0^\infty\partial_x W_U(t,0)\,dt\right)\right|_1
      &\le C x^{1+1/256}.                                        \tag{1}
\end{aligned}
$$
El peso multiplica cada fila y puede sustituirse por $w(n)$. La integral de la derivada en la segunda línea converge absolutamente **con** ese peso.

En efecto por [300, (6)] y $h_U h_{\bar U}=1+m$ cada marginal está acotada, para $t\ge1$, por
$$
          C(1+m)q^m t^{-3/2}(t^{-1/16}+x^{1/8}).
$$
Partimos en $m\le L$ con $L=\min(t^{1/64},x^{-1/32})$ y el complemento. En el primer tramo usamos esa cota y en el segundo [298, (2)] y el peso $\le L^{-1/4}$. Queda
$$
          |w(m)W_U(t,x)|_1
                     \le Ct^{-3/2}(t^{-1/256}+x^{1/128}).           \tag{2}
$$

Necesitamos también cotas antes de sumar los valores de $n$. Para $b=1,2$, $t\ge1$, $x\sqrt t\le1$ se tiene
$$
 \begin{aligned}
    |\partial_x^b W_U(t,x)|_1 &\le C t^{b/2-3/2},\\
    |w(m)\partial_x^b W_U(t,x)|_1 &\le C t^{b/2-3/2-1/512}.
 \end{aligned}                                                    \tag{3}
$$
En el caso $A$ retenemos todos los índices de [297, (3)]. En el caso $B$ se puede desintegrar cada término de [297, (4)] según el valor de $y(t)=n$ sin introducir ninguna dependencia adicional en $x$. A $c,m,w$ fijos allí, los totales de $P,E,N$ son $c,m+c,w$ y la ley condicional del orden y los tiempos, con las restricciones de supervivencia y de llegada, no depende de las tasas. El reloj $N'$ es independiente de tasa uno. Así se conservan los multiplicadores de derivación incluso cuando hay peso en el valor final.

Más precisamente sea $\mathcal M$ la medida positiva de los sumandos conservando los índices auxiliares, con $m,n$ como proyecciones. Los multiplicadores de las derivadas de primer y segundo orden son
$$
        P_1=J/\mu-2t,\quad P_2=P_1^2-J/\mu^2,\qquad
        J_A=2c-m-n,\quad J_B=2c .
$$
Entonces $\int |P_b|^2 d\mathcal M\le Ct^{b-3/2}$ en el rango indicado. En $A$ se repite la mayoración de [298, §1] insertando $(\sqrt t+|c-\mu t|+1+v)^{2b}$ allí con $m,n\le v$, de costo $O(t^b)$ por los mismos momentos centrados. En $B$ basta el peso $(\sqrt t+|c-\mu t|)^{2b}$. Cauchy–Schwarz con [298, (2)] o (2) de esta nota y $w^2\le w$ da (3). Se justifica también la diferenciación en norma en cada compacto de tiempos, con cotas constantes en $t\le1$, por los mayorantes factoriales de [298, §1].

Integrando la primera cota de (3) para $b=1$ hasta $x^{-2}$ y pagando las dos colas por [298, (2)] se obtiene la primera línea de (1). Taylor con la segunda cota de (3) y $b=2$ hasta $x^{-2}$ cuesta $C x^{1+1/256}$. La cola lineal se controla a ese mismo orden por (3) a $x=0$. La de los valores en $x$ y cero cuesta $O(x^{1+1/128})$ por (2). Esto prueba (1).

## 2. Productos y series absolutamente convergentes

Supongamos que las funciones $f(x,m),g(x,n)$ cumplen [301, (2)–(3)] en peso uno. Escribimos $f_0=f(0,\cdot)$, $g_0=g(0,\cdot)$ y $\gamma=f^\infty g^\infty$. En esta sección $g_0$ designa una función. Definimos
$$
 \begin{aligned}
        a(m,n)&= f_0(m)g_0(n)-\gamma,\\
        b(m,n)&= f^{[1]}(m)g_0(n)+f_0(m)g^{[1]}(n),\\
        J(x)&=\sum_{m,n}\mathcal W_U(x;m,n) f(x,m)g(x,n).
 \end{aligned}
$$
Ponemos $\delta=1/1000$ como en [298]. Entonces
$$
\begin{aligned}
 J(x)&=J(0)+2d_U\gamma\,x\log(1/x)+J^{\rm lin}x
                                      +O(C_f C_g x^{1+\delta}),\\
 J^{\rm lin}
   &=\gamma e_U+
           \int_0^\infty\sum_{m,n}
          \left(a(m,n)\partial_x W_U(t,0;m,n)+b(m,n)W_U(t,0;m,n)\right)dt .
\end{aligned}                                                     \tag{4}
$$
En efecto $|a|\le C C_f C_g(w(m)+w(n))$ y $|b|\le C C_f C_g$. Las variaciones de $f,g$ de orden superior al lineal se pagan en la norma de supremo por [301, (2)] y la masa total acotada. Para el término de $b$ se puede usar la medida en cero, a costo $O(C_f C_g x^2\log(2/x))$ por (1). Para el de $a$ se aplica la segunda línea de (1) en las dos coordenadas. Queda $\gamma$ multiplicada por $I_U(x)$ y se usa [298, (1)]. Las integrales de (4) convergen absolutamente y $|J(0)|+|J^{\rm lin}|\le C C_f C_g$.

## 3. La discrepancia de una cara

Con $v$ como en [301, §4], $k\ge1$ y las probabilidades (1) de [299], sea
$$
   S_{U,k}(x;v)=\sum_{m\ge0}q^m(m+1)v(x,m)\Delta_{U,k}(m).
$$
La siguiente expansión incluye funciones $v$ que cambian con $x$. Con $\psi_k,\alpha_k$ de [301, §4],
$$
\boxed{\begin{aligned}
 S_{U,k}(x;v)
   ={}& S_{U,k}(0;v)+2d_U v^\infty\psi_k\alpha_k\,x\log(1/x)\\
      &+ B_{U,k}(v)x+O(C_v e^{-d k} x^{1+\delta}) .
\end{aligned}}                                                    \tag{5}
$$
Además $|S_{U,k}(0;v)|+|B_{U,k}(v)|\le C C_v e^{-dk}$. En efecto en el último término de [301, (10)] se aplica (4) a $f=\Xi/h_{\bar U}$ y $g=\Psi/h_{\bar U}$. La tabla (9) de esa nota da los límites respectivos $v^\infty\psi_k,\alpha_k$. El producto de sus dos constantes se acota por $C C_v e^{-dk}$ reduciendo $d$. Los otros dos términos de [301, (10)] tienen expansión ordinaria por el final de esa nota. Su primera variación sumada a $J^{\rm lin}$ define $B_{U,k}(v)$.

En cero la serie original y el traslado de las matrices siguen siendo válidos. En efecto para $v=1$ todas las series son de términos no negativos y (4) y los términos localizados las acotan, de modo que el traslado por Tonelli es válido también en cero. Esto cubre $v$ general por dominación. Se extiende (5) a $k=0$ tomando $S_{U,0}=B_{U,0}=\alpha_0=0$. $\square$
