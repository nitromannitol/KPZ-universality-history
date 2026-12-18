# Perfiles, realización conjunta y caminos exactos

Revisión adversarial independiente del 15 de diciembre de 2026, Santiago de Chile (UTC−03). Se examinaron las secciones 49 y 50, el avance 154 y los argumentos de las secciones 18 a 22 que intervienen en esos resultados. Las líneas citadas corresponden a las huellas del final.

**Dictamen.** No encontré una objeción sustantiva a estas deducciones. El acoplamiento ampliado da convergencia casi segura hasta el tiempo inicial para la recta y el equilibrio, junto con convergencia en toda norma de momento finito del error uniforme sobre cada compacto determinista. Las geodésicas del límite se aproximan por óptimos exactos si se permite mover los dos extremos, incluidos sus tiempos. Hay una justificación breve de medibilidad que conviene agregar, y dos precisiones sobre el alcance de los enunciados.

## Alcance y premisas

Trabajé con una sucesión determinista $S\to\infty$, precios $r=r_S$ en un compacto interior, $c=v'(r)$, gradiente $h_{i-1}-h_i$ y corrección $+r(j-i)$. Las tres lecturas de cada escala usan los mismos relojes de Poisson ordinarios. Los gradientes iniciales del equilibrio se sortean independientemente de todos esos relojes, también los anteriores a cero. Las constantes son uniformes en ese compacto de precios. La realización casi segura se construye para cada sucesión. No se requiere que los experimentos sigan siendo independientes entre escalas ni se obtiene un evento común a todos los precios.

Tomé como premisas el cono, la composición, el orden, la asociación y la desigualdad de testigos disjuntos de §§1–2, y las cotas espaciales, de escalas, de semilla, de oscilación y de fluctuaciones de §§13–17. Usé la identificación en ley del límite en §48. Para la entrada de equilibrio comprobé la deducción desde el resultado de respuesta de §36, con los datos y estimaciones de §§32–35 como resultados internos previos. Verifiqué el uso de §§37–39 para las unidades y la ley inicial. El dictamen no certifica la derivación completa de esos resultados previos ni la identificación de §48. La cita a Networks en §50 es contextual. Ningún paso de unicidad o aproximación de este dictamen requiere ese artículo como premisa.

## 1. De los segmentos al acoplamiento

En §18 los extremos de la coordenada transversal se pueden cortar a cualquier lado de una marca. Para la cota superior esto da $D_*\ge D$ y sólo triplica la cantidad de piezas por nivel. En una conexión $D_*$ podría omitir una excursión. Se obtiene primero la cota inferior de la recompensa sola y se le aplica la superior de todos los caminos. La suma de dos copias de la primera desigualdad y una de la segunda da el signo y diámetro requeridos en §18, líneas 134–139. El exponente previo a la absorción supera $5\theta/6$ porque $\xi<\theta/8$ y $\theta\le1/4$. Los niveles y las celdas se suman tomando momentos suficientemente altos. En la cola exponencial, los fragmentos de una ruta dan certificados disjuntos aun si vuelve a un reloj. El corte explorado se elimina de la definición del evento que se acota.

En §19 los tiempos interiores de la malla dejan un margen uniforme de velocidad para las conexiones largas. La probabilidad de que falle el acceso simultáneo es exponencialmente pequeña tras unir sobre los sitios posibles. La cota de oscilación espacial a radio $\rho^{\theta/2}$, después de Markov y la unión sobre tiempos, cuesta $C_m\rho^{m\theta/8-\theta-2}$. La distancia $O(\rho^{7\theta/8})$ en los huecos de un óptimo cabe en ese radio. Para momentos en el último nivel basta el crecimiento polinomial dado por el cono y la probabilidad de fallo menor que cualquier potencia. Esta última deducción usa $H^+$. El núcleo crudo sigue valiendo $-\infty$ sin acceso.

El descuento de §20 paga el error de redondeo pues $\Delta^{-\theta}/R_S\le C\Delta^{3\theta/4}$ para $\Delta\ge1/S$ y $7\theta/4<1/2$. Al restringir el registro $J_{S,m}$ se puede eliminar primero la duración pequeña, después los dos extremos lejanos por el peso y el extremo lejano aislado reservando la mitad del descuento. Se obtiene así un límite determinado por el campo. La convergencia a cero de los errores en la semirrecta compactificada implica acceso eventual en cada caja. El sorteo por celdas de §20, líneas 77–105, conserva la ley completa de cada experimento al mezclar las restricciones normalizadas. La coincidencia eventual a cada nivel fijo basta, incluso si la sucesión de escalas crece muy despacio.

