# Auditoría independiente de [416]

**15 de diciembre de 2026. Dictamen favorable.** Revisé [416, §§1–2](416_dos_extensiones_para_retiradas_menores_que_ell.md) `ad7691cde2f9b55cd5eb16c3fc836f0f2b921f853d6994023ee83a39527f309a`. Las tres precisiones respecto de la versión inicial, de huella `71ce3f9c94c2a779`, quedan comprobadas. La versión actual fija $\beta<\min(1/4,\epsilon/8)$, distribuye la pérdida al deducir (2) y precisa el margen de $b/s_m$ de (4) sin imponer la altura de transición de [405]. No encuentro una objeción pendiente.

Las dos extensiones son válidas en sus respectivos dominios. El peso de (2) usa las reglas de [389] con **igual cargo izquierdo**. Los pesos de [401] en §2 usan los **cargos propios** redondeados y un pago en la entrada modificado por proyección. La coincidencia de intervalos o de órdenes de amplitud no identifica esos dos pesos. La nota mantiene esa separación.

## 1. Alcance y convenciones

Los datos de la raíz son deterministas, las filas son relojes independientes de Poisson de tasa uno, la duración es $M\lambda$ y $\lambda/\ell$ permanece en un compacto fijo de $(0,\infty)$. Se conservan los lados en los cortes y la convención de [117, §§1–2] de anulación conjunta en inviabilidad completa para las interacciones. En los perfiles parciales se conserva el valor de inviabilidad antes de truncar. Es distinta la selección de los cortes temporales, que se permite según los relojes dentro de las cotas simultáneas, de la elección de los grupos, las fronteras en filas y las mallas, que se fijan previamente.

En §1 rige [389, §1] con $M=\lceil\ell^{120}\rceil$ y los márgenes geométricos de [374, §1]. En concreto,
$$
 \ell<H\le\ell^{7/5},\qquad
 \ell^{3/5}\le m\le\min(R,H/4),\qquad
 R\le\ell,\quad R\asymp m,\quad f-\max A^+\le C_0R .
$$
Las longitudes pertenecen a $[H/4,H]$, los extremos lejanos distan $O(H)$ de $f$ y hay al menos $m$ filas libres por lado. Se mantienen las condiciones de pasos de [368, §1], en particular $\ell^\eta\max(\sqrt\ell,B)\le\min(d,e)$, $\max(d,e)\le s_m\ell^{-\eta}$ y $T_d\le1$. No se reincorpora el antiguo mínimo $R\ge\ell^{18/25}$ de [374], sustituido en [389]. En los extremos de este rango $m^3/H\ge\ell^{2/5}$.

En §2 se retienen las hipótesis de [373, §1], [401, §1] con (3) de [416] reemplazando la cota inferior de $R$. En particular $\ell<H\le\min(\ell^3,M\ell^{-c_2})$, $\ell^{c_1}\le m\le H/4$, los tres intervalos tienen tamaños en $[H/4,H]$, $\max J-f\le C_0 H$ y hay margen macroscópico también en $f\pm m$. En este apartado no se requiere $m\asymp R$. Se usa $B=b+\lceil C(1+q_H)\rceil=o(s_M)$, con $C$ suficiente para los cargos. La aplicación con malla exige $2b\le d\ell^{-\eta}$, $d\le s_m\ell^{-\eta}$, $T_d\le1$. La directa sólo necesita los márgenes geométricos y de presupuesto, precisados ahora en el texto.

Las constantes se entienden uniformes una vez fijados compactos, potencias de margen, grado de la ventana, constantes de comparabilidad, grado de los polilogaritmos y, para las expansiones, el entero $n$. Los órdenes auxiliares de excepción se fijan tan grandes como requieran las uniones y los momentos. Las fuentes de los dos argumentos son anteriores a [416]. De [412] basta el marco y la notación.

## 2. Extensión de las ventanas con cambio

### Déficit global y déficit local

Escribo $V$ para $I$ ampliado por $\lfloor m/2\rfloor$ filas por lado y $h=|V|$. Se tiene $R\le h\le2R$ y toda fila de $I$ tiene una fracción fija de $h$ a cada lado dentro de $V$. La banda cabe en el prefijo, aun si el hueco posterior a $A^+$ mide exactamente $m$. Las distancias de ambas fronteras de $V$ a $f$ son comparables a $R$. Para el extremo más cercano se usa que quedan al menos $m-\lfloor m/2\rfloor$ filas después de $V$.

