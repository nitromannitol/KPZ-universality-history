# Tasa para la acción del núcleo sobre datos de soporte finito

## 1. Enunciado uniforme

Se mantienen las convenciones de [tubos](tubos.md), escribiendo $m_T=cT+O(1)$ para el desplazamiento central y reservando $m$ para la cantidad de semillas, con $P_A=D_T$ en la red $\Delta_T\mathbb Z$, $P_R=R_1$ el núcleo del paisaje dirigido de duración uno. Los precios discretos usan $-\infty$ en falta de acceso. Fijemos $A\ge1$ y una constante $C_1\ge1$ para el redondeo. Hay $C_0,H_0,\epsilon_0,C,c_0>0$ tales que, para $m,H$ enteros positivos con
$$
             H\ge H_0+C_0\log(2m+2),\qquad
                         (m+1)H\le\epsilon_0\log T ,
 \tag{Presupuesto}
$$
se cumple lo siguiente. Sean $u_1,\ldots,u_m$ posiciones y $y_j$, $1\le j\le n$, destinos cualesquiera en $[-A H^{1/3},A H^{1/3}]$, con alturas $f_i$ y umbrales $g_j$ reales arbitrarios. Todos estos datos son deterministas. Se admiten repeticiones. Denotemos por $[z]$ un redondeo determinista a la red con error a lo sumo $C_1\Delta_T$. Entonces
$$
 \begin{split}
    &\big|\mathbb P\{ f_i+P_A([u_i];[y_j])\le g_j
                                     \ \forall\, i,j\}\\
    &\hspace{8mm}
       -\mathbb P\{f_i+P_R(u_i;y_j)\le g_j
                                     \ \forall\, i,j\}\big|
                                      \le C e^{-c_0 H}.
 \end{split}
 \tag{Finitas}
$$
La constante es independiente de $n$ y de las separaciones entre los puntos de partida. Es localmente uniforme en la pendiente. Para $m$ fijo, tomando $H=\lfloor\epsilon_0\log T/(m+1)\rfloor$, es un error de potencia uniforme en todos estos datos. En particular son admisibles las familias de puntos que se fusionan. La conclusión se conserva para la versión con $H^+$ por el acceso simultáneo de la caja.


## 2. Datos separados en la red

Primero para ambas leyes tomamos posiciones en la red en la ventana del enunciado ampliada una unidad, con $m$ centros distintos y ordenados, separados por al menos $8\rho$ con $\rho=e^{-H}$. Se toman $p=m+1$, $A_0=4(A+1)$ y $L=A_0(pH)^{1/3}$ en [dominio](dominio.md), cubriendo la ventana con $[-L/2,L/2]$. Se combinan por mínimo los umbrales del mismo destino. Restando $\max_i f_i$ a las alturas y umbrales, ponemos el máximo de las alturas en cero.

Por (PisoCaja) y (TechoRecta) de [techos](../cuantitativo/techos.md) con parámetro $L$, todos los precios de la caja, para ambas leyes, son finitos y de módulo a lo sumo $C L^2$ salvo costo $Ce^{-d L^3}$. Como $CL^2<(\log T)^2$ para $T$ grande, un umbral inferior a $-(\log T)^2$ impide el evento en esa realización por la opción del centro más alto. Se pueden suprimir umbrales mayores que $(\log T)^2$. El caso sin destinos restantes se compara directamente.

Usamos el cambio determinista de alturas de [pesos §2](pesos.md) que da (Energia) a costo $Ce^{-c H}$. En los nuevos datos se aplica (EliminarPerfil) de [eliminar](eliminar.md). La combinación lineal es la misma para ambas leyes y sus coeficientes suman en módulo a lo sumo $e^{C pH}$. Cada indicador se compara en esperanza con error $\le C e^{C pH}T^{-\kappa}$ por (CostoNodos) de [pesos §1](pesos.md), eligiendo la constante de esa proposición para admitir la energía y los presupuestos de los dos pasos. Sumando, el costo es
$$
                          C e^{-cH}+C e^{C' pH}T^{-\kappa}.
$$
Se toma $\epsilon_0$ después de fijar los exponentes y constantes de [dominio](dominio.md), [eliminación](eliminar.md) y [pesos](pesos.md), de modo que se respeten sus restricciones y $C'\epsilon_0\le\kappa/2$. Se tiene $T^{-\kappa/2}\le e^{-c'H}$ y queda la cota requerida.

## 3. Quitar separaciones y redondeos

Seleccionamos un subconjunto maximal de los puntos iniciales ya redondeados a distancia mutua al menos $8\rho$. Cada punto se asigna a un representante de ese subconjunto a distancia $\le8\rho$, y se toma el máximo de las alturas asignadas a cada representante. Los destinos se redondean y se juntan por el mínimo de los umbrales. Denotemos por $\overline M(P)$ el máximo entre los nuevos datos de la altura inicial más el precio menos el umbral. Las dos funciones de distribución de $\overline M$ se comparan por §2, también cuando hay menos de $m$ representantes, pues (Presupuesto) se conserva. Para aplicar §2 en cualquier nivel se suma el mismo nivel a todos los umbrales antes de hacer sus recortes. Se toma siempre $A_0=4(A+1)$ y se puede usar $p$ reducido en función del número de representantes.

Para cada ley el máximo original a comparar con cero difiere de $\overline M$ en a lo sumo $C e^{-H/3}$ salvo costo $C e^{-c H}$. En efecto $C_1\Delta_T\le\rho$ para $T$ grande y $\epsilon_0$ pequeño. Se aplica (ModuloCaja) de [módulo](../cuantitativo/modulo.md) a distancia $10\rho$ en la ventana ampliada, con $D=C_2 H^{1/3}$ y $u=C_2\sqrt H$ para $C_2$ grande. Se admite la unión $C(1+A H^{1/3})/\rho$ en el término gaussiano y $T^{-1/3}H\le C e^{-H/3}$ por elección de $\epsilon_0$. Esto incluye el paso de los argumentos reales de $P_R$ a la lista modificada en la red. Al llevar los umbrales a ambos lados de cero aplicamos (IntervaloGrande) de [dominio](dominio.md) a $\overline M(P_R)$ en la ventana ampliada con bonos iguales a las alturas menos los umbrales. Se paga a lo sumo $C(1+H^{1/3})^2 e^{-H/6}$. Así se obtiene (Finitas) disminuyendo $c_0$.

Se trata de una estimación para las leyes de la **acción sobre un dato**. En todos los pares la barrera para el núcleo es $g_j-f_i$. No se concluye aquí una tasa para umbrales arbitrarios que dependan conjuntamente de $i,j$.

