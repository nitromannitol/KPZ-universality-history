# Revisión independiente de [351] · Renovación protegida y consulta a otro precio

**15 de diciembre de 2026 UTC. Dictamen favorable.** Leí [351](351_consultas_locales_y_un_precio_auxiliar_cerca_del_eje.md), SHA-256 e0381826763a907a0c35434646ca1622d8538e346b5d3dd2bbbbc0613dabfbb7. La versión actual precisa la independencia del auxiliar de la prueba y distingue el alcance en la losa corta del truncamiento espacial a escala del horizonte largo. Quedan justificadas (1)–(3) para la masa integrada indicada. El error es aditivo y el radio es físico, tanto en tiempo como en filas. La cota permite $M$ arbitrariamente grande respecto de $\rho$.

## 1. Ley y alcance

El elemento de integración es el producto de la ley ordinaria de relojes, Lebesgue en $u$ y conteo en $i$, restringido por $A_v$ y los candidatos de [273, §1]. Ambos destinos se fijan antes de la prueba. Su orden de tiempos es libre una vez trasladada a cero la menor época. La lista de precios tiene soporte finito por los conos de acceso, permite precios cruzados ausentes y se conserva al renovar antes de $u$. La integral de los accesos es finita en $(-N,0)$ para cualquier $N$ finito. Por [275, (1)], $\mu_z^A(1)\le Cw(z)$ y $\sup_z w(z)/w_*(z)<\infty$. Esto controla $\Lambda_A$ sin volumen ni restricción conjunta de $M,N,\rho$. La definición de $\Lambda_A$ abarca también $z>H_\rho$.

El precio del equilibrio se fija para cada cálculo. Las diferencias se realizan en el pasado por 03, con orden de gradientes para cada lista finita y con $r(c)$ creciente por 06. Basta una versión medible de las diferencias en cada corte y luego Tonelli. Las excepciones en cortes deterministas siguen siendo nulas tras imponer los indicadores. No se requiere un éxito simultáneo sobre todos los parámetros reales. En particular, elegir $k$ mediante el futuro no revela los relojes anteriores a $u$. La elección de $s,m,a,a_0,M'$ en (3) es determinista.

## 2. Estabilidad en la caja renovada

Para $R\le\rho$ se puede anclar antes de $-N-\rho$, conservando la entrada a $u-R$. Para las comparaciones puntuales a radio fijo basta cualquier ancla anterior a esa entrada. Los premios de caminos incluyen las permanencias y cada avance unitario se cobra en la fila de llegada. Por tanto los cobros de un camino que toca la región renovada se dividen en a lo sumo tres listas según las filas de esos cobros. Cada lista se realiza en un ambiente puro, aunque la primera marca de una lista se alcance avanzando desde fuera. Las prolongaciones por permanencia conservan al menos esos cobros. La lista izquierda, si existe, termina en $i-R-1$. La central termina dentro. Truncar la derecha tras $16R+1$ cobros daría una fila final a distancia $\le R+16R+1$. Todas esas filas caen en radio $100R$. En los dos ambientes puros se exigió el techo de $16R$ en ese radio. En consecuencia hay a lo sumo $48R$ cobros, también para el camino del ambiente mixto.

Si $x,y$ son sus filas inicial y final, ambas quedan en radio $49R$ y $0\le y-x\le48R$. La comparación que se necesita es
$$
 h_x(u-R)+W-h_y(u-R)
     =\sum_{a=x+1}^y\eta_a(u-R)+W\le48R^2+48R .
$$
En el otro ambiente está disponible la vertical en $y$. Los caminos sin cobros en la región conservan todos sus avances al cambiar los relojes y admiten cobros adicionales en las permanencias. Repetir la comparación al revés usa la misma entrada y el mismo signo del gradiente. Se obtiene la cota en norma supremo en todas las filas y una variación a lo sumo doble para $d_i$. No se paga la cola negativa de $\eta$ ni un factor de $M$.

## 3. Protección, último testigo y cambio de ley

Por [255, §2] el exceso de cobros se detecta examinando $16R+1$ marcas hacia atrás. El radio $120R$ basta y el precio es $\le C R(2\mathrm e/16)^{16R}$. Esta sola condición en una copia íntegra independiente tiene probabilidad al menos $1/2$ para $R_{\min}$ grande. Para los gradientes se toma un precio **fijo** superior a los de contacto, por ejemplo $r(1/2)$. El orden permite emplear (Testigo) de 07 con $x=R/2$ para $R$ grande. A duración $t\gtrsim R$ basta radio $H=C(R+t)$ desde $v$, por el adelanto hasta $u-R$ y las $O(R)$ filas a examinar. El costo por prueba es $\le C\exp[-dR(t/R)^{2/9}]$. Hay un número acotado por fila y escala diádica de $t$.

