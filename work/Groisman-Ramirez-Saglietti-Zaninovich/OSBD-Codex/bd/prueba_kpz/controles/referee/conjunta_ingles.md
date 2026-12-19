# Dictamen independiente sobre la identificación conjunta en la versión inglesa

Revisión a ciegas del 15 de diciembre de 2026, Santiago de Chile. La numeración corresponde a los nombres de los archivos del artículo. Examiné íntegramente §§41–48 y contrasté los enunciados anteriores que se invocan en este tramo. No consulté dictámenes ni documentos de seguimiento.

## Conclusión y alcance

**No encontré una implicación matemática sin demostrar en el paso de §§41–46 a §§47–48.** Bajo los resultados previos sobre BD utilizados en §§41–42, la prueba identifica la ley de todo el campo. El argumento para una sola entrada en §§43–46 también resiste las objeciones que detallo más abajo. Este dictamen toma como premisas los resultados de BD anteriores a §41, sin recertificar sus demostraciones. No empleé ningún teorema externo de caracterización del paisaje a partir del punto fijo de KPZ.

El alcance es convergencia en ley localmente uniforme en las cuatro coordenadas, en tiempos estrictamente crecientes, de la interpolación de la observable con piso. El núcleo sin piso usa $-\infty$ al faltar acceso y sirve para las optimizaciones. El error respecto de la interpolación tiende a cero en probabilidad en cada compacto por §19. Las consultas pertenecen al mismo ambiente de relojes ordinarios. La uniformidad en el precio corresponde a cualquier sucesión determinista en un compacto interior. El argumento no da un acoplamiento límite simultáneo en el precio.

## Ataques a la identificación conjunta

### 1. ¿Se usa la ley de la hoja antes de identificarla?

En §47, líneas 14–44, para un destino fijo $y$ se tiene

\[
 \bigcap_j\{A(x_j,1-w;y,1)\le b_j\}
 =\{\max_j[-b_j+A(x_j,1-w;y,1)]\le0\}.
\]

La derecha es una consulta a una entrada finita de §46. Basta para identificar la columna completa por continuidad. En el campo de referencia la inversión conjunta de espacio y tiempo da la columna como proceso $x\mapsto R(-y,0;-x,w)$. El cambio de duración a uno transforma determinísticamente cada entrada y usa el escalamiento de $R$. Para el candidato sólo se necesita que la cota parabólica sea uniforme en la duración.

La desigualdad de Monge de §47 se aplica a $R$. Para dos caminos brownianos con extremos cruzados hay una fila donde se tocan los intervalos horizontales, pues al pasar entre filas el final de un intervalo es el comienzo del siguiente, aun si algún tramo es de longitud cero. El intercambio conserva la suma y los centrados se cancelan. El límite en listas racionales y la continuidad bastan. No se requiere una ley conjunta de dos columnas del candidato.

### 2. ¿Se condiciona indebidamente la independencia de las ramas?

§47, líneas 48–161. Al expandir la operación de BSS los términos de anclaje intermedios se cancelan. Para $i<j$ la ley proyectada, después de restar valores en cero, se obtiene de dos brownianos independientes $C_1,C_2$ con derivas $a_i,a_j$ mediante $C_1$ y $C_1+\sup_{r\le x}(C_2-C_1)(r)$. A la izquierda de un $z_0$ determinista se resta el nivel en $z_0$ dentro de ambos supremos. Así los incrementos de la componente de mayor deriva allí sólo usan incrementos anteriores a $z_0$. La de menor deriva a la derecha sólo usa los posteriores. Esto vale también si $z_0<0$. Los niveles anclados en cero, tomados sin esa resta, podrían compartir ruido.

Para $v\ge v_0=-z$ el maximizador de $Y_-(v)$ y el de $Y_+(v_0)$ dan las desigualdades inferior y superior, respectivamente. Para $v\le v_0$ se permutan los signos. Los orígenes indebidos distan al menos $\gamma\Lambda/4$ del óptimo determinista. Con $\Lambda=u^{12}$, el costo cuadrático domina $u(1+|b|+|v|)^{3/4}$ uniformemente sobre esos orígenes, incluso a distancia arbitraria. La reflexión $v=-x$ permuta las dos ramas inferiores, ambas de deriva $-\Lambda$ en la distancia. Su independencia se obtiene bajo la ley original por invariancia de BSS. La prueba paga aparte el fallo del control de los orígenes. Sería incorrecto afirmar independencia después de condicionar al éxito.

