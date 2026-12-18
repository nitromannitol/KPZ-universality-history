# La entrada a escala característica, incluso a pendiente única

## 1. El perfil acoplado en un intervalo creciente

Suponemos (CU) en un intervalo abierto de pendientes y fijamos un compacto interior para $r_0$. Sea $A<\infty$ fijo. En las unidades de [campo](../campo/campo.md) ponemos
$$
 N=\tau T^{2/3},\qquad s=\sigma T^{1/3},\qquad
 \delta=2ls/N,\qquad \rho_\pm=r_0\pm\delta/2,\qquad 0\le l\le A.
$$
Empleamos $\Pi_I$ de [límite](limite.md) para $I=(\rho_-,\rho_+]$ o $\Pi_{r_0}$ si $l=0$. Con $S=S_T$ de [escalas](../campo/escalas.md) y $b=S^{1/5000}$, hay un acoplamiento de la muestra completa, incluida la unidad, con $\mathcal P_l$ de [DosMitades](../unidades/palm_browniano.md) en que
$$
 \begin{aligned}
       Y^\pm(j/N)&=(h_j^\pm-h^\pm_0+r_0 j)/s,\\
       Y^\circ(j/N)&=(H^{K-1}_j-H^{K-1}_0+r_0 j)/s,\\
       \mathbb P\left\{\|(Y^+,Y^-)-\mathcal P_l\|_{[-b,b]}
                   +\|Y^\circ-U_l\|_{[-b,b]}>S^{-e}\right\}
           &\le C_A S^{-e}.
 \end{aligned}
 \tag{EntradaUnidad}
$$
Para cada $T\ge T_0(K_0,A)$ con $K_0$ el compacto interior, y cada elección determinista de $r_0,l$ en ese rango, el acoplamiento puede depender de esos parámetros. El exponente $e>0$ y las cotas son uniformes. Se usa interpolación lineal de cada perfil y el máximo de las normas uniformes para parejas. La altura $H^{K-1}$ es la de [una unidad](una.md) en tiempo cero y
$$
       U_l(\pm u)=C_\pm(u)+2M_\pm(u),\qquad u\ge0,
$$
es el máximo de las componentes de $\mathcal P_l$ a cada lado. En particular, la entrada para la partícula de segunda clase tiene **dos** semiejes independientes en el límite. Los relojes futuros y el paisaje de comparación pueden sortearse en otro acoplamiento independiente.

## 2. Cuando el sesgo se controla por una comparación ordinaria

Primero sea $S^{-1/400}\le l\le A$. Tomemos la pareja $P$ con la misma fórmula de centrado que $(Y^+,Y^-)$ pero en ley ordinaria, y $P^*=(L,U)$ del horizonte de [reflejado §1](../unidades/reflejado.md) con índices $-l/2,l/2$. Esa representación vale para todo $l>0$ por escala. En $[-b-2,b+2]$ ambas parejas se pueden acoplar con error uniforme $\le 3S^{-4}$ salvo fallo $\le C_A S^{-1/20}$. Es [ListaFuerte](../campo/lejos.md) a tiempo cero con los dos índices, más interpolación. Los incrementos de cada componente del horizonte marginal son brownianos de varianza dos con deriva acotada. El error de interpolar con paso $1/N$ es $\le S^{-4}$ salvo costo menor que cualquier potencia de $1/S$, por reflexión y unión. También podemos exigir que las oscilaciones de $P^*$ a distancia $2/S$ sean $\le S^{-1/3}$, cubriendo el intervalo por trozos de largo $4/S$.

Sea $w=\lfloor N\rfloor/N$. Para un test $\psi$ acotado Lipschitz de norma a lo sumo uno sobre parejas en $[-b,b]$, $D=P_2-P_1$ y $D^*=P^*_2-P^*_1$, se comparan
$$
 \begin{aligned}
      2lw\,\mathbb E_{\Pi_I}\psi(Y^+,Y^-)
        &=\mathbb E\sum_{j=1}^{\lfloor N\rfloor}
              \psi(\theta_{j/N} P)[D(j/N)-D((j-1)/N)],\\
      2lw\,\mathbb E\psi(\mathcal P_l)
        &=\mathbb E\int_{(0,w]}\psi(\theta_x P^*)\,dD^*(x).
 \end{aligned}
$$
Se usaron traslación de gradientes y (PalmBrowniano), con $\theta_x P(u)=P(x+u)-P(x)$. Los pesos totales $D(w),D^*(w)$ son no negativos y sus segundas normas son acotadas por $C_A$ por (EspP) y las marginales del horizonte. La pérdida sobre la excepción es $\le C_A S^{-1/40}$ por Cauchy–Schwarz. Fuera de ella partimos $(0,w]$ en $O(S)$ intervalos con puntas en la red de longitud $\le 2/S$. Usar en ambos tests el extremo derecho de cada intervalo en el perfil $P^*$ cuesta a lo sumo $C S^{-1/3}$ por el peso total. Cada diferencia de pesos del mismo intervalo es $\le 12 S^{-4}$. En consecuencia la distancia acotada Lipschitz entre las leyes de las parejas sesgadas es $\le C_A S^{-1/40}/l$.

## 3. Aproximación de la pendiente única

Para $l<S^{-1/400}$ aproximamos por $l'=S^{-1/400}$ en la misma pendiente central. En el bloque de radio $\lceil (b+1)N\rceil$ la distancia en variación total entre las muestras es $\le C S^{-\gamma/500}$ por (UnidadTV) pues la longitud de pendiente multiplicada por la raíz del radio es $\le C l'\sqrt b$. La lectura de alturas reancladas en los dos casos usa idéntico centrado. El cambio de $\mathcal P$ usando los mismos brownianos cuesta $\le 3b l'$. Esto prueba una cota $C_A S^{-e_0}$ de distancia acotada Lipschitz para algún $e_0>0$ en todo el rango.

Aplicando un corte Lipschitz a la distancia a cada cerrado, con transición de ancho $S^{-e_0/2}$, se obtiene distancia de Prokhorov $\le C_A S^{-e_0/2}$. El teorema de acoplamiento de Strassen en el espacio polaco de parejas y desintegración realizan la primera comparación, reduciendo el exponente si hace falta. Con ambas alturas ancladas en cero se tiene $-\omega_0\le K-1\le0$, y en los nodos del semieje positivo $Y^\circ=Y^-$ mientras en los estrictamente negativos $Y^\circ=Y^++(K-1)/s$. El máximo de $Y^+,Y^-$ usa $Y^+$ a la izquierda y $Y^-$ a la derecha, por orden de los gradientes. La norma de la diferencia con $Y^\circ$ también después de interpolar es $\le\omega_0/s$. Su cola al umbral $S^{-1}$ es menor que cualquier potencia de $1/S$ por [ColaUnidad](colas.md) a radio uno. Esto da (EntradaUnidad).
