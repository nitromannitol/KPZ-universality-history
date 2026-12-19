# Invariancia condicionada a sumas exactas

## 1. Límites locales en el equilibrio ordinario

Usamos [malla](malla.md), con $i_0=0$ y $t_j=i_j/n$, $d\le t_j-t_{j-1}\le C$. Escribimos $Y_n$ para la interpolación de $(h_i-h_0+\rho i)/\sqrt n$ en $i/n$ y $W=\sqrt{\chi(\rho)}\mathcal B$ para el límite bilateral. Sea $A\ge m C$ fijo. Para $\boldsymbol k\in\mathbb Z^m$ ponemos
$$
    z_j=(k_j-\rho l_j)/\sqrt n,\quad
    p(\boldsymbol z)=\prod_{j=1}^m
       \frac{\exp\{-z_j^2/(2\chi(\rho)(t_j-t_{j-1}))\}}
           {\sqrt{2\pi\chi(\rho)(t_j-t_{j-1})}} .
$$
Sea $W^{\boldsymbol z}$ el browniano condicionado a $W(t_{j-1})-W(t_j)=z_j$, con su versión de puentes independientes entre las alturas prescritas $-\sum_{h\le j}z_h$ y con incrementos exteriores libres independientes. Bajo (CU), en compactos interiores de pendientes existen $\gamma>0,C'$ tales que
$$
 \boxed{\displaystyle
  \left|n^{m/2}\mathbb E_{\mu_\rho}
          [F(Y_n)\mathbf1_{\{S=\boldsymbol k\}}]
         -p(\boldsymbol z)\mathbb E F(W^{\boldsymbol z})\right|
                                    \le C' n^{-\gamma}.}
 \tag{PuenteLocal}
$$
La cota es uniforme en los enteros, los sitios admitidos y los tests $|F|\le1$ de constante Lipschitz a lo sumo uno en $C([-A,A])$ para la norma uniforme. En particular
$$
       \sup_{k\in\mathbb Z}
       \left|\sqrt n\,\mathbb P_{\mu_\rho}\{h_0-h_n=k\}
         -\frac1{\sqrt{2\pi\chi(\rho)}}\exp\left(
                         -\frac{(k-n\rho)^2}{2n\chi(\rho)}\right)
       \right|\le C' n^{-\gamma}.
 \tag{Enteros}
$$
Al dividir en (PuenteLocal) para $\boldsymbol z$ acotado obtenemos la invariancia de los puentes con error de potencia. La misma conclusión vale hasta $|\boldsymbol z|\le c_1\sqrt{\log n}$ con $c_1>0$ suficientemente pequeño disminuyendo la potencia. En ese rango se obtiene además el equivalente relativo de la probabilidad y en particular su positividad para $n$ grande.

## 2. Inversión sin test y una aproximación suave

Por (PerfilPotencia) de [perfil](../tasas/perfil.md), la función característica de $(S-\rho\boldsymbol l)/\sqrt n$ difiere de la de los incrementos con signo negativo de $W$ en a lo sumo $C(1+|\boldsymbol u|) n^{-\delta}$ con $\delta>0$. En las variables de [malla](malla.md) se tiene
$$
       q\le 2|\boldsymbol u|_\infty,\qquad
             |\boldsymbol u|_\infty\le m q
$$
por la desigualdad triangular en el toro. Invertimos en $\boldsymbol u\in[-\pi\sqrt n,\pi\sqrt n]^m$, con factor $(2\pi)^{-m}$. Para $q\le L=n^\lambda$, el costo integrado del error es $\le C L^{m+1}n^{-\delta}$. Para $q>L$ vale (IntegralAlta) con $F=1$ y la elección móvil. La cola gaussiana cuesta $C e^{-d' L^2}$ incluyendo el exterior del toro, pues $\chi$ está separada de cero localmente. Esto prueba (PuenteLocal) para $F=1$ tomando $\lambda$ pequeño. En particular
$$
                       \sup_{\boldsymbol k} n^{m/2}
                                     \mathbb P(S=\boldsymbol k)\le C .
 \tag{CotaEnteros}
$$

Para extenderlo al perfil completo fijamos una función real par $C^\infty$ de soporte compacto $\psi$ en $\mathbb R^m$, igual a uno en $|\boldsymbol u|_\infty\le m$. Sea $\phi$ su transformada inversa con factor $(2\pi)^{-m}$ y $\phi_L(x)=L^m\phi(Lx)$. Tiene integral uno. Con $X=(S-\rho\boldsymbol l)/\sqrt n$, por (PerfilPotencia) aplicado al producto y por desintegración gaussiana se tiene
$$
 \begin{aligned}
  \mathbb E[F(Y_n)\phi_L(X-\boldsymbol z)]
      &=\int_{\mathbb R^m}\phi_L(y-\boldsymbol z)
                                p(y)\mathbb E F(W^y)\,dy
                           +O(L^{m+1} n^{-\delta})\\
      &=p(\boldsymbol z)\,\mathbb E F(W^{\boldsymbol z})
                            +O(L^{-1}+L^{m+1}n^{-\delta}).
 \end{aligned}
$$
En efecto $X$ es el vector de incrementos negativos del perfil y la norma acotada Lipschitz del producto es $O(L^{m+1})$. Al variar $y$, se pueden conservar los mismos puentes centrados y los mismos incrementos exteriores, cambiando las alturas por una función lineal a trozos de norma $\le C_m|\Delta y|$. También $p$ tiene norma acotada Lipschitz uniforme. Se usa $\int |x|\,|\phi(x)|\,dx<\infty$. El núcleo puede tener signo. Por (CotaEnteros) y el decaimiento rápido de $\phi$,
$$
            \sup_{\boldsymbol z}\mathbb E|\phi_L(X-\boldsymbol z)|\le C
                         \qquad(1\le L\le\sqrt n).
$$
Se suma en la malla de paso $L/\sqrt n$.

## 3. Sacar el test de las últimas evoluciones

Tomamos $\lambda<\min(1/2,\delta/(m+1))$, $R_0=L=n^\lambda$ y $T$ como en [malla](malla.md). En el equilibrio en $-T$ definimos $\widehat Y_n$ con la misma fórmula que $Y_n$, trasladando todas las filas por $-\lfloor cT\rfloor$. Por (ColaLosa) de [losa](../tasas/losa.md) para cada destino $i$ en la ventana ampliada en una fila,
$$
 h_i(0)-h_{i-\lfloor cT\rfloor}(-T)
                 +\rho\lfloor cT\rfloor-v(\rho)T
$$
tiene módulo $\le L^{\xi/2}T^{1/3}$ salvo probabilidad $\le C e^{-d' L^{\xi/2}}$. Esta evaluación corresponde al índice $k_0=i-\lfloor cT\rfloor$ en aquella fórmula. Restando la del origen, uniendo en $O_A(n)$ destinos e interpolando, obtenemos
$$
            \|Y_n-\widehat Y_n\|_{[-A,A]}\le 2 L^{-\xi/2}
$$
salvo costo $O_p(n^{-p})$ para todo $p$ fijo. Así, tanto en la expresión exacta multiplicada por $n^{m/2}$ como en la suavizada, se puede cambiar $F(Y_n)$ por $F(\widehat Y_n)$ a costo $O(L^{-\xi/2})$. Para ello se usan las dos cotas en valor absoluto de §2 y, en el fallo, las cotas deterministas $2n^{m/2}$ y $C L^m$.

Con el test pasado, por inversión la diferencia entre el término exacto y el suave se acota por
$$
     C \int_{q>L}\left|\mathbb E F(\widehat Y_n)
                       e^{i\boldsymbol\theta\cdot S}\right|\,d\boldsymbol u .
$$
En efecto $\psi(\boldsymbol u/L)$ está soportada en el toro para $n$ grande y es idénticamente uno donde $q\le L$. Los dos centramientos sólo inducen la misma fase determinista. Por (IntegralAlta) con $R_0=L$, tomando $p$ suficientemente grande, se obtiene un error de potencia. Juntando las tres comparaciones se prueba (PuenteLocal). Cambiar el test por el pasado directamente en toda la integral de frecuencias bajas tendría un factor de volumen $L^m$ que aquí se evita.

