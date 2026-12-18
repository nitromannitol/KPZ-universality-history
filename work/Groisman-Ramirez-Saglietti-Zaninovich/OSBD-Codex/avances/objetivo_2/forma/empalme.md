# Identificación de dos recintos en un intervalo central

**Sin (CU).** Damos la extensión de [empalme](../empalme.md) para las celdas de [datos](datos.md). Se toman dos exteriores en el mismo índice y a la misma pendiente, posiblemente a diferentes tamaños de los destinos. Enunciamos las conclusiones en unidades $S,R,B$ de la madre como en aquella prueba.

Hay una condición de exterior con la frecuencia de [datos §2](datos.md), un $W$ fijo suficientemente grande y $p_*>0$ fijo tales que para dos exteriores admisibles se pueden acoplar los rellenos ordinarios con probabilidad de éxito al menos $p_*$. Se identifica por traslación un intervalo central de relojes, con margen temporal a ambos lados de la losa media $[s_0-a,s_0+a]$, $|s_0|<1/8$, $a<1/20$. En el éxito las separaciones elegidas coinciden en ese intervalo, dentro de $|x|<1/8$, con margen temporal $\beta>0$ a ambos extremos de la losa media. Para cualquier hija que contenga esa separación, de razón temporal $q$ pequeña, se admiten reemplazos comunes de $U_{\rm hija}$ que cumplan las pruebas de §1. Entonces para todo ensayo en la celda hija, con los convenios de [empalme §1](../empalme.md),
$$
            I^{(1)}=I^{(2)},\qquad B^{(1)}_{ab}=B^{(2)}_{a'b'} .
 \tag{CoincidenciaLibre}
$$
El integrando $I$ y el peso $B_{ab}$ se calculan en unidades originales. Se supone $qS$ suficientemente grande. El éxito inicial de la separación no incluye ninguna condición de la hija.

## 1. Margen al sustituir una hija

La caja hija tiene duración $4q$ y radio $W R_{q S}/R\le C W q^{2\theta}$. Sobre su losa temporal, después del reemplazo, pedimos las dos siguientes condiciones que usan sólo los relojes de $|x|\le2$ en la madre.

1. Todo camino de cualquier subintervalo contenido en esa zona tiene premio centrado en unidades de $B$ a lo sumo
$$
                            q^{\theta/4}-k_1 q^{-\theta}D',
 \tag{HijaSupLibre}
$$
donde $D'$ es su oscilación en unidades de $R$ y $k_1>0$ suficientemente pequeño fijo.
2. Hacia todo sitio de salida en $|x|\le1/2$ hay un camino en la losa de la hija contenido en $|x|\le2$ de premio $\ge-q^{\theta/4}$ y oscilación $\le q^{\theta/2}$.

En la ley ordinaria el fallo para cada hija determinista cuesta $\le C_p q^p$ para todo $p>0$. En efecto se usa (Tramos) y (TramosInf) en una losa determinista de duración comparable a $S$ que la incluye, con $V\le q^{-\theta/4}$ y $0<\xi<\theta/8$. En la duración de la hija $\delta\le Cq$, el error en las puntas acotadas es $O(q^{\theta/2})$. La conexión desde una salida prescrita tiene oscilación $\le C q^{3\theta/2}$ y por eso permanece en la zona. Esta cota de probabilidad se aplica sin condicionar el éxito del empalme.

Bajo las condiciones de la hija y (FondoCaja) de [coronas](coronas.md) en la madre original, el argumento de [empalme §2](../empalme.md) da para los caminos de la losa de la hija, con o sin las dos inserciones, el mayorante
$$
               o_q(1)(1+|x|)^\xi-k_2 q^{-\theta} D'
 \tag{HijaTotalLibre}
$$
en cualquiera de las dos puntas. La modificación está en $|x|\le1/2$ tomando $q$ suficientemente chico. Al alternar tramos dentro de $|x|\le2$ y fuera de $|x|\le1/2$, con umbrales $3/2,1$, cada tramo salvo los de borde consume oscilación $\ge1/3$ a $S$ grande. En los exteriores se usa error $\le C_L q^{\theta/2}$ en la punta de cambio, y en los interiores $q^{\theta/4}$. La mitad de la penalización absorbe los términos por cambio. El caso de un solo tramo exterior usa la punta indicada. Cada inserción agrega al dividir en los cortes a ambos lados de ella un costo de orden
$$
              B^{-1}+q^{-\theta}/R\le C q^\theta ,
