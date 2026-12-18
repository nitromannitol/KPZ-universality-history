# Revisión adversarial de [11] · Dos retardos

**13 de diciembre de 2026. Dictamen favorable para (1) y (2)** de [11](11_dos_retardos.md), versión cuyo SHA256 empieza por a45bc440378d. Revisé las dependencias en el rango añadido, la lectura de los tests, los cambios de radio y los errores que dejan de tender a cero al llegar a $M\asymp\ell^3$. No encontré una implicación falsa. La remisión final a [05, (N)] excede el rango escrito en su enunciado. La prueba sí cubre $M\le C\ell^3$ con los ajustes de §4 de este dictamen. Conviene explicitarlos en [11].

La ley es la de una caja **determinista** de $M$ filas de Poisson independientes de tasa uno, duración $M\lambda$, $\lambda/\ell$ en un compacto positivo, $\ell^{1+c}\le M\le C\ell^3$. La estimación (1) admite un conjunto determinista de filas con márgenes $\alpha M$ y (2) un intervalo de esas filas de longitud al menos $M/2$. Se obtiene control bilateral en primera media. Estas afirmaciones no incluyen un supremo tomado después de observar los relojes. Escribo $K$ para factores polilogarítmicos y $p_j=\Pr(O_j)$. Para $M\le\ell^{5/2}$ basta usar $Y=5/2$ en [04] y [05]. En adelante supongo $\ell^{5/2}\le M\le C\ell^3$.

## 1. Alcance del test de [04, (E3)]

Para $m_0=\lceil\ell\rceil$, $m_1=\lceil\ell^{3/2}\rceil$, $q=M/\lambda$, $s_m=\sqrt\lambda\,m^{1/3}$ y $m$ cualquiera de los dos radios,
$$
 m/M=O(\ell^{-1}),\quad
 s_{m_0}\asymp\ell^{5/6},\quad s_{m_1}\asymp\ell,\quad
 s_M\gtrsim\ell^{4/3}.
$$
Los bloques de altura y distancia comparables a $m$ conservan margen de proporción fija en la caja. El gasto de los extremos de los puentes que hay que controlar es
$$
 \Delta=\ell^{-1/4}M^{-5/18},\qquad
 t_*=\ell^{-\rho}\min(s_m,\Delta^{-1}),\qquad
 \sqrt{H_{\max}}=t_* .
$$
Elijo $0<\rho<\min(1/20,\eta/4)$ para la pérdida final $\ell^\eta$ en (3). Se tiene $\Delta^{-1}\ge\ell^{17/18}$ en este rango. La lista entre $\ell^\rho$ y $t_*$ en raíces de tiempo tiene longitud acotada según $\rho$ con cociente de raíces $\le\ell^{2\rho}$. Las ventanas cumplen
$$
 \ell^{2\rho}\le H\le \ell^{-2\rho}s_m^2,\qquad
 \sqrt H/s_M\le C'\ell^{-1/3-\rho}.
$$
Los presupuestos $K\sqrt H$, incluso los de la ventana siguiente, son $\ll s_m/\Lambda$ con margen de potencia. Aquí $\Lambda$ es el logaritmo de la ventana polinómica de [08].

**Lectura y selección.** En la notación de [04, §3] uso $r$ para la fila objetivo, $n=r-1$ y $l=n-m$. La inversión de los perfiles es espacial y no usa $m=O(\ell)$. El término terminal $K_i(t)=A_{i-1}(t)-R_i(t)$ se conoce a partir de los datos exteriores. El ínfimo hacia atrás recupera $K_i(z)$, pues antes del próximo aumento se alcanza el nivel corriente en $A_i-R_i$, o se usa el terminal. La recursión conserva los tiempos de las letras. Fijar la palabra de expulsiones deja a la primera línea el piso de la segunda longitud RSK. La densidad constante de tiempos con sus letras y la inversión biyectiva justifican la desintegración en ambas caras. La caída privada está distinguida en $C$ y las dos supervivencias incorporan la condición de última caída y omisión. Conocidos los totales de $P,Q$ y el estado $I(H)$ se conoce también $J(H)$ para continuar hacia el exterior. El número de marcas del reloj intermedio sigue libre. Las dos mitades son condicionalmente independientes y los datos de un radio mayor se recuperan desde los del menor.

