# Revisión adversarial de [52] · Separadores libres y flancos largos

**13 de diciembre de 2026. Dictamen favorable a (1)–(3) de [52](52_productos_separados.md)**, versión con SHA256 da1565b988702b42f67eb7f81441b4bab85044eeb74c0956802ad4a2a222a38e. El alcance es el de fracciones con límites positivos en el paso $\ell\to\infty$. La pequeñez de la fracción de la pieza en (3) se ensaya después de ese límite. Las constantes finales de (1) y (3) son independientes de la cota $A$ de los cambios de centro, aunque $A$ interviene en el umbral de $\ell$. La expansión (2) sólo requiere variación total sobre una ventana **fija** y después de aplicar un separador. No he encontrado una pérdida del factor de distancia.

En §6 dejo tres extensiones separadas del dictamen. Con la elección de exponentes de [52] se puede cobrar $(\tau^0)^{7/24}$ en (3). Basta un único factor macroscópico adyacente a la pieza, aunque haya más factores detrás de él. También se puede retirar la comparación de la fracción mínima con $\tau^0$, conservando el orden de límites.

Tomo las hipótesis de [49, §1](49_propagacion_fuerte.md) **a las alturas menores** y las cotas de una sola ley de [44, §§3–4](44_base_de_la_induccion.md), [45, (2)](45_momentos_por_franjas.md) y [46, §5](46_tubos_y_cortes.md) en el alcance indicado. Para la compacidad de las salidas brownianas uso [28, §1 y cambio de escala de §3](28_suavizado_browniano.md). Los demás insumos son las reglas de [39](39_pruebas_de_distancia.md), [42](42_una_cara_larga.md), [47](47_perfiles_y_compactos.md) y [48](48_ventanas_en_productos.md) en las secciones precisadas a continuación. No se usa (B) a la altura actual.

## 1. Centros, intervalos y una sustitución sin flanco distinguido

