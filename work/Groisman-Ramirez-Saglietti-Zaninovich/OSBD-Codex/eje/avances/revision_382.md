# Revisión independiente de [382] · Dos barreras con fase y dirección variables

**15 de diciembre de 2026. Dictamen favorable para la versión precisada.** Verifiqué [382, §§1–6](382_comparacion_de_masas_de_barreras_con_fase_y_direccion_variables.md) `94fe0cb3cc1559c9e6a488e3e9dee9747dfc22e905067722f77a1cdd6dc21660`. Considero justificada (1) para las masas integradas en el nivel, con relojes ordinarios, núcleo crudo, entrada browniana independiente de varianza dos y listas deterministas finitas de cardinalidad arbitraria. No encuentro una brecha pendiente. Los supremos sobre listas, fase y dirección son exteriores a las esperanzas. La estimación no da por sí sola una tasa para una entrada prescrita o seleccionada con los relojes.

La versión cotejada precisa el dato verdadero de cambio en §3, las instrucciones borelianas comunes y la finitud de las particiones o listas con los valores propios de frontera en §4. Las precisiones resuelven las dudas de alcance. En el uso de N292.114 los parámetros externos se fijan **iguales** en las dos orientaciones, o se integran con una ley común independiente conjuntamente de perfiles y ruidos. Es exactamente la situación al fijar las formas y los desplazamientos en (4).

## 1. Insumos y alcance

Cotejé los siguientes textos. Las huellas abreviadas son prefijos SHA-256.

* [381, (1)–(4) y §§2, 4, 5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) `83d506387d026a6a`, con [revisión de 381](revision_381.md) `f181b67373ce754b`, [361, (1)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) `d9cb2f87a2dffe77` y [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md) `a4f395a2b61a147b`. Uso la versión para toda dirección de [381], incluido su complemento en compactos interiores, el piso sólo en la estimación diagonal y el costo de falta de acceso en duración física.
* [289, §§1, 3, 4](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) `9b4c417df89128ae` y [290, (2) y §3](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) `4fbb368284592d60`. La entrada de referencia de [289] se verifica por una sucesión testigo con $K=\ell=M^2$ en [209, (1)–(2)](209_campo_en_tiempos_fisicos.md) `a5a137f18955c4ec`, dentro del rango de [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md) `05b957ece069efd0`. Así se obtienen la parábola, el equilibrio exacto y los tubos del paisaje sin identificar primero el campo finito del presente régimen. La adjunción con el nivel se usa sólo en la referencia.
* [N286, 7–79](../../avances/auditoria_kpz/alternativas/hueco_browniano.md) `56e2e46c6a93ba2f`, [N292, 3–125](../../avances/auditoria_kpz/alternativas/finito_visitas.md) `51eec92702830f94`, [N293, §§1–4](../../avances/auditoria_kpz/alternativas/finito_barreras.md) `2b3b6fbb61577c13` y [N294, §§6–10](../../avances/auditoria_kpz/lecturas/finito_entrada.md) `f4a2b40d40cc9950`. En la consulta de [DEPENDENCIAS](../../avances/auditoria_kpz/DEPENDENCIAS.md) `93360f01eb8804ca` el inventario ya tiene otra huella que la citada en [382]. LH1 y LF3–6 siguen verificados, con las mismas versiones de los tres originales. Los aplico tras comprobar las implicaciones y sustituir los controles específicos del compacto interior.

En [381, §5] se resta a ambas filas del paso el entero $\lfloor\theta+Ks\rfloor$. Quedan la fase $\{\theta+Ks\}$, el avance nominal $S=Kd$, las posiciones en unidades $\lambda=d^{2/3}$ y las alturas en unidades $\sqrt\lambda$. El precio se cobra en el avance **real**. Se tiene $\lambda\Delta=h_K$, con $\Delta=(\omega S^{2/3})^{-1}$, y
$$
       h_K/q=\lambda^{0.01}/(\omega S^{2/3}).
