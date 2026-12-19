# Dictamen independiente sobre respuesta, masas y límite browniano

15 de diciembre de 2026, Santiago de Chile (UTC−03). Revisión a ciegas de las secciones 32–37 del manuscrito inglés.

**Dictamen.** No encontré una implicación sustantiva sin demostrar en este tramo, bajo los resultados anteriores que detallo más abajo. En particular, el argumento de los anillos permite elegir el inicio del intento con datos ya revelados, sin suponer independencia del campo en una escala elegida por la separación. La corrección de segundo orden para el precio es $-r^2/2$ en la masa y $-r^2$ en la compresibilidad. La conclusión de la sección 37 se refiere al perfil estacionario espacial en tiempo determinista. Esta revisión no certifica las pruebas de todos los resultados anteriores ni la identificación posterior con el paisaje.

## Alcance y dependencias

Consulté el preámbulo, los seis textos encargados y los pasajes matemáticos de las secciones anteriores enumeradas al final. Trabajé sin informes previos, estados, planes ni notas de investigación. Fijo un compacto interior de precios, con margen para aumentarlo. Los grupos, sitios y recompensas son deterministas antes de los relojes, salvo condicionamiento explícito en datos independientes. Se usa $\eta_i=h_{i-1}-h_i$, de media $r$. El perfil corregido es $h_i-h_0+ri$.

Tomé como insumos las reglas de caminos, Mecke y orden de §1, el equilibrio entero y su atracción de §3, la envolvente de §5, los contactos de §11, los momentos y la cota inferior de §13, los segmentos y la coalescencia de §§18 y 21 y la consistencia de los ganadores de §27. Para el paso multiescala hacen falta tanto la frecuencia simultánea cerca de la separación de §29 como el reemplazo para **toda** realización admisible del descendiente en §§30–31. Una probabilidad de separación común sin esa segunda propiedad no justificaría la comparación.

## 1. Respuesta y corte lejano

**Tabla y signos (§6, líneas 58–121, §32, líneas 116–179).** Al maximizar los precios entre destinos de un grupo, el adjunto sigue conmutando con ese máximo. Una inversión de las prioridades contradice la desigualdad de Monge para los dos destinos que realizan las ofertas. Con huecos en los soportes, una fila vacía vecina de un emisor adquiere su clase. Los emisores interiores se cancelan con la actualización de igual índice en la clase izquierda y de índice aumentado en uno en la derecha. Para los tres índices restantes las lecturas directas son $\max(R,A'),R,\max(R,B')$. Recalculé las dos adjuntas centrales.

