# El campo estacionario a escala característica

## 1. Una lista de pendientes en el acoplamiento de todos los tamaños

Tomamos la construcción de [escalas](escalas.md). Bajo (CU) y en un compacto interior de pendientes tenemos $\sigma,\tau,c$ de [campo](campo.md). A los relojes se asocian los equilibrios ordinarios bilaterales y al paisaje se le asocia $V$ de [direcciones §1](../paisaje/direcciones.md) por la construcción desde el pasado. En particular $V_0(y,0)$ es browniano bilateral con varianza dos y $V_0$ es la evolución estacionaria del punto fijo KPZ anclada en $(0,0)$. Usamos
$$
 \begin{gathered}
        i(y,t)=\lfloor cTt+\tau T^{2/3}y\rfloor,\qquad
        \rho_\xi=\rho-2\sigma \xi/(\tau T^{1/3}),\\
        V^T_\xi(y,t)=
        \frac{h^{\rho_\xi}_{i(y,t)}(Tt)-h^{\rho_\xi}_0(0)
                        +\rho i(y,t)-Tt\,v(\rho)}
             {\sigma T^{1/3}},\\
        V^{(T)}_\xi(y,t)=
                  T^{-1/3} V_{\xi/T^{1/3}}(T^{2/3}y,Tt).
 \end{gathered}
$$
Ambas familias usan versiones continuas por la derecha en $\xi$. Para la primera se usan las lecturas crudas, sin interpolar. Para cada $T$ fijo el par $(\mathcal L^{(T)},V^{(T)})$ tiene la ley de $(\mathcal L,V)$ por (Lejos), el escalamiento del paisaje y la continuidad por derecha a partir de una lista densa. En efecto en la semilla a tiempo $-Ts$ el origen $T^{2/3}\xi s$ corresponde a la dirección $\xi/T^{1/3}$ en el campo sin reescalar.

Sea $S=S_T$ de (PaisajeFuerte), denotando en esta nota por $\xi_*$ la constante positiva del exponente de $S_T$ y $M=S^{1/1000}$. Para cualquier lista determinista $\mathcal D$ de a lo sumo $S^{1/10}$ índices en $[-M,M]$, salvo probabilidad $\le C S^{-1/20}$,
$$
           \sup_{\xi\in\mathcal D}\ \sup_{|y|,|t|\le M}
                            |V^T_\xi(y,t)-V^{(T)}_\xi(y,t)|
                              \le 2 S^{-4}.
 \tag{ListaFuerte}
$$
Se puede imponer (PaisajeFuerte) al mismo tiempo cambiando la constante de probabilidad. La lista puede depender de $T$.

## 2. Una semilla remota por dirección

Escribamos $L=S^{1/2}$. Definimos $c_\xi=v'(\rho_\xi)$. Por (CurvaturaPotencia) de [curvatura](../tasas/curvatura.md) se tiene para algún $\alpha>0$
$$
  T^{1/3}(c-c_\xi)=\tau\xi+O_K(T^{-\alpha/3}|\xi|^{1+\alpha}),
$$
pues $\tau^2=2\sigma v''(\rho)$. Para cada $\xi$ de la lista usamos la semilla en $(\xi L,-L)$ con la fila prescrita por $i$. En el problema de OSBD se aplica (Local) de [equilibrio local](../equilibrio_local.md) para $\rho_\xi$ con duración de referencia $LT$, tiempo final $MT$, centro entero $\lfloor cTM\rfloor$ y radio entero $m=\lceil C_0 M^2 T^{2/3}\rceil$. El recinto cubre $|y|,|t|\le M$ con $C_0$ fijo suficientemente grande. En efecto, el error en la posición respecto de la recta por ese centro con velocidad $c_\xi$ es $\le C(M+M|\xi|)T^{2/3}+2$ y $m^{3/2}\ge 2MT$. Además $m/(LT)^{2/3}\to0$.

En la semilla, la diferencia respecto del centro prolongado hasta $-LT$ tiene módulo a lo sumo
$$
        C\big(M^2+L T^{-\alpha/3}M^{1+\alpha}\big)T^{2/3}+2
                    \le C'(LT)^{2/3}.