$$
por $B\ge d S^\theta$ y $qS\ge1$. Para la losa media de duración $2a$ con $a$ pequeño fijo, sumando con los complementos y absorbiendo el crecimiento con la oscilación, el techo resultante es
$$
              C_L a^{\theta/2}(1+|x|)^\xi-k_3 a^{-\theta}D'
 \tag{MediaSupLibre}
$$
si $q$ es suficientemente chico.

## 2. Radio medio y conectores

Fijamos un coeficiente $d_2>0$ pequeño por (Reloj) de modo que
$$
              e_a=d_2 a^{2\Theta}\le R_{2aS}/R
$$
para $S$ grande. Usamos $e_a$ donde [empalme §§2–4](../empalme.md) usa $a^{2/3}$. Así las parejas de puntas de la losa media de radio $2e_a$ están en radio propio a lo sumo dos. Por [relleno §5](relleno.md) hay probabilidad $\ge p_c>0$ de premio positivo y punto común de todos los óptimos en el tercio medio, para la completación auxiliar ordinaria. La constante $p_c$ se fija **antes** de $a$, dejando que el umbral de $S$ dependa de éste. Fijamos (FondoCaja) y el enlace en cada exterior con probabilidad condicional de fallo $<p_c/100$, y el mismo fondo en la completación auxiliar con el mismo costo, aumentando $L$ de antemano. Se puede elegir ahora $a<1/20$ suficientemente pequeño para que cualquier camino de premio $\ge-1$ entre esas puntas quede en $|x|<1/8$ por (MediaSupLibre). En el original los máximos auxiliares y efectivos coinciden allí, pues los auxiliares son realizables y los óptimos efectivos también quedan en esa zona.

En la losa breve de entrada se usa el centro cero y en la primera losa breve de dos centros se toman $\pm e_a$. Con radios $r_0<e_a/10$ los óptimos originales en la media hacia las dos hileras permanecen separados en las últimas $2\beta$ unidades para $\beta$ suficientemente pequeño. Su oscilación allí es $\le C_L(2\beta+S^{-1})^\theta$ por (FondoCaja) y el piso de premio en el tramo al descontar el complemento. Se toma $\beta<a/10$. Para una hija con la separación a ese margen, su losa queda a margen $\beta/2$ al reducir $q$.

La comparación (Media) de aquella prueba conserva el error $3\varepsilon_0$. En efecto en la losa de la hija el óptimo original tiene oscilación $O_L(q^\theta)$ por (FondoCaja) y el piso de premio obtenido descontando los dos complementos. Su premio en ella es $\le C_L q^{\theta/2}$. Se conserva su punto superior, se usa la conexión de §1 hacia él y el módulo del campo auxiliar sobre el prefijo de longitud $\ge\beta/2$. El cambio transversal en el extremo de éste es $o_q(1)$ y el costo $\le\varepsilon_0+o_q(1)$. El nuevo óptimo tiene así valor $\ge-1$ y circula en la zona común. Para la otra desigualdad se aplica (HijaTotalLibre) con el piso del mismo tipo para el tramo de ese óptimo, que da oscilación $O_L(q^\theta)$ y techo de premio $o_q(1)$. Se emplea el enlace de la madre original hacia su punto superior, y se vuelve a usar el módulo del prefijo. La comparación cubre ambas palabras de inserción.

Para las siguientes $m$ losas breves, desde $\pm e_a$ hasta los puertos, se mantienen las fechas y posiciones interpoladas de [empalme §3](../empalme.md). El último conector hasta el corte superior devuelve el precio en el puerto con error $\le3\lambda$ tomando duración $b$ pequeña y $r_0<\zeta/4$, por (FondoCaja) y su enlace con penalización de orden $b^{-\theta}$ y error de orden $b^{\theta/2}$ en compactos. Entre hileras la distancia es al menos $d_1=\min(2e_a,d)>0$ a un mismo nivel. Un cruce entre niveles consecutivos con $r_0<d_1/20$ cuesta al menos $10+2A_0$ para $m$ suficientemente grande, pues el desplazamiento es al menos $d_1/2$ y el coeficiente de penalización crece como $m^\theta$. Aquí $A_0$ es la cota para la entrada y la losa media de [empalme §4](../empalme.md), independiente de $m$ por el enlace y la penalización lineal frente al crecimiento de potencia $3/4$.

En la misma hilera el desplazamiento de centros de orden $1/m$ es $O_D(m^{2\Theta-1})$ en las unidades del conector. El premio del conector entre centros tiene módulo $\le1$ en unidades de $B$ salvo costo $\le C_{D,h}m^{-h\theta}$ para cada $h$ fijo a $S$ suficientemente grande por (PuentesLibres) en la completación ordinaria y (Reloj). Tomando $h\theta>2$ y aumentando $m$ se hace el costo de la unión menor que $p_c/100$. Todas las longitudes consideradas quedan en intervalos compactos de fracciones positivas una vez elegidos $a,b,m$ y reducida suficientemente la duración $\sigma$ de las losas breves.


