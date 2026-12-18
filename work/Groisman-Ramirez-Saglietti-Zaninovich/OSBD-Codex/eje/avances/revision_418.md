# Auditoría adversarial de [418] y de su verificación racional

**15 de diciembre de 2026. Dictamen favorable.** Revisé [418](418_el_orden_43_sobre_18_con_tres_correcciones.md) `34e82e178192eaa5b730c842f0ad7cb372de3ce92849723f1e21653752f4d867` y [balance_418.py](balance_418.py) `63b38eb0b9364bf946211261cc528919718849edfaaf3a1ec33fb9b2a18d0a87`. Obtengo (1) con el orden $43/18$ a pérdida arbitraria y el umbral suficiente $a<13/16$ para potencias positivas fijas. No encuentro una brecha pendiente. Recalculé los precios a partir de los productos originales y maximicé sobre otra subdivisión exacta del dominio.

Tomo [417, (1)–(2)](417_separacion_del_conteo_en_la_suma_simple_de_las_retiradas.md) `fd3ab3fab14bcf7e9ae45822024bd0b798e1d1110d2167e1607e47f644a42c54` como lema. Lo cubre la [revisión de 417](revision_417.md) `dd149a59aca85704`. Verifiqué las aplicaciones de sus cinco filas y los márgenes de las estimaciones a las que remite. De [412] se necesitan el marco, la geometría de las retiradas, la receta de duración y el paso a los centros. Sus cortes de potencias y su balance anterior no se usan como premisas del nuevo.

## 1. Calibración, signos y esquina

Son $M=\lceil\ell^{120}\rceil$ relojes ordinarios de Poisson de tasa uno, independientes, en tiempo $M\ell$. Los intervalos $U$ de [265, (1)] tienen $\lceil\ell^{60}\rceil$ filas y márgenes $\ge M/5$. Centrar $R_*$ filas en $U$ con cualquiera de los redondeos centrales deja esos márgenes a todos los padres. Las filas, las subdivisiones y los parámetros se eligen antes de observar los relojes. Con la convención de [117] las identidades se conservan incluso en inviabilidad. La probabilidad de ésta es $\le M e^{-\ell}$ por las $M$ ventanas sucesivas de longitud $\ell$. Los momentos del total de marcas absorben cualquier cambio de convención en esa excepción.

Las alturas diádicas $H_0,R_{\rm alto}$ dividen $R_*$. Para $0<\tau<\min(\epsilon,1/100)$ fijo y $\ell$ grande tenemos $\ell^2\le R_{\rm alto}\le\ell^3$ y $2H_0>\ell^{1/6}$. En [340, (3)] la normalización es por $R_*$ y la cota es para la suma de las medias de los bloques. No hace falta igualar las medias de dos posiciones. El error de calibración por fila y el de [370, (4)] en las hojas, antes de pérdidas, son
$$
   \frac1{\ell s_{R_{\rm alto}}}\asymp
       \ell^{-3/2-(8/3-\tau)/3}=\ell^{-43/18+\tau/3},
   \qquad
   \ell^{-5/2}H_0^{2/3}\le\ell^{-43/18}.
$$

En [117, (1)] se resta $\delta$ al sumar los dos costos. Al sustituir cada $\delta$ por la pareja $Z_{r_*}$ se resta una vez cada pareja interior a un bloque alto, bien en su hoja, bien en el único padre cuyo corte la separa. El argumento de [400, §3] funciona sin cambios con la altura superior acortada. Hay $R_*/R_{\rm alto}$ parejas de menos frente al conteo de una por fila. Por [265, §2] el ajuste cuesta por fila $O(\ell^{-2}/R_{\rm alto})$ en media. Un error $O(\ell^\alpha P_H)$ por padre determinista da $O(\ell^{-43/18+\alpha})$ por fila y nivel.

En [129, (3)] los tres signos son $+,+,-$ antes de sumar la esquina. Para $H\le\ell$ uso [400, (3)] sobre la esquina menos la pareja. El término de $l^{5/3}$ tiene potencia relativa $5y/3-x+\Gamma=0$, el de $H^{2/3}$ tiene $\Gamma-1-x/3\le-1/6$. Para $H>\ell$ basta $|\mathbb E Z_{r_*}|\lesssim\ell^{-2}$ por [265, §2]. El orden de enumeración de [129, §2] deja dos intervalos exteriores deterministas en cada sumando de la esquina, como requieren [252, (2)] y [403, (2)]. En el primer tramo $1+x\le 2-1/100$. Para los otros dos, los márgenes del exponente $2+2\rho/3-\eta$ respecto de $1+x$ son al menos $99/1000$ y $\tau/12$. El último proviene de $1-2/3-1/4=1/12$. La elección efectiva $1-\tau$ es estrictamente menor que uno y [344, §1] y [403, §1] permiten $\gamma=1/1000$ independiente de $\eta$. La potencia relativa del primer precio de esquina queda acotada en los tres tramos respectivamente por
$$
     -2741/4500,\qquad -223/2250,\qquad -41/4500 .
