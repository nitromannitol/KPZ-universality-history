# El paisaje y su geodésica dada una altura exacta

## 1. Un núcleo de medidas a todo nivel real

Usamos [acoplar](acoplar.md) y (CU) en un compacto interior con margen. Denotamos por $V_T=(\mathcal A_T,E_T,Z_T)$ y $V=(\mathcal L,E,Z)$ las observaciones en los compactos del §1 de esa nota, omitiendo la entrada si hay semilla. La entrada continua es la prescrita en [leyes](leyes.md). El espacio $\mathcal S$ de esos datos, producto de espacios de funciones continuas, lleva la norma uniforme máxima. Ponemos $\|\cdot\|_{\rm BL}$ para la norma de medidas finitas contra los tests con módulo y constante Lipschitz a lo sumo uno.

Hay un único núcleo continuo $x\mapsto\Pi_x$ de medidas positivas finitas tal que
$$
         \mathbb P\{V\in dv,X\in dx\}=\Pi_x(dv)\,dx,\qquad
                        \Pi_x(\mathcal S)=f(x).
 \tag{DesintegracionContinua}
$$
Es Hölder en la norma indicada, de algún exponente $\gamma>0$, con constantes uniformes en la familia. Con $b_0=\sigma T^{1/3}$ y $x_k=(k+\rho m-Tv(\rho))/b_0$, para $k\in\mathbb Z$,
$$
 \boxed{\displaystyle
 \sup_k\left\| b_0\,\mathbb P\{ V_T\in\cdot,\ N_T=k\}
                              -\Pi_{x_k}\right\|_{\rm BL}
                   \le C\exp[-c_0(\log T)^{1/40}].}
 \tag{PuenteKPZ}
$$
La aproximación vale para cualquier elección medible de ganador. En $f(x_k)\ge a>0$ se puede dividir por las masas, con una constante según $a$. Así se obtiene la ley del campo, la entrada y el camino condicionada en un entero exacto, incluso para enteros que varían con $T$. Se trabaja con la ley original en sitio y tiempo fijos antes de condicionar. Para semilla se incluye $H^+$ sin acceso y se admite el campo a ambos lados del tiempo inicial.

## 2. Construcción de la versión continua

Sea $G$ cualquiera de los tests indicados. Por [observables](observables.md) y [campo §2](campo.md) se tiene (DetalleTest) para $G(V_T)$ con un exponente común $\zeta>0$, que tomamos menor que uno. En efecto las coordenadas de entrada se conservan, se aplican los controles del campo y del camino en la misma muestra y se usa el recorte de [observables §3](observables.md). En esa última aplicación, para el problema recortado se puede seleccionar el óptimo con la misma convención que el original, conservando el test de todos los demás datos. El (CambioTest) del camino sólo usa su optimalidad dentro del recorte.

Al pasar a la ley límite por (CampoCamino) a $L$ fijo, el detalle para $\mathbb E[G(V)\phi_L(X-x)]$ queda acotado por $C L^{-\zeta}$. Para cada $G$, la prueba de [bandas §3](bandas.md) aplicada a la medida con signo de $X$ ponderada por $G(V)$ da una densidad continua $p_G(x)$ con
$$
     |p_G(x)-p_G(y)|\le C |x-y|^\zeta,\qquad
   \sup_x|p_G(x)-\mathbb E[G(V)\phi_L(X-x)]|\le C L^{-\zeta}.
 \tag{DensidadTest}
$$
Las constantes son comunes, incluida la del nivel inicial porque la variación de la medida ponderada no supera uno. El argumento vale para cada entrada fija y los umbrales no dependen de ella.

Para construir medidas simultáneas para todos los tests, para $a>0$ usamos
$$
        \mu_{x,a}(dv)=(2a)^{-1}\mathbb P\{V\in dv,\ |X-x|\le a\}.
$$
Se tiene $|\mu_{x,a}G-p_G(x)|\le C a^\zeta$ uniformemente en los tests. La masa tiende a $f(x)$ por $G=1$. Si ésta es cero basta la medida nula. De otro modo las probabilidades normalizadas forman una familia de Cauchy para la distancia de Wasserstein de orden uno en la métrica acotada $\min(1,\|v-w\|)$. En efecto en la dualidad de Kantoróvich se ancla cada prueba restando su valor en un punto y entra en la clase indicada. Esta distancia es completa en el espacio polaco de las probabilidades con esa métrica base completa. También se ve extrayendo una sucesión con distancias sumables, pegando acoplamientos de costos sumables y tomando el límite casi seguro y en primera media. Obtenemos $\Pi_x$ al restaurar la masa. Cumple $\Pi_xG=p_G(x)$ para todo $G$, luego (DesintegracionContinua) por determinación de medidas. La continuidad implica unicidad a todo nivel. Las versiones son compatibles al restringir a compactos menores, por la misma unicidad.

## 3. Transferencia uniforme

Tomamos $L=J^{1/4}$ con $J$ de (CampoCamino), para $T$ grande. Por (InversionTest), con el recorte y el costo de acceso ya señalados,
$$
 \big| b_0\,\mathbb E[G(V_T)\mathbf1_{\{N_T=k\}}]
       -\mathbb E[G(V_T)\phi_L(X_T-x_k)]\big|\le C L^{-\zeta}.
$$
Aquí $T^{1/3} e^{-c L^{3\alpha_0/2}}$ es menor que cualquier potencia inversa de $T$. El cambio del segundo término a su análogo continuo cuesta $C L^2/J$ por (CampoCamino), usando la norma $C L$ y la derivada acotada por $C L^2$ del núcleo. Al aplicar (DensidadTest) resulta (PuenteKPZ).

En particular para un dato continuo fijo y $x_k\to x$ con $f(x)>0$ la ley condicional converge a $\Pi_x/f(x)$ en los compactos indicados. La construcción define una versión por continuidad. La unicidad de geodésica de [acoplar](acoplar.md) se demostró para la referencia sin condicionar. Establecerla a niveles excepcionales de la desintegración requiere todavía un argumento adicional.