## 3. Frecuencia y prueba por intercambio

Se eligen tres opciones de fechas separadas como en [empalme §3](../empalme.md) y la primera opción admisible en ambos exteriores por [datos §2](datos.md). Fijados $\varepsilon_0<\lambda/[100(m+3)]$ y las ventanas anteriores, (CuatroLibre) en los conectores auxiliares permite elegir $r_0$ suficientemente chico para las oscilaciones requeridas, también para los tramos auxiliares de duración al menos $\beta/2$ de la losa media. Por (Tramos) y los pisos de premio en esos compactos se confinan todos sus óptimos en un radio fijo y por (FondoCaja) no pueden mejorar los efectivos saliéndose de un radio fijo mayor. Los fallos adicionales se pueden hacer de costo total $<p_c/10$ aumentando las constantes y reduciendo $r_0$. Se toma $W$ mayor que esos radios, que $D+4$ y que el mínimo de §1 de [datos](datos.md). En la muestra inicial, común desde el principio de la losa de centro único hasta el final de la primera losa de dos centros, los requisitos de los conectores tienen probabilidad conjunta $\ge p_c/2$. Se usa la unión de fallos con el evento de punto común del auxiliar, sin condicionar en ese evento.

Queda el cálculo de [empalme §§5–8](../empalme.md). Se realiza sin otros cambios. Para precisar su uso, el precio $H$ común en las dos primeras losas se corrige en la hilera $\nu$ del paso $l=1,\ldots,m$ por
$$
      -U_l^\nu-\mathbf1_{\{l=1\}}M^\nu+\mathbf1_{\{l=m\}}Z^\nu,
\qquad
    Z^+=0,\quad Z^-=[P(q')+Q(q')-P(p)-Q(p)]/2,
$$
donde $U_l^\nu$ es el conector entre centros y $M^\nu$ el premio medio desde cero a la hilera. El valor de $H$ se fija antes de $\pi,\sigma$. Por [relleno §4](relleno.md) en las losas breves, los eventos locales después de redondear los premios a precisión $\varepsilon_0$ tienen una cota inferior uniforme $p>0$. El costo condicional de los fallos de fondo dadas las condiciones locales es $\le2(m+2)\sqrt\pi$ por la opción común, elegida sin consultar los rellenos. Se toma $\pi$ suficientemente chico después de enumerar los ensayos posibles y luego $\sigma$ suficientemente chico. Se hace una segunda muestra ordinaria independiente de la de referencia en esas losas, con la misma identificación central. La probabilidad de los éxitos conjuntos es al menos
$$
          p_*=(p_c/2)p^{2m+2}(1-2(m+2)\sqrt\pi)>0 .
$$

Los cálculos deterministas de (Candidato) siguen vigentes. La cota para caminos que omiten una losa activa usa sólo $\xi<1$ y una penalización lineal de la oscilación fuera de los trozos activos. Se toma $H$ grande para forzar todos los pasos. Cada cruce pierde al menos nueve después de las correcciones, absorbiendo en el primero la variación de $M^\nu$ con $2A_0$. La ventaja $d/2$ de la hilera asignada a cada destino supera el doble del error $3\lambda+10(m+3)\varepsilon_0$. Cada ganador cobra en las dos primeras losas por encima de la altura pedida menos uno, incluso en las versiones de prueba.

En los originales el encuentro del tercio medio y la separación final de las hileras localizan la bifurcación en la zona indicada. Para cada destino relativo los dos ambientes tienen un cobro común en cada una de las dos primeras losas y circulan entre ellos por los relojes compartidos. Intercambiar los tramos entre los dos encuentros da la misma trayectoria inferior entre ellos, de donde coinciden las separaciones. Con reemplazo e inserciones, el intercambio de tramos trasladando también la palabra da
$$
       F_1(\varnothing)+F_2(\sigma')\le F_1(\sigma')+F_2(\varnothing)
$$
para cada palabra $\sigma'$ del ensayo, y la desigualdad inversa intercambiando los papeles. Esto identifica los incrementos enteros y prueba (CoincidenciaLibre). Los márgenes de tiempo y espacio para la hija se fijan reduciendo $q$ después de los demás parámetros. La prueba es uniforme una vez que $S$ y $qS$ son suficientemente grandes.

