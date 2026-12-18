# Revisión C · Intercambio de intervalos temporales

15 de diciembre de 2026, Santiago de Chile.

**Dictamen.** No encontré una implicación injustificada en el intercambio del Teorema 47.1. La conclusión que verifico es la identidad conjunta de la proposición de §48 para la lista inicial completa de brownianos y las $k$ alturas. El argumento usa la estimación de §47 para la cercanía a un punto de aumento. Delimito abajo qué parte de esa estimación hace falta. No uso la caracterización de Dauvergne y Zhang ni resultados de deposición.

Revisé [§47](../../prueba_kpz/desarrollo/sections/47_horizon.tex), [§48, líneas 1–213](../../prueba_kpz/desarrollo/sections/48_joint.tex) y la deducción de las envolventes a partir del control por cuadrados de [§41, líneas 66–96](../../prueba_kpz/desarrollo/sections/41_fields.tex). Las referencias a líneas corresponden a la copia de desarrollo.

## 1. Qué se puede deducir de una sola entrada

La aproximación racional vale para cada lista finita de argumentos deterministas. La continuidad y la separabilidad permiten pasar a leyes de funciones y conservan la independencia de las hojas consecutivas mediante productos de pruebas acotadas continuas. Para la desigualdad triangular se toma primero la intersección numerable. Una espiga da una fila completa. Las espigas de alturas $-b_j$ en $x_j$ dan el evento conjunto $A(x_j,s;y,t)\le b_j$ para todos los $j$ al comparar la salida en $y$ con cero. Esto determina la ley de una columna.

En un corte determinista la fila entrante y la columna saliente son independientes. Por lo tanto, el supremo de sus sumas tiene la misma ley que el valor directo. La desigualdad triangular lo acota por ese valor. Hay igualdad casi segura. La envolvente parabólica confina los maximizadores uniformemente sobre compactos de extremos, de modo que la igualdad en extremos racionales se extiende a todos los extremos para esos tiempos. Con esto se puede componer sobre un perfil aleatorio y permutar los dos supremos sin seleccionar un maximizador aleatorio. Basta una familia finita de cortes en cada comparación.

Para un perfil continuo $h$ de crecimiento a lo sumo lineal, la salida $Ph$ se obtiene tomando espigas con las alturas de $h$ en conjuntos finitos crecientes cuya unión es densa. El límite es finito por la envolvente y continuo en destino por localización en compactos. Así se obtiene la ley del **proceso completo** $Ph$ para cada $h$ fijo. El mapa conjunto de la hoja y la entrada es medible en las realizaciones admisibles, pues en los destinos racionales basta tomar supremos sobre orígenes racionales. Las cotas de crecimiento pueden imponerse con constantes enteras y pruebas en racionales. Estos hechos permiten integrar respecto de una entrada independiente sin elegir un conjunto de probabilidad uno común a todos los perfiles.

