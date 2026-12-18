# Segunda auditoría de la cadena de contactos, susceptibilidad y curvatura

**15 de diciembre de 2026 UTC. Dictamen favorable bajo las dos estimaciones de [305, (1)].** Rehice la deducción desde [304] y las estimaciones anteriores declaradas hasta las escalas de [291]–[292]. No encontré una primera implicación inválida. Basta un compacto ampliado alrededor de $-1$ en [305, (1)]. Se obtienen la susceptibilidad a cada precio físico suficientemente negativo, la curvatura clásica en todo un semieje y la normalización usual del objetivo B en todas las sucesiones deterministas de [291]. El empalme de [292, §2] con direcciones interiores requiere sus hipótesis adicionales.

No doy aquí por probada la comparación de contactos. De [323]–[324] sólo cotejé la correspondencia de enunciados y unidades. El dictamen no depende de cómo se establezcan esas dos estimaciones.

## 1. Versiones y dependencias

Los identificadores son prefijos SHA-256 de las fuentes consultadas. Contrasté las pruebas actuales con las revisiones después de rehacer los cálculos.

| Prueba | Versión | Dictamen cotejado |
|---|---|---|
| [304, §§1–4](304_transporte_de_ventanas_a_precios_reducidos.md) | 570a3d53be911229 | [304](revision_304.md), 45f34e0cf64a006d |
| [305, §§1–4](305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md) | b475554bbd3bd301 | [305](revision_305.md), dc58b5cb98483ba8 |
| [285, §§1–3](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) | 4357eff51d482a00 | [285, incluida la variante del §6](revision_285.md), cdb98b50d53b849c, y [segunda lectura](revision_285_variante.md), 1f94c9d9566647a4 |
| [292, §§1–2](292_equivalencia_entre_normalizacion_y_curvatura_en_todos_los_radios.md) | 42a3b49bbff0fb89 | [292](revision_292.md), 2c3093ed21bcb93a, sobre 9932079cf1c8503d |
| [291, §§1–3](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md) | 7986eed44eba5379 | [291](revision_291.md), 992a58bdb479988f, sobre 2d0c9f11fa74677c, y [tomo X, §§1–3](revision_tomo_escala.md), 8f9696dbab7fc9fd |

En la versión actual de [291] las tolerancias son deterministas y prefijadas. La de [292] pide expresamente la aproximación uniforme en probabilidad de los crudos en el empalme. Ambas precisiones cubren los reparos de lectura anteriores.

Confronté en sólo lectura [17, Retirada, Flujo y Unidad](../../avances/auditoria_kpz/prueba/17_contactos.md), 054ba929901b8b99, [28, Actividad-intervalo](../../avances/auditoria_kpz/prueba/28_mezcla.md), 820a8767ba9f34c1, [29, Primitiva, Sustitución y Campo-finito](../../avances/auditoria_kpz/prueba/29_ventanas.md), d862fd27913b5f9c, [52, Desplazar e Incremento-normal](../../avances/auditoria_kpz/prueba/52_abrir.md), da6a27a6cc741510, y [53, Perfil-normal y Varianza-asintótica](../../avances/auditoria_kpz/prueba/53_browniano.md), b9b1539a47cf693c. Las lecturas respectivas de flujo, actividad, ciclo y perfil browniano corresponden a 9e7821466d55b431, 6f831c352e335969, a10ddeb01722f8dc y 6d142f9c97972021. Se trasladan identidades y argumentos. Ninguna cota con constante sólo local en el precio físico se aplica uniformemente al moverlo hacia $-\infty$.

