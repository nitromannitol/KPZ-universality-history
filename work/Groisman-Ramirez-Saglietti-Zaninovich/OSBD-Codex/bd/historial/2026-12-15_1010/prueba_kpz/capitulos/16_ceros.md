# 16 · Proyecciones de los ceros

## 1. Por qué debe haber premios positivos

La proposición 25 da un déficit medio de orden $B$ para toda semilla en la ventana característica. Podría suceder todavía que a esa escala el premio máximo corregido fuese siempre no positivo en el límite. En ese caso la separación de dos familias mediría la frecuencia con que se alcanza el techo cero. Probaremos que las posiciones que lo alcanzan son tan escasas que dos losas independientes no podrían enlazarse sin pérdida. Una sucesión de muchas losas daría entonces una pérdida de orden lineal.

Usaremos $q,c,h,B,L,m_T$ del capítulo 15. El centro en todas las filas es la tangente de precio $q$. Consideremos el campo en la malla
$$
        \mathcal H_T\left(\frac iL,\frac{j-m_T}L\right)
             =\frac{H_{0,T}^+(i,j)+q(j-i)-Tv(q)}B
$$
e interpolémoslo bilinealmente. En cada compacto de las dos coordenadas hay acceso simultáneo salvo fallo exponencial en $T$.

**Lema 26.** A lo largo de $T\to\infty$ y $q$ variable en el compacto, los campos son ajustados en convergencia uniforme local. Para todo límite $\mathcal H$,
$$
     \mathbb P\{\mathcal H(x,y)\le0\ \text{para todo }x,y\}<1 .
 \tag{16.1}
$$

En efecto por (15.1) los valores tienen acotadas las normas de cada orden fijo sobre compactos y los incrementos en la malla cuestan $C_p(|x-x'|^{1/2}+|y-y'|^{1/2})$ en norma $p$. Para distancias mayores que uno basta la cota puntual. La interpolación conserva la estimación, usando linealidad en los segmentos de una celda y partición en cada coordenada. En las mallas diádicas de nivel $k$ de una caja fija el máximo de diferencias vecinas cuesta entonces $C_p2^{(2/p-1/2)k}$. La suma con pesos $2^{\gamma k}$, $\gamma<1/2-2/p$, domina salvo constante el módulo Hölder de orden $\gamma$ por aproximación sucesiva de cada punto. Resultan el ajuste y el control de todas las normas fijas de los supremos en compactos. Por (15.4) el campo de pares en los mismos relojes da el mismo límite conjunto, con diferencia que tiende a cero en probabilidad uniforme local.

## 2. Propiedades de un límite

La ley de $\mathcal H$ es invariante por traslaciones comunes y por $(x,y)\mapsto(-y,-x)$. Para la primera propiedad se aproximan las traslaciones con enteros en la malla. Para la segunda se pasa al núcleo de pares, se transpone por inversión temporal y se vuelve al clásico por (15.4) en la ventana de velocidad $-c$. Reflejar la regla clásica y trasladar da $(m_T-j,m_T-i)$ a partir de $(j,i)$. El término $q(j-i)$ queda intacto. Se argumenta en cualquier lista finita de puntos de malla y se usa el ajuste. No se supone simetría espacial de la regla de pares.

Las evaluaciones del campo están asociadas por monotonía en las marcas y §1.2, pasando primero al límite con funciones continuas crecientes acotadas. En particular se pueden multiplicar como cota inferior las probabilidades de imponer varios techos en compactos. Basta aproximar un techo no estricto en un conjunto finito por funciones continuas decrecientes, agotar un denso numerable y tratar un techo estricto en el supremo por unión creciente de techos menores.

Denotemos $I_a=[a,a+1]$ para $a$ entero. Por (15.5), ampliando un par de sitios antes de pasar al límite, y por (15.6) con convergencia de primeras medias,
$$
 \begin{aligned}
      \left\|\left(\sup_{I_a\times I_b}\mathcal H+|b-a|\right)^+\right\|_p
                       &\le C_p,\\
                  \mathbb E\mathcal H(x,y)&<0\qquad(x,y\text{ fijos}).
 \end{aligned}
 \tag{16.2}
$$
En la primera línea se usa acceso en cada caja fija para retirar el piso. Las constantes son uniformes en $a,b$. El margen de la segunda línea puede depender del punto.

Supongamos desde ahora que $\mathcal H\le0$ casi seguramente en todo el plano. Definamos el conjunto aleatorio
$$
                   \mathcal Z=\{x:\exists y\in\mathbb R,\
                                         \mathcal H(x,y)=0\}.
$$
Por la primera línea de (16.2) y sumabilidad, en cada intervalo compacto de $x$ el campo tiende uniformemente a $-\infty$ cuando $|y|\to\infty$, casi seguramente. Por tanto $\mathcal Z$ es cerrado. Para cada intervalo compacto $I$ de longitud positiva el suceso de impacto es
$$
      A_I=\{\mathcal Z\cap I\ne\varnothing\}=\{S_I=0\},\qquad
          S_I=\sup_{x\in I,\,y\in\mathbb R}\mathcal H(x,y).
