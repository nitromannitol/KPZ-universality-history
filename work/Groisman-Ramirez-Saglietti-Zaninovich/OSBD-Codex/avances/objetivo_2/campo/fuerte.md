# Una aproximación fuerte de potencia para el perfil ordinario

## 1. Un solo acoplamiento

Sea $X(x)$ la interpolación lineal de $X(i)=h_i(0)-h_0(0)+\rho i$ en los enteros, bajo la ley estacionaria ordinaria en un sitio y un tiempo fijos. Para $\rho$ en cualquier compacto interior existen $a>0$ y $C<\infty$ uniformes con la siguiente propiedad. Para cada $\rho$ se pueden realizar juntos el equilibrio y un browniano bilateral estándar $\mathcal B$ anclado en cero de forma que
$$
 \boxed{\quad
 \mathbb P\left\{\exists n\in\mathbb N,\ n\ge N:
       \sup_{|x|\le n}|X(x)-\sqrt{\chi(\rho)}\,\mathcal B(x)|
                                     > n^{1/2-a}\right\}
              \le C N^{-a}\qquad(N\ge1).
       \quad}
 \tag{IBFuerte}
$$
Así casi seguramente la cota interior vale en todos los tamaños suficientemente grandes, con el mismo perfil y el mismo browniano. Se tiene además, en esa misma construcción y para todo $p\ge1$ fijo, algún $a_p>0$ tal que
$$
 \left\|\sup_{|x|\le n}|X(x)-\sqrt\chi\,\mathcal B(x)|\right\|_p
                   \le C_p n^{1/2-a_p}.
 \tag{MomentoFuerte}
$$
Se puede conservar la evolución de equilibrio completando condicionalmente en el perfil. La construcción no exige la independencia del browniano respecto del perfil ni un acoplamiento conjunto de distintas pendientes.

## 2. Construcción desde el exterior

Tomamos el perfil y los $U_r$ de [anillos](anillos.md) en su ley conjunta. Para cada $r$ sea $\mu_r^u$ la ley condicional de $U_r$ dado $U_{>r}=u$ y $\nu_r$ la ley de $V_r$ en esa nota. Estas letras sólo designan leyes de los vectores de observaciones. Por (CoronaExterior),
$$
 \mathbb E d_{\rm TV}(\mu_r^{U_{>r}},\nu_r)\le C r^{-4\beta}.
$$
En efecto, las dos leyes tienen la misma marginal exterior, y al desintegrar se puede tomar la parte positiva del exceso de la primera densidad sobre la segunda en cada fibra. Hay densidades conjuntamente medibles respecto de Lebesgue por los ruidos de observación independientes. La primera se obtiene integrando la densidad normal trasladada en los incrementos condicionados al exterior.

A partir de $(U_r,U_{>r})$ y de un auxiliar uniforme independiente propio de $r$ generamos $V_r$ por el acoplamiento maximal en esa fibra. Si $p_u,q$ son las densidades, se acepta el mismo vector con probabilidad $\min(1,q(U_r)/p_u(U_r))$ siempre que el denominador sea positivo. En rechazo se toma la densidad proporcional a $(q-p_u)^+$. Este muestreo se puede realizar mediblemente por las distribuciones condicionales sucesivas de las coordenadas. Los casos nulos se completan arbitrariamente.

Usamos auxiliares independientes entre sí y de todos los datos de la primera ley. La construcción es simultánea en el conjunto numerable de tamaños. El vector $V_r$ tiene ley fija $\nu_r$ dado el exterior $U_{>r}$ y todos los auxiliares de tamaños mayores. Como $V_{>r}$ depende sólo de esas variables, por inducción en sublistas finitas los $V_r$ tienen la ley producto buscada. Se logró
$$
                          \mathbb P(V_r\ne U_r)\le C r^{-4\beta}.
 \tag{Coincidencia}
$$
Esta forma de proceder evita una elección de primer tamaño en el infinito. Finalmente completamos $(\mathcal B,(N'_I)_I)$ con su ley condicional dado $(V_r)_r$ en el modelo gaussiano. Esto preserva todas las marginales, incluyendo la independencia de los ruidos respecto del camino en ese modelo. No se afirma independencia de los dos sistemas de ruidos entre sí.

## 3. Retirar el ruido y completar los intervalos

Sea $D=X-\sqrt\chi\,\mathcal B$ y sea $E_r$ el máximo de $|D(x)-D(\pm r)|$ en los dos intervalos de radio entre $r$ y $2r$, usando en cada uno su punta interior. Por los momentos difusivos de equilibrio y los gaussianos, para todo $p\ge1$ fijo,
$$
       \|E_r\|_p\le C_p\sqrt r,\qquad
     \left\|\max_{I\in\mathcal I_r}\operatorname{osc}_I D\right\|_p
               \le C_p r^{(1-\beta)/2+\beta/p}.
$$
Se usa la cota de oscilación en cada intervalo de longitud $m\ge1$ con norma $p$ a lo sumo $C_p\sqrt m$, obtenida por encadenamiento diádico con un momento mayor que $\max(p,2)$, interpolando en cada paso unitario para $X$. En la segunda cota se suma en las celdas tras elevar a $p$.

Cuando $U_r=V_r$, se puede pasar de la punta interior a cualquier vértice de su lado con costo para la diferencia de a lo sumo
$$
               r^{1/2-2\beta}\sum_{I\in\mathcal I_r}(|N_I|+|N'_I|),
$$
de norma $p$ a lo sumo $C_p r^{1/2-\beta}$. Para las posiciones intermedias se agrega la oscilación máxima anterior con momento al menos ocho. Para el costo en la excepción se usa Hölder con (Coincidencia) y la norma $2p$ de $E_r$. En total
$$
 \|E_r\|_p \le C_p\big(r^{1/2-\beta}+r^{1/2-3\beta/8}
                                      +r^{1/2-2\beta/p}\big).
$$
Se suman las cotas en los tamaños diádicos hasta $n$ y se agrega la norma en $[-1,1]$, acotada por una constante. Esto prueba (MomentoFuerte) con $a_p=\min(3\beta/8,2\beta/p)$. En particular el primer momento del supremo hasta $2r$ da por Markov un costo $\le C r^{-3\beta/8+a}$ si falla la cota de (IBFuerte) para algún entero de $[r,2r]$. Sumando en las escalas a partir de $N/2$ basta tomar $a=\beta/8$.

En la normalización del objetivo original, el mismo camino aproximante se ve a escala $n$ como $n^{-1/2}\mathcal B(ny)$. Cada una de estas funciones tiene ley de browniano bilateral estándar. La identificación de $\chi$ con el límite de varianzas vuelve a seguir de (MomentoFuerte) con $p=2$. El valor de $\chi$ y su positividad usados en la prueba provienen de [perfil a tasa de potencia](../tasas/perfil.md).
