# Objetivo 2 · Resultados y guía de la demostración

**Pruebas reunidas.** El tomo I, *Equilibrio y presión* ([Markdown](manuscrito_equilibrio.md), [PDF](output/pdf/manuscrito_equilibrio.pdf)), cubre el Objetivo 2 y las consecuencias para las corrientes. El tomo II, *El paisaje dirigido* ([Markdown](manuscrito_paisaje.md), [PDF](output/pdf/manuscrito_paisaje.pdf)), desarrolla la identificación y las aplicaciones geométricas. El tomo III, *La curvatura de la forma* ([Markdown](manuscrito_forma.md), [PDF](output/pdf/manuscrito_forma.pdf)), verifica (CU) en cada dirección interior por una ruta separada. El tomo IV, *Tasas de convergencia* ([Markdown](manuscrito_tasas.md), [PDF](output/pdf/manuscrito_tasas.pdf)), mejora los restos a errores de potencia. El tomo V, *La ley de la semilla* ([Markdown](manuscrito_aire.md), [PDF](output/pdf/manuscrito_aire.pdf)), cuantifica la convergencia de la sección de Airy y sus aplicaciones. El tomo VI, *Transiciones y barreras* ([Markdown](manuscrito_transiciones.md), [PDF](output/pdf/manuscrito_transiciones.pdf)), compara la evolución de un dato generador de todas las observaciones.

- El tomo VII, *Aproximaciones fuertes* ([Markdown](manuscrito_campo.md), [PDF](output/pdf/manuscrito_campo.pdf)), acopla todas las escalas y obtiene leyes casi seguras para los extremos.
- El tomo VIII, *Saltos y discrepancias* ([Markdown](manuscrito_saltos.md), [PDF](output/pdf/manuscrito_saltos.pdf)), trata el horizonte estacionario con tasa y la ley conjunta de las esperas.
- El tomo IX, *Ventanas ocupadas* ([Markdown](manuscrito_unidades.md), [PDF](output/pdf/manuscrito_unidades.pdf)), determina la ley de los perfiles y las brechas al condicionar en presencia o sesgar por masa.
- El tomo X, *Una unidad de discrepancia* ([Markdown](manuscrito_microscopico.md), [PDF](output/pdf/manuscrito_microscopico.pdf)), construye la ley infinitesimal, deriva la ley de equilibrio y sigue una partícula de segunda clase.

Los [archivos de edición](edicion/README.md) permiten regenerarlos. Los enlaces siguientes llevan a las notas individuales.

**Hipótesis de los tomos I y II.** Se supone (CU) en un intervalo abierto $I$, como en [la consigna](../../GOAL_OSBD_2.md). Se usan [el Objetivo 1, §§80–84](../prueba_objetivo.md) y las notas de referencia del [mapa](../../MAPA.md). La pendiente es $\rho$, la dirección $c=v'(\rho)$ y $g(c)=v(\rho)-c\rho$. Los enunciados son locales uniformes en la pendiente, para $K\Subset I$. El equilibrio es el ordinario de [A](../../notas/A/OSBD_integrabilidad_bulk.md) en la recta, a tiempo y sitio fijos. En las fórmulas variacionales una conexión ausente vale $-\infty$. Para los momentos puntuales se usa $H^+$.

## Teorema

Sea $S_n=\sum_{i=1}^n\eta_i=h_0-h_n$. Existe una función continua $\chi$ tal que, para todo $p>0$,
$$
 \left|\frac{\operatorname{Var}_{\mu_\rho} S_n}{n}-\chi(\rho)\right|
 \le C_{K,p}(\log(2+n))^{-p},\qquad
 0<v(\rho)+2d_K\le v'(\rho)\chi(\rho),\qquad d_K>0.
$$
En la malla $y=i/n$ definir $B_n(y)=(h_i-h_0+\rho i)/\sqrt n$ e interpolar linealmente. Para $\rho_n\to\rho$ interior,
$$
 B_n^{\rho_n}\Longrightarrow\sqrt{\chi(\rho)}B
 \quad\text{en } C_{\rm loc}(\mathbb R)
 \tag{IB}