En la inversión expandida para $A_l$, la variación uniforme de $A_l$ está acotada por la de $A_n$, y la de $G_l$ por el doble, con independencia del número $m$ de filas intermedias. Si la interpolación exterior de $A_n$ tiene error $\le B_H$ y se cumple [04, (F)], se tiene $G_l>2B_H$ en la ventana. Todos sus puntos quedan excluidos de los ínfimos que determinan $A_l$. Se congelan los relojes de las primeras $l$ filas para **todo** el tiempo. La identidad del par de filas de [04, §3] permite calcular también el último cruce entre $l$ y $l+1$. Una igualdad $A_l(z)+L_{R_{l+1:n}}(z,u)=A_n(u)$ requiere $G_l(u)=0$, por lo que tampoco se consulta la ventana para localizarlo. En $O_r$ el prefijo hasta allí es el de la canónica izquierda. Este argumento congela el test en las realizaciones regulares de la fibra. La extensión por su media condicional en esas realizaciones, o cero si son nulas, evita condicionar la ley del puente a la regularidad. Véase también [revisión de 03 y 04, §5](revision_03_04.md).

En caso de fallo de (F), la duplicación de $A_l$ con cada par en orden decreciente permite a cada cadena tomar a lo sumo una de las copias en ese instante. La primera longitud es $A_n$, la segunda es el libre de $A_l$ seguido de las expulsiones, igual a $A_n-G_l$. Por Greene, al sustituir las porciones duplicadas por prefijos reales, las dos cadenas conservan disjunción en marcas en las $m$ filas finales de la cara. Pueden coincidir en el prefijo sustituido y en el sufijo pegado. La cancelación de las pendientes a distancia $\le H$ de la caída privada cuesta $K\sqrt H$. Sólo se necesita la disjunción en una banda determinista interior de esas $m$ filas.

**Retornos.** En [04, (R1)] llamo $d$ a la distancia temporal, para distinguirla del parámetro de Taylor. Se usan $H/2$, $H$ y $L/10$, con $L=\lfloor H/\Lambda^{C_2}\rfloor$. Todas crecen como potencias y son $\ll s_m^2$ con margen. No hay que imponer $d\le\ell$. Los perfiles en la vecindad de la caída tienen la regularidad de [07, (MC3)] en el corredor de [08, (2)]. Las dos celdas vecinas tienen longitud $d/4$, totales comparables con $d$ y desequilibrio $\le K\sqrt d$. Hay $\gtrsim\sqrt d/K$ desplazamientos de peso comparable. Se mueve $C$ para una rival futura y $A$ para una pasada. El máximo privado en la celda sube exactamente lo desplazado, ningún competidor gana más, y se conservan la última caída y la omisión. El máximo con última marca futura alejada, primera pasada alejada o corte privado exterior permanece fijo. Sólo $O(u+1)$ repartos pueden dar pérdida $\le u$. La imagen se paga con $p_r$ como en [04, §4].

En (R2) se aplica [08, (2) y §3] en la banda con déficit $b\le Kt_*$ de las restricciones, por sustitución. La separación $\gtrsim w_m/\Lambda^3$ en un corte de la malla es suficiente. Alguna de las dos cadenas dista de la canónica al menos la mitad de esa separación. [08, (4)] permite esta constante y un test de una cara. El costo es $K(b+1)/s_m$ por la media del test. No se precisa una separación de orden $w_m/\Lambda^{4/3}$.

En (R3) se distinguen las marcas comunes con la canónica que encierran la fila objetivo. Si alguna dista más de $m/100$ filas, hay una banda determinista sin marcas comunes, por ejemplo entre distancias $m/300$ y $m/150$ de ese lado. Se paga (R2) con presupuesto $u$ y se descarta el fallo de la otra ventana. Si ambas marcas están dentro, la primera marca canónica en filas $>r$ es la caída privada en $O_r$ y resulta visible en la banda local. La sustitución se evalúa con las pérdidas entre las dos marcas y toda sustitución aceptada se completa con la canónica. Este test queda del lado de $r$ respecto del corte del tercio central de las $m$ filas anteriores, de modo que [08, (4)] lo conserva. Su media se acota luego por (R1). En ambas ramas basta que $(u+1)/s_m$ decrezca como potencia, incluso en el último nivel diádico $u+1\le3\sqrt H$. Así se obtiene el factor
$$
 K\frac{u+1}{s_m}\left(1+\frac{b}{\sqrt d}\right)p_r
$$
sin suponer independencia de las dos rivales.
## 2. Puentes, pisos y suma de (E3)

La extensión en altura obliga a mantener el estado terminal $i=I(H)$ bajo control también cuando $H\gg\ell$. De [07, (MC3)] y la concentración de la fila privada se obtiene
$$
 i\le \sup_{0\le v\le H}(-v/D+K(1+\sqrt v))
     \le K'\min(\sqrt H,D),\qquad D=\sqrt\lambda.
