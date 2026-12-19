# Cambios sucesivos en una malla de nodos

**13 de diciembre de 2026.** La pérdida al sustituir todas las lecturas por la inicial en [152] aún tiene el tamaño de una primera variación. Mostramos cómo repetir la sustitución. Se mantienen aparte las parejas vecinas, que se estiman con el precio de un solo nodo. Para cada orden fijo usamos un número finito de particiones auxiliares y se conserva la escala de las dos caras de [152].

## 1. Resultado

Tomamos exactamente los datos, topes y márgenes de [152, §1], escribiendo $Q_H=\min(1,H/\ell)$ y
$$
              T_H=b s_H/d^2,\qquad
              L_H=\frac{b^2}{s_m}Q_H^2 .
$$
Si $T_H\le1$, para cualquier entero fijo $n\ge1$ y todo $\epsilon>0$,
$$
 \boxed{\begin{split}
  |\mathbb E\delta(A,J)|\le C_{\epsilon,n}\ell^\epsilon\bigg[
       &T_H q_H\big(H^{-2/3}+1/s_H\big)\\
       &+L_H\big((d/s_m)^4+b/d+T_H^n\big)
         +q_H Q_H H^{-1/3} b/s_H \bigg].
 \end{split}}                                                       \tag{1}
$$
Se usa [155, (1)] para la primera línea. La estimación de la duración en la segunda línea también ha cambiado. Se cobra $1/s_H$ por el posible cambio de cola en lugar de $1/s_m$. La ley es la original en la raíz determinista. Todas las estimaciones a continuación admiten errores $O_A(\ell^{-A})$ con $A$ tan grande como se precise. Los topes de momentos y de sucesos auxiliares se fijan antes de evaluar las esperanzas.

## 2. Sumas de productos sin vecinos

Usamos $W_j,\psi(a_j),\mathcal B_j$ de [125] para los desplazamientos de $A$ en [126, §§2–3]. Sea $N$ el número de nodos interiores, y
$$
 S_r(I)=\sum_{\substack{j_1<\cdots<j_r\ {\rm en}\ I\\
                          j_{i+1}-j_i\ge2}} W_{j_1}\cdots W_{j_r},
 \qquad S_0(I)=1
$$
para un intervalo $I$ de índices, admitiendo el vacío. Escribimos $S_r(k:)=S_r([k,N])$ y $S_r=S_r(1:)$. Para la lectura $\Phi$ de [126, §2] y los desplazamientos $g=g_1$ de allí sean $\Psi_j$ las medias auxiliares de [125, §2] con el cambio de los primeros $j$ nodos. Usamos
$$
       \Delta_j=\Psi_{j-1}-\Psi_j,\qquad
       \beta_j=\mathbf1_{\mathcal B_j}\psi(a_j).
$$

Damos los detalles de la selección necesaria al estimar estas sumas **en esperanza**. Fijado $1\le r\le n$, escogemos $r+1$ particiones como en [152, §2], con orígenes separados módulo $w_H$ por $w_H/(r+1)$. Un nodo es admisible en una partición si su intervalo cerrado $I_j$ no toca ningún punto de división. Cada nodo es inadmisible en a lo sumo una partición porque $2d^2<w_H/(r+1)$. Asignamos cada conjunto de $r$ índices a la primera partición en la que todos son admisibles. Por inclusión y exclusión, la suma sobre los asignados a una partición $a$ se expresa así. Por cada subconjunto $V$ de particiones anteriores usamos signo $(-1)^{|V|}$ y la restricción a que todos los índices sean admisibles en $a$ y en cada partición de $V$. Son restricciones deterministas por índice.

En cada sumando de esta inclusión y exclusión se considera luego la lista seleccionada de [152, §2] en la partición $a$. La condición es la de esa nota sobre el valor del perfil reducido en el punto izquierdo, aplicada a toda la celda. Llamamos $e_i^a$ a su indicador para un índice admisible. Al ser admisibles todos los índices usados, todos los indicadores son constantes en cada una de las fibras de [125, §3] de esos índices. Las propiedades 1 y 2 de [152, §2] se mantienen. Sólo exigían que $I_i$ estuviera en la celda y que se controlara la oscilación del perfil en la celda por [07, (MC3)]. El corredor ampliado se usa para las $r+1$ particiones, tomando la unión finita de las excepciones.

Denotemos por $\widetilde S_r(I)$ cada suma resultante con las restricciones deterministas e insertando $\prod e_{j_i}^a$ en los productos. Para todo $\alpha>0$, simultáneamente en $I$ y en las listas utilizadas, salvo fallo arbitrario,
$$
                   |\widetilde S_r(I)|\le C_{\alpha,n}\ell^\alpha T_H^r .
                                                                    \tag{2}
