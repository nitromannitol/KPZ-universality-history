# Revisión independiente de [247] · Sufijos, perfiles y tres parametrizaciones

**14 de diciembre de 2026. Dictamen favorable.** Revisé [247](247_sufijos_y_perfiles_sin_restriccion_polinomica.md), SHA-256 a72640ff5a95afba. No encontré una objeción sustantiva a (1), (2) ni a la implicación de §5. Los costos son simultáneos para las elecciones hechas dentro de la ventana fijada. El resultado elimina la restricción de grado en la transferencia. Para concluir el objetivo B queda por obtener el límite central en alguna de las tres parametrizaciones.

## 1. Equilibrio auxiliar y dependencia externa

Cotejé en sólo lectura el [tomo III de densidad fija](../../avances/objetivo_2/manuscrito_forma.md), versión 1c082de9ff1a19bb, preámbulo, caps. 57 §1, 76 y 88, y el [dictamen de control](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), versión ccadfc8c44ba228a, convenciones, apartados 56–60 y 86–91 y dictamen final. La evaluación es favorable en el interior. Tomo las dos cotas de III.88 como insumos auditados allí. El [estado de la línea superior](../../ESTADO_ACTUAL.md), f562ed3aa2a6653d, registra una auditoría integral posterior en curso. El dictamen favorable citado aquí es el de la edición. La implicación desde (3) en una sola pendiente y $v(r_0)>1$ se verifica por separado a continuación.

El rango interior $(-\infty,r_*)$ contiene una pendiente negativa finita $r_0$ que puede fijarse una vez para todas las cajas. III.57 da $v(r_0)>1$. Se usan la entrada ordinaria independiente de los relojes posteriores, la evolución de esquina con cobro en la fila de llegada y la estacionariedad de los gradientes. Con $\eta_i=V_{i-1}-V_i$, la suma $V_{p-n}(u)-V_p(u)$ es un traslado de $S_n$ y tiene media $nr_0<0$. La corriente es $V_p(t)-V_p(0)$. Así (BernsteinLibre) y (CorrienteLibre) dan exactamente (3), en las dos direcciones de cola y en los rangos allí usados. El convenio temporal del tomo III y el de [59, §1] coinciden casi seguramente en las puntas deterministas de cada ensayo. Las puntas elegidas se tratan después mediante las listas de marcas.

III.88 se presenta antes de (CU), apoyado en los controles de puentes y excesos de esa línea. III.76 menciona [167] y [168] para comparar estrategias y desarrolla su propio argumento de bandas. No hay que usar [247] para obtener los insumos citados, ni hacer variar la pendiente auxiliar con $m/t$. Sólo se necesita una constante para un compacto interior fijo. Ninguna identificación de escala del paisaje a densidad fija entra en esta transferencia.

## 2. Por qué el óptimo estacionario atraviesa la banda

Pongo $q=-j$, $p=-i$ en los relojes invertidos, de modo que $p-q=m-1$. Al retroceder una fila en la primera marca disponible se obtiene el máximo desplazamiento alcanzable, de ley Poisson de media $t$. El número de orígenes candidatos es ese desplazamiento más uno. El máximo de la evolución desde la recta está alcanzado casi seguramente.