$$
Para esta última cota numérica se mayoró $\rho$ por uno. El término de $l^{5/3}$ vuelve a dar cero. Se puede fijar por ejemplo $\tau=\min(\epsilon/2,1/200)$ antes de elegir todas las demás pérdidas. Las constantes de [403] pueden depender de esa elección.

## 2. Geometría y clases

En el cierre $-5/6\le x\le5/3$ vale $-5/6\le y=3x/5-1/3\le x$. En el primer tramo $y\le y(12/25)=-17/375$, en el segundo $4x/3-4/9-y=11x/15-1/9>0$. Por ello $y\le Y_*$ incluso en los dos cierres de la transición. Con $R_j=2^jl$ y $Y=y+j\log_\ell2$,
$$
    \ell^{1+Y}/32\le R_j\le\ell^{1+Y}/16,\qquad
         R_j/5\le m=\lfloor R_j/4\rfloor\le R_j/4
$$
uniformemente para $\ell$ grande. Antes del paso $j$ se quitaron $R_j-l$ filas y por eso el hueco mide $R_j$ o $R_j+l$. Su centro deja ambos márgenes y $f-\max A^+\le2R_j$. En el último paso $N$ se tiene $Y_*-\log_\ell 2<Y_N\le Y_*$. La última interacción se mide centrando el hueco **posterior** y usando $m_N\asymp\ell^{1+Y_*}$. La pérdida total de filas $2R_N-l\le H/8$ deja tamaños $\ge5H/16$. Los extremos lejanos distan $O(H)$ de $f$ en ambos sentidos. En cada resta se mantienen los parámetros comunes de los dos signos. Se pueden cambiar entre restas porque se telescopan las interacciones originales sin parámetros de malla.

* Para $x\le0$ se tiene $2+3Y-x\ge1+(4/5)x\ge1/3$. Por tanto $m^3/H\ge\ell^{1/4}$ para $\ell$ grande incluso en la alejada. Sirven [410, §1] en las restas, [348, §5] en la alejada y [411, (1)] al usar el segundo paso. Los cargos son cero.
* Para $0<x\le19/50$ e $Y\le0$, $H\le\ell^{69/50}<\ell^{7/5}$, $R\le\ell$ y $1+Y\ge2/3>3/5$. Entran [389, §1], [409, §1] y [416, §1] con $m\asymp R$ y el mismo cargo izquierdo, el de $A^-$ por [379, §2]. [389] sustituyó el antiguo mínimo de $R$ de [374]. La amplitud $b_0$ es comparable con $\ell^\xi$.
* En la media efectiva $0<x\le12/25$, $Y\le9/50$ y, si $Y\le0$, $x>19/50$. Así $1+Y\ge1-79/750>18/25$, $m\le\ell^{6/5}$ y $H<\ell^{17/10}$. Rige [379, §§1–2] con cargos de $v_2$, iguales a izquierda si $R\le\ell$. La duración de estas restas y de las cortas positivas puede pagarse por signo con [391, (1)] donde se use $e$.
* En la alta se usa la otra regla de [416, §2], con cargos por longitud para $v$ y pago a la entrada de [373]. Vale (3) de [416] con $\rho=1/4$ pues $1+Y\ge1-17/375$ y $1+Y+1/2-p\ge 911/750$. Esto incluye $R<\ell$. La razón $b_0/b$ tiene potencia $\max(Y,0)/2-p$ salvo constantes, incluso cuando $R$ está a factor acotado de $\ell$. Para $\Delta\le g_*$ se usa sólo [416, (4)] y en el resto [401, (2)] en su alcance ampliado. Aquí la duración recibe la misma razón de amplitud.
* Las alejadas con $x>0$ usan [417] con [340, §4] y, dentro del tramo de doble malla, [402, (1)]. El margen sobre $2b$ basta en la inversión con pago de entrada. Las alturas superan a veces los topes de [152, §1] para $H,m$, expresamente sustituidos en esas extensiones. En todas las clases $H<\ell^3$, $H/M$ pierde una potencia, $m$ crece al menos como una potencia fija y $B=o(s_M)$. Los grupos no se eligen según los relojes.