$$
Esto acota por un polilogaritmo el exponente $i H^{-1}(|B-c_*|+2i+1)$ de [03, §3, pisos y tiempos], con $c_*=\min(B,\lfloor H\rfloor)$ y $|B-c_*|\le H/D+K\sqrt H+1$. Así se pueden retirar y reponer pisos en las ventanas de cuerda separada. En la prueba de [03, (8)] se promedia con la distribución (2) de esa nota. Cuando $\sqrt H/D$ domina los polilogaritmos pertinentes se usa $B-C\ge H/(2D)$ en el rango típico. En el resto la cota de átomos $K/\sqrt H$ y la suma armónica controlan el denominador $B-C+1$. No se extrapola una estimación de parámetros próximos a la diagonal al régimen de gran separación.

El costo de fallo de los pisos en la ley original es [04, (P)]. Para obtener su potencia se usan en cada centro determinista de malla $H$ la cúbica para una brecha de tamaño $K\sqrt H$ y dos factores $K H/s_M^2$ para el techo por [08, §4]. Las puntas de las semiventanas de largo comparable a $w_M$ quedan en el corredor ampliado. Las dos caras tienen alturas comparables con $M$ y al sumar los $K w_M/H$ centros queda $K(\sqrt H/s_M)^5$. La regularidad interior se descarta antes de condicionar y no se multiplica este precio por $p_r$.

Para la elección del mayor radio válido, el test exterior $V_r$ de [04, §5] tiene módulo $\le1$. En un radio inferior al máximo su elección implica el fallo en el inmediatamente mayor $U$, por lo tanto $F_r(K\sqrt U)$ fuera de la excepción. Se paga ese indicador en la ley original. En particular, el término $K/\sqrt H$ de [03, (8)] da a lo sumo $Kp_r/\sqrt H$ en el máximo y $Kp_r\sqrt{U/H}/s_m$ en los restantes. Revisé además los tres pasos donde una estimación de prefijo por sí sola no alcanza.

* Si $J(H)\le u$ e $I(H)=0$, hay un corte privado de pérdida $\le u+1$. Si $I(H)>0$, el máximo que define $T(H)$ utiliza una marca y contiene la última de la fila privada hasta $H$. Esa visita cuesta a lo sumo $u+1$. La distancia de la última marca supera $H/2$ salvo ausencia en media ventana, de probabilidad $e^{-H/2}$ antes de condicionar porque el centro es privado. Al sumar en niveles diádicos de $1+J(H)$ el peso inverso absorbe $u+1$ en (R1) o (R3). Por encima de $\sqrt H$ basta la masa del test.
* El prefijo largo de [03, (4)] termina con $I=0$, $P-Q=R$. Más de $L$ saltos exigen duración al menos $L/10$ por la regularidad simultánea de los tres conteos. Esto requiere un corte privado de pérdida $\le R+1$.
* Cambiar la cola de costo desde $H$ al horizonte físico requiere una visita de pérdida $\le R+1$ a distancia $\ge H$, por [04, (V)]. La fila vacía cuesta una excepción de potencia arbitraria. Los dos últimos indicadores se cobran con los pisos repuestos, por (R1) o (R3), hasta el tope polilogarítmico en $R$.

La suma de los dos factores de error del puente bilateral basta porque los factores multiplicados son probabilidades. La cola de [03, (7)] es exponencial y el costo físico sobre el tope se paga con la inserción local de [01, §5] y momentos del total de marcas. Si todos los radios fallan, (R2) al menor cuesta $K\ell^\rho p_r/s_m$. El número de radios es acotado, $\sqrt{U/H}\le\ell^{2\rho}$ y
$$
 t_*^{-1}\le\ell^\rho(s_m^{-1}+\Delta),\qquad
 M(t_*/s_M)^5
 \le M\frac{\ell^{5/4}M^{25/18}}{\lambda^{5/2}M^{5/3}}
 \le C' q\Delta .
$$
Por [08, §5] se tiene $\sum_{r\in\mathcal J}p_r\le Kq$ sin una condición de cota superior en $M$ salvo crecimiento polinómico. La suma de los errores de [04, (E1) y (E2)] da [11, (3)] absorbiendo $K\ell^{2\rho}$ en $C_\eta\ell^\eta$. Este paso no usa dispersión ni la estimación (1) que se busca.

## 3. Localizadores y Taylor

