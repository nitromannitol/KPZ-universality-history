# Revisión adversarial de los premios locales y el acoplamiento

15 de diciembre de 2026. Texto examinado en `historial/articulo_20261215_1355/`. Los números de línea remiten a los archivos de `sections/` de ese corte.

## Dictamen y alcance

No encontré un fallo sustantivo en §§25–26 ni en §§29–31. En particular, se obtiene la igualdad de los valores relativos **truncados**, simultánea para todas las consultas y todos los rellenos admitidos, bajo un único suceso del acoplamiento inicial. La cota positiva uniforme corresponde a ese suceso. No se atribuye al relleno adverso probabilidad positiva, ni se supone que la separación sobreviva al cambio.

Reconstruí las estimaciones usando las reglas de §§1–2, las escalas de §14, las cotas de semilla, repetición, segmentos y módulo de §§15–19 y las hipótesis de frecuencia y cambio de grupo de §§24 y 27–28. Comprobé cómo se usan y revisé los pasos intermedios que afectan a las puertas. El dictamen queda condicionado a las estimaciones previas de la monografía, en particular a la fluctuación positiva usada en §17 y a la estabilidad usada en §27. No constituye una revisión completa de sus antecedentes ni de la identificación del límite.

Se trabaja a un mismo $n$, índice y precio en los dos experimentos. Los parámetros son uniformes en el compacto interior de precios. Se permite que cambien los grupos, sus premios, el exterior y la historia de cada experimento. En unidades de la celda empleo $U=(P+r\Delta i-v(r)\Delta t)/B$, $R=B^2$ y el diámetro $D$ en el marco móvil, con ambas caras de cada salto. Las optimizaciones conservan $-\infty$ en ausencia de acceso.

## 1. ¿Se puede forzar un premio sin destruir los otros controles?

**§25, líneas 13–126.** En una etapa de duración $s$, sea $X$ el supremo de $Z/B_s+k'D_f/R_s$ sobre las rutas con una punta en una celda determinada. El corolario exponencial de §18 da $\mathbb E e^{\lambda X}\le C$ para $\lambda>0$ pequeño. Al prescribir además la otra celda, de índices $u,v$, y reducir el coeficiente de diámetro a $a<k'$, se gana el factor