$$

## 3. Dos intervalos separados

Si $I=[a,b]$ está estrictamente a la izquierda de $J$, probaremos
$$
                         \mathbb P(A_I\cap A_J)
                              \le\mathbb P(A_I)\mathbb P(A_J).
 \tag{16.3}
$$
Tomemos $\epsilon>0$ menor que la separación y $M=\lfloor\epsilon L\rfloor$. En la regla de pares damos a los sitios $i$ con $i/L\in[a,b+\epsilon]$ las ofertas $\lfloor-qi\rfloor$ y a los de $J$ en esa malla las mismas ofertas. En el ensayo $l=0,\dots,M$ trasladamos los primeros sitios a $i-l$ con premio $\lfloor-qi\rfloor+ql$. El segundo grupo permanece fijo. El precio terminal es $qj-Tv(q)$ para todos. Sean $F_l,G$ los máximos y $U_{l,z}=\max(F_l,G+z)$.

Si $l/L\to s\in[0,\epsilon]$ a lo largo de la subsucesión de convergencia del campo,
$$
           (F_l/B,G/B)\ \Longrightarrow\ (S_{[a-s,b+\epsilon-s]},S_J).
 \tag{16.4}
$$
En efecto las correcciones afines son las del campo salvo un error de redondeo $\le1/B$. Para $y$ acotado basta la convergencia uniforme local en ley y la densidad de la malla en los intervalos, usando el acceso. Fuera de ese compacto las colas de (15.5) se suman en las celdas terminales manteniendo las de partida acotadas. Para cualquier $D$ fijo la probabilidad de superar $-D$ allí se hace arbitrariamente pequeña. La lectura de una sola pareja en la ventana es acotada en probabilidad por (15.1) y el acceso. Lo mismo en el límite por (16.2). Esto justifica la eliminación del recorte en $y$.

Además $\mathbb E|F_l|\le C B$ uniformemente. Para la parte positiva se usa (15.5) sumando las colas de orden mayor que dos. Para la negativa se ensaya una pareja fija de la ventana y en su fallo de acceso se emplea la espera desde la partida, con pérdida $O(T)$ en un suceso de probabilidad exponencialmente pequeña.

Para $0<\delta<1$ escribamos $J_\delta=[-3\delta B,3\delta B]$. Telescopando,
$$
   \frac1M\sum_{l=0}^{M-1}\int_{J_\delta}
      \mathbb E(U_{l+1,z}-U_{l,z})\,dz
                 \le\frac{6\delta B}{M}\mathbb E|F_M-F_0|
                 \le C\delta/\epsilon ,
$$
pues $L=B^2$. Elijamos un índice determinista que minimice el sumando integrado. Para él, llamando $\mathcal C_l$ al suceso de destino óptimo común,
$$
 \lim_{\delta\downarrow0}\limsup_{T\to\infty}
         \mathbb P\{\mathcal C_l,\ |F_l|,|G|\le\delta B\}=0
 \tag{16.5}
$$
a $\epsilon$ fijo. En efecto, en el suceso de la probabilidad, todo el intervalo $1/8<F_l-G-z<1/4$ cae en $J_\delta$ para $T$ grande. Si la probabilidad fuese al menos $\eta>0$, (13.4) con $\zeta=\eta/8$ y $\lambda=0$ daría un piso fijo positivo al sumando, imposible para $\delta$ pequeño.

Sin destino óptimo común, las dos ganadoras no pueden encontrarse en el mismo sitio a la misma fecha. Desde un encuentro se podría usar para ambas un mismo sufijo, por tener idéntico precio terminal. Tampoco pueden usar una marca común en saltos opuestos porque las dos permanencias e intercambio mejorarían la suma. Omitiendo las permanencias derechas de premio cero, quedan certificados disjuntos de los sucesos crecientes $F_l>-\delta B$ y $G>-\delta B$ siempre que ocurran ambos.

Para cada $\delta$ extraemos si hace falta una subsucesión con $l/L\to s$. Por (16.4) y la inclusión $I\subset[a-s,b+\epsilon-s]$, la probabilidad de $A_I\cap A_J$ es a lo sumo el límite inferior de la de ambos excesos, usando el abierto. Las probabilidades de exceder $\delta B$ tienden a cero. Por §2.5 queda el producto de las probabilidades marginales más el error de (16.5). Para las marginales usamos los cerrados y la inclusión en $I^\epsilon=[a-\epsilon,b+\epsilon]$. Así
$$
 \mathbb P(A_I\cap A_J)
        \le\mathbb P(S_{I^\epsilon}\ge-\delta)
                   \mathbb P(S_J\ge-\delta)+o_{\delta\downarrow0}(1).
$$
Primero hacemos $\delta\downarrow0$ y luego $\epsilon\downarrow0$ usando el cierre de $\mathcal Z$. Esto prueba (16.3).

