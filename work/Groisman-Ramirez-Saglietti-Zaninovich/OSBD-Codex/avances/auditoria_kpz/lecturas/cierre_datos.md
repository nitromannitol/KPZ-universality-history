# Lectura adversarial de los datos iniciales y los caminos

Revisión interna independiente · 15 de diciembre de 2026 · America/Santiago, UTC−03.

Tomé A08 como teorema disponible, incluida la aproximación en probabilidad de los valores crudos en compactos y el acceso simultáneo. Contrasté [II.32](../../objetivo_2/paisaje/consecuencias.md), [la transición](../../objetivo_2/paisaje/transicion.md), [N262](../OTROS_DATOS.md) y [las siete filas](../datos/78_otros.txt). Reconstruí las aplicaciones sin usar un dictamen previo como prueba. No reaudité el núcleo de A08 ni la existencia del equilibrio.

## Decisión

| Fila | Dictamen | Alcance comprobado |
|---|---|---|
| D01 | Verificada | Perfiles reales continuos con envolvente o soportes finitos no vacíos prefijados. Una lista conjunta, un solo futuro en $0\le s<t$, convergencia local uniforme en $t>0$ tras interpolar. |
| D02 | Verificada | Airy$_1$ para el plano afín a duración uno y GOE en un punto. Baik–Rains en la característica del equilibrio anclado. Momentos de listas fijas para ambos ejemplos. |
| D03 | Verificada | Unicidad del origen límite para cada destino fijo. Convergencia con momentos bajo la ley ordinaria de equilibrio. |
| D04 | Verificada | Variograma y covarianza de alturas y corrientes a lo largo de características. La prueba gaussiana de N262 evita exigir una tasa de aproximación discreta. |
| D05 | Verificada | Caminos casi óptimos en listas finitas de pares deterministas, conjuntamente con A08. |
| D06 | Verificada en los dos regímenes indicados | La existencia de una sucesión en un compacto interior con $r_T T^{1/3}$ convergente a un real ya implica $0\in I$. |
| D07 | Condicional | El plano interior y la independencia para ventanas separadas se deducen si $0\in I$, equivalente a $r_*>0$. La prueba no determina ese signo. |

No encontré una brecha que invalide una de esas siete filas en su dominio. Hay una insuficiencia de cita en V276 L66 si se lee aisladamente, reparada por N262 L22. Explicito en §§1–2 las precisiones necesarias para que el enunciado no prometa independencia o momentos excesivos. La última sección presenta dos deducciones adicionales propuestas para revisión, separadas del dictamen.

En todo el informe $r=r_T$ es determinista en $K\Subset I$, $c=v'(r)$, $r=-G'(c)$, $B=T^{1/3}$, $R=B^2$ y
$$
 \sigma^3=v''(r)\chi(r)^2/2,\qquad \tau=2\sigma^2/\chi(r),\qquad
 \tau^2=2\sigma v''(r).
$$
N156 L5–21 fija las unidades. Las cotas inferiores y superiores de los factores se usan en cada cambio de horizonte. La uniformidad en la pendiente se entiende para sucesiones deterministas admisibles y constantes locales en $K$. Las hipótesis de convergencia de entradas se imponen a la sucesión conjunta que se estudia. Se usan relojes ordinarios. No interviene un sesgo de Palm.

## 1. Recorte y convergencia de perfiles · D01

V276 L34–62, N262 L9–20. Los insumos concretos son N233 L3–9, N001 L14–30 y L66–79 con N151 L64–83 y N168 L13–35. En una losa de horizonte $DT$, $0<d\le t\le D$, $|y|\le A$, las coordenadas de (Tramo) son $\tau D^{-2/3}x_i$ y $\tau D^{-2/3}y+O((DT)^{-2/3})$, donde $x_i=i/(\tau R)$. El peso en el destino está acotado. Además $\delta=(1+Tt)/(DT)\le 2$ para $T$ grande. Al dividir por $\sigma B$ el descuento de (Tramo) con coeficiente $a$ da al menos
$$
 2^{-1/3}a\,D^{-1/3}(\tau/\sigma)|x_i|-O_{a,K,A,D}(1).
