# Revisión adversarial de [419] · Precio negativo y casi máximos en las dos puntas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [419, §§1–3](419_precio_negativo_y_casi_maximos_en_las_dos_puntas.md), SHA-256 `47936c20d8d9e30125bbbfac64f8c19825628736662a8e3ee7c9280a03c9093e`. Se sostienen las dos líneas de (1), su aplicación simultánea a los perfiles de la semirrecta con precio no positivo y la comparación del plano a inclinación efectiva acotada. No encontré una objeción que exija corregir la prueba.

La ley discreta es la ordinaria de los relojes bilaterales. La dirección $0<c\le c_0<1$ y la fase son deterministas, con uniformidad exterior. Para cada experimento se cubren a la vez las consultas en el compacto, las inclusiones temporales, los pagos, su penalización y la tolerancia. En el discreto, (1) usa la malla exacta de desplazamientos de filas. La regla continua de celdas de [413] se usa por separado para la transición.

## 1. Entradas y versiones

Las huellas abreviadas son prefijos SHA-256. Cotejé los siguientes insumos.

- La regla de actualización y las filas de partida de [59, §§1–2](59_transferencia_osbd.md) ee11e302642973a4, el precio de [208, (3)–(4)](208_forma_dual_y_curvatura_media.md) e6d08132f68154dd y las unidades de [325, (9)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) 9c3bed007210d13f.
- El paso cualitativo en compactos de [360, (1)–(2)](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) b4cedc222cc6b988, con la identificación de [376, §4](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) 89ecd94953beeeac. El descuento simultáneo de [361, (1)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) d9cb2f87a2dffe77 y el del paisaje en [362, (3)](362_entradas_simultaneas_en_la_semirrecta_hasta_el_eje.md) 48047a72342c59ec.
- Las cotas de escalas de [381, (1)](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) 83d506387d026a6a y el módulo de [383, (1)–(2)](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) e0e5a99d5e110c98. Las tasas de [399, (1)–(2)](399_potencia_uniforme_en_ventanas_crecientes_del_campo.md) 5a017b3b4496a842 y [413, (1)–(5)](413_pagos_en_las_dos_puntas_en_ventanas_crecientes.md) 09367d425d0071a3.

## 2. Centro, piso y costo hasta una fila

Escribo $\alpha_0=a_T/(MB)$ para la escala de [381], reservando $\alpha$ para el exponente de [419]. Se tiene $M=c^{-1/2}$, $T=M^2K$, $w_T=\omega B^2$ y $\alpha_0,\omega$ acotadas superior e inferiormente por constantes positivas. Para el par nominal $i,j$ pongo $b_z=(r(j-i)-T(t-s)v(r))/a_T$. El desplazamiento por $m/w_T,l/w_T$ suma exactamente los enteros $m,l$ a los índices con piso, también si son negativos. Por ello
$$
 P_z(u,v)+f(u,v)=b_z+
 \frac{H_{Ts,Tt}(i+m,j+l)+r(l-m)+a_T f(u,v)}{a_T}.
$$
El piso final añade sólo $b_z$. Con la misma convención temporal, $V_*=\max\{P_z(0,0),b_z\}=A^+(z)$ y $V_f\ge V_*$. En particular, aun si falta acceso nominal,
$$
 P_z(u,v)-V_*\le A^+(x+u,s;y+v,t)-A^+(x,s;y,t).
$$
Usar esta mayoración local deja intacta la definición con el crudo para los candidatos lejanos. En $D=0$ la diferencia es no positiva. Un crudo inaccesible jamás cumple el antecedente de la segunda línea de (1) para $h$ finito. En el evento de acceso nominal simultáneo se puede quitar el piso final porque la semilla tiene premio físico no negativo. Por [383, §1] el fallo cuesta $Ce^{-dM^2K}=Ce^{-dT}$.