## 3. Cálculo independiente del balance

Escribo $h=1+x$, $r=1+Y$, $s=1/2+h/3$, $\sigma=1/2+r/3$, $t_0=h-43/18$. Son las potencias de $H,m,s_H,s_m,P_H$. En esta sección se omiten pérdidas arbitrarias. Sea $p_0$ la potencia de $b_0$, que es $p$ en la alejada y $\max(0,Y)/2$ en las restas. En la corta esto vale cero. De [417] salen las potencias $\delta_0=p_0-p$ para la razón de amplitudes y $\delta_1=\delta_0+Y-u$ en la corta, $\delta_1=\delta_0$ en las otras, para la razón del nodo malo y el vecino. En la alta ambos factores son $\ell^{\delta_0}$ a constantes. Resultan $-g_0,-g_*$ respectivamente. Poniendo
$$
    L=2p+2u-\sigma,\quad
    w_0=x+u-h/3+p-s,\qquad
    F=x-h/3+p+u-\sigma,
$$
obtuve $L-t_0=\Delta$, $w_0-t_0=w$ y $F-t_0=E+u$. En particular el precio de duración directa cambia de signo relativo en $x=-2/3,4/3$, y en la alta con malla se usa $w+\delta_0$. Para $D=\sigma-a_d$ y $z=p+s-2D$ los tres precios de malla, antes de restar $t_0$, son
$$
   L+\delta_1+4(D-\sigma),\quad
   L+\delta_1+p-D,\quad L+\delta_0+64z .
$$
No se trasladó el ahorro de soporte al resto. En la alta con malla los dos primeros productos de [401, (2)] tienen potencias $x+z+\delta_0-2h/3$ y $x+z+\delta_0-s$, sin $D-\sigma$.

En [417, (1)] la primera potencia sale de $x+\psi+p_0-\sigma-2r/3$, que al restar $t_0$ da $I$. Los órdenes siguientes al simple dan $x+2z+u-2h/3$ y $x+2z-s$. Para el costo menos conteo la base es $x+z+D-\sigma-s$. En $x\ge0$ se agrega
$$
  \delta_0+\min(0,\max(\zeta,x+2\zeta)),
$$
pues para las medias y alejadas $\zeta=0$. En $x\le0$ se suma $\zeta$ y el máximo correspondiente a [390, (3)]. En efecto los términos comunes tienen potencias $s-1$ y $h-1$. Para $x\le-1/2$ se usa la alternativa de potencia $1/4+3(x+\zeta)/4$ y para $x\ge-1/2$ la de [372, (3)] con $3(x+\zeta)/4$ y $2(1/4-h)/3$. Sirve cada alternativa por separado en el empalme. En la corta de $x=-1/2$, $Y=-19/30$, la primera da $-1/40$ de potencia total relativa. Ignorar $\zeta$ sólo dentro del soporte da $1/120$, como advierte §3.

Finalmente, con $D_e=\sigma-a_e$, $z_e=s-2D_e$, [412, (6)] da $w_0+z$ y las seis potencias
$$
 F+\{4(D-\sigma),4(D_e-\sigma),z+D-\sigma,2z,z_e+D_e-\sigma,2z_e\}.
$$
Las tres restantes son
$$
  x-h/3+\{z_e+x-2h/3,\ z_e+x-s,\ x-h/3-s\}.
$$
Aquí el factor $Q_H$ acompaña a todos los sumandos con $F$ por [411, (1)] para $H\le\ell$, mientras que $Q_H=1$ en [391] y [402]. No se ha puesto $b$ dentro de $T'_e$.

## 4. Cobertura, programa y holguras

Ejecuté `python3 -B avances/balance_418.py`. Los 74 vértices y las 1289 evaluaciones se reproducen. El programa calcula las intersecciones de rectas y conserva las del triángulo inicial, aun si algunas luego carecen de clase. Las dos reglas para el extremo final dan en $12/25$ los valores $9/50$ y $44/225$. Se incluyen ambos segmentos límite, sin usar los lemas de la derecha sobre una etapa efectiva de la izquierda. La primera regla cambia de rama en $9/50$ y la segunda en $4/3$.