$$
El piso de $\omega$ es uniforme para $0<c\le c_0<1$. La fase puede variar en cada uso y la traslación de una ventana puede ser arbitraria. Error rápido significa que para cada precisión $l^{-D}$, $l=\lambda^{-1}$, basta exigir $S\ge l^{a_D}$ con $a_D$ fijo. No autoriza pagar factores arbitrarios en $M$, $S$ o número de espigas.

## 2. De la corriente a los dos huecos

Para la referencia, [289, (2)] sumado en cajas tras trasladar el destino a cero da un error $Z(1+|x|+|y|)^{1/4}$ respecto de la parábola. El incremento de la entrada en una ventana unitaria de llegadas cuesta a lo sumo $2|x-y|+Z'(1+|x-y|)^{3/4}$ para cualquier deriva de Lipschitz dos. Comparando con el premio diagonal se dominan por polinomios de $Z,Z'$ la corriente y el radio de orígenes de pérdida a lo sumo uno. Esto da la localización de origen a deriva recortada. Para separar grupos a deriva nula uso (4) de [289], que proporciona todos los auxiliares para una lista a la vez, conjuntamente independientes de la entrada. En OSBD ambas operaciones están en [381, §2].

Los momentos de orden fijo de las corrientes y de los incrementos de longitud polinómica son polinómicos en $l$. A ese grado se puede trasladar el centro de $H_L$ por [381, §4], que cubre los momentos mixtos de corrientes e incrementos de entrada. Para sustituir $L$ por $L/8$ se recorta sólo el origen y se proyecta la corriente. Los incrementos de entrada exteriores son independientes del núcleo completo y de los interiores, e integran su inclinación normalizada a uno. El error al reponer la corriente es rápido, por coincidencia salvo fallo y Hölder en cada coeficiente. Para sustituir **la ley de salida** por la de entrada se emplean únicamente funciones de los incrementos de la misma salida.

La inclinación real $T_L(u,u)$ convierte la entrada en $\beta(x)+2u\max(-L,\min(L,x))$ conservando los puentes. Dentro de $[-L,L]$ coincide con la entrada de deriva global. El costo de recortar el origen es rápido bajo ambas leyes, pues las dos derivas cumplen la misma cota Lipschitz. De ahí $\sup_{|u|\le1}|m_L(u)-u^2|\simeq0$. El incremento total menos $4Lu$ es normal centrado de varianza $4L$ en la ley inclinada. La derivada de orden $j$ de la densidad dividida por ésta tiene segunda norma $\sqrt{j!}(4L)^{j/2}$ por la identidad de Hermite. Con el segundo momento de la corriente bajo esa misma ley se obtiene, para $L\le l^r$, un costo de recuperación de la derivada en cero acotado por
$$
 C_j l^{-b+r(j+1)/2}
       +2^j l^{jb}\sup_{|u|\le1}|m_L(u)-u^2|.
$$
Se elige $b$ tras fijar $j,r$ y la precisión, luego la precisión requerida en valores. La diferenciación a $L$ fijo es legítima por los momentos y la integrabilidad de las exponenciales gaussianas. El resultado es la identidad formal diagonal, sin inferir convergencia de una serie de la corriente.

Al colocar parámetros $p_i$ en intervalos contiguos, el extremo $x_i$ lleva $(p_i-p_{i+1})X(x_i)$ en el exponente, con ceros exteriores. Los centros a $8L$ permiten tubos de radio $L$ e incrementos interiores disjuntos. Los trozos restantes de las inclinaciones se integran a uno. En los dos usos se obtiene
$$
 J_L(0,p)J_L(p,0)\simeq1,\qquad
 J_L(0,p)J_L(p,r)J_L(r,0)\simeq1.
$$
El término constante uno permite dividir a grado fijo con pérdidas polinómicas. Resulta $J_L(p,r)\simeq D_L(p)/D_L(r)$. Como $H_L(p,r;0)=1$, derivar en $p$ sobre la diagonal da $D'_L/D_L\simeq u^2$. El signo cúbico en $J_L$ es positivo para el primer parámetro.

