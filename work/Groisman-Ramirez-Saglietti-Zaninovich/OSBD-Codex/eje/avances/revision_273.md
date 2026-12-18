# Revisión adversarial de las aristas de déficit moderado

**14 de diciembre de 2026. Dictamen favorable desde [272, (2) y (4)].** Revisé [273](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md), versión a82066016d1b5d79, tomando como entrada [272](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md), d2013a5779e9764c, que ya cuenta con [dictamen favorable](revision_272.md). Quedan verificadas (1), (2) y la extensión de [256, (1)] a destinos fijos arbitrarios. No encontré una brecha en la implicación. El término $\eta A$ permanece y $A$ incluye los déficits altos.

## 1. Candidatos, leyes y cruces

Se trabaja con gradientes enteros ordinarios en equilibrio bilateral, con el perfil de cada corte determinista independiente del futuro. Las modificaciones se hacen anclando antes de $-N-S$ y sin cambiar de ancla entre los dos destinos. Para las comparaciones que llegan más atrás basta la ley bilateral en diferencias. La separación temporal de las dos observaciones sólo entra a través de los premios futuros crudos, con $-\infty$ en falta de acceso. El primer tiempo terminal es cero.

En $J_i$ ambos precios de referencia $P_i,Q_j$ son finitos. La lista $b_{i,k}$ tiene soporte en la unión de los dos conos y $b_{i,i},b_{i,j}\ge0$. Si no existe $P_j$ vale $e_i=0$. Estos datos se leen con el futuro. La dependencia en el corte es medible por realización en los conos finitos de las dos consultas durante el intervalo acotado. Si la primera época es la de $G$, se cuentan los posibles $j=i+1$ con acceso a ese destino. Si es la de $F$, se cuentan los $i$. Así
$$
 \int_{-N}^{0}\mathbb E\sum_i {\bf1}_{J_i}\,du\le N+N^2/2 .
$$
Esto verifica la hipótesis de finitud de [272, (1)] y no deja ese factor en el precio de los fallos.

Cotejé [15, (Cruce-único)](../../avances/auditoria_kpz/prueba/15_aristas.md), 83f93389ec01586b, y la [lectura de cruces y niveles](../../avances/auditoria_kpz/lecturas/arista_nueva.md), 860f8c6e090241d2, referida a la versión 6c15b6af4a1193a4. Reconstruí el paso para la versión presente. La parte de asociación de esa fuente no se utiliza.

Cuando $F$ es anterior, en su época y columna $x$ se tiene
$$
 P_k=H(k,x),\qquad Q_k=\max_y\{H(k,y)+C_y\}.
$$
En tiempos iguales basta el premio de duración cero. Para $k'<k$ con acceso a $x$ y $y\le x$ accesible desde $k$, las trayectorias $k'\to x$ y $k\to y$ se encuentran. El intercambio da acceso desde $k'$ a $y$ y
$$
 H(k',y)-H(k',x)\ge H(k,y)-H(k,x).
$$
Para $y\ge x$ se propaga la misma prueba estricta hacia índices mayores. La unión sobre $y$ descarta de la primera clase un segmento inicial y otro final del intervalo con acceso a $x$. Fuera de éste todo origen viable es de la segunda clase. Queda un intervalo de la primera, admitiendo vacío. Cuando $G$ es anterior, en la lista viable
$$
 Q_k>P_k+l\quad\Longleftrightarrow\quad P_k\le Q_k-l-1.
$$
La integralidad es necesaria en el caso de dos accesos y la equivalencia sigue siendo cierta con sólo uno. Ahora es la segunda clase la que forma un intervalo. En ambos casos a lo sumo una arista adyacente pasa de la primera clase a la segunda, con independencia del orden espacial de los destinos. Si coinciden ambos puntos $J_i$ es vacío.

