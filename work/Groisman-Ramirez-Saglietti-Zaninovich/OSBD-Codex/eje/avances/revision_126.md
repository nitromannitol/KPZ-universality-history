# Revisión independiente de [126] · Cargos centrados y suma de los pesos

**13 de diciembre de 2026. Dictamen favorable.** Revisé [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md), prefijo SHA256 dcc64de5b6b6. Tomé como entradas [124, (3), (6) y §3](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) y [125, (4)–(6)](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) con las definiciones de sus §§1–2, versiones 1ad62b6c014b y 6071775aa29c. Rehice las implicaciones hasta (3) y la verificación de §4. No encontré una brecha que invalide la ganancia $\sqrt N$ bajo esos insumos. Dos puntos son indispensables para conservarla. La probabilidad de una falla de nodo **con efecto** usa una testigo de déficit $20b$ en la raíz original. El truncamiento para aplicar $\mathcal D$ se hace en la suma de los pesos, después de centrar y sin intersectar el test con un evento que lea la cara derecha.

La conclusión controla el módulo de la esperanza de la diferencia mixta con las exigencias previas especificadas. $\mathcal D$ queda como entrada cuantitativa. La ley de [119, §1](119_anticoncentracion_con_testigo_de_un_solo_lado.md) es la de una caja determinista de $M$ filas independientes de Poisson de tasa uno en $[0,T]$, $T=M\lambda$, $\lambda/\ell$ en compacto positivo, $\ell^\gamma\le M\le\ell^P$. Los parámetros, conjuntos, frontera y malla son deterministas. Los márgenes de $f-m$ por la izquierda y de $f+m$ por la derecha son proporcionales a $M$. Uso ambas versiones laterales de cada corte y la misma versión al empalmar sus dos caras. La uniformidad en estos datos no autoriza elegir los grupos o la frontera observando los relojes.

## 1. Las identidades de centrado

Escribo $U=C+F$, $L_{ij}=L_{A_i\cup B_j}$ y $R_t=\{z:U(z)\ge L-t\}$. En el acierto de (2), sobre $R_{20B}$ se tiene
$$
 C-g_i=C_{A_i}+a_i,\qquad F-h_j=F_{B_j}+e_j .
$$
Todas las exigencias en esas identidades son viables allí. En un máximo libre el costo de las dos caras es $\le2B$, porque $a_i,e_j\le B-b$. Un máximo de las visitas reales se alcanza en $R_{2B}$. Por otra parte, para **todo** $u$ acotado por $b$ en módulo,
$$
 M_j(u)=\sup_z\{U(z)+u(z)-h_j(z)\}\ge L-2b .
$$
Fuera de $R_{4b}$ los candidatos son menores que $L-2b$ y fuera de $R_{20b}$ quedan por debajo de $L-18b$. Para $u=-g_i$ los máximos son de perfiles por tramos y se alcanzan incluyendo los lados. Comparando en $R_{20B}$ resultan
$$
 M_j(-g_i)=L_{ij}+a_i+e_j,\qquad M_j(0)=L_{B_j}+e_j .
$$
Así
$$
 \begin{aligned}
 2[\Phi(C-g_0)-\Phi(C-g_1)]
   &=L_{00}+L_{11}-L_{01}-L_{10},\\
 2\Phi(C)&=D_{B_1}-D_{B_0}-(e_1-e_0).
 \end{aligned}
$$
El primer signo es el de [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md). La cancelación de $a_i$ ocurre dentro de cada diferencia y la de $e_j$ al restar las dos diferencias. La igualdad con las variables de la raíz definidas por convenio se lee en el acierto de (2) **y viabilidad completa**, como se indica después de (4). La excepción cuesta menos que cualquier potencia, ya que la sucesión de primeras marcas para visitar todas las filas tarda una suma de $M$ exponenciales de tasa uno y $T/M=\lambda\asymp\ell$. El total de marcas tiene media $M^2\lambda$ y momentos de orden polinómico, suficientes para todos los costos finitos o puestos a cero. El módulo de $\Phi$ es $\le b$ en todo ambiente por $|h_1-h_0|\le2b$.