Agrupando por $R_k\le H<R_{k+1}$ se paga a lo sumo un polinomio en $R_k$ por todas las filas y todos los $R_j\le H$. El exponente es al menos $cR_k^{2/9}$. Así $V_k$ es interior a $\mathcal B_{R_{k+1}}(v)$, tiene la probabilidad anunciada y sólo hay finitas ocurrencias casi seguramente. Si la última es $k$, el radio $R_{k+2}$ es bueno en la partida por la cota inferior $H\ge R_j$ de cada testigo. Sin ocurrencias sirve $R_0$, que cabe para $\rho$ grande.

Para un término de radio $R\le\rho$ fijado de antemano, integro primero la copia fresca, a costo dos por el éxito pedido. La imagen conserva $A_v,J_i,e_i$ y satisface $d_i\le z+C'R^2$, con $C'$ entero. Retiro la condición de éxito y todas las restricciones de partida excepto $E_v$ y, si corresponde, $V_k$. En particular se retira que $k$ sea el último. La llegada con ese radio fijo tiene ley ordinaria. Dado el futuro, el bloque descartado y los auxiliares privados son independientes de la llegada y de su auxiliar común. Las dos pruebas sobre el material descartado pueden estar correlacionadas. Su costo queda acotado por
$$
 \min(b,Ce^{-dR_k^{2/9}})\le C\sqrt b\,e^{-dR_k^{2/9}/2}.
$$
Sin testigos se usa sólo $b$. La masa de llegada se paga por $\Lambda_A w_*(z+C'R^2)$ incluso si este umbral excede $H_\rho$. El cociente de pesos se estima como en [272, §2], separando $z\le(1+C'R^2)^2$ del resto y usando en este último la derivada del logaritmo del peso. El costo $\exp(C\log^{1024}(2+R))$ es sumable contra el ahorro anterior a $R=4R_k$. A $R_0$ se conserva la dependencia en $D$. El argumento no presupone estacionariedad dada $A_v$.

Cuando no cabe la renovación, $R_k>\rho/4$. Retiro $A_v$ y conservo el candidato al **umbral original**. La prueba $V_k$ en la última duración $R_{k+1}$ tiene la misma cota ordinaria dados el futuro y el pasado anterior a esa duración. [272, (2)] con [275, (1)] da, tras sumar, $Cw(z)\exp(-c\rho^{2/9})$. En $z\le H_\rho$ el logaritmo de ambos pesos está acotado por una potencia fija de $1+\log\rho$. La suma cabe en $\mathfrak e$. Esto termina (1).

Para (2) se repite (Testigo) con $x=y/2$ cuando $y$ es grande. El soporte a duración $t$ tiene radio $O(t+1)$ aun en $i+1$. En las duraciones que caben, (1) cuesta tras absorber el logaritmo a lo sumo $C\Lambda_A w_*(z)\exp[-d' y(t/y)^{2/9}]$ más error por prueba. La suma diádica conserva $e^{-d''y}$ y sólo hay $O(1+\log\rho)$ errores. Para las restantes $t\gtrsim\rho$ y sirve el mismo descarte global. Los valores acotados de $y$ se cubren por el supremo.

## 4. Los dos precios y los tres pagos en (3)

Fijo $c'=(M')^{-2}$. El incremento $Y$ tiene media ordinaria $r'm$ por la convención $\eta_x=h_{x-1}-h_x$. La media bajo el peso de candidatos no interviene en la comparación. Por $s\ge(M')^8$, $3\Delta=3s^{-4}=o(c')$ y todas las velocidades ensayadas en [272, §§3–4] caen en $[c'/2,2c']$. Sus precios tienen módulo comparable con $M'$. El encaje (5) de esa nota usa [268, (1)] y [223, (2)] con esa unidad de precio. En efecto, para $t=T_j$, $t'=T_{j+1}$, la separación de velocidades $2^{-j-1}\Delta$ multiplicada por $t/4$ domina $m$. La tolerancia afín $\epsilon$ de [272, §3] cumple $\epsilon^2/(M')^2\ge t^{-1/12}$ al elegir la constante de $\log T$ suficientemente grande. Así $t^2\epsilon^2/(t'(M')^2)\ge t^{5/12}$. La convergencia desde rectas reales de 07 sólo se necesita a parámetros fijos antes de pasar al peso.

En el segundo encaje se usa la ley ordinaria para las dos colas peligrosas de las rectas de duración $T$. La superior se compara con el equilibrio en $c'+2\Delta$, la inferior con el de $c'-2\Delta$. Por [271, (3)] el cambio de centro cuesta $\le C (M')^{5/3}s^{-1/3}\le C$. Por [270, (1)] con orden $\lceil(\log s)^{b_1+2}\rceil$, el precio de un error mayor que $(M')^2\sqrt m(\log s)^{C_2}$ es $\le C\exp[-(\log s)^{b_1}]$ tomando $C_2$ grande. Los fracasos del segundo encaje se incluyen en esta probabilidad ordinaria. Se traslada sólo la prueba sobre las rectas y los fallos del primer encaje. Aplicar directamente [272, (4)] con $M'$ a la medida de precio $r$ carecería de justificación.