Para (2), la lista ampliada incluye $a-L,b+L$. La inclinación normalizada en la salida multiplicada por $\phi(W)$ tiene media $\simeq\mathbb E\phi(W_0)$ por [381, §4] e independencia de incrementos brownianos en los tres intervalos. Con radio $L/8$ se separan los dos grupos exteriores y el central. En cada factor se pueden completar independientemente las partes que faltan de las inclinaciones de entrada, de media uno, y reponer la corriente verdadera por coincidencia salvo fallo. Los exteriores aportan $J_L(0,u)J_L(w,0)\simeq e^{(-u^3+w^3)/3}$. El factor central es el miembro izquierdo de (2) multiplicado por $e^{-L(u^2+w^2)}$. Al despejar se invierte el signo de los cúbicos exteriores, también para $a=b$.

## 3. Suavizado, lista común y decisiones

Con $Q=L^2$, $D=L/8$, basta cualquier acoplamiento de tubos de una lista que incluya los puntos centrales. Al volver a localizar sólo esos puntos se paga por coincidencia con los datos verdaderos, sin necesidad de prolongar el acoplamiento de la lista ampliada de (2). Cada corriente localizada tiene momentos uniformes de orden $j$ porque, además del momento verdadero, basta pagar $D^j C_kD^{-k}$ con $k>j$. Los dos escalares cortos tienen momentos absolutos de orden $j$ acotados por $C_j L^{j/2}$. Los incrementos de extensión en $[a-Q,a-L]$ y $[b+L,b+Q]$ son independientes de la terna corta localizada. Se usan diferencias de niveles y auxiliares independientes de todo el browniano, incluso si el ancla cae en uno de esos intervalos.

En el producto de prueba tomo dos copias independientes del primer escalar corto verdadero de la referencia en cero, cambio el signo a la segunda y las independizo del centro browniano. Por (2) unitaria sus momentos producen el factor de (2) a error rápido. Las derivadas de orden $i$ de la densidad conjunta de las extensiones normales tienen norma $L^1$ acotada por $C_iQ^{-i/2}$. Taylor en las dos traslaciones hasta orden $j-1$ deja costo medio a lo sumo $C_jQ^{-j/2}L^{j/2}=C_jQ^{-j/4}$ en ambas leyes. Para un test boreliano de módulo uno, el test central de cada coeficiente tiene constante Lipschitz a lo sumo
$$
 2 C_iQ^{-i/2}(|\mathcal Y|-1)/\varepsilon ,
$$
por telescopio de las densidades uniformes trasladadas de los incrementos consecutivos. Así (2) se aplica a los finitos términos tras elegir $j$. Queda (3) en variación total, con dos escalares sin ruido añadido y centro suavizado, incluso vacío. Un argumento directo de variación total para el perfil escalonado sin suavizar no estaría justificado.

En §3, integrar primero en $w$ con Jacobiano absoluto uno hace que su ley normalizada sea uniforme e independiente de todos los demás datos. Si $Y_d$ denota la salida de la losa respectiva, las parejas son
$$
 \begin{aligned}
  &(w+\beta_d-\beta_d(x_0),\,w+Y_d-\beta_d(x_0)),\\
  &(w-Y_d+Y_d(x_0),\,w-\beta_d+Y_d(x_0)).
 \end{aligned}
$$
La sustitución localizada incluye $Y_d(x_0)$ en las dos apariciones inversas y deja $w$ igual. Los cambios entregan diferencias verdaderas que se suman al nivel presentado. Por tanto el error acumulado es a lo sumo $C\lambda^{-10.01}\lambda^{30.5}=C\lambda^{20.49}$. Las instrucciones se aplican a datos presentados, incluyendo al decidir el retorno.

