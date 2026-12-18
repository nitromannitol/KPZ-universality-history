# Varianzas y correlaciones en la ventana característica

## 1. Una tasa para el variograma

Tomamos el equilibrio ordinario a pendiente $r_0$ y usamos
$$
 \begin{aligned}
      V_T(j)&=\operatorname{Var}(h_j(T)-h_0(0)),\\
      m&=\lfloor cT\rfloor,\qquad
      R=\tau T^{2/3},\qquad y_j=(j-m)/R .
 \end{aligned}
$$
Uniformemente en $|y_j|\le A$ con $A$ fijo y direcciones en compacto interior, hay $a>0$ tal que
$$
      \frac{V_T(j)}{\sigma^2 T^{2/3}}
         =\mathcal V(y_j)+O(T^{-a}),\qquad
      \mathcal V(y)=2\mathbb E|y+\mathcal Z|.
 \tag{VarCaracteristica}
$$
Aquí $\mathcal Z$ es la posición de (EntradaDestino) de [aplicaciones](aplicaciones.md) para la entrada browniana sin función adicional.

En efecto la variable cuya varianza se calcula en las unidades del miembro izquierdo, después de centrar, es en ley
$$
                 \max_i \{E_{i+j-m}+D_T(x_i;0)\}.
$$
Usamos la traslación de los relojes por $j-m$ independiente de la entrada. Es el argumento de [aplicaciones §1](aplicaciones.md) para el premio solo, acoplando ahora las entradas en radio aumentado en $A+1$. Contra los rectángulos se compara con $\beta(x_i+y_j)+U(-x_i)$. Para el recorte de los máximos tanto discretos como continuos se puede restar el valor de la entrada en $i=0$ o $x=0$, pues los incrementos tienen la ley de la entrada original, sin requerir independencia con el valor restado. Estos valores en el ancla adicional tienen momentos uniformes por (Ventanas) y el máximo gaussiano. La oscilación de la referencia para pasar al continuo se estima por (ModuloCaja) y la cota browniana, la anticoncentración por (UnNivel) condicionalmente en toda la entrada. Así se obtiene el error de potencia para la función de distribución del máximo y sus primeros dos momentos. La varianza de la referencia es la de $\mathfrak h_\beta(1,y_j)$ por traslación. Es $\mathcal V(y_j)$ por [consecuencias §3 del tomo II](../paisaje/consecuencias.md), (Variograma).

En particular para dos puntos de observación espacio-temporales anclados en cero, a tiempos $Ts,Tt$ con $s,t$ en compacto positivo y $t-s$ separado de cero, el error de la fórmula de covarianza de esa nota es asimismo de potencia. Basta polarizar las tres varianzas estacionarias, reescalar a cada duración y usar la constante Lipschitz dos de $\mathcal V$ para el redondeo. Para tiempos iguales se usa (PerfilPotencia) de [perfil](../tasas/perfil.md) para la tercera varianza, con la cota $C|i-j|$ para distancias $\le T^{1/3}$. En ambos casos se trabaja a posiciones transversales acotadas en las unidades de $T$.


## 2. Función de estructura en ventanas mesoscópicas

Sea $\eta_j=h_{j-1}-h_j$ y $C_T(j)=\operatorname{Cov}(\eta_j(T),\eta_0(0))$. Se tiene exactamente
$$
                2C_T(j)=V_T(j+1)+V_T(j-1)-2V_T(j)
$$
por polarización de las diferencias y estacionariedad espacial. Para $\phi$ continua, con soporte en $[-A,A]$ y segunda derivada distribucional de variación total finita, escribimos $\phi_R$ para su interpolación lineal en la red $R^{-1}\mathbb Z$. Entonces
$$
   \left|\sum_j C_T(j)\phi(y_j)
                         -\chi\,\mathbb E\phi_R(-\mathcal Z)\right|
                    \le C_A T^{-a}\|\phi''\|_{\rm TV}.
 \tag{Estructura}
$$
En efecto $2\sigma^2T^{2/3}=\chi R$. En la segunda diferencia del término principal $\chi R\mathbb E|y_j+\mathcal Z|$ aparece dos veces la función triangular que interpola el nodo $y_j$ en $-\mathcal Z$, multiplicada por $\chi$ y promediada. Para el error se traslada la diferencia a $\phi$. La suma de los módulos de las diferencias segundas es $\le R^{-1}\|\phi''\|_{\rm TV}$ porque cada una es la integral contra $\phi''$ de un triángulo de altura $R^{-1}$ y los triángulos suman $R^{-1}$. Se aplica (VarCaracteristica) en la ventana ampliada.

Por (LugarAiry) la ley de $-\mathcal Z$ tiene densidad acotada $p$. Si $\psi$ es de clase $C^2$, de soporte compacto y de integral uno, sea $\phi(y)=b^{-1}\psi((y-z)/b)$ para $0<b\le1$ y $z$ en un compacto fijo. Se obtiene uniformemente
$$
 \begin{split}
    \sum_j C_T(j)\, b^{-1}\psi((y_j-z)/b)
         =\chi\int\psi(u)p(z+bu)\,du
                     + O\left((T^{-a}+R^{-2})b^{-2}\right).
 \end{split}
 \tag{VentanaEstructura}
$$
Para retirar la interpolación basta la densidad acotada y $\|\phi_R-\phi\|_1\le(8R^2)^{-1}\|\phi''\|_{\rm TV}$. En cada celda $[l,r]$ la diferencia se expresa mediante el núcleo de Green de la segunda derivada con bordes nulos contra $\phi''$. La integral en la primera variable del módulo del núcleo a fuente $s$ es $(s-l)(r-s)/2\le 1/(8R^2)$. Se suman las celdas, sin contribución de las masas en los bordes. Por tanto en cada punto de Lebesgue de $p$ el promedio converge a $\chi p(z)$ aun tomando $b=T^{-\theta}$ para $0<\theta<\min(a/2,2/3)$. Esta conclusión admite covarianzas individuales de cualquier signo. No es una afirmación de límite local en una sola fila.

