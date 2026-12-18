# Revisión adversarial de la transición desde un dato fijado

15 de diciembre de 2026, Santiago de Chile (UTC−3). Versión examinada en
`historial/articulo_20261215_1355/`. Las líneas citadas corresponden a los
archivos de `sections/` de esa versión.

**Dictamen.** No encontré una implicación falsa o sin justificar en la
deducción del Teorema 46.1 desde la Proposición 41.1. También verifiqué
cómo se obtienen las hipótesis de esa proposición para la referencia y
para un límite de deposición a partir de los resultados previos que se
invocan. El dictamen sobre deposición queda sujeto a esos resultados.
Esta revisión no certifica todas las demostraciones anteriores al §41
ni la identificación conjunta de §§47–48.

La conclusión que comprobé es la igualdad de las medidas de pares y la
igualdad en ley en $C_{\rm loc}$ para **un** dato determinista de las
clases enunciadas, a cada tiempo determinista positivo. En particular se
puede condicionar en un dato independiente del intervalo comparado.
La dependencia entre varias transiciones en un mismo campo requiere
trabajo adicional, como ilustra correctamente la observación 46.2.

## 1. Prueba de las hipótesis y orden de los límites

En §41, líneas 102–177, tomé $d>0$ fijo y $T=dS$. Las igualdades
$D_T=d^{1/3}D_S$ y $L_T^*=d^{2/3}L_S^*$, al mismo precio, reproducen
los sitios redondeados. Los §§19–20 permiten usar el campo crudo sobre
compactos de duración positiva y dan composición e independencia
temporal. En el cuadrado trasladado de (41.8), para $m=y_*-x_*$ y
$\delta=y_0-x_0$, el cambio de centro dividido por $D_T$ es

$$
\frac{\ell^2}{a\sigma}\left(\frac{m^2}{2}-m(m+\delta)\right)+o(1)
=-m^2-2m\delta+o(1).
$$

Al añadir $(x-y)^2$ queda $\delta^2+o(1)$. Los §§15–16 se aplican
en una ventana acotada al precio modificado. El umbral de $T$ puede
depender del cuadrado y de $d$, mientras que la cota final de momentos
para el campo límite es independiente de ambos. El piso se usa sólo
para momentos. La pérdida de acceso se descarta antes de identificar
la ley de los máximos.

Para el precio $p=r-2uD_T/L_T^*$, el término lineal de la entrada vale
$(r-p)L_T^*/D_T=2u$, la varianza por unidad converge a
$\ell\chi/\sigma^2=2$ y el término cuadrático en la media de salida es
$2a\sigma u^2/\ell^2=u^2$. El §37 permite variar el precio. El radio de
los orígenes queda controlado por el §21 porque
$T|c(p)-c(r)|=O_u(T^{2/3})$. Para la integrabilidad uniforme en el
destino cercano a $c(r)T$, al usar el §39 se cambia el ancla inicial
en $O_u(T^{2/3})$ sitios. El §13 da costo $O_u(T^{1/3})$ en norma
cuadrática para el incremento centrado. Se cancela la parte lineal
determinista por la expansión de $v$.

Contrasté las hipótesis externas en las versiones citadas.

