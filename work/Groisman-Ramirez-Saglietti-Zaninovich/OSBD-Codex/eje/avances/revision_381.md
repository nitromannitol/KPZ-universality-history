# Revisión independiente de [381] · Equilibrio aproximado y geometría de las losas

**15 de diciembre de 2026 UTC. Dictamen favorable para la versión precisada.** Revisé [381, §§1–5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md), SHA-256 83d506387d026a6a589c486ed35195cc6087c6447935f5596eb0cdb91d7ee912. Considero justificados (3), (4), (6), los tubos y la geometría de [377, (1)] con $K\ge n^3$. No hallé una brecha pendiente. Al quitar en memoria únicamente las precisiones de §§4–5 sobre los factores de salida y las acciones mixtas recuperé la versión inicial a7b2e38f7c3f11fd. Ambas precisiones son correctas.

Se trabaja con relojes ordinarios, precio y desplazamientos deterministas y entrada independiente de la losa. Se puede variar $c$ en $(0,c_0]$ a cada tamaño, fijado $c_0<1$. No se requiere cota superior de $M$ en términos de $S$. El resultado para datos brownianos aún deja por demostrar los errores de comparación individual de [377] para entradas continuas arbitrarias de su clase.

## 1. Unidades, signos y fases

En tiempo físico $T=M^2S$ se tiene $cT=S$, $\sigma T^{1/3}=M\alpha B$ y $\tau T^{2/3}=\omega B^2$. El numerador de (2) multiplicado por $M$ es exactamente $H+r(j-i)-Tv(r)$. De $V'(p)=M^2v'(Mp)=1$ y $V''(p)=M^3v''(Mp)$ se deducen $\alpha^3=V''(p)\Gamma^4/2$, $\omega\Gamma^2=2\alpha^2$ y $\omega^2=2\alpha V''(p)$. Cerca del eje, [325, (3)–(5)] y $p\to-1$ dan los pisos y techos, con $\alpha\to1$, $\omega\to2$. En el complemento basta [360, §2] sobre un compacto interior. [361, (2)] permite fijar una ampliación reducida común para los precios auxiliares.

Para trasladar el ancla real a $y_0$ se resta a **ambos** índices $m=\lfloor\theta+y_0/\Delta\rfloor$ y se usa la fase $\theta+y_0/\Delta-m$. La nueva entrada es $f(y_0+\cdot)-f(y_0)$. El resultado se reancla en la salida o se resta el valor de entrada al medir la corriente. En la ley ordinaria los incrementos son invariantes por el cambio entero de filas. En el browniano se usan incrementos estacionarios, también si se cruza el cero. La coordenada transversal de cada punto del camino cambia en $-y_0$ y se conserva la oscilación.

Con $k_x=i(x)-i(0)$, bajo el equilibrio a precio $Mz$ la media de $h_{i(x)}-h_{i(0)}$ es $-Mz k_x$. La deriva en $F_z$ es así $(p-z)k_x/(\alpha B)=2u k_x\Delta$. En (5) el término de precio en la fila intermedia se cancela. La media de la corriente en cero, donde $F_z(0)=0$, tiene numerador reducido
$$
 S(V(z)-V(p))-(z-p)(j(0)-i(0))
 =\tfrac12 S V''(p)(z-p)^2+
      O\big(S|z-p|^{2+\gamma}+|z-p|\big).
$$
Aquí se usan flujo medio $v(Mz)$, $|j(0)-i(0)-S|\le1$ y [366, (1)] o JQ3. En el rango interior el módulo de $V''$ paga a lo sumo $CM^{3+\gamma}$ con $M$ acotado. Al dividir por $\alpha B$ el coeficiente de $u^2$ es $2\alpha V''(p)/\omega^2=1$ y las pérdidas son $O(B^{-\gamma}+B^{-2})$. Para $u=0$ la ley de los incrementos de salida es la de la entrada ordinaria a la fase $\{\theta+S\}$, por estacionariedad temporal y traslación de la fila de referencia.

## 2. Máximos, acceso y tubos

Hacia cada fila final el número de avances posibles hacia atrás está limitado por el alcance de la lista que retrocede en cada marca. Tiene ley de Poisson de media $T$. Se puede exigir la finitud simultáneamente en todas las filas finales enteras. En las filas viables hay finitas marcas y listas en la losa. La existencia de un origen real a pérdida $\le1$ en una celda semiabierta puede comprobarse agotándola por compactos cerrados y tomando el máximo de la entrada en cada uno. Esto evita convertir una igualdad en el extremo excluido en una admisión espuria. Para las entradas escalonadas basta el valor de la celda. Así se mide también la máxima oscilación de las listas admisibles, incluyendo ambas caras.