En esa realización, las cotas a partir de los extremos controlan toda ruta de déficit acotado. Restando prefijos y sufijos se controla cada incremento, con las marcas del corte asignadas al tramo que termina. Se obtiene el módulo con $1/S$ y se lo elimina por interpolación a error $O(S^{-\theta})$. El paso a cualquier partición finita usa únicamente tramos de duración límite positiva. Tanto la compacidad como la aproximación con déficit tendiente a cero son argumentos deterministas en el evento común. Por eso sirven para cortes y extremos aleatorios.

## 2. La entrada en el tiempo cero

El punto decisivo de §49, líneas 62–110, y del avance 154 es distinguir los dos sorteos. En el primero, para $\eta\le t\le m$ se prueba el origen cero y se usa el descuento desde el destino. Todos los máximos de $F_S$ se restringen eventualmente a una caja finita de la muestra. Al tomar el supremo truncado se obtiene convergencia conjunta. Para la región omitida, la conexión libre a cada destino de §18 da simultáneamente

$$
\left\|\sup_{|y|<m,\ 0<t<\eta}
\frac{[-F_S(y,t)]_+}{(t+1/S)^{\theta/2}}\right\|_p
\le C_{m,p}(\eta+1/S)^{\theta/4}.
$$

Fatou en $\delta\le t<\eta$, seguido de $\delta\downarrow0$, da el control límite. Eso prueba convergencia conjunta en ley del registro ampliado. En particular no hace falta acotar casi seguramente el supremo sobre las escalas de los controles auxiliares de §18. El segundo sorteo incluye $J^-_{S,m}$ y produce la acotación muestral necesaria.

Para $n=\lfloor L_S^*\rfloor$ se tiene exactamente $e_S(x)=\sqrt n\,Z^{(n)}(L_S^*x/n)/D_S$. En §37 el paso gaussiano proviene de aplicar la respuesta a la densidad trasladada y de sumar la expansión en la varianza. Los grupos se mantienen separados por al menos $\lceil n^{4/5}\rceil$ y sólo se condiciona en reemplazos normales independientes del perfil. La prueba por ortantes incorpora el origen como oferta constante. La transformación de escala da $n\chi(r)/D_S^2\to2$ por $\ell\chi=2\sigma^2$. La continuidad y las cotas positivas de los coeficientes permiten extraer precios convergentes y recuperar la sucesión completa. En los anillos diádicos el costo del supremo ponderado es $C_p2^{-j/4}$. De allí se sigue la convergencia conjunta de $e_S,G_S$. La independencia en cada escala da la ley producto de $\beta$ y el paisaje en el límite.

Con $\Delta=t+1/S$, el maximizador de la recta está a distancia a lo sumo $C_m(J_{S,m+1}+J^-_{S,m+1})\Delta^{3\theta/2}$. Probarlo en la oferta con entrada da el piso. La desigualdad de Young absorbe $G_S(1+|x|)^{3/4}$ en la mitad del descuento lineal a costo $C_m(1+G_S)^4$. Para toda oferta a déficit a lo sumo uno queda $|x-y|\le W_m\Delta^\theta$. Esto fuerza los orígenes al punto inicial aun en sucesiones de tiempos elegidas mirando los relojes. En $t=0$ basta el redondeo y la convergencia local uniforme del perfil interpolado. La semilla sólo entra en compactos de tiempo positivo.

Los controles polinomiales tienen todos los momentos fijos uniformes por Hölder. Un orden estrictamente mayor da integrabilidad uniforme del error elevado a la potencia pedida. Para caminos se usa el descuento del diámetro transversal normalizado de §18 desde el extremo final, incluso para entrada libre. En los casos de unicidad, la cota $W+C'E$ de §49, líneas 182–207, justifica los momentos de la distancia uniforme después del cambio afín de tiempo. Para óptimos aproximados se requiere la hipótesis adicional sobre los momentos del déficit. En pares inaccesibles se usa la recta auxiliar indicada allí.

## 3. Condicionamiento, trazas y aproximación exacta

En §22 la estimación condicional admite una recompensa conjunta en los dos sitios de las caras. La conexión construida con una extensión independiente sólo prueba un evento que se lee en la franja. En particular $wR/R_u\gtrsim m^{\theta-\nu}$ y $wR/(nR_u)=o(1)$ permiten mantener los tramos dentro. La moderación se obtiene sumando sobre itinerarios deterministas. Al fijar el resto de la franja, si hay probabilidad condicional positiva de un testigo moderado, cualquier llenado favorable sustituye su paso completo, ganando al menos $B_s>bB$. Las demás marcas y la recompensa exterior siguen disponibles. Si la probabilidad condicional del testigo es cero basta asociación. El número de cajas que intersecan una dada es acotado.