$$
La constante $A$ de (Local) se fija independiente de $T,M,L$ y la duración desde la semilla al tiempo final está entre $LT$ y $2LT$. Por tanto con fallo $\le C M L^{-1/3}$ la diferencia reanclada de los dos precios desde la semilla a $(y,t)$ y a $(0,0)$ coincide con $V^T_\xi(y,t)$ en toda la caja. Ambas correcciones afines se hacen a la pendiente central $\rho$.

La contrapartida para el paisaje, con el mismo costo, es
$$
       V^{(T)}_\xi(y,t)
       =\mathcal L^{(T)}(\xi L,-L;y,t)
                    -\mathcal L^{(T)}(\xi L,-L;0,0)
                         \qquad (|y|,|t|\le M).
 \tag{SemillaLejana}
$$
Para no depender de cómo crece la constante en (LejosExacto), fijamos $M,L,\xi$ y repetimos el párrafo anterior en un tamaño auxiliar $T'\to\infty$ en OSBD. Se mantienen $M,L$ y $\xi$ durante ese límite. El cociente del radio entero por $(LT')^{2/3}$ tiende entonces a $C_0 M^2 L^{-2/3}$, ya menor que el umbral de (Local) con margen para $S$ grande. El mismo costo $C M L^{-1/3}$ vale para todo $T'$ suficientemente grande, con $C$ independiente de $M,L,\xi$ en los rangos anteriores. (Bilateral) y la continuidad en todo índice determinista permiten pasar la igualdad al límite primero en listas finitas por su carácter cerrado, pues en ellas hay acceso en el éxito y las lecturas crudas tienen la misma convergencia. Se agota por continuidad. La ley obtenida es la marginal requerida para el paisaje de la construcción.

Las evaluaciones de los núcleos en ambas diferencias están en $\mathcal K_S$ porque $M L<S$ y $L-M>1/S$. Así en (PaisajeFuerte) a tamaño $T$ el error total no supera $2 S^{-4}$. La unión de las excepciones en las dos leyes cuesta $\le C S^{1/10} M L^{-1/3}+C S^{-20}\le C' S^{-1/20}$. No se usó independencia de los dos éxitos para las semillas.

## 3. Una trayectoria estacionaria para todos los tiempos y posiciones

En particular, con $D_T=S_T^{1/2000}$, salvo probabilidad $\le C S_U^{-1/40}$, para todo $T\ge U$ suficientemente grande
$$
                   \sup_{|y|,|t|\le D_T}
                         |V^T_0(y,t)-V^{(T)}_0(y,t)|\le S_T^{-3}.
 \tag{EquilibrioFuerte}
$$
Basta aplicar (ListaFuerte) a $\{0\}$ y tamaños diádicos mayores o iguales a $U/2$. El índice cero no cambia al pasar de $T$ a un tamaño entre $T$ y $2T$. En los dos campos se multiplican los tiempos y posiciones por los factores de [escalas §5](escalas.md) y el precio por el inverso del factor de altura. Para tamaños grandes $2D_{2T}\le S_T^{1/1000}$ y $2 S_T^{-4}\le S_{2T}^{-3}$. La suma de las excepciones da la cota.

Se deduce la validez casi segura simultánea desde un tamaño aleatorio para todo el campo, incluidos los tiempos negativos y las fluctuaciones en el rayo $j=\lfloor cT\rfloor$. En la sección inicial se recupera una aproximación fuerte de (IB) con $\mathcal B(i)=\sqrt{\tau/2}\,V_0(i/\tau,0)$ pues $\sqrt\chi\sqrt{\tau/2}=\sigma$. En este acoplamiento particular el ahorro frente a $\sqrt n$ es una exponencial de una potencia del logaritmo de $n$, tomando $T=n^{3/2}$ y usando la continuidad browniana para interpolar. Para esto último basta una cota $O(\log(2+n))$ casi segura de las oscilaciones sobre intervalos unitarios hasta $n$ por reflexión y suma diádica. El ahorro de potencia mayor de (IBFuerte) se obtuvo en otra construcción. La ventaja aquí es conservar el paisaje completo del pasado que determina este browniano.
