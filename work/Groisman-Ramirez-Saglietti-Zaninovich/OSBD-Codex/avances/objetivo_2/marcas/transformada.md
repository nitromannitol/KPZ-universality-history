# Las potencias de todas las brechas con el término microscópico sustraído

## 1. Funciones de un exponente complejo

Conservamos (CU) y las dos listas de [puntos §3](puntos.md). En cada ventana de longitud $N$ consideramos sus brechas internas de longitudes $G_j^{\rm int}$ en unidades de longitud, y escribimos $V_j^N=G_j^{\rm int}/N$ en orden decreciente, omitiendo longitudes cero. Ponemos $l=\delta\sqrt{N/(2\chi(\rho))}$, con $0<l\le A$, y admitimos cualquiera de los dos condicionamientos de presencia. Para cada lista $\iota=s,t$ definimos con [reparto](reparto.md)
$$
 \begin{aligned}
     A_\iota(N,z)&=z\int_0^N a_\iota(m)m^{z-1}\,dm
            =\frac{\lambda_\iota(\rho)}{d_0}
                       \mathbb E^\circ_{\iota,\rho}[\min(d_0G,N)^z],\\
     T_{\iota,N}(z)&=\sum_j(V_j^N)^z
                                  -\frac{Z_N}{N^z} A_\iota(N,z)
                             \qquad(\Re z>0).
 \end{aligned}
$$
Las potencias usan el logaritmo real del argumento positivo. La igualdad para $A_\iota$ se obtiene integrando la cola. En estas fórmulas $Z_N$ es la masa de la lista considerada.

En la referencia $\mathcal C_l$ de [Euler visible](../unidades/euler.md), $0\le l\le A$, sean $M=D_P(1)/2$, $D=\sqrt{2/\pi}M$ y $C(u)$ la cuenta de brechas internas de longitud $>u$ en el soporte de $dD_P$ en $[0,1]$. Ponemos
$$
            T_l(z)=z\int_0^1 u^{z-1}
                               \left(C(u)-D u^{-1/2}\right)du .
$$
Es casi seguramente holomorfa para $\Re z>1/4$, con norma $L^2$ acotada uniformemente en $l$ para el supremo sobre cada compacto de ese semiplano. En efecto (CuentaContinua) de [cuenta](../unidades/cuenta.md) da
$$
                     \|C(u)-D u^{-1/2}\|_2\le C_A u^{-1/4}.
$$
Se integra el mayorante absoluto en el compacto, usando Minkowski y agotando el semiplano. Para $\Re z>1/2$,
$$
         T_l(z)+\frac{zD}{z-1/2}=\sum_j V_j^z ,
$$
con $V_j$ las longitudes internas en la referencia. La convergencia absoluta vale por (CuentaBrechas) de [partición](../unidades/particion.md). La misma fórmula a la izquierda da una continuación meromorfa con residuo $D/2$ en $1/2$.

## 2. Una aproximación en los dos cortes

Hay $\zeta\in(0,1/4)$ localmente uniforme tal que para cada compacto $K$ del semiplano $\Re z>1/2-\zeta$ y cada entero $k\ge0$, en el mismo acoplamiento de (SoporteVisible),
$$
    \mathbb E\sum_{\iota=s,t}
             \sup_{z\in K}\left|
                 T_{\iota,N}^{(k)}(z)-T_l^{(k)}(z)\right|
                     \le C_{A,K,k}\Lambda_N^{-e_K},
                      \qquad e_K>0 .
 \tag{PotenciasCentradas}
$$
La esperanza incluye el condicionamiento elegido. Las dos funciones aleatorias se aproximan por **una misma función** en todo el compacto.

En efecto tomamos para $\zeta$ el exponente de (CuentaCentrada) reducido a menos de $1/4$. En cada lista $T_{\iota,N}$ tiene representación integral con factor $z u^{z-1}$ y paréntesis
$$
                  C_N(Nu)-Z_N a_\iota(Nu).
$$
Por (CuentaCentrada), en primera norma ese paréntesis está acotado por $C_A (u\vee N^{-1})^{\zeta-1/2}\le C_A u^{\zeta-1/2}$. Fijado $s=\inf_{z\in K}\Re z$, la contribución al supremo de la integral hasta $h<1$ es en esperanza $\le C_K h^{s+\zeta-1/2}$ tanto para la lista como para la referencia.

En lo restante usamos $h\ge N^{-1/2}$. Escribiendo $D_N=b_\rho Z_N/\sqrt N$, por (ColaEnLongitud) y (MasaDosCortes)
$$
          \mathbb E\left|Z_N a_\iota(Nu)-D_N u^{-1/2}\right|
                       \le C_A\Lambda_N^{-e_0}u^{-1/2}
                         \qquad(h\le u\le1)
$$
con $e_0>0$, usando $\Lambda_{\sqrt N}=\exp((\log(2+\sqrt N))^{1/40})$. Por (SoporteVisible), con $\epsilon=C_A\Lambda_N^{-e_1}$, las listas tienen sus términos ordenados a distancia $\le 2\epsilon$ de los correspondientes de la referencia, completando por ceros, y $|D_N-D|\le C\epsilon$, salvo costo $\epsilon$. Aquí se usan la lectura de las alturas en los extremos de los dos intervalos y [partición §3](../unidades/particion.md), con la reflexión para el tiempo. En particular $\mathbb E|D_N-D|\le C_A\sqrt\epsilon$ por los segundos momentos. Los momentos de la propia masa bajo la otra condición están acotados porque esa masa se anula en ausencia, como en [reparto §1](reparto.md).

Para $h>4\epsilon$ en el éxito basta incluir los rangos con algún término $>h$. Son a lo sumo $2/h$ por la suma de longitudes, y cada diferencia de indicadores de excedencia en ese rango tiene integral en $u$ de a lo sumo $2\epsilon$. En el fallo cada cuenta de excedencias es $\le 1/h$ en el tramo. Así
$$
               \mathbb E\int_h^1 |C_N(Nu)-C(u)|\,du
                              \le C_A\epsilon/h .
$$
Como $|z u^{z-1}|\le C_K/h$, todos los errores en este tramo se acotan en primera media del supremo por
$$
                C_{A,K} h^{-2}(\Lambda_N^{-e_0}+\sqrt\epsilon).
$$
Tomando $h=\Lambda_N^{-a}$ con $a>0$ suficientemente chico y ajustando para $N$ acotado se prueba (PotenciasCentradas) con $k=0$. Se usa un compacto ligeramente ampliado y la fórmula de Cauchy para las derivadas.

Para $N\to\infty$ y $l=l_N\to0$ se obtiene convergencia en ley de las funciones discretas a $T_0$ en cada compacto junto con los soportes y las masas normalizadas correspondientes. Se usa el cambio de ley en variación total de [partición §4](../unidades/particion.md) para la referencia continua. En el interior del semiplano anterior los momentos con factores logarítmicos fijos se leen por derivación. No se afirma un error uniforme al crecer el orden de derivación.