### 3. ¿Es suficientemente raro el conjunto incompatible?

§47, líneas 175–254. La actividad de $i$ y la variación de $H_j-H_i$ en $[z-q,z]$ son invariantes por constantes aditivas individuales. Por ello puede representarse el par reanclado independientemente de una copia de la columna acoplada a sus dos ramas inferiores, sólo para esa celda. El incremento del supremo corrido asegura un máximo de $C_2-C_1$ en la celda hasta $z$. El casi máximo de $H_i+G$ cae en $[z-2q,z+q]$. Con oscilaciones a lo sumo $\alpha$ se obtienen las tolerancias $2\alpha$ y $3\alpha$ del texto.

Tras sustituir $G$ por las cotas inferiores se descartan las condiciones buenas. Al restringir a radio $u^{-28}$ y multiplicar por $u^{14}$, las derivas quedan acotadas y $h=4\alpha u^{14}$ deja margen para orden estricto. Las dos familias a ambos lados son independientes bajo esta ley sin restricciones. Los determinantes sin colisión aportan $h$ para dos procesos y $h^3$ para tres. Con derivas distintas, el cociente de densidades finales pondera las leyes de puentes sin cambiar la potencia de $h$, pues su crecimiento exponencial lineal es integrable frente a las gaussianas. Resulta

\[
 O(h^4)L/q=O(\lambda^2 u^{72})O(\lambda^{-1}u^7)
 =O(\lambda^{0.921}).
\]

Esto domina la exigencia de exponente $0.9$ al sumar sobre los pares fijos. No interviene la segunda columna $G_j$ en la cota. Exigir además actividad de $j$ sólo reduce el evento.

### 4. ¿Qué objetos quedan fijos al cambiar el intervalo?

§48, líneas 12–198. Tomé como exterior $\mathcal E=\sigma(B,R_{0,s},A_{t,1})$ con la identidad cuando $s=0$. Los dos núcleos comparados en $(s,t)$ son independientes de $\mathcal E$ por las restricciones temporales y por la realización independiente de los campos. Los $H_i,G_i,m_i,E_i$, la incompatibilidad y el factor $\psi(B)$ son exteriores. Para cada $i$, §46 aplicado a $H_i$ fijo da la misma ley condicional de $V_i$ mediante el proceso completo de salida y el supremo posterior con $G_i$. Sólo afirma aquí la igualdad de cada marginal.

Los perfiles reanclados de $H_i$ tienen ley de horizonte por el intervalo inicial de $R$. La parábola confina los máximos y da momentos de cuarto orden uniformes, incluido el nivel $H_i(0)$ al probar en cero y absorber el crecimiento del dato inicial. En el evento bueno, $|x-z|=b\lambda$ produce penalización $b^2\sqrt\lambda$ frente a una ganancia a lo sumo $(b+2)u\sqrt\lambda$. Así el radio $q=\lambda u^3$ y el margen $\alpha/3$ bastan. Los errores de las cotas sobre la malla son rápidos por los momentos de todos los órdenes.

En exterior compatible el perfil ensamblado $F$ es una función de $\mathcal E$ continua en un intervalo compacto e inactiva fuera de él. En cada ventana necesaria todos los trozos copian los mismos incrementos que $H_i$. Sobre distancias $\lambda$ se atraviesan a lo sumo dos trozos de longitud positiva, así que el mismo argumento cuadrático, con factor dos, excluye orígenes lejanos para $PF$. La fórmula de §48, líneas 144–153, es medible por aproximación de umbrales en compacto y usa una sola salida $PF$. Se compara su ley condicional completa. El fallo de la representación se cobra por separado en la esperanza de tests acotados.

En exterior incompatible los términos constante y lineal del desarrollo en $m$ se cancelan bajo $\mathcal E$ antes de imponer las cotas buenas. El resto en cada modelo cuesta a lo sumo

\[
 C_k\alpha^2\Pr(\text{incompatibilidad})+
 C_k\|\max_i|V_i-m_i|\|_4^2\Pr(\text{fallo})^{1/2}.
\]

La primera potencia es $\lambda^{1.892}$ y la segunda puede hacerse $O(\lambda^2)$. La pérdida declarada a $\lambda^{1.89}$ permite sumar $O(\lambda^{-3/2})$ pasos con $\gamma$ fijo. El último intervalo cuesta $O(\gamma^{1/3})$ por el control del flujo con deriva reescalada $a_i\gamma^{1/3}$. Este último límite se toma después de sumar. El argumento conserva todo $B$ en la ley conjunta, hecho necesario para cambiar de medida.