$$
Elegir $a$ suficientemente grande da para todas las filas y todas las puntas el mayorante $W_T-(C+1)|x_i|$ con $W_T$ de momentos uniformes de todo orden. Se aplica a $H$ con $-\infty$ sin acceso. El piso $H^+$ se reserva para momentos e interpolación. Incluir el piso en el máximo sobre todos los inicios podría crear orígenes ficticios.

Con la entrada sumada el mayorante es $Z_T+W_T-|x_i|$. El competidor cero da un piso $-U_T$ simultáneo con $U_T$ ajustado, salvo falta de acceso de probabilidad exponencialmente pequeña. Basta usar la convergencia de $f_T(0)$ y A08. Un candidato a distancia vertical a lo sumo $b$ de la cima debe satisfacer $|x_i|\le Z_T+W_T+U_T+b$. Para varias entradas se toma un máximo finito de los controles. Para soportes finitos **no vacíos**, el acceso desde todas las filas prefijadas tiene probabilidad tendiente a uno simultáneamente en el compacto. En este caso no se necesita que cero sea parte del soporte.

En un compacto de orígenes la aproximación por interpolaciones, el módulo de continuidad ajustado de los campos y la densidad de la malla justifican la convergencia del máximo en norma uniforme. Para recortar también en el límite se puede extraer conjuntamente $Z_T,W_T$ y pasar los mayorantes en cada punto de una red numerable, por la aproximación de crudos. La continuidad los extiende y el agotamiento da la misma pérdida lineal global. Otra comprobación independiente usa [Dauvergne–Ortmann–Virág, v7, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58). En cajas de radio entero $m$ con duración entre $d,D$, el umbral $m^{1/4}$ para la constante tiene costo sumable $O(m^{12}e^{-k m^{3/8}})$. El residuo resultante $O(m^{1/4}\log^{4/3}m)$ deja dominante la parábola para $|x|\asymp m$. Para la salida basta interpolar sobre mallas que tiendan a cero en un compacto un poco mayor.

**Alcance de la independencia.** En N262 L16 conviene escribir exactamente $0\le s<t$ como en V276 L45. La lista inicial es independiente conjuntamente de los relojes de $(0,\infty)$. La factorización para listas de valores crudos en esa región y la continuidad del límite la dan para el campo futuro. Una lectura que sólo pidiera $t\ge0$ e incluyera núcleos que parten del pasado sería falsa. Por ejemplo, tomar el perfil normalizado constante igual al valor centrado con piso de la conexión $(0,-1;0,0)$ da una entrada ajustada independiente del futuro y perfectamente correlacionada con esa conexión en el límite. Si se quiere ver el problema con $t>0$ estricto, una entrada independiente de todo el campo de esos núcleos también sería independiente de la conexión a $t=0$ por continuidad.

La envolvente global es efectiva. Un pico aislado en $i_T=-\lfloor T^{5/6}\rfloor$ de altura normalizada $T$ se escapa de todo compacto, dejando cero en el resto. Para el destino $\lfloor cT\rfloor$ a tiempo $T$ hay acceso con probabilidad tendiente a uno porque la velocidad requerida sigue siendo interior. El premio de semilla centrado es al menos $-O(T^{2/3})$ en unidades normalizadas en acceso. El pico destruye la convergencia al plano aun con convergencia local de las entradas.

## 2. Escalas externas y momentos · D02

V276 L64–76, N262 L22–30. Contrasté en las versiones citadas las identidades de procesos y de distribuciones. Escribo $S(x,y)=\mathcal L(x,0;y,1)$.