## 2. Detección y recuperación después de $f+m$

Supóngase $M_0(u)+M_1(u')>M_1(u)+M_0(u')$ para dos perturbaciones de módulo $\le b$. Tomo en el lado mayor los cortes $z_0,z_1$ y, para cada uno, un prefijo **libre** de valor $C(z_j)$ y un sufijo que realiza $F_{B_j}(z_j)$. Los cortes están en $R_{4b}$. La perturbación sólo asigna el pago $u(z_0)$ o $u'(z_1)$ en la salida de la cara izquierda. Si las dos cadenas recogen una marca común en las filas $f+1,\ldots,f+m$, se intercambian las colas desde ella. Los dos requisitos $B_j$ quedan íntegros después de esa banda, cada perturbación permanece en su propio corte y la suma de los cargos constantes sigue siendo $e_0+e_1$. En ambos cortes vale la identidad para **los dos** costos $h_j$ por (2). Las cadenas cambiadas darían en el lado menor una suma al menos igual a la del mayor, contradicción. El signo opuesto intercambia los dos papeles. Para supremos basta aproximar cada uno con error menor que $1$, que $b$ y que un cuarto de la diferencia estricta. La integralidad de $L-U(z)$ y $4b$ mantiene $z\in R_{4b}$. Para los funcionales de [125] bastan directamente los máximos por tramos.

La disjunción obtenida concierne a las marcas del ambiente original. En particular el déficit de cada cadena de esta construcción, computado sin pagos artificiales, es
$$
 L-C(z_j)-F_{B_j}(z_j)
 \le 4b+e_j+b\le4b+B\le5B .
$$
Esto aún permite un déficit de orden $B$. En el corte $t_j$ de esa cadena tras $f+m$ filas, el libre formado por las dos caras de la nueva frontera vale al menos el peso de la cadena. Así el corte cumple el umbral $L-20B$ requerido en la hipótesis posterior a (2), aun si la cadena es subóptima en el prefijo. La porción restante ya satisface todas las visitas de $B_j$. Es viable y su valor es a lo sumo $F_{f+m,B_j}(t_j)$. Manteniendo el mismo lado de $t_j$ y optimizando libremente desde él se gana al menos
$$
 F_{f+m}(t_j)-F_{f+m,B_j}(t_j)\ge e_j-b .
$$
Por tanto el nuevo déficit es $\le6b$ incluso si $e_j<b$. No se toca ninguna de las $m$ filas de la disjunción. Esto justifica $\mathcal E$ con el presupuesto $20b$ y por [119, (2)] da $\Pr(\mathcal E)\le K b/s_m$. La cota inferior en la segunda frontera interviene precisamente aquí. Las dos restricciones de (1) dan $20b/s_m\le20\ell^{-2\eta}$. No se requiere que las trayectorias artificiales $C^v$ sean realizaciones legales de los relojes para aplicar esta detección a $u=C^v-C$.

## 3. Malla, fallos e intersección de (5)

Por (1),
$$
 d\ge\ell^\eta,\qquad d^2\le w_m\ell^{-2\eta},\qquad
 B\le s_m\ell^{-2\eta}.
$$
Los cortes de $R_{20B}$ están a distancia $\le K_0 w_M$ de $f\lambda$ por [08, (2)](08_geometria_minima.md) en el prefijo de altura $f\asymp M$, aplicándolo a una cadena que realiza el valor libre de cada corte. El corredor se fija antes de muestrear la caja. Cabe la ampliación en la malla porque $K_0 w_M=o(M\lambda)$, y las celdas que tocan el corredor tienen ambos nodos interiores. Se puede tomar $N\le K w_M/d^2$. Para los dos perfiles de alturas $\asymp M$ se cumple [07, (MC3)](07_tres_brazos.md) en todo el corredor ampliado, invirtiendo ambas coordenadas del sufijo. El alcance temporal necesario es $2d^2=o(w_M)$ y la velocidad es la misma $\beta_\lambda=1+\lambda^{-1/2}$, con signo opuesto al leer $F$ de izquierda a derecha. Se obtiene
$$
 n_j=2\beta_\lambda d^2+O(Kd),\qquad
 |a_j^{\rm malla}-n_j/2|+\|C-C_j^0\|_\infty\le Kd .