* [Dauvergne, Ortmann y Virág, v7, §§10–11](https://arxiv.org/pdf/1812.00309v7#page=53).
  La Definición 10.1, el Lema 10.2 y el Teorema 10.9 dan la composición
  simultánea, las simetrías y la independencia de hojas en intervalos
  disjuntos. Para restricciones enteras basta partir en todos los
  tiempos de una lista finita y componer por supremos racionales.
  La transformación oblicua vuelve estacionaria por traslaciones
  separadas la hoja corregida por la parábola. La Proposición 10.6 da
  (41.9), con las potencias $12,3/2,4/3$ allí empleadas.
* [Busani, Seppäläinen y Sorensen, v8, §§2.3–2.4 y Teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=6).
  La componente de índice $u$ tiene varianza dos por unidad y deriva
  $2u$. La invariancia para una entrada independiente identifica
  incrementos reanclados. La media del nivel de salida se calcula aparte.
  En $x=ut+t^{2/3}z$ se resta $\beta(ut)$ por linealidad de la
  esperanza. Puede estar correlacionada con los incrementos restantes.
  La envolvente da $|m_t(u)-u^2t|\le Ct^{1/3}$. La composición con un
  intervalo independiente da aditividad, aun cuando el nivel pasado
  dependa del perfil reanclado. Aplicar la cota en $nt$ y dividir por
  $n$ recupera la media exacta.

## 2. Igualdad local y recorridos que salen y vuelven

En §42, líneas 42–70, un camino que sale de la franja tiene diámetro
transversal al menos $DL_T^*/R_T-O(1/R_T)$, incluso si sale mientras
espera o regresa al mismo reloj. Con el eje en el destino, el §18 da
la cota $CV-kD$ en unidades de altura. En una ventana de radio
$D^{1/3}$ el costo parabólico es a lo sumo $D^{2/3}$. El margen entre
$-kD/3$ y $-kD/2$ permite pasar la cota inferior del límite al campo
crudo. Se necesita controlar la salida tanto en la copia como en el
original. El texto lo hace. En la franja común se conservan todas las
marcas que pueda usar el camino. Para grupos separados, los conjuntos
deterministas de marcas conservadas son disjuntos.

Para la referencia comprobé las coordenadas y el centrado en
[DOV, v7, (112)–(113) y Teorema 11.1](https://arxiv.org/pdf/1812.00309v7#page=60).
En la fila $i$ el punto de abscisa $w$ se recupera con $u=-i/n$ y
$z=(i+nw)/(2n^{2/3})$. Al pasar por varias filas en un salto vertical
se pueden incluir todas las intermedias con longitud horizontal cero.
El corte en la primera salida preserva la suma de incrementos y el
centrado. Extender hasta los tiempos $-1,2$ mantiene las duraciones de
las cinco evaluaciones en $[1,2]$. El costo mínimo es

$$
\tfrac12\big((3D/4)^2+D^2\big)-(D/4)^2=23D^2/32.
$$

Tras trasladar $y$ a cero, (41.9) da un error acotado para $D$ grande
por $CD^{12}\exp(-cD^3/\log^2 D)$. La convergencia en compactos
transfiere esta cota al límite superior de las probabilidades de
salida. Las copias comparten incrementos en intervalos deterministas
por fila. El anclaje de cada movimiento en cero se reconstruye después.

La igualdad de lecturas sobre una ventana densa numerable es cerrada en
el producto de registros. La desigualdad de Portmanteau tiene el sentido
necesario. La continuidad de cada marginal extiende la igualdad a la
ventana. La familia completa de copias puede construirse antes de
introducir el browniano independiente. Es crucial que la probabilidad
de error sea por centro, con constantes independientes de la lista.

## 3. Factor cúbico, potencias y variación total

En §43 trabajé a grado total fijo. Escribo $l$ para el radio denominado
$L$ en ese apartado. Los coeficientes del cambio gaussiano de grado
$r$ cuestan $O_r(l^{r/2})$ en cada norma fija. Para $l\le l'\le2l$
la misma corriente restringida y recortada en $[-l,l]$ permite
integrar los incrementos sobrantes. El error en cada coeficiente
decrece más rápido que cualquier potencia inversa de $l$.

La derivación real de la media bajo cambio de ley merece una comprobación
separada. Bajo $G_l=T_l(u,u)$, la variable
$\Delta_{-l,l}\beta-4lu$ es normal centrada de varianza $4l$.
El cociente $G_l^{(j)}/G_l$ tiene segunda norma $O_j(l^{j/2})$
**bajo la ley cambiada**. La deriva se recorta en los extremos con
constante de Lipschitz a lo sumo dos para $|u|\le1$. Así la truncación
sigue teniendo error arbitrariamente pequeño en potencias bajo cada
ley cambiada, también al usar el radio menor para ambas. Esto evita
pagar una norma exponencial en $l$ de la densidad. La convergencia en
cada $C^j$ justifica (43.3) como identidad formal.

El extremo $x_i$ lleva coeficiente $p_i-p_{i+1}$ al sustituir
$Y=\beta+X$. Localizar primero todos los extremos separa los factores.
Las identidades con uno y dos intervalos dan
$F(p,q)=J(p)/J(q)$ con $J(p)=F(p,0)$. Diferenciar en $p$ manteniendo
$q$ fijo y luego evaluar en la diagonal da $J'(u)/J(u)=u^2$. En particular
$F(0,u)F(v,0)=\exp((-u^3+v^3)/3)$. Este factor exterior se **divide**
en (43.6). Para $U,V$ las coordenadas laterales y $|\psi|\le1$ el
resultado explícito es

$$
\begin{aligned}
\mathbb E[U^m V^n\psi(W)]
&=m!n!\!
\sum_{\substack{2i+3j=m\\2k+3s=n}}
\frac{l^{i+k}(-1)^s}{i!\,j!\,k!\,s!\,3^{j+s}}\,
\mathbb E\psi(W(\beta))\\
&\quad+O_{m,n,h}\big((1+|\mathcal Y|)l^{-h}\big).
\end{aligned}
$$

Como pruebas de signo, con $\psi=1$ los términos principales de
$U^3,V^3,U^3V^3,U^6$ son $2,-2,-4,120l^3+40$. Para $a=b$, la suma
$U+V$ es exactamente un incremento gaussiano y los dos términos
cúbicos se cancelan.

Intenté romper la uniformidad con un intervalo medio arbitrariamente
largo y con un test que detectara cualquier cambio del vector. La
longitud del medio sólo afecta a la variable dentro del test acotado.
Este permanece idéntico si coinciden todas las lecturas. A grado $r$,
antes de deshacer la normalización, la pérdida por fallos se acota por
$C_{r,b}l^r[(2+|\mathcal Y|)l^{-b}]^{1/2}$ para $b$ arbitrario.
Sólo hay un factor del medio. Los otros dos se restauran por separado,
con costo independiente del tamaño de la lista. Los coeficientes de
la normalización inversa tienen crecimiento polinómico a grado fijo.

Para el paso a variación total se toma $l=\sqrt Q$. Los incrementos
exteriores de longitud $Q-l$ son independientes de toda la terna
localizada, incluso si se introdujeron auxiliares para otros sitios.
Los laterales previos tienen norma $O_m(\sqrt l)$. El resto integrado
de Taylor de la densidad gaussiana bidimensional cuesta
$C_mQ^{-m/2}l^{m/2}=C_mQ^{-m/4}$. Los términos anteriores requieren
sólo los momentos mixtos ya estimados, con un test boreliano del medio
por monomio. Esto funciona aunque la ley del medio sea singular. No se
deduce una ley de una serie formal de momentos.

## 4. Lectura adaptativa

Comprobé §44, líneas 86–170, incluyendo cambios consecutivos, una
visita de longitud interior cero, el inicio en la presentación negativa
y el final sin retorno. En unidades de $\sqrt\lambda$ se obtiene

| Presentación | Entrada a la columna de $Y$ | Salida de la columna de $Y$ |
| --- | --- | --- |
| Positiva | $U$, ley de comparación $\rho$ | $V$, ley $\check\rho$ |
| Negativa | $-U$, ley $\check\rho$ | $-V$, ley $\rho$ |

En la presentación negativa $Y$ corresponde a la primera columna.
El cambio de primera a segunda tiene siempre ley de comparación $\rho$.
El desplazamiento $Y(x_0)$ desaparece de todas las diferencias y $w$
es independiente. Esto incluye el caso en que la primera instrucción
negativa sea saltar una celda.

En un itinerario fijado los incrementos de entrada de dos operaciones
son disjuntos salvo extremos. Dos visitas a $Y$ tienen centros a
distancia al menos $2q$, mayor que $2\lambda D$. Si falta una entrada
o un retorno, la extensión de radio $\lambda D$ sólo invade el lado
donde no hay más lecturas. Esto da factorización de los datos relativos
antes de imponer las decisiones.

El punto delicado es el número de itinerarios. Para cada prefijo
numérico, las terminaciones de una visita forman una partición en un
único experimento localizado. La suma de las leyes restringidas por
los indicadores define así un núcleo de masa uno. Su iteración reproduce
la integral de cada itinerario al multiplicar las leyes de sus bloques
por los indicadores. Basta sumar los errores sobre $2(N+1)$ posibles
terminaciones por inicio y telescopar $N+2$ núcleos. No se divide por
la probabilidad de una decisión rara. Las dos agrupaciones distintas
producen el mismo historial de comparación al desagruparlas.

## 5. Barreras opuestas y costos de la malla

En §45, líneas 39–114, los incrementos de la primera columna, orientados
desde $x$ hacia afuera en ambas ramas, son gaussianos independientes
en intervalos disjuntos. A traslaciones fijas la restricción inferior es
creciente y la superior decreciente en esos incrementos. Su probabilidad
conjunta está acotada por el producto. Elegir máximos de $f_a$ y de
$-g_b$ en celdas cerradas cada vez más finas cubre también espigas aisladas
que una malla racional de evaluaciones podría perder.

El promedio espacial de un contacto se reduce a intervalos de longitud
$\alpha^2$ con un punto a distancia vertical a lo sumo $5\alpha$ del máximo
global. La perturbación de altura $6\alpha$ tiene energía
$2\alpha^2(6/\alpha)^2=72$ y la densidad tiene norma $e^{18(p-1)}$
para varianza dos. El solapamiento acotado de las ampliaciones da el
factor $(1+L/\alpha^2)^{1/p}$. Cada intervalo admite un conjunto de
traslaciones de longitud a lo sumo $\alpha^2+2q$. La independencia de
las dos traslaciones espaciales da la segunda cota de (45.2).

El algoritmo deja certificada en el paso anterior la prueba omitida de
la celda presente. Tanto al leer como al saltar, la certificación usa
un solo nivel observado para las dos celdas. Si todos los requisitos
continuos y de malla valen, un rechazo exige falta de seguridad para
ambas barreras. Con $h_x=h(x)$, las ventanas necesarias son

$$
u\in[h_x-S_x-3\alpha,h_x-S_x+\alpha],\qquad
v\in[h_x-I_x-\alpha,h_x-I_x+3\alpha].
$$

De aquí salen las dos restricciones de (45.2) usando
$h(y)\le G(y)+\alpha$ en el soporte pertinente. Las ventanas dependen sólo de
$a,b$ y de la primera columna. El costo de las dos traslaciones
verticales aporta $\alpha^2$ adicional. La comparación de la malla
fina con el evento continuo usa dos umbrales globales, cada uno a
distancia $\lambda^2$ del correspondiente umbral continuo. Cobrar ese
error por cada subintervalo destruiría la prueba.

Verifiqué las potencias con $N=O(\lambda^{-1})$,
$H=O(\lambda^{-6.01})$, $M=\lambda^{-0.02}$,
$\alpha=\lambda^{0.49}$ y $L/\alpha^2=\lambda^{-0.99}$. Por ejemplo,
tomar $j=1600$ en (44.3) basta incluso después de multiplicar por $M$.
Con $p=50$ las potencias de los otros dos términos son
$2-0.02=1.98$ y $6(0.49)-1-0.02-2(0.99)/50=1.8804$.
Ambas superan $9/5$. Los órdenes de momentos que esto exige son muy
altos pero fijos antes de enviar la malla a cero.

## 6. Reversión, truncación y paso al dato determinista

Para la presentación negativa sea $l=-z-\beta$. El par presentado es
$(-P_d(-l),l)$. La condición inferior equivale a $l\ge P_d^\top F$.
Al volver a truncar niveles, el corte se impone a la primera columna
presentada, como en §46, líneas 89–127. La composición transpuesta
aplica antes el intervalo final. Por ello el corto añade
$-A_d^\top(-G)$ arriba en $J(s)$ y $R_d^\top F$ abajo en $J(s+d)$.
Basta realizar cada marginal con formas exteriores independientes y
desplazar las formas después de haberlas generado.

La cota (46.6) vale a cada $s$ determinista con momentos uniformes,
incluso al acercarse $s$ o $T-s-d$ a cero. En duración cero se retiene
la espiga. Un punto de cada lista acota $|z|\le CV$ aun después del
corte espacial. Sobre $V\le L^{1/2}$ la parábola domina las restricciones
omitidas y $|h(x_0)|=O(L^{5/4})<M$. El complemento cuesta a lo sumo
$2C\mathbb E[V\mathbf1_{\{V>L^{1/2}\}}]$. Este argumento no necesita
un control simultáneo sobre todos los tiempos aleatorios.

Con los mismos cuatro desplazamientos al sumar $n$ intervalos,
$d=T/n$, el error es $CTd^{1/5}$. Las masas de los extremos son
independientes de $n$. Su continuidad en los desplazamientos sigue de
la fórmula de la parte positiva en (46.3) y dominación
integrable en compactos. Los rectángulos racionales sobre $D_n$ generan
la sigma-álgebra de pares y las masas en $D_n$ son finitas. Repetir el
argumento con dos referencias independientes da la simetría de la
medida de referencia.

Las bolas del espacio ponderado de funciones sublineales tienen masa
finita por evaluación en cero y positiva por aproximación poligonal y
control de las colas brownianas. En cada bola acotada, sobre destinos
compactos, la parábola confina los orígenes en un compacto común de
cada realización. Esto permite encoger las bolas hacia cualquier centro
y usar convergencia acotada. Para espigas, la aproximación decreciente
del §46 confina los orígenes por la primera aproximante y una oferta
activa. La continuidad del límite permite usar convergencia uniforme
en compactos. Para las otras entradas basta agotar una lista densa
del dominio activo.

## 7. Intentos de extrapolación que sí fallarían

1. Si se impusiera $d=1/S$ **antes** de tomar el límite de deposición,
   la duración física sería uno y ni siquiera habría acceso simultáneo
   en general. En §§41–42 se fija primero cada $d$ y cada lista finita,
   se pasa al límite y quedan constantes uniformes. Después puede crecer
   la lista con la malla en el campo continuo. De igual manera, el
   número de filas de la aproximación browniana tiende a infinito antes
   de variar las ventanas de lectura.
2. El corte de nivel de §46 no sería uniforme sobre alturas iniciales
   arbitrarias que dependieran de la malla. Para dos espigas en cero con
   $f_d(0)=\lambda^{-1}$ y $g_d(0)=\lambda^{-1}+1$, la masa $K_d^+$
   sin corte tiende a uno porque $(P_d\beta)(0)=O_{L^1}(\sqrt\lambda)$.
   La masa con corte tiende a cero por la cola gaussiana de
   $\beta(0)-\beta(x_0)$ y $M\ll\lambda^{-1}$. El §45 provee una
   comparación uniforme **ya truncada**. El §46 retira el corte sólo
   para las formas derivadas de listas fijas con desplazamientos
   acotados. Esas formas sí pueden variar con $s,d$, incluso convertirse
   en espigas en los extremos.
3. Contraer también con la malla los intervalos de promediado podría
   hacer divergir las cotas de las densidades. Aquí se mantienen fijos
   y se usa continuidad después de telescopar.

Estos tres ataques delimitan los cuantificadores de la prueba. No
encontré que el texto incurriera en esas extrapolaciones. Como mejora
de lectura sugeriría distinguir el radio $\sqrt Q$ usado antes de la
convolución en §43 de la ventana $L=Q$ de §44 y recordar al comienzo
de §44 que para entonces se trabaja exclusivamente en campos continuos.