En todo el corredor, el extremo $x_j$ da pendiente $x_j/f=\lambda(1+O(KM^{-1/3}))$. [389, §2] usa aquí [138, (1)] con $q_H\le\ell^{2/5}$ y $B_H\le 1+\ell^{1/5}$ para obtener déficit de prefijo $\le\ell^{9/20}$ con pérdida auxiliar pequeña. Para cualquier tramo de longitud $r\asymp R$, $s_r\gtrsim\ell^{7/10}$. En [08, (2)] el error de duración es así $\le K w_R$ y la corrección por el cambio de pendiente cuesta $O(K R\ell M^{-1/3})=O(Kw_R)$. Esto sitúa los dos cortes de $V$ con respecto al nodo y asegura pendiente comparable en la caja local. No se usa la pequeña pérdida del grupo entero de [410, §2].

Cuando $C^-(x_j)>C^+(x_j)$, todo óptimo del primer requisito omite alguna fila de $I$. Frente al libre local entre sus cortes de $V$, su restricción tiene déficit a lo sumo el costo de visitar **todo** $V$. En efecto reemplazarla por el óptimo con esas visitas mantiene las exigencias de $A^-$ dentro y fuera de $V$ y no puede mejorar el peso global. Esto incluye el caso de solapamiento de $A^-$ con la parte inicial de $V$. Por [340, (1)] a la pendiente local, $h\le2\ell$ implica centro y $B_h$ acotados. Una pérdida menor que $\beta$ da déficit $\le\ell^\beta$. Las cajas son elegibles por simultaneidad, sin condicionar en los cortes del óptimo.

### Ensayo restringido e independencia

En la ventana de ancho $w_R$ centrada en $t$, los extremos de $V$ están en las ventanas de [410, §3]. Sus centros distan $h\lambda$. Para **todo** par de extremos admitidos la pendiente difiere en relativo de $\lambda$ en $O(KR^{-1/3})$. En la caja local, para controlar cada corte se toma el segmento que lo une a un extremo con longitud $\ge h/2$. [08, (2)] cubre los libres y las cadenas de déficit $\le\ell^\beta$ en las franjas por fila de [410, (4)]. El cambio de pendiente acumulado cuesta $O(Kw_R)$, y se cubren también los tiempos interiores de una fila porque el centro se mueve en $\lambda=O(w_R)$ entre filas.

Así, en la regularidad, el máximo restringido coincide con el libre en esos extremos. Una ventana con cambio implica ensayo positivo, y un ensayo positivo implica una omisión con déficit $\le\ell^\beta$ frente al libre local. Para el segundo sentido es esencial la igualdad de máximos. Se exige viabilidad en la versión restringida. Las ventanas de los extremos se cubren con un número polilogarítmico de pares de celdas con lados $\le Cw_h$ y diferencia de centros $h\lambda+O(Kw_h)$. En [341, (2)] se usa su parámetro de déficit $\ell^\beta\le\ell^{1/4}$ y pérdida $\beta$. Por unión sobre las filas de $I$, el costo de un ensayo resulta
$$
 C_\beta K R\,\ell^{-1+\beta}(1+\ell^\beta)^4+O_A(\ell^{-A})
       \le C'_\beta K\ell^{5\beta}q_R+O_A(\ell^{-A}).
$$

El ensayo restringido, sin ninguna regularidad añadida, se decide por las listas finitas de marcas de sus franjas y las restricciones deterministas de cortes. En cada clase de índices módulo $\lceil4K_2+10\rceil$ las franjas en cada fila están temporalmente separadas, por lo que los indicadores son independientes. Esta independencia se utiliza antes de preguntar qué celdas están seleccionadas. El costo de quitar la regularidad ya está incluido en la cota marginal.

### Cola y potencia del peso

Cada celda determinista de ancho $w_H$ toca $\le C(H/R)^{2/3}$ ventanas. Si $S$ cuenta sus ensayos positivos de una clase y $L=q_H z_R$, se tiene
$$
 \mathbb E S\le C_\beta K'\ell^{5\beta}L+O_A(\ell^{-A}),\qquad
 q_R(H/R)^{2/3}=L .
$$
Para $a=\ell^{6\beta}(1+L)$, $\mathbb E e^S\le\exp((e-1)\mathbb E S)$ da $\Pr(S>a)\le\exp(-a/2)$ para $\ell$ grande. El orden de fallo de cada ventana se aumenta antes de sumar. La estimación funciona también si $L$ crece. En particular $H=\ell^{7/5}$, $m=R=\ell^{3/5}$ da $L=\ell^{2/15}$. Copiar la desigualdad $L\le1$ de [410] en este rango fallaría.