Los cambios de $J_+$ en la corta se encuentran en $2x+Y=0$ y $x+2Y=0$. La transición a directa en la alta está en $\Gamma-x/2-Y/3=0$ para $Y\le0$ y en $\Gamma-x/2+Y/6=0$ para $Y\ge0$. En la corta la diferencia de los argumentos de $4a_d$ es $1/3-2x/3+Y$, en la media es $1/3-2x/3+\max(Y,0)/2$ y en la alejada $1/3+x/3-p>0$. Así quedan cubiertos todos los cambios internos. Para $Z_*$ basta maximizar las afines individualmente en cada cara. El código une las dos listas en $x=-1/2$, controla ambos precios en $x=0$ y ambas reglas de $a_e$ en $x=-1/4$. En $-2/3,4/3$ ensaya también la duración directa. No se omiten los segmentos de las alejadas ni sus puntas.

En mi segunda cuenta, con fracciones, recorté el triángulo inicial de vértices $(-5/6,-5/6),(5/3,2/3),(5/3,5/3)$ por semiplanos de cada clase, usando las caras de igualdad para las alejadas. Subdividí por las franjas de $x$ del soporte y la duración, por el signo de $Y$, los de $x+\zeta,x+2\zeta$ en las cortas positivas y finalmente por el signo de $L+\delta_1-t_0$ en las altas o de $L+\delta_1-F$ en las otras. Para cada recta $f=0$ y arista $[v,w]$ con cambio de signo el nuevo extremo es $(f(v)w-f(w)v)/(f(v)-f(w))$. En la igualdad se retienen ambas caras.

Obtuve 16, 8, 10 y 10 posiciones distintas en las clases corta, media, alta con su directa y alejada respectivamente. Esta partición local evita los cortes irrelevantes de otras clases. Coincidieron los 26 máximos de la tabla. En un segundo contraste evalué los productos de §3 en las entradas individuales del programa y coincidieron las 1289 potencias. Los mínimos antes de pérdidas son

| Diferencia | Mínimo en sus usos |
|---|---|
| $\sigma-p$ | $2/9$ |
| $a_d$ | $0$ |
| $D-1/2$ | $1/18$ |
| $D-p$ | $25/72$ |
| $D-2p$ en cortas y medias | $23/90$ |
| $D_e-1/2$ | $13/450$ |
| $D_e-p$ | $2197/4500$ |
| $D_e-2p$ en cortas y medias | $1117/4500$ |

El máximo de $z$ es $-5/72$ en la alta de $(5/4,5/12)$. El máximo estrictamente negativo más próximo a cero es $-7/2250$ en $E+z-a_d+u$ para la media de $(12/25,-17/375)$. El cero de $a_d$ permite usar $d=s_m\ell^{-a_d-\theta}$ con $\theta>0$ fijo. En los topes directos la potencia de $B$ es a lo sumo $2p+\xi$, en los de entrada la de $2b$ es $p+\xi$. La potencia efectiva de $T_d$ es $z+\xi+2\theta$. Se eligen $\xi,\theta$ positivos suficientemente pequeños para los márgenes y el presupuesto final, luego un margen común menor y las pérdidas internas. La perturbación de las potencias de la tabla es $O_{64}(\xi+\theta)$ y los ceros se absorben en la pérdida permitida. Las etapas y los niveles aportan a lo sumo dos factores logarítmicos por fila. No se suma un máximo sobre los padres dentro de una esperanza.

## 5. Consecuencias

Por [265, §2] las medias individuales y las de las parejas se sustituyen en el mismo $M$ con errores por fila $O(\ell^{-30})$ y $O_\beta(\ell^{-12+\beta})$. Con §1 se obtiene
$$
 v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
           -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-43/18+\epsilon}).
$$
[143, (1)] y [160, (1)] dejan $c_{\rm ind}-J_*$ en el término cuadrático de la pérdida, que entra con signo negativo en $g$. Por [265, (2)] se despeja $T$ con el mismo orden pues tanto el logaritmo a cinco medios como $\ell^{-2}(j-J_*)$ son más pequeños. Es uniforme en los intervalos deterministas $U$ indicados, sin deducir una estimación de media absoluta del costo aleatorio.

La altura de [407, (1)] admite el desplazamiento determinista del umbral por $k(g-g_3)/(\sqrt\ell k^{1/3})$. Con [63, (1)] puntual en $m=\infty$ da el costo anunciado en Kolmogórov, también en los crudos, con $B$ el parámetro fijo de perturbación de [407]. La afirmación de tasa trasladada se refiere a la función de distribución.

En las tres cartas de [326, (2)–(4)] los centros se escriben $n g+b_\ell L$ con pares $(n,L)$
$$
  (K(t-s),\widehat w(y-x)),\quad
  (j-i,w_K(y-x)),\quad
  (j-i,T(t-s)-\ell(j-i)).