En [361, (1)] el tiempo regularizado pertenece a $[1,2]$ y la oscilación en sus unidades vale $\omega R_0$. El peso final queda acotado tras el traslado de la ventana. El descuento conserva una constante positiva uniforme ante $\min(R_0^2,BR_0)$. El incremento de entrada cuesta a lo sumo $2R_0+O(1)+Z'(1+R_0)^{3/4}$. En las coronas de radio $2^j$ la parte centrada dividida por el peso tiene norma $O_q(2^{-j/4})$ por reflexión o por [282, (2)] y (Difusivo) interior. Para el semieje izquierdo se traslada el ancla al otro extremo y se usa la triangular. Una fracción del descuento absorbe el término sublineal a costo $O(1+(Z')^4)$ y, con $B$ grande, se conserva el techo $Z''-R_0$.

En $x=y$ las dos ventanas de filas, después de la traslación común, tienen radios $O(B^2)$ en torno a $0,S$. [287, (1)] se aplica porque $C_M(p)=1$ y $B_p(S)\asymp B$ por [325, (4)]. Para cada momento fijo en que aún no se alcance su umbral de $M$ se usa el compacto interior complementario con (Puente-E), de radio $D T^{2/3}$ y divisor $T^{1/3}$. Cubren la ventana y dan norma acotada tras dividir por $M\alpha B$. Los desplazamientos son $S+O(B^2)$, entre cero y $(1-\delta)T$ para $S$ grande según $c_0$. La cola de Poisson y la unión sobre $O(B^4)$ pares conservan costo $C e^{-d M^2S}$. El piso $H^+$ sólo se necesita para estimar el valor en acceso.

Al fallar el acceso, $i(y+S\Delta)=j(y)$ exactamente. El premio crudo de permanecer es no negativo. La pérdida de centro es $O(M S^{2/3})$ y la del perfil tiene norma $2q$ de orden $O_q(1+S^{1/3})$ por $S\Delta=O(S^{1/3})$. Multiplicando la suma por $C_q e^{-dM^2S/(2q)}$ se tiene una cota uniforme. Este factor físico es esencial para el argumento con $M$ arbitrario. El piso y el techo controlan la corriente y luego cada $R_0$ de pérdida a lo sumo uno.

Para $D>4\Delta$, $R_0<D/2$ implica que todo el camino y el origen real usado están a distancia $<D$ de $y$. Se aproxima el supremo por tales testigos. La restricción se lee en tiempo reducido sobre los conjuntos deterministas $|\Delta(i-\theta-t)-y|\le D$. Se comprueba la inclusión entre saltos con las dos caras extremas y se cuentan todas las permanencias de cada segmento. Para grupos de centros separados por más de $2D$ esos conjuntos son disjuntos, aun en filas compartidas. Son los auxiliares de marcas los que resultan independientes entre grupos y de la entrada. Se construyen juntos para la lista y el fallo se paga por centro. Se satisface [289, (4)] en el sentido requerido.

## 3. Del perfil al costo uniforme en primera norma

Escribo $N$ para el entero de §3, distinto del $n$ de [377]. Como $\Delta\le1$,
$$
 |k_x|\le N,\quad |k_x\Delta-x|\le\Delta,\quad
 N\asymp (1+L) S^{2/3}\le C S^{11/12},\qquad
 |z-p|N^{1/4}\le C S^{-5/48}.
$$
Se permite [356, (2)] con $D=1$ y un único exponente $e>0$ fijado antes de elegir el umbral de $M$. La evaluación en todos los $k_x/N$ a la vez tiene norma a lo sumo uno. No cuesta un factor por celda. El prefactor restante es $O(\sqrt{1+L})$.