### 5. ¿La perturbación fuerza sólo el extremo o toda la lista?

§48, líneas 203–266. Para cada $W$ finito las traslaciones $\phi_j-\phi_j(0)$ cambian únicamente medias de incrementos normales en una partición finita. Los puentes y los incrementos exteriores quedan iguales. Ponderar la ley conjunta que incluye $B$ por la densidad truncada y luego quitar la truncación justifica cambiar el dato en los dos experimentos. Las constantes de cada fila se eliminan al reanclar.

Las porciones positivas de pendiente de una lista ordenada, leída de la fila $i$ hacia la primera, tienen longitud total a lo sumo uno. Si la primera aparece en la fila $j$, todas caben en $[x_j-1,x_j]$, porque los picos siguientes están a su izquierda o coinciden con él. La fila $i$ pierde al menos $\min((x_i-p_i)_+,1)$ de su longitud positiva potencial y las demás filas sólo recuperan pendiente a lo sumo $(i-1)W$. Todo tramo entre $x_i$ y $\min(p_1,x_i+1)$, cuando existe, paga $2W$ por unidad. Esto demuestra la pérdida por ambos extremos, incluso con orígenes repetidos.

El supremo de las ofertas sin perturbar es finito para cada una de las dos optimizaciones. Por tanto una pérdida de $W\min(\varepsilon,1)$ excluye a la vez todas las listas con $r_p\ge\varepsilon$ para $W$ suficientemente grande en cada realización. El orden aproxima todas las coordenadas a $x_i$. Restar la segunda optimización elimina el nivel aleatorio $B_i(x_i)$. La igualdad en ley se aplica antes del límite a cada $W$ entero. No hay que controlar uniformemente las densidades en $W$.

Se obtienen así listas arbitrarias de pares ordenando únicamente los orígenes y transportando los destinos en la misma permutación. Para una lista de consultas con varios tiempos, los intervalos entre tiempos sucesivos producen hojas independientes. Todas las demás evaluaciones son funciones medibles de éstas por composición con supremos sobre racionales. La continuidad y la separabilidad determinan la ley del proceso entero.

## Comprobación de las premisas inmediatas

**§§41–42.** Asumí la compacidad e independencia de §19, la composición simultánea de §20, las cotas de §§13, 15–16, 18 y 21, la ley y el flujo estacionarios de §3, el límite browniano de §37 y la curvatura y las unidades de §§38–39. Con $\ell^2=2a\sigma$ el cambio de precio de §41 produce $-m^2-2m(y_0-x_0)$, que al sumar $(x-y)^2$ deja $(y_0-x_0)^2$. Los umbrales de tiempo pueden depender del cuadrado y de $d$, pero la constante límite es uniforme. Con $p=r-2uD_T/L_T^*$ la pendiente corregida es $2u$, la varianza límite por unidad es $\ell\chi/\sigma^2=2$ y el flujo medio límite es $u^2$. La integrabilidad uniforme se obtiene desplazando el ancla de equilibrio en $O_u(T^{2/3})$ sitios. En $R$ la aditividad del flujo necesita independencia del siguiente intervalo y la ley reanclada, sin pedir independencia entre el nivel y el perfil que lo produjo.

Las copias locales de BD comparten las marcas en una franja determinista. Los saltos y las visitas repetidas conservan las mismas marcas de la franja en ambos ambientes. La penalización lineal de §18 domina la pérdida $D^{2/3}$ de la ventana. En la aproximación de DOV, completar las filas verticales y extender hacia $-1,2$ evita duraciones nulas. La pérdida es al menos $[(3/4)^2+1]D^2/2-D^2/16=23D^2/32$. Se conservan incrementos brownianos, lo cual garantiza independencia entre grupos separados. En ambos modelos la igualdad exacta en un conjunto numerable denso es cerrada en el producto de registros y la continuidad la extiende. Esta propiedad permite comparar tests de Borel.