| Condición | Adjunto en $k$ | Adjunto en $j=k+1$ |
|---|---|---|
| $e>f$ | $\max(R_{\ne j},A')$ | $\max(R,B)$ |
| $e\le f$ | $\max(R,A)$ | $\max(R_{\ne k},B')$ |

En la primera fila, el emisor $k$ reclasifica a $j$. En la segunda, el emisor $j$ reclasifica a $k$ por la convención de empate. Si $j$ está vacío ambas contribuciones son cero, incluso con filas derechas más lejanas. Una sola clase también da cero. Restar después de compensar contra $R$ produce las dos partes positivas del texto. Como control finito hice además 151 182 comparaciones sin discrepancias entre la suma directa y la fórmula. Usé cuatro filas consecutivas, las ofertas por fila en $\{-\infty,-1,0,1\}^2$, descuentos $0$ y $1/2$ en la segunda oferta, todas las configuraciones no vacías con clases ordenadas y tres perfiles de alturas enteras uniformes en $[-7,7]$ por configuración (Python, semilla 927663). Este control sólo busca errores en la tabla.

**Alineamiento (§32, líneas 29–95).** La proposición de §21 no enuncia directamente el caso $H_i+\delta i$. La ampliación usada aquí se justifica por su prueba. A precio $r'=r-\delta$ el incremento centrado inicial es exactamente el del equilibrio original. El control de §13 en intervalos de amplitud $R_T(r')$ tiene norma de orden $B_T(r')$ porque $R=B^2$. Así se obtienen el crecimiento inicial, la comparación con un sitio y el conteo de ramas, con independencia de la franja de relojes y sin exigir equilibrio al precio perturbado. Por orden y estacionariedad espacial la probabilidad de cambio de origen en una arista es $O(T^{-1/2})$.

En cada tramo de origen constante, restar la salida lineal perturbada deja el máximo de dos funciones de monotonías contrarias, por Monge, aun con ofertas inaccesibles. Su variación es como máximo dos veces el rango. Por fase el costo medio en $M$ aristas es $\le 2a+CMaT^{-1/2}$. La suma sobre fases es estacionaria, aunque una fase fija pueda no serlo. Dividir por $M$ y pasar al límite cuesta $O(a/L)$ al sumar las $L$ fases. El costo de la perturbación lineal se paga una sola vez. La integridad de los gradientes de las escaleras y del perfil original permite exigir igualdad en todas las aristas. Para un casi ganador $i>i_0$ el salto en $i$ fuerza un ganador $i'\ge i$ en el extremo izquierdo. Por cruce y acceso por intervalos las diferencias del núcleo se pueden encerrar entre las de $i_0$ e $i'$, que coinciden. La escalera decreciente da el otro lado. El mismo argumento de variación con dos entradas independientes y Cauchy–Schwarz en el fallo da $O(T^{-1/8})$ por arista en la comparación de §32, líneas 99–114.

**Centrado e integrabilidad (§32, líneas 182–241).** En un horizonte finito, las diferencias de lecturas eliminan el ancla. El soporte de la unión de conos tiene momentos de todos los órdenes y es independiente de los gradientes al corte fijo. Para el máximo $V$ de los gradientes relevantes basta la cola exponencial por fila y el número esperado de filas, que es polinómico en $n,T$. En particular se puede truncar en $C_1\log T$ con probabilidad de error $O(T^{-4})$ para $T\ge(n+2)^2$.

Escribiendo $D=G'-G$, la aproximación de $R_z(-T)$ pierde a lo sumo $2V$ en una banda de longitud $4V$. Si vale la alineación con déficit $4V$, cada fila central que puede ganar o competir después del traslado satisface $Q_i-P_i=X$. El error entonces desaparece salvo en $z=X$. Esto da costo integrado $\le8\mathbb E[V^2\mathbf1_{\rm fallo}]$. En la otra parte, $\mathbb E[D\mid\text{entrada independiente y franja de relojes}]=-r$ por traslación en el espacio de la entrada original anclada, aunque $D$ dependa de $X$. Restar el indicador para $\widehat X$ dentro de la esperanza cuesta en norma integrada a lo sumo $\mathbb E[(V+|r|)|X-\widehat X|]$. Las normas primera y segunda de $X-\widehat X$ son $O(n^2T^{-1/8})$ y $O(n^2)$, sin dependencia de las recompensas. Truncando $V$, ambas pérdidas admiten, por ejemplo, una cota $Cn^C T^{-1/16}$.

Al poner $t=z+r$ queda el término
\[
(X-z-r)^+-(X-z)^++r\mathbf1_{\{X>z\}}.
\]
Es no negativo para ambos signos de $r$, con área $r^2/2$ entre $X$ y $X-r$. En el resto se cancelan los términos afines para $t<0$ por igualdad de medias de $X,Y$ antes de integrar en $t$. Bastan los segundos momentos de cada variable. Esto justifica la convergencia en $L^1(dz)$ y, por monotonía de la masa, la cola del pasado remoto. El cambio de argumento en el triángulo cuesta $\le |r|^3\operatorname{Lip}(\phi)/(2s)$. El signo de la sustracción en la identidad final es correcto.

## 2. Dos densidades locales y las medidas proyectadas

**Transferencia al equilibrio (§33, líneas 27–107).** Con peso uno, los datos de línea en §11 cumplen la banda inicial. A corte determinista, el soporte futuro es finito casi seguramente y un exceso estricto de la envolvente tiene un testigo finito. Tomar primero ventanas finitas, usar holgura uno en el déficit y aplicar Fatou permite pasar al equilibrio. Para el evento condicional arbitrario la prueba vuelve a retirar el último intervalo. Acorta el pasado manteniendo fijas las listas futuras. La ley del perfil en el corte anterior es la misma y es independiente de dichas listas. En las clases $b\le B<b+1$ se puede usar el umbral estricto $b-1$ para $b\ge1$ y el primer control de masa para $b=0$. La media geométrica de las probabilidades condicionales y la subexponencialidad de $w$ hacen converger las sumas. No se exige continuidad del evento condicional.

Tras normalizar los precios por separado, la diferencia respecto del máximo desplazado es a lo sumo $|e-f|$. De ahí $D'\le CV$ en una contribución positiva. La amplitud del intervalo de precios y la altura del integrando son ambas $O(V)$. La envolvente alrededor de $k$ controla los cuatro gradientes locales por diferencias de alturas desde $k$. Se obtiene la cola integrada exponencial de $V$ y una masa total acotada. La restricción a celdas completas pierde $O(n^{-4})$ eligiendo fijo y suficientemente grande $D'_0$, por la cola remota, la coalescencia de los extremos y las colas de los conos en los demás bordes.

**Relojes auxiliares y lectura (§33, líneas 145–282).** La igualdad de ley del perfil auxiliar se emplea a precio y corte fijos antes de introducir la prueba en $X$. El ganador ordinario $i_*$ se conoce al condicionar en el pasado real y el futuro que da las listas. Cuando $i_*>k$, un solo toque de $i_*+1$ en los relojes auxiliares alcanza para transportar su altura. El costo condicional $e^{-L}$ se integra bajo el déficit auxiliar por la estimación anterior. Se admiten los factores $L^2w(CL)^2$ al reducir el exponente. Este paso cubre un ganador arbitrariamente lejano.

La truncación de listas auxiliares en $R_0=\lceil\log^2 n\rceil$ cuesta menos que cualquier potencia inversa al multiplicar $(3L)^{R_0}/R_0!$ por un polinomio. La prueba se cambia a $\phi(X/\sqrt n)$ cuando ya se tiene $|z-X|\le C_4L$, con costo $O(L/\sqrt n)$ por la masa acotada.

Verifiqué la lectura con $A^e_{i,m}=h_{i+m}+P_i^e-F_e$ en unidades físicas. Para un toque en $l$ se conservan las opciones de espera y las tres de entrada en $l$, con recompensa uno únicamente al permanecer. El máximo es no negativo. El menor sitio posterior y su menor predecesor recuperan la separación por consistencia. Para la respuesta se usa $a=z-X$ y se compara $A^1_{k,0}$ con $A^2_{j,-1}-a$, que comparten altura física. Las dos comparaciones de clase en $k,j$ tienen una entrada central visible cada una. Fuera de ellas basta el orden de las clases, permitiendo filas vacías. Para $R_{\ne j}$ o $R_{\ne k}$ se retiene siempre la otra fila central. Las alturas locales para $V(g^0)$ también admiten la espera. Por ello $-10L_0+R_0+C_4L+1<-C_5L$ excluye de los máximos toda lectura en el piso. Los desplazamientos usados son $\le R_0+3$. No hace falta conocer $X$ en la lectura traducida.

**Mecke y cuatro columnas (§34, líneas 23–175).** Dado el exterior, las dos inserciones de cada par se hacen dentro de la región. En la imagen un único par, determinado por el sitio inferior posterior, corresponde al toque separador. Esto da $p_C\le1$ y la desigualdad de imagen. Aplicar el acoplamiento de §30 al mismo exterior da $p_C\ge p_*$ si es admisible. Las proyecciones sucesivas usan la razón $p_{D'}/p_C$.

El intervalo $[P_j-P_k,Q_j-Q_k)$ contiene un entero de orden $O(L)$ por el contacto estricto, las dos pérdidas centrales y el gradiente real. Tras elevar $k$ y copiar a $j$, la rama negativa exige dos permanencias en $j$ antes de copiar a $k$ para superar estrictamente la permanencia en $k$. Ambas ramas dejan exactamente $h'_k-h'_j=D_*$. El extremo cerrado permite el empate del primer grupo, resuelto a favor de $k$. El extremo abierto asegura la victoria estricta de $j$ para el segundo. Las dos columnas silenciosas impiden ganar altura fuera de las centrales por los nuevos toques. Un reencuentro posterior permitiría intercambiar sufijos y violaría el contacto estricto. La probabilidad solicitada es $\ge e^{-C_9L}$ con conteos $O(L)$ en intervalos de longitud $\ge L/8$.

La sustitución sin restricciones tiene la ley ordinaria condicional para cada consulta fija. Se integra después usando que en una realización sólo hay un sitio separador y a lo sumo una longitud $L$ de tiempos posibles. Esto da $m_{g,C}\le e^{C_{10}L}$ sin sumar el volumen de la celda. La modificación ocurre en todas las regiones del par y preserva sus exteriores. El desplazamiento temporal es $\le L$, cubierto por §29 con $A=2$. De aquí el costo $Ce^{C_{10}L}n^{-\kappa_F}$ para la frecuencia bajo la masa buena.

**Truncación del cociente (§34, líneas 177–202).** Las primeras visitas admisibles desde $b_0$ son disjuntas y medibles en sus respectivas proyecciones. Al proyectarlas hacia $b_0$, la masa buena detenida está dominada por $A_n\mathsf P$. No detenerse implica fallo de frecuencia. Se paga una vez la masa excluida $O(e^{-cL})$ sin multiplicación por $A_n$. El sobrante es $(m_D-A_np_D)^+$ también en $p_D=0$.

## 3. Elección adaptativa de escala y comparación de masas

**Pruebas en anillos (§35, líneas 22–104).** A profundidad $s$, $q_sS\ge n^{1/4}$ y $\Delta\le5q_s$. Con $V\le q_s^{-\theta/8}$ en §18 se obtiene error $O(q_s^{5\theta/8})$ y, sumando los dos signos sobre una conexión, diámetro $O(q_s^{13\theta/8})$. Ambos admiten la división por diez de las tolerancias. Las pruebas usan sólo el radio dos dentro del padre, de modo que sus probabilidades ordinarias no cambian al fijar su exterior. Una eliminación de toque conserva la cota superior por inclusión. Para la inferior, se enlaza hacia atrás desde la llegada hasta la cara posterior y se exige una nueva conexión a ese mismo sitio en la cara anterior. El primer tramo lo deja en radio $3/2$ y la suma de dos errores cabe en la tolerancia. La suma de los diámetros desde $\ell$ queda acotada por $Cq_\ell^\theta$ y la de los errores por $Cq_\ell^{\theta/2}$, admisibles en §30.

Para controlar $p_C(F_{\ge h})$ hay que contar todas las piezas posibles antes de seleccionar la rama. La cantidad a profundidad $s$ es $\le C2^{(1+2\Theta)(s+1)}$. El momento de orden suficientemente alto de §18 y la imagen de Mecke absorben esta cantidad. Para $m_C(F_H)$ se fija el par y basta la densidad $2+CL^2$ por el volumen $O(SR_S)$. La holgura $n^3$ es amplia dado $S\le n^{1/3}$ y $2\Theta<1$.

**Intentos y certificados (§35, líneas 106–184).** Al iniciar un intento entre padres admisibles, la ley ordinaria exterior del descendiente con separación en él pesa $p_{D_\ell}$, dominada por $p_{D_\ell}/p_C$. Se conserva un certificado de la realización inicial exitosa. Los futuros rellenos se extraen de la transición prescrita y no necesitan seguir la ley condicionada en ese certificado. En particular se aplica la propiedad universal de §30 al **primer** descendiente $D_\ell$ que contenía la separación certificada. Los descendientes posteriores pueden haber dejado de contenerla. El relleno de $D_\ell$ combina lo ya revelado de sus anillos con los nuevos relojes comunes, y el resto del radio dos de $I_\ell$ está compartido por el margen de la franja de relojes central. La lectura de §33 coincide cuando pasan las pruebas. Éste es el punto que evita inferir independencia al volver a un reloj.

La parte común se proyecta al próximo exterior y se divide por $\max_i p_{D_h}^{(i)}$. Se descartan los requisitos sobre piezas aún no reveladas. La transición residual restaura las dos marginales exactas. El número de niveles saltados se decide con la historia previa. Para cualquier función acotada del estado en $b_0$, su esperanza por la transición verdadera desde el estado corriente es martingala para la historia conjunta. Al tiempo final acotado conserva la esperanza condicionada en ambos estados iniciales. Así queda justificada la aplicación de Jensen al final, pese a los saltos adaptativos.

**Colas y pago final (§35, líneas 186–297).** Condicionalmente al inicio, la subley que alcanza la edad activa $h$ está dominada por la transición verdadera desde el padre. Cada cociente de fallo se integra contra $p_{D_h}/p_C$, cancelando su denominador. La suma es $\le p_C(F_{\ge h})/p_C$. Los dos padres son admisibles al inicio, sin requerir admisibilidad en cada extensión. Con $A=2$, se elige $\ell$ después de $p_*$ para que la cola cueste menos de $p_*/4$. Existe entonces $t>0$ con momento exponencial restringido al fallo $\le1-p_*/2$. Sin fallos de frecuencia la falta de un intento activo de edad $J/8$ fuerza al menos $J/4$ niveles en intentos fallidos para $J$ grande, pues $b_0=\lfloor J/2\rfloor$ y $\eta=1/100$. La cota por suma geométrica no condiciona previamente en la frecuencia.

Al cambiar el denominador de un cociente truncado con $p_1\ge p_2>0$, la diferencia cuesta $\le A_n(1-p_2/p_1)$. Sumada a la variación del numerador, vuelve a permitir la cancelación contra la transición. Los estados con $p=0$ pueden agregarse al mayorante de numeradores no negativos. Para $L=\epsilon\log n$ con $C_{10}\epsilon<\min(\kappa_F,\kappa_P)/4$ queda margen positivo en todas las pérdidas. Como $J\ge(\log_2 n)/13$ eventualmente, en la pieza final basta, por ejemplo, $A>104(4+C_{10}\epsilon)$ para absorber $J(1+A_n)n^3$. Este orden de momento extra no modifica la definición de los intentos. El argumento con dos copias e iniciales independientes da la variación total de las proyecciones en el nivel cero tras sumar el sobrante de truncación.

## 4. Compresibilidad y perfil browniano

**Coeficiente (§36).** Los grupos unitarios a distancias $m,2m$ y la potencia de dos superior son admisibles con $n=m\ge2$. La suma de los errores diádicos es geométrica y el límite uniforme sirve para todos los datos. Borrar la franja temporal de toda la recta produce una prueba exterior, ya que el perfil inferior y la evolución posterior se conocen desde el exterior, salvo un ancla irrelevante. Sobre la caja polinómica de orígenes los aumentos simultáneos son $O(S)$ salvo probabilidad menor que cualquier potencia por los conos y la envolvente. La densidad y volumen son polinómicos. El error en la prueba normalizada es $O(S/\sqrt n)=O(n^{-1/6})$. Al insertar el separador, la altura sube en un solo sitio por $O(\log n)$ salvo cola ajustable. La maximización posterior es contractiva en norma uniforme. El costo $O(n^{-1/3})$ anunciado alcanza.

Para el par de grupos unitarios,
\[
\operatorname{Var}S_{m+1}^r-\operatorname{Var}S_m^r
=\gamma_0+2\sum_{j=1}^m\gamma_j=2M_m-r^2.
\]
La igualdad de medias elimina la diferencia de los cuadrados de las medias. Sumar el error $O(m^{-d_0})$ y dividir por $m$ preserva el orden. La positividad viene de §13 por Jensen y la cota superior del segundo momento. La reflexión y la unicidad dan simetría. Para $\delta=|r-r'|$ y $m=\lfloor1/\delta\rfloor$, el acoplamiento ordenado cuesta $O(\delta^{1/2})$ en primera norma para las sumas normalizadas. Su cuarta norma es acotada, por lo que interpolar da $O(\delta^{1/6})$ en segunda norma, suficiente para $d_0<1/6$.

**Reemplazos normales (§37, líneas 32–130).** Como $d_{j+1}=d_j-r$, el signo de $Y_j=G_{j+1}-F+r$ produce el núcleo correcto. El primer término del desarrollo en varianza es $\chi C'_j(s)$ y el resto es $O(s^{-3/2})$. La suma con $s=1+(m-1-j)\chi$ deja $C_m(1)-C_0(1+m\chi)$ y errores de orden
$1+n^{-d_0}(\sqrt m+\sqrt n\log(2+m))$.
El redondeo se efectúa una vez por comparación completa. Al contraer un hueco, el término $-rm$ conserva exactamente el centrado en los sitios nuevos. Las normales ya introducidas son independientes del perfil estacionario.

Con $\tau=d_0/3<1/18$ hay $k=O(n^{2\tau})$ representantes. El error de discretizar es $O(n^{-\tau/4})$ con el octavo momento. El exponente principal de las sustituciones acumuladas es $2\tau-d_0+\tau/2=-\tau/2$, y el término con logaritmo tiene exponente $-\tau$ antes del logaritmo. La compresión remanente cuesta $O(n^{\tau-1/10})=O(n^{-\tau/4})$. El valor browniano en el primer sitio puede estar correlacionado con los incrementos si hay sitios negativos. Reponer ese sumando común conserva la esperanza del máximo por su media nula.

**Ley y acoplamiento (§37, líneas 132–185).** La recompensa variable en el sitio cero acota el evento de ortante entre los dos cocientes incrementales, incluso si el máximo discreto tiene átomos. Sólo se necesita anticoncentración para las marginales gaussianas, con $\sum_j |t_j|^{-1/2}\le C m^{3/2}$. La inclusión y exclusión sobre $(2m^2)^m$ cajas cuesta $(4m^2)^m$. Para $m\sim a_0\log n/\log(2+\log n)$ con $2a_0<\tau/16$, ese costo y los factores polinómicos en $m$ dejan el error $O(n^{-\tau/16})$. Los cuartos momentos cubren la etiqueta exterior y Cauchy–Schwarz cubre el desacuerdo. Con $p=\max(2,\log m)$, §13 controla simultáneamente las oscilaciones como
$O(\sqrt{p/m}+p^2/\sqrt n)$
tras absorber $(m+1)^{1/p}$. Esto implica la cota del enunciado de §37, incluso con holgura logarítmica. La convergencia local uniforme en ley y la variación del precio se siguen por agotamiento compacto y continuidad de $\chi$.

## Precisiones editoriales y alcance del dictamen

- En §§33–35 conviene explicitar una vez «for all sufficiently large $n$». Si $n$ es pequeño el conjunto $I$ puede estar vacío y $L=\epsilon\log n$ puede ser menor que uno. El cociente de §35 se usa sólo asintóticamente. Las cotas posteriores para $n$ acotado se extienden por las estimaciones uniformes de masa y momentos.
- En §35, líneas 141–164, se podría destacar que la separación del certificado sólo debe pertenecer a $D_\ell$. El texto ya aplica el reemplazo a esa primera región. Requerir que perteneciese también a los descendientes elegidos después sería injustificado.
- La compresibilidad requiere la cota de frecuencia en la vecindad del separador y la uniformidad del reemplazo, más allá del control de un par fijo. Si cualquiera de estos insumos faltara, la primera consecuencia afectada sería la comparación de las masas de §35 y, a través de ella, el coeficiente común de §§36–37. No encontré ese debilitamiento al contrastar los enunciados anteriores.

## Archivos y huellas SHA-256

Rutas relativas a `bd/`. En `BD_KPZ.tex` sólo se leyó y se identificó el preámbulo, desde la primera línea hasta `\begin{document}` inclusive. Para las dependencias citadas por pasajes, la huella identifica el archivo completo.

```text
b561c24a200e9c568b4e8397788ee0928d28c8287e1fa11920900a6c4c35b361  AGENTS.md
4f77fde512fa32f9753c7c04fbc610aab74d3a684105dada803d0d6fd58dfc75  prueba_kpz/sections/01_clocks.tex
92d90682b78a45c9a8d48252dc658dcb082864899d364210bad0791e7a66bc39  prueba_kpz/sections/03_stationarity.tex
dc15b579aae44f33248b8051d95554bdfac8c5f7cb92260d9f36116b9ff3089d  prueba_kpz/sections/05_origins.tex
805b2de670638855026232e689633e4a5b1a1f9e279f829256245b0b302852cb  prueba_kpz/sections/06_separation.tex
fe62cc80f2485b196c45f9917c304228e8866e54084fb9876236ad0cb0523c40  prueba_kpz/sections/07_adjoint.tex
16e370d089d97a3f20b28c7a1ecf0b908c91fd9c275c08e879dee809e758d729  prueba_kpz/sections/11_contacts.tex
43c458478da665c67c6c013f71ea330beb325fc432612de5881e166b184dce4f  prueba_kpz/sections/13_spatial.tex
be8e81b82094e74198456af977f68d9a947631f1483b1a5c74f8807c7fafc6c2  prueba_kpz/sections/18_segments.tex
beeebc3d55b716dde8da94e540d3e8e856993961e24a9354b6a4b9c22c37450e  prueba_kpz/sections/21_branches.tex
28c995dfbbfccc3db1bdbe20289f1a9b0b7fe506d40b76064ab3682398ca8961  prueba_kpz/sections/27_switching.tex
0e54a580dee0208c07902b796f4e3ca43559935db3602a74bf0cedec9f430294  prueba_kpz/sections/29_exteriors.tex
454f0026ff1e51d2d4b832156cc29340e1ca88f362b81283ef5b3006a5de3313  prueba_kpz/sections/30_coupling.tex
bd012407f981ed98d67a52df6a9937cc160e551491d398e79a8fdfe1c4cdbc2d  prueba_kpz/sections/31_matching.tex
b1ba28afd70cca60de52282883861dd74a273c03482b54c69f9860d338ceb75b  prueba_kpz/sections/32_response.tex
d27f987ebdc9c5a6b00ddd831a3c79254c401632d144c00bddc5e17cb16f20e8  prueba_kpz/sections/33_auxiliary.tex
efb9eb3b2fba1e4d32b00b626c4227e72d6d7358e4b0e628435e44d64b04d7b8  prueba_kpz/sections/34_measures.tex
a3c8a41fe5c8e8f0f86aeeec0144b26fef2992e195ceb638b60ade5c2c5b571a  prueba_kpz/sections/35_rings.tex
39c56f81fe3422f06306059067e4a5365af56335bb9d114c2c771173192eb0ba  prueba_kpz/sections/36_compressibility.tex
d5564a179e57ab02b297312ee97720bee9abbd3fc2f827f88772e2602a2ba001  prueba_kpz/sections/37_brownian.tex
847328ee76038b21ee0b206c7aaf7a91ae7ddfffed34b4e2e065a3d3bca62ed6  prueba_kpz/BD_KPZ.tex (preámbulo)
```