En el complemento acotado de $M$, $Mz$ pertenece a una ampliación interior fija y el perfil con centro propio de (Perfil) debe dividirse por $M$. Para un test de constante uno anclado en el perfil nulo, proyectar sus valores a $[-U,U]$ cuesta $O(1/U)$ por el segundo momento uniforme del supremo. Éste se obtiene del máximo en (Difusivo), la traslación y la interpolación lineal. El test recortado cuesta $O(U N^{-e'})$ por JP8 o JQ2. Elegir $U=N^{e'/2}$ da la tasa en $W_1$ por dualidad en el espacio continuo separable. JQ1 y el piso de $\chi$ cuestan $O(S^{-\eta/3})$ al cambiar la amplitud, con $\eta>0$ local. La elección de este compacto para la tasa es fija aunque los compactos auxiliares usados para los momentos de §2 puedan depender del orden.

La varianza por unidad de abscisa después del cambio es $\Gamma^2/(\alpha^2B^2\Delta)=2$. La evaluación en $k_x\Delta$ y la deriva exacta se acoplan al browniano inclinado en $x$ por $O((1+L)\Delta^{1/4})$. Así se puede usar en (6) cualquier
$$
 0<a_0<\min(2e/3,e'/3,\eta/3,1/6).
$$
La suma de $C(I)$ y el espacio finito dimensional de las funciones por celdas de salida es cerrada para el supremo puntual y separable. Los acoplamientos en compactos se completan por leyes condicionales en los espacios de perfiles continuos y de listas de alturas, tomando luego relojes independientes.

En el ancla cero, para recortar a $[-4S^\rho,4S^\rho]$ basta excluir una oscilación mayor que $S^\rho$ en alguna de $O(1+S^\rho)$ ventanas unitarias de salida. Por (3) el costo es $O_q(S^{\rho(1-q)})$ para las dos entradas. En el acierto, el supremo es contractivo en las entradas y reanclar cuesta un factor dos. En el fallo se usan las normas segundas de las salidas originales, de crecimiento polinómico por (3) y los máximos de las entradas. Elegir el orden del fallo suficientemente grande basta. Con $\rho<\min(1/8,a_0/4,\gamma/3)$ se absorben el costo $O(S^{\rho-a_0})$ y el de Taylor. Para $u=0$ se aplica (6) a la fase final por triangular en leyes. No se exige ese segundo acoplamiento en los mismos relojes del primero.

## 4. Dos escalas y cambio de fase

Para $|I|\le C l^m$, un test de constante $C l^h$ y error pedido $l^{-D}$ basta imponer $a_D\rho>\max(m,h+D)$ y aumentar el umbral de $l$. La norma del supremo reanclado de orden $q$ crece a lo sumo como $C_q(1+|I|)^2$ por (3) y los incrementos brownianos. Truncar las evaluaciones a $l^w$ con $w>2m$ deja costos lipschitzianos polinómicos y el fallo se paga a orden arbitrario. La precisión nueva de §4 limita este recambio a factores de la misma salida, sustituidos también en el test browniano. No se deduce de (4) la ley conjunta de la entrada y la salida.

El módulo de oscilación a distancia $a$ seguido por la rampa entre $b/2$ y $b$ tiene constante a lo sumo $4/b$. La referencia cuesta $C(1+|I|/a)e^{-d b^2/a}$. Para $a=l^{-2m-2}$, $b=l^{-m}$ basta aumentar $a_D$ para que $\Delta\le a$ y pagar el fallo con orden de probabilidad al menos $2mq$ para la norma $q$. Las traslaciones por enteros de malla conservan conjuntamente las corrientes y los incrementos de entrada por reanclaje y cambio común de filas. El resto de longitud $\le\Delta$ se controla por el módulo para las corrientes y por $C_q\sqrt\Delta$ para cada incremento browniano. El telescopio de productos usa grado fijo, longitudes polinómicas y Hölder. Esta última afirmación sí cubre momentos mixtos, para el traslado de todos sus argumentos.

## 5. Cotejo de [377, §1]

En el paso o resto de duración $v_0\ge1/n$, quitar $\lfloor\theta+Ks\rfloor$ de todas las filas deja la fase indicada. Con $S=Kv_0$ y $b=v_0^{2/3}$ vale $S^{2/3}/b=K^{2/3}$ y el factor de altura es $\sqrt b$. La asignación de marcas a $(s,t]$ en las unidades respectivas da independencia conjunta. La fila común en el corte recorre todos los enteros y la corrección de precio y duración es aditiva, incluso al conservar $-\infty$ sin acceso.

Para $z/b\in[j,j+1]$ el techo es simultáneo en todo origen por [361, (1)]. Si $r\ge4\Delta$ se conserva al menos un cuarto del descuento al reemplazar $r$ por $(r-2\Delta)_+$. En otro caso $r^2\le16\Delta^2$ se absorbe en la constante. Se tiene $B\ge n^{2/3}\ge u^4$ para $0<\epsilon<1/10$. El descuento de [377] admite un coeficiente fijo positivo, a lo sumo uno, independiente de la dirección. Como $1+b|j|\le2(1+|z|)$, un umbral con factor $2^{-1/4}$ basta en las dos cotas. Para $q>4$ el costo sumado es
$$
 C_q u^{-q}\sum_{j\in\mathbb Z}(1+b|j|)^{-q/4}
      +C(1+L/b)e^{-d M^2 S}
 \le C'_q n^{2/3-q\epsilon/1000}
      +C'(1+n^{2/3+\epsilon/100})e^{-d n^2}.
$$
Sólo se paga el acceso en las cajas que encuentran $[-4L,4L]$. Cualquier orden fijo se consigue aun tras unir los pasos y restos, eligiendo $q$ al final. En $n$ acotado se aumenta la constante.

El nuevo párrafo de §5 cubre las composiciones mixtas de [377, §2]. Para una salida fija las celdas viables del resto discreto tienen unión de cierre compacto casi seguramente. En él el perfil continuo de referencia es acotado, también al incluir un paso adicional de referencia por composición. Si se prolonga hacia atrás la parte discreta, vuelve a valer el alcance finito para todo ese bloque. Siempre hay la opción de permanencia. Para las comparaciones con entradas inactivas fuera de $I$ puede subsistir $-\infty$ y rige el recorte de [377]. Estas comprobaciones se hacen sin condicionar las leyes al acierto geométrico.

## 6. Versiones y alcance de la comprobación

Los identificadores abreviados son prefijos SHA-256. Cotejé las implicaciones usadas a partir de los insumos con revisión interna. No repetí las pruebas completas de los resultados anteriores.

* **Unidades y leyes**. [282, (1)–(2)](282_transitos_en_unidades_del_eje_y_escala_local.md) 3d1fa026e6cc9e0e, [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md) a4f395a2b61a147b, [289, §1](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) 9b4c417df89128ae, [325, (1)–(5)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) 9c3bed007210d13f y [360, §§1–3](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) b4cedc222cc6b988. En [287] usé las precisiones de umbrales y traslación común cotejadas en la [integración del tomo X, §1](revision_tomo_escala.md) 8f9696dbab7fc9fd.
* **Potencia y geometría**. [356, (1)–(2)](356_tasa_de_potencia_para_el_perfil_y_la_varianza.md) 733ee2be61913f35, [361, (1)–(3)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) d9cb2f87a2dffe77 y [366, (1)](366_curvatura_con_cualquier_potencia_menor_que_uno.md) 34a54b37624bbec6. Retrotraer la ampliación de la cita a N235 en [356] recupera la versión f3b5eb01426915af de su [dictamen](revision_356.md) da59bec4b95d56bd. La aplicación cualitativa de [377, §6](377_intercambio_cuantitativo_hasta_el_ultimo_intervalo.md) 85384874a7160103 a [376, §§1–2](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) 89ecd94953beeeac usa errores cero en la transición exacta de los límites. Esa vía anterior no depende de [381] ni de una tasa de paisaje.
* **Densidad fija, sólo lectura**. [01, Geometría y acceso](../../avances/auditoria_kpz/prueba/01_modelo.md) 93ea5f5cd5d0db5a, [03, Gradientes, densidad y orden](../../avances/auditoria_kpz/prueba/03_equilibrio.md) cf6eb30e13fe82ad, [16, (Difusivo) y (Perfil)](../../avances/auditoria_kpz/prueba/16_difusivo.md) 035086319a91b677 y [61, líneas 5–52](../../avances/auditoria_kpz/prueba/61_conversion.md) 82b19268d9721929. Para la potencia y la adaptación consulté [N245, §1](../../avances/auditoria_kpz/alternativas/potencia.md) 93d0ac1ebf1a3cfb, [N288, §§1–4](../../avances/auditoria_kpz/alternativas/finito_entrada.md) 1c10fb64b78cdb49 y [N294, §§1–4](../../avances/auditoria_kpz/lecturas/finito_entrada.md) f4a2b40d40cc9950.
* **Orden lógico**. El [inventario interior](../../avances/auditoria_kpz/DEPENDENCIAS.md) consultado ahora tiene prefijo f0ce156bd3870b42, posterior al corte 47f5b15660b734a1 citado en [381]. LF1–2 siguen verificadas. Recorrí también los antecesores declarados de U02, U03, JP8, JQ1–3. Incluyendo esas seis filas hay 232 implicaciones y 785 enlaces, sin ciclos, todas con dictamen interno favorable y sin dependencia de LF1–2 o de este directorio. Las constantes interiores sólo se usan sobre compactos fijos una vez elegido el umbral pertinente. La tasa en (6) se fija antes de escoger los órdenes de los fallos.