Tras la unión sobre celdas, clases y particiones, se conserva la propiedad 2 de [152, §2] con $p_0=\max J-f+m\asymp H$ de [389]. Se retira un intervalo determinista y se traslada el resto por $p_0\lambda$, con ley ordinaria en la raíz reducida. El precio $K s_H$ cabe con margen a ancho $w_H\ell^\omega$ de [119, (3)] para $\omega>0$ pequeño frente a $\beta$ y al margen de alturas. Por momentos de orden alto hay $\le\ell^\beta$ celdas seleccionadas salvo fallo arbitrario. Se concluye $N_R\le K''\ell^{7\beta}(1+L)$, absorbible en (1). El promedio más preciso sigue procediendo de [389, (2)].

En [389, (4)] los filtros de [156, §2] dejan un número acotado de segmentos por celda a orden fijo. Con cargo igual en los dos signos, una ventana sin cambio contribuye cero. La aplicación de [346, (6)] a escala $R$ en [338, §1] está permitida por $R\ge m$ y los márgenes sobre $B$ y $\sqrt\ell$. La amplitud lineal es $b_0s_R/(d s_m)=Fz_R$ con $F=\theta T_d d/s_m$ y la parte cuadrática cuesta $T_d^2 z_R^2$. En la estimación a escala $H$ se obtienen $F,T_d^2$. Si $z_R(1+L)\le1$, la segunda cota de [389, (4)] y (1), ambas con pérdida $\epsilon/3$, dan
$$
 |U|\le C_\epsilon\ell^{2\epsilon/3}
        \{F z_R(1+L)+T_d^2 z_R^2(1+L)\}.
$$
Como $z_R^2(1+L)\le1$, alcanza (2). Si $z_R(1+L)>1$ se aplica el precio a escala $H$. Se controla el módulo de la suma con signo en cada sumando seleccionado. No se inserta el evento privado como un factor en el peso.

## 3. Presupuesto en la entrada para $R<\ell$

Tomé $0<\alpha<\min(\rho/2,\xi/2,1/4)$. Para $k=f-m$ y un corte $s$ con $C_k(s)+F_k(s)\ge L-50B$, la pendiente $\lambda_s=s/k$ difiere en relativo de $\lambda$ en $\le KM^{-1/3}$, por el margen macroscópico y $B=o(s_M)$. [340, (1)] se usa sobre los intervalos impuestos de alturas a lo sumo $H\le\ell^3$ dentro de esa cara, que puede ser mucho mayor. Con $h=|A^-|\asymp H$, para los óptimos de los dos requisitos en la cara resulta
$$
 D_k^\nu(s)=(h+\mathbf1_{\{\nu=+\}}R)v(\lambda_s)
                        +O_\alpha(\ell^\alpha B_H),\qquad \nu\in\{-,+\}.
$$
Se puede trabajar simultáneamente con todos los cortes admisibles. En las cajas locales con pendiente comparable las visitas completas son viables salvo fallo arbitrario. También se ve encerrando por dentro por cortes enteros y reservando intervalos abiertos sucesivos de longitud $c\ell$ por fila. La unión es polinómica y cada fallo individual es exponencial.

Para aplicar [08, (2)] al tramo de $h$ filas, el parámetro pequeño es de orden a lo sumo
$$
 K H^{-1/3}+C_\alpha\sqrt{\frac{q_H+\ell^\alpha B_H}{\sqrt\ell H}}
      =o(1).
$$
Se obtiene primero comparabilidad para su pendiente $\mu_-$. En ambos óptimos, la porción de $A^-$ es óptima para las visitas completas entre sus propios cortes, pues una mejora respeta el resto de requisitos. Liberando sólo ese tramo y conservando los tres cortes se recupera exactamente su costo local $h v(\mu_-)+O_\alpha(\ell^\alpha B_H)$. El déficit resultante $a_1$ frente al libre de la cara es menor o igual al original. La estimación de duración se puede repetir con este déficit y con la misma $\mu_-$. Por el módulo $|v(\lambda_s)-v(\mu_-)|\le C\ell^{-2}|\lambda_s-\mu_-|$ se tiene
$$
 \begin{aligned}
 a_1&\le C q_R+C_\alpha\ell^\alpha B_H+
        C q_H\{K H^{-1/3}+\sqrt{a_1/(\sqrt\ell H)}\},\\
 C q_H\sqrt{a_1/(\sqrt\ell H)}
        &\le a_1/2+C' q_H\ell^{-3/2}.
 \end{aligned}
