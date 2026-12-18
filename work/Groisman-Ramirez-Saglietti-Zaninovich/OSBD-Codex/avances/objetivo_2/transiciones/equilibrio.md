# Barreras de la corriente en equilibrio

## 1. Ley y resultado

En las coordenadas de [cortes](cortes.md) se toma, independientemente de los relojes futuros, el equilibrio ordinario $\mu_{r_T}$ con ancla $h_0(0)=0$ y
$$
       r_T=r_0-\frac{2u\sigma}{\tau T^{1/3}},\qquad |u|\le U
$$
para $U$ fijo. Para $y\in\mathcal G$ sea $k=m(t)+y/\Delta_T$ y pongamos
$$
    W^T_t(y)=\frac{h_k(Tt)+r_0 k-Tt v(r_0)}{\sigma T^{1/3}}.
$$
Si $\beta$ es un browniano bilateral de varianza dos anclado en cero e independiente del paisaje, escribimos
$$
        W_t(y)=\sup_{x\in\mathbb R}
            \{\beta(x)+2u x+\mathcal L(x,0;y,t)\}.
$$
Sea $0<a<S$, $A\ge1$. Uniformemente en todas las familias deterministas de pruebas $(t_j,y_j,g_j)$ con $a\le t_j\le S$, $|y_j|\le A$, en $u$ y localmente en $r_0$,
$$
 \begin{split}
    \big|&\mathbb P\{ W^T_{t_j}([y_j])\le g_j\ \forall j\}\\
         &-\mathbb P\{ W_{t_j}(y_j)\le g_j\ \forall j\}\big|
                                \le C e^{-d(\log T)^{1/40}} .
 \end{split}
 \tag{CorrienteConjunta}
$$
Aquí $d>0$ es una constante. Con separación mínima fija positiva entre tiempos distintos se admite $1/10$ en lugar de $1/40$. Se usan redondeos de error $\le C_1\Delta_T$ con $C_1$ fijo. Se permite centrar cada altura por la media de su propia ley en la fórmula.

## 2. Entradas

La entrada de $W^T$ en $x=i\Delta_T$ es $F^T(x)=(h_i(0)+r_0 i)/(\sigma T^{1/3})$ y tiene media $2u x$. Sea $F(x)=\beta(x)+2u x$. Para cualquier $J$ fijo hay un acoplamiento tal que para algún $\kappa>0$
$$
 \mathbb E\min\left(1,\sup_{|x|\le J\log T,\ x\in\mathcal G}
                            |F^T(x)-F(x)|\right)\le C_J T^{-\kappa}.
$$
En efecto se usa (PerfilPotencia) de [perfil](../tasas/perfil.md) con $n=\lceil \tau T^{2/3}J\log T\rceil$ y la dualidad en la métrica truncada como en [entrada §2](../cuantitativo/entrada.md). El cambio de unidades cuesta $O_J(\sqrt{\log T})$ y el coeficiente browniano resultante $\sqrt{\chi(r_T)\tau}/\sigma$ difiere de $\sqrt2$ por una potencia de $T^{-1}$ por (CurvaturaPotencia) de [curvatura](../tasas/curvatura.md). La pareja de entradas se guarda independiente de los relojes futuros y del paisaje.

Para $H$ grande, $H\le(\log T)^{1/10}$, $q=H^{1/3}$, las entradas satisfacen (DatoCorte) con constante $A_0$ fija y ancla cero salvo fallo $\le e^{-3H}$. Para $F$ basta la cola exponencial del máximo de un movimiento con deriva negativa a cada lado después de restar $A_0 q|x|$. Para $F^T$ es (Ventanas) de [coeficiente §2](../coeficiente.md) con deriva física proporcional a $A_0 qT^{-1/3}$ y umbral proporcional a $A_0 q^2T^{1/3}$ tras quitar la deriva acotada $2u$ de las unidades escaladas. Se elige $A_0$ suficientemente grande. Si se toma $F$ en la red por supremo en las celdas de un redondeo al más cercano, cumple la misma condición con constante ampliada.

## 3. Comparación en un corte

Para toda familia finita de pruebas basta acoplar $F^T$ y $F$ y condicionar en ellas. Mientras se cumplan las condiciones deterministas, aplicamos (BarreraTemporal) de [barrera](barrera.md) al dato $F^T$ sobre la red en las dos leyes, conservando las posiciones reales de salida en la referencia. La constante $A$ se amplía según las cotas anteriores y el exponente de costo se toma igual a tres. En lo que sigue sólo hay que comparar dos evoluciones por el paisaje.

Por (ModuloTiempos) basta efectuar esta comparación en una malla de $e^{O(H)}$ tiempos, con error de altura $\le e^{-9H}$ y costo $\le C e^{-3H}$ como en [barrera §3](barrera.md). Para tiempos separados se usa la lista original. El uso del módulo con datos de soporte infinito para una lista finita de tiempos reales y sus proyecciones se justifica agotando con sublistas finitas de la entrada que incluyan el ancla, densas en las parejas de posición y altura. Se pasa por convergencia de los máximos y apertura de la desigualdad de exceso. Se condiciona en las entradas y sólo se aplican las cotas uniformes a entradas permitidas.

En esa malla de tiempos el recorte de [cortes §3](cortes.md) limita las entradas de ambos ensayos a $[-Jq,Jq]$ con $J$ fijo grande, por unión a costo $\le e^{-3H}$. Al llevar cada punto de $F$ a un nodo cercano se admiten las dos cajas ampliadas una unidad, usando que toda entrada de una caja se aproxima en la otra ampliada y el máximo libre domina el restringido. El costo en altura es $\le 3T^{-\kappa'}$ salvo probabilidad $O(T^{-\kappa'})$ para algún $\kappa'>0$, por el acoplamiento de §2 con Markov, el módulo browniano a distancia $\Delta_T$ por reflexión sobre $O(T^{2/3}(1+Jq))$ intervalos, y (RedondearCorte) en las capas macroscópicas. Así los dos máximos con los umbrales restados difieren en la malla en a lo sumo ese error. Para pagar los desplazamientos de los umbrales basta (BandaComun) en la referencia con dato $F$, condicionando en la entrada y agotando como para el módulo. Tomando $H=\lfloor\epsilon(\log T)^{1/40}\rfloor$ o el análogo con $1/10$ según el caso, todo el error es $\le C e^{-H}$. Las familias infinitas se tratan como en [barrera §4](barrera.md), usando monotonía de las alturas físicas en la red y semicontinuidad inferior del supremo de las funciones continuas en la referencia.

Por último, la media de $W_t(y)$ es $2u y+t u^2$ por la estacionariedad y la simetría de inclinación del paisaje, con media cero sin deriva como en [referencia](../paisaje/referencia.md). Por estacionariedad de OSBD,
$$
   \mathbb E W^T_t([y])
    =\frac{Tt(v(r_T)-v(r_0))+(r_0-r_T)k}{\sigma T^{1/3}}
    = 2u y+t u^2+O(T^{-\kappa''})
$$
para algún $\kappa''>0$ por (CurvaturaPotencia) y $\tau^2=2\sigma v''(r_0)$. Las diferencias de centrado se absorben en la misma banda de la referencia aplicando el argumento anterior con umbrales traducidos. Esto prueba la versión centrada.