$$
con $B$ browniano bilateral estándar anclado en cero, con ramas independientes. En cada $[-A,A]$ la distancia acotada Lipschitz a la ley de $\sqrt{\chi(\rho_n)}B$ es $O_{K,A,p}((\log(2+n))^{-p})$ para todo $p>0$.

Además $v\in C^2(I)$, $\kappa\le v''\le\Gamma$ con las constantes locales de (CU), y $g''(c)=-1/v''(\rho)$. Se tienen, uniformemente en $K$,
$$
 \lim_{b\downarrow0}\frac{P(b,\rho)-bv(\rho)}{b^3}
 =\lim_{b\downarrow0}\frac{L_c(b)-bg(c)}{b^3}
 =\frac{\chi(\rho)^2v''(\rho)}{24}.
 \tag{CLP}
$$

**Mejora cuantitativa del tomo IV.** En la misma ley, uniformemente en cada compacto interior, se pueden sustituir los dos errores logarítmicos anteriores por $O(n^{-a})$ para algún $a>0$. La pendiente admite módulos Hölder tanto para $\chi$ como para $v''$. En (CLP) los dos cocientes difieren del límite en $O(b^\epsilon)$ para algún $\epsilon>0$. Los exponentes no se han optimizado. Véanse [perfil](tasas/perfil.md), [curvatura](tasas/curvatura.md) y [presión](tasas/presion.md).

## Dónde está la prueba

1. **La cota inferior propuesta.** [Varianza](varianza.md) audita [OSBD_2_varianza](../../OSBD_2_varianza.md) y prueba (VarEntera). Una suma de inserciones enteras $D_m\ge0$ da masas $M_m=v/2+D_m$ y
   $c\,\operatorname{Var}S_n/n=2\sum_{m=1}^n M_m/n+o(1)$ con resto de potencia, usando la convención de borde indicada allí. [Consecuencias](consecuencias.md) verifica (AleL), (VentL) y (RuF). [Estricta](estricta.md) mejora el piso mediante una palabra, una vez disponibles las estimaciones de separación.
2. **Identidad para leyes conjuntas.** [Contactos](contactos.md) construye el peso positivo $I$ de masa $M_m$, la parte de media conocida y la ecuación (Derivar) para cada límite. [Máximos](maximos.md) y [presión](presion.md) excluyen un techo y dan premios altos con probabilidad uniforme. En esta parte se usa el orden cúbico y el orden convexo, sin dar por supuesta la identificación gaussiana ni (CLP).
3. **Geometría ordinaria.** [Anticoncentración](anticoncentracion.md), [celdas](celdas.md) y [coalescencia](coalescencia.md) controlan la altura, la cantidad de candidatos, los caminos disjuntos y la existencia de un paso común. [Palabra marcada](palabra_marcada.md) transfiere los controles de la separación a la ley ponderada por $I$.
4. **Cambiar el destino.** [Estabilidad](estabilidad.md) y [coronas](coronas.md) dan controles simultáneos en cortes y escalas. [Relleno](relleno.md) y [cambio de destino](cambio_destino.md) dan un costo positivo en una gran proporción de las escalas posteriores a la bifurcación. Se recuperan las franjas intervenidas sin unir sobre todas las ubicaciones de la bifurcación.
5. **Pérdida de la dependencia del exterior.** [Inversa](inversa.md), [premios locales](premios_locales.md), [datos exteriores](datos_exteriores.md) y [empalme](empalme.md) producen coincidencia de las respuestas a inserciones en una caja menor para dos exteriores admisibles. [Comparación](comparacion.md) conserva la ley de las listas marcadas bajo exploración adaptativa. (Comparar) hace sumables las diferencias $M_m-M_n$ en escalas diádicas con $n\le m\le2n$. (Factorizar) permite sacar un test del perfil de la integral ponderada por $I$.
6. **Varianza e identificación.** [Browniano §1](browniano.md) prueba la convergencia a $\chi=2M_\infty/c$. En §§2–4 el núcleo de (Derivar) es $M_\infty$ y se resuelve la ecuación para todas las funciones características. [Tasa](tasa.md) proporciona otra identificación y la tasa cuantitativa por convoluciones gaussianas al abrir sucesivamente los intervalos.
7. **Presiones.** [Curvatura](curvatura.md) compara en la misma ventana dos diferencias segundas de $v$ mediante la tasa de (IB). [Coeficiente](coeficiente.md) verifica las hipótesis y los pasos de [E, §10](../../notas/E/OSBD_limite_singular.md). (Prom) y (SinTaylor) precisan qué se obtiene antes de usar $v''$. El desarrollo cuadrático y la minimización dan (CLP).