Con $\varepsilon=(v(r_0)-1)/5$, el fallo de la cota inferior $(1+4\varepsilon)t$ de corriente cuesta $Ce^{-d't}$. Para $q\le k<p$ el desvío necesario para tener $V_k(0)-V_p(0)>\varepsilon t$ es al menos $\varepsilon t$, y $p-k\le t$. La unión sobre $m$ filas se absorbe reduciendo $d'$. Para $k=p$ la diferencia es cero.

Es esencial ampliar el libre antes de estimar su cola. Para $t\ge1/\delta$ ponemos $n=\lceil2\delta t\rceil$, de modo que $m\le n\le3\delta t<t$. El libre en esas $n$ filas domina al de la banda por inclusión. Se toma $2\sqrt{3\delta}<\varepsilon$. En [113, (1)], $X_1=L_n+n-1$ y por tanto la cola para $L_n$ se lee a partir de $t+2\sqrt{tn}+1$. Para $t$ grande cabe $y=(\varepsilon/2)\sqrt t\,n^{1/6}$ bajo el umbral $(1+2\varepsilon)t$. Tanto $y^{3/2}$ como $yn^{1/3}$ son de orden $t$. Así el fallo es exponencial en $t$, incluso si $m=1$. Los $t$ acotados se absorben en el prefactor. El total posible de un origen en $[q,p]$ excede la altura inicial en $p$ a lo sumo en $(1+3\varepsilon)t$, estrictamente menos que el máximo. Se excluyen también los empates.

## 3. Cruce, orientación y recortes

La doble inversión de tiempo y filas preserva las cadenas con visita a cada fila. En esos nuevos relojes se inicia la evolución estacionaria en el sentido ordinario. La prueba no requiere que invertir una trayectoria de OSBD conserve su regla de avance.

Si $P$ parte en $k<q$ y termina en $p$, cada fila $q,\ldots,p$ tiene una marca cobrada por $P$, pues cada avance cobra en la llegada. Para $0\le h<m$ el competidor $Q$ visita $q,\ldots,p-h$. El extremo inicial del intervalo asignado a $P$ en $q$ se puede tomar estrictamente positivo. En el caso $k=q-1$ sin cobros en $k$, se escoge entre cero y el primer cobro en $q$. El extremo final de $P$ en $p-h$ es $\le t$, con igualdad permitida cuando $h=0$.

En la primera fila en que el corte de salida de $P$ no supera el de $Q$, el corte de entrada de $P$ es posterior al de $Q$. Esto da inclusión de intervalos. Los cortes internos se toman fuera de las marcas. Por optimalidad de $Q$ se puede insertar cualquier marca que faltara dentro de su intervalo, así que se comparte efectivamente un cobro. Intercambiar después de él conserva las dos copias de ese cobro en la suma. El prefijo de $P$ mantiene su altura de entrada y admite el sufijo de $Q$ por [59, §2]. El otro empalme visita toda la banda. Se obtiene
$$
 V_p(t)+K[i+h,j](I)\le V_{p-h}(t)+K[i,j](I).
$$
La existencia de $P$ asegura el acceso completo y por restricción también el de los subintervalos de filas.

La diferencia a la derecha tiene media $hr_0$. Para $h\ge1$, poniendo $y=x+|r_0|h/2$, se tiene $\min(y^2/h,y)\ge c(h+x)$. La unión cuesta $Ce^{-d''x}$, sin un factor $m$ adicional. La prueba es en ley aumentada. El fallo expresado sólo mediante las visitas implica fallo de la construcción aumentada, por lo que su probabilidad marginal admite la misma cota.

Para quitar las $m$ filas, el tiempo de visita mínima se domina por la suma de $m$ exponenciales unitarias. Con $m<t/4$ su probabilidad de exceder $t/2$ es $\le 2^m e^{-t/4}$. La segunda mitad en la última fila da al menos $t/4$ marcas salvo costo exponencial. Resulta $K[i,j]\ge am$ con el $a$ propuesto. Invertir la ley de las visitas da el recorte por el extremo opuesto. Aplicarlo sobre la banda restante tras el primer recorte cuesta dos veces el error aditivo, incluidas las bandas que se vacían.

Como control adicional del signo, recorrí en memoria todas las palabras de hasta ocho marcas en $m+2$ filas para $1\le m\le4$. Comparé la evolución desde semilla dos filas antes de la banda y las visitas obligatorias en ella. Los 100628 cotejos con acceso y $1\le h<m$ respetaron la desigualdad de cruce. El argumento de la marca común es el que la prueba sin límite de tamaño.

## 4. Simultaneidad, extremos reales y perfiles

Para $t_*,A$ fijos, con $\Delta=t_*^{-A-6}$ se usan $O(t_*/\Delta)$ celdas y $O(t_*)$ filas. La suma de las esperanzas de pares de marcas por celda es $O(t_*^3\Delta)=O(t_*^{-A-3})$. En el acierto, cada extremo se desplaza al borde de su celda que conserva la inclusión o exclusión de la única marca posible. Los dos extremos de un intervalo admisible están en celdas distintas. Se conserva toda la lista de marcas de las filas consultadas y la duración queda al menos en $t/2$. Hay $O(t_*^{2A+16})$ pares de filas y de tiempos. Basta tomar $d'C_A/2$ y $d''C'_A$ mayores que $3A+16$ en las cotas previas, ampliando después la constante común. La unión de los fallos de malla se hace en ley ordinaria, sin condicionar en la separación de las marcas.

Para las palabras de $n$ cobros dentro de la ventana de filas, la búsqueda sucesiva más temprana realiza la palabra siempre que sea posible. Las esperas son exponenciales independientes, también en una fila repetida. El costo tras unir las palabras es $\le C t_* e^{3D}2^{-n}$. Para $n=\lceil C_A(\log t_*+D)\rceil$ bastan $C_A\log 2>3$ y $C_A\log 2>3A+15$ para la unión sobre tiempos de malla. Extender al intervalo exterior más próximo agrega $\le2\Delta$ incluso para una pieza de duración cero que contenga una marca.

Los cobros de una cadena de OSBD en $I'$ son un segmento consecutivo de la lista, por lo que sus filas visitadas constituyen una banda sin huecos. Su precio está bajo (1), y la entrada inicial es no positiva. Las dos piezas exteriores cuestan $O_A(\log t_*+t-t')$ en total, incluidas las posibles marcas de extremos. Desde semilla se realiza la visita completa de $I'$ dentro de $J$. Esto prueba (2) simultáneamente para todos los perfiles, incluida la elección con los relojes.

