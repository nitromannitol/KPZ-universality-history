# Aproximación local del cambio de una cara al imponer visitas

**13 de diciembre de 2026.** Estudiamos la diferencia mixta de [117, (6)]. Se comparan dos perfiles en un mismo corte. El cambio de uno de ellos se aproxima por constantes en celdas. Se controla el error sólo cuando el otro perfil detecta el cambio. Esta nota usa [119], [04, §3], [06, (3)], [07, (MC3)] y [08, §§2–4] con [113]. La cancelación en la esperanza se tratará por separado.

## 1. Escalas y funcional

Sean $\lambda\asymp\ell$, $M\asymp\ell^{1+\tau}$, $\tau=24\cdot10^{-6}$ y $b=\lceil\ell^d\rceil$, $d=50\cdot10^{-6}$. En una caja determinista de $M$ filas de Poisson independientes de tasa uno y duración $T=M\lambda$ tomamos dos conjuntos de filas $A,B$ y una frontera $f$ tras $f$ filas, todos deterministas. La frontera tiene márgenes de proporción fija en la caja. Pedimos
$$
 \max A\le f-4m,\qquad \min B\ge f+4m,\qquad
 m=\lfloor\ell^{0.996}\rfloor,\qquad r=\lfloor\ell^{0.966}\rfloor.
$$
Los conjuntos vacíos dan interacción cero y se omiten. Con $w_h=\ell h^{2/3}$, $s_h=\sqrt{w_h}$, definimos
$$
           l=w_r\ell^{-0.03},\qquad u=l\ell^{-0.012}.
$$
Como en [119], $K$ permite polilogaritmos y se pueden pedir fallos de cualquier potencia al establecer la regularidad simultánea. Para distinguir la pendiente de la escala se usa $\beta_\lambda=1+\lambda^{-1/2}$.

Sean $C(z),F(z)$ los libres hasta y desde la frontera $f$ al tiempo $z$, y $C_A(z),F_B(z)$ las mismas funciones exigiendo las visitas indicadas en cada cara, con $-\infty$ en inviabilidad. Los cortes $z$ recorren todo el intervalo $[0,T]$ con sus dos lados en las marcas. Equivalentemente se consideran las dos versiones de corte en todo punto, haya o no marca. Para perfiles auxiliares usamos las mismas versiones en saltos deterministas. Escribimos
$$
    F^b=\max(F_B,F-b),\qquad
    \Phi(Y)=\sup_z(Y(z)+F(z))-\sup_z(Y(z)+F^b(z)).
$$
Se tiene $0\le\Phi(Y)\le b$ para todo $Y$ acotado real. Ponemos $L=\sup(C+F)$. Llamamos relevante a un corte con $C(z)+F(z)\ge L-20b$. En cada máximo que define $\Phi(C+v)$ con $|v|\le b$ sólo importan los cortes relevantes.

Salvo excepción arbitraria, todos ellos verifican $|z-f\lambda|\le K w_M$ por [08, (2)]. El costo de todas las visitas en la raíz y en cada una de las dos caras en esos cortes es $\le b/10$ por [06, (3)] para $D_{\rm total}$ con pérdida menor que $d-\tau$. En efecto todos los tamaños son $\le M$ y las pendientes comparables, y usamos simultaneidad antes de elegir el corte. Si se cambia el lado de una punta se puede usar una punta sin marca en la celda vacía inmediatamente contigua y la misma cota. Así $F^b=F_B$ en la región relevante. Con $g(z)=\min(b,C(z)-C_A(z))$,
$$
              \delta(A,B\mid\varnothing)=\Phi(C)-\Phi(C-g)       \tag{1}
$$
en el acierto, pues en el segundo término el cambio de $C$ a $C_A$ es exacto donde se maximizan ambas expresiones. La variable de la izquierda se toma cero en inviabilidad total y tiene momentos polinómicos en la escala global.