## Alcance y controles

* [Predicción](prediccion.md) da (T) con ahorro de toda potencia inversa del logaritmo y las dos reglas de suma. [Corrientes](corrientes.md) trata el campo de Euler, las correlaciones con el origen óptimo y la varianza en la característica. [Semilla](semilla.md) da el coeficiente exacto de desviaciones moderadas a tiempo finito.
* [Revisión](revision.md) recoge los dictámenes independientes por tramos, las objeciones resueltas y los ensayos descartados. [Programa de contacto](programa_contacto.md) es un archivo de trabajo anterior a las pruebas. Los [contrastes numéricos](experimentos/contraste.txt) no intervienen en las inferencias.
* Estas demostraciones mantienen (CU) como hipótesis. Para la distribución de la semilla a niveles fijos se desarrolló la prueba adicional siguiente, que no interviene en (IB) ni en (CLP).

## Del Objetivo 2 al paisaje dirigido

**Teorema adicional bajo (CU).** Con $\sigma^3=v''\chi^2/2$ y $\tau=2\sigma^2/\chi$, el premio de semilla entre las filas $i=\lfloor cTs+\tau T^{2/3}x\rfloor$, $j=\lfloor cTt+\tau T^{2/3}y\rfloor$, centrado por $T(t-s)v-\rho(j-i)$ y dividido por $\sigma T^{1/3}$, converge al paisaje dirigido $\mathcal L(x,s;y,t)$ conjuntamente en las cuatro variables, en compactos de $s<t$. Véase [OSBD, (Paisaje)](paisaje/osbd.md) para el campo interpolado y el alcance local uniforme en la pendiente.

La prueba de identificación tiene cinco etapas.