Para una visita fija de la salida entre $a_0,b_0$ en coordenadas totales, los datos incluyen los dos cambios por celdas de longitud $q=\lambda Q$ cuando existen. Se usan incrementos contenidos en $[a_0-q,b_0+q]$ y centros auxiliares en $[a_0,b_0]$. El prefijo y el sufijo usan incrementos con interiores disjuntos de los anteriores y centros a distancia al menos $2q$. Se cumple $2\lambda D<q$. Al inicio inverso o en una parada se omite el grupo que falta y se proyecta (3). Esto cubre las dos omisiones juntas, los cambios consecutivos y la visita a un único punto. En la inversa se entra a $-Y_d$ desde $-\beta_d$ con primer escalar negado y se vuelve con el segundo negado. Por simetría del centro con ruido, en ambas orientaciones el cambio de $h$ a $h'$ usa la ley de $\sqrt\lambda Z$ para $Z\sim\rho_Q$, y el opuesto la de $-\sqrt\lambda Z$, con muestras independientes en el intermediario.

Hay independencia para itinerarios **fijados antes** de imponer las decisiones. Para cada prefijo numérico se restringe la ley de la terna al evento de cada final posible sin dividir por su probabilidad. El dato de retorno se entrega después de decidirlo. Las restricciones son comunes y borelianas, y su suma define un núcleo de probabilidad porque todas las proyecciones se leen en una misma lista localizada. Por factorización a itinerario fijo, seguida de los indicadores de decisión, la composición reproduce la ley adaptada. La contracción de variación total da, en cada orientación frente al intermediario, la cota de N292.125
$$
 C_j H D^{-j}+2(N+1)(N+2)\epsilon_l,
 \qquad H=O(l^{10.01}),\quad N=2\lceil L_0/q\rceil=O(l),
$$
con $\epsilon_l$ el error uniforme por terna. No se suma sobre itinerarios completos. Permitir que una instrucción externa mezclara perfiles y ruidos aun conservando independencia marginal invalidaría el argumento, como en N294, §7.

## 4. Certificación y dos contactos

Las formas se fijan antes de aplicar la prueba y pueden depender entre sí. Los eventos se miden por listas, por intersección de las particiones o por subconjuntos densos de las piezas continuas incluyendo cada frontera admitida. Se usa el valor propio en los puntos aislados. La primera celda carece de restricción opuesta porque $L_0/2+\delta<L_0-q$ para $l$ grande. La posterior a la última está vacía.

En dos celdas, la razón del umbral individual a la raíz del largo es de orden $\lambda^{-0.0099}$ y $a_*/\sqrt\lambda=\lambda^{-0.0149}$. El paso normalizado grueso $2q/\lambda=2l^{0.01}$ crece, dentro del rango de [381, §4]. En la malla fina el cociente es de orden $\lambda^{-2}$. Con las oscilaciones individuales y la diferencia en el borde izquierdo se obtiene $a_*/2$ para la oscilación conjunta. La seguridad con holgura $2a_*$ certifica la otra restricción en la celda siguiente si se lee, o la que se abandona en las dos celdas si se cambia. Así se conserva el certificado del perfil opuesto al llegar al borde siguiente. Las pruebas finas cuestan $\lambda^3+\lambda^{10}<2\lambda^3$. La separación entre margen y relajación mueve dos extremos globales de niveles en a lo sumo $4\lambda^3$ cada uno. Intersectar con $[-U,U]$ no aumenta la diferencia de masas, aun cambiando el itinerario con el nivel.

Rehice el caso de primera norma de N286. Para una forma semicontinua superior de soporte compacto, finita al menos en un punto, y su conjunto de puntos a tolerancia $u$ del máximo tras sumar un browniano, sea $P_R$ el máximo tamaño de una lista $R$-separada. Entre dos celdas cerradas a distancia $a>0$, fijar los incrementos exteriores de cada lado y el puente deja libre el incremento normal de varianza $2a$. Reanclar en la izquierda elimina incluso la dependencia del nivel si el origen está en el hueco. Tocar ambas celdas exige un intervalo de incrementos de largo $2u$ y garantiza que para **todo** reemplazo sigue tocada al menos una de ellas, pues al aumentar el salto persiste el contacto derecho y al disminuirlo el izquierdo. Se gana así $Cu/\sqrt a$ por la probabilidad de tocar la envolvente de ambas.