$$
Aquí $a_j^{\rm malla}$ es el conteo de [125], distinto del cargo determinista $a_i$. Luego vale [125, (1)] con $Q$ suficientemente grande, pues $Kd=o(d^2)$ y $\beta_\lambda\to1$. Se puede exigir además $Q\ge\log^2(2+\ell)$.

Compruebo la elegibilidad del desplazamiento para cada grupo $i$ por separado. Con $k=f-m$ y $D_i(z)=C(z)-C_{A_i}(z)$ en la cara izquierda, también si $D_i(z)=+\infty$,
$$
 [D_i(z)-a_i]_b=[\min(B,D_i(z))-a_i]_b .
$$
Esto usa $a_i\le B-b$. Los enteros $g_i(x_j)$ son por tanto funciones de los datos admitidos en [125, §1], ya que $A_i\subseteq[1,k]$. Se imponen desplazamientos nulos en los nodos exteriores. El funcional $\Phi$ sólo añade los datos independientes de las filas posteriores a $f$. Los perfiles de visita se definen en tiempos físicos y con ambos lados. Las listas finitas de marcas dan versiones medibles de esos perfiles, de los supremos y de los tests de cuerda. Ningún desplazamiento lee los tiempos auxiliares de la demostración de [124].

En el acierto de [125, (1)], si falla $\mathcal B_j$ se tiene $\inf_{I_j}(C_j^0-B_f)\le4H$ con $H=1000Qd$. Aquí $B_f$ es la segunda longitud del sistema duplicado, no el presupuesto $B$. Tomar una aproximación al ínfimo con error $\le H$ da un punto $y$ con $G_f(y)\le6H$. Si además $z\in I_j\cap R_{20b}$, entonces $|z-y|\le2d^2$ y la cancelación de las dos pendientes en (MC3) da $C(y)+F(y)\ge L-20b-Kd\ge L-K'd$.

En el sistema duplicado de [124, §3] hasta $y$, Greene produce dos cadenas disjuntas de suma $C(y)+B_f(y)$, de modo que cada una pesa al menos $C(y)-G_f(y)$. Al fijar el cruce de cada una hacia las últimas $m$ filas, la cantidad recogida en las copias hasta ese cruce es a lo sumo $C_k$ allí, ya que el par de cada aumento está en orden decreciente. Se reemplazan **por separado** esos tramos por prefijos reales. Pueden compartir marcas en los prefijos. En las filas $k+1,\ldots,f$ se conserva la disjunción y después de $y$ se les puede poner el mismo sufijo libre. Ambas tienen déficit en la raíz $\le K''d$. Así, salvo los fallos de regularidad, $\mathcal Z$ implica la disjunción a esa tolerancia en las $m$ filas de la izquierda. Por [119, (2)] con test seguro resulta $\Pr(\mathcal Z)\le K d/s_m$, pues $K''d/s_m\le\ell^{-\eta/2}$ eventualmente.

Para la segunda cota de (5) uso $\mathcal Z$ **en su definición original**. Es exactamente la existencia de una cadena de déficit $\le20b$ cuyo corte tras $f$ filas pertenece a algún $I_j$ con $\mathcal B_j$ falso. La equivalencia usa sólo optimizar a cada lado de un corte. La propiedad de la testigo es
$$
  \exists j\quad z_f\in I_j,\qquad \mathcal B_j^c .
$$
Lee los relojes de las primeras $f$ filas hasta $T$ y el corte de la testigo. El valor $L$ sólo interviene en el umbral de déficit permitido por [119]. Las condiciones simultáneas empleadas para acotar $\Pr(\mathcal Z)$ ya se retiraron. Por [119, (2)] en la banda derecha,
$$
 \Pr(\mathcal Z\cap\mathcal E)
   \le K (b/s_m)\Pr(\mathcal Z)+O_A(\ell^{-A}).