**§43.** Las comparaciones de series son coeficiente a coeficiente. Para justificar la derivada diagonal del flujo, la truncación común en radios comparables cancela la parte local y el error se estima bajo cada inclinación gaussiana por separado. La media añadida tiene constante de Lipschitz a lo sumo dos para $|u|\le1$. Las derivadas del cociente normalizado sólo cuestan potencias del radio bajo su propia ley inclinada. Las identidades de uno y dos intervalos dan $F(p,q)=J(p)/J(q)$ y $J'/J=u^2$. Los extremos exteriores del test central aportan $\exp((-u^3+v^3)/3)$, con el signo opuesto al factor final. La longitud del vector central entra sólo por el fallo de la localización de sus componentes. Su amplitud queda dentro del test acotado. Al convolucionar los dos extremos con normales independientes de varianza $2(Q-\sqrt Q)$, el resto de grado $m$ cuesta $O(Q^{-m/4})$ en variación total. No se infiere determinación de la ley a partir de momentos.

**§44.** La independencia de operaciones se usa a itinerario fijo antes de imponer los indicadores. Una visita en la columna de salida utiliza incrementos disjuntos de los demás, salvo extremos, y centros auxiliares a distancia al menos $2q$ de otras visitas. En la presentación negativa se reflejan las tres coordenadas y se omite la entrada de la visita inicial. El nivel $w$ es independiente tras cambiar la variable de Lebesgue. Para cada prefijo los finales posibles se prueban en el mismo experimento localizado y particionan sus resultados. Restringir medidas por indicadores y sumar finales cuesta un factor polinómico, sin dividir por la probabilidad del prefijo. Esto evita una hipótesis falsa de independencia tras decisiones adaptativas.

**§§45–46.** La cota de contactos opuestos se apoya en incrementos orientados hacia fuera de $x$, independientes en los dos lados. La asociación con sentidos opuestos da la cota por el producto antes de promediar las dos traslaciones independientes. La perturbación de altura $6\alpha$ tiene energía $72$ y norma de orden $p$ de la densidad $e^{18(p-1)}$. Los dos desplazamientos verticales aportan otros dos factores $\alpha$ por celda problemática. Con los parámetros propios de §44 los exponentes tras restaurar masa son $1.98$ y $1.8804$ para $p=50$. Ambos superan $9/5$. La malla perturba dos umbrales globales, de modo que el costo $O(\lambda^2)$ no se multiplica por la cantidad de puntos.

La transposición en §46 aplica primero la última franja. En la presentación negativa el perfil integrado es $h=-z-\beta$, y $-P_T(-h)\ge F$ equivale a $h\ge P_T^\top F$. La restricción de masa se impone a la primera columna presentada. Dos sitios activos supervivientes acotan los niveles admisibles y la envolvente cuadrática elimina el resto uniformemente, incluso si un intervalo exterior es de duración cero. Las masas rectangulares identifican las medidas sobre cada conjunto de masa finita de la exhaustión. En la norma ponderada de crecimiento sublineal, las bolas tienen masa finita positiva y la aplicación del núcleo es continua localmente por confinamiento uniforme de los orígenes. El paso a listas de picos por aproximación decreciente y a las entradas continuas de §48 por listas crecientes justifica el uso condicional de §46.

## Fuentes primarias y límites de la verificación