La restricción a $3T_j$ avances en la losa corta tiene precio $Ce^{-dT_j}$, incluido en el nivel. La salida adicional de los conos de profundidad espacial $3T_{j+1}+2$ en horizontes $\le T_{j+1}$ cuesta $\le C(1+T_{j+1})^2e^{-dT_{j+1}}$ por la cola de Poisson y la unión de las filas posibles. Se detiene la exploración al llegar al borde. Los soportes desde $v$ caben en radio $C(a_0+T_{j+1})$ o $C(a_0+T)$, ya que $|k-i|+m\le a_0+2s$. Para $k$ elegido por el futuro se mantienen las cotas condicionales por traslación e independencia. No hace falta reunir las filas elegibles.

1. La primera prueba cabe porque $\log T\le C_0(\log\rho)^{2/5}$ y $a_0\le H_\rho$. En (1), tras extraer $\exp[C\log^{1024}(2+a_0)]$, basta absorber $C(1+\log s)^{2048}$ con la mitad de $(\log s)^{b_1}$. La elección $b_1>b_0+2050$ deja holgura.
2. Los niveles protegidos pagan la serie de §4. El exponente negativo $d T_j^{5/12}/2$ domina $C\log^{1024}(2+T_{j+1})$ y la progresión de $T_j$ permite sumar desde el primer nivel. Hay $O(1+\log\log\rho)$ errores aditivos.
3. Si el soporte excede $\rho/2$ entonces $T_{j+1}\gtrsim\rho$ y $T_j\gtrsim\rho^{2/3}$. Al retirar $A_v$ se consulta [272, (2)] con duración $a+T_{j+1}$ y [275, (1)] al precio de contacto. Los fallos se leen en ese intervalo dado el futuro. El logaritmo de orden cien se absorbe y se obtiene $Cw(z)\exp(-c\rho^{5/18})$, pues $(2/3)(5/12)=5/18$.

Esto demuestra (3) con las constantes indicadas y también con múltiplos fijos en la longitud y la distancia. El precio de contacto sólo determina la masa. La prueba no exige comparar los dos equilibrios ya pesados ni usar constantes de un compacto interior que se desplace hacia el eje.

## 5. Versiones cotejadas

Indico los primeros dieciséis dígitos SHA-256. Las cuatro versiones citadas en [351, §1] coinciden. La propuesta de la lectura de masa local §6 orienta el descarte. La estimación uniforme usada para ello viene de [272] y [275].

**Resultados del eje**

* [208, (3)–(4)](208_forma_dual_y_curvatura_media.md) e6d08132f68154dd.
* [223, (2)](223_desviaciones_en_distancias_arbitrarias.md) f4464f9da82fc0ba.
* [255, §2](255_rareza_relativa_uniforme_para_gradientes_positivos.md) f770f6d51e20defc.
* [268, (1)](268_modulo_estirado_uniforme_de_la_velocidad.md) b426b9325e78f91f.
* [270, (1)](270_dos_signos_espaciales_por_entrada_desde_una_fila.md) cb8d5c8ffd249c16.
* [271, (3)](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md) c7842253db8d9aeb.
* [272, §§1–4](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md) d2013a5779e9764c.
* [273, §1](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md) a82066016d1b5d79.
* [275, (1)](275_contacto_exponencial_uniforme_a_todas_las_edades.md) 8cf7e13da53c7a22.

**Consulta de densidad fija en sólo lectura**

* [prueba/01_modelo, Caminos y Palabras](../../avances/auditoria_kpz/prueba/01_modelo.md) 93ea5f5cd5d0db5a.
* [prueba/03_equilibrio, orden y realización por el pasado](../../avances/auditoria_kpz/prueba/03_equilibrio.md) cf6eb30e13fe82ad.
* [prueba/06_velocidad, Inversas](../../avances/auditoria_kpz/prueba/06_velocidad.md) 965f6e6cf985d751.
* [prueba/07_encaje, Desde-recta y Testigo, líneas 93–98](../../avances/auditoria_kpz/prueba/07_encaje.md) 2bdf74abb1464766.
* [lecturas/encaje, §§1–2](../../avances/auditoria_kpz/lecturas/encaje.md) c8c9a1f144bbe9ea.
* [alternativas/masa_local, §§1–2](../../avances/auditoria_kpz/alternativas/masa_local.md) eb5cfed1d42cc0d0.
* [lecturas/masa_local, §§1 y 6](../../avances/auditoria_kpz/lecturas/masa_local.md) 6ddede33644b2376.
* [DICTAMEN, estado de las entradas 01–07](../../avances/auditoria_kpz/DICTAMEN.md) 1e71ae3140f12e54.