El tope común $K_*$ se fija de modo determinista. La inserción en un intervalo de longitud polilogarítmica de [01, §5] sigue siendo válida por [08, (2)] en un bloque de orden $\Lambda^{12}$, y por huecos y concentración de los relojes por fila. Si se discrepa del costo individual en una fila omitida fuera de la excepción, el arco óptimo de esa visita entre marcas comunes debe salir del radio $\lfloor m_i/100\rfloor$. Si quedase dentro, su injerto aislado costaría exactamente el mínimo individual, por sustitución y no negatividad del déficit de los demás arcos. El caso largo da una banda sin marcas comunes y cuesta $Kp_j/s_{m_i}$ por (R2). Por tanto
$$
 \sum_j\mathbb E|X_j-\xi_j^i|\le K q/s_{m_i},\qquad
 \sum_j\mathbb E|\xi_j^1-\xi_j^0|\le Kq/s_{m_0}.
$$
Las variables truncadas están soportadas en $O_j$. Así se controlan sus dos primeros momentos sumados por $Kq$. [08, (5)] aplicado con exponente algo menor que $\eta$ absorbe el tope en [11, (4)], para todos los intervalos a la vez.

Escribo $a=\sqrt q$. La derivada de $\Phi(x)=\sqrt{a^2+x^2}$ tiene módulo $\le1$ y $\Phi''(x)=a^2/(a^2+x^2)^{3/2}\le1/a$. El resto cuadrático agregado cuesta $K q/a=Ka$. Para reemplazar $Z_{j-1}$ por $A_j+B_j$ comprobé los dos costos por separado.

* Las últimas filas $j-2m_0<i<j$ pesan $\le C_\eta\ell^\eta$ en el evento de dispersión. La suma contra $|\xi_j^1|/a$ cuesta $K\ell^\eta a$.
* En el tramo medio se invierte la suma de valores absolutos. Dada la discrepancia en $i$, sus posibles filas posteriores están en $(i,i+2m_1]$. Allí la suma de $|\xi_j^1|$ es $\le C_\eta\ell^\eta q_{m_1}$ por (4), incluso si la discrepancia y las omisiones posteriores están correlacionadas. Resulta un error $\le K\ell^\eta a q_{m_1}/s_{m_0}$. El cociente $q_{m_1}/s_{m_0}\asymp\ell^{-1/3}$ deja margen.

Las excepciones se pagan por el tope antes de cambiar la variable exterior $\xi_j^1$ por $X_j$. Este cambio y el de la suma terminal cuestan juntos $Kq/s_{m_1}$. Ahora la última fila leída por $A_j$ es a lo sumo $j-2m_1+\lfloor m_1/100\rfloor\le j-1-m_1$. Para $B_j$ vale la misma cuenta con $m_0$. La máscara de $\mathcal J$ es determinista. Se usa (3) al radio largo para $\Phi'(A_j)$.

Para precisar la aplicación al radio corto, sean $D_j=\Phi'(A_j+B_j)-\Phi'(A_j)$ y $\tau=C_\eta\ell^\eta q_{m_1}/a$ suficientemente grande en su constante. Se aplica (3) a $\max(-1,\min(1,D_j/\tau))$, que conserva la lectura corta. Multiplicada por $\tau$, esta variable coincide con $D_j$ en el evento de dispersión. En el complemento el error de recorte es $\le2$ y $\sum_j|X_j|$ tiene segundo momento polinómico. Multiplicar el test por el indicador del evento simultáneo habría comprometido su lectura. El recorte determinista evita ese paso.

Los costos de los tests largo y corto divididos por $a$ son, respectivamente,
$$
 C_\eta\ell^\eta a(s_{m_1}^{-1}+\Delta),
 \qquad C_\eta'\ell^{2\eta}q_{m_1}(s_{m_0}^{-1}+\Delta).
$$
Aquí $a/s_{m_1}=O(1)$, $a\Delta\lesssim M^{2/9}\ell^{-3/4}\lesssim\ell^{-1/12}$ y $q_{m_1}\Delta\lesssim\ell^{1/4}M^{-5/18}\le\ell^{-4/9}$. Con $\eta<\epsilon/4$ se obtiene (1). El cociente del test largo puede quedar de orden uno cuando $M$ es comparable con $\ell^3$. La conclusión de primera media sólo requiere que esté acotado.
## 4. Extensión explícita de [05, (N)]

La referencia al enunciado de [05, §1] por sí sola sólo cubriría $Y<8/3$ y el comentario de [05, §6] dice $Y<3$. Para la altura solicitada se usa su **prueba** con $M^{1/3}\le C^{1/3}\ell$, como se anticipó en [revisión de 05, §5](revision_05.md). Verifiqué los siguientes puntos contra esa prueba.

