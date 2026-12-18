# Programa posterior al Objetivo 2 · Identificación de la semilla

**Archivo histórico.** El desarrollo posterior está en [la guía](../README.md), con la traspuesta de la referencia en la barrera inicial y la identidad de ciclos para fijar el coeficiente cúbico.

**Estado al 13-XII, punto de partida.** Conjetura y plan de prueba. Nada de este directorio interviene en la demostración de (IB) ni en la de (CLP). La ley marginal del equilibrio y el coeficiente de la cola derecha por sí solos dejan abierta la pregunta a niveles fijos.

## 1. Una comparación de dos evoluciones estacionarias

En las unidades $\sigma=(v''\chi^2/2)^{1/3}$ y $\tau=2\sigma^2/\chi$ para alturas y posiciones, investigar los campos subsecuenciales $A$ de OSBD y el paisaje dirigido de referencia $R$. En ambos casos se espera poder comprobar composición por supremo, incrementos temporales independientes y estacionarios, localización en tubos con error menor que toda potencia de la anchura normalizada inversa y estacionariedad de la entrada $\beta(x)+2ux$, con $\beta=\sqrt2B$, y crecimiento medio $u^2t$. Se debe justificar cada entrada sin suponer autosimilitud del límite OSBD. Escribir $P_t h(y)=\sup_x(h(x)+P(x,0;y,t))$ con $P=A,R$. Usar la medida $\mu(dh)$ obtenida al añadir Lebesgue vertical a $\beta$.

Intentar interpolar, para barreras $f,g$ dadas en sendos conjuntos finitos y extendidas por $-\infty,+\infty$, la cantidad
$$
 J(s)=\mathbb E\mu\{h\ge R_s f,\ h\le -A_{s,T}^{\top}(-g)\}
$$
con los dos campos independientes. Si el adjunto estacionario de $R$ es la evolución por ínfimo con núcleo traspuesto, un cambio $s\mapsto s+\delta$ se reduce a comparar las probabilidades de
$$
                       h\ge F,\qquad P_\delta h\le G
$$
en el mismo $h$ de entrada y con barreras exteriores independientes de esa losa. Promediar sobre traslaciones horizontales y verticales independientes de $f$ y $g$ en intervalos fijos. Una diferencia $o(\delta)$ uniforme después del promedio identificaría la transición contra pruebas de orden. Recuperar las barreras fijas, las leyes de evolución desde datos deterministas y finalmente la ley del campo. Verificar los requisitos exactos de la caracterización de Dauvergne y Zhang.

## 2. Observaciones disjuntas

Con $r=\delta^{2/3}$, $q=r^{1-\epsilon}$, $l=r^{1-\epsilon/2}$, observar trozos alternados de $h$ y $h'=P_\delta h$, dejando huecos de longitud $q$ en los cambios. En el paso de $h(a-q)$ a $h'$ en $[a,b]$ y de allí a $h(b+q)$, localizar los cambios de altura $X=h'-h$ en tubos de radio $l/8$ y usar la independencia de tubos disjuntos. Quedan dos incrementos gaussianos de longitud $q-l$. Basta comparar a cualquier orden fijo los momentos de
$$
 U=h'(a)-h(a-l),\quad V=h(b+l)-h'(b)
$$
contra cualquier prueba acotada de $W=h'(\cdot)-h'(a)$ en $[a,b]$. En efecto, la convolución gaussiana en los dos huecos exteriores debe dar por Taylor un error en variación total $O_m((l/q)^{m/2})$.

Al inclinar en las dos ventanas contiguas de longitud $l$ la **salida**, la esperanza se calcula por sus incrementos brownianos. Al reescribir la inclinación en términos de la entrada aparecen los términos $uU+wV$ y dos corrientes exteriores $-uX(a-l)+wX(b+l)$. Estas últimas se desacoplan tras la localización y la inclinación de la entrada. Para calcular sus contribuciones, buscar una identidad de series formales, orden por orden, para la corriente en un salto de deriva. Usar la estacionariedad, la separación espacial de dos saltos, composición temporal y la cota $O_m(t^{m/3})$ para eliminar todos los coeficientes del logaritmo salvo el cúbico. Fijar éste por la respuesta media $u^2t$. Comparar con [E, §10.7](../../../notas/E/OSBD_limite_singular.md) en el caso OSBD. Controlar decisiones adaptativas por el número de finales posibles de **un** trozo y por el número de trozos, evitando sumar los errores sobre todas las particiones.

## 3. La pérdida en un cambio

En celdas de longitud $q$, la altura conocida al inicio de una celda aproxima ambas alturas en esa celda y la siguiente con tolerancia $\alpha=q^{1/2-\epsilon}$. Se empezará por la entrada y se certificará de antemano la restricción no observada en cada celda. Si en la siguiente la restricción opuesta pudiera ser activa, y la presente es segura en ambas, omitir la celda en curso y cambiar. Si una de esas dos comprobaciones de seguridad falla, descartar. En el evento verdadero, un descarte ha de dar dos casi contactos opuestos próximos.

El costo de las dos traslaciones verticales es $O(\alpha^2)$. Para cada celda las condiciones sobre el browniano centrado allí para que sea casi máximo y casi mínimo respecto a dos perfiles son monótonas en sentidos opuestos. Harris y las dos traslaciones espaciales deben dar dos factores $O(\alpha^{2-o(1)})$. En efecto, agrupar en bloques de longitud $\alpha^2$. Un cambio de Cameron–Martin de energía acotada que levanta el bloque fuerza a que el máximo global se halle en el bloque ampliado. Hölder y suma dan una cota para el número medio de bloques casi ganadores uniforme en el perfil. En volumen $r^{-O(\epsilon)}$ el costo total sería $r^{-O(\epsilon)}q^{-1}\alpha^6=o(\delta)$.

## 4. Relación con las ideas del eje

Leídos [108](../../../eje/avances/108_error_condicional_de_una_franja_intermedia.md), [109](../../../eje/avances/109_segundo_momento_con_los_mismos_relojes.md), [111](../../../eje/avances/111_ventanas_multiples_con_un_presupuesto_global.md) y [112](../../../eje/avances/112_dispersion_en_todas_las_cadenas_casi_optimas.md) en la versión del 13-XII. Es útil condicionar por el exterior de una franja y reservar una ganancia para sumar las sustituciones. Las potencias de $\ell^{-1}$ y la rareza cuando $a^2/\ell$ es pequeño no dan esa ganancia a densidad fija. Aquí se busca reemplazarlas por separación de observaciones del equilibrio límite y por el costo de dos casi contactos. [115](../../../eje/avances/115_arranque_directo_y_pendiente_de_apoyo.md) y [116](../../../eje/avances/116_campos_conjuntos_y_umbral_de_la_pendiente.md) proponen comparaciones y correcciones del centrado en rangos de potencias con $\ell\to\infty$. En esta línea se trabaja con la forma exacta y con (CU). No se presupone la estimación de comparación de campos de esas notas.