Como control de lo que podría fallar, en las filas $0,1,2$ tómese la palabra de marcas $(0,0,0,0,1,2)$, con $F$ en la fila uno tras las dos primeras y $G$ en la fila dos tras las seis. Para los orígenes $0,1,2$ se obtiene $P=(-\infty,0,-\infty)$ y $Q=(6,2,1)$. Para $l=2$ las clases son segunda, primera, segunda. Hay dos cambios y sólo uno del sentido requerido. Estos valores son independientes de las marcas exteriores por la orientación. Esta palabra confirma que no se debe suponer monótona la diferencia. Como control finito adicional recorrí en memoria todas las palabras de seis marcas sobre cinco filas con primera lectura tras dos, cuatro o seis, ambas asignaciones de los destinos y todas sus filas. Para los 7318 pares distintos de listas y los niveles enteros de $-7$ a $7$ se verificó la unicidad en ese sentido. La demostración general es la de los intervalos.

## 2. Amplificación con los dos tiempos

Revisé [256, §§1–4](256_amplificar_un_optimo_entrante_en_la_arista.md), 373005e0fdd0e632, su [dictamen](revision_256.md) y la contracción de [254, §§2 y 4](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269. No se necesitan las identidades de masa o coalescencia de [254, §1]. Para $Y=h_i(u)$, $b_*=Q_j-P_i$ y $\Delta_p=Q_p-P_p$ en las filas viables,
$$
 F\le Y+P_i+z,\qquad G\le Y+Q_j+z,\qquad h_j(u)\le Y+z,
$$
$$
 \Delta_i-b_*=Q_i-Q_j\le z,\qquad b_*-\Delta_j=P_j-P_i\le z.
$$
Las últimas relaciones siguen de $d_i\le z$ y $e_i\le z$ respectivamente, permitiendo $-\infty$ en el miembro izquierdo. Por $J_i$ el intervalo $[\Delta_i,\Delta_j)$ es no vacío. El entero más próximo a $b_*$ en él dista a lo sumo $z+1$, incluso cuando alguno de los extremos no es finito. La elección de $l$ no consulta datos previos al corte.

Al seguir desde una fila de la primera clase un óptimo hacia $F$ hasta un corte posterior anterior a ambos destinos, el premio $P$ se descompone con igualdad y $Q$ domina la suma del mismo prefijo y la continuación hacia $G$. Se conserva $Q\le P+l$. Siguiendo $Q$ desde la segunda clase se conserva la desigualdad estricta opuesta. De ahí la monotonía temporal de los dos máximos laterales y la conservación de la clase aun cuando no haya orden global de las diferencias en el espacio.

La contracción en la última unidad no toca los dos premios desde $u$. Preserva el orden de toda pareja de marcas en filas iguales o vecinas, por lo que se recupera el conjunto movido. El costo de densidad sobre el evento restringido es $\le(1+1/K)^K$. Las historias previas a $u-1$ se conservan junto con las posibilidades de terminación y su número de cobros, por conmutación de las actualizaciones de listas de caminos en filas no vecinas. Esto conserva $V_i$. La prueba puede escoger de nuevo un óptimo admisible.

Para $m=4(z+1)$ las primeras inserciones dan altura $Y+m$ en $i$. Un camino que cobra $p$ de ellas gana a lo sumo $p$ respecto de la altura original de su fila final. En cada marca nueva la fila anterior estaba a lo sumo a la altura de la ocupada antes de las modificaciones, así que esto vale también para avances. La especial queda aislada en $j$ y sólo modifica esa fila en la entrada al futuro. Por comparación directa, en la imagen se tiene
$$
 F'=Y+m+P_i+\alpha,\quad G'=Y+m+1+Q_j+\beta,\quad
 0\le\alpha\le2z+1,\quad 0\le\beta\le z.
$$
La cota de $\alpha$ en la fila $j$ usa $e_i\le z$, o se descarta esa opción si no existe. Estos valores dan $|l-(G'-F')|\le4(z+1)$ y las dos tolerancias laterales de [256, (4)]. Todo ganador de la primera clase queda fuera de $j$ y exige $p\ge m-z$. Para la segunda, fuera de $j$ se exige $p\ge m+1-z$ y en $j$ basta notar que el puntaje hasta esa fila es $\le Y+z+1+p$ para concluir $p\ge m-z$.

Si ninguno de los máximos crece, ambos son finitos desde $u-S$ y sendas continuaciones óptimas siguen siendo ganadoras, realizan las alturas en $u$ y conservan clases disjuntas. Por $2(m-z)>m$ comparten una marca nueva. Justo después de ella están en la misma fila, contradicción anterior a ambos destinos. Si un máximo comienza en $-\infty$, ya se fuerza su crecimiento.

La marca especial en la imagen debe ser la última de $j$ antes de $u$. Retirada ésta, el mismo óptimo de longitud mínima hasta $i$ debe cobrar las $m$ marcas en toda posible inversa y su longitud es $\le S(1+\epsilon)+m$. Por Mecke para tuplas etiquetadas el costo de multiplicidad y densidad es a lo sumo
$$
 e(K+1)\left(\frac{S(1+\epsilon)+m}{(S-1)(1-\epsilon)}\right)^m .
$$
En cada ambiente de llegada $G'-F'$ es fijo para el conteo en todos los cortes. Hay a lo sumo $8(z+1)+1$ niveles. Por nivel y máximo hay a lo sumo $2z+2$ aumentos con valor posterior en la banda exigida, incluido el primero desde $-\infty$. Cada uno cubre un intervalo de cortes de longitud $\le S$. Se cuenta una sola arista por corte y nivel por §1. El resultado es $CS(z+1)^2$ antes de multiplicar por el costo de Mecke. Ningún factor depende del intervalo entre las épocas finales.

## 3. Iteración de semillas y última comparación

De [257](257_losas_aptas_para_amplificar_y_comparadores_lejanos.md), dc4190d0722cda0d, se toman la construcción de §3 y los conteos de §4, revisados en el [dictamen anterior](revision_257.md). Se reemplazan los pagos bajo la medida de aristas y la prueba de la última desigualdad de entrada. No se requiere [257, (2)] ni se impone el inicio del rango de ese lema.

Sea $r$ entero grande, $r\le M^{1/10}$ y $S=r^{200}$. Para cada $D_0$ en el intervalo prescrito se tiene $r^{196}\le D_0\le4M^{20}<M^{24}$ eventualmente. Al parar en el primer $D_J\ge M^{24}$,
$$
 D_J\le 2M^{144/5},\qquad
 J\le C(1+\log\log M),\qquad
 b_J\le C M^{3/10}(\log M)^{\log 4/\log(6/5)}\le M^{1/2}.
$$
La inducción para $b_k\le D_k^{1/40}$ parte de $4r^3\le r^{196/40}$ y usa $D_k^{1/200}\ge4$. Al nivel $k$ se mira el par de filas de extremo izquierdo $i-\sum_{l=0}^k D_l$ a tiempo $u-S$. Se lo fija incluso en las realizaciones donde alguna comparación previa falla.

Para $m=D_k$, $m'=D_{k+1}$ y $b=b_k$, la semilla de [257] usa $T=100m'b^2\le 200m^{5/4}\le m^{13/10}$. En coordenadas trasladadas sale de $a=-100m'$ y se lee en $-m',0,m$. Las pendientes de los centros están entre $0.8b$ y $1.2b$ por [208, (3)–(4)](208_forma_dual_y_curvatura_media.md), pues la dirección multiplicada por $b^2$ está en $[0.99,1.01]$. En [223, (3)](223_desviaciones_en_distancias_arbitrarias.md) la erosión a parámetro $m^{1/20}$ es $O(m^{27/40})=o(m)$. También es $o(T/b^2)$, luego su costo es $o(bm)$. Por arriba [223, (2)] usa tolerancia proporcional a $m$ en las unidades de la recta de precio de módulo $O(b)$ y da exponente al menos de orden $m^{7/10}$. Así el fallo de las tres cotas con tolerancia $bm/10$ y acceso es $\le C e^{-d m^{1/20}}$ uniformemente desde un inicio absoluto de $r$.

La implicación determinista tiene el siguiente signo. Si $h_m-h_0<bm/2$, un ganador hacia cero desde $x\ge a$ contradice la cota inferior por cruce $h_m-h_0\ge0.6bm$. Para $x<a$ se cruza con la semilla hacia $-m'$ y queda $h_0-h_{-m'}\le1.2bm'+bm/5< b_{k+1}m'/2$. Al inicio $r^3<b_0/2$ con $b_0=4r^3$ en esta iteración. En cada nivel se paga sólo el fallo del ensayo de relojes. Su duración $S+T\le C m^2$ permite condicionarlo como en [272, (2)]. El costo relativo es
$$
 C\exp\{C\log^{100}(2+m)-d m^{1/20}/2\}.
