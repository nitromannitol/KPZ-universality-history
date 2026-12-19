# 154 · Acoplamiento hasta la fecha inicial con un registro de la recta

15 de diciembre de 2026, v1. Modelo y unidades de [152] y [119]. Se refuerza (890) de [121] con la convergencia casi segura del error uniforme hasta el origen temporal en el mismo acoplamiento de campos y rutas. No se exige que el conjunto de controles aleatorios de (655) permanezca acotado a lo largo de una realización de experimentos independientes. Se agrega un registro que tiene una ley límite conjunta determinada por el propio campo. Ver sección 49 del artículo en prueba_kpz/.

Con precio $r=r_S$ en un compacto interior, $c=v'(r)$, unidades $D_S=\sigma(r) S^{1/3}, L_S^*=\ell(r)S^{2/3}$ de (874), sea $A_S$ el campo crudo de (832) con redondeo al más cercano. Para $m\ge2$ entero agregar al registro (1104)
$$
 F_S(y,t)=\max_{x\in\mathbb R} A_S(x,0;y,t),\qquad
 J^-_{S,m}=\sup_{\substack{|y|<m\\0<t<m}}
       \frac{[-F_S(y,t)]_+}{(t+1/S)^{\theta/2}} . \tag{1108}
$$
El máximo es la salida de la recta en coordenadas corregidas. Es finito y alcanzado por espera y el cono de la punta final. Se registra el límite con el campo continuo y $1/S=0$. El techo (1104) da, en toda caja de destinos y tiempos acotados con $t>0$,
$$
 A_S(x,0;y,t)\le C_m J_{S,m+1}\Delta^{\theta/2}
            -k_{m+1}\Delta^{-\theta}|x-y|,\qquad \Delta=t+1/S.
$$
El piso por una conexión desde origen libre de (655) da $F_S(y,t)\ge -C_m V\Delta^{3\theta/4}$, con $V$ de todas las normas uniformes. La medibilidad se obtiene por aproximación de fechas desde la derecha y conservación de la fila terminal, como en [152], pues el máximo a terminal fijo con origen libre usa un único cono finito ampliado.

Acoplado primero el campo y (1104), en todo compacto de $t>0$ la maximización sólo necesita en la cola de la sucesión una caja fija de la muestra, por el techo y el piso eventual desde el sitio inicial cero. Lo mismo en el límite. La convergencia local del máximo sigue de la uniforme del campo. Por tanto los supremos de (1108) truncados en $t\ge\eta$ convergen conjuntamente. Para $0<t<\eta$ el aporte es $\le C_m V(\eta+1/S)^{\theta/4}$ en cada orden de momento. Para el límite se usa Fatou en el primer acoplamiento, agotando desde duraciones positivas. Mandando $\eta\downarrow0$ se obtiene la convergencia conjunta de registros y todas las normas fijas uniformes. Se realiza ahora el sorteo de [152] con los registros ampliados. Se incluyen el perfil inicial $e_S$ y su supremo ponderado de [119] §1. Para el equilibrio, se muestrea la entrada anclada independiente de todo el campo. La convergencia de dichos registros viene de (779), (776), (607) y suma sobre anillos diádicos. Para la recta $e_S=0$. La entrada límite es $e=\beta$ o $0$.

Para cada compacto de destinos, $0<t\le m$, la salida con cualquiera de estas entradas es
$$
 X_S(y,t)=\max_{x\in (L_S^*)^{-1}\mathbb Z}\{e_S(x)+A_S(x,0;y,t)\}.
$$
Para $t=0$ usar la lectura de $e_S$ en el punto redondeado. Las ofertas superiores tienen el descuento lineal del techo y la suma $G_S(1+|x|)^{3/4}$ de la entrada, con $G_S$ acotado en la realización y en toda norma fija. Un maximizador de $F_S$ con origen en la malla da el piso. En efecto su distancia al destino es $\le C_m(J_{S,m+1}+J^-_{S,m+1})\Delta^{3\theta/2}$ por (1108) y el techo. Estas dos cotas dan momentos uniformes de todos los órdenes para el supremo de $|X_S|$ en toda la caja. Además todo origen de una oferta a déficit $\le1$ en unidades corregidas está a distancia $\le C(\omega)\Delta^\theta$ del destino, por absorción del término de orden $3/4$ en la penalización lineal. Las mismas cotas valen en el límite.

En toda sucesión $t_S\downarrow0,\ y_S\to y$, los dos orígenes elegidos, del máximo libre y del máximo con entrada, se acercan a $y$. El valor converge a $e(y)$ por el piso y el techo, la convergencia local uniforme de $e_S$ y la continuidad de $e$. La comparación continua da también el límite al bajar $t$ a cero. En compactos de duración positiva rige (878) por las mismas cotas. Por tanto, en el nuevo acoplamiento,
$$
    \sup_{|y|\le m,\ 0\le t\le m}|X_S(y,t)-X(y,t)|
                 \longrightarrow0
       \quad\text{casi seguramente y en todo }L^p,\quad p<\infty. \tag{1109}
$$
El argumento en normas usa órdenes mayores para la integrabilidad uniforme. No se afirma continuidad de la semilla en duración cero. Esta variante se deduce de controles de campo y de (655) para una conexión, sin una tasa de convergencia de los perfiles.