Para descartar dos óptimos, la ruta exterior evita la franja durante todo el intervalo, incluidos ambos lados de los saltos. Por ello $F_0$ es exterior. En el argumento por límite inferior se estima el evento discreto bajo su ley ordinaria en cada escala. No se condiciona en haber observado una separación de geodésicas límite. Las franjas e intervalos racionales cubren todas las separaciones por continuidad. Esta observación justifica el corolario de §22 para cada dato independiente. En §49 su aplicación al compacto $[-m,m]\times\{y\}$ evita presuponer unicidad para un origen seleccionado con el paisaje.

En §50, líneas 27–64, la cota inferior de recompensa para las dos ventanas se obtiene restando prefijos y sufijos con el mismo precio. Para $k\le S^{3/2}$ el paso de §21 con $\lceil\sqrt k\rceil$ subdivisiones tiene longitud al menos de orden $S^{1/4}$. El logaritmo del costo combinatorio es $o(k^{3/2})$ porque $\Theta<1/2$. Para $k>S^{3/2}$ la cuenta en un corte es menor que $k$ en $W\le k^{1/4}$. El resto de la probabilidad es sumable con cualquier potencia tomando un momento mayor de $W$. Dos rutas extremas del mismo tipo que se encuentran en ambas ventanas deben coincidir entre los encuentros por sustitución. Dentro de cada clase definida por la longitud máxima de cadena en la primera ventana, las rutas son mutuamente disjuntas en la segunda. Basta Hölder para el producto de ambos conteos.

Los cortes $P$ se construyen sólo con pares racionales en la franja correspondiente. Cada lista finita de posiciones distintas persiste en las rutas discretas extremas. Fatou da todos los momentos de $|P|$. La continuidad de un máximo finito extiende la composición a todo el cuadrado. Esto garantiza inicialmente que pasa por $P$ algún óptimo de cada par.

El argumento de §50, líneas 109–139, resiste el riesgo de selección dependiente. Se fijan las dos franjas exteriores conjuntamente, independientes de la central. Se enumeran por pares racionales todas las posibilidades de $p,z$ antes de elegir la ruta, para todos los enteros $M$. La unicidad de §22 se aplica sólo al problema entre $b$ y $d$. Los puntos $p,z$ pueden depender de ruido entre $r$ y $u$. Si un tramo estrictamente interior tuviera dos opciones, se lo encierra entre cortes racionales y se usan las mismas sustituciones exteriores para ambas. Quedarían dos soluciones del mismo problema central. Así se cubren incluso los tiempos aleatorios sin aplicar independencia en un intervalo aleatorio.

Finalmente cada restricción estrictamente interior es única para sus extremos. El acceso eventual y la convergencia de todos los óptimos para ese par permiten una diagonal sobre la sucesión completa. La continuidad de la ruta paga el cambio afín. Para el conteo de todas las trazas, una lista finita de diferencias persiste en cortes fijos, y el criterio con extremos racionales y separación $1/j$ es medible por compacidad en una caja ampliada. La finitud simultánea se reduce a cajas e intervalos racionales por ampliación.

## 4. Aclaraciones propuestas

1. **Supremos en compactos arbitrarios.** La aproximación racional por la derecha de §20 funciona en las cajas abiertas de los registros. Un compacto determinista arbitrario podría carecer de puntos de aproximación de ese tipo. Para completar la justificación de las normas de §§19 y 49 basta trabajar primero en volumen finito. Fijados el número y orden de las marcas, se subdivide según los sitios redondeados y las marcas incluidas en cada intervalo. Cada caso se describe por un número finito de desigualdades continuas estrictas o débiles en la consulta y los parámetros. La lectura en el caso es continua, separando inaccesibilidad y tiempo cero. Para probar que el error respecto de la función continua límite supera un umbral, reemplazar todas las desigualdades estrictas por márgenes cerrados $1/n$ y unir en $n$. La proyección de cada conjunto cerrado sobre los parámetros es cerrada porque la consulta varía en un compacto. Se agota el volumen usando el cono. Para caminos medibles con saltos alcanza probar la distancia en tiempos racionales de $[0,1]$ y en el extremo final.
2. **Modo de convergencia.** En §49, líneas 17–21, conviene escribir directamente $A_S^{\rm int}\to\mathcal L$ casi seguramente en $C_{\rm loc}$ en esta realización. La fórmula remitida en §48 lleva la flecha de convergencia en ley.
3. **Unicidad.** En §49, líneas 173–180, conviene especificar que la unicidad del origen y la ruta corresponde al problema límite. Los óptimos discretos pueden empatar. En §50 la aproximación exacta permite consultas elegidas con la muestra. Con extremos fijos y multiplicidad límite sólo se probó aproximación de cada ruta con déficit tendiente a cero.

