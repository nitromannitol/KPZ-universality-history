# Un cambio de índice cuantitativo para el horizonte completo

## 1. La comparación a tamaño fijo

Usamos el acoplamiento de [escalas](../campo/escalas.md), los campos $V^T,V^{(T)}$ y las constantes $S=S_T$ de [semillas remotas](../campo/lejos.md), y $Q=S^{1/10^6}$. Para $1\le A\le Q/2$ y un intervalo compacto determinista $J\subset[-A,A]$, salvo probabilidad $\le C S^{-1/170}$ existe una biyección creciente $\lambda:J\to J$ tal que
$$
 \begin{gathered}
       \sup_{\xi\in J}|\lambda(\xi)-\xi|\le S^{-1/20},\\
       \sup_{\xi\in J,\, |y|,|t|\le A}
                 |V^T_{\lambda(\xi)}(y,t)-V^{(T)}_\xi(y,t)|
                                   \le S^{-1/150}.
 \end{gathered}
 \tag{HorizonteConTasa}
$$
Sirve con las lecturas crudas, con interpolación lineal espacial en los nodos a tiempo fijo y también con interpolación bilineal común en mallas deterministas de pasos $O(T^{-2/3})$ en espacio y $O(T^{-1})$ en tiempo. El cambio de índice es el mismo para todos los puntos. Para la versión continua el control implica la tasa en la métrica de $J_1$ definida por la desviación uniforme del cambio de índice y la distancia uniforme de los campos. No se acotan las pendientes de $\lambda$.

Hacemos la partición de [malla](malla.md) con caja de radio $A+1$. El número de extremos de sus tramos es $\le C(1+Q/h)\le S^{1/10}$, con $h=S^{-1/20}$. Usamos (ListaFuerte) para esos índices y (FechaInterior) en las dos leyes. En cada tramo $[a,b]$ enviamos la fecha interior del paisaje a la de OSBD por la función lineal por partes que fija $a,b$. Entonces el error para todos los índices es a lo sumo $4e+2S^{-4}$ con $e=S^{-1/140}$. El costo combinado de los fallos tiene la cota indicada. Si $J$ consta de un punto se usa la sola comparación de ese índice.

Para las interpolaciones se puede exigir simultáneamente que en el paisaje, para todas las funciones de los índices de partición, la oscilación en pasos de las mallas espaciales y temporales sea $\le S^{-3}$ en dicha caja. En efecto en el evento usado en la prueba de (ListaFuerte) cada función en esos índices se representa por una sola diferencia (SemillaLejana). Tomamos en (ModuloCuatro) de [cuatro variables](../campo/cuatro.md) el parámetro entero $n=\lceil S^{150000}\rceil$ y radio $n^{1/200000}\asymp S^{3/4}$. La hipótesis de escala se verifica eligiendo desde el principio la constante del exponente de $S$ suficientemente chica. Todas las semillas con $L=S^{1/2}$ y los destinos entran en la caja de esa estimación. Los pasos de las mallas son menores que las tolerancias del módulo, pues $S=T^{o(1)}$. La cota es $O(S^{-9/2})$ y su fallo $\le C S^{-1}$. Para la interpolación de $V^T_{\lambda(\xi)}$ se usa en cada nodo la comparación al **mismo extremo del tramo**, según de qué lado quede $\xi$. Se agrega sólo la oscilación de esa función de extremo del paisaje a la cota anterior. El margen entre $1/140$ y $1/150$ la admite.

## 2. Un mismo acoplamiento en todo el continuo de tamaños

Eligiendo
$$
                    D_T=S_T^{1/(2\cdot10^6)},
$$
se tiene fuera de un evento de probabilidad $\le C S_U^{-1/400}$, para todo $T\ge U$ real, una biyección creciente $\lambda_T:\mathbb R\to\mathbb R$ con
$$
 \boxed{\begin{aligned}
     \sup_{\xi\in\mathbb R}|\lambda_T(\xi)-\xi|&\le S_T^{-1/25},\\
     \sup_{|\xi|,|y|,|t|\le D_T}
           |V^T_{\lambda_T(\xi)}(y,t)-V^{(T)}_\xi(y,t)|
                                &\le S_T^{-1/160}.
 \end{aligned}}
 \tag{HorizonteFuerte}
$$
Esto vale a partir de $U$ suficientemente grande con uniformidad en compactos interiores y se puede imponer junto con (PaisajeFuerte). En particular hay validez simultánea casi segura desde cierto tamaño aleatorio. En (HorizonteFuerte) **no se exige** que los extremos de cualquier intervalo interior sean fijos por los cambios de índice.

En efecto, tomamos (HorizonteConTasa) con $J=[-A,A]$, $A=Q/2$ para todos los tamaños diádicos $T\ge U/2$, y prolongamos cada biyección por la identidad. Si $T'=aT$ con $1\le a<2$, en las lecturas crudas vale exactamente
$$
 \begin{aligned}
      V^{T'}_\xi(y,t)
        &=a^{-1/3} V^T_{a^{-1/3}\xi}(a^{2/3}y,at),\\
      V^{(T')}_\xi(y,t)
        &=a^{-1/3} V^{(T)}_{a^{-1/3}\xi}(a^{2/3}y,at).
 \end{aligned}
$$
La pendiente física y los índices de las filas son idénticos en la primera línea. La segunda es una igualdad de definiciones, también en las direcciones excepcionales. Por lo tanto sirve la biyección $a^{1/3}\lambda_T(a^{-1/3}\xi)$ al nuevo tamaño. Para $T$ grande $2D_{2T}\le A$ y las constantes de los errores se absorben en las potencias de (HorizonteFuerte). Para las interpolaciones el argumento de §1 vale en la escala diádica para todas las mallas de los tamaños intermedios a la vez, porque usó sólo la cota de los pasos y la oscilación simultánea. Sumando las excepciones como en [escalas §5](../campo/escalas.md) se obtiene el resultado.

La limitación sobre los extremos corresponde a una distinción entre una restricción a tamaño prefijado y una restricción para todos los tamaños. Si se mira un intervalo de índices fijo al mover $T$, un salto puede atravesar su frontera en instantes distintos en las dos muestras. La estimación del §1 fija los dos extremos en cada intervalo determinista a tamaño fijo. La del §2 no requiere sincronizar esos cruces.