A escala $s=2^jR$ se toman celdas de largo $s/8$ con diferencias de índices de 7 a 17. Los huecos son de al menos $3s/4$. Cada par consecutivo de la lista da una pareja tocada a su escala de separación, sin repeticiones. Cubrir el conjunto por bolas de radio $R$ centradas en una lista maximal limita el número de envolventes tocadas a $CP_R$ por escala. Sumando se obtiene
$$
 \mathbb E P_R\le 1+C(u/\sqrt R)\mathbb E P_R .
$$
La cantidad es finita por compacidad a forma fija. Se absorbe para $R$ mayor que una constante suficientemente grande por $u^2$ y luego se subdivide a la escala requerida. Con $u=7a_*$ y $R=a_*^2$ queda una media absoluta acotada.

Para (5) se conserva el supremo local $S_x$ de la forma original. Si se cumple la condición que define $p_{U_0}(x)$, aproximar $S_x$ por abajo a error $a_*$ con un punto activo y pedir oscilación desde $x$ a lo sumo $a_*$ deja distancia al máximo a lo sumo $(5+1+1)a_*$. La envolvente semicontinua sólo se usa aquí, ante una trayectoria continua que conserva el supremo global. Si no hay actividad el conteo es cero. Cada bola alcanzada por $[x,x+2q]$ permite posiciones iniciales en un intervalo de longitud $2a_*^2+2q$. A paso $q$ se cuentan $O(1+a_*^2/q)$, a paso $h_K$ se cuentan $O(1+a_*^2/h_K)$ y se divide por al menos $\delta/h_K$. Se tiene $h_K\le q\le a_*^2$. La excepción $Ce^{-c_1a_*^2/q}$ se suma en las $N$ celdas y se **promedia** en la red horizontal, incluso si su tamaño crece más que cualquier potencia de $l$.

El rechazo por inseguridad de ambos tipos, bajo restricciones verdaderas y buenas oscilaciones, impone $I_x+v-2a_*\le z_j\le S_x+2a_*$ y $|z_j-h(x)|\le a_*$. Junto con $h(x)\ge S_x-a_*$ y $h(x)\le I_x+v+a_*$ esto da los dos intervalos de §4, de longitud $4a_*$ cada uno. Al sustituir las cotas en las restricciones globales se obtiene
$$
 F_0(y)-S_x-3a_*\le h(y)-h(x)
                \le G_0(y-b)-I_x+4a_* .
$$
Estas condiciones necesarias prescinden de $w,v$. Recién entonces se descartan las decisiones, el segundo perfil y el evento de oscilación. A $b,x$ fijos esas dos condiciones implican las de (5) para $h,-h$ al aumentar las tolerancias a $5a_*$. La ley de los incrementos del primer perfil es exactamente browniana en las dos orientaciones. Son condiciones de monotonicidades opuestas en los incrementos independientes ordenados desde $x$ hacia afuera en ambas ramas. La covarianza es no positiva por comparación con una copia en una coordenada e inducción, seguida de aproximación numerable incluyendo las fronteras activas. Por traslación queda el producto $p_{F_0}(x)p_{-G_0}(x-b)$ como mayorante.

Los intervalos para $w$ y luego $v$ cuestan a lo sumo $8a_*^2/\delta$ en $dw\,dv/(2\delta)$. Sumando y promediando con (5) se paga
$$
 C a_*^4\delta^{-2}(1+a_*^2/q)
   = C(\lambda^{1.8604}+\lambda^{1.8406}).