Sea $\gamma=(1-\beta)/2>\alpha$. En la corona $2^{-j-1}<D\le 2^{-j}$ ambas variaciones espaciales son $\le2^{-j}$ y ambas temporales son cero. En una ampliación fija de $\mathcal C$ se dan los márgenes de duración y radio de [383] para $K$ grande. La diferencia de los argumentos de la forma es $v-u$, de módulo $\le D$, y su derivada espacial está acotada allí. Así la norma de orden $q$ del supremo de la parte positiva de la diferencia en la corona es
$$
 \le C_q(2^{-j}+B^{-1+\beta}+2^{-j\gamma}).
$$
Si la corona discreta es no vacía, $2^{-j}\ge(\omega B^2)^{-1}$ y $B^{-1+\beta}\le C2^{-j\gamma}$. Para el paisaje no aparece este término y se usa la misma derivación con $-(y-x)^2/(t-s)$. Al multiplicar cada supremo por $2^{(j+1)\alpha}$ y sumar, el costo queda acotado por $C_q\sum_{j\ge0}2^{-j(\gamma-\alpha)}$. Se obtiene una sola variable de control para todos los órdenes fijos. Si se usan mayorantes medibles distintos por orden, cabe tomar el ínfimo de los de órdenes enteros tras reunir sus conjuntos excepcionales. No se necesita escoger el exponente según el orden de momento. La absorción en la corona discreta perdería su fundamento para desplazamientos reales arbitrariamente pequeños capaces de cambiar una fila.

## 3. Dos puntas alejadas y optimización

Elijo un intervalo fijo $[s_0,s_0+F]$, $F\ge1$, que contiene todos los tiempos. En [361] tomo horizonte $FK$, escala $B'=F^{1/3}B$, origen de filas $\lfloor\theta+Ks_0\rfloor$ y tiempos reducidos $K(s-s_0),K(t-s_0)$. Para las coordenadas $X,Y$ de [361] resulta
$$
 Y=F^{-2/3}(\omega(y+v)+O(B^{-2})),\qquad
 Y-X=F^{-2/3}(\omega(y-x+v-u)+O(B^{-2})).
$$
Los errores son uniformes aun con desplazamientos sin cota. La duración regularizada es $(t-s+K^{-1})/F\asymp1$ y se vuelve a las unidades de [419] multiplicando por $F^{1/3}/\alpha_0$. Puede cancelarse la diferencia espacial nominal a distancia acotada. Para $D\ge D_0$ suficientemente grande, la separación $|v-u|\ge\delta_0D$ asegura $|Y-X|\ge dD$, mientras $1+|Y|\le CD$. Se obtiene el techo $C Z'D^{1/20}-d'\min(D^2,BD)$ para el crudo. El descuento domina $d'D$ incluso al exceder la escala $B$. El piso en cada candidato impediría usar este paso.