$$
En la tercera se trata de los índices efectivos. Los tiempos del centro siguen siendo nominales. Se cumple $|n|\le C_{\mathcal C}K$, $|L|\le C_{\mathcal C}\ell K^{2/3}$ para todas las elecciones de [406, §1]. Así [115, (2)] y el cambio de valor agregan, tras dividir por $s_K$ o $\widehat s$,
$$
    C_{\epsilon,\mathcal C}
         (K^{2/3}\ell^{-26/9+\epsilon}+K^{1/3}\ell^{-2+\epsilon}).
$$
El acoplamiento y las tres lecturas de [406, (4)] se mantienen para el piso. El acceso común permite el mismo paso en probabilidad para los crudos, sin adjudicarles momentos en inviabilidad. Con las perturbaciones que se anulan en esas unidades se conserva la reflexión espacial de la tercera carta. Se requiere $\nu<13/3$ para anular la primera potencia con alguna pérdida positiva y $\nu<6$ para la segunda. Así basta $\nu<13/3$, que equivale en potencias fijas positivas a $a<13/16$ por $a/(1-a)<13/3$. Quedan fuera la igualdad y el coeficiente total a cinco medios.

## Versiones de las principales entradas

Prefijos SHA-256 al realizar los cotejos. En las notas de [336] en adelante que figuran aquí las versiones coinciden con las huellas de sus respectivos dictámenes.

* [63](63_densidad_uniforme.md) `e0da2775f98d7d15`.
* [115](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`.
* [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`.
* [129](129_cancelacion_y_expansion_con_error_235_sobre_126.md) `1f0dcbbaa32d79ce`.
* [143](143_tercer_termino_del_costo_individual.md) `08e20f4c5a0f0836`.
* [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`.
* [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`.
* [160](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) `1372af17861c2b17`.
* [161](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) `d76daca9c3cc9f84`.
* [248](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`.
* [252](252_amplificar_con_las_visitas_exteriores_fijas.md) `0ae71438f3f3acc1`.
* [265](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82`.
* [326](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89`.
* [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`.
* [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`.
* [344](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) `41b429163c066cef`.
* [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`.
* [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`.
* [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e`.
* [370](370_parejas_con_exigencias_intermedias_y_borde_exacto.md) `cf0dcf710ba14ce9`.
* [372](372_el_soporte_en_el_costo_individual_de_visita.md) `0963c1ccd68ea2c2`.
* [373](373_diferencia_a_todos_los_ordenes_de_la_malla.md) `d98da779f5e9ea84`.
* [379](379_retirada_con_cargo_directo_y_doble_malla.md) `f5f547d59f98df06`.
* [389](389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) `5d61c1b0e0671c85`.
* [390](390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md) `13287c3256d100cb`.
* [391](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) `00309d75ff44922f`.
* [400](400_pareja_del_corte_con_las_exigencias_exteriores.md) `d9c2b565480d9355`.
* [401](401_centrar_la_duracion_en_un_perfil_exterior_al_nodo.md) `a9859d51dae53c01`.
* [402](402_inversion_de_la_duracion_con_pago_en_la_entrada.md) `68f174f12f7a4373`.
* [403](403_bandas_a_la_distancia_de_las_dos_omisiones.md) `fd5250c84aa14519`.
* [404](404_una_omision_en_la_cara_opuesta_a_la_malla_de_duracion.md) `a776d5c2203386fe`.
* [406](406_tres_campos_en_ventanas_crecientes_sin_grado_fijo.md) `677500df061e9c43`.
* [407](407_la_tasa_de_una_altura_y_las_pruebas_de_dos_extremos.md) `d437bab528f4528d`.
* [409](409_resta_de_pesos_en_un_nodo_alejado_de_la_lectura.md) `c22f83b84c21ad48`.
* [410](410_ventanas_temporales_separadas_para_un_grupo_retirado.md) `92f3f522cc716c36`.
* [411](411_soporte_de_las_sumas_parciales_al_elevar_el_sufijo.md) `b22e285a9d576063`.
* [412](412_retiradas_hasta_la_escala_del_grupo_y_orden_71_sobre_30.md) `fa66e21d7fdd06cd`.
* [415](415_el_conteo_centrado_bajo_las_diferencias_segundas.md) `56cb4b0f06888f88`.
* [416](416_dos_extensiones_para_retiradas_menores_que_ell.md) `ad7691cde2f9b55c`.
