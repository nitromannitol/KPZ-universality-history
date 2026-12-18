## Unicidad de la ley límite y precisión del enunciado

En el campo subsecuencial de OSBD y en el de referencia se han probado las hipótesis del teorema de comparación. (Transición) y (Unicidad-campo) dan $A\stackrel{\rm ley}=\mathcal L$. La conclusión se aplica a cualquier sucesión determinista de pendientes en el compacto. Con la métrica de convergencia uniforme sobre compactos en $\{(x,s;y,t):s<t\}$ y la distancia acotada Lipschitz que induce convergencia débil de leyes sobre ese espacio de funciones continuas, resulta
$$
 \lim_{T\to\infty}\sup_{r\in K}
 d_{\rm BL}(\operatorname{Ley}(\widetilde A_T),\operatorname{Ley}(\mathcal L))=0 .
 \tag{Paisaje}
$$
En efecto, en caso contrario se extraería una subsucesión testigo y luego otra en que las pendientes y las leyes convergen, con la ley límite recién identificada. La interpolación $\widetilde A_T$ se definió en la prueba de compacidad. En todo compacto interior, la diferencia uniforme con (Campo-OSBD) tiende a cero en probabilidad, uniformemente en la pendiente. La probabilidad de algún fallo de acceso en ese compacto es $\le C e^{-kT}$. En los crudos con $H=-\infty$ se considera que la distancia es infinita en tal fallo. Ésta es una aproximación por campos continuos. La uniformidad de leyes se formula para cada parámetro determinista y permite cambiarlo con $T$.

## Semilla y centrado exacto

La conclusión para la semilla también se sigue de (Transición) por sí sola, una vez probada la compacidad y verificadas las hipótesis de la comparación en todo límite. En efecto, una espiga de altura cero en el origen identifica la sección entera hacia delante en cada uno de esos límites. Por [DOV, definiciones 10.1 y 8.1](https://arxiv.org/pdf/1812.00309v7#page=40), $\mathcal L(0,0;y,1)$ tiene la ley de la curva superior del ensamble parabólico de Airy. En la notación de [MQR, (4.14)](https://arxiv.org/pdf/1701.00018v3#page=26) es $\mathcal A_2(y)-y^2$. En particular en el origen su ley es Tracy–Widom GUE por [DOV, teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15).

Para $c=(k-1)/T$ y $r=(v')^{-1}(c)=-G'(c)$ el extremo de (Campo-OSBD) en $y=0$, $t=1$ es exactamente $k-1$. La identidad $Tv(r)-r(k-1)=TG(c)$ da
$$
 \frac{H^+(T,k-1)-T G((k-1)/T)}{\sigma(r)T^{1/3}}
                   \ \Longrightarrow\ {\rm TW}_{\rm GUE}.
 \tag{GUE}
$$
La afirmación es uniforme en compactos interiores de direcciones cubiertas por las hipótesis y también en el umbral de la función de distribución, por [continuidad de la ley límite, Tracy y Widom, (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7) y una partición finita en cuantiles. La versión condicionada al acceso con $H$ se obtiene quitando un evento de probabilidad exponencialmente pequeña. Por (Puente-E) a orden arbitrario hay convergencia de momentos conjuntos de toda lista finita de evaluaciones con piso, y también en acceso al condicionar en el éxito de toda la lista. En particular si $W$ tiene la ley de (GUE),
$$
 \begin{aligned}
 \mathbb E H^+(T,k-1)&=TG(c)+\sigma(r)T^{1/3}\mathbb E W+o_K(T^{1/3}),\\
 \operatorname{Var}H^+(T,k-1)&=\sigma(r)^2 T^{2/3}\operatorname{Var} W+o_K(T^{2/3}).
 \end{aligned}
$$
Para $n=\lfloor cT+\tau T^{2/3}y\rfloor$, el desarrollo uniforme de la forma, usando $G''(c)=-1/v''(r)$, da
$$
 \frac{T G(n/T)-Tv(r)+r n}{\sigma T^{1/3}}\longrightarrow -y^2
$$
en compactos de $y$. Por consiguiente el centrado por la tangente da la sección parabólica y el centrado exacto $TG(n/T)$ da $\mathcal A_2(y)$. Para el redondeo $n=\lfloor cT\rfloor$ la diferencia entre $TG(c)$ y $TG(n/T)$ es acotada. Para una sucesión general $n/T\to c$ el teorema usa la dirección efectiva.
