# Verificación para el paisaje dirigido

## Geometría de referencia

Tomamos $R=\mathcal L$ en la normalización de [Dauvergne, Ortmann y Virág, versión 7, §10](https://arxiv.org/pdf/1812.00309v7#page=53), abreviado DOV. La definición 10.1 y el teorema 10.9 dan continuidad, composición simultánea e independencia de los núcleos en intervalos temporales con interiores disjuntos. Para la independencia de las restricciones enteras basta subdividir en los extremos de cualquier colección finita de subintervalos internos. Cada núcleo se recupera de los elementales por composición, con supremos sobre racionales por continuidad. Se pasa a las restricciones por separabilidad. El lema 10.2 da estacionariedades y escala. En particular $t^{-1/3}R_t(t^{2/3}x;t^{2/3}y)$ tiene la ley de $R_1(x;y)$. Por traslación común y cizalla el campo $R_1(x;y)+(x-y)^2$ es estacionario en las dos coordenadas por separado. En el cuadrado unidad su supremo en módulo tiene todos los momentos por la [proposición 10.6 de DOV](https://arxiv.org/pdf/1812.00309v7#page=58) a duración uno. Esto prueba (Par) y permite aplicar (Global) y el recorte.

## Inversión sin perder el nivel de altura

Consideremos el TASEP en alturas de pendientes $\pm1$, con cada máximo estricto descendiendo dos unidades a tasa uno. Inicialmente las pendientes son independientes simétricas y $H_0(0)=0$. Escribamos $H_s^\circ=H_s-H_s(0)$ y $C_s=H_s(0)-H_0(0)$. Probaremos
$$
 (H_0^\circ,H_s^\circ,C_s)\ \stackrel{\rm ley}=
 (-H_s^\circ,-H_0^\circ,C_s).
 \tag{Inversión-T}
$$
Para un anillo par de al menos cuatro sitios con igual número de signos de cada clase, la ley uniforme de las pendientes es estacionaria. Cada transición intercambia $+,-$ por $-,+$ y en todo estado hay tantos máximos como mínimos. El generador adjunto invierte esas transiciones a tasa uno. Cambiar el signo de las pendientes del proceso invertido restaura la dinámica original. La cantidad de intercambios realizados en el sitio cero se conserva al invertir el camino y cambiar signo. Como $C_s$ es menos dos veces esa cantidad, se obtiene (Inversión-T) en el anillo.

A tiempo microscópico fijo $s$, las pendientes en una ventana inicial convergen a las simétricas independientes por muestreo sin reemplazo. Para que información desde distancia $m$ afecte una lista fija de sitios hasta $s$, incluidos los intercambios del origen, debe ocurrir una cadena de al menos $m-O(1)$ actualizaciones vecinas ordenadas en tiempo. Partiendo hacia atrás de los sitios consultados, el número de sucesiones de longitud $j$ es a lo sumo $C_0 C^j$, y para cada una el número medio de listas ordenadas de marcas es $s^j/j!$, también si se repiten sitios, por los momentos factoriales de Poisson. La cola sumada tiende a cero uniformemente en el tamaño del anillo. Esto pasa la identidad y la estacionariedad a la recta.

Para $t>0$ usemos la [escala (3.1) de Matetski, Quastel y Remenik, versión 3](https://arxiv.org/pdf/1701.00018v3#page=13), abreviado MQR,
$$
 s=2\varepsilon^{-3/2}t,\qquad
 h^\varepsilon(t,x)=\sqrt\varepsilon\,[H_s(2x/\varepsilon)+\varepsilon^{-3/2}t],
$$
con interpolación lineal. El perfil inicial converge en $\mathcal C_*$ al browniano $\beta$. En efecto, en compactos es el principio de invariancia para el paseo simple y en ambas ramas la segunda norma del máximo en módulo hasta radio $2^{j+1}$ es a lo sumo $C2^{j/2}$ para $j\ge0$, $\varepsilon\le1$, por la desigualdad maximal de martingalas. La probabilidad de superar $\eta 2^j$ en alguna corona $j\ge J$ es a lo sumo $C\eta^{-2}2^{-J}$. Esto controla en la norma ponderada el error de cortar con funciones continuas en compactos crecientes. También garantiza, a $\varepsilon$ fijo, que el perfil pertenece a $\mathcal C_*$ casi seguramente.

Para pasar la identidad basta la convergencia conjunta de las evaluaciones finitas de la entrada y de la salida. Por representación de Skorokhod en el espacio separable completo $\mathcal C_*$ realicemos la convergencia inicial casi seguramente a lo largo de cualquier sucesión. Para cada entrada así fijada que converge hay una envolvente lineal común y convergencia local uniforme, que implican la convergencia de hipógrafos de MQR §3.1. Por [MQR, teorema 3.8 y definición 3.12](https://arxiv.org/pdf/1701.00018v3#page=19), condicionalmente en esa sucesión de entradas y con relojes independientes, las distribuciones finitas de salida convergen a las del punto fijo desde el perfil límite. Por [Dauvergne y Zhang, ecuación (6)](https://arxiv.org/pdf/2412.13032v3#page=4), éste se representa por $R_t\beta$ con $R$ independiente. Integrar contra tests continuos acotados de las dos listas da la convergencia conjunta, incluyendo el cero en la lista de salida.

Sean $X=(R_t\beta)(0)$ y $\gamma=R_t\beta-X$. El tercer componente de (Inversión-T) lleva el mismo centrado y escala en ambos lados. Restar al perfil final su altura en cero cancela ese centrado. Obtenemos en distribuciones finitas y luego como ley de perfiles continuos y un escalar
$$
                (\beta,\gamma,X)\ \stackrel{\rm ley}=(-\gamma,-\beta,X).
 \tag{Par-invertido}
$$
En particular $\gamma$ es un browniano de varianza 2. No se ha supuesto independencia entre $\gamma$ y $X$.

Por Tonelli, para todo $\Psi$ boreliano no negativo, la identidad da
$$
 \begin{aligned}
 \int dz\,\mathbb E\Psi(z+\beta,z+X+\gamma)
 &=\mathbb E\int dz\,\Psi(z-\gamma,z+X-\beta)\\
 &=\mathbb E\int dw\,\Psi(w-R_t\beta,w-\beta).
 \end{aligned}
$$
El segundo cambio es $w=z+X$ a realización fija. Ahora $k=w-\beta$ tiene medida $\mu$ bajo la integración y es independiente del núcleo en la medida producto. Por conmutación con constantes, $-R_t(-k)=w-R_t\beta$. Queda (Adj) con el nivel completo.

## Media con deriva

Para $m_t=\mathbb E(R_t\beta)(0)$ hay integrabilidad por (Global). La independencia de la losa posterior y la ley de $\gamma$ dan $m_{s+t}=m_s+m_t$ por composición, separando el valor en cero de la primera salida antes de promediar. La escala da $m_t=t^{1/3}m_1$, de modo que $m_1=0$. En duración uno y destino cero, escribamos $K(x)=R_1(x;0)+x^2$. Sustituyendo $x=u+z$,
$$
 (R_1(\beta+2u\,\mathrm{id}))(0)
 =u^2+\beta(u)+\sup_z\{\beta(u+z)-\beta(u)+K(u+z)-z^2\}.
$$
El último supremo tiene la ley de $(R_1\beta)(0)$ por estacionariedad de $K$ y de los incrementos, e independencia de ambos procesos. Junto con la marginal de (Par-invertido) y la escala del paisaje esto prueba (Est).