$$
Se pueden usar los cortes de la parte central de la banda para que estén estrictamente después de $f$. Este paso no supone independencia de ambas disjunciones. Si sólo se retuviera la implicación hacia la disjunción izquierda con tolerancia $K''d$, se perdería la justificación del factor $b/s_m$ mediante este test.

## 4. Recuento y paso al peso del prefijo

Fijo $i$ y uso la notación de [125] para $\Psi_j$, $W_j$ y $S_u=\sum_{j\le u}W_j$ con los desplazamientos de ese grupo. En la regularidad, cada cuenta original en un intervalo elemental es al menos $d^2/2-Qd>2b$ para $\ell$ grande. Todas las operaciones de las listas quedan entonces dentro del rango de cantidades no negativas. El cambio de altura en un intervalo se mantiene entre sus desplazamientos extremos con el signo correspondiente, de donde $\|C^v-C\|_\infty\le b$ en cada realización auxiliar.

Si no ocurre $\mathcal Z$, un intervalo elemental con un corte relevante tiene sus dos nodos interiores buenos. En todo el intervalo $G_f>3H>B$. Por [124, (6)] a tope $B$ el costo truncado es constante, incluidos ambos lados de toda marca. Los dos desplazamientos son iguales, así que no hay adición ni sustracción de puntos dentro del intervalo y la traslación acumulada da exactamente $C-g_i$. Los máximos que importan están entre los relevantes. También se tiene la igualdad de los funcionales si falta $\mathcal E$, por §2. Por ende en la regularidad
$$
 |\Psi_N-\Phi(C-g_i)|\le2b\,\mathbf1_{\mathcal Z\cap\mathcal E}.
$$

Para dos pasos consecutivos los vectores sólo difieren en la coordenada $j$. Sus modificaciones se pueden acoplar idénticas fuera de $I_j$, pues las dos cuentas afectadas son las de los intervalos contiguos y el cambio acumulado al salir de ellos es el mismo. Esta comparación se hace en la ley auxiliar **dada** la realización original, sin alterar los demás desplazamientos del vector. Para $R_j^*=\mathbf1_{\{I_j\cap R_{20b}\ne\varnothing\}}$ se deduce
$$
 |\Psi_j-\Psi_{j-1}|\le2b\,R_j^*\,\mathbf1_{\mathcal E}.
$$
Si el nodo es irrelevante, las dos trayectorias coinciden sobre todos los cortes que pueden maximizar. Si falta $\mathcal E$, sirve la detección de §2. Las dos conclusiones valen antes de promediar en los auxiliares.