Para el paisaje, en $D_0\le D\le N$ uso la misma cota con horizonte auxiliar, dirección fija y los argumentos reales $x+u,y+v$. Persiste el error de redondeo indicado. Con $B\ge N$ se conserva el descuento cuadrático. Por [360, (2)] pasan al límite las potencias truncadas del supremo positivo de $(P_z(u,v)+d'D^2)/D^{1/20}$ en ese compacto. Se puede primero tomar una lista finita y después agotar un denso por continuidad. Las cotas son independientes de $N$ y se retiran ambos topes por monotonía. Este paso usa convergencia en probabilidad para los crudos y evita pedir momentos de su error sin acceso.

En [383] se dispone de momentos de $\sup|V_*|$ y del techo en $1\le D\le D_0$, con un radio fijo ampliado. Como $1/20<\alpha$, se deduce (3). Para unir (2) y (3) tomo $0<d_4\le\min(1,d_2)$ y sumo $d_4$ al control local, pues $D\le D^\alpha$ en $[0,1]$. Con $L=1+\lambda$ y $b=1/(1-\alpha)$,
$$
 P_z(u,v)+f(u,v)-V_*
 \le C Z_2^b L^{1-b}-\tfrac12 d_4 LD .
$$
Es la maximización en $D\ge0$ después de reservar la mitad del descuento. El supremo es finito y la opción de piso no aumenta la cota de la ventaja. Todo candidato dentro de $h$ vale al menos $V_*-h$, por lo cual
$$
 D\le C' Z_2^b L^{-b}+2h/(d_4L).
$$
Es posible elegir $2-\epsilon<b<2$ con $\alpha>1/4$ y después $0<\beta<\min(1/4,1-2\alpha)$. Esto da ambos exponentes, con coeficiente determinista de $h/L$. No se requiere que se alcance un supremo ni que el pago sea independiente de los relojes. Los mayorantes simultáneos permiten la lectura exterior.

## 4. Semirrecta y transición

En el compacto $j-i=K(t-s)+O(B^2)>0$ para $K$ grande. El máximo con dato inicial es el de $H_{Ts,Tt}(i+m,j)+P_m$ por la regla de [59], también si el primer cobro es ya un avance. Para $v=0$ la corrección de precio es $-rm$, anulada al sumar $a_Tf=P_m+rm$. Si $r\le0$, se tiene $f\le-\lambda u$ con $\lambda=-rw_T/a_T$. La cota de (1) para $h=0$ cubre todos los orígenes que alcanzan el valor con piso. El piso por sí solo no designa una fila. Por [208] y [325], $r/M\to-1$, $\omega\to2$ y $\alpha_0\to1$ al tender $c$ a cero. En consecuencia $\lambda/B\to2$ y $w_T(1+\lambda)^{-2+\epsilon}=O(B^\epsilon)=O(K^{\epsilon/3})$, suficiente para la cota enunciada. La comparación con la semilla en el mismo ambiente se suma por desigualdad triangular al error de [399, (2)].

Para el plano con $|\nu|\le L_0$ fijo, el dato lineal en la semirrecta entra en [413] una vez $\sqrt X\ge L_0$. En la celda $m\le w_T u<m+1$ el pago físico normalizado tiene supremo
$$
 -rm/a_T+\nu m/w_T+\nu^+/w_T=\nu^+/w_T .
$$
Incluye $m=0$ y $m=j-i$. El borde abierto explica el uso de supremo. Las filas posteriores son inviables. La función de piso es de Lipschitz uno y el costo sigue siendo a lo sumo $L_0/w_T$.

Por [362, (3)], con $Q=\sup_{\mathcal C}|\mathcal L|$, todo candidato continuo a distancia $\le1$ del supremo para cualquiera de esas inclinaciones satisface $du^2\le Z_\infty+L_0u+Q+1$. Por [383] esto proporciona un radio común de todas las normas finitas. En ese radio el cambio del supremo al sustituir $\nu$ por $\nu_0$ se acota en ambos sentidos por el radio multiplicado por $|\nu-\nu_0|$. Para [399] y [413] se fija el mismo $a_3\ge100$ admisible, con $J=0$. En el compacto el divisor de duración es acotado y $1/w_T=O(K^{-2/3})$ se absorbe en $K^{-\rho_p}$, con $\rho_p=\min(3/10,2/p)/(8a_3)$. Vale el mismo acoplamiento y las normas de crudos se leen restringidas al acceso nominal común.

Contrasté en sólo lectura [OTROS_DATOS, §4](../../avances/auditoria_kpz/OTROS_DATOS.md) 9abccf00f28cf5d9, [cierre_datos, §5](../../avances/auditoria_kpz/lecturas/cierre_datos.md) a0fdf2e34b47845a y [critica_colas, §§1, 7 y 9](../../avances/auditoria_kpz/alternativas/critica_colas.md) 525b9b25b9283aa3. La inclinación interior allí es $r\tau T^{1/3}/\sigma=\nu$. Las tres fuentes concuerdan con el alcance indicado en [419]. La comparación a $\nu$ acotado no resuelve la existencia de una dirección interior de precio cero. Las tasas cuantitativas proceden de las entradas del eje.