$$
Para $r$ suficientemente grande el primer exponente se absorbe. Como $D_{k+1}\ge2D_k$, la suma es $O(e^{-d'D_0^{1/20}})$ sin factor creciente en $J$, incluso a $r$ fijo.

En el último nivel la diferencia derecha menos izquierda $<b_J D_J/2$ exige para la diferencia inversa $Y$ de [272, (4)]
$$
 Y-\rho D_J>(-\rho-b_J/2)D_J\ge MD_J/2 .
$$
Se usa $s=n=D_J\ge M^{24}$, antigüedad $S$ y exponente 102 en esa entrada. Todas las duraciones y desplazamientos son deterministas dado el parámetro inicial $D_0$ y la fila izquierda está fijada dado $i$. No se elige un ganador para aplicar la estimación. El cociente del umbral de [272] por $MD_J$ es
$$
 M D_J^{-1/2}(\log D_J)^{C_2}
 \le C M^{-11}(\log M)^{C_2}\longrightarrow0.
$$
Como $S\le M^{20}$, el exponente de la cota relativa resulta $\le-(\log M)^{101}$ para $M$ grande. La unión sobre $\le4S$ valores de $D_0$ cuesta en total, aparte de $A w(z)$,
$$
 C r^{200}\big(e^{-d' r^{196/20}}+e^{-(\log M)^{101}}\big)\le C_q r^{-q}
$$
para todo $q>0$ fijo. Aquí no se usó una probabilidad ordinaria del perfil multiplicada por el volumen total de los candidatos.

## 4. Losa y absorción

Para los relojes de la losa basta el examen de [257, §4]. Con $D_0\ge S/r^4$ y $p=\lceil S+r^3D_0/2\rceil$ el número de palabras posibles de los últimos $p$ cobros cuesta en logaritmo $O(D_0\log r)$ frente a un exponente de Poisson al menos de orden $r^2D_0$. Se permiten hasta $D_0$ avances en el sufijo. Con desplazamientos menores se toma $p=\lfloor S(1+1/r)\rfloor+1$ y hasta $S/r^4$ avances, con logaritmo $O(Sr^{-4}\log r)$ frente a $d S/r^2$. Cono, vertical y huecos agregan a lo sumo $C e^{-d\sqrt r}$ al fallo. Son ensayos condicionales de duración $S$. La pérdida $\exp(C\log^{100}(2+S))$ de [272, (2)] se absorbe al aumentar el inicio de $r$.

En el acierto todo desplazamiento largo pierde frente a la vertical con margen $\ge S/(4r)$. Los demás óptimos tienen longitud $\le S(1+1/r)$. Cada intervalo que termina en un cobro sin avance es admisible en su interior por monotonía del predecesor y optimalidad del prefijo. Los intervalos que terminan en avance y el terminal cuestan en total $\le(1+S/r^4)\sqrt r\le(S-1)/r$. Esto verifica (2).

Finalmente se fija $q=1$ y se elige $r=r_0(1+z)$, $K=r$ entero. La cola del cono de dos puntas en la unidad sigue de la cuenta de palabras de [255, §3](255_rareza_relativa_uniforme_para_gradientes_positivos.md) y [272, (2)] con duración uno. Para $m=4(z+1)\le4r$ el logaritmo del factor elevado a $m$ de [256, (1)] es $\le C m/r+C m(m+1)/S=O(1)$. El resto de su costo es $\le C r^{203}$. Al dividir por $w(z)$ queda $\le C r_0^{203}$ porque la potencia del peso es 210. Se escoge $r_0$ de modo que $C(e^{-dr_0}+1/r_0)\le\eta$ y después $M$ para que $2r_0M^{1/20}\le M^{1/10}$ y se cumplan todos los umbrales anteriores. La elección incluye $z=0$ y no depende de las épocas ni de $N$.

**Alcance.** Los destinos y el horizonte finito son deterministas con constantes uniformes. El resultado no afirma una cota absoluta para $A$ ni autoriza tomar $N=\infty$ en la definición inicial sin controlar antes los déficits altos.