## 4. Dos losas

Sea $p(r)$ la probabilidad de ausencia de impacto en un intervalo cerrado de largo $r$, independiente de la ubicación por traslación. Tenemos $p(1)>0$. En efecto, por (16.2), en cada punto de $[0,1]\times[-R,R]$ hay probabilidad positiva de valor estrictamente negativo. Por continuidad también la hay para el supremo en algún entorno compacto del punto. Un subcubrimiento finito y la asociación de los sucesos decrecientes dan probabilidad positiva para el supremo en todo ese rectángulo. Para $R$ grande el supremo en $[0,1]\times\{|y|\ge R\}$ es menor que $-1$ con probabilidad positiva por (16.2). Se puede combinar esta condición con la anterior por la misma asociación, agotando la región exterior.

La desigualdad (16.3) vale también para los complementos. Usando dos intervalos de largos $b,r$ separados por un hueco $r$,
$$
       p(b+2r)\le p(b)p(r),\qquad
       p(1)\le p(r)^{\lfloor 1/(2r)\rfloor}.
$$
La segunda se obtiene iterando desde $b=r$ mientras la longitud total no supere uno. Así $1-p(r)\le C r$ para $0<r\le1$. La misma cota rige para la proyección terminal de los ceros por la simetría de §2.

Sean $\mathcal H_1,\mathcal H_2$ dos copias independientes. Sus proyecciones terminal de la primera e inicial de la segunda no se tocan casi seguramente. En todo intervalo fijo la probabilidad de contacto es $\le C r^{-1}r^2$ por unión sobre intervalos de largo $r$. Por compacidad y el techo supuesto,
$$
       V_{ijk}=\max_{x\in I_i,\,y\in I_j,\,z\in I_k}
                   \{\mathcal H_1(x,y)+\mathcal H_2(y,z)\}<0
                       \qquad\text{casi seguramente}.
 \tag{16.6}
$$

## 5. La pérdida no puede acumularse

Para $\lambda\ge1$ se tiene
$$
       \mathbb E\exp\left(\lambda\sup_{I_i\times I_j}\mathcal H\right)
                      \le C(1+|j-i|)^{-3}
$$
separando al nivel $-|j-i|/2$ y usando (16.2) y el techo cero. El producto de estas mayorantes para dos losas consecutivas es sumable en $j,k$ con $i$ fijo. Por traslación, (16.6) y convergencia dominada,
$$
              a(\lambda)=\sup_i\sum_{j,k\in\mathbb Z}
                          \mathbb E e^{\lambda V_{ijk}}\longrightarrow0
                        \qquad(\lambda\to\infty).
$$
Para $2m$ copias independientes, cada itinerario desde $x_0=0$ determina una lista de celdas, iniciada en $I_0$. Acotando el premio de cada par de pasos por el máximo en (16.6), por Markov exponencial e independencia de los pares,
$$
     \mathbb P\left\{\exists x_1,\ldots,x_{2m}:
        \sum_{j=1}^{2m}\mathcal H_j(x_{j-1},x_j)\ge-b\right\}
                                  \le e^{\lambda b}a(\lambda)^m .
 \tag{16.7}
$$
Se suman las listas empezando por las dos últimas celdas.

Sin embargo, con $\Theta=1/(2+\alpha)<1/2$ y $b=C m^\Theta$ para $C$ fijo grande, el lado izquierdo es $\ge1/2$ para cada $m$. Fijemos $m$ antes de pasar al límite. Tomemos $2m$ losas sucesivas en la regla clásica con duración $T$ y origen de las coordenadas transversales en $j m_T$ en la fecha $jT$. Por (15.1), el acceso y (14.7), con probabilidad $\ge3/4$ hay una conexión de cero al entero más próximo a $2m cT$ de premio corregido $\ge-bB$ en la losa completa.

Apliquemos (8.9) desde la recta en la duración completa a paso $h_{2mT}(q)$ por separado en los $2m-1$ cortes interiores. Una conexión desde cero es admisible y su término inicial compensado se anula. Por la penalización de la posición, (14.7), Markov y unión, salvo fallo $\le1/4$, toda conexión con ese premio mínimo está en radio $C_m L$ de los centros en esos cortes. Se absorbió el cambio de $O(m)$ sitios por redondeo. La constante puede depender de $m$.

Al cortar la ruta y sumar las correcciones por aditividad, con probabilidad $\ge1/2$ queda un itinerario en un compacto fijo para ese $m$ con suma de lecturas normalizadas $\ge-b$. Los campos de las losas convergen conjuntamente a las copias independientes. La existencia del itinerario en el compacto con esa desigualdad es cerrada para la convergencia uniforme allí, por continuidad del máximo como función de la lista de campos. Queda la cota inferior anunciada. Elegir primero $\lambda$ con $a(\lambda)<1$ y después $m$ grande contradice (16.7), probando el lema.