$$
Probamos la cota con exponente $\alpha$ arbitrario, usando exponentes auxiliares menores. Para cualquier segmento de índices de longitud $\le 2+w_H/d^2$, con cualquiera de las restricciones deterministas, [125, (5)] da una cota sobre la suma simple de $W$ de $C\ell^{\alpha'} T_H$ por Markov y unión polinómica. El mismo argumento de momentos por paridades se aplica a cualquier subconjunto determinista. Por la cota de cantidad de celdas seleccionadas, la suma de pesos sobre cualquier intervalo recortado por la lista tiene módulo $\le C\ell^{2\alpha'}T_H$. Asimismo la suma de sus cuadrados es $\le C K\ell^{\alpha'} T_H^2$ por el tope individual $\le K b/d$ y la cantidad de índices.

Para justificar (2) con estas dos cotas, pongamos $z_i$ igual al peso con las restricciones y ceros fuera de la lista considerada. Si en todos los intervalos las sumas simples tienen módulo $\le D_0$ y $\sum_i z_i^2\le D_0^2$, las sumas separadas de orden $u$ tienen módulo $\le C_u D_0^u$. En efecto multiplicamos la suma simple por la de orden $u-1$. Los términos permitidos dan $u$ veces la de orden $u$. Para los términos prohibidos, el índice adicional $i$ está a distancia $\le1$ de al menos uno de los otros. Fijamos el menor de esos vecinos, $j$, permitiendo $j=i$. A su izquierda sólo se permiten índices $\le\min(j-2,i-2)$ y a su derecha índices $\ge j+2$. Por cada reparto de los $u-2$ índices restantes hay un producto de dos sumas de orden inferior en intervalos, de módulo $\le C_u' D_0^{u-2}$ por inducción. Como $\sum_{|i-j|\le1}|z_i z_j|\le 3D_0^2$, queda la inducción. Aplicándola con $2n\alpha'<\alpha$ suficientemente pequeño se obtiene (2). No hemos usado una ley condicional de los pesos dada la lista.

## 3. Cuándo se pueden insertar los selectores

Para un conjunto de índices separados por al menos dos, uno de ellos $i$, podemos multiplicar los dos integrandos de [125, (4)] por el producto de los $W$ de los otros índices y por cualquier combinación de los indicadores anteriores en la partición común $a$. También podemos multiplicar por $\beta_k$ o $1-\beta_k$ para un $k$ a distancia $\ge2$ de $i$. En efecto todos estos factores son fijos en el tubo bueno de $i$, como en [125, §3], y fuera de ese tubo tanto $\beta_i$ como $W_i$ se anulan. Las cotas polinómicas se absorben en los errores. La fórmula usada es, con $\mathcal P$ para esos factores,
$$
 \mathbb E[\mathcal P W_i \Psi(v)]=
 \mathbb E[\mathcal P\beta_i
               \{\Psi(v)-\Psi(v+g(x_i)\mathbf e_i)\}]
                         +O_A(\ell^{-A}),                          \tag{3}
$$
si $v$ usa sólo los desplazamientos de un segmento inicial que termina antes de $i$, incluso el vacío. Aquí $\mathbf e_i$ es el vector coordenado y $\Psi(v)$ la media para esa lista. Se ponen cero los demás cambios en [125]. Vale también para la lectura acotada de duración de [134, §2] y para constantes. Los $W$ multiplicadores siempre se calculan con sus propios desplazamientos originales.

En particular en las expectativas de los siguientes productos, la suma $S_r$ indicada puede sustituirse por la combinación finita de sumas $\widetilde S_r$ de §2, con error arbitrario:
$$
 \begin{array}{ll}
   S_r\Psi_0,\quad S_r,\quad S_r\Theta(C), &\\
   S_r(k+2:)\Delta_k,\quad
   S_r(k+2:)(1-\beta_k)\Delta_k,&\\
   S_r(k+3:) W_{k+1}\Delta_k.&
 \end{array}                                                       \tag{4}
$$
Aquí $\Theta$ es la duración centrada y truncada de [134, §2]. En la última línea la restricción y selección sólo se hace en los índices de $S_r(k+3:)$. La lista vacía no requiere ninguna selección. En cada sumando de la inclusión y exclusión, expandimos la diferencia por inserción sucesiva de los indicadores. Cada término de error contiene un factor $1-e_i^a$. Aplicamos (3) en ese $i$ a cada una de las lecturas. En los términos con $\Delta_k$ las dos listas de base terminan en $k-1$ y $k$, y los multiplicadores indicados son invariantes en la fibra. Fuera de la regularidad los errores son de potencia arbitraria. En la regularidad, $1-e_i^a\ne0$ implica que no hay corte relevante en $I_i$. Los cambios con y sin el nodo $i$ se acoplan idénticamente fuera de $I_i$ y todos los máximos usados siguen en cortes relevantes, incluyendo el último óptimo para $\Theta$. En consecuencia la diferencia del lado derecho de (3) es cero en ese caso. Esto prueba (4). La unión y la suma sólo recorren una cantidad polinómica de términos, con $n$ fijo.

Además, en cada combinación seleccionada el promedio de cada suma de orden positivo es de tamaño arbitrariamente pequeño en potencias, por (3) con la constante uno. En (4) se pueden pues centrar las lecturas por cualquier constante polinómica. Obsérvese que la partición común se necesita para pasar al complemento de cada selector, aunque se evalúen en la lista partes de una misma celda.

## 4. Expansión finita

Definimos, para $r\ge0$,
$$
                R_r=\mathbb E\sum_{k=1}^N S_r(k+2:)\Delta_k .
$$
Por [126, §§2–3] la mitad de $\mathbb E\delta(A,J)$ coincide con $R_0$ a un costo $\le C_\alpha\ell^\alpha L_H(d/s_m)^4$. Se usa el cotejo final con el desplazamiento exacto de los perfiles, con [130, §6] para $H>\ell$ y [136, §3] para $H\le\ell$. Esos mismos argumentos permiten descartar los pasos con $1-\beta_k$ distinto de cero.

En detalle, por [119, (3)] a ancho $d^2$ hay a lo sumo $\ell^{\alpha'}$ pasos no nulos en la regularidad y cada uno cuesta a lo sumo $2b$. Su existencia exige $\mathcal E$ de [126, §2] y, para $H\le\ell$, también $Z_0(20b)$ y $Z_R$ de [136, §3]. Si además $1-\beta_k\ne0$ y $\Delta_k\ne0$ se tiene un nodo malo con corte relevante, y se exige en la segunda situación $Z_1(20b)$ en lugar de $Z_0(20b)$. Por [119, (2)], [130, §6] y [136, (4)], la probabilidad conjunta es a lo sumo $C_{\alpha'}\ell^{\alpha'}(b/s_m)Q_H^2$ con factor adicional $(d/s_m)^4$ si se exige nodo malo en el paso no nulo. En (4) de aquí, después de insertar los selectores usamos los módulos, (2) simultáneamente en los cortes, y eligiendo $\alpha'$ pequeño obtenemos
$$
 \begin{split}
   |R_r|&\le C_{\alpha,n}\ell^\alpha T_H^r L_H,\\
   \left|R_r-\mathbb E\sum_k S_r(k+2:)\beta_k\Delta_k\right|
       &\le C_{\alpha,n}\ell^\alpha T_H^r L_H(d/s_m)^4 .
 \end{split}                                                       \tag{5}
$$
Aquí y abajo las afirmaciones se usan sólo hasta orden $n$ y $\alpha>0$ es arbitrario.

Para $0\le r<n$ la esperanza de la segunda línea se calcula con los pesos originales, por (3) en $k$. Salvo error arbitrario, da
$$
 \begin{split}
 \mathbb E\sum_k S_r(k+2:) W_k\Psi_{k-1}
       &=\mathbb E[S_{r+1}\Psi_0]-R_{r+1}\\
       &\quad-\mathbb E\sum_{l<N} S_r(l+3:) W_{l+1}\Delta_l .
 \end{split}                                                       \tag{6}
$$
En efecto $\Psi_{k-1}=\Psi_0-\sum_{l<k}\Delta_l$ y se separa $k=l+1$ del resto. El último término tiene módulo a lo sumo $C_{\alpha,n}\ell^\alpha T_H^r L_H b/d$ por la última línea de (4), el mismo argumento que (5) y $|W_{l+1}|\le K b/d$. No se ha invocado (3) en un índice vecino de un peso incluido en $\mathcal P$. Iterando hasta $R_n$ se han pagado todos los términos con $L_H$ de (1), pues $T_H\le1$. Queda acotar $\mathbb E[S_r\Psi_0]$ para $1\le r\le n$.

## 5. Duración hasta el primer encuentro

Para $1\le r\le n$,
$$
     |\mathbb E[S_r\Theta(C)]|
                  \le C_{\alpha,n}\ell^\alpha T_H^{r-1}
                         Q_H w_H b/s_H .                           \tag{7}
$$
Recordemos que $\Theta$ usa el último corte de máximo en $f$ y la canónica del sufijo, mide la duración en $J$ menos $\lambda |J|$ y la trunca a módulo $K_0 w_H$. Se usa el mismo $K_0$ suficientemente grande que en [134, §2].

Primero se hace la sustitución de (4). En cada producto se aplica (3) con $v=0$ al menor índice $i$, para la lectura de duración en lugar de $\Phi$. El indicador de $i$, la admisibilidad y la partición $a$ son los de ese sumando de inclusión y exclusión. Los multiplicadores restantes, sumados con $i$ fijo, tienen módulo $\le C\ell^{\alpha'}T_H^{r-1}$ por la prueba de (2) en el intervalo $[i+2,N]$ y con los mismos filtros. El cambio de lectura depende sólo del nodo $i$. Vamos a sumar sus módulos.

En la regularidad un cambio no nulo requiere un corte relevante en $I_i$ y un desplazamiento no nulo. Si $H\le\ell$, requiere en particular $Z_0(20b)$, de probabilidad $\le C_{\alpha'}\ell^{\alpha'}q_H$ por [136, (5)]. Los sufijos original y modificado, completados por los prefijos libres reales, dan dos cadenas de déficit $\le2b$. Si tienen una marca común hasta la última fila anterior a $J$, la duración no cambia, por la herencia de las colas de [134, §2]. En particular deben ser disjuntos en las primeras $m$ filas posteriores a $f$.

Sea $p=\max J-f\in[H/4,C_0H]$. Supongamos que la primera marca común dentro de las $p$ filas posteriores a $f$ se da en la fila $f+t$ de $J$, con $h<t\le2h$, $h$ en la lista $m,2m,4m,\ldots$ hasta $p$. El cambio de duración es $\le K w_h$. Para verlo, las colas posteriores a esa marca son iguales, con los mismos cruces últimos, de modo que el extremo final de $J$ es el mismo. Las duraciones desde el cruce de $f$ hasta la entrada de $J$ corresponden a $\min J-f-1$ filas, entre $m$ y $2h$. Las duraciones desde $f$ hasta la salida de la fila de la marca son de $t$ filas y terminan en el mismo corte. En ambos casos, para ambas cadenas, [08, (2)] da diferencias respecto de la duración por pendiente $\lambda$ de a lo sumo $K w_h$, pues $b=o(s_m)$. Esto acota la diferencia de los dos tiempos de entrada, aun si la parte de $J$ hasta la marca es muy corta. El tope no aumenta la diferencia.

En este caso se requiere $\mathcal E_I(20b)$ de [119] en las primeras $h$ filas posteriores a $f$. Si no hay marca común en las $p$ filas se cobra $2K_0w_H$ y se usa la misma condición con $h=p$. Para cada $h$ utilizado la probabilidad es $\le C_{\alpha'}\ell^{\alpha'}Q_H b/s_h$, incluyendo $Z_0(20b)$ si hace falta, por [119, (2)] con test seguro o con ese test de prefijo. Estas implicaciones valen para toda modificación auxiliar con cuentas efectivas y son condiciones sobre la ley original. La cantidad de $i$ con corte relevante se acota como en §4. Por tanto al sumar los cambios, la parte geométrica se controla por
$$
               \sum_{h=m,2m,\ldots\le p} w_h/s_h+w_H/s_p
                    \le C w_H/s_H ,
$$
ya que $w_h/s_h=s_h$. Esto prueba (7), tomando las pérdidas auxiliares apropiadas.

## 6. Conclusión

En la regularidad $2\Psi_0=D_J-e_1$ y la duración canónica coincide con $\Theta(C)+\lambda |J|$. Las excepciones sólo aportan errores de potencia arbitraria por los momentos del total de marcas y los tamaños polinómicos. En $\mathbb E[S_r\Psi_0]$ para $1\le r\le n$ aplicamos (4), retiramos los términos constantes y extraemos $\kappa_D p'(\lambda)(V_J-\mathbb E V_J)/2$, con $p(\lambda)=(1+\sqrt\lambda)^{-2}$. El producto de este término se estima por (7) y $C\ell^{-2}w_H=C q_H H^{-1/3}$ hasta constantes. Para el resto se aplica [155, (1)] a las sumas seleccionadas truncadas por (2) y divididas por ese tope. Son legibles hasta $f$ y desde $\max J+1$. Se usan exactamente los márgenes para el test de [152, §4]. Obtenemos
$$
 |\mathbb E[S_r\Psi_0]|\le C_{\alpha,n}\ell^\alpha\left[
     T_H^r q_H(H^{-2/3}+1/s_H)+
     T_H^{r-1} q_H Q_H H^{-1/3} b/s_H\right].
$$
Con $T_H\le1$, (5) y (6), esto termina la prueba de (1). Los cambios sucesivos sólo se han usado en leyes de una caja determinista. En particular la selección de nodos no condiciona la ley en que se aplican los resultados de disjunción.
