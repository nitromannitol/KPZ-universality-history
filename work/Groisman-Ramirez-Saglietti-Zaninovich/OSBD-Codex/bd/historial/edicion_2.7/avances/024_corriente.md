# 024 · Momentos de la corriente en toda pendiente interior

14 de diciembre de 2026, versión 1. BD clásico lateral en equilibrio minimizante, tasa uno, tiempos y sitios deterministas bajo la ley ordinaria. Usamos 001 v2 §§1–3, 007 v2 §3, 022 y 023 v1. La prueba modifica avances/objetivo_2/forma/momentos_tiempo.md §§1–4 del programa de densidad fija, copia del 14 de diciembre, sustituyendo la separación por mezcla de gradientes por el promedio temporal de una lectura de referencia.

Para $j=v(r)$, $J_0(t)=h_0(t)-h_0(0)$ y cada $q\ge1$ fijo, se tiene uniformemente en compactos de $(-r_*,r_*)$
$$
          \|J_0(t)-jt\|_q
                    \le C_q\sqrt{1+t}\,\log^{3/2}(2+t).
 \tag{137}
$$
No se exige una velocidad característica distinta de cero. La entrada en equilibrio es esencial para el centrado exacto por $jt$ en esta prueba.

## 1. Comparar con una lectura en el futuro

Sea $p\ge2$ par, $t>0$, $Y=J_0(t)-jt$, $\phi(x)=x^{p-1}$ y
$$
      H=(2+t)^{48(p+1)},\qquad D=\lceil 8(t+H+2)\rceil .
$$
Para cada $0<s\le H$ tomamos las lecturas $F=h_0(t)$, $G=h_0(0)$ y $R=h_D(t+s)$ con los coeficientes $1,-1,0$ en 022. Sea $L=\log(2+t)$. Afirmamos que
$$
 \begin{aligned}
 \left|\mathbb E\int_0^{f_0(t)}\phi(Y+w)\,dw
              -\mathbb E[f_D(t+s)\phi(Y)]\right|
       &\le C_p L^3(\mathbb E|Y|^{p-2}+L^{p-2}).
 \end{aligned}
 \tag{138}
$$
Para los potenciales $K_F,K_R$ coinciden las capas del integrando. Tomando $N=D$ en (130), se acota su diferencia en el pasado remoto por una constante. Aplicando (125) desde ese corte hasta cero a ambos potenciales se obtiene para $|K_F(0-)-K_R(0-)|$ la cota de (138). En efecto, todas las duraciones de la comparación son polinómicas en $2+t$, con exponentes dependientes sólo de $p$.

Al atravesar el tiempo cero sólo puede cambiar la respuesta en $G$ de la inserción en ese sitio. En ambos potenciales el coste del cambio en el integrando, integrado en capas y promediado, es a lo sumo
$$
       C_p\,\mathbb E\left[f_0(0)^2
                         (|Y|+2 f_0(0))^{p-2}\right].
$$
Esto está dentro del lado derecho de (138) truncando $f_0(0)$ a $C'_p L$. En efecto se usan su cola exponencial, Hölder y la cota cruda $\|Y\|_q\le C_q(1+t)$ de 022 §1. El mismo cálculo sirve para el paso de $K_R$ por el tiempo $t$, donde cambia la respuesta en $F$.

En $(0,t)$ sólo responde una lectura con coeficiente no nulo, $F$. Por (128) el cambio de $K_F$ es cero, ya que las dos curvas dan el mismo integrando a igual nivel de la altura $F$. Para $K_R$ la única área relevante en (129) es la de $F,R$. Para que contribuya, desde la pareja de vecinas debe haber acceso en duración a lo sumo $t+H$ a los dos destinos separados por $D$. Una de las distancias es al menos $(D-1)/2$. La integral de la suma de (129) en esa zona cuesta $O_p(1)$, con constante dependiente de $p$. En detalle, se usa Cauchy entre el indicador de los accesos y el mayorante $C_p(|Y|+C m_i)^{p-2}m_i^2$ de segunda norma $\le C_p(1+t)^{p-2}$. Dentro de $[-2D,3D]$ se paga $C D e^{-bD}$ en la suma de las raíces de las probabilidades, y fuera de ese intervalo basta sumar la cola exponencial en la distancia a cero. Esto vale para cada instante con las alturas originales en el peso. En $(t,t+s)$ sólo responde $R$ y su coeficiente es cero, de modo que $K_R$ es constante por (128).

Al final $K_F(t-)$ da exactamente el primer término de (138) por integración en la única columna con respuesta hacia $F$, y $K_R((t+s)-)$ da el segundo término. Todos los límites usados siguen de los conos y los momentos de 022 §1. Esto prueba (138) uniformemente en el tiempo de referencia $s$.


## 2. Promedio temporal sin tasa de mezcla

Al promediar el segundo término de (138) en $0<s\le H$ obtenemos por compensación
$$
 \frac1H\int_0^H\mathbb E[f_D(t+s)\phi(Y)]\,ds
        =\mathbb E\left[\frac{h_D(t+H)-h_D(t)}H\phi(Y)\right].
$$
Se puede multiplicar por la variable observada a tiempo $t$ por los momentos finitos. Para $V=(h_D(t+H)-h_D(t))/H-j$, (136) y estacionariedad dan
$$
       \|V\|_1\le C H^{-1/4}\sqrt{\log(2+H)},\quad
       \|V\|_2\le C,\quad
       \|V\|_{3/2}\le C H^{-1/12}\log^{1/6}(2+H).
$$
La segunda cota es la cruda y la tercera sigue por interpolación. Por tanto $|\mathbb E[V\phi(Y)]|\le C_p$ usando la cota cruda de $\|Y\|_{3(p-1)}$ y la elección de $H$. No se ha supuesto que $V$ sea independiente de $Y$. Se deduce de (138) que
$$
 \left|\mathbb E\int_0^{f_0(t)}\phi(Y+w)\,dw
                       -j\mathbb E\phi(Y)\right|
      \le C_p L^3(\mathbb E|Y|^{p-2}+L^{p-2}).
 \tag{139}
$$

## 3. Inducción

La fórmula de variación de saltos para $Y=J_0(t)-jt$ da para casi todo $t$
$$
       \frac1p\frac d{dt}\mathbb E Y^p
         =\mathbb E\int_0^{f_0(t)}\phi(Y+w)\,dw
                                    -j\mathbb E\phi(Y).
$$
La fórmula integrada y la continuidad absoluta local se justifican por compensación y los momentos locales de 022 §1. Se elige la versión predecible en las integrales y en cada tiempo determinista ambas versiones coinciden casi seguramente. Se empieza con $\mathbb E Y^0=1$. Si el momento de orden $p-2$ es a lo sumo $C_p(1+t)^{(p-2)/2}L^{3(p-2)/2}$, integrar la cota (139) desde cero da
$$
                     \mathbb E Y^p\le C_p(1+t)^{p/2}L^{3p/2}.
$$
Esto termina la inducción y da (137) por monotonía de las normas.