- [Dauvergne, Ortmann y Virág, arXiv:1812.00309v7](https://arxiv.org/pdf/1812.00309v7). Cotejé la definición 10.1, el lema 10.2, la proposición 10.6, el teorema 10.9 y la aproximación de los teoremas 1.5 y 11.1, ecuaciones (112)–(113). Coinciden la inversión de ambos ejes, el cizallamiento con corrección parabólica, la cola con prefactor de orden $m^{12}$ y las unidades de las filas $-\lfloor ns\rfloor$ con abscisa $s+2xn^{-1/3}$. La convergencia acoplada da la convergencia en probabilidad uniforme en compactos utilizada. La unicidad de la referencia construida en DOV no se aplica al candidato.
- [Busani, Seppäläinen y Sorensen, arXiv:2203.13242v8](https://arxiv.org/pdf/2203.13242v8). Cotejé §2.1(ix), §§2.3–2.4, la parte de invariancia del teorema 2.1, su reducción finita (3.3), la operación (D.1), la definición D.1 y la observación D.2. Su coeficiente de difusión $\sqrt2$ multiplica un browniano estándar. La deriva es $2\xi$. La invariancia conjunta reanclada exige independencia del horizonte inicial respecto del paisaje de referencia futuro, satisfecha en ambos usos. No se emplean atracción ni unicidad.
- [Dauvergne y Zhang, arXiv:2412.13032v3](https://arxiv.org/pdf/2412.13032v3). Verifiqué la atribución del enfoque de §§2–4, en particular la representación de §2.3 y la estimación de ramificación de §4. El texto auditado desarrolla su propia comparación. Ningún criterio de ese trabajo se tomó como premisa.
- [From planar first-passage percolation to the directed landscape, fuente TeX archivada el 13 de diciembre de 2026 a las 17:51:29 UTC](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T175129Z/landscape.tex). Comprobé la atribución de §43 en la subsección sobre el factor cúbico del archivo indicado. El PDF de GitHub no pudo abrirse con la herramienta web. La consulta al TeX de la misma versión bastó para la atribución. No se usa ningún resultado de ese borrador como hipótesis.

No detecté una reparación indispensable. Como aclaración editorial opcional, al introducir la ley condicional en §48 se podría escribir explícitamente $\mathcal E$ y distinguir en una sola frase las tres operaciones que deben realizarse sin condicionar al éxito de las estimaciones. Son la independencia de las ramas, la comparación del perfil ensamblado y la cancelación de los términos lineales. El texto actual respeta ese orden.

## Huellas SHA-256

Las versiones de §§41–48 se mantuvieron estables durante la lectura. En la entrada del artículo, la bibliografía y §19 hubo ediciones concurrentes. Las huellas siguientes identifican el corte usado al cerrar el dictamen. Para los capítulos anteriores a §41 identifican los archivos de cuyos enunciados y convenciones depende esta revisión.

```text
5968a08a0ed4a2c090551734218e91412be465e84c77762c016d11d53ab51c3c  BD_KPZ.tex
5c8a995d91748c91c7ab02d264242f0ebc0885f714954ce99b296e96e0a66012  references.bib
4f77fde512fa32f9753c7c04fbc610aab74d3a684105dada803d0d6fd58dfc75  sections/01_clocks.tex
92d90682b78a45c9a8d48252dc658dcb082864899d364210bad0791e7a66bc39  sections/03_stationarity.tex
43c458478da665c67c6c013f71ea330beb325fc432612de5881e166b184dce4f  sections/13_spatial.tex
4dd46a2d4b6e22e6f25a3f0c48f419984613b38ad75bd12c83e3e4fc5bfea382  sections/15_seeds.tex
30a3dd9fbb166e422d9089a061050252cdaa9b35979e7832e3e5ad41efd01775  sections/16_zeros.tex
be8e81b82094e74198456af977f68d9a947631f1483b1a5c74f8807c7fafc6c2  sections/18_segments.tex
cafd929f39d61812370a2e4d35f2ee728d0a81a6d28ab89b19c941023cf0c7b6  sections/19_compactness.tex
0d06196240c6969a64898304238ff9c09e36e50ef167527cd24dbd727b47e8fd  sections/20_geodesics.tex
beeebc3d55b716dde8da94e540d3e8e856993961e24a9354b6a4b9c22c37450e  sections/21_branches.tex
d5564a179e57ab02b297312ee97720bee9abbd3fc2f827f88772e2602a2ba001  sections/37_brownian.tex
39a03791d753a9d6b59b107ec6d833cc56d890471f757eed9377ad64b52b1d19  sections/38_curvature.tex
ea5e533b46230df7ad3afe0a4a17a00fc6567c70d944fa353520a342a31a6218  sections/39_exponents.tex
79c7cc18fe79dd218aa2e841c5c5acb509d2180dad81bf210e0f8f0de4e7dc9f  sections/41_fields.tex
d55accc42ee86fe126eaf85f0ac9fc852366e2bcb496b4fa0480e39f8610b596  sections/42_locality.tex
cb8ec7f9d710c8c3687ce6ca94da9c5155fe5c71cf0168877e296dea9fff6d8e  sections/43_currents.tex
99b638663a24299c2a0ebe487e7f35c349ad27d14d7b434b54ad12e6ad134f35  sections/44_reading.tex
f78f990db332aa98bac26f05dba599b821b684c9e905082dc438f9cc73b524ff  sections/45_barriers.tex
6bf1ed19ad7dd7078b56e912c23cfcbf5f65e9150d26b06757e24eb239360c20  sections/46_transition.tex
c5bb59eb1fa441d393cddcce1907f97a2051e88dcf0a1dc8da4566aa9f8994bb  sections/47_horizon.tex
a0949a4509d8f31f985f2832a78b24dd284478a3ac76d663c2378a3f798ead8c  sections/48_joint.tex
```