Sea $N_*=\sum_j R_j^*$. Se prolonga la partición determinista a todo $[0,T]$ con paso $d^2$. Cada celda con un corte relevante responde por a lo sumo cuatro índices, incluso si se asigna cada punta a una sola celda y se mantienen los $I_j$ cerrados. Por [119, (3)] aplicado con tolerancia $20b$, $1\le d^2\le w_M$ y $20b/d\le\ell^{-\eta/2}$, se tiene $\mathbb E N_*^p\le C_p$ para cada $p$ fijo. Luego $N_*\le\ell^{\epsilon'}$ salvo excepción arbitraria eligiendo $p$ grande. El recuento usa el **único perfil original** $C+F$. No se suman máximos de listas diferentes al recorrer los $N$ pasos.

En el acierto de [125, (1)] se tiene $\psi(a_j^{\rm malla})=1$ en todos los nodos. La diferencia antes de tomar las dos esperanzas de (6) se acota en módulo por
$$
 2b(1+N_*)\mathbf1_{\mathcal Z\cap\mathcal E}.
$$
El primer término paga el extremo final del telescopado y el segundo las diferencias omitidas en los nodos malos. Truncar $N_*$ y aplicar (5) da $C\ell^{\epsilon'}K b^2d/s_m^2$ tras integrar, más errores arbitrarios. Se conserva la probabilidad entera de la intersección.

### La potencia del número de nodos

Aplico [125, (4)] en la ley completa sin condiciones de regularidad a la suma de (6). El error total es de potencia arbitraria ya que $N$ es polinómico. Para el resultado vale la identidad exacta
$$
 \sum_{j=1}^N W_j\Psi_{j-1}-S_N\Psi_0
   =\sum_{l=1}^{N-1}(S_N-S_l)(\Psi_l-\Psi_{l-1}) .
$$
Importa que el factor de la variación en $l$ sea la suma de pesos **posteriores**, con los signos. Su módulo es $\le2\max_u|S_u|$. En el acierto que incluye [125, (6)] y la cota de $N_*$, el módulo de la derecha es a lo sumo
$$
 4b\,N_*\,\mathbf1_{\mathcal E}\max_u|S_u|
   \le 4\ell^{2\epsilon'} b\sqrt N\,(b/d)\,\mathbf1_{\mathcal E}.
$$
Así, usando $\Pr(\mathcal E)\le K b/s_m$ y $\sqrt N\le K s_M/d$, el precio en primera media es
$$
 \le C\ell^{2\epsilon'} K\,
             \frac{b^2}{s_m}\frac{b s_M}{d^2}
       +O_A(\ell^{-A}).
$$
No se ha cobrado el fallo de un nodo por cada paso de la malla ni se ha aplicado una desigualdad de segundo momento que cambiaría $\Pr(\mathcal E)$ por su raíz. Aunque la cota de $S_u$ sea sólo de alta probabilidad, su complemento se paga usando $\max |S_u|\le K N b/d$ de [125, (4)].

Para el término inicial, $|\mathbb E S_N|$ es menor que cualquier potencia por suma de [125, (4)]. Como $\Psi_0=\Phi(C)$, la segunda igualdad de §1 da
$$
 \mathbb E[S_N\Psi_0]
   =\tfrac12\mathbb E[S_N(Z-\mathbb E Z)]+O_A(\ell^{-A}).
$$
En efecto las partes constantes multiplican $\mathbb E S_N$, y donde falla (4) se acota por los topes, $B$, el total de marcas y la cota polinómica determinista de $S_N$. Para $U_*=\ell^{\epsilon'}\sqrt N\,b/d$, el test $Y=[S_N]_{U_*}/U_*$ es de módulo $\le1$ y se lee en la sigma álgebra de las primeras $f$ filas, por la definición del peso de [125]. La diferencia con $S_N/U_*$ está soportada en el fallo de la cota de [125, (6)] y se paga de nuevo por momentos. Esto justifica
$$
 |\mathbb E[S_N\Psi_0]|
   \le \tfrac12 U_*\,\mathcal D+O_A(\ell^{-A}).
$$
El truncamiento del peso podría modificar su media. Ya se había restado el centro antes de truncar y no se necesita centrar otra vez el peso. Tampoco se introduce en $Y$ ningún indicador de la posición del máximo o del acierto de (2).

Restando el cálculo de $\Phi(C)-\Phi(C-g_0)$ del de $\Phi(C)-\Phi(C-g_1)$ y multiplicando por dos se obtiene (3) con $\epsilon'<\epsilon/4$. Los grados de excepción se pueden fijar primero suficientemente grandes en función del grado polinómico y de la precisión que se usará para absorberlos. En efecto $b^2d/s_m^2\ge\ell^{-1-2P/3}$, incluso cuando $\mathcal D=0$. Los costos descartados están dominados por el producto de una potencia fija de $\ell$ y uno más el total de marcas, usando $N\le K\ell^{1+2P/3}$, $b\le B\le d\le s_m$ y la cota individual de los pesos. Basta después exigir esos grados en (2) y en los otros aciertos, fijar el corredor, $Q$ y $H$, tomar momentos suficientemente altos en los dos recuentos y finalmente aumentar $\ell$. No hay una hipótesis de uniformidad de los momentos cuando crece el orden del momento con $\ell$.

## 5. Intervalos de visitas y centros de §4

El $v_2(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}$ de [114, §1](114_segundo_termino_de_la_forma_y_centrados.md) es el $v$ de [02, §1](02_induccion_cajas.md) y [06, (3)](06_puntaje_y_campo.md), positivo para $\ell$ grande, de tamaño $O(1/\ell)$ y con derivada $O(\ell^{-2})$ en los compactos ampliados. En las fronteras $f$ y $f+m$, para cada corte con libre $\ge L-20B$, la duración de cada cara difiere del producto de su altura por $\lambda$ en $O(K w_M)$ por [08, (2)], pues $20B\le s_M$ eventualmente. Las tres caras usadas son de altura comparable con $M$. La pendiente efectiva $\theta$ de cada una satisface $|\theta-\lambda|/\ell\le K M^{-1/3}$.

La conclusión local de [10, (1)](10_cortes_canonicos.md) se aplica con exponente $5/6$ en (D), aunque la madre pueda superar la altura permitida en el §2 de esa nota. Verifiqué directamente esta aplicación para un intervalo de tamaño $h\le\min(M,H_0)$, $H_0\le\ell^{3/2}$.

* Si el intervalo es vacío, su costo es cero. Para $1\le h\le\ell$ basta contenerlo en un tramo de longitud $\max(h,\lceil\Lambda^{12}\rceil)$, recortando a toda la cara si hace falta. La canónica de esa cara fija los dos cortes de un tramo de pendiente comparable por [08, (2)]. En la altura polilogarítmica se usa el error relativo explícito $O(\sqrt\Lambda\,h_{\rm tramo}^{-1/3})$. Imponer las visitas en ese tramo cuesta $O_\alpha(\ell^\alpha)$ por [06, (3)], para toda pérdida fija $\alpha>0$, y da el signo alto por sustitución. Para el bajo basta la no negatividad del costo y $h v_2(\theta)=O(1)$.
* Si $\ell<h\le H_0$, la misma sustitución en los cortes libres del intervalo da el signo alto con cambio relativo de pendiente $\le K h^{-1/3}$. Para el signo bajo basta tratar un óptimo de las visitas con déficit $b_0<h v_2(\theta)\le C h/\ell$. Entonces $b_0/s_h\le C h^{2/3}\ell^{-3/2}\le C\ell^{-1/2}$. [08, (2)] da también $K h^{-1/3}$ para el cambio relativo en sus cortes. El costo total de las visitas del intervalo entre esos cortes es a lo sumo $b_0$, al poder reoptimizar libremente dentro manteniendo el exterior. Así [06, (3)] en el tramo da el otro signo. En ambos casos se emplean cotas simultáneas anteriores a la selección de los cortes, incluso si un extremo de las filas coincide con un borde de la cara o el tiempo de corte es una marca.

En ambos usos $q_h\ell^{-5/6}\le\ell^{-1/3}$ y el precio de la pendiente, incluido el paso desde $\theta$ a $\lambda$, es $\le K q_h(h^{-1/3}+M^{-1/3})\le 2K\sqrt{q_h}$ para $h\ge1$, pues $M\ge h$ y $h\le\ell^3$. Se obtiene el error $C_\alpha\ell^\alpha(1+\sqrt{q_{H_0}})$ respecto de $h v_2(\lambda)$. Eligiendo $\alpha<\xi$ con margen se absorben las constantes, los logaritmos y el redondeo de a lo sumo $1/2$ en $b=\lceil\ell^\xi(1+\sqrt{q_{H_0}})\rceil$. Los centros enteros son no negativos y a lo sumo $\lceil C(1+q_{H_0})\rceil=B-b$ tomando $C$ suficientemente grande. Esto da (2) y en particular la cota inferior en $f+m$. Se conserva la condición explícita de §4 de que las elecciones satisfagan (1). No se deduce de la sola restricción de tamaño $H_0\le\ell^{3/2}$ que cualquier $m,d,\xi$ sean admisibles.