## Huellas SHA-256

Las rutas son relativas a `bd/`. Las huellas de dependencias identifican las versiones consultadas aun cuando sólo se haya usado una parte de su contenido.

```
b561c24a200e9c568b4e8397788ee0928d28c8287e1fa11920900a6c4c35b361  AGENTS.md
3a5101673a64b780d4ad95deee1a3b15f4865c815e0372a5c35e67bf566aa94c  avances/154_entrada_casi_segura.md
5968a08a0ed4a2c090551734218e91412be465e84c77762c016d11d53ab51c3c  prueba_kpz/BD_KPZ.tex
0f566e67691814477031adce0128580227294ed4e60cef5c525f05042f04ec50  prueba_kpz/references.bib
4f77fde512fa32f9753c7c04fbc610aab74d3a684105dada803d0d6fd58dfc75  prueba_kpz/sections/01_clocks.tex
d2ad67d81b6c35ced7ef508079def9aaa912c8bb31403775964392cdfae658e3  prueba_kpz/sections/02_support.tex
43c458478da665c67c6c013f71ea330beb325fc432612de5881e166b184dce4f  prueba_kpz/sections/13_spatial.tex
cf63b20ac53572a4e5a7cfdcc3fbba20f0d259a582d9ca0dd90915aa05294e10  prueba_kpz/sections/14_scales.tex
4dd46a2d4b6e22e6f25a3f0c48f419984613b38ad75bd12c83e3e4fc5bfea382  prueba_kpz/sections/15_seeds.tex
30a3dd9fbb166e422d9089a061050252cdaa9b35979e7832e3e5ad41efd01775  prueba_kpz/sections/16_zeros.tex
c4d5d5ac24876327c86ce30fab5590302541476f0fb207c5c6e7c61f7573abe1  prueba_kpz/sections/17_variance.tex
be8e81b82094e74198456af977f68d9a947631f1483b1a5c74f8807c7fafc6c2  prueba_kpz/sections/18_segments.tex
cafd929f39d61812370a2e4d35f2ee728d0a81a6d28ab89b19c941023cf0c7b6  prueba_kpz/sections/19_compactness.tex
0d06196240c6969a64898304238ff9c09e36e50ef167527cd24dbd727b47e8fd  prueba_kpz/sections/20_geodesics.tex
beeebc3d55b716dde8da94e540d3e8e856993961e24a9354b6a4b9c22c37450e  prueba_kpz/sections/21_branches.tex
88c7187195fabbb78ceb27f35595375dcf57f7f0e191c853fdc4ba0403781f05  prueba_kpz/sections/22_ties.tex
b1ba28afd70cca60de52282883861dd74a273c03482b54c69f9860d338ceb75b  prueba_kpz/sections/32_response.tex
5b1e6a790f8db47d6ba570a27157a58edfa6c65d5e2c9fcdc4abb1bafa0dd0cb  prueba_kpz/sections/33_auxiliary.tex
efb9eb3b2fba1e4d32b00b626c4227e72d6d7358e4b0e628435e44d64b04d7b8  prueba_kpz/sections/34_measures.tex
4e445bf769abc060353bd092a69529184136e8de00a34260f6ec65bc8c22e4d2  prueba_kpz/sections/35_rings.tex
39c56f81fe3422f06306059067e4a5365af56335bb9d114c2c771173192eb0ba  prueba_kpz/sections/36_compressibility.tex
d5564a179e57ab02b297312ee97720bee9abbd3fc2f827f88772e2602a2ba001  prueba_kpz/sections/37_brownian.tex
39a03791d753a9d6b59b107ec6d833cc56d890471f757eed9377ad64b52b1d19  prueba_kpz/sections/38_curvature.tex
ea5e533b46230df7ad3afe0a4a17a00fc6567c70d944fa353520a342a31a6218  prueba_kpz/sections/39_exponents.tex
a0949a4509d8f31f985f2832a78b24dd284478a3ac76d663c2378a3f798ead8c  prueba_kpz/sections/48_joint.tex
887a12c0158d08304dd991164ff0f285b610ff306ead6aa920f358b2eb92c24f  prueba_kpz/sections/49_profiles.tex
f58a88844b08404349221a456443579b6803baa5b42f57b492e2e34687fd850c  prueba_kpz/sections/50_exact.tex
```