$$
Aquí el costo del nivel ya está incluido. El factor $2U$ se aplica a la comparación de probabilidades de aceptación y a los fallos rápidos. Con el error fino resulta (4).

## 5. Composición, retirada y uniformidad física

A incrementos y núcleo fijos se integra la longitud del intervalo admisible de $z$, es decir, la parte positiva dentro de la esperanza de §1. Para la orientación directa,
$$
 A_{s,s+d}h\le G_*
       \quad\Longleftrightarrow\quad h\le -A_{s,s+d}^{\top}(-G_*).
$$
Para la inversa, $k=-z-\beta_d$ tiene medida integrada $\mu$ y
$$
 -R_{-s-d,-s}(-k)\ge F_1
       \quad\Longleftrightarrow\quad k\ge R_{-s-d,-s}^{\top} F_1 .
$$
La segunda condición es $k\le G_*$. Las traspuestas se componen en el orden indicado, incluido el operador identidad en duración cero. Los supremos bastan aunque un borde abierto no alcance su valor límite. No hay inversión temporal del campo crudo. Los tramos exteriores y las dos losas centrales se pueden tomar independientes por las convenciones de marcas y por [289, (1)] con su independencia de intervalos. A $b,v$ fijos se cumple $i_t(x+b)=i_t(x)+b/h_K$ incluso en los bordes, de modo que trasladar las filas del exterior de OSBD conserva su ley. Esto justifica (6) y permite fijar ambas formas **antes** del promedio en las traslaciones. Para $J(1)$ el cambio $h\mapsto-h$ da la masa con $-g,-f$ y [290, (2)] aplicada al indicador de las dos restricciones da la masa con $f,g$.

En (7) la parte de referencia a duración $t>0$ usa cajas en coordenadas divididas por $t^{2/3}$. Se suman potencias de orden $p>8$ con peso de exponente $1/4$ en los dos índices. El factor de altura $t^{1/3}$ absorbe el de la posición $t^{-1/6}$ y el descuento es $(x-y)^2/t$. En [361, (1)] la separación en sus coordenadas es $\omega(y-x)+e$, con $|e|\le 2K^{-2/3}$ por los pisos, tomando $x$ sin el traslado cuando corresponda. La duración regularizada es a lo sumo dos, el peso final es $\le C(1+D_0)^{1/20}$ simultáneamente en toda la lista. Tras dividir por $\alpha$ queda al menos $c_1\min(r^2,K^{1/3}r)-C$ de descuento, que domina $r-C'$ para $K$ grande. Basta tratar $r$ acotado por separado y en el resto absorber el error de los pisos en la mitad de la separación. Esto evita toda pérdida inversa en la duración pequeña.