Dos huellas de la línea superior cambiaron desde los dictámenes iniciales. En [06, Inversas](../../avances/auditoria_kpz/prueba/06_velocidad.md), 965f6e6cf985d751, subsiste la inversión estricta de primer orden que usa [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f. En [74, líneas 5–26](../../avances/auditoria_kpz/prueba/74_osbd.md), a6be33d5442d2f38, se conservan las definiciones y el campo usados en [285] y [292]. Para una cita actualizada sirven también [76, líneas 1–23](../../avances/auditoria_kpz/prueba/76_conclusion.md), 831245e42aff7668, y [la lectura del ensamblado, §§1–2](../../avances/auditoria_kpz/lecturas/ensamblado.md), 95d70f2bfda0fbe2. Los cambios de versión no alteran las implicaciones revisadas.

## 2. Ley, precio físico y posible circularidad

Se fija un intervalo compacto $J\Subset(-\infty,0)$ con $-1$ interior, dentro de la ampliación de [305, (1)]. En [208, (1)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, y [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, las identidades y la expansión de primer orden dan uniformemente
$$
 r=Mp,\quad j=v(r),\quad c=v'(r),\quad
 V_M(p)=M(v(Mp)-1),\quad c'=C_M(p)=M^2 c=p^{-2}+O(M^{-3}).
$$
Aquí $c'$ nombra la velocidad reducida. Se lee el equilibrio ordinario bilateral en corte determinista de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104. Hay independencia de la entrada respecto del futuro. Con $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$ se tienen medias $r,j$ y
$$
 S_p(i,0)=\frac{h_i-h_0+ri}{M}
       =-\frac1M\sum_{z=1}^i(\eta_z-r)\qquad (i\ge1).
$$
En [279, (1)–(3)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, se ancla a la derecha. Para bloques a la derecha del cero basta trasladar el extremo derecho y restar el valor en el ancla. La unidad de [279] es $M_p=c^{-1/2}=M/\sqrt{C_M(p)}\asymp M$. En particular para ambos sentidos las diferencias de $S_p$ a distancia $d$ tienen norma de cualquier orden fijo a lo sumo $C_q\sqrt d$, con umbral de $M$ dependiente del orden.

En [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, se adopta $M_p$ como unidad y se usa el precio reducido $r/M_p=p_{M_p}\to-1$. Esto es exacto por inversión. La distancia $D$ en filas, el radio $D^2$, las alturas físicas, el precio $r$ y la masa física de contacto no cambian. En [323, (1)](323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md), 55afe5052117095f, la pareja de distancias usa una sola unidad. En [324, (1)](324_factorizacion_uniforme_sin_cota_sobre_los_conos_fisicos.md), 2673da7a335c1002, reemplazar $M_p\sqrt D$ por $M\sqrt D$ cuesta un factor acotado. El error $e^{-d(\log_2 D)^{1/5}}$ es $O((\log(2+D))^{-1024})$. Esos enunciados, si se conceden, cubren [305, (1)] con $P_0=40$. La conversión no requiere fijar un mismo $M_p$ para distintos precios físicos.

El orden lógico que controlé es el siguiente.

1. [279] da momentos y una aproximación con un término dependiente de $M_p$ que persiste a tamaño infinito. En [282, (1)–(4)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, [283, (2)](283_duplicacion_uniforme_de_la_variacion_de_velocidad.md), 194247a162f267fe, y [284, (1)–(2)](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md), c4a94a736373f5e1, eso basta para la comparación relativa. Se obtienen [285, §§1–2] antes de usar (9).
2. Tanto [304] como el reloj de [307] emplean esa parte previa. [290, §§1–3](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md), 4fbb368284592d60, usa la referencia de grado uno con $T=M^2$ reducido, dentro de [285, (8)]. La ganancia de [307] usa el paisaje en unidades del reloj. El valor de la sección de [291, §3] invocado allí no exige sustituir el reloj por la raíz cúbica en las escalas pendientes.
3. [305, (1)] permite retirar la pérdida persistente de [279]. Sólo entonces se vuelve a [284, §§2–4] y se suma hasta radio cero. No intervienen [276, (4)], una susceptibilidad previamente identificada ni el campo de OSBD a densidad fija.

## 3. Las constantes de [304]

**Flujo.** En [269, (2)–(3)](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, la exponencial uniforme corresponde a $f_i$. La parte negativa de $\eta_i$ puede costar orden $M$. Para la retirada de 17 se toma una lista finita y un precio fijos. La respuesta común no mueve el test. Al truncar actividades a $C_0\log(2+T)$ el costo por respuestas distintas es $O(M_p\log(2+T)(1+T)^{-1/4}\sum_b|a-b|)$ para test acotado fijo. La cola sale por el cono y la segunda norma de la masa. Como en [277, §2](277_capas_enteras_para_una_lista_espaciotemporal.md), 7a8765dc3f5fc850, los comparadores iniciales a distancia física $\delta$ son independientes de la entrada y de la losa. Dados los comparadores iniciales y la losa, la masa de respuesta de la entrada ordinaria tiene media $j$ por 04, (Masa). A precio fijo el fallo del cruce cuesta $o_T(1)$ aun con el peso. La discrepancia de los comparadores en el bloque finito cuesta $O(\delta)$ por orden, integralidad y medias, con el factor exacto $j$ al ponderar. Se envía primero $T$ a infinito y luego $\delta$ a cero. No queda constante dependiente de la lista en la identidad límite.

Para $a<b$ el cruce excluye $d_a>d_b$ con $X_b>0$. La diferencia integrada en la coordenada $b$ al pagar $a$ es $-I_{ab}$ y la inversa $+I_{ab}$. El mínimo afín a trozos por intervalos enteros da $I_{ab}=D_{ab}+B_{ab}/2$. La propia coordenada no cambia. Escribiendo $m_i=f_i+f_{i+1}$, el resto por par se domina por $m_i I_{ab}\sum_z\|\partial_{bz}\varphi\|_\infty$, incluyendo $z=a$. En (Unidad), aunque las diferencias de indicadores tengan ambos signos, su integral firmada vale $B_{ab}$. La longitud de discrepancia se acota por $2m_i$ en $\{X_a>0,d_b>d_a\}$, y el costo de volver al fondo por $2m_i^2$ allí por suma de constantes Lipschitz. En la porción común se pagan las áreas por coordenada. Todo queda bajo [275, (2)](275_contacto_exponencial_uniforme_a_todas_las_edades.md), 8cf7e13da53c7a22. Por [276, (2)–(3)](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), 98a3861602aec07f, en el corte simultáneo la respuesta terminal cruzada es nula y
$$
 \int B_{ab}\,d\lambda=j,\qquad
 0\le\mathfrak m_{b-a}-j/2\le C\epsilon_{M_p}.
$$
El contacto y el test se integran en el mismo fondo sin inserciones. No hay aquí factorización.

**Actividad.** En [286, (2)–(3)](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), e6572efdd3fd8256, con $B=d^{1/2-\gamma}$, $a=B^\gamma$, $\eta=1/12$, $T=4B^2/w_{1/B}(p)$ y $z=p,p\pm a/B$, se usa [282, (4)] en cada centro $z$ al paso $1/(2B_z(T))$. En efecto $T w_{1/(2B_z(T))}(z)\le4B_z(T)^2$. Aplicar ese lema al paso $1/B$ en el centro original no estaría justificado. La separación característica es al menos $d_0a^{1-\eta}B^2-1$ y los radios cuestan $C a^{2\eta}B^2$ en cada norma fija. Como $1-3\eta>0$, el fallo del orden por cruce se paga a potencia arbitraria fija de $d^{-1}$. El auxiliar mayor hacia $i$ parte a la izquierda del original hacia $i-1$, de donde $h_i^{p+a/B}+h_{i-1}\le h_{i-1}^{p+a/B}+h_i$ y $\eta_i\le\eta_i^{p+a/B}$. La desigualdad inversa usa el menor.

Las actividades auxiliares tienen medias $v(Mz)$ dado el pasado real hasta $-M^2 T$, con diferencia a $j$ de módulo a lo sumo $Ca/(MB)$ por integración de $C_M/M$. El fallo se paga en segunda norma por Jensen y cuarta norma, sin exigir una probabilidad de fallo uniforme condicionada. Los dos tubos deterministas disjuntos en torno a $i+cu$ en tiempo físico $u\le0$, con $i=0,d$, dan copias independientes dado ese pasado, con reconstituciones privadas. El radio $d/4-1$ domina $B^2$ por un factor de orden $d^{2\gamma}$. Se conservan las dos alturas de cada gradiente salvo el mismo tipo de error en los dos ambientes. La independencia se usa antes de imponer esos éxitos. El producto de las medias centradas cuesta
$$
 C M^{-2}d^{-1+3\gamma-2\gamma^2}+C_Hd^{-H}
$$
por Cauchy–Schwarz. Sumar distancias con multiplicidad a lo sumo $2l$, $H=2$ y $3\gamma<2\epsilon$ da (2).

**Primitiva y generador.** Para $q=\lfloor ct\rfloor$, $\rho_t=ct-q$ y la martingala $\mathcal M_A$ de la corriente menos el compensador, resulta exactamente
$$
 R_A(t)=-\mathcal M_A(t)+\sum_{i\in A}Z_i(t)
       -\rho_tY(A-q)(0)-c\int_0^t[Z_a(u)-Z_{a+l}(u)]\,du .
$$
Incluye $q=0$. El tránsito $Z_i/M$ está a menos de una fila de la característica en tiempo reducido $t/M^2\le l$. Por [286, (3)] y [285, (5)] cuesta $O(l^\Theta)$ en segunda norma, también antes del inicio del reloj, con $\Theta=7/20$. Los otros costos son $O(Ml)$ para la martingala por compensación, $O(M\sqrt l)$ para el bloque parcial y $O(Ml^\Theta ct)$ en la integral. Como $ct\le Cl$, sale (3) como supremo de normas.

El generador sobre $\phi(Q)$ pierde el término común $j/(M\sqrt n)$ por invariancia. Para $b_{iz}=\mathbf1_{A_i}(z)/(lM\sqrt n)$ se cumple $\sum_z b_{iz}b_{jz}\le1/(lM^2n)$ aun en ventanas idénticas. La cota de su segunda norma es así
$$
 C_\epsilon l^{-1/2+\epsilon}C_1/(M\sqrt n)+C C_2/(lM^2 n).
$$
La primitiva continua de variación finita no añade covariación. La integral contra la martingala tiene segundo momento finito por (3), la acotación del test y la finitud de la unión de filas. Esa cardinalidad sólo justifica la media cero. En el producto sobre $t_0=M^2l$, tras dividir por $t_0$ y multiplicar por $M\sqrt n/l$, los tres costos son
$$
 C_\epsilon\big(\sqrt n\,l^{\Theta-1}C_0+
 Ml^{\Theta-1/2+\epsilon}C_1+l^{\Theta-1}C_2/\sqrt n\big).
$$
La sustitución usa $c'T_i=-(M\sqrt n/l)cY(A_i)$. Aplicar el flujo a las filas distintas agrega $O(C_1/l+C_2/(M\sqrt n))$. El factor negativo cambia el signo a $\operatorname{sgn}(b-a)/l^2$ por par. Con $l=\lfloor n^{9/10}\rfloor$, $\epsilon=1/40$, $M\le n^{1/40}$, los exponentes sensibles son $-17/200$ y a lo sumo $-7/80$, ambos menores que $-1/13$. No queda una pérdida de dimensión en (4).

## 4. De [305, (1)] a un perfil de amplitud común

Para cada $M,p$ fijo se comparan $D$ y cualquier $D''\ge D\ge M^{P_0}$ por duplicaciones y un último paso de razón a lo sumo dos. Con $L_D=\log(2+D)$ resulta
$$
 |\mathfrak m_D-\mathfrak m_\infty|\le C\sum_{j\ge0}L_{2^jD}^{-1024}
       \le C'L_D^{-1023},\qquad
 \Gamma(p)^2=2\mathfrak m_\infty/c' .
$$
La raíz positiva está entre constantes comunes. La convergencia cubre todos los enteros grandes.

En una traslación de un sufijo $J$ de los centros ordenados de [305, §2] el incremento de cada media desplazada es $-Y(A_i+1)/(l M\sqrt n)$, de segunda norma $O((ln)^{-1/2})$. Tras multiplicar por $n$, los dos bordes para volver a $A_i$ cuestan $O(\sqrt n/l)$ y Taylor a segundo orden $O(D_G/l)$. En [304, (4)] la suma de los costos de $\partial_iG$ sobre $i\in J$ está incluida en $D_G$. Las parejas a distancia menor que $n^{4/5}$ tienen proporción $O(n^{-1/10})$ por par de ventanas. La cota de masa basta para ellas, con diagonal de signo cero.

En las restantes parejas, para $n\ge M^{2P_0}$ y $n$ grande,
$$
 M^{P_0}\le n^{4/5}\le D\le8n,\qquad 8n\le D^2 .
$$
Se ordenan las filas del contacto conservando fuera el signo original. Al trasladar la menor a cero los términos afines cambian por la misma constante y toda la lista cae dentro del radio. Para $F=\partial_{ij}G(Q)$,
$$
 M\sqrt D\sum_z L_z(F)
 \le\sqrt{D/n}\sum_h\|\partial_{ijh}G\|_\infty .
$$
La suma por sitios absorbe el denominador $l$ de cada media, incluso con repeticiones. Así la factorización cuesta sólo las normas segundas y terceras de $D_G$ por $O(L_n^{-1023})$ al sumar con los pesos de [304]. Una cota de [305, (1)] para listas de cardinal fijo con constantes dependientes de éste sería insuficiente.

Los términos internos del sufijo se cancelan por antisimetría. A hueco $\ge l$ cada coeficiente cruzado vale $-1$, incluso a igualdad. La identidad $\sum_j\partial_{ij}G=0$ da $+\partial_J^2G$ y el coeficiente es $\mathfrak m_\infty/(c'n)=\Gamma^2/(2n)$. Taylor del incremento normal cuesta $O(D_G n^{-3/2})$. A hueco menor basta $O(D_G/n)$. Hay a lo sumo $6n$ pasos y a lo sumo $ml$ a hueco menor, con $m$ el número de centros. Los promedios gaussianos posteriores no aumentan las normas ordenadas. Al abrir todos los huecos, sus incrementos son independientes de varianzas $\Gamma^2(a_{i+1}-a_i)/n$. Esto da (4) incluso a ambos lados del cero porque el test elimina el valor inicial común.

Para $W_1$ se requiere tratar tests Lipschitz sin cota de supremo previa. Anulándolos en cero se recortan en $U=L_n^{30}$ con costo $O(1/U)$ por segundas normas. La interpolación de los incrementos conserva la octava norma $C|x-y|^{1/2}$, también para trozos de una celda por linealidad. El máximo vecino al nivel diádico $b$ cuesta en media $C2^{-3b/8}$, sumable con peso $2^{b/4}$. Sirve la malla $\lfloor jn/P\rfloor/n$, $|j|\le P=\lceil L_n^{100}\rceil$, con ancla cero. Usar las medias cuesta $O(P\sqrt{l/n})$. La convolución de desviación $P^{-2}$ preserva la invariancia tras restar el nodo cero y cuesta $O(P^{-1})$. Por normas integrales de las derivadas de la densidad, incluidas repetidas, $D_G\le C U P^9$. El error total resulta de orden a lo sumo
$$
 L_n^{-30}+L_n^{-25}+L_n^{100}n^{-1/20}+L_n^{-100}
                  +L_n^{-93}+L_n^{1030}n^{-1/10}
               =O(L_n^{-25}).
$$
Esto comprueba (5) en caminos bilaterales con norma uniforme.

Para $\log N\ge R(M)$, la longitud $n=\lfloor N^{1/4}\rfloor$ cumple $n\ge M^{2P_0}$ para todo $M$ suficientemente grande, ya que $R(M)/\log M\to\infty$ y $P_0$ es fijo. Al comparar $|z-p|\le N^{-1/4}$ se mantiene $M$ fijo. Por el orden de [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51, la primera norma de la diferencia de los dos bloques de gradientes sin centrar es $nM|z-p|$. Sólo hace falta el orden para dos precios, disponible sin rango polinómico sobre la longitud. Con la corrección del centro y el divisor, la evaluación absoluta en uno da
$$
 \sqrt{2/\pi}\,|\Gamma(z)-\Gamma(p)|
 \le C L_n^{-25}+2\sqrt n\,|z-p|\le C' L_N^{-25}.
$$
A tamaño $N$ se usa (5) más el costo de cambiar sólo la amplitud con un mismo browniano. Esto da [285, (9)] con $A=25$, en particular $24$, y una sola $\Gamma(p)$ en toda la caja. Se toma un supremo de distancias entre leyes. No se exige un acoplamiento simultáneo de todas las pendientes.

## 5. El umbral de [285] y la regularidad clásica

Por integración de $C_M(p)=p^{-2}+O(M^{-3})$ se obtiene $D_h=2/|p|^3+O(h^2+M^{-3}/h)$ para $h$ pequeño, suficiente desde $h=1/M$ hacia arriba. En radios inferiores, partiendo de $1/M$, la primera parte del costo de [284, (1)] suma $O(e^{-b\sqrt{\log M}})$, disminuyendo $b$ mediante comparación integral. La segunda cuesta a lo sumo $C(1+\log(1/h)) e^{-d\log M/\log\log M}$. Con $0<\zeta<d$ ésta es $o(1)$ hasta $h_*=\exp(-R(M))$ inclusive. Los últimos pasos intermedios están cubiertos por el supremo de [284, (1)].

En todos los radios pequeños, [284, (2)] en $u\pm a$ y en $\pm1$ da $w_{ah}(p+uh)/w_h(p)\to a$. En particular, por duplicaciones y monotonía se obtiene [285, (3)] para $M$ grande y $h_0$ pequeño a cada $\eta>0$ fijo. Se extiende al resto de radios de razón acotada por [283, (2)]. El reloj satisface $t_p(B_2)/t_p(B_1)$ entre constantes por $(B_2/B_1)^{3\pm\eta}$ para $B_2\ge B_1$. La meseta inicial tiene duración acotada por ambos lados, por la expansión a radio fijo. Al invertir se obtienen (5) y, del cociente de los relojes que tiende a $a^3$ para $aB$ a precio $p+u/B$ frente a $B$ a precio $p$, (6). Además $w_h=(2+o(1))hD_h$, por lo que
$$
 \frac{B_p(t)^3}{t}=\frac{B_p(t)}4w_{1/B_p(t)}(p)
                   =\frac{D_{1/B_p(t)}(p)}2(1+o(1)).
$$
Esto es relativo y previo a (9). En particular puede usarse $\beta=3/2$ en la nueva aplicación de [284, §§2–4] por (3) con $\eta=1/2$.

Para $l=\log(1/h)\ge R(M)$ se toma $q=5/2$, $\rho=l^{-q}$, $n=\lfloor\rho^2/h^2\rfloor$, $H=n^{-1/2}$, $L=\lceil\rho^{-1/4}\rceil$, $N=nL$. Se cumple
$$
 \log N=2l-(7q/4)\log l+o(1)\ge l,\quad L\le n,\quad
 H\le N^{-1/4},\quad h/H\in[\rho/2,\rho].
$$
Además $h^{1/4}\le\rho$, $n^{-1}\le C\rho^{\beta+5}$ y $q(\beta+8)=95/4<24$. Por ello el error de (9) a tamaño $N$ es $O(\rho^{\beta+8})$ con la misma amplitud para todos los $p+Hz$, $|z|\le1/4$. El criterio se aplica también en la frontera $l=R(M)$.

Revisé el paso de ese criterio al logaritmo. El tiempo auxiliar aquí es $T=n/w_H(p)$, exactamente admisible en [282, (4)] al paso $H$. El error de redondeo de $m=\lfloor C_M(p)T\rfloor$ en [284, (3)] es $z(m-C_M(p)T)/n$. La entrada independiente del futuro se recorta a $nL$ filas por lado, con piso $-L$ para el máximo. El error medio vale $O(L^{-s})$ para cualquier $s$ fijo pidiendo órdenes mayores en [282]. Basta $s>4(\beta+5)$. La ampliación browniana cuesta $\sqrt L$ en el transporte. En conjunto $|Q-f|\le C\rho^{\beta+5}$. Son estimaciones de medias deterministas para cada precio con constante común.

La componente lineal gaussiana tiene varianza $\gamma^2/(2L)$ y es independiente del resto porque su covarianza con $Z(u)$ vale $u\gamma^2/(2L)$. La medida positiva de masa $\le2L$ de [284, §4] da al convolucionar una variación relativa $O(L^2\rho)=O(\rho^{1/2})$ dentro de $[-L,L]$ en la variable de integración y cola absoluta $O(e^{-dL^3})$ fuera. Para $\rho/4\le b\le\rho$,
$$
 \Delta_b Q=\frac{\int_0^{Hb} w_u(p)\,du}{H b^2 w_H(p)}
             \ge d\rho^{\beta-1}.
$$
Basta integrar sobre la mitad superior usando el exponente $\beta$. A ese piso el error aditivo $O(\rho^{\beta+3})$ en la segunda diferencia es absorbible y el costo logarítmico es $O(\rho^{1/2})$. Para el gradiente, con paso $\rho^{3/2}$ el error de aproximación de valores es $O(\rho^{\beta+5-3/2})$, menor que $O(\rho^{3/2} f''(0))$. La comparación es uniforme hasta los pasos intermedios.

Desde $h_*$ el costo de toda la cola es
$$
 C\sum_{j\ge0}(R(M)+j\log 2)^{-5/4}=O(R(M)^{-1/4})=o(1).
$$
A $M$ grande fijo la cola desde el índice $j_0$ tiende a cero con $j_0$, uniformemente en $p$ y en los radios intermedios. Así $D_h$ tiene límite continuo positivo en $J$. Trasladando la segunda diferencia a un test suave soportado en el interior se identifica ese límite con $V_M''$ en distribuciones. Integrando dos veces resulta la derivada clásica. El equivalente $V_M''(p)=2/|p|^3+o(1)$ es uniforme en compactos interiores. La conclusión a $M$ fijo usa el control sumable para todos los tamaños desde el umbral. Una aproximación sólo en sucesiones con $M\to\infty$ y sin esa estimación no justificaría el mismo argumento.

## 6. Alcance geométrico y susceptibilidad

Eligiendo $M=|r|$, $p=-1$, el interior de $MJ$ contiene un entorno de cada $r$ suficientemente negativo. Por tanto $v\in C^2$ con $v''>0$ en un semieje y $v''(r)\sim2/|r|^3$ ordinariamente. De $V_M''(p)=M^3v''(Mp)$ se deduce el equivalente uniforme en **cualquier** compacto fijo de $p<0$, pues $\inf |Mp|\to\infty$ allí. La última condición suficiente de [305, §1] sobre todos los compactos es más fuerte de lo necesario para esta consecuencia. No se obtiene un umbral común a compactos que se acerquen a $p=0$.

La inversión estricta y $G(c)=v(r(c))-cr(c)$ dan, al tender $c=1/\ell$ a cero,
$$
 G''(c)=-1/v''(r(c))\sim-\tfrac12 c^{-3/2},\qquad
 g''(\ell)=c^3G''(c)\sim-\tfrac12\ell^{-3/2}.
$$
En la forma homogénea $T G(x/T)$, con $c=x/T$ positivo suficientemente pequeño, la segunda forma diferencial es $G''(c)(dx-c\,dT)^2/T$. La curvatura estricta es transversal al rayo. No se afirma regularidad clásica hasta el borde $c=0$ ni en todo el intervalo interior por esta vía.

Hay dos deducciones de la existencia de $\chi$.

1. Con [305, (5)] a $M,p$ fijos la amplitud ya es constante. El cuarto momento de [279, (1)] da integrabilidad uniforme de cuadrados. En unidades físicas
$$
 \chi(Mp)=\lim_{n\to\infty}\frac{\operatorname{Var}(h_0-h_n)}n
       =M^2\Gamma(p)^2=\frac{2\mathfrak m_\infty}{c},
 \qquad 0\le c\chi(Mp)-j\le C\epsilon_{M_p}.
$$
El módulo de amplitudes del §4 de este informe también da continuidad local de $\chi$ en la cola. A $M$ fijo se toma primero $N$ grande y luego $|z-p|\le N^{-1/4}$. Cada punto de la cola está en el interior de uno de esos intervalos de precios físicos.
2. Aun en [285, (9)] con amplitud variable $\gamma_N$ basta la cota a $z=p$ y $A>1$ para la existencia. Se toman los módulos de las amplitudes por simetría. Si $N\le N'\le2N$ y $a=N/N'$, para $U_N(u)=S_p(Nu,0)/\sqrt N$ se tiene $|U_N(1)|=a^{-1/2}|U_{N'}(a)|$ en el mismo perfil. Los dos tests cuestan a lo sumo $\sqrt2$ y ambos tienen media $\sqrt{2/\pi}$ en el browniano estándar. Así $|\gamma_N-\gamma_{N'}|\le C(\log N)^{-A}$. Los dobles incluyendo el último paso intermedio dan una cola $O((\log N)^{1-A})$. Se pasa a cuadrados por [282, (2)] a orden cuatro y resulta $\chi(Mp)=M^2\gamma_\infty^2$. Esta variante no identifica por sí sola una masa límite de contactos. [279, (3)] basta para el equivalente.

Con $M=c^{-1/2}$, $p_M=r(c)/M$ se tiene exactamente $C_M(p_M)=1$ y $M_{p_M}=M$. Ambas rutas dan $\chi(r(c))\sim M^2$. En general $\chi(Mp)/M^2\to p^2$ localmente uniformemente en $p<0$ por cambio de unidad y la cola física ya cubierta. Las definiciones de 74 producen $\sigma^3=v''\chi^2/2\sim M$ y $\tau=2\sigma^2/\chi\sim2M^{-4/3}$. La continuidad absoluta de $v'$ sola en [292, §1, condición 6] no justifica estas conclusiones sobre $\chi$.

## 7. Comprobación de [292] y las tres cartas

La condición puntual 1 fuerza la 3 por [291, (6)]. A $K=k$ entero, poniendo piso antes de centrar, las dos variables difieren por $\lambda=B_{p_M}(k)/k^{1/3}$. El fallo de acceso tiende a cero. Un límite de $\lambda$ nulo colapsa la ley, uno infinito contradice el ajuste por la masa límite a distancia positiva de cero y otro positivo finito distinto de uno exigiría invariancia por dilatación, imposible por iteración. El paso a $K$ real se encierra por enteros consecutivos al mismo $M$. Se admite cualquier $M$ real grande porque $t=kM^2$ es libre. La vuelta de 3 a 2 se verifica abajo y 2 incluye 1.

El reloj exacto del §5 da la equivalencia de 3 y 4, ya que cada $h\downarrow0$ fija $K=4h^{-2}/w_h(p_M)\to\infty$ y $B=1/h$. Para 4 a 5, en el precio $r=Mp$ ponemos $\bar M=M/\sqrt{C_M(p)}$, $\bar p=r/\bar M=p_{\bar M}$ y $\bar h=Mh/\bar M$. El paso físico es el mismo, por tanto
$$
 D_{\bar h}^{\bar M}(\bar p)=(\bar M/M)^3D_h^M(p),\qquad
 \bar M/M=|p|+o(1).
$$
Se cubren secuencias arbitrarias en un compacto negativo y la secante derecha proviene de [284, (2)]. El regreso es por $p=p_M\to-1$. Esta conversión utiliza la condición 4 sin corte de región. No habría derecho a identificar los umbrales $R(\bar M)$ y $R(M)$ para el mismo radio.

La condición 5 en $p=-1$ implica para cada $\varepsilon>0$ el encierro de [292, (4)] en un rectángulo $M\ge M_\varepsilon$, $0<h\le h_\varepsilon$, por contradicción en sucesiones. El coeficiente de la diferencia de $v'$ es $M^2/h=|r|^3/s$ para $r=-M$, $s=Mh$. Con $\varepsilon=1$ se deduce Lipschitz local de $v'$ en la cola. Al enviar $s$ a cero a cada punto de diferenciabilidad se obtiene 6 y el equivalente en todos los puntos clásicos. A la inversa, la continuidad absoluta local permite integrar $M^3 v''(M(p+u))$ contra el promedio en $[0,h]$ y contra $(h-|u|)_+/h^2$. Ambos núcleos tienen masa uno y el error esencial se controla por la cola a partir de $M\inf|p|/2$ para $h$ pequeño. Al reemplazar $p+u$ por $p$ el error es $O(h)$ en el compacto. Esto excluye correctamente la parte singular. La regularidad clásica del §6 se apoya en la suma uniforme del §5.

Con $M=\sqrt\ell$, $T=K\ell$, $r=-c_\ell$, $b_\ell=v(r)$, la velocidad de [290] es exactamente uno en tiempo reducido y $\lambda=B_{p_M}(K)/K^{1/3}\to1$. Usar el nuevo ancho equivale a multiplicar por $\lambda^{-2}$ las coordenadas espaciales en [291, (2)–(3)]. El nuevo divisor es $1/\lambda$ veces el anterior. Los índices físicos efectivos y los centros coinciden exactamente en los puntos así representados. En [291, (4)] las escalas libres siguen siendo admisibles porque los cocientes tienden a uno. En particular el control cubre
$$
 S_K=M K^{1/3},\qquad W_K=2K^{2/3},\qquad w_K=2\ell K^{2/3}
$$
sin relación adicional entre $K$ y $\ell$.

Los centros usan el avance verdadero en los cortes físicos. Las visitas en $(i,j]$ se comparan con la banda cerrada $[i+1,j]$, con diferencia $c_\ell$ de centros. Para el perfil con tiempos desplazados la diferencia es $c_\ell(K(t-s)-(j-i))$. Ambas cuestan $O(M)=o(S_K)$. En la caja de $k$ columnas el desplazamiento de la punta a $k-1$ entra en la tolerancia de una fila y da el centro $k g(\ell)-c_\ell$ antes de volver al exacto de [292, (1)]. No se multiplica por $K$ una aproximación asintótica del precio o de la velocidad.

Por [247, (2)](247_sufijos_y_perfiles_sin_restriccion_polinomica.md), a72640ff5a95afba, con $t_*\asymp T$ y los márgenes de [291], se conservan las perturbaciones de tiempo $D_K=o(S_K)$ y de índices $E_K=o(W_K)$ en su carta. En efecto las duraciones son comparables con $T$, los anchos en filas $O(K)=o(T)$ y $\log(2+T)/S_K\to0$. Los perfiles y las elecciones dentro de esas tolerancias pueden usar los relojes. Se mantiene el mismo acoplamiento en compactos ampliados, con la reflexión espacial simultánea en los cortes físicos respecto de las cartas de visitas y perfiles. Hay convergencia uniforme en probabilidad de los crudos, en cada norma fija con piso antes de centrar y en ley de las interpolaciones para selecciones medibles. No se exige un acoplamiento simultáneo en todas las sucesiones de parámetros. La ley puntual es TW GUE con centro $kg(t/k)$ y divisor $\sqrt{t/k}\,k^{1/3}=\sqrt t\,k^{-1/6}$.

Por último el empalme de [292, §2] se lee sólo para semilla bajo las hipótesis interiores allí citadas. Si $c=(k-1)/T\to0$, con $K=k-1$, $T=M^2 K$, los cocientes de anchos y divisores son $\tau M^{4/3}/2$ y $\sigma M^{-1/3}$, ambos tendientes a uno. El centro es $Tv(r)-r(k-1)=TG(c)$. Si una subsucesión tiene límite de $c$ positivo y menor que uno se necesita la convergencia interior con la aproximación uniforme de 76. Una misma interpolación de malla tendiente a cero se controla en ambas extracciones por la diferencia de los crudos en un compacto mayor y el módulo del aproximante continuo. No se extiende con ello la simultaneidad de perfiles al interior. Este paso es independiente del cierre del objetivo B en $c\to0$.