Toda pieza tiene $m_0\le d_i<m$ y $\lambda\in J_m\subset J_{d_i}$. Con las definiciones de [43, (1)](43_consistencia_de_centros.md), en coordenadas propias $(u,v)$ la diferencia entre el núcleo real con el centro elegido y el de su centro anterior es
$$
 \frac{d_i(A_{d_i}-A_i')}{s_{d_i}}
  +\frac{w_{d_i}(B_{d_i}-B_i')}{s_{d_i}}(v-u).
$$
Su norma en un intervalo de diámetro $r\ge1$ es a lo sumo $J_i r$. Se tiene
$$
 \sup_i J_iR_e\le A\ell^{-1/1000+1/10000}=o(1).
$$
Una vez fijado $A$, se toma $\ell$ suficientemente grande para que $J_i r\le1$ en todos los diámetros $r\le R_e$. En (B) cuesta $J_i r$ por Lipschitz. En las tres pruebas fuertes con $D\ge 8J_i r$ se usa [39, (8)] con $H_*\ge h$ y $\rho_0\le\rho$. Para $D<8J_i r$ basta $3J_i r$, pues $(1+D/r^\rho)^{-h}\ge 9^{-h}$. Estas comparaciones se suman a las originales entre las dos leyes. En (S) se traslada a la vez cada copia de la ley real. La cota básica queda $\le C E_i r^p$ y las fuertes $\le C' E_i r^p(1+D/r^\rho)^{-h}$, incluso si $J_i/e_{d_i}$ es grande. El acoplamiento de rectángulos para una ley se conserva sumando la misma función en ambos miembros y la cota de norma pierde a lo sumo uno. En particular se puede usar [48, (4)] con constantes independientes de $A$.

Pongamos $a_i=\tau_i^{1/3}$. El argumento transversal de la pieza en unidades propias es el del producto dividido por $a_i^2$ y el peso en unidades del producto es $a_i$ veces el propio. El centrado físico de los orígenes de cada pieza cancela las alturas previas multiplicadas por $\lambda$, de modo que las dos transformaciones espaciales son iguales. Para perfiles condicionados $f_*,g_*$ en unidades del producto se usan en la pieza
$$
 \widetilde f(u)=a_i^{-1}f_*(a_i^2u),\qquad
 \widetilde g(v)=a_i^{-1}g_*(a_i^2v),\qquad z'=z/a_i .
$$
La identidad $\Phi_z(a_i v)=a_i\Phi_{z'}(v)$ incluye $z=-\infty$. Los perfiles son admisibles por compacidad de las ventanas, finitud de los núcleos con piso y maximización como en [29, §1](29_varias_sustituciones.md). Se prolonga por $-\infty$ en caso necesario. Las dos leyes del factor que cambia se mantienen al fijar los exteriores independientes.

A tope $T\ge8R_0$ fijo se puede usar $r=2T\tau_i^{-2/3}$ y se obtiene para el ensayo en el producto
$$
 C E_i (2T)^p \tau_i^{a},\qquad a=(1-2p)/3<0.                   \tag{R1}
$$
También vale para la seminorma de la diferencia de ese factor en $[-T,T]^2$ en unidades del producto. Los intervalos requeridos caben en $R_e$ por [48, (1)], incluso en los ensayos diádicos que llegan a $W$. Sumando [48, (7)–(8)] para recuperar $W$ desde $T$, con $b\le b_0$, se paga a lo sumo
$$
 C E_i\{\tau_i^{\lambda_h} T^{p-(2-\rho)h}
         + b^{q+1}\tau_i^a T^{p-(2-\rho_0)q}\},
 \qquad \lambda_h=\frac{1-2p+(1-2\rho)h}{3}.                  \tag{R2}
$$
Aquí $q$ es fijo con $(2-\rho_0)q>p+1$ y $h$ da $\lambda_h>1$, $(2-\rho)h>p+1$. Para $T=8R_0$ se tiene $\tau_i^{\lambda_h}\le \tau_i^a$. Se obtiene (1) sin una constante adicional que dependa del mínimo de las fracciones. Si el producto tiene un solo factor, el error de ampliarlo es cero.

## 2. Qué se aproxima en variación total

Fijemos $T$ y extendamos si hace falta los dos perfiles iniciales a $I_T=[-T,T]$ por $-\infty$. Se trata de un dominio fijo en **unidades del producto**. Escribo $S_i$ para la diferencia de leyes $Q_i'-P_i$ después del cambio de unidades y restricción a $I_T^2$, y $\delta_i=\|S_i\|_{\rm max}$ según [29, (1)]. Por (R1) y monotonía de $e_j$,
$$
 \delta_i\le C(1+A)(2T)^p\tau_i^a e_m=O_{T,A,\{\tau_j^0\}}(e_m)
       \longrightarrow0
$$
para los límites positivos $\tau_i^0$. La norma de la referencia en este dominio es tensa por [44, §4] en un compacto fijo en las unidades de $d_i$. Las propias leyes tienen primer momento de norma para cada $\ell$, por la finitud de la ventana, las cuentas o incrementos brownianos y el piso.

Tras cada posición variable salvo la última usemos como separador $R_i$ el factor de referencia **inmediatamente** posterior. Cualquier factor adicional del hueco se deja como transición de probabilidad. Si el separador tiene $n$ filas y proporción $\sigma$, su ley sobre $I_T^2$ es exactamente
$$
  c P_n(x/c^2,y/c^2),\qquad c=\sigma^{1/3}.
$$
La deriva se canceló en [44, (3)]. En particular $n\ge m_0\to\infty$ y $c$ está separado de cero para la sucesión considerada. La dilatación preserva el coeficiente de varianza transversal, pues $c^2/c^2=1$. Está en el alcance de [28, §3]. Una aproximación de un factor compuesto por otros dos con un corte interior restringido exigiría otro argumento. Aquí se evita esa operación.

Rehago el paso de [29, §2] para estas leyes. Denotemos por $D^Q,D^P$ los núcleos de la posición $i$ ya en unidades del producto. Para cualquier sucesión de entradas deterministas $f$ en $I_T$ se puede trasladar el máximo de $f$ a cero. Trasladar ambas salidas por la misma constante conserva la variación total. Los máximos de $f\star D^P$ son tensos por la cota de norma. Si $X,Y$ son los máximos para $D^Q,D^P$, la diferencia de las pruebas básicas con niveles $b$ y $b+u$ da
$$
 \Pr(X>b+u)\le\Pr(Y>b)+2\delta_i/u,\qquad
 \Pr(X\le b)\le\Pr(Y\le b+u)+2\delta_i/u .
$$
Usamos el perfil opuesto cero. Así también $X$ es tenso. Las entradas aleatorias a $R_i$ son independientes de él y tienen máximos reales. Por [28] ambas leyes de salida en $C(I_T)$ admiten subsucesiones convergentes en variación total, **incluida la altura absoluta**.

Sean $\mu,\eta$ límites simultáneos y $G_g(h)=\max_y(h(y)+g(y))$. Condicionando en $R_i$, el perfil derecho $R_i\star g$ es admisible en la posición $i$. Así las mismas desigualdades de cola valen para los escalares $G_g$ de las dos salidas, con igual error. Por convergencia en variación total pasan al límite las probabilidades de todos los eventos fijos, sin pasar al límite esperanzas de variables no acotadas. Mandando $u\downarrow0$ se identifican las dos leyes escalares. En particular, con $g$ igual a $-b_j$ en una lista de sitios distintos $y_j$ e igual a $-\infty$ fuera, $G_g\le0$ equivale a $h(y_j)\le b_j$ para toda la lista. Las leyes coinciden en un denso numerable y por continuidad $\mu=\eta$.

El argumento por contradicción sobre sucesiones de $f$ da
$$
 \omega_i=\sup_f\|\operatorname{Ley}(f\star D^Q\star R_i)
                         -\operatorname{Ley}(f\star D^P\star R_i)\|_{\rm var}
          =o(1).
$$
El supremo se toma sobre **una** entrada por comparación. No se deduce cercanía en variación total de los núcleos sin separador, ni una afirmación conjunta para varias entradas elegidas con un mismo ambiente.

## 3. Expansión y cambio del tope

Con la convención de variación igual a masa absoluta, una medida signada de perfiles $\zeta$ propagada por la diferencia de transiciones de $S_i$ seguida de $R_i$ tiene norma a lo sumo $\omega_i\|\zeta\|_{\rm var}$. Basta probarlo por dualidad contra funciones borelianas de módulo $\le1$ en las salidas y usar el supremo del §2. Las transiciones de probabilidad contraen la norma. La composición es medible en los hipógrafos de [29, §1] y la inclusión de las salidas continuas en esos perfiles es medible.

En el término con posiciones signadas $i_1<\dots<i_k$ se aplican esas contracciones hasta antes de $i_k$. Fijado el exterior derecho, que sólo contiene factores de probabilidad, la integral del ensayo **en la última diferencia** está acotada en valor absoluto por $\delta_{i_k}$ para todo perfil izquierdo. Por ello el término cuesta
$$
                    \delta_{i_k}\prod_{j<k}\omega_{i_j}.
$$
Para $z=-\infty$ el mismo control se obtiene directamente de (B) o enviando el umbral a $-\infty$ después de restar la constante del ensayo en el núcleo nulo. En cada producto la norma del núcleo compuesto es a lo sumo la suma de las normas y el ensayo centrado es integrable. Esta justificación evita aplicar una cota de variación contra una función no acotada.

La expansión en leyes independientes es multilineal. Para $\mathcal I$ la lista de posiciones variadas, las contribuciones con $k=1$ son precisamente los $L_i(T)$ con todos los demás factores de referencia. Al sumar las de $k\ge2$ se obtiene
$$
 \left|\mathcal D(T)-\sum_{i\in\mathcal I}L_i(T)\right|
 \le \sum_{i\in\mathcal I}\delta_i
       \left(\prod_{\substack{j\in\mathcal I\\j<i}}(1+\omega_j)-1\right)
 =o(e_m).
$$
La última igualdad usa el número fijo de posiciones y (R1). Con una sola posición el residuo es idénticamente cero.

Para comparar $\mathcal D(W)$ y $\mathcal D(T)$ se telescopan los dos cambios completos en el mismo orden, con las mismas leyes exteriores en los dos topes de cada sustitución. Se usa (R2) para cada diferencia de topes y se repite para los $L_i$ individuales con exteriores de referencia. Al dividir por $e_m$, el límite superior del costo de estos dos pasos es
$$
 \le C_{A,b,\{\tau_j^0\}}\big(T^{p-(2-\rho)h}+T^{p-(2-\rho_0)q}\big).
$$
La constante es independiente de $T$. Primero se hace crecer $\ell$ con $T$ fijo y luego $T\to\infty$. Esto verifica (2). Reemplazar un separador real por uno de referencia es otro costo, que no se elimina con la expansión.

La misma prueba da uniformidad en un compacto fijo del interior del simplex de fracciones, con $A$ y los parámetros restantes fijos. En caso de fallo se extrae una subsucesión con fracciones convergentes y se aplican los argumentos anteriores, válidos para entradas y umbral variables. Que $A$ pueda fijarse de nuevo para cada lista no autoriza a hacerlo divergir con $\ell$ dentro de este argumento.

## 4. Flanco largo, orientación e independencia

Fijemos una lista con los límites de [52, §3]. Escribamos $M=(\gamma^0/\tau^0)^{1/3}$, $M_\ell=(\gamma/\tau)^{1/3}$ y $T=(\log(2+M))^4$. Por ahora todos estos parámetros salvo $M_\ell$ están fijos. Se elige $M$ suficientemente grande según $b_0,R_0,c_0$ y los exponentes para que $T\ge8R_0$ y valgan las pruebas de [48, §5] y [42, §§2–6]. Entonces $W\ge T$ para $\ell$ grande según la lista.

### 4.1. El precio de llegar a esa ventana

Por [48, (7) y (10)], en el límite superior y después de dividir por $E_i$, el precio de restringir a $T$ es a lo sumo
$$
 C\{(\tau^0)^{\lambda_h}T^{p-(2-\rho)h}
       +(\tau^0)^a (1+\bar\kappa)^2 e^{-cT^2}\},\qquad
                  \bar\kappa=\max_j(\tau_j^0)^{-1}.
$$
En efecto todos los factores exteriores reales tienen (B) a altura menor en cada compacto fijo en unidades propias. El cambio de centro tiende a cero en esos compactos. Se cumplen así las hipótesis para mejorar el segundo término de (R2) por [48, (10)]. El paso al límite en la suma de niveles se justifica por la mayoración geométrica de [48, (8)] con fracciones fijadas primero. No se toma un supremo sobre todas las fracciones antes de pasar al límite.

Por $\tau^0=\gamma^0 M^{-3}$ y $\gamma^0\in[c_0,1]$,
$$
 \bar\kappa\le c_0^{-2}M^3,\qquad
 (\tau^0)^a\le c_0^a M^{2p-1},\qquad
 (\tau^0)^{\lambda_h}\le M^{-3\lambda_h}.
$$
El primer término es $O(M^{-3})$ y el segundo es $O(M^{2p+5}e^{-c\log^8(2+M)})$. Esto da $O(M^{-2})$ con las dependencias indicadas en [52]. Se conserva el factor $E_i$ también al pagar fallos de los otros factores.

### 4.2. Las dos escalas del perfil

Pongamos el flanco largo a la izquierda. Para el perfil exterior $f$ en las unidades de $t$, sea
$$
 f_\gamma(u)=\gamma^{-1/3}f(\gamma^{2/3}u),
 \qquad H=f_\gamma\star \widetilde D_\gamma ,
$$
donde $\widetilde D_\gamma$ es el núcleo en unidades de las $\gamma t$ filas del flanco, con su centro efectivo. En las unidades de la pieza cambiada el perfil recibido es exactamente
$$
 F(x)=M_\ell H(x/M_\ell^2),\qquad
                    x\in I=[-T\tau^{-2/3},T\tau^{-2/3}].        \tag{R3}
$$
En efecto el corte tiene coordenada $\tau^{2/3}x$ en las unidades de $t$ y en el flanco se divide por $\gamma^{2/3}$. Las alturas del flanco se multiplican por $\gamma^{1/3}$ y se dividen por $\tau^{1/3}$. El otro perfil $G$ se expresa en las unidades de la pieza del mismo modo al componer el exterior derecho. Si no hay exterior derecho, se toma $G(y)=\tau^{-1/3}g(\tau^{2/3}y)$ prolongado por $-\infty$. La franja que se cambia recibe entonces el ensayo $\Phi_{z/\tau^{1/3}}(F\star\widetilde D_i\star G)$, con factor exterior $\tau^{1/3}$.

Se cumplen simultáneamente las dos condiciones de ventanas
$$
 |I|=2T\gamma^{-2/3} M_\ell^2\le C_{c_0} T M^2,\qquad
 \operatorname{supp}f_\gamma\ \cup\ (I/M_\ell^2)
               \subset [-T\gamma^{-2/3},T\gamma^{-2/3}].
$$
La primera permite $R=\max(1,|I|,M^2)\le M^3$ para $M$ grande. Este $R$ cabe en $R_e$ al crecer $\ell$. La segunda coloca entrada y salida en **un mismo compacto** de diámetro $O_{c_0}(T)$ en unidades del flanco. El caso de ventanas pequeñas muy separadas no cumpliría ese requisito. El flanco es aquí un único núcleo, sin restricciones de cortes internos.

Si el flanco es real, a su altura $\gamma t<m$ se dispone de (B), de la base o de las hipótesis de [47], y del cambio de centro de norma $o(1)$ en ese compacto. Se aplica [47, (2)] o el acoplamiento directo de [44, (5)] en la base. Los perfiles y dominios variables son admisibles usando el compacto común. Para $H^0$ obtenido con el browniano, la diferencia en norma entre (R3) y $M_\ell H^0(\cdot/M_\ell^2)$ es $o_{\Pr}(1)$ ya que $M_\ell\to M$ **fijo**. Si el flanco es libre se toma $H=H^0$.

En [30, (1)–(3)](30_caras_brownianas.md) se usa $N=M$ y se puede situar la entrada puntual auxiliar a izquierda de todo el soporte, dentro de un compacto ampliado de tamaño $O_{c_0}(T+1)$. La ley de incrementos de cada movimiento de varianza dos y deriva $\mu$ tras (R3) conserva varianza dos y tiene deriva $\mu/M_\ell$. La independencia para el pasado del superior y futuro del inferior en un sitio $x$ resulta de la misma propiedad en $x/M_\ell^2$. Como $M_\ell/M\to1$, el polilogaritmo en la cota de las derivas se ajusta con una constante fija. El paso por el perfil aproximante conserva todas las leyes mediante desintegración en la marginal de ese perfil. El flanco, sus auxiliares y su acoplamiento se pueden tomar independientes del perfil $G$ y de la franja que se cambia, pues las entradas exteriores son deterministas y los grupos de filas disjuntos. Las afirmaciones de independencia son anteriores a los eventos de aproximación o de encierro.

### 4.3. Flanco a la derecha

En las unidades de $t$ se cambian los cortes $(x_0,\ldots,x_b)$ por $(-x_b,\ldots,-x_0)$, se invierte el orden de la lista y se transportan los perfiles exteriores a $g(-\cdot),f(-\cdot)$. El núcleo de cada posición se evalúa en $(-y,-x)$, con el mismo desplazamiento $y-x$. En las unidades físicas de un factor de $d$ filas se refleja el tiempo respecto de $d\lambda/2$ y se invierten las filas. Los intervalos cerrados, la exigencia de visitas, la duración y el piso se conservan. Para el browniano se usa el movimiento de incrementos $B(d\lambda)-B(d\lambda-\cdot)$ en cada fila invertida. La corrección afín mantiene su signo. Los intervalos simétricos de cortes se conservan, y al transportar (S) se invierte a la vez el orden de los grupos en las dos coordenadas. Así se reduce a §4.2, sin intercambiar sólo las puntas y dejar intacta la orientación temporal.

## 5. Ganancia en la sustitución

A tope $T$ fijo se toman $F,G$ **antes de muestrear la pieza**. Por independencia las leyes condicionales del núcleo en ella son las requeridas. La primera entrada es real y acotada en $I$ por la finitud del núcleo completo del flanco y el máximo real de su entrada. La segunda puede admitir valores $-\infty$ y tiene máximo real. Por (R3), [30] y [42, §6], las hipótesis de [42, (2)] valen con la excepción adicional $o_M(1)$ al crecer $\ell$. Para el error de norma uno en (2) basta pedir que la diferencia de [47] sea $\le1/2$ en unidades de la pieza, pues el encierro del perfil browniano es exacto en el acierto.

La prueba (B) y las dos pruebas (U), (S) en la pieza con el centro ya trasladado satisfacen [42, §5] con tamaño $C E_i$ y constante fuerte uniforme por §1. Así
$$
 \begin{split}
 |L_i(T)|
 &\le \tau^{1/3}\mathbb E_{F,G}
   \left|\Delta_i\Phi_{z/\tau^{1/3}}
                   (F\star\widetilde D_i\star G)\right|\\
 &\le \tau^{1/3} E_i \big\{C M^{6p\alpha+o(1)}+o_M(1)\big\}.
 \end{split}
$$
Aquí $\Delta_i$ integra primero en la diferencia de leyes de la pieza. El error de acoplamiento en [47] se cobra a $M$ fijo por la prueba básica condicional $\le C E_i M^{3p}$. No se requiere que la probabilidad de ese fallo sea $o(E_i)$. El primer $o(1)$ del exponente proviene de la estimación de los grupos en [42] al crecer $M$ y es uniforme en la otra entrada. Sus constantes dependen del compacto común de tamaño $O_{c_0}(T)$ a través de los polilogaritmos contemplados en [30] y [42]. El segundo residuo desaparece primero para cada lista. Así tampoco se pierde uniformidad en la constante final si se elige otro $A$ para la siguiente lista, con $\ell$ suficientemente grande después de fijarlo.

Combinando con §4.1 se llega a
$$
 \limsup_{\ell\to\infty}\frac{|L_i(W)|}{E_i}
    \le C\big\{M^{-2}+(\tau^0)^{1/3}M^{6p\alpha+o(1)}\big\}.     \tag{R4}
$$
La primera potencia es $(\tau^0/\gamma^0)^{2/3}\le c_0^{-2/3}(\tau^0)^{2/3}$. Para el otro término basta $6p\alpha+o(1)\le1/4$, pues $(\tau^0)^{1/3}M^{1/4}=(\gamma^0)^{1/12}(\tau^0)^{1/4}$. Esto prueba (3). No se obtuvo uniformidad para sucesiones con $\tau=\tau(\ell)\to0$ durante el paso a alturas grandes. Para un número creciente de posiciones, el $o(1)$ sin tasa en cada separador no basta para controlar el producto del §3.

La posibilidad final de reunir franjas en [52] exige las hipótesis de [48, §2], incluida la compatibilidad de sus centros crudos. La reunión se hace a tope $W$ en cada uno de los dos productos de probabilidad comparados, antes de restringir a $T$. El error menor que toda potencia de $\ell^{-1}$ sigue siendo despreciable frente a $E_i\ge\ell^{-1/500}$. Reunir en $T$ podría permitir cortes intermedios que la maximización restringida prohíbe.

## 6. Extensiones deducidas durante la revisión

Estas observaciones no son premisas de los pasos anteriores.

**Exponente.** La condición escrita en [52] da $6p\alpha<1/8$. Se puede usar $1/8$ en lugar de $1/4$ para el exponente total de $M$ en (R4) una vez que $M$ es suficientemente grande. Se obtiene
$$
 \limsup_{\ell\to\infty}\frac{|L_i(W)|}{E_i}
       \le C(\tau^0)^{7/24},
 \qquad (\tau^0)^{1/3}M^{1/8}=(\gamma^0)^{1/24}(\tau^0)^{7/24}.
$$
Más generalmente sirve cualquier exponente positivo fijo estrictamente menor que $1/3-2p\alpha$, con el correspondiente umbral de pequeñez de $\tau^0$.

**Un factor largo adyacente.** Basta que la posición vecina inmediata de $i$ en uno de los dos lados sea un único núcleo completo de fracción límite $\ge c_0$. Puede haber otros factores entre éste y la punta exterior. En efecto la restricción de $W$ a $T$ se hace para el producto original, sin reunir posiciones. Después de restringir, se fijan todos los exteriores salvo el vecino largo. El perfil que éste recibe es entonces determinista bajo el condicionamiento, con máximo real y soporte en $[-T,T]$ en unidades del producto. Por independencia quedan intactas las leyes del vecino y de la pieza. En §4.2 basta usar ese perfil en lugar de $f$, con $R_0$ reemplazado sólo en el soporte de entrada por $T$. El compacto común ya utilizado incluye esa ventana. La cota de [47, (2)] es uniforme para tales perfiles prefijados, incluso variables, y se puede integrar la estimación condicional de §5. En este condicionamiento se analiza sólo el producto con tope $T$. Para el costo de pasar de $W$ a $T$ se conservan los dos perfiles exteriores originales de radio $R_0$ y el producto sin agrupar. Para un acoplamiento medible en el perfil está disponible [revisión de 47, §3](revision_47.md). No se elimina un corte restringido dentro del vecino ni se supone que el perfil recibido sea continuo.

**Fracción mínima.** Bajo los mismos límites positivos para cada lista y $b\le b_0$, el requisito $\min_j\tau_j^0\ge c_0\tau^0$ puede suprimirse usando la estimación de [revisión de 48, §5](revision_48.md). Detallo la cuenta para el orden de cuantificadores. En un exterior de fracción límite $v>0$, a tope diádico fijo $S\ge T$, hay $O((1+S)^2v^{-4/3})$ cuadrados unitarios en sus propias unidades. La tolerancia de [48, §3] en esas unidades tiende a $S^2/(100b v^{1/3})$. La transferencia por (B) a la hoja, con la tangente local en cada cuadrado y un testigo puntual para la cola inferior como en [48, §5], da por cuadrado en límite superior
$$
             C_{b_0}\exp(-c_{b_0} S^3 v^{-1/2}).
$$
El umbral inicial de $S$ absorbe los costos constantes uniformemente ya que $v\le1$. Para $x=v^{-1/2}\ge1$ se tiene
$$
 (1+S)^2 x^{8/3}\exp(-c S^3 x)\le C_c\exp(-c S^3/2)
                              \qquad (S\ge1).
$$
Por suma sobre los exteriores, $\limsup_{\ell\to\infty}\Pi_S\le C_{b_0}e^{-c'_{b_0}S^3}$ con constantes independientes de $v$. Se pasa al límite superior en la serie de niveles usando primero la mayoración sumable de (R2) para la lista fijada. Al sumar $S^p e^{-c'S^3}$ en $S=2^kT$ queda en §4.1 el segundo costo $C(\tau^0)^a e^{-c''T^3}$, sin factor $\bar\kappa$. Sigue siendo $O(M^{-2})$. Esta deducción conserva la hipótesis de fracciones positivas en el primer límite y no requiere la variante cuantitativa de [revisión de 48, §6].