$$
Aquí $q_H H^{-1/3}/\sqrt{q_H}=H^{1/6}/\sqrt\ell\le1$ y $q_H\ell^{-3/2}/\sqrt{q_H}\le\ell^{-1/2}$. Esto prueba el precio de $a_1$ antes de usar información sobre la pendiente de $I$.

En [08, (2)] el cuadrado del parámetro pequeño para el tramo $I$ queda acotado por
$$
 K R^{-2/3}+C_\alpha K
 \left(\ell^{-3/2}+\ell^\alpha\frac{B_H}{\sqrt\ell\,R}\right)
 \le C'_\alpha K'\big(\ell^{-2\rho/3}+\ell^{-3/2}+\ell^{\alpha-\rho}\big).
$$
Las dos partes de (3) tienen aquí usos distintos. En efecto $R^{2/3}s_R=R\sqrt\ell$. Se conserva exactamente la duración observada en la cadena original. Para $R<\ell$ la sola comparabilidad de la pendiente ya acota el costo de visitar $I$ por $C_\alpha\ell^\alpha$ gracias a [340, (1)]. La restricción del óptimo de $-$ allí es libre entre sus cortes y se puede reemplazar para exigir $I$. En sentido inverso basta inclusión de las exigencias. De aquí
$$
 0\le D_k^+(s)-D_k^-(s)\le C_\alpha\ell^\alpha,\qquad
 |a^+-a^-|\le Rv(\lambda)+1=O(1).
$$
Al absorber en $b_0\ge\ell^\xi$ se obtiene [373, (2)] para este intervalo de $R$. En $R\ge\ell$ rige la fuente original. Las desigualdades son uniformes al acercarse a $R=\ell$ por cualquiera de los lados.

Como prueba de los márgenes consideré $H=\ell^3$, $R=\ell^{3/5}$, $\rho=1/20$, $m=\lfloor H/8\rfloor$, $\xi=1/200$, $d=\ell^{4/3}$, con redondeos admisibles y la raíz de [412]. Hay margen en (3) y $T_d\asymp\ell^{-97/600}$. El cociente $q_H/(\sqrt\ell R)=\ell^{9/10}$ impediría justificar la pendiente directamente a partir del presupuesto inicial. Después de liberar $A^-$ queda $O_\alpha(K\ell^{-1/10+\alpha})$ para el cociente con $a_1$. Esta prueba también exige distinguir $B$ de orden $\ell^2$ del tope visto en la fibra.

## 4. Propagación, malla, duración y estimación directa

**Propagación.** En [373, §3] ambos pagos originales pertenecen a $[0,2b]$. La proyección de $E^+$ hacia $E^-$ a distancia $b_0$ queda entre ellos y no actúa en las entradas de déficit $\le50B$, por la estimación anterior y la contracción del recorte. Para una salida de déficit $\le20b$, un minimizador con cualquiera de los pagos truncados tiene $u(s,t)\le2b$ por comparación con una entrada libre. Concatenar da un déficit en la entrada $\le22b\le50B$. Se conserva por tanto la propagación de cada pago original. [248, (2)–(3)] con [340, §4] identifican allí el desplazamiento con el costo real menos su cargo. En todo corte, aun fuera de regularidad, la diferencia de mínimos es de módulo $\le b_0$.

**Fibras y pesos.** Los dos pagos modificados son funciones de los relojes hasta $k$. En cada fibra buena esos datos son comunes y [124, §5] se aplica a ambos con tope $2b$. La estimación de déficit en la entrada se usa en la ley original, sin condicionar la ley de las fibras a su regularidad. Las restricciones de [125, §3] en cada nodo sólo ven ese tope menor. Por [373, (5)] se gana $b_0/d$ en lugar de $b/d$ en el peso puntual y sus momentos, con los mismos indicadores de nodo bueno. El cálculo usa cocientes de masas binomiales consecutivas y el módulo del filtro. Es válido para $1\le b_0\le b$ con $2b/d$ pequeño como potencia. Al interpolar el polinomio de [373, (6)] se divide la diferencia por $\theta=b_0/b$, con inversa a lo sumo polinómica. Las restricciones deterministas se aplican antes de elegir celdas y la interpolación a orden fijo conserva $\theta$ en las sumas sin vecinos. En las listas anidadas de [373, (7)] la diferencia de perfiles entre dos nodos es monótona entre sus valores extremos, de donde sale el mismo tope $b_0$.