El máximo de corriente por intervalo unitario del paso cuesta en norma $p>2$ a lo sumo $C_p\lambda^{1/2-1/p}$ por cubrir con $O(\lambda^{-1})$ ventanas. Sumando las potencias con el peso de exponente $3/4$ y usando el máximo browniano en coronas se obtiene la envolvente de los dos perfiles sin nivel. Para el piso basta una espiga fija de cada lista. En la diagonal de la referencia [289, (2)] en la propia escala da un error de momentos uniformes sin peso por posición. En la diagonal exterior de OSBD el avance difiere en menos de una fila de $S'=K(1-s-d)$, con $S'\ge S$ si es positivo. El control de [381, §2] se aplica tras trasladar la ventana, con factor de altura $(S'/K)^{1/3}\le1$ y fallo $\le C e^{-c_2 M^2 S}$. A tiempo cero la espiga se conserva directamente.

Los dos puntos siguen presentes en el recorte previo a la traslación. En acceso acotan el nivel de ambas masas y orientaciones por $C D_0+C Z(1+D_0)^{3/4}$, con $Z$ independiente del nivel. Para $Z\le l^{0.001}$ esto es $O(l^{0.002})$. Fuera de $L_0/2-1$ el cociente crítico del crecimiento respecto de la pérdida lineal es $O(l^{0.001-0.01/4})=o(1)$. El ancla cuesta $O(l^{0.002}+l^{0.0085})<U$. Por tanto coinciden las dos pruebas de cada orientación en ese evento. Los momentos de $Z$ pagan el resto en acceso.

En falta de acceso la masa recortada simultáneamente en espacio y nivel cuesta a lo sumo $2U$. Para la completa se tiene exactamente
$$
 i_{s+d}(y_g+S'h_K)=i_1(y_g).
$$
Se evalúa la forma desplazada en $y_g+b+S'h_K$. Permanecer en la fila da premio crudo no negativo y precio de avance nulo. La pérdida de centro es a lo sumo $CM S'/K^{1/3}\le CM K^{2/3}$. Con la posición $O(D_0+K^{1/3})$ y el punto conservado en $F_1$, la segunda norma del mayorante de longitud del intervalo es $\le C(1+D_0+M K^{2/3})^2$. Así el costo medio del fallo queda acotado por
$$
 C\big(U+(1+D_0+M K^{2/3})^2\big)e^{-c_2M^2S/2}.
$$
Como $K=l^{3/2}S$ y $M\ge1$, esto es rápido uniformemente en $S\ge l^a$ con $a>0$, sin cota superior para $M$. Es esencial conservar la exponencial hasta este producto. La misma prueba con el tramo $[s,1]$ da finitud de cada $J(s)$. Se evita introducir una masa recortada sólo en espacio, que podría ser infinita al desaparecer toda actividad de la segunda forma.

## 6. Orden de las elecciones y conclusión

La triangular tras la esperanza sobre las formas y el promedio de (4) dan el costo $C\lambda^{1.8}$ por paso. Con el mismo $b,v$ en los $m=\lambda^{-3/2}$ pasos queda $C\lambda^{0.3}$. En los extremos, mover la segunda lista altera el ínfimo a lo sumo en $\delta$ más el módulo de la salida a distancia $\delta$ sobre $[-D_0-1,D_0+1]$. La parte positiva es contractiva. El umbral $\lambda^{0.01}$ dividido por $\sqrt\delta$ es $l^{0.01}$. Se paga el fallo por [381, §4] en el horizonte total $K$ y Cauchy–Schwarz con el supremo reanclado, o por el equilibrio exacto de la referencia.

Comprobé los márgenes de N294, §10 en las nuevas unidades. Pedir $O(l^{-8})$ por terna cuesta $O(l^{-6})$ al componer, con Taylor hasta grado 3999 y resto $O(l^{-10})$ y constante de suavizado $O(l^{40.01})$ como máximo a cada grado. El orden 4000 en la localización de la malla completa da $HD^{-4000}=O(l^{-9.99})$. El orden 600 en las diferencias de perfiles cuesta $O(l^{-7.94})$ tras la unión gruesa. Pedir $O(l^{-16})$ por módulo fino deja $O(l^{-5.99})$ tras la unión fina. El factor $2U=2l^{0.02}$ es admisible. El momento 6000 de $Z$ basta para el retiro en acceso a costo $O(l^{-4})$. Los órdenes adicionales para comparar los coeficientes y las diferencias progresivas se fijan después del grado de Taylor y antes de exigir las precisiones en [381]. Son finitos. Ninguna elección depende de la cardinalidad de las dos listas del teorema.

Se toma $a$ superior a los requisitos de esos usos. Con $m=\lfloor K^\gamma\rfloor$ y $0<\gamma<(1+2a/3)^{-1}$ se cumple $S\ge l^a$. Para $0<\zeta<2\gamma/3000$ el margen estricto absorbe el redondeo en $K^\zeta\le m^{2/3000}=D_0$ y en $\lambda^{0.01}\le K^{-\zeta}$. Concluyo (1) en el alcance anunciado. El argumento conserva el nivel completo y deja para otro paso el costo de condicionar una entrada.
