# Verificación para el paisaje dirigido

## Geometría de referencia

Tomamos $R=\mathcal L$ en la normalización de [Dauvergne, Ortmann y Virág, versión 7, §10](https://arxiv.org/pdf/1812.00309v7#page=53), abreviado DOV. La definición 10.1 y el teorema 10.9 dan continuidad, composición simultánea e independencia de los núcleos en intervalos temporales con interiores disjuntos. Para la independencia de las restricciones enteras basta subdividir en los extremos de cualquier colección finita de subintervalos internos. Cada núcleo se recupera de los elementales por composición, con supremos sobre racionales por continuidad. Se pasa a las restricciones por separabilidad. El lema 10.2 da estacionariedades y escala. En particular $t^{-1/3}R_t(t^{2/3}x;t^{2/3}y)$ tiene la ley de $R_1(x;y)$. Por traslación común y cizalla el campo $R_1(x;y)+(x-y)^2$ es estacionario en las dos coordenadas por separado. En el cuadrado unidad su supremo en módulo tiene todos los momentos por la [proposición 10.6 de DOV](https://arxiv.org/pdf/1812.00309v7#page=58) a duración uno. Esto prueba (Par) y permite aplicar (Global) y el recorte.

## Incrementos estacionarios y media con deriva

Por [Busani, Seppäläinen y Sorensen, versión 8, teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7), para todo $t>0$ se tiene
$$
          R_t\beta-(R_t\beta)(0)\ \stackrel{\rm ley}=\ \beta .
 \tag{Marginal-referencia}
$$
En efecto tomamos el horizonte estacionario independiente del paisaje y sólo la componente de índice cero. Por [§§2.3–2.4 del mismo trabajo](https://arxiv.org/pdf/2203.13242v8#page=6), esa componente es un browniano bilateral de varianza 2 por unidad y sin deriva, y la evolución es el supremo de la suma con el paisaje en la convención de este capítulo. Se utiliza únicamente la invariancia de la marginal reanclada. La altura en cero puede depender de los incrementos.

Para $m_t=\mathbb E(R_t\beta)(0)$ hay integrabilidad por (Global). La independencia de la losa posterior y (Marginal-referencia) dan $m_{s+t}=m_s+m_t$ por composición, separando el valor en cero de la primera salida antes de promediar. La escala da $m_t=t^{1/3}m_1$, de modo que $m_1=0$. En duración uno y destino cero, escribamos $K(x)=R_1(x;0)+x^2$. Sustituyendo $x=u+z$,
$$
 (R_1(\beta+2u\,\mathrm{id}))(0)
 =u^2+\beta(u)+\sup_z\{\beta(u+z)-\beta(u)+K(u+z)-z^2\}.
$$
El último supremo tiene la ley de $(R_1\beta)(0)$ por estacionariedad de $K$ y de los incrementos, e independencia de ambos procesos. Junto con (Marginal-referencia) y la escala del paisaje esto prueba (Est).
