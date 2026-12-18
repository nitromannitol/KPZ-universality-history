# El segundo término aleatorio de la suma de raíces

## 1. El término local

Conservamos los índices y la ley de [transformada](transformada.md). Para cada corte definimos
$$
  k_\iota(\rho)=\frac12\int_0^\infty
          \left(a_\iota(m)-b_\rho m^{-1/2}\mathbf1_{\{m\ge1\}}\right)
                                                  \frac{dm}{\sqrt m}.
$$
La integral converge absolutamente, también al multiplicar el integrando por cualquier potencia fija de $|\log m|$, por (ColaEnLongitud) de [reparto](reparto.md). Su cola desde $N$ se acota por $C\Lambda_N^{-e}$ reduciendo $e$, por el cambio de variable $\log m$. En particular
$$
   A_\iota(N,1/2)=\tfrac12 b_\rho\log N+k_\iota(\rho)+O(\Lambda_N^{-e}).
$$
La constante es continua en la pendiente y se relaciona con la de (ConstanteCritica) de [Mellin](../microscopico/mellin.md) en unidades físicas, que designamos aquí por $C_{\rho,\iota}$,
$$
      k_\iota(\rho)=\frac{C_{\rho,\iota}}{\sqrt{d_0}}
                +b_\rho\left(1+\frac{\gamma_{\rm E}-\log(4\chi)}2\right).
 \tag{ConstanteLocal}
$$
En efecto, con $F_0,R_0$ de esa nota, $\int_0^m a_\iota(u)\,du=F_0(m/d_0)$. Integrando por partes y usando que $F_0(s)=O(s)$ en cero,
$$
 A_\iota(N,1/2)=\frac{F_0(N/d_0)}{2\sqrt N}
             +\frac1{4\sqrt{d_0}}\int_0^{N/d_0} F_0(s)s^{-3/2}\,ds .
$$
El primer término tiende a $b_\rho$ por (BrechaInfinita). El segundo vale $\frac12 b_\rho\log(N/d_0)$ más el término integral de (ConstanteCritica) dividido por $\sqrt{d_0}$, salvo $o(1)$. Allí $K^2=2\chi/d_0$ y $B=b_\rho\sqrt{d_0}$. Al restar $\frac12 b_\rho\log N$ resulta (ConstanteLocal), incluida la continuidad por la ya probada para $C_{\rho,\iota}$.

## 2. El término común

Para evitar ambigüedad en las dos masas, ponemos $M_{\iota,N}=Z_N/\sqrt{2\chi N}$ en cada lista. Se tiene conjuntamente en la construcción de (PotenciasCentradas)
$$
 \boxed{\displaystyle
   \sum_j\sqrt{V_j^N}
          -\frac{M_{\iota,N}}{\sqrt{2\pi}}\log N
       =T_l(1/2)+\sqrt{2\chi}\,M k_\iota(\rho)
                              +O_{L^1}(\Lambda_N^{-e}) .}
 \tag{RaicesCentradas}
$$
En efecto $D_N=b_\rho Z_N/\sqrt N=\sqrt{2/\pi}M_{\iota,N}$. Se usa (PotenciasCentradas) en $1/2$, §1 y la cota de la demostración de [transformada §2](transformada.md) para $M_{\iota,N}-M$. Incluso se puede reemplazar $M_{\iota,N}$ por $M$ en el término logarítmico porque $\log N$ se absorbe en la tasa, reduciendo el exponente.

Por tanto al restar las sumas de raíces de las dos listas, la contribución $T_l(1/2)$ se cancela. El resultado es
$$
       \sum_j\sqrt{V_{j,s}^N}-\sum_j\sqrt{V_{j,t}^N}
          =\sqrt{2\chi}\,M
                  \left(C_{\rho,s}-\frac{C_{\rho,t}}{\sqrt c}\right)
                               +O_{L^1}(\Lambda_N^{-e}) .
 \tag{DiferenciaRaices}
$$
Los dos términos de la izquierda provienen del mismo ambiente, y el tiempo se mide en longitud $c$ veces la duración. No se ha probado que el coeficiente de la diferencia sea no nulo.

La parte común es explícita en términos de la lista del subordinador de [intervalos](../unidades/intervalos.md),
$$
             T_l(1/2)=\frac12\int_0^1
                          (\sqrt u\, C(u)-\sqrt{2/\pi}M)\frac{du}u .
$$
En particular a $l=0$ la ley usa la partición de un puente browniano y la longitud aleatoria del lapso entre los dos extremos. La sustracción se hace con la masa de esa misma partición.

## 3. Exponentes cercanos y a ambos lados

Para $\Re z\in(1/2-\zeta,1/2)$, con $\zeta$ de (PotenciasCentradas), la media puntual sin truncar
$$
     A_\iota(\infty,z)=\frac{\lambda_\iota(\rho)}{d_0}
                                      \mathbb E^\circ_{\iota,\rho}(d_0G)^z
$$
es finita. Uniformemente en compactos de esa franja, con error $O_{L^1}(\Lambda_N^{-e})$ del supremo, se tiene
$$
    \sum_j(V_j^N)^z - \frac{Z_N}{N^z} A_\iota(\infty,z)
                =T_l(z)+\frac{zD}{z-1/2}+O_{L^1}(\Lambda_N^{-e}).
 \tag{SubcriticoAleatorio}
$$
En efecto el término adicional sustraído es
$$
    \frac{z Z_N}{N^z}\int_N^\infty a_\iota(m)m^{z-1}\,dm
               =\frac{zD_N}{1/2-z}+O_{L^1}(\Lambda_N^{-e})
$$
por (ColaEnLongitud) y la distancia positiva del compacto al borde. Usamos la comparación de $D_N$ con $D$. En el semiplano $\Re z>1/2$ se obtiene la misma expresión a la derecha sin sustracción a la izquierda. En efecto en la integral de $A_\iota(N,z)$ el tramo hasta $\sqrt N$ tras multiplicar por $Z_N/N^z$ cuesta una potencia inversa de $N$ por (ColaEnLongitud) y la primera norma de $Z_N/\sqrt N$. En el resto se sustituye $a_\iota(m)$ por $b_\rho/\sqrt m$ y se integra con costo de error $\le C\Lambda_N^{-e}$ en primera norma. Se completa la integral de esa potencia desde cero con el mismo tipo de error. Las conclusiones valen con cualquier número fijo de derivadas por la fórmula de Cauchy.

Para $L=\log N$ y $z=1/2+w/L$, uniformemente en $w$ en un compacto complejo,
$$
  \begin{aligned}
    \sum_j(V_j^N)^z
       &= D(L/2+w)\frac{1-e^{-w}}w
              +\sqrt{2\chi}\,M e^{-w} k_\iota(\rho)
              +T_l(1/2)+O_{L^1}(L^{-1}).
  \end{aligned}
 \tag{TransicionRaices}
$$
Se usa el valor uno del cociente en cero. El término en $D$ viene de integrar $b_\rho m^{-1/2}$ en $[1,N]$ dentro de $A_\iota$, con cambio de $D_N$ a $D$. Para la diferencia restante se usa §1. En $1\le m\le N$ el factor $m^{w/L}$ difiere de uno en a lo sumo $C(\log m)/L$, y para $m<1$ en a lo sumo $C m^{-1/4}|\log m|/L$ para $L$ grande. Esto da el segundo término con error $O_{L^1}(L^{-1})$, pues $z=1/2+O(1/L)$. En (PotenciasCentradas) se usa la primera derivada de la referencia para cambiar a $1/2$. De nuevo el error vale en supremo y con derivadas de orden fijo en $w$.