## 5. Campos y altura puntual

En un compacto de $s<t$ se tiene $m\asymp K$, duración $\asymp T$ y $m/T=O(1/\ell)$. El intervalo interior abierto y el exterior cerrado de puntas nominales desplazadas hacia dentro y fuera respectivamente por $D_K$ difieren en longitud en $4D_K$. Sirven también para $D_K=0$ y para las visitas, por monotonía y su inclusión entre las cadenas desde semilla. Como $s_K=T^{1/3}\ell^{1/6}$, el costo logarítmico dividido por $s_K$ tiende a cero sin relación de grados. El fallo es $O_A(T^{-A})$ para el compacto fijado.

Para una banda efectiva $[i,j]$ y tiempos nominales $u,v$ usé $C=b_\ell(v-u)+c_\ell(j-i)$. Con el mismo apoyo determinista en las tres cartas se obtiene lo siguiente.

* En [58, (1)] los índices que se necesitan son $i-1,j$. Las medias unidades de [247, §5] los realizan por piso incluso para índices negativos. El centro es $C+c_\ell$.
* En [59, (1)] con las puntas de representación, los índices son $i,j$ y el centro es $C$. Si se parte de una consulta arbitraria de [59] su centro difiere de $C$ en $c_\ell(K(t-s)-(j-i))$, de módulo $\le |c_\ell|$. Esto vale con $\tau$ en el desplazamiento físico y el centro. La coordenada espacial cambia en $o(1)$ por $\tau/w_K\to1$ en compactos y el cambio de divisor multiplica por $s_K/\sigma\to1$.
* En [209, (1)] con $W=2K^{2/3}$ la punta $((i-Ku/T)/W,u/T)$ da exactamente $i$. Se tiene $v(r)=b_\ell$, $r=-c_\ell$ y el centro de los índices efectivos es $C$. Si $i=Ks+Wx+e_i$ con $|e_i|=o(W)$, en la parametrización de [59] la coordenada es $-x-e_i/W$ y el tiempo cambia en $O(K^{-1/3})$. El mismo cálculo vale para la otra punta. Con errores de columna de ese tamaño sería incorrecto ignorarlos en el centro.

En [208, (3)–(4)] se tiene $c_\ell=O(\sqrt\ell)$, de modo que los costos de centro anteriores en unidades $s_K$ son $O(K^{-1/3})$. Además los dos apoyos de $G$ en $(k-1)/T,k/T$ son de orden $O(\sqrt\ell)$ y encierran la secante. Así $|T G((k-1)/T)-kg(\ell)|=O(\sqrt\ell)$ también sin grado fijo.

Las nuevas puntas caben juntas en un compacto ampliado de $U$. La hipótesis es convergencia acoplada del campo crudo uniforme allí en probabilidad. Esto autoriza consultar puntas elegidas con los relojes, y la continuidad del único paisaje controla el desplazamiento restante. La reflexión de ambas coordenadas espaciales es la de [209, §1], cotejada en [su revisión](revision_209.md). El argumento no usa [209, (2)] fuera de su rango. La reducción a semilla y plano y la interpolación sobre vértices simultáneamente finitos son las de [58, §5] y [59, §6]. Así se conserva el campo conjunto y la topología uniforme sobre compactos. El resultado no transfiere por sí solo una tasa en dominios crecientes ni la penalización de orden $\sqrt\ell$ por fila de [61, (2)].