Para la referencia, [Dauvergne, Ortmann y Virág, definición 10.1 y lemas 10.2 y 10.4, versión 7](https://arxiv.org/pdf/1812.00309v7#page=53) dan la independencia entre intervalos abiertos disjuntos, la composición y las simetrías, y el control de incrementos usado con tiempos $0,1$. Estos tiempos son diádicos. Para incrementos espaciales no nulos se puede enviar a infinito el parámetro del término temporal, pues la diferencia temporal es cero. El control por cuadrados se transfiere por incrementos en una coordenada a la vez y encadenamiento. La envolvente con ancla determinista se sigue sumando sobre cuadrados con momentos de orden mayor que ocho. Ninguno de estos usos requiere estacionariedad espacial de $A$.

## 2. Información disponible en cada intercambio

Se muestrean $A,R,B$ bajo la ley producto de los dos campos y la lista browniana inicial. Fijados $0\le s<t\le1-\gamma$, escribo

$$
\mathcal E=\sigma(B,R_{0,s},A_{t,1}),\qquad
P_A=A_{s,t},\qquad P_R=R_{s,t}.
$$

Si $s=0$, el primer operador es la identidad determinista. La independencia temporal en cada campo y el producto entre campos implican

$$
\mathcal L((P_A,P_R)\mid\mathcal E)
=\mathcal L(P_A)\otimes\mathcal L(P_R).
$$

En particular, la información exterior no incluye ninguna hoja que atraviese $(s,t)$. Incluir $A_{s,1}$ o $R_{0,t}$ en el condicionamiento invalidaría esta justificación.

Las cantidades $H_i=R_{0,s}U_i$, $G_i(z)=A(z,t;y_i,1)$, $m_i=\max(H_i+G_i)$ y $\psi(B)$ son exteriores. Para cada $i$, por composición,

$$
X_i(s)=V_i(P_A),\qquad X_i(t)=V_i(P_R),\qquad
V_i(P)=\sup_z\{(PH_i)(z)+G_i(z)\}.
$$

Fijado el exterior, se integra la función de una única salida $PH_i$ contra su ley. En consecuencia, $V_i(P_A)$ y $V_i(P_R)$ tienen la misma ley condicional **para cada índice por separado**. La correlación de $H_i$ con $B$ se conserva. Tampoco hace falta independencia entre columnas $G_i$.

La [invariancia del horizonte de Busani, Seppäläinen y Sorensen, teorema 2.1, versión 8](https://arxiv.org/pdf/2203.13242v8#page=7) se aplica a la lista reanclada al tiempo $s$ bajo la ley sin condicionar en $B$. La representación y los parámetros coinciden con [la definición D.1 y la observación D.2 de ese trabajo](https://arxiv.org/pdf/2203.13242v8#page=63) al tomar $\xi_i=a_i/2$. Pasar a la lista finita es lícito por igualdad de su ley inicial y por independencia de $R$. Para $s=0$ ya se tiene la lista inicial. Ninguna parte de esta aplicación afirma invariancia después de fijar $B$.

## 3. Dos eventos con papeles distintos

Denoto por $J$ la incompatibilidad definida en las líneas 124–139. El evento $\operatorname{dist}(I,E_i)\le q$ equivale a que el máximo de $H_i+G_i$ sobre la celda ampliada en $q$ alcance $m_i-\alpha$ o más. La oscilación de $H_k-H_i$ se mide en la celda original. Por ello $J\in\mathcal E$. Ambas condiciones sobreviven a restar a cada perfil su propio nivel en cero.

El único aporte requerido del lema de aumento en §47 es la cota incondicional $\mathbb P(J)\le C_\gamma\lambda^{9/10}$, obtenida uniendo los pares $i,k$. Su hipótesis de independencia vale porque cada par reanclado depende de $(B,R_{0,s})$ y la columna correspondiente depende de $A_{t,1}$. Las distintas parejas pueden compartir todo el azar. Para $k=1$ el evento es vacío.

Sea $F_P$ el éxito de la localización para $P$ en las líneas 55–114. En general $F_P$ depende de la hoja intermedia. Se necesita únicamente $\mathbb P(F_P^c)=O_{N,\gamma}(\lambda^N)$ para cada $N$, sin acotar esta probabilidad condicionalmente en $\mathcal E$. La malla de lado $\lambda$ requiere $O((L/\lambda)^2)$ cuadrados. Los momentos de todos los órdenes de la envolvente unitaria y el control browniano en intervalos dobles absorben este costo al usar $u=\lambda^{-1/1000}$. Para $|x-z|=b\lambda$ la penalidad dividida por $\sqrt\lambda$ es $b^2$, frente a un error superior $(2+b)u$. Comparando con la oferta en $x=z$ se excluye $b>u^3$ y se obtiene un error de altura $O(\sqrt\lambda\,u^2)<\alpha/3$ para todo $|z|\le L$.

En $J^c\cap F_P$, para $z\in E_i$ toda celda que toque el segmento desde $z$ hasta cualquier $x$ con $|x-z|\le q$ queda incluida en la prueba. La continuidad en los extremos comunes iguala las constantes de $H_k-H_i$ a lo largo del segmento. Esto vale para los orígenes óptimos de **ambos** perfiles. Sus incrementos $PH_i-H_i$ y $PH_k-H_k$ coinciden allí. Aun si $E_i$ es disconexo basta la igualdad local. Fuera de $E_i$ la pérdida de al menos $\alpha$ domina dos errores menores que $\alpha/3$. Se sigue que $V(P)=\widetilde V(P)$, siendo

$$
\widetilde V_i(P)=\max_{|z|\le L}
\{H_i(z)+G_i(z)+(PH_k)(z)-H_k(z)\}.
$$

Este último vector está definido en todo el espacio y, dado el exterior, usa sólo el proceso $PH_k$. Sus leyes condicionales coinciden para ambas hojas. Por eso la comparación con peso $\psi(B)1_{J^c}$ cuesta a lo sumo $2\sum_P\mathbb P(F_P^c)$ para las pruebas normalizadas. Aquí se retiró la condición $F_P$ antes de usar la igualdad en ley.

## 4. Cancelación y suma de errores

En $J$ se desarrolla $\varphi$ alrededor de $m$. Para cada $i$ se tiene exactamente

$$
\mathbb E\big[\psi(B)1_J\,\partial_i\varphi(m)
\,\big(V_i(P_A)-V_i(P_R)\big)\big]=0.
$$

El coeficiente es exterior y acotado. La integrabilidad se sigue de las líneas 61–75. En efecto, tras restar $H_i(0)$, evaluar en cero da una cota inferior y la forma cuadrática $(x-z)^2+(z-y_i)^2$ absorbe los términos de crecimiento de orden a lo sumo uno para la superior. El nivel $H_i(0)$ se controla a su vez aplicando la envolvente de duración $s\le1$ al perfil inicial, o vale cero cuando $s=0$. Se obtienen cuartos momentos uniformes en los cortes deterministas considerados, con $\gamma$ y la lista fijos.

Para el resto de Taylor $\mathcal R(P)$ se deduce

$$
\mathbb E[1_J|\mathcal R(P)|]\le C_k\left(
\alpha^2\mathbb P(J)+
\left\|\max_i|V_i(P)-m_i|\right\|_4^2
\mathbb P(F_P^c)^{1/2}\right).
$$

La desigualdad usa $1_{J\cap F_P}\le 1_J$ y Cauchy–Schwarz en $F_P^c$. Sólo en este paso del desarrollo se introduce $F_P$. Truncar antes el término lineal requeriría una justificación adicional.

Con $\lambda=d^{2/3}$ y $\alpha=\lambda^{0.496}$, el primer término cuesta $O_\gamma(\lambda^{1.892})$ y se puede tomar $N=4$ para el segundo. Una cota lineal en $\alpha$ daría sólo $1.396$ en el exponente. Para $d=(1-\gamma)/n$, las diferencias de las esperanzas de $\psi(B)\varphi(X(jd))$ telescopan en $n=(1-\gamma)\lambda^{-3/2}$ pasos. El resultado es $O_\gamma(\lambda^{0.392})$, suficiente para la cota redondeada del texto. De hecho, bastaría $\mathbb P(J)=o_\gamma(\lambda^{0.508})$ uniformemente en los cortes, pues $3/2-2(0.496)=0.508$. Los exteriores de pasos distintos pueden solaparse. La suma no requiere independencia entre ellos ni que formen una filtración.

Al hacer primero $n\to\infty$ queda el último intervalo. Para $H_i=R_{0,1-\gamma}U_i$ y $P$ una de las dos hojas finales, defino

$$
\beta_i^\gamma(r)=\gamma^{-1/3}
[H_i(y_i+\gamma^{2/3}r)-H_i(y_i)],\qquad
K_i^\gamma(r)=\gamma^{-1/3}P(y_i+\gamma^{2/3}r;y_i).
$$

El primer proceso es browniano bilateral de varianza dos y deriva $a_i\gamma^{1/3}$, independiente de la hoja final por la independencia temporal o entre campos. La envolvente unitaria centrada en el destino da $|K_i^\gamma(r)+r^2|\le V(1+|r|)^{1/4}$, con momentos uniformes del control. Así, $\sup_r(\beta_i^\gamma(r)+K_i^\gamma(r))$ tiene primer momento absoluto uniformemente acotado por comparación con $r=0$ y dominación cuadrática. En unidades originales ambas salidas difieren de $H_i(y_i)$ en $L^1$ a lo sumo $C\gamma^{1/3}$. Las derivadas acotadas de $\varphi$ y $|\psi|\le1$ permiten enviar $\gamma$ a cero. Esta comparación tampoco requiere independencia de $\beta_i^\gamma$ respecto de $\psi(B)$.

Tomando indicadores borelianos en $B$ y senos y cosenos reescalados en las alturas se obtiene la identidad conjunta. Se puede entonces ponderar por una densidad integrable de $B$ mediante truncación. La identidad exacta precede a esa ponderación. Los controles son uniformes en los cortes para $\gamma$ fijo y listas finitas fijas. No se deduce una tasa uniforme respecto de la trayectoria browniana condicionada.

## 5. Intento de refutación con dos hojas continuas

La siguiente construcción refuta el paso hipotético de la ley de salida de una entrada a la ley conjunta de una hoja aislada. Permite precisar por qué se necesita el intercambio temporal.

Sean $f_0,f_1$ suaves entre cero y uno, con $f_j(j)=1$ y soporte en $[j-1/10,j+1/10]$. Para dos bits $e,e'$ sea

$$
K_{e,e'}(x,y)=-(x-y)^2+
\delta\big[e f_0(x)f_1(y)+e'f_1(x)f_0(y)\big].
$$

Elijo $0<\delta<0.64$ tan pequeño que la derivada mixta sea positiva en todas las hojas. Esto es posible porque la derivada mixta de la base es dos y las perturbaciones tienen derivadas acotadas. Se cumple así la desigualdad estricta de Monge para extremos distintos.

Para una entrada determinista $h$ con salidas finitas, si ambos términos pudieran mejorar estrictamente la salida de base, habría $x_j,y_j$ en los respectivos soportes tales que las ofertas cruzadas en $(x_0,y_1)$ y $(x_1,y_0)$, cada una mejorada a lo sumo en $\delta$, superarían las ofertas de base para los mismos destinos desde $x_1$ y $x_0$, respectivamente. Sumando se cancelarían las alturas y resultaría

$$
2(x_1-x_0)(y_1-y_0)<2\delta.
$$

El lado izquierdo es al menos $2(0.8)^2$. La contradicción vale incluso si se consideraron las mejoras en realizaciones distintas. Por lo tanto, para cada $h$ toda la salida depende a lo sumo de uno de los dos bits. La entrada fija cuál puede influir. El argumento también se aplica a espigas. Si $b$ es uniforme en $\{0,1\}$, las leyes $(e,e')=(b,b)$ y $(e,e')=(b,1-b)$ producen la misma ley de salida para cada entrada. Sin embargo, la pareja de evaluaciones en $(0,1)$ y $(1,0)$ distingue las leyes de las hojas.

Este ejemplo carece de la estructura temporal y de la ley de referencia del Teorema 47.1. La prueba auditada evita exactamente ese atajo al usar $\widetilde V$ en $J^c$ y cancelar por separado los términos de primer orden en $J$.

**Alcance.** Verifiqué la aplicación del lema de aumento y los condicionamientos que permiten emplearlo. La demostración interna de su exponente, la concentración posterior por perturbación de la lista y la aplicación a un modelo de crecimiento quedan fuera de este dictamen.