1. Las identidades de la ley inversa, el pivote, las torres y la proyección de energía de [05, §§1–3] son finitas. El segundo momento en (3) se obtiene por la cota por fila de [08, §5], cuya demostración sólo requiere $W_2$ en la fibra inicial y las identidades anteriores a la isometría. No hay circularidad con (N). La comparación (1) de [05] deja $K(1+q M^{-1/3})$ usando [08, (2)] en $n_0$ y en $|J|$ filas.
2. Para $n\le M^{1/3}$ las pendientes de [05, (10)] tienen el mismo control. En unidades $D$, los tres errores de cambio de media son $O(n\sqrt\Lambda M^{-1/4}+n^2/M+n K M^{-1/3})$. Al dividir por $\sqrt{n\Lambda}+\Lambda$ quedan acotados uniformemente en $n$. Se comparan con $\sqrt\lambda$ para la pendiente verdadera y se incluye el índice $-1$. La cota de tubos (9) usa $\sqrt n/M^{1/3}\le M^{-1/6}$, independientemente de la comparación de $n$ con $D$. El término $pW_1$ de (11) cuesta $Kq\ell M^{-5/3}\le Kq M^{-1/3}$ por $M\ge\ell^{1+c}$, y la parte $W_2$ cuesta $Kq M^{-1/3}$.
3. En [05, (12)] se necesita $np=O(1)$ con $p=(1+\sqrt\lambda)^{-2}$ para absorber $p^3$ en $O(p^2/n)$. Esto sigue de $n\le C^{1/3}\ell$ y $\lambda\asymp\ell$. No se requiere $np\to0$. El cociente de los conteos con orden se estima a totales fijos y las paredes tienen el mismo error de potencia arbitraria. El costo dual cuadrático integrado en la escala inicial es $K M\lambda^2 n_0^3p^3\le K' q$. En las escalas siguientes es $K q n/\ell$. Al sumar raíces sobre los $n$ diádicos hasta $n_*\asymp M^{1/3}$ se obtiene $\le K'\sqrt q$, pues $n_*/\ell=O(1)$.
4. El precio de pasar de tubo bueno a malo se mantiene en $K q n^{7/2}M^{-5/3}\le K q M^{-1/2}$ por escala. El error de herencia es de potencia arbitraria en masa integrada. El último término vale $\le K q/n_*\le K' q M^{-1/3}$. En total
$$
 \mathbb E|N_J-p|J||\le K(1+\sqrt q+qM^{-1/3}),
 \qquad \sqrt q M^{-1/3}=M^{1/6}/\sqrt\lambda=O(1).
$$
La última igualdad de orden sustituye el $o(1)$ de [05, §5]. Esto da (N) con constante dependiente de $C$ y del compacto de pendientes, incluso en el extremo.

## 5. Centro y alcance del dictamen

Por [03, (7), (12) y (13)] el factor $\kappa_D$ es acotado. El signo se comprueba con $G_1=1-s_*$, $G_1'=2s_*-4/3$ y $z'(1)=-1/2-3/(2\sqrt5)$. La derivada de $z-\mu G_\mu$ en uno es $-s_*-1/6-3/(2\sqrt5)$. Por tanto
$$
 p\kappa_D
 =\frac{\kappa}{\lambda}
   +\frac{\kappa^2(s_*+1/6+3/(2\sqrt5))-2\kappa}{\lambda^{3/2}}
   +O(\lambda^{-2})
 =v(\lambda)+O(\lambda^{-2}).
$$
Para el intervalo determinista, se suman por desigualdad triangular la cota (1), $|\kappa_D|$ veces (N) y $|J|\,|p\kappa_D-v(\lambda)|$. El último error dividido por $\sqrt q$ es $O(\sqrt M/\lambda^{3/2})=O(1)$. Así resulta (2) hasta $C\ell^3$. En esa frontera, ni este resto de centro ni el último error de conteo se han probado despreciables respecto de $\sqrt q$.

Tomé como entradas las identidades RSK y Greene, los hechos de positividad total y la tensión escalar de [08, §1]. Para la inversión y el puente contrasté [03, §§1–4], [04, §§2–5] y [revisión de 03 y 04, §§5–7](revision_03_04.md). Para el conteo usé la auditoría previa de [05] y reexaminé las restricciones de escala en su prueba. La geometría necesaria está en [07] y [08]. No se necesita el control de visitas simultáneas de [02] o [06] como premisa. Esta revisión no prueba una ampliación del rango físico ni un traslado a intervalos elegidos por los relojes.