1. [DOV v7, §2 p. 15](https://arxiv.org/pdf/1812.00309v7#page=15), [definición 8.1](https://arxiv.org/pdf/1812.00309v7#page=40) y [definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=53) dan $S(0,y)\overset{\rm ley}=\mathcal A_2(y)-y^2$ y, a duración fija, $S(x,y)\overset{\rm ley}=S(-y,-x)$ como campos. El subíndice 1 de la línea superior del ensamble parabólico de DOV enumera una curva. El proceso Airy$_1$ del dato plano es otro objeto.
2. [Nica–Quastel–Remenik v3, p. 8, (4.2), y p. 9, corolario 4.2](https://arxiv.org/pdf/2002.02922v3#page=8) conectan la hoja de DOV y el punto fijo de Matetski–Quastel–Remenik. Su definición en p. 8 toma primero la posición de la cuña. En (4.2), al quitar la compensación parabólica, se lee $\sup_z\{S(y,z)+f(z)\}$ para la salida $y$. Por inversión y traslación temporal es en ley $Y_{f^\vee}(1,-y)$, $f^\vee(z)=f(-z)$. Aplicar esto a $f^\vee$ y usar [MQR v3, teorema 4.5(v)](https://arxiv.org/pdf/1701.00018v3#page=23) da $Y_f(1,\cdot)$ con la orientación deseada. Es una comprobación a duración fija. [Dauvergne–Zhang v3, (2) y (6)](https://arxiv.org/pdf/2412.13032v3#page=4) escriben directamente el núcleo en el orden origen, destino. El plano, la cuña y la semirrecta plana pertenecen al espacio de entradas de esas fórmulas. V276 L66 con la sola cita de MQR (4.15) identifica la solución del punto fijo, pero hace falta justificar el paso desde el paisaje construido por DOV. El argumento de N262 cubre esa conexión.
3. Por [MQR v3, (4.14)–(4.15)](https://arxiv.org/pdf/1701.00018v3#page=26) el perfil plano a duración uno es $2^{1/3}\mathcal A_1(2^{-2/3}y)$. La sección $S(x,0)$ tiene la ley de $S(0,-x)$, y la cuña en cero es invariante por reflexión por el teorema 4.5(v). Para el supremo sobre toda la recta basta incluso cambiar $x$ por $-x$. [Quastel–Remenik v3, (1.1)](https://arxiv.org/pdf/1111.2565v3#page=2) da la función de distribución $F_{\rm GOE}(4^{1/3}u)$ al umbral $u$ de este supremo. El argumento $4^{1/3}u$ ya contiene la escala de la altura plana.
4. Para $\mu_r$ ordinaria con $h_0(0)=0$, aplicar N241 L40–47 a $n=\lfloor\tau R\rfloor$ y reparametrizar por $\tau R/n\to1$. La varianza por unidad de espacio tiende a $\chi(r)\tau/\sigma^2=2$. Para pendientes móviles se extrae primero una subsucesión convergente y el resultado es el mismo en todas ellas. La independencia del futuro da independencia entre $\beta=\sqrt2 B_0$ y $\mathcal A_2$, con $B_0$ bilateral estándar. [Chhita–Ferrari–Spohn v3, (1.5)](https://arxiv.org/pdf/1611.06690v3#page=2), [(2.6) y corolario 2.3, (2.9)](https://arxiv.org/pdf/1611.06690v3#page=5) identifican $\sup_x\{\sqrt2 B_0(x)+\mathcal A_2(x)-x^2\}$ con Baik–Rains. De esa fuente se requiere la identidad del supremo en el caso estacionario. Las hipótesis de su teorema de convergencia de TASEP no se aplican a OSBD.

Por N001 L83–95 la entrada estacionaria está mayorada en módulo por $U_T(1+|x_i|)^{3/4}$ con momentos a todo orden del control. La desigualdad $u(1+w)^{3/4}\le w+C(1+u^4)$ da la envolvente de D01. Para la salida N168 L22–27 da todas las normas en listas fijas, también para $t=0$. Para el plano se usa el mayorante de §1, el puente desde cero de N168 L37–48 en acceso y en fallo la opción vertical desde $j$, que cuesta a lo sumo $O(T^{2/3})$ en las unidades normalizadas. El costo exponencialmente pequeño del fallo absorbe cualquier potencia fija. Hölder y momentos de orden mayor dan integrabilidad uniforme de los productos.

El $O(1)$ del redondeo afín en N262 L22 se interpreta como cota uniforme determinista. Una variable aleatoria positiva común a todas las filas y tamaños, finita casi seguramente pero de media infinita e independiente del futuro, conserva el límite en ley al sumarla a las alturas. Destruye la afirmación de momentos si se admite ese sentido más débil del redondeo.

## 3. Origen, variograma y corrientes · D03–D04

V276 L78–103, N262 L34–60. En la caja $[k,k+1]$, $|k|\ge4$, un máximo de $\beta+S(\cdot,0)$ debe compensar una pérdida de orden $k^2$ frente al origen. Por (Par) y la escala browniana, con orden $p$ arbitrariamente grande, la probabilidad es a lo sumo $C_p(|k|^{-2p}+|k|^{-3p/2})$. Esto da existencia y todos los momentos del radio. En dos intervalos racionales separados, expresar el primer máximo respecto a la altura browniana del extremo derecho y el segundo respecto a la del extremo izquierdo. Condicionalmente al paisaje y a los incrementos interiores, su diferencia conserva un sumando normal de varianza dos veces la longitud del hueco. El ancla en cero cancela, incluso dentro del hueco. Una unión numerable da unicidad. Reflexión de la cuña y de $\beta$ da simetría de $\mathcal Z$.

Por traslación y escala el origen hacia $(y,t)$ tiene ley $y+t^{2/3}\mathcal Z$. En base compacta, fuera de cualquier entorno del único máximo, la pérdida es estrictamente positiva siempre que el complemento no esté vacío. El recorte de D01 y la aproximación uniforme fuerzan la convergencia de cualquier selección medible discreta. N168 L29–35 con horizonte $Tt$ centra los orígenes en $j-\lfloor cTt\rfloor=\tau R y+O(1)$ y controla todos sus momentos en escala $R$ para cada destino fijo. Así se obtiene también convergencia de momentos. No se necesita unicidad simultánea sobre un continuo de destinos.

Para $Y_a=Y_\beta(1,a)$ y $X_a=Y_a-\beta(a)$, la traslación conjunta da estacionariedad de $X$. [Busani–Seppäläinen–Sorensen v8, §2.1(ix)](https://arxiv.org/pdf/2203.13242v8#page=5), [§2.4 y teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=6) usan como difusividad el multiplicador del browniano estándar. El horizonte a índice cero es $\sqrt2 B_0$, se toma independiente del paisaje futuro y la salida reanclada tiene esa misma ley. También se obtiene aquí por D01, estacionariedad de los gradientes de OSBD e (IB). En ambos casos $\operatorname{Var}(Y_a-Y_0)=2|a|$. La altura absoluta puede depender de la salida reanclada.

El cambio de media bajo peso $\exp(\theta\beta(b)-\theta^2|b|)$ añade $\theta k_b(x)$ a $\beta(x)$, con $k_b(x)=|b|+|x|-|b-x|$. Por continuidad se pasa de leyes gaussianas finitas a la trayectoria. Como $|k_b|\le2|b|$, todos los máximos perturbados con $|\theta|\le1$ permanecen en un compacto aleatorio y al tender $\theta$ a cero convergen al ganador $Z_a$. Los cocientes de diferencias se encierran entre los valores de $k_b$ en los dos ganadores. Derivar bajo el peso es lícito por Cauchy–Schwarz y los momentos gaussianos exponenciales. De aquí
$$
 \operatorname{Cov}(\beta(b),X_a)=\mathbb E k_b(Z_a)-k_b(a).
$$
Con $M=\mathbb E|\mathcal Z|$, $V=\operatorname{Var}X_0$ y $C_a=\operatorname{Cov}(X_0,X_a)$ se obtiene
$$
\begin{aligned}
 \operatorname{Cov}(\beta(a),X_0)&=|a|+M-\mathbb E|a-\mathcal Z|,\\
 \operatorname{Cov}(\beta(a),X_a)&=\mathbb E|a+\mathcal Z|-M-|a|,\\
 V-C_a&=2M+2|a|-\mathbb E(|a-\mathcal Z|+|a+\mathcal Z|).
\end{aligned}
$$
La última línea usa la varianza de $\beta(a)+X_a-X_0$. Para fijar $V$ hace falta decorrelación. N007 L60–72 con $D=|a|/4$ da copias de las secciones independientes entre sí y del browniano. Las corrientes localizadas usan incrementos en intervalos disjuntos y quedan truncadas a $[-D,D]$. Si $p_D\le C_j D^{-j}$ es la probabilidad de fallo por destino, el error en norma dos es a lo sumo $\|X_0\|_4p_D^{1/4}+D p_D^{1/2}$. En consecuencia $C_a\to0$. La identidad $|a-z|+|a+z|=2\max(|a|,|z|)$ da
$$
 V=2M,\qquad C_a=2\mathbb E[(|\mathcal Z|-|a|)^+],\qquad
 \operatorname{Var}Y_a=2\mathbb E|a+\mathcal Z|.
$$
Por escala, $\mathcal V(t,y)=2\mathbb E|y+t^{2/3}\mathcal Z|$, con $\partial_y^2\mathcal V=4\operatorname{Ley}(-t^{2/3}\mathcal Z)$ también para $t=0$. Para $s<t$, composición y reanclaje en $(s,x)$ dan a la diferencia de alturas la ley de $Y_\beta(t-s,y-x)$, pues el perfil reanclado es independiente del ambiente posterior. Cuando $s=t$ rige la ley de incrementos espaciales. Polarizar las tres varianzas da N262 L57–58.

En OSBD la corriente de esta cuenta, para $i_a=\lfloor\tau Ra\rfloor$ y $j_a=\lfloor cT+\tau Ra\rfloor$, es
$$
 X_{T,a}=
 \frac{h_{j_a}(T)-h_{i_a}(0)+r(j_a-i_a)-Tv(r)}{\sigma B}.
$$
La resta usa la fila inicial de la característica, que puede diferir de la fila final en orden $T$. D01 y D02 aplicados a la entrada y a la salida prueban la convergencia de las covarianzas. Para contrastar la ruta original, en V118 L78–98 el prefactor tras cambiar de unidades es $\chi n/(\sigma^2 R)$, con $n=\lceil(Tt)^{2/3}\rceil$. La esperanza del valor absoluto converge a $(\tau/t^{2/3})\mathbb E|y+t^{2/3}\mathcal Z|$ por D03 y el corrimiento de V276 L88. El producto da el mismo factor dos. La prueba anterior es independiente del error cuantitativo de V118.

## 4. Caminos con pérdida pequeña · D05

V276 L105–127, N262 L64–70. Para cada pareja fija, por N168 L37–48 y la hipótesis de pérdida, el premio centrado dividido por $B$ tiene piso ajustado en acceso. La probabilidad de fallo se anula y allí basta interpolar la recta. En la losa trasladada, N001 L73–79 aplicado a toda la trayectoria acota su diámetro transversal reescalado por una variable ajustada. Al quitar un intervalo $[u,v]$, (Tramo) con peso en la primera punta para el prefijo y en la última para el sufijo acota simultáneamente sus premios por arriba. Los tramos vacíos aportan cero. Los centros afines son aditivos, de modo que queda un piso ajustado común para el premio interior. En el tramo interior el peso espacial tiene control ajustado por el diámetro global. Despejar el descuento de (Trayectoria) da
$$
 \operatorname{osc}_{[u,v]} z_T \le W_T(v-u+T^{-1})^{1/3}
$$
para todos los intervalos, con $W_T$ ajustado. La interpolación lineal en malla de paso a lo sumo $1/T$ difiere en supremo a lo sumo en $2^{1/3}T^{-1/3}W_T$. La misma desigualdad da el módulo necesario para ajuste en el espacio continuo.

Para una partición determinista se asigna cada eventual marca en el corte al tramo que termina allí. Los óptimos entre posiciones sucesivas del camino suman al menos el premio realizado y a lo sumo el óptimo total. Al centrar y dividir por $\sigma B$ la brecha tiende a cero. A08 en compactos permite evaluar en posiciones aleatorias ajustadas sin introducir independencia. Pasando al límite y tomando una colección numerable densa de particiones se obtiene igualdad para todas, por continuidad. [DOV v7, (122) y teorema 12.1](https://arxiv.org/pdf/1812.00309v7#page=63) dan exactamente la geodésica única para ese par determinista. El mismo enunciado de unicidad figura en su teorema 1.7. Las igualdades numerables definen una relación boreliana, de modo que la ley condicional de los caminos dado el campo está determinada casi seguramente en toda lista finita. Para dos selecciones del mismo par la distancia entre ellas converge a cero en probabilidad.

## 5. Semirrecta, signos y separaciones · D06–D07

V290 L3–57, N262 L74–83. Al partir de $l$ y centrar respecto a $i$ se debe **sumar** $r(l-i)/(\sigma B)$. Con $z_l=(l-cTs)/(\tau R)$ es $\lambda_T(z_l-z_i)$, $\lambda_T=r\tau B/\sigma$. En cualquier compacto de $s<t$ la duración está separada de cero. Elegir un horizonte determinista que cubra todos los tiempos y trasladar su eje espacial a la característica da la cota de §1 con $x_i$ sustituido por $z_l$. Para $l\ge i$ se cumple
$$
 \lambda_T(z_l-z_i)\le (\lambda_T)^+(|z_l|+|z_i|).
$$
Basta un descuento mayor que $\sup_T(\lambda_T)^++1$ y el piso uniforme desde $i$. El límite superior $l\le j$ no afecta un compacto fijo de $z_l$ para $T$ grande porque $c(t-s)T$ domina a $R$ localmente en el interior.

Si $rB\to-\infty$, recortar primero y separar $z_l-z_i\ge\eta$ excluye tales orígenes con probabilidad tendiente a uno para cada $\eta>0$. En el resto, la ganancia está acotada por el módulo espacial del campo crudo, que se hace pequeño en probabilidad dejando bajar $\eta$. El orden permite cualquier dato entre la semilla y el plano, incluso elegido según los relojes. Para $c=(k-1)/T$ el centro es $Tv(r)-r(k-1)=TG(c)$. La conclusión uniforme de cuatro coordenadas es sobre el costo dividido por $\sigma B$. La frase final de V290 L76 sobre costos microscópicos cita V324 L159–176, que trata un inicio fijo y una ventana de destinos a una duración fija. No se requiere esa afirmación para D06 ni se debe extender su alcance a todos los reinicios.

Si $rB$ converge a un real, la compacidad interior fuerza $0\in K$ y la continuidad da $\lambda_T\to\lambda$. En la base recortada los puntos de la malla a partir de $z_i$ aproximan el intervalo desde $x$ con error $O(R^{-1})$, eligiendo el extremo superior mayor que todos los $x$ del compacto. El módulo de continuidad y el recorte prueban la convergencia conjunta con la semilla al campo
$$
 P_\lambda(x,s;y,t)=\sup_{z\ge x}\{\mathcal L(z,s;y,t)+\lambda(z-x)\}.
$$
Se trata del mismo paisaje en las dos variables aleatorias al estudiar la ganancia.

V290 L60–74, N262 L84–86. Para D07 se supone $0\in I$. Tras trasladar en $x_T$, D01 y §1 en $r=0$ sitúan todos los inicios ganadores del plano bilateral dentro de $x_T+[-MR,MR]$ con probabilidad arbitrariamente alta en el compacto de observaciones. Si $x_T/R\to+\infty$, esta ventana está en la semirrecta. Los caminos sólo avanzan hacia la derecha y los dos máximos coinciden **exactamente** en ese evento. La convergencia es con centro $Tt\,v(0)$ y divisor $\sigma_0 B$. No hace falta una hipótesis de dirección interior para el cociente de la fila absoluta y $T$.

Para una lista finita de interceptos deterministas con distancias mutuas $\gg R$ hay que separar también los recorridos. El premio del ganador tiene piso uniforme ajustado por el competidor $x_T$, y (Trayectoria) da para todos los ganadores un control ajustado de la oscilación en el marco trasladado. Por tanto se puede restringir cada evolución al tubo determinista $|i-x_T-c_0 u|\le MR$ en tiempo físico $u$, ampliando el compacto para interpolar. En ausencia de un camino restringido se usa un valor auxiliar fijo. Con $M$ fijo, para $T$ grande las restricciones leen conjuntos disjuntos de marcas, incluidos los cobros de llegada. Son independientes por independencia de las medidas de Poisson en conjuntos disjuntos. El error de sustituir las ventanas en un test acotado es a lo sumo dos veces su norma por la suma de probabilidades de fallo. Tomar límite superior en $T$ y luego $M\to\infty$ da independencia en el límite. Se evita apelar a la versión para marcos generales de V278 L55–69.

## 6. Dos consecuencias adicionales para contrastar la transición

Propongo estas deducciones para una segunda lectura. No intervienen en los veredictos D01–D07.

**Perfil crítico a duración fija.** Sea $d=t-s>0$ y $a=(y-x+\lambda d/2)/d^{2/3}$. Por [DOV v7, lema 10.2(4)](https://arxiv.org/pdf/1812.00309v7#page=54), con cizalla $\lambda/2$, se tiene en ley de campos
$$
 P_\lambda(x,s;y,t)\ \overset{\rm ley}=
 P_0(x+\lambda s/2,s;y+\lambda t/2,t)+\lambda(y-x)+\lambda^2d/4 .
$$
En efecto la compensación de la cizalla es $\lambda(y-z)+\lambda^2d/4$, que al sumarle la inclinación cancela el término en $z$. Para $x,s,t$ fijos, por traslación, escala, la correspondencia de §2 y [MQR v3, p. 26, fórmula inmediatamente posterior a (4.15)](https://arxiv.org/pdf/1701.00018v3#page=26), como proceso en $y$,
$$
 P_\lambda(x,s;y,t)\ \overset{\rm ley}=
 d^{1/3}\left[\mathcal A_{2\to1}(a)-(\min(0,a))^2\right]
       +\lambda(y-x)+\lambda^2d/4 .
$$
Como comprobación puntual, tras reflejar la sección de origen variable se completa el cuadrado en el supremo y se obtiene el máximo de $\mathcal A_2(u)-u^2$ en $u\le a$. [Quastel–Remenik v3, teorema 1](https://arxiv.org/pdf/1111.2565v3#page=5) confirma el signo de la corrección. Esta última cita es sólo de una marginal. Para restar la semilla en la misma realización debe conservarse la representación conjunta por el paisaje.

**Qué falla al seguir un rayo más rápido que el plano.** Si $r_T\in K\Subset I$ y $r_TB\to+\infty$, entonces $0\in I$ y $(c_T-c_0)B\to+\infty$ por (CU) en la envolvente con cero. Para tiempos positivos fijos distintos $t_i$ tomar
$$
 x_T^i=\lfloor c_T Tt_i\rfloor-\lfloor c_0 Tt_i\rfloor .
$$
Los interceptos y sus separaciones, divididos por $R$, tienden a $+\infty$. D07 aplicado a esta lista da en el rayo $j_i=\lfloor c_T Tt_i\rfloor$, con centro $Tt_i v(0)$ y divisor $\sigma_0B$, alturas límite independientes de leyes $t_i^{1/3}Y_0^{\rm pl}$ donde $Y_0^{\rm pl}$ tiene función de distribución $F_{\rm GOE}(4^{1/3}u)$. En particular, en este rayo cualquier interpolación que aproxime los valores puntuales en probabilidad carece de ajuste en $C([d,D])$ si $0<d<D$. Un límite continuo exigiría convergencia en probabilidad de su valor en $t_n\to t$ al de $t$, incompatible con las leyes independientes no degeneradas de cada par. Esto delimita por qué el intercepto de D07 se mantiene fijo al variar el tiempo dentro de cada ventana.

Usar allí el centro de semilla tampoco daría un límite finito. Se tiene
$$
 v(0)-G(c_T)=\int_0^{r_T} u\,v''(u)\,du \ge \kappa r_T^2/2 .
$$
La corrección positiva tras dividir por $B$ diverge al menos a orden $(r_TB)^2$ en un tiempo positivo fijo, y el piso de la fila cuesta sólo $O(1)$ antes de dividir. Ninguno de estos argumentos demuestra que existan precios interiores positivos.

## Versiones consultadas

Huella SHA-256 recalculada de los archivos locales. Los horarios corresponden a la última modificación local de cada fuente, UTC−03. Las referencias externas se identifican por revisión arXiv fija y ubicación en el cuerpo del informe. Consulté NQR 2002.02922v3, MQR 1701.00018v3, DOV 1812.00309v7, QR 1111.2565v3, CFS 1611.06690v3, DZ 2412.13032v3 y BSS 2203.13242v8.

| Clave | Archivo | Fecha y hora | SHA-256 |
|---|---|---|---|
| N262 | [OTROS_DATOS.md](../OTROS_DATOS.md) | 2026-12-15 02:20:43 | `912e12aaa70a05704dfb05dae48d4679e45f7e1f86d4e3d9de361ef39d77e87d` |
| V276 | [consecuencias.md](../../objetivo_2/paisaje/consecuencias.md) | 2026-12-13 21:14:46 | `75e925175f94d20005dd43ad8160bb9174692acdfb6a5b15545bde225f2922f3` |
| V290 | [transicion.md](../../objetivo_2/paisaje/transicion.md) | 2026-12-13 20:59:37 | `64851188be659d32b379400802ce77146f072261fe64c08258744ce3a710c31e` |
| 78 | [78_otros.txt](../datos/78_otros.txt) | 2026-12-15 02:21:02 | `7887029393da0883c71e343205adb0560a6add55a3a0c616f601e5d9e54442e9` |
| N233 | [76_conclusion.md](../prueba/76_conclusion.md) | 2026-12-15 00:52:20 | `bb6651588ec38893bf2428ca4918501cb97940c3a4e8987c2dc46ace304dfd3a` |
| N156 | [74_osbd.md](../prueba/74_osbd.md) | 2026-12-14 22:45:07 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| N151 | [55_cocientes.md](../prueba/55_cocientes.md) | 2026-12-14 22:39:09 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| N168 | [61_conversion.md](../prueba/61_conversion.md) | 2026-12-14 23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| N241 | [53_browniano.md](../prueba/53_browniano.md) | 2026-12-15 01:09:01 | `e844e540da3eb6b29d5d7192086c9dc87d614e892a2d669f0001f89542b13726` |
| N001 | [60_compacidad.md](../prueba/60_compacidad.md) | 2026-12-14 18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| N007 | [75_tubos.md](../prueba/75_tubos.md) | 2026-12-14 18:24:02 | `b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863` |
| N232 | [73_referencia.md](../prueba/73_referencia.md) | 2026-12-15 00:52:20 | `7310862c0d6d271d44b049e97c1c35a2ff049d36751b67c69d1349f831d27a68` |
| V118 | [corrientes.md](../../objetivo_2/corrientes.md) | 2026-12-13 19:15:19 | `134383742cee1f5e960a2661840a750ed114d522f56204cbfb087affcdd9e6e0` |
| V278 | [direcciones.md](../../objetivo_2/paisaje/direcciones.md) | 2026-12-13 20:52:14 | `6eceb9c483ea2ac29981730e7202c3abe67043ecc4339458a648b3469c2bf420` |
| V324 | [semirrecta.md](../../objetivo_2/semirrecta.md) | 2026-12-13 20:58:28 | `fac7f6be418a0136c261976047815c042b8b6f3aa5f1e00826c984ce974857c4` |
| V412 | [OSBD_integrabilidad_bulk.md](../../../notas/A/OSBD_integrabilidad_bulk.md) | 2026-12-12 18:36:08 | `0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197` |