1. [Interfaces](paisaje/interfaces.md) determina las series formales de la corriente en un salto de deriva. Los momentos de dos incrementos de enlace contra cualquier test del perfil intermedio se comparan a orden arbitrario. Dos tramos gaussianos independientes dan una cota en variación total.
2. [Barreras](paisaje/barreras.md) usa esa cota en una lectura que alterna entre entrada y salida. El caso que la lectura no decide requiere dos casi contactos cercanos de signos opuestos. Tras cuatro promedios por traslación, el error de una losa de tiempo $\delta$ es $O(\delta^{6/5})$.
3. [Identificación](paisaje/identificacion.md) interpola entre dos campos en tiempo continuo. Se recupera la transición desde datos deterministas de soporte finito y se aplica la [caracterización de Dauvergne y Zhang](https://arxiv.org/pdf/2412.13032v3).
4. [Referencia](paisaje/referencia.md) verifica el adjunto estacionario por TASEP y construye copias del paisaje independientes entre tubos separados mediante LPP browniano.
5. [OSBD](paisaje/osbd.md) verifica las propiedades en todos los límites subsecuenciales usando (IB), (Curvatura), los controles de [G] y copias de los relojes de Poisson. [Revisión](paisaje/revision.md) recoge los dictámenes y las correcciones. El [programa](paisaje/programa.md) se conserva como antecedente.

[Consecuencias](paisaje/consecuencias.md) deduce las leyes de la semilla, de perfiles iniciales y de geodésicas. En particular, si $c=(k-1)/T\in v'(K)$, entonces
$$
        \frac{H^+(T,k-1)-Tg(c)}{\sigma T^{1/3}}
                   \Longrightarrow \mathrm{TW}_{\rm GUE}.
$$
[Horizonte](paisaje/horizonte.md) identifica varios equilibrios acoplados y el átomo de coincidencia de los incrementos. [Transporte](paisaje/transporte.md) sigue las mismas discrepancias en espacio y tiempo. Desde sitio e instante ordinarios las leyes de $\delta^2 J_\delta/(2\chi)$ y $c\delta^2\mathcal T_\delta/(2\chi)$ convergen ambas a la de $UZ^2$ con $U$ uniforme en $[0,1]$ y $Z$ normal estándar independiente. La brecha que contiene al punto ordinario da $Z^2$ en las unidades respectivas.

## De la primera discrepancia a los caminos infinitos

* [Bloque corto](bloque.md) prueba $\mathbb P(J_\delta\le n)\asymp_K\min(1,\delta\sqrt n)$ y los momentos de la masa en un bloque. [Palm](palm.md) da la ley de retorno desde un sitio ocupado y sus exponentes. [Cobertura](cobertura.md) pasa del evento de ocupación a los momentos del número de bloques ocupados. [Mezcla](mezcla.md) da una cota $C_K\sqrt{n/d}$ en variación total entre la ley de un bloque de $n$ gradientes y los dos exteriores a distancia $d$, comparada con el producto de las marginales.
* [Equilibrio local](equilibrio_local.md) aproxima simultáneamente los incrementos de semillas desde una ventana característica por los del mismo equilibrio. [Punta](punta.md) fuerza marcas comunes de las trayectorias casi óptimas en una sucesión de escalas. [Saltos](paisaje/saltos.md) descarta con la precisión necesaria dos cambios de gradientes distintos en un intervalo corto de pendientes. [Proceso](paisaje/proceso.md) obtiene el horizonte en topología $J_1$ y la intensidad de los cambios.
* [Busemann](busemann.md) construye las dos versiones laterales simultáneas y [empates](empates.md) prueba coalescencia incluso admitiendo cualquier desempate. [Ramas](paisaje/ramas.md) clasifica las versiones intermedias y las dos familias en cada salto. [Rango](paisaje/rango.md) acota el número de sumandos necesarios para factorizar exactamente los premios entre ventanas. [Corte](paisaje/corte.md) cuenta los sitios que usan los óptimos y excluye las geodésicas biinfinitas con dirección de acumulación interior.
* [Direcciones](paisaje/direcciones.md) identifica el campo de equilibrios en ambos sentidos del tiempo como función del paisaje. Los marcos que se separan en intercepto o velocidad, en las unidades de la escala crítica, tienen límites independientes.

## Condiciones iniciales en la semirrecta

[Récords](records.md) y [cobertura de récords](cobertura_records.md) estiman el máximo de la cola de un equilibrio con deriva negativa y la cantidad de bloques casi máximos. En [semirrecta](semirrecta.md) la inversión en la última marca compara la semilla con el plano en las filas desde cero. En $|j-cT|\le A T^{2/3}$ y $\rho T^{1/3}\le A$,
$$
 \mathbb P\{\text{ventaja del plano sobre la semilla}\le h\}
             \asymp_{K,A}\min(1,(|\rho|+T^{-1/3})(1+h))\qquad(h\ge0).
$$
[Transición](paisaje/transicion.md) da los límites para la semirrecta. A la izquierda de la ventana crítica se conserva el paisaje de la semilla. Dentro de la ventana el plano produce un máximo con deriva sobre el semieje. En el interior plano se obtiene el máximo sobre la recta completa y la ley GOE con su normalización propia.


## La forma sin hipótesis de curvatura

El tomo III trabaja en paralelo a los tomos I y II. Para OSBD se prueba $g\in C^1((0,1))$ adaptando la estrategia de [Janjigian, Rassoul-Agha y Seppäläinen](https://arxiv.org/pdf/2611.33433). [Cruces](forma/cruces.md) acota los excesos de un tubo y selecciona escalas. [Extremos](forma/extremos.md) abre los dos tiempos de un subtramo. [Diferenciabilidad](forma/diferenciabilidad.md) excluye dos apoyos distintos para una dirección interior fija. [Revisión](forma/revision.md) recoge las comprobaciones independientes. Por sí solo el teorema no excluye tramos afines de $g$ ni implica (CU).


[Entrada de Poisson](forma/poisson.md) y [límite de colas](forma/limite_colas.md) demuestran que en cada apoyo interior la corriente domina a una Poisson de igual media en orden convexo. [Conectores](forma/conectores.md) y [velocidades extremas](forma/velocidades.md) muestran cómo un tramo afín de $g$ haría posible alcanzar sus velocidades extremas en tubos de radio relativo arbitrariamente pequeño sin perder a escala difusiva. [Concavidad](forma/concavidad.md) lo descarta por contradicción con la comparación de corrientes. Se obtiene que $v$ es $C^1$ y que $v'$ y $-g'$ son inversas crecientes en los rangos interiores. La cuantificación de las derivadas es un problema adicional.


[Control inicial](forma/puntual.md) comprueba las estimaciones de [C] para los máximos. [Módulo de la velocidad](forma/modulo_v.md) prueba un módulo de continuidad logarítmico de $v'$ en todo compacto con velocidades interiores. Con él, [encaje](forma/encaje.md) obtiene (Geom), momentos exponenciales de un gradiente y una banda de radio $C T/(\log T)^{1/1000}$ para todos los óptimos de equilibrio a destino fijo. [Presión subcuadrática](forma/subcuadratica.md) comprueba la aplicación local uniforme de [E, §§3–4] para obtener $\Delta_b(r)\le C b^2/\log(1/b)$ en ese mismo rango.


[Densidad](forma/densidad.md) prueba una tasa polinómica para la coalescencia con desempate común y para la extinción de una marca. [Dos bloques](forma/dos_bloques.md) obtiene una primera tasa para la ley de grandes números espacial. [Adelantamientos](forma/adelantar.md) combina ambas con el conteo de pares de [A, §4] y demuestra que $-g'$ es localmente Hölder de todo exponente menor que $1/32$.


[Olvido](forma/acoplar.md) separa la actividad de una fila remota del pasado espacial izquierdo. [Momentos en tiempo](forma/momentos_tiempo.md) usa esa cancelación y el conteo ponderado de contactos a dos tiempos. [Momentos en espacio](forma/momentos_espacio.md) vuelve al tándem. Las corrientes y las sumas espaciales centradas tienen normas de todo orden fijo $O_q(\sqrt n\log^{3/2}(2+n))$ y la primera discrepancia tiene normas $O_q(\delta^{-2}\log^3(2+1/\delta))$, sin imponer curvatura.


[Umbral](forma/umbral.md) proyecta sobre los relojes recientes el indicador de cada umbral entero de una diferencia de alturas. Demuestra para todo compacto interior y $\delta=|x-y|>0$ la cota $|g'(x)-g'(y)|\le C\sqrt\delta\log^3(2/\delta)$. También mejora el olvido de un gradiente a orden $O_\epsilon(t^{-1/5+\epsilon})$.


[Oscilación](forma/oscilacion.md), [ventanas](forma/ventanas.md) y [módulo](forma/estirado.md) mejoran el control de $v'$ a $C\exp(-d\sqrt{\log(2+1/|h|)})$ para incrementos de longitud $|h|$. [Orden](forma/orden.md) cuantifica el crecimiento de las normas de las corrientes y las sumas de equilibrio.


[Bandas](forma/bandas.md) compara el premio confinado en dos regiones disjuntas. [Testigos](forma/testigos.md) comprueba los costos bajo la medida de las pruebas de arista. [Aristas](forma/aristas.md) extiende el conteo sin pérdidas a dos destinos en tiempos arbitrarios. [Difusivo](forma/difusivo.md) prueba sin (CU) el piso de varianza $v/v'$, momentos ordinarios de orden $O_q(\sqrt n)$ y (Objetivo) de [I] con $\|J_\delta\|_q+\|\mathcal T_\delta\|_q\le C_q\delta^{-2}$. También $-g'$ es localmente Hölder de exponente $1/2$.


[Franjas](forma/franja.md) y [réplicas](forma/replicas.md) relacionan la fluctuación de equilibrio en la característica con la oscilación local de $v'$. [Potencia de la velocidad](forma/potencia_v.md) obtiene $v'\in C^{0,\alpha}_{\rm loc}$ para algún exponente positivo en cada compacto de pendientes interiores.


[Inmovilidad](forma/inmovilidad.md) y [duplicación](forma/duplicacion.md) prueban que $d v'$ es localmente duplicante. Los incrementos de $v'$ en intervalos adyacentes de igual longitud son comparables. La escala natural de tiempo para altura $B$ y radio $R=B^2$ es $R/(v'(r+B^{-1})-v'(r-B^{-1}))$.


[Escalas](forma/escalas.md), [puentes](forma/puentes.md) y [premio superior](forma/premio_superior.md) obtienen el ajuste espacial y las cotas de precios de OSBD sin (CU). El desvío en cualquier subintervalo se cobra con una penalización lineal en la escala transversal propia.


[Mezcla](forma/mezcla.md) y [contactos](forma/contactos.md) extienden la ecuación del perfil y la estimación de la cantidad de celdas cercanas al máximo. [Derecha](forma/derecha.md) prueba la comparación de orden de la presión centrada, tanto puntual como afín, con $b^2[v'(r+b)-v'(r-b)]$.


[Ramas](forma/ramas.md), [regularidad](forma/regularidad.md) y [estabilidad](forma/estabilidad.md) dan la probabilidad de dos orígenes a distancia $n$ de destinos, comparable a $\min(1,n/R_T)$, y el control de puentes y de coincidencias en ambas orientaciones temporales. [Relleno](forma/relleno.md) produce premios prescritos y un encuentro común. [Coronas](forma/coronas.md) certifica las oscilaciones del perfil mediante equilibrios auxiliares en cortes del pasado.


[Cambio de destino](forma/cambio.md) y [datos](forma/datos.md) verifican la separación de los precios en dos sitios de salida a muchas escalas. [Empalme](forma/empalme.md) acopla las respuestas a las palabras de inserción y [comparación](forma/comparacion.md) compara las masas y sus leyes ponderadas. El ancho de las celdas se redondea a potencias de dos conservando la anidación de los recintos.


[Browniano](forma/browniano.md) obtiene (IB) y (VarianzaLibre) antes de usar (CU). [Curvatura](forma/curvatura.md) compara las diferencias segundas de $v$ mediante el suavizado de una medida positiva y demuestra (CU) en el interior. Los [dictámenes individuales](forma/revision.md) incluyen las comprobaciones de los exponentes y la sustitución del control absoluto por uno relativo. Las [revisiones de la cadena completa](forma/revision.md) figuran en §§37–39. [Bernstein](forma/bernstein.md) obtiene colas exponenciales para los vacíos en espacio y en tiempo a escala $\delta^{-2}$ antes de establecer la curvatura. [Aplicación](forma/aplicacion.md) reúne las hipótesis de [E] y extiende el alcance de las conclusiones de los primeros dos tomos a todo compacto de $0<c<1$ mediante $r=-g'(c)$. La ley de semilla exige la identificación independiente del paisaje.


## Tasas de convergencia

1. [Intervención](tasas/intervencion.md) cambia tres filas en un intervalo de longitud logarítmica para producir una separación ordinaria desde un contacto. [Reinicio](tasas/reinicio.md) acopla las listas de las separaciones en dos tamaños y [potencia](tasas/potencia.md) vuelve a las masas mediante el cociente de densidades en una misma celda.
2. [Perfil](tasas/perfil.md) da la tasa de potencia en (IB) y en la varianza por sitio, y una cota $O(R^{-1/2-\epsilon_1})$ en (T) para algún $\epsilon_1>0$. [Curvatura](tasas/curvatura.md) la aplica al perfil de entrada para obtener regularidad local $C^{2,a_1}$ de la forma.
3. [Losa](tasas/losa.md) y [balance](tasas/balance.md) cuantifican la identidad de las tres fronteras con un test de la salida. [Máximos](tasas/maximos.md) usa una entrada de Brown–Resnick y una descomposición en récords. [Presión](tasas/presion.md) da el resto de potencia en (CLP). [Finito](tasas/finito.md) provee una cota uniforme del logaritmo del momento centrado de semilla y el error en la tasa de la cola derecha. Se registraron los [dictámenes](tasas/revision.md) y las aclaraciones incorporadas.

## Sección de semilla con error de potencia

1. [Entrada](cuantitativo/entrada.md), [huecos](cuantitativo/huecos.md), [dos barreras](cuantitativo/barreras.md) y [transición](cuantitativo/transicion.md) obtienen una comparación cuantitativa sobre el browniano con medida de Lebesgue vertical. Sólo las lecturas auxiliares de la salida se suavizan con ruido.
2. [Precios en toda la recta](cuantitativo/techos.md) y [entrada de Airy](cuantitativo/aire.md) cambian la ley de entrada mediante la liberación de un puente en una ventana ampliada. [Tramo posterior](cuantitativo/futuro.md), [semilla](cuantitativo/semilla.md) y [módulo](cuantitativo/modulo.md) dan un error $O_K(T^{-a})$ para las probabilidades de rectángulos superiores de una sección de Airy, incluso con umbrales distintos en todos los nodos de una ventana de radio $\nu(\log T)^{1/3}$ en la escala transversal. También se obtiene la tasa para GUE y para momentos en dimensión fija.
3. [Posición del máximo](cuantitativo/maximizador.md), [transferencia](cuantitativo/posicion.md) y [aplicaciones](cuantitativo/aplicaciones.md) dan tasas para GOE, Baik–Rains, el origen de equilibrio y el par premio y posición en un instante interior de la geodésica. [Caminos](cuantitativo/caminos.md) controla el diámetro simultáneo de los caminos casi óptimos de un mismo ambiente.
4. [Variograma](cuantitativo/covarianza.md) y [densidad](cuantitativo/densidad.md) dan una tasa en la fórmula de covarianzas, incluso para promedios mesoscópicos de las correlaciones de gradientes. Se prueba que la posición de origen límite en equilibrio tiene una densidad estrictamente positiva con extensión entera y cotas exponenciales de exponente cúbico por ambos lados. Véanse los [dictámenes y correcciones](cuantitativo/revision.md).


## Transiciones y barreras

1. [Diferencias](transiciones/diferencias.md), [dominación](transiciones/dominio.md), [malla](transiciones/malla.md), [eliminación](transiciones/eliminar.md), [costo](transiciones/pesos.md) y [datos finitos](transiciones/finitas.md) comparan la salida desde varias semillas en una ventana dada. Para un número fijo de semillas la tasa es de potencia, sin requisito de separación mínima.
2. [Traslaciones](transiciones/trasladar.md) y [celdas](transiciones/celdas.md) limitan el número de intervalos próximos al máximo. El [árbol de consultas](transiciones/adaptativa.md) permite tomar un dato inicial arbitrario, con tasa $C\exp[-c(\log T)^{1/10}]$.
3. [Rachas](transiciones/rachas.md), [ventanas largas](transiciones/largas.md), [cortes](transiciones/cortes.md), [tiempos](transiciones/tiempos.md), [módulo](transiciones/modulo.md) y [barrera](transiciones/barrera.md) permiten una prueba superior arbitraria en un compacto de espacio y tiempo separado del instante inicial. [Equilibrio](transiciones/equilibrio.md) da la misma tasa $C\exp[-c(\log T)^{1/40}]$ para las alturas de la corriente desde el equilibrio ordinario, con deriva acotada en unidades del paisaje. En los [dictámenes](transiciones/revision.md) constan también las precisiones de la revisión integral de los capítulos 129–146.


## Todas las escalas en un mismo ambiente

1. [Contacto](campo/contacto.md), [celdas activas](campo/activas.md), [empalme](campo/pegar.md), [hoja](campo/acoplar.md) y [campo](campo/campo.md) comparan conjuntamente todos los precios. [Escalas](campo/escalas.md) acopla los relojes con un paisaje dirigido en todos los tamaños reales suficientemente grandes. [Semillas remotas](campo/lejos.md) agrega la evolución estacionaria del mismo ambiente.
2. [Pesos](campo/pesos.md), [anillos](campo/anillos.md) y [aproximación fuerte](campo/fuerte.md) dan una construcción distinta del perfil ordinario con un browniano que conserva un error de potencia $n^{1/2-a}$ en todos los radios grandes. [Euler](campo/euler.md) da las versiones funcionales de las leyes de Strassen y Chung.
3. [Colas](campo/colas.md), [ruido](campo/ruido.md), [tiempo logarítmico](campo/logaritmo.md), [iterado](campo/iterado.md), [energía](campo/energia.md) y [rayo](campo/rayo.md) tratan los extremos de la semilla y de los múltiplos del ruido de equilibrio sobre la característica y su transición al régimen plano. Véanse las [revisiones del tomo VII](campo/revision.md).

## Masas de salto, soportes y esperas

1. [Oscilaciones](saltos/varias.md), [masa](saltos/masa.md), [malla](saltos/malla.md) y [proceso](saltos/proceso.md) aproximan los campos estacionarios para un intervalo de pendientes con un cambio de índice común a todos los sitios y tiempos. [Contacto doble](saltos/contacto.md) e [intercambio](saltos/intercambio.md) dan las estimaciones para cuatro consultas.
2. [Separación](saltos/repulsion.md), [pérdidas](saltos/perdidas.md) y [masas pequeñas](saltos/pequena.md) dan estimaciones de potencia hasta una unidad de aumento y para el exceso sobre un cambio de pendiente por bloque. [Visibles](saltos/visibles.md) y [soportes](saltos/soportes.md) emparejan los saltos y sus soportes cerrados.
3. [Dos lados](saltos/doble.md) y [esperas](saltos/espera.md) dan una tasa en el límite conjunto de las dos distancias espaciales y los dos intervalos de tiempo en torno al sitio y tiempo ordinarios, y en las fórmulas de Palm para los momentos de órdenes superiores a $1/2$. Véanse los [dictámenes del tomo VIII](saltos/revision.md).

## Perfiles, corrientes y particiones en ventanas ocupadas

1. [Tres brechas](unidades/brechas.md), [triple](unidades/triple.md) y [antepasados](unidades/ramas.md) adaptan el uso de ventanas desiguales de la línea cerca del eje. [Reflexión](unidades/reflejado.md) y [comparadores](unidades/comparadores.md) controlan selecciones aleatorias de intervalos. [Ventana](unidades/ventana.md), [relativa](unidades/relativa.md) y [uniforme](unidades/uniforme.md) identifican las dos entradas condicionadas en que difieren aun con probabilidad de presencia arbitrariamente pequeña.
2. [Palm browniano](unidades/palm_browniano.md) y [unidad](unidades/unidad.md) tratan el sesgo por masa. [Tiempo](unidades/tiempo.md), [Euler](unidades/euler.md) y [extremos](unidades/extremos.md) dan las dos corrientes y los soportes en ventanas ocupadas.
3. [Intervalos](unidades/intervalos.md) y [partición](unidades/particion.md) dan la ley de las longitudes interiores. [Cuenta](unidades/cuenta.md) y [raíz](unidades/critico.md) calculan la diversidad a umbrales simultáneos y el término logarítmico en el exponente crítico de Palm. Véanse las [revisiones del tomo IX](unidades/revision.md).

## La ley microscópica de un cambio de pendiente

1. [Muestreo](microscopico/muestreo.md), [empalme](microscopico/empalmar.md) y [límite](microscopico/limite.md) dan convergencia en variación total de los gradientes vistos desde una unidad marcada en un bloque. [Respuesta](microscopico/respuesta.md) deriva el equilibrio y [medida invariante](microscopico/infinita.md) construye el salto de los perfiles a cada pendiente. [Intensidades](microscopico/intensidad.md) y [Mellin](microscopico/mellin.md) determinan los coeficientes microscópicos de la intensidad y los momentos de los retornos.
2. [Una unidad](microscopico/una.md), [entrada](microscopico/perfil.md) y [trayectoria](microscopico/trayectoria.md) construyen la segunda clase y determinan su límite funcional. [Transporte](microscopico/transportar.md), [tangente](microscopico/tangente.md), [ley entera](microscopico/analitica.md), [densidad](microscopico/simetria.md) y [precio](microscopico/precio.md) estudian el proceso en el paisaje. Véanse los [dictámenes del tomo X](microscopico/revision.md).