Al restar las expansiones de [156, (6)] se conserva ese factor también en el vecino, por diferencia de productos con $|W_{i+1}^\pm|\le K b/d$ y $|W_{i+1}^+-W_{i+1}^-|\le K b_0/d$. Los precios de [373, (4)] usan la banda derecha para la disjunción y [130, §6] para el nodo malo, sin hipótesis sobre $R$. Para el residuo, los tests seleccionados leen hasta $f$ y desde $\max J+1$, como permite [151, §1] en [155, (1)] extendida por [340, §3]. Las alturas de los grupos siguen siendo comparables a $H$.

**Duración.** En [401, (3)] la lectura auxiliar se construye con el exterior y las alturas en los extremos del intervalo del menor índice. La resta es válida porque los restantes índices están a distancia al menos dos y las selecciones y filtros se tomaron en una partición común. Cada término con esa lectura auxiliar tiene media de potencia arbitrariamente pequeña al desintegrar. El precio en [401, (4)] sigue siendo $C_\alpha K\ell^\alpha (b_0/d)T_d^{j-1}$, también para $j=1$ con producto vacío.

Si cambia la lectura de último cruce, hay un corte de déficit $O(Kd)$ en el intervalo del nodo, en la raíz original. Para contar esos índices se ensanchan las celdas a $d^2\ell^\tau$ con $\tau$ pequeño frente a $\eta$ y la pérdida. Cabe [119, (3)] y cada celda toca $O(\ell^\tau)$ intervalos. Para el tiempo de encuentro sólo intervienen $m$, $p=\max J-f\asymp H$ y la posición de $J$. Las disjunciones necesarias se cobran en la ley de la raíz a presupuesto $O(Kd)$ por [119, (2)], con margen por $d/s_m$. Así [401, (5)] cuesta $C_\alpha K\ell^\alpha d\,w_H/s_H$ tras sumar $w_h/s_h=s_h$ en progresión diádica. Desaparece $d$ al multiplicar. Se obtiene [401, (1)] y, por $|\kappa_{\sqrt\lambda} p'(\lambda)|w_H\lesssim q_H H^{-1/3}$ y $T_d\le1$, la duración de [401, (2)] cuesta $\theta q_H H^{-1/3}b/s_H$ a pérdidas arbitrarias.

**Sin malla.** En la regularidad la diferencia con signo es
$$
 2\{\Phi(C_f-g^-)-\Phi(C_f-g^+)\}
$$
por [117, (1)] y [126, (4)] con [248, §3]. El módulo está acotado por $2b_0$. Para que sea distinta de cero, [126, §2] exige disjunción en las primeras $m$ filas derechas. En $f+m$ se recupera el cargo de la derecha a error $b$, por [248, (2)] con [340, §4], dejando presupuesto $\le20b$. [119, (2)] da precio $K b/s_m$ bajo el margen explícito nuevo. Resulta $C_\epsilon\ell^\epsilon b_0 b/s_m=C_\epsilon\ell^\epsilon\theta b^2/s_m$ en (4). El paso no necesita la estructura de nodos ni el umbral $x\ge23/17$ del balance previo. En todas estas aplicaciones los errores excepcionales se integran con momentos del conteo total y topes de grado fijo.

## 5. Fuentes cotejadas

Prefijos SHA-256. Para [389], [410], [373] y [401] las versiones coinciden con las de sus dictámenes individuales.

* Geometría, convenciones y precios de grupo. [08](08_geometria_minima.md) `e290b22afb1755c4`, [10](10_cortes_canonicos.md) `01bd2f9fcbc64b07`, [113](113_colas_de_charlier_por_el_semigrupo.md) `46a233703d175e83`, [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [130](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`, [341](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) `a312217bfff95b6e`, [412](412_retiradas_hasta_la_escala_del_grupo_y_orden_71_sobre_30.md) `fa66e21d7fdd06cd`.
* Selección, pesos y ventanas. [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [337](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [367](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) `56116961474f6135`, [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e`, [374](374_retirar_por_etapas_las_visitas_proximas_al_corte.md) `80959e04ce394865`, [389](389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) `5d61c1b0e0671c85`, [410](410_ventanas_temporales_separadas_para_un_grupo_retirado.md) `92f3f522cc716c36`.
* Inversión, residuo y duración. [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [151](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [155](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`, [248](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`, [373](373_diferencia_a_todos_los_ordenes_de_la_malla.md) `d98da779f5e9ea84`, [401](401_centrar_la_duracion_en_un_perfil_exterior_al_nodo.md) `a9859d51dae53c01`, [405](405_tres_correcciones_hasta_orden_79_sobre_34.md) `a3b76872b2ca2177`.