$$
\exp\{-\lambda(k'-a)(|u-v|-1)\}.
$$

Por eso se puede sumar desde el extremo libre. La independencia se usa sobre etapas temporales deterministas. Para una visita interior se corta en la visita y se usa subaditividad del diámetro y unión sobre las dos mitades. Si la visita es en un salto, se elige su cara y se asigna el uso a una sola mitad. No se multiplican probabilidades de las dos mitades aleatorias.

El menor $k$ de §25 satisface $k/2\le B/B_s\le k$ con $s=\delta S/k$. El factor de diámetro en las unidades finas es de orden $k^2$. Esto produce el descuento $akD$ en unidades gruesas y el exponente $Ck-dkz$. Para un umbral positivo pequeño $h$ el último exponente solo podría ser inútil. Con $k'=\lfloor\lambda k\rfloor$ se tiene $k' B_{\delta S/k'}/B\le C\lambda^{1-\Theta}$. Elegir $\lambda$ pequeño según $h$ hace dominante el término negativo. Para excursiones de diámetro $\ge d_0a_*$ y $U\ge-C_*(1+D)$ el coste queda en $\exp(-d'a_*k^2)$. La dominación de cualquier $\exp(Ck)$ es válida porque $a_* k\gtrsim\delta^{\nu_1-\theta/(1-\theta)}\to\infty$. El error de eje puede requerir un umbral de $S$ que crece con $1/\delta$. Es el orden de límites utilizado.

**§25, líneas 128–223.** La elección determinista del nivel y del corte evita dos sesgos de selección distintos.

1. Para el prefijo en $K_1$, $k'=\lceil C_2(1+h)^{1/(1-\Theta)}k\rceil$ repeticiones de §17 dan ganancia total al menos $d(k'/k)^{1-\Theta}B$. Los sitios de empalme son deterministas. Se resta globalmente la probabilidad de una excursión. No hace falta condicionar cada repetición al confinamiento. La constante en $-\log p(h)\le C(1+h)^{1/(1-\Theta)}k$ es independiente del extremo superior del compacto de niveles. El umbral para $\delta$ puede depender de él.
2. Fuera de la pérdida por excursión, un testigo en $K_4$ tiene diámetro $<a_*/4$. Un recubrimiento de su cara inicial por un número acotado de intervalos de largo $\le a_*/2$ da traslaciones enteras prefijadas que lo llevan a $K_1$. El error $1/R$ cabe con holgura. Se traslada el suceso con todos los cortes a la vez, lo que da $q_4(h)\le C_0p(h)$ sin pagar el número $M$ de cortes.
3. Si todos los niveles candidatos fallaran la desigualdad de doble coste, $X_j=-\log p(h_j)$ cumpliría $X_j>2X_{j-1}-dk-2\log C_0$. Como $X_0\ge d_{h_{\min}}k$, con $d$ pequeño y $k$ grande el crecimiento sería al menos $2^{j-1}d_{h_{\min}}k$. Esto contradice la cota polinómica en $j$. Así se fija $H_*$ antes de la precisión, el descuento y la duración final.
4. En el primer cruce por $K_4$ el exceso sobre $h$ queda acotado por $\eta$ salvo error $o(p(h))$, por el tamaño de la malla temporal. Un testigo pequeño que no quepa en $K_2$ evita $K_1$ por completo. La existencia de alguno así en cualquier corte se prueba fuera de $K_1$ y tiene probabilidad $\le e^{-d_h k}$. Solo aquí se multiplica por $p(h)$ por independencia espacial. La exclusión de dos testigos de nivel $h-\Lambda-2$ con conjuntos disjuntos de marcas cuesta a lo sumo $q_4(h-\Lambda-2)^2$ por §2. Los certificados contienen también los saltos de pago cero. Las marcas adicionales pueden ignorarse.
5. Se conserva únicamente un índice determinista con masa de prefijo al menos $p(h)/(2M)$ y las tres condiciones locales. El futuro en ese corte vuelve a entrar con su ley ordinaria porque no se retiene el evento de selección. En el resto, las dos desigualdades de §18 para la conexión dan $|U|\lesssim_A V\delta^{\theta(1-2\xi)}$ y $D\lesssim_A V\delta^{\theta(2-2\xi)}$ simultáneamente desde todos los sitios requeridos. En particular la conexión cuesta como máximo un factor dos en probabilidad. Esto incluye un resto vacío.

**§25, líneas 245–291.** El evento local $E_i$ puede ser muy raro y no es monótono. Lo relevante es la cobertura $E_i\subset A_i$, con $A_i$ creciente, medible en $K_2(i)$ y $\mathbb P(A_i)/\mathbb P(E_i)\le4C_0M$. Para un fallo decreciente se usa asociación con $\cap_i A_i$. Para un evento cualquiera de la configuración con las zonas interiores renovadas se usa independencia de $\cap_i A_i$. El factor es a lo sumo $CM^2$. Esto cubre a las rutas que nunca tocan las zonas interiores. Para una ruta inactiva que sí las toca, el diámetro es al menos $a_*$ y la cota de excursión paga incluso el recíproco exponencial de $\mathbb P(E)$. Finalmente la cota superior del resto de cada prefijo solo paga el factor dos de su propia conexión. No encontré un uso de independencia al regresar a un reloj.

## 2. De los premios a las puertas y al cambio de grupo

**§26, líneas 10–110.** Un visitante con una punta exterior a $K^+$ paga diámetro $\ge9\rho$ y ambas puntas tienen módulo $\le D+\rho$. El descuento lineal puede dominar a $10C(w(x)+w(y))$. La conexión inferior hacia cada salida de $K^+$ se verifica con entradas redondeadas hacia adentro y $O(1+\sigma^{-2\Theta})$ celdas en escala propia. Su fallo es decreciente. El coste polinómico anterior permite conservar potencias arbitrarias al condicionar por $E$. Como $E$ está dentro de la franja reemplazada, Markov sobre su exterior da probabilidad condicional de éxito $\ge\mathbb P(E)/2$ salvo la excepción anunciada.

Para listas admisibles, la ruta alta ofrece al menos $F+h-1/10-5C-1$. Descontando la oferta exterior al segmento, a lo sumo $F+14C+1$ en $K^+$, queda $U\ge h-1/10-19C-2\ge h-\Lambda$. La comparación del perfil de salida con la entrada original da pérdida uniforme $\le H+14C$, incluida una caída de la altura por retirar relojes. En §28 la suma de errores anteriores se paga con $\sum_{m\ge1} C'2^{-\theta H_0m}$, eligiendo el espaciamiento después de $H,C$. Los ensayos de franjas usan intervalos temporales disjuntos. La selección retrospectiva se paga por la enumeración de §28, no por una multiplicación sobre franjas escogidas aleatoriamente.

**§26, líneas 112–258.** Con $a_*=\sigma^2$ y $\delta=\sigma^J$, $J\nu_1>2$, se tienen a la vez $a_*\ge\delta^{\nu_1}$ y $a_*\sigma^{-2\Theta}=o(1)$. La conexión de todos los pares de extremos en $K_3$ usa el módulo en un compacto de la escala intermedia y el descuento que impide salir de la banda. Si falta uno de los premios breves se pierden al menos doce unidades salvo los errores de tolerancia. Por ello una ruta activa a menos de una unidad del premio pedido usa el primer prefijo alto. La coincidencia de marcas en dos muestras solo exige compartir el test inicial y sus relojes en esa banda.

Intenté combinar el primer premio de una banda con el último de otra, o abandonar la banda y volver a ella. Si hay actividad breve y la ruta total queda inactiva, $D\ge r_0-3a_*$ y los tramos con descuento pagan como mínimo $D-2a_*\ge3D/4$. Los premios sin descuento aportan a lo sumo $M_0$. La elección $L'\ge10L_1+100(M_0+1)/r_0$ absorbe esa suma y los errores de cambiar de extremo. Si no hay actividad breve se paga todo $D$. En el corolario de encuentro la variación de los dos conectores externos es $\le1/10$ en conjunto. Eso basta para forzar el premio a distancia menor que uno del nivel alto, independientemente de los extremos del compacto.

## 3. Exterior, referencias y orden de elección

**§29.** La traslación entre celdas usa un número entero de sitios porque $\bar c S$ es entero. Las mallas espaciales son potencias de dos no decrecientes y pueden repetirse. El crecimiento estricto uniforme de $R_{2S}/R_S$ se obtiene de la masa de los dos intervalos adicionales al aumentar el radio en el espacio de precios. Basta $W/(1+d_*)+1/2<W$ para anidar regiones. La pérdida de eje es $O(n^{-1/12})$ en unidades de celda.

El test condicional de segmentos merece separarse del control en la muestra observada. Para un centro y una celda candidatos deterministas, la probabilidad condicional de exceso de $V_k$ depende solo de los relojes de sus propias franjas temporales fuera de la región. Se integran los del interior con ley producto. Así los máximos de $g+1$ por índice $k$ en §29, líneas 165–188, siguen siendo independientes entre $k$. La unión sobre las celdas candidatas por índice tiene cardinal acotado. Se puede elegir $V_0$ antes de $W$. La historia estacionaria queda anclada antes de las regiones involucradas.

En la cara superior, la conexión a cada ganador en el siguiente corte da déficit acotado en un compacto. Cualquier continuación óptima desde ese compacto tiene entonces déficit acotado hasta el corte siguiente y se puede utilizar el módulo sobre un segundo compacto fijo. En las dos posiciones reales de los ganadores la diferencia de preferencias es la suma de las dos pérdidas no negativas, dividida por $B$. Una de ellas se controla desde $u+S$ por monotonía y §27. El paso a la malla cuesta como máximo $\delta/2$ en los cuatro términos. La pareja retenida se elige a partir de las listas exteriores.

Para el salto artificial, sustituir el prefijo por el óptimo hasta el sitio de llegada en la misma cara cuesta a lo sumo $2R_0$ veces el mayor gradiente físico local. El término afín del salto es necesario para esa cancelación. El conteo retrospectivo agrega a lo sumo $(4R_0+1)(m+1)$ a la estimación por palabras de longitud $m$. El control de gradientes en caja polinómica, también justo antes y después de las marcas, da error $O((\log n)^4/B)=o(1)$. Se conserva para el exterior solo la conclusión sobre las rutas que evitan la región por ambas caras.

**§§30–31.** El siguiente orden evita la aparente dependencia entre la anchura, el precio de las puertas y la probabilidad de éxito.

1. Fijar los datos de admisibilidad, $p_c(2)$, $V_0$ y los descuentos pequeños comunes. Elegir $a$ por confinamiento, $e_a$ con holgura, y luego $\beta_0$ para que en los últimos $2\beta_0$ el diámetro de una óptima sea $<e_a/4$.
2. Acotar $A_0$ y el compacto inicial por los descuentos. Tomar $b$ pequeño para el conector final y $m$ grande para que cambiar de signo cueste al menos $10+2A_0$. El desplazamiento entre centros consecutivos del mismo signo es $O_{D_0}(m^{2\Theta-1})+o(1)$ en escala propia. Las cotas de semilla y acceso permiten sumar $O(m)$ errores de orden $C_p m^{-p\theta}$.
3. Fijar $\epsilon_0<\lambda/(100(m+3))$, las precisiones y radios $\rho_0,r_0$, las cotas inferiores de los núcleos en compactos y después $W$ suficientemente grande. Los conectores y prefijos que se comparan por módulo tienen duración separada de cero en este paso. El descuento excluye rutas que salgan de $W$ tanto en cada referencia real como en su auxiliar. Esto transfiere los valores y módulos aunque los relojes exteriores sean distintos. Reducir $q_*$ para las inclusiones de regiones y los errores de los prefijos.
4. El supremo de $2D_0(1+Z_*)^{3/4}+C'(1+Z_*)^\xi-k'[Z_*-W-2(m+2)]^+$ es finito con constantes independientes de $H,\pi,\sigma$. Por ello se puede fijar $H$ para excluir toda ruta que omita al menos una puerta. La lista de pedidos redondeados tiene ahora cardinal fijo. Elegir $\pi$ para pagar esa lista, después $\sigma$ pequeño y finalmente $n$ grande. El posterior número de generaciones de §35 puede fijarse después de $p_*,q_*$.

## 4. Dos intentos de acumular ganancias mediante retornos

**Salida de una puerta y retorno por relojes exteriores, §31, líneas 251–295.** Para una ruta que salga de $W$ y visite las bandas renovadas, corto en el nivel $W/2$ de la coordenada absoluta. Conservo las componentes interiores que visitan una banda. En un cruce hacia adentro se puede cortar después de la marca y hacia afuera antes de ella, dejando el uso en el tramo contiguo exterior. En un cruce continuo se corta en el nivel y si hay un intervalo en el nivel se lo incluye con el interior. Las bandas están en $|x|<W/8$. Cada componente conservada tiene una punta a distancia $\le1/R$ del nivel y diámetro $D_i\ge W/4$.

Para extender una componente a las caras de la puerta uso las conexiones de la **referencia real anterior a la renovación** en las puntas que lo necesiten. En esas puntas las dos desigualdades de §18 dan pérdida $\le1$ y diámetro $\le1$ para $\sigma$ pequeño a $W,V_0$ fijos. Esas conexiones no alcanzan las bandas y caben bajo $W$. Se obtiene una ruta de puerta completa en el auxiliar renovado, inactiva por diámetro. Por ende

$$
U_i\le 2+\epsilon_0(1+W)^\xi-8D_i\le-4D_i.
$$

Los tramos complementarios siguen siendo factibles en la referencia real. Cada uno tiene al menos una punta en $|x|\le W/2+1$, y paga $U_i'\le1-4D_i'$. Si hay $M\ge1$ componentes conservadas,

$$
U\le M+1-4\sum_i D_i-4\sum_iD_i'\le -D,
\qquad \sum_iD_i\ge MW/4.
$$

La cota no depende del número de retornos. Si la ruta nunca toca una banda renovada se aplica directamente §18 en la referencia. Si no sale de $W$, se clasifica en el auxiliar renovado. Estas alternativas cubren también una salida entre dos usos de marcas.

**Relleno arbitrario del descendiente, §30, líneas 129–218.** El cambio está en $|x|\le1/2$. En el intervalo temporal modificado alterno las zonas con umbrales $1$ y $3/2$. Una pieza exterior usa relojes sin modificaciones, incluso en el cruce, porque el exceso es $\le1/R$. Una pieza interior cabe en radio dos. Para $b'\ge2$ piezas ordinarias cada una tiene una punta acotada y

$$
\sum_i D_i\ge\max(D,(b'-2)/3).
$$

Por lo tanto $C_{V_0}b' q^{\theta/4}-k'q^{-\theta}\sum_iD_i$ deja un descuento de orden $q^{-\theta}D$ tras pagar todas las piezas salvo dos. Para una sola pieza se conserva el factor de crecimiento de la punta elegida. El salto artificial se aísla entre dos porciones ordinarias. Su pago y el descuento por su desplazamiento cuestan a lo sumo

$$
C R_0(B^{-1}+q^{-\theta}/R)
\le C' q^\theta R_0(qS)^{-\theta}=o(q^\theta),
$$

uniformemente porque $qS\ge n^{1/4}$. El incremento por cambiar de punta se absorbe usando $D^\xi\le1+D$. Esto da la cota del hijo y luego la del centro con $q^{\theta/4}\le a^{\theta/2}$. Una ruta central con una punta en radio $2e_a$ y pago $\ge-1$ queda en radio $1/8$, aun con el salto.

Al quitar el intervalo cambiado de una óptima de referencia, los otros dos tramos tienen cota superior desde las puntas externas. El tramo retirado aporta al menos $-C_{V_0}$ y tiene diámetro $O_{V_0}(q^\theta)$. La segunda prueba de relleno conecta hacia su **misma salida** y mueve la entrada a lo sumo $C_{V_0}q^\theta+q^{\theta/2}$. El prefijo disponible tiene duración $\ge\beta_0/2$, de modo que el módulo paga $\epsilon_0$ por reajustarlo. En sentido inverso, para una nueva candidata de pago $\ge-1$, incluso con salto, se retira el tramo de pago $\le C_{V_0}q^{\theta/4}$ y se usa la conexión de referencia hacia su salida, de coste $O_{V_0}(q^{\theta/2})$. Así resultan los dos márgenes de $3\epsilon_0$. La argumentación nunca requiere acceso entre dos extremos prefijados de una franja arbitrariamente corta.

## 5. Ley del acoplamiento e igualdad exacta

En §31, líneas 204–249, las bandas son fijas dados los exteriores. Para cada pedido posible $w$, la probabilidad de fallo auxiliar $d_w$ tras condicionar la banda por $E_w$ tiene media ordinaria $\le\pi$. La unión finita de los sucesos $d_w>\sqrt\pi$ cuesta $\le C_{\rm list}\sqrt\pi$ antes de seleccionar el pedido y antes de exigir el éxito de referencia. Esto cubre la selección posterior por los valores de los conectores. Se renuevan las bandas con ley ordinaria en todos los resultados, incluyendo los de preparación fallida. Las primeras dos puertas se comparten y los demás ensayos son independientes entre experimentos. Hay $2m+2$ eventos locales independientes y hasta $2(m+2)$ fallos auxiliares que sumar. El subacoplamiento exitoso tiene masa al menos

$$
(p_c/4)p_\sigma^{2m+2}(1-2(m+2)\sqrt\pi)>0.
$$

Cada marginal sin restringir sigue siendo el producto ordinario dado su exterior. Al restringir se obtiene dominación por esa marginal. El cociente por la masa de separación en §35 entra en otro paso, al construir la transición de la ley marcada.

El ajuste $Z^-$ de §31 hace que la ventaja de cada signo ganador sea exactamente la mitad de la brecha exterior. Los pedidos cancelan $M^\nu$ y los $U_l^\nu$ cuando se mantiene el signo. Una transición de signo pierde como mínimo nueve unidades netas y en la primera se retiene también el descuento $2A_0$ para cubrir $M^{\nu_0}-M^{\nu_1}$. Con $E_0=3\lambda+(3m+8)\epsilon_0$ se tiene $2E_0+\delta_0<\min(1,d/2)$. Toda ruta a distancia inferior a $\delta_0$ del máximo ordinario, incluso si lo supera mediante un salto, toma el signo correcto, cobra en cada puerta al menos el nivel menos uno y en el centro al menos $-1$.

Antes del cambio, los ganadores inferiores coinciden en el pasado hasta un encuentro en el tercio medio y están separados en los últimos $2\beta_0$. Entre experimentos, para cada grupo se puede cortar después de una marca compartida en cada una de las dos primeras puertas. Los segmentos entre esos cortes son intercambiables. Si sus pagos difirieran, uno mejoraría. Si solo difirieran los sitios, la minimalidad en cada muestra aplicada en ambas direcciones obliga a la igualdad puntual. Queda determinada la misma separación por traslación.

Después del cambio no se necesita igualdad de caminos elegidos. Para una consulta en la primera muestra con $J_1>F_1-10L_0$, el error normalizado $10L_0/B$ es menor que $\delta_0$. La ruta prescrita y una óptima ordinaria del mismo grupo en la otra muestra comparten dos marcas como arriba. Todo el tramo intermedio, incluido el salto, está en relojes comunes. Intercambiarlo da $J_1+F_2\le F_1+J_2$, pues cada prefijo y sufijo externo queda en su propio experimento. El $-rm$ del registro es el pago corregido del salto de $i+m$ a $i$. Aplicar la desigualdad al revés si la segunda consulta supera el piso da igualdad truncada, incluido el caso de una consulta inicialmente inaccesible. La prueba es determinista sobre el suceso certificado, de modo que el relleno y las consultas pueden escogerse después.

## 6. Alcance al reutilizar la igualdad

En §35 basta que el primer descendiente $D_\ell$ contenga la separación del certificado. Los descendientes siguientes pueden seguir otro punto dentro de esa celda. Se rehace el relleno de todo $\mathcal U_{D_\ell}$ conservando los relojes ya revelados y compartidos. Las pruebas en los intervalos sucesivos suman a lo más $Cq_\ell^{\theta/2}$ de error y $Cq_\ell^\theta$ de diámetro en las conexiones hacia atrás. Para $\ell$ grande satisfacen los dos tests de §30. Las pruebas de radio dos que usan relojes fuera de $\mathcal U_{D_\ell}$ siguen en la región central compartida del padre. La supresión de una marca se cubre reuniendo dos conexiones en el mismo sitio, una en cada cara, bajo las tolerancias reforzadas de §35. La igualdad se usa en el fondo sin marca en el instante consultado, como requiere la integración de §34.

Dos precisiones ayudarían a leer la prueba. En §30 conviene explicitar que los cortes temporales prescritos incluyen las caras de las regiones de los descendientes, o indicar el convenio para ambas caras si hubiera una marca allí. En §31 conviene escribir la desigualdad con $M+1$ en la suma de excursiones y decir expresamente que las extensiones hacia los cortes se toman en la referencia anterior a renovar las bandas. Estas precisiones no cambian las estimaciones ni la ley.