**Cuándo se mide un error.** Sea $I_R$ la banda de las filas $f+2m+1,\ldots,f+3m$ y sea $\mathcal E_R=\mathcal E_{I_R}(20b)$ de [119, §1]. En el mismo acierto, para cualesquiera $v,v'$ de módulo $\le b$,
$$
 |\Phi(C+v)-\Phi(C+v')|
   \le b\,\mathbf1_{\mathcal E_R}
          \mathbf1_{\{\exists z\ {\rm relevante}:\ v(z)\ne v'(z)\}}.
                                                                    \tag{2}
$$
En efecto, para una diferencia positiva se toman maximizadores de $C+v+F$ y $C+v'+F_B$. Desde el prefijo libre hasta los respectivos cortes se obtienen cadenas de déficit $\le 3b$ en la caja. Si en $I_R$ comparten una marca, el intercambio de las dos colas realiza el requisito $B$ en la primera y libera la segunda, conservando los valores de $v,v'$ en sus puntos de salida de $f$. Esto contradice la diferencia estricta. Para el otro signo se invierten $v,v'$. Basta que los perfiles tengan máximos, como los perfiles por tramos que se usan. Para un supremo no alcanzado se eligen dos aproximaciones con error menor que el mínimo entre $b$ y un cuarto de la diferencia estricta, obteniendo déficit $\le4b$. Si $v,v'$ coinciden en la región relevante las dos expresiones ya coinciden. En particular [119, (2)] da $\Pr(\mathcal E_R)\le K b/s_m$.

## 2. El costo leído sin las últimas filas

En el corredor determinista $|z-f\lambda|\le K_0 w_M$ tomamos todas las celdas $J_j$ de una malla de paso $l$ que lo intersectan, completas y con origen uniforme en $[0,l)$ independiente de la caja. Se fija $K_0$, polilogarítmico, para que todos los cortes relevantes estén en el corredor salvo la excepción ya considerada. Para $\ell$ grande se está en el interior de $[0,T]$. Las fronteras de celda tienen un lado por cada celda adyacente. Para estimar errores se incluyen ambos lados en las celdas cerradas. Sea $z_j$ el centro de $J_j$ y $a_j=z_j-r\lambda$. Pongamos $k=f-r$. En el prefijo de $k$ filas sean $C_k,C_{k,A}$ los correspondientes libres sin y con visitas a $A$. Definimos
$$
        g_j=\min(b,C_k(a_j)-C_{k,A}(a_j)),\qquad
        \widetilde g=\sum_j g_j\mathbf1_{J_j}
$$
sin doble cuenta en las fronteras. Fuera de las celdas se usa cero. Al calcular $g_j$ ambos extremos son deterministas dada la malla.

Sea $Z_1$ la existencia de un corte relevante en alguna $J_j$ con $g(z)\ne g_j$. Entonces
$$
       \Pr(Z_1)\le K s_r/s_m,\qquad
       \Pr(Z_1\cap\mathcal E_R)\le K (b/s_m)s_r/s_m .             \tag{3}
$$
En efecto, para ese $z$ escribamos $V(a,z)$ para el libre en las $r$ filas que acaban en $f$, entre los dos tiempos indicados. Sea $a$ un corte en $k$ de un óptimo de $C(z)$ y $a'$ el de uno de $C_A(z)$. Al completar por $F(z)$ sus déficits en la raíz son $\le21b$. Por [08, (2)] los dos tiempos están a distancia $\le K w_r$ de $a_j$, y en ambos se puede aplicar la cota anterior de costo $\le b/10$ en el prefijo de $k$ filas, al igual que en $a_j$. Escribiendo $D(y)=C_k(y)-C_{k,A}(y)$, se tiene
$$
                D(a')\le g(z)\le D(a),\qquad D(a_j)=g_j.
$$
Las desigualdades se obtienen usando el corte del otro problema al maximizar con $V$. Entre los tiempos $y_1,y_2$ dados por $a,a_j$ o por $a_j,a'$ hay por tanto una diferencia estricta $D(y_1)>D(y_2)$. Un óptimo de $C_k(y_1)$ y otro de $C_{k,A}(y_2)$ son disjuntos en la banda $I_L$ de las filas $f-3m+1,\ldots,f-2m$. Si compartiesen allí una marca podríamos intercambiar los prefijos, ya que todo $A$ está antes de esa banda. Resultaría $C_{k,A}(y_1)+C_k(y_2)\ge C_k(y_1)+C_{k,A}(y_2)$.

Ambos se pueden prolongar a la raíz por los libres $V(y_i,z),F(z)$ con déficit $\le K s_r$. En efecto $z-y_i=r\lambda+O(K w_r)$ y [113, (10)] y la identidad de la tangente dan
$$
     V(y_i,z)=r a_0(\lambda)+\beta_\lambda(z-y_i-r\lambda)+O(Ks_r),
                     \qquad a_0(\lambda)=\lambda+2\sqrt\lambda .
$$
La misma fórmula vale en $a$. El incremento $C_k(y_i)-C_k(a)$ es $\beta_\lambda(y_i-a)+O(Ks_r)$ por [07, (MC3)] en el corredor, con todos los tiempos a distancia $\le K w_M$ de $k\lambda$. Se restan los dos cálculos y se usa $b\ll s_r$. Así $Z_1$ exige $\mathcal E_{I_L}(K s_r)$ salvo excepción arbitraria, con $s_r/s_m\asymp\ell^{-0.01}$. La primera cota de (3) se deduce de [119, (2)] sin test. Para la segunda se usa de nuevo [119, (2)], ahora en $I_R$ y con la propiedad de la testigo a su salida por $f$ dada por $g(z)\ne g_j$. Sólo se usa el lado izquierdo para evaluar esa propiedad. Se condiciona primero en la malla. Los sucesos auxiliares de regularidad se retiraron antes de este último paso.

## 3. Datos de inversión y mal comportamiento de una celda

Usamos la descomposición de [04, §3] en las $f$ filas anteriores, con notación $C_i$ para su perfil libre inicial hasta la fila $i$, $R_i$ para el contador de expulsiones de esa fila y $C=C_f$. Llamemos $L_{R_{k+1:f}}(z,y)$ al libre en los contadores expulsados de esos niveles, con el intervalo desde el corte $z$ hasta el corte $y$. Por inversión,
$$
 \begin{split}
      C_k(z)&=\min\bigg\{U_k(z),
              \inf_{y\ge z}\big(C(y)-L_{R_{k+1:f}}(z,y)\big)\bigg\},\\
      G_k(y)&= C(y)-\sup_{z\le y}
                       \big(C_k(z)+L_{R_{k+1:f}}(z,y)\big)\ge0 .
 \end{split}                                                       \tag{4}
$$
Aquí $U_k$ sólo usa los $R_i$ y los terminales $C_i(T)$, y se trabaja con los lados de corte que no cuentan dos veces ninguna marca. El término del ínfimo conserva la totalidad de esos lados. Al sustituir $C$ por una función $C'$ cualquiera, con los demás datos fijos, la primera función definida a la derecha cambia en norma uniforme a lo sumo $\|C-C'\|_\infty$, la segunda a lo sumo $2\|C-C'\|_\infty$.

Interpolamos $C$ linealmente en $J_j$ entre sus alturas extremas, dejando intacto el exterior. Denotemos por $C^0$ esa función y por $G_k^0$ la obtenida en (4). No se afirma que sean contadores. Sea $H=K_1\sqrt l$ para un polilogaritmo $K_1$ prefijado grande. En cada celda de la lista se puede exigir $\|C-C^0\|_\infty\le H/10$ salvo excepción arbitraria por [07, (MC3)]. El test bueno es
$$
                   \inf_{y\in J_j} G_k^0(y)>4H .                 \tag{5}
$$
Es legible en los terminales, los $R_i$ y el exterior de $C$ en la celda.

Si se cumple (5), para **cualquier** trayectoria de primera línea $C'$ que coincida en el exterior y en las puntas y difiera de $C^0$ en a lo sumo $H$ valen las siguientes propiedades.

* El ínfimo de (4) puede omitir $y\in J_j$ sin cambiar la función recuperada en el nivel $k$. En efecto $G'_k\ge2H$ en la celda, así que para cada $z$ todas las opciones del ínfimo allí superan al mínimo por al menos $2H$. El perfil de nivel $k$ queda determinado por los datos del test. En una realización legal, se recuperan también desde ese perfil todas las filas originales hasta $k$ por las inversiones inferiores.
* Si existe al menos una realización legal de la fibra con esa proximidad, en todas las candidatas que son contadores unitarios, sin tiempos comunes con los $R_i$, se respeta el piso de la primera línea. En efecto en esa realización $C_k$ domina el libre de las letras expulsadas de niveles $2,\ldots,k$ hasta cada tiempo, por [04, §3]. El perfil recuperado anterior es el mismo para todas. Por concatenación, el supremo en la segunda línea de (4) domina $L_{R_{2:f}}(0,y)$ y por tanto $C'$ lo domina en la celda. En el exterior ya era así. Por [04, §3] éste es el único piso para la ley de la primera línea. La condición de legalidad comprende también el extremo terminal fijo y el origen. En particular todos los $g_i$ se conservan al recorrer esas candidatas.

Sea $Z_2$ la existencia de algún corte relevante en una celda que falla (5). Entonces
$$
      \Pr(Z_2)\le K\sqrt l/s_r,\qquad
      \Pr(Z_2\cap\mathcal E_R)\le K (b/s_m)\sqrt l/s_r .           \tag{6}
$$
En efecto en dicha celda en la regularidad hay un $y$ con $G_k(y)\le5H$. Como existe un corte relevante a distancia $\le l$, por [07, (MC3)] en las dos caras y cancelación de las pendientes se tiene $C(y)+F(y)\ge L-K\sqrt l$. Usamos la duplicación de [04, §3] en la fila $C_k$ antes de las últimas $r$ filas de la cara izquierda. En este sistema, hasta $y$, las dos longitudes superiores son $C(y)$ y $C(y)-G_k(y)$. Esto se sigue del registro de las expulsiones en la segunda longitud colocando el par duplicado en orden decreciente en cada tiempo de salto de $C_k$. Por Greene se obtienen dos cadenas disjuntas, cada una de valor $\ge C(y)-G_k(y)$, pues ninguna supera $C(y)$. Se sustituyen los prefijos de las filas duplicadas por prefijos verdaderos que realizan $C_k$ hasta el cruce al resto. La sustitución no baja el valor, ya que las dos copias de un aumento no pueden tomarse en una misma cadena. Las dos cadenas se conservan disjuntas en las $r$ filas finales de la cara. Se añade el mismo sufijo óptimo desde $y$. Así la banda de esas $r$ filas exige el suceso de [119, (2)] con tolerancia $K\sqrt l$, y $\sqrt l/s_r=\ell^{-0.015}$. Para la segunda desigualdad se aplica [119, (2)] a $I_R$ como en (3), conservando la existencia de una salida en celda mala. El test (5) sólo usa la cara izquierda.

## 4. Fajas, comparación y suma de errores locales

Sea $Z_3$ la existencia de un corte relevante en las dos fajas extremas de longitud $u$ de alguna celda, incluyendo los extremos. Por [119, (4)] y la última afirmación de esa nota,
$$
 \Pr(Z_3)\le C u/l,\qquad
 \Pr(Z_3\cap\mathcal E_R)\le K (b/s_m) u/l .                     \tag{7}
$$
Se promedia sobre el origen aleatorio y se usa $20b/\sqrt u\le\ell^{-\eta}$ con $\eta>0$. En consecuencia
$$
 \begin{split}
 \mathbb E\left|\delta(A,B\mid\varnothing)
                   -\Phi(C)+\Phi(C-\widetilde g)\right|
       &\le K b^2 s_m^{-1}\ell^{-0.01},\\
 \Pr((Z_1\cup Z_2\cup Z_3)\cap\mathcal E_R)
       &\le K b s_m^{-1}\ell^{-0.01}. 
 \end{split}                                                       \tag{8}
$$
La primera cota sólo requiere (1)–(3). Para la segunda se usaron también (6) y (7). Si hay que pagar en esta última intersección un costo por cada celda relevante, el número de tales celdas está acotado por $\ell^\epsilon$ salvo excepción de potencia arbitraria por [119, (3)] para momentos suficientemente grandes. El total de celdas es determinísticamente $\le K w_M/l$. Esto permite multiplicar la última cota por $\ell^\epsilon$ para la esperanza de aquel número en la intersección, sin usar una condición de regularidad dentro de ningún cambio de ley.

En (8) las potencias decimales son exactas. Se tiene $s_m\asymp\ell^{5/6-1/750}$, de modo que $2d+1/750-0.01<-1/400$. Esta comparación deja por controlar la esperanza con signo de $\Phi(C)-\Phi(C-\widetilde g)$.
