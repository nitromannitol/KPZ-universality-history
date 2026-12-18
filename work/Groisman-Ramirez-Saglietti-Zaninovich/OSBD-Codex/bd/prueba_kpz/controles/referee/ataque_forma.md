# Dictamen independiente sobre la competencia de franjas y las facetas

15 de diciembre de 2026, Santiago. Revisé la versión congelada en
`historial/articulo_20261215_1355`, en particular las pp. 22–27 y
43–45 del artículo. Contrasté la numeración impresa con las fuentes y
verifiqué las sumas SHA-256 de la copia. El PDF tiene huella
`6b2c2fffd0801e3a16c63209ed65314251b02d84ac52d38772a60b4bd76b3801`.

**Dictamen.** No encontré una implicación sustantiva sin probar en las
Proposiciones 4.1, 4.2 y 9.1. La exclusión de facetas terminales resiste
el ataque aun si el precio extremo es finito y aun si la faceta
hipotética ocupa todo el intervalo de direcciones. En el §4 de este
dictamen doy otra prueba de la última contradicción por covarianza.
La cota (9.1) es uniforme en cada compacto interior de precios. La
demostración no proporciona constantes uniformes hasta los frentes ni
determina si el precio extremo es finito. El dictamen se limita a estas
afirmaciones y sus dependencias.

## 1. Qué se necesita de las secciones iniciales

Uso la ley ordinaria de los relojes independientes de tasa uno, salvo
las perturbaciones que se especifican abajo. La línea inicial tiene
pendiente $-p$, el premio corregido es $Z=P+p\Delta X-sv(p)$ y los
saltos van **al** sitio marcado. Se pueden omitir marcas. La
concatenación exige acceso real con $H$. El déficit
$D_p(s,n)=(sv(p)-pn-H^+_{0,s}(0,n))^+$ es una variable acotada por
$C(1+s)$ en la banda, incluso sin acceso. Las dos funciones de $H$
tienen papeles distintos en cada una de las estimaciones siguientes.

* En el Lema 1.1 el costo de una inserción para el máximo promediado
  sobre la entrada afín es a lo sumo el incremento medio del sitio.
  Tras normalizar por $1+|r|$ queda acotado gracias a (1.6). La
  desigualdad de la cuerda para la exponencial vale también con
  parámetro negativo. El cambio de tiempo da deriva no positiva y la
  cota exponencial se conserva al retirar el paro por Fatou. La cota
  del sesgo usa submultiplicatividad de la suma de exponenciales por
  dos intervalos independientes. Se suma sobre desplazamientos y se
  descarta la cola mediante (1.2). En particular la cota superior
  centrada en $sv(r)$ vale incluso si el precio de prueba carece de
  equilibrio.
* En la Proposición 1.2 comprobé especialmente (1.12), que se usa
  fuera del alcance de (1.11). En la escala más corta la fracción de
  tiempo remanente es a lo sumo $1-1/\sqrt{1.10}<0.047$ y la altura
  exigida es menor que $0.43t$. En el paso inductivo, con las letras
  de §1.5, $A\le B\le100A$ y
  $C_0 L(\sqrt t-\sqrt h)\ge(1+2B/A)e$ se siguen de
  $C_0\ge5000K$. Así $|q_*|\le\tau-e$. Los dos extremos de $W$
  acotan a $q_*$ por (1.13) al hacer tender el precio a cada infinito.
  Se puede minimizar $W(r)-rq_*$, pues hay finitas ofertas y se
  admite igualdad en un extremo. El punto $z_*$ cae entre las
  ofertas activas al elegir la más próxima y usar $A/B\le1$.
  Para cada una, $G(A,q_i)\ge W(r)-rq_i$ resulta de la cota
  superior simultánea para **todos** los precios. La concavidad da
  la misma desigualdad en $z_*$ y en particular $|m-q|\le B$.
  El coeficiente del precio dual tras la concatenación es
  $(1+B/A)(\tau-e)=t-C_0 L\sqrt h-(1+2B/A)e$. Esto basta para
  (1.12). El margen interior sólo aparece después. La malla de
  precios es legítima porque la normalización $r/(1+|r|)$ convierte
  cada oferta en una función Lipschitz con constante controlada por
  el cono. No se usa regularidad en $c=1$.
* Seguí la Proposición 2.1 para descartar circularidad en la obtención
  del precio. En la prueba por contradicción, para cada ancho $s$ el
  primer índice exitoso entre copias disjuntas tiene esperanza acotada
  al ponerlo en cero sobre el fracaso total. La conexión se hace con
  relojes posteriores. El costo medio $O(bs\,\mathbb E K)$ es
  $o(ms)$ y $d_0(t+D)=o(ms)$ incluso para $t=4s^3$ y
  $s=\rho^{-60}$. En la cota superior para $N(s)$ se agrega
  intensidad en toda una franja determinista. El costo cuadrático
  del cambio de ley queda acotado porque el volumen es $O(s^4)$ y
  la intensidad añadida es $O(s^{-2})$. El minimizador de
  $N(s)/s^4$ satisface $s\ge2^{-1/4}\rho^{-15}$, lo que permite
  bajar a $\delta s$ para cada $\delta$ diádico fijo. En el paso a
  tiempos libres se vuelve a la ley ordinaria para buscar el último
  inicio después de acotar la probabilidad del primer fin. Cada
  extensión utiliza un paro en su propia orientación. Los relojes
  de las extensiones quedan fuera de los testigos del conteo final.
  En una etapa con $d\ge1$ fragmentos completos se gana a lo sumo
  $(2d+1)h\le-2h+5hd$. Los testigos son disjuntos por sus tiempos
  de uso, incluso al repetir la caja. El costo de la unión es a lo
  sumo $30^M(4q)^{\lfloor M/10\rfloor}$, sumable por la elección
  de $q$. La desigualdad de ocurrencia disjunta se demuestra en el
  propio artículo. Esta parte no requiere excluir previamente
  facetas de $g$.
* Para §4 basta la existencia en la Proposición 3.1. La coercividad
  de $C_c$ da tensión de las leyes y primer momento finito en el
  límite para cada $|c|<1$.
  El promedio estacionario satisface $j\ge v(r)$ por independencia
  de la entrada y Jensen. La igualdad del mínimo y la
  diferenciabilidad de $g$ fijan $p=R(c)$ y $j=v(p)$. Aunque la
  coercividad se deteriore al acercarse al frente, en la martingala
  de (3.5) sólo interviene la cota $j\le v(0)+|p|$.

## 2. Intentos de invalidar la Proposición 4.1

**Sesgo del origen elegido.** Una cota de primer momento de
$|\eta_i|$ para un $i$ fijo podría fracasar en un índice elegido por
la entrada. El Lema 3.3 evita exactamente esa inferencia. Con $A$
fijo, se elige el índice de $B_n$ con la entrada antes de mirar la
losa. Su acceso tiene probabilidad condicional $\alpha_s$ constante
y la oferta al acceder tiene la ley de una conexión trasladada. Como
$Y\ge B_0$ siempre y $Y\ge B_n$ al acceder,
$\alpha_s\mathbb E(B_n-B_0)^+\le js$. El costo del fracaso en la
cota de $\mathbb E M_s^-$ queda acotado por
$(1-\alpha_s)((js-pn)^++js/\alpha_s)$. Para tiempos cortos se usa
$M_s\ge-js$. Esta cota vale para todo vector finito y duración
determinista. Tras un paro de la exploración inversa se aplica al
vector actual y al tiempo restante. La desigualdad maximal a partir
del paro y los saltos a lo sumo $j$ dan la integrabilidad exponencial
de (3.8). Basta redondear $ds$ como desplazamiento de prueba, pues
$F$ de (4.1) domina al de (3.7).

**Sesgo del mejor cruce.** En (4.5) las $m$ ofertas son copias
independientes por traslación entera y confinamiento. El mejor cruce
determina un extremo antes de leer el conector. Condicionalmente a los
cruces, su desplazamiento pertenece a la banda. Al anular el factor
exponencial si falla el acceso, su esperanza es al menos
$1-\lambda F(l)/Q-Ce^{-cl}$. La oferta combinada compite en un
destino fijo. El mismo razonamiento vale para un solo intervalo de
destinos sin confinamiento pasado. No se multiplican probabilidades
de tales intervalos en la misma losa.

**Centro elegido por una trayectoria larga.** El registro de §4.2
retiene la última aproximación hasta exceder $w$. Entre renovaciones
la variación es mayor que $w/2$. Con variación total $\rho wN$,
hay a lo sumo $2\rho N$ renovaciones y la suma de sus tamaños en
unidades de $w$ es a lo sumo $3\rho N$. Para un registro fijado los
centros y las excepciones son deterministas. Una pieza ordinaria
cabe en un trasladado entero de la franja de prueba, pues
$2w+1/2\le4w$. En la excepcional sólo importa el destino registrado.
Las losas son entonces independientes. La unión sobre los registros
cuesta $\exp(C\rho\log(1/\rho)N)$, lo que da (4.6) aun con centros
no enteros. Para $m,\delta$ fijos, $w$ es una fracción positiva de
$at$, así que (4.3) permite $\rho,\omega\to0$. Con dos copias
independientes y (4.5) se obtiene (4.7). La constante principal es
uniforme en $m,\delta$ aunque el umbral de $t$ pueda depender de ambos.

**Reserva condicionada al fracaso.** El déficit global de la reserva
podría estar correlacionado con todas las pruebas. Se lo descompone
por segmento. En el marco de una de las dos familias, la proyección
transversal de un segmento mide a lo sumo $(2C_0+1)at/K$.
Basta tomar $C_2>100(2C_0+1)$ y cubrir además el umbral de la
reserva para que esa proyección mida menos que $2w$, separación
mínima entre franjas. En cada familia el segmento toca a lo sumo una.
La elección de las otras $m-1$ es geométrica. El déficit restringido
depende sólo de las marcas dentro de su región, incluso al fracasar
el acceso. Por tanto se puede descartar el indicador de fracaso de la
franja posiblemente tocada y multiplicar por $p_t^{m-1}$ para las
restantes. Se hace por separado en cada familia. El costo de un
fracaso de acceso es $O(t)$ por el uso de $H^+$ en el déficit global.
Para $K$ fijo el error total es $o(1)$.

Las longitudes $L_\pm$ pertenecen al intervalo requerido porque
$|n-dt|/(2a)\le t/4+1/a$ y $1/a=o(t)$. En la desigualdad final
primero se pasa al límite en $t$ con parámetros auxiliares fijos.
Después se puede tomar $\gamma(m-1)>1$ y $\delta$ suficientemente
pequeño. No hace falta simultaneidad de las estimaciones para una
cantidad creciente de franjas.

## 3. Ataque al frente y al uso de la erosión

Intenté forzar el fallo de acceso en $e=1$ aprovechando que a
distancia $T$ el radio de Poisson fluctúa en escala $\sqrt T$. La
prueba de §4.4 evita pedir ese acceso. En una faceta fija con extremo
$1$, sean $T=NL$, $N=\lceil t^3\rceil$,
$B=C_0\sqrt{T(\log(\mathrm e+T)+\log T)}$ y
$n_T$ el entero más próximo a $T-C_3\sqrt{T\log T}$. Tomando
$C_3>\sqrt2 C_0$ se tiene

\[
  \frac{n_T}{T-B}
  =1-(C_3-\sqrt2 C_0+o(1))\sqrt{\frac{\log T}{T}}
  \in[1-2a,1]
\]

para $T$ grande. Por (1.12),
$H(0,n_T)\ge (T-B)v(p)-pn_T$ salvo probabilidad $O(T^{-1})$.
El costo corregido es a lo sumo $Bv(p)=o(N)$.
Esto usa que $a>0$ está fijo en la primera aplicación. No requiere
un módulo de continuidad de $g$ en el borde.

Para descartar que la trayectoria elegida sesgue sus radios, se
imponen cotas simultáneas en todos los sitios de $[-10T,10T]$ y los
tiempos de malla de las losas. Los radios hacia delante y atrás
tienen marginal de Poisson y se redondea extendiendo por espera.
Para cada $u$ se tiene $y_k(u)\le A$ y $z_k-y_k(u)\le A$,
con $A=C\sqrt{t\log t}$. En particular $D_k\le2A-z_k$.
La suma de $z_k$ es el error terminal, de orden
$\sqrt{T\log T}$. Esto da (4.9) para la misma trayectoria que
alcanza el premio. La reflexión da el otro frente.

En un extremo interior el cociente unilateral de $v$ converge al
extremo correspondiente del conjunto **completo** de contactos.
Usando ambos precios en prefijo y sufijo como en (4.8),
$D_k\le2U_k-z_k$ y $A/\kappa=o(t)$ dan (4.3).
El precio inclinado sólo requiere la cota afín. Para la reserva de
una faceta fija $C_0=100/a$ basta por (1.2). Si (4.10) fallase,
las parejas deterministas casi récord de
$\mathbb E D(t,n)/t^\gamma$ absorberían los costos de duraciones
menores que uno uniformemente para $1\le s\le t$, dando (4.2).
La Proposición 4.1 proporciona así (4.10).

## 4. Sesgo de intensidad y una segunda demostración de la contradicción

En §4.5 se escoge una franja **determinista** $\mathcal S$ de radio
$4w$, $w=K_1\sqrt{t\log t}$, $L=l=t/2$. Para todo $K_1$ fijo
suficientemente grande se puede usar (4.6) con $\rho=C/K_1$, y
(4.5) con $2\lambda$ porque $4w\le al/2$ eventualmente. Resultan
$\mathbb E Y\ge1/2$ y $\mathbb E Y^2\le C$. No se necesita (4.2)
en esta repetición. Los centros utilizados para obtener (4.6)
desaparecen al tomar la unión sobre los registros.

En la prueba impresa, dado el ambiente viejo, la gráfica del
optimizador medible ocupa exactamente un sitio de $\mathcal S$ por
unidad de tiempo. Las visitas repetidas al mismo sitio ocupan
intervalos disjuntos. La superposición independiente de intensidad
$\alpha=(Lw)^{-1/2}$ en toda $\mathcal S$ aporta, sobre esa gráfica,
una Poisson de media $\alpha L$. Las marcas añadidas coinciden con
saltos viejos con probabilidad cero y pueden usarse como permanencias.
El evento de ganancia se formula después sólo en términos del máximo
de la configuración superpuesta. Si $V$ es el volumen de $\mathcal S$,
la segunda potencia de la densidad tiene media
$\exp(V\alpha^2)\le\exp(8+2/w)$. Así una probabilidad inferior
positiva bajo la ley aumentada da otra bajo la ley ordinaria. El
sesgo que habría al aumentar la intensidad exclusivamente sobre una
trayectoria elegida por sus propias marcas queda evitado.

**Control independiente por Mecke.** Sea $N_{\mathcal S}$ el número
de marcas de la franja bajo la ley ordinaria y
$D_zY=Y(\omega+\delta_z)-Y(\omega)$. Por (1.5),

\[
 \operatorname{Cov}(Y,N_{\mathcal S})
 =\int_{\mathcal S}\mathbb E D_zY\,d\lambda_{\rm vol}(z).
\]

Aquí $\lambda_{\rm vol}$ es conteo por Lebesgue. La integrabilidad
se sigue de los segundos momentos. Para cada configuración,
$D_zY\ge0$. Si $Y>0$ se fija un optimizador del ambiente original.
Para casi todo tiempo $u$, insertar en $(X(u),u)$ permite una
permanencia extra sin variar ningún salto, extremo ni confinamiento.
Luego $D_{(X(u),u)}Y\ge(e^{\lambda/Q}-1)Y$. Al integrar primero
para esa configuración se obtiene

\[
 \int_{\mathcal S}D_zY\,d\lambda_{\rm vol}(z)
 \ge L(e^{\lambda/Q}-1)Y .
\]

La desigualdad es trivial también para $Y=0$. Por Cauchy–Schwarz,

\[
 \frac{\lambda L}{2Q}
 \le \operatorname{Cov}(Y,N_{\mathcal S})
 \le \sqrt{\operatorname{Var}(Y)V}
 \le C\sqrt{(8w+2)L}.
\]

Por tanto $Q\ge c\sqrt{L/w}\ge c'(t/\log t)^{1/4}$, incompatible
con (4.10) para cualquier $\gamma<1/4$. Esta derivación comprueba el
paso final sin cambiar la ley de los relojes. En particular, si
$R$ alcanzara su extremo en el interior, la monotonía y continuidad
de $g$ hasta el borde producirían la faceta ya excluida. Se obtiene
(4.11), incluso si se intenta $r_*=0$.

## 5. Insumo espacial efectivo de §9

La reducción a (9.5) necesita (7.11) con su pérdida logarítmica a
edad finita. Para este paso no hacen falta la mejora de momentos
de §6, la cota de convexidad de §8 ni los controles de contactos
posteriores. Seguí la dependencia por §§5 y 7.

1. En el Lema 5.1, dos precios separados tienen todas sus direcciones
   de apoyo separadas por inversión de (2.1). Basta integrar en
   puntos de diferenciabilidad de la convexa $v$. La segunda
   diferencia $A$ de (5.2) paga la unión sobre los tiempos
   $s_j=nB^{(3/2)^j}$, porque la separación de precios sólo decrece
   polinómicamente en $j$. El cruce de los dos optimizadores ordena
   los gradientes de edades distintas. Esto controla (5.1) antes
   de saber que un precio tiene una sola dirección.
2. En (5.7) se proyecta el efecto de una inserción sobre el futuro
   estricto y se integra la suma de cuadrados antes de elegir un
   tiempo **determinista**. Cuando hay acceso en $J$, la diferencia
   terminal tras la inserción queda entre su valor previo y $L_k$.
   Por ello el signo por nivel queda fijado por el futuro y es
   válida (5.8). El par nivel-sitio que detecta ancestros distintos
   depende de la entrada. Para cubrirlo se marcan todos los pares
   hasta distancia $M$ de cada cruce en la sucesión monótona $L$.
   Su número medio es $O(M)$ por (5.4). La distancia entre ancestros
   extremos homólogos tiene media uno por traslación y orden. El
   costo total es $Ce^{-ds}+1/M+C\sqrt{M/s}$. Con $M$ de orden
   $s^{1/3}$ da (5.6). El paso de la fase redondeada a la línea
   real usa ambos extremos comunes y constancia de la diferencia
   de premios entre ellos por Monge.
3. En §7 se invierten el tiempo y los extremos. Para cada precio
   relativo fijo fuera de una clase discreta, el traslado de marcas
   se decide con el pasado estricto. Cada índice nuevo recibe
   exactamente una fuente, lo que da el producto de funciones
   generadoras de Poisson. El primer encuentro de los optimizadores
   depende también del futuro. El Lema 7.1 lo cuenta mediante Mecke
   antes de comprimir los tiempos posteriores. Las cadenas de índices
   iguales o adyacentes identifican la familia movida también en la
   imagen. Como las actualizaciones adjuntas a distancia al menos dos
   conmutan, se conservan todos los valores de continuación en el corte
   del encuentro. Por eso se conserva su carácter de primero. El
   jacobiano inverso cuesta a lo sumo $(1+1/l)^l\le\mathrm e$.
   El silencio se fabrica sin tratar el encuentro como paro.
4. Para $j<n\le c_0T^{1/3}$, (5.6) da encuentro hasta $T/2$ con
   probabilidad al menos $3/4$. La restricción
   $|X_j|\le4M_n$ conserva probabilidad $1/2$ por monotonía de
   $M_j$. El costo de descartar demasiadas marcas posteriores es
   $CT^2e^{-cl}$ mediante Mecke en puntos fijos e integración de una
   longitud de precio a lo sumo $1/8$. Basta $l=O(\log T)$. La
   reflexión permite $q=-r\le0$, así que dos marcas auxiliares
   bastan. La suma de (7.8) da
   $c(n-1)/\log^2(2+T)\le2(4M_n+1)M_n$. Exigir silencio en ambas
   vecinas de cero y comparar una marca en cero con dos marcas da
   $M_n\ge e^{-3}/2$ y permite absorber el término lineal.
   Esto verifica la escala requerida de (7.11).

## 6. Segunda aplicación con anchura decreciente

Fijado un compacto de precios en $(-r_*,r_*)$, (4.11) implica que
$\Gamma_q(1)$ y $\Gamma_q(-1)$ tienen mínimos estrictamente positivos
en él. Por continuidad conjunta todos los subniveles suficientemente
bajos permanecen en un compacto interior de direcciones. Así se
obtiene el mismo margen $\varepsilon$ para toda esta aplicación.

Si falla (9.1), sobre los bloques completos de longitud $4\sqrt L$
entre $L/2$ y $L$ la caída total del logaritmo de la longitud es
$o(\sqrt L)$, y alguno tiene caída $o(1)$. En (9.3) esto da
$a\ge M^{-o(1)}$ y una ampliación total $o(a)$. Para
$\kappa=bM^3$, todo apoyo de $q+\sigma\kappa$ pertenece a
$I_q(2\kappa)\subset I_q(bM^4)$. Sólo se necesita la parte positiva
del exceso en (9.4), acotada por $o(\kappa a)$.

En la banda, el costo de forma es a lo sumo $bs+C$ por redondeo y
Lipschitz local. Integrando (1.11) y usando el tope determinista del
déficit se llega a $F(t)\le C\sqrt{tL}$ para $1\le t\le S$. Para
el sentido opuesto, con $N=\lceil S^4\rceil$ el promedio de los
incrementos corregidos de la media entre $NS$ y $2NS$ es a lo sumo
$C\sqrt{NS\log(2NS)}/N=o(1)$. Se elige $k$ sin mirar los relojes.
En cada destino $n_\pm$, la oferta desde cero en la última losa
controla la parte negativa de $Y_n$ al acceder. En el fracaso, esperar
en el destino cuesta en media a lo sumo un polinomio de $S$ por
(1.2), multiplicado por la probabilidad exponencialmente pequeña de
fracaso, independiente de la entrada. El incremento espacial de edad
$(k+1)S\asymp S^5$ tiene distancia $aS+O(1)$, menor que la escala
$((k+1)S)^{1/3}$. Por (7.11) su primer momento absoluto es al menos
$c\sqrt{aS}/L$. Como $\mathbb E|Y_n|\le1+2\mathbb E Y_n^-$,
resulta (9.5).

Al elegir la pareja casi récord para el exponente $1/4$, la razón
entre la cota superior hasta $t_-$ y la inferior disponible hasta
$S$ es $O(L^{3/2}M^{-1/2}/\sqrt a)=o(1)$. Por consiguiente
$t\ge t_-$ y $Q\ge c\sqrt{at}/L$. Los cocientes críticos son

\[
 \frac{bt}{Q}\le C\frac{L}{M\sqrt a},\qquad
 \frac{\sqrt{tL}}{\kappa at}\le\frac{\sqrt L}{Ma},\qquad
 \frac{b}{\kappa a}=\frac1{M^3a}.
\]

Los tres tienden a cero. Para seguir cada extremo en
$N=\lceil t^3\rceil$ losas, el error de conexión es
$bNs+O(\sqrt{Ns\log(Ns)})$.
Tras dividir por $NQ$ es despreciable. Al sumar (4.8) y dividir por
$Nat$ los mismos cocientes controlan el término de costo y el de
inclinación. En la reserva $s=t/K$ con $K$ fijo, por lo que
$A/(\kappa as)=O(K\sqrt L/(Ma))=o(1)$. La cota de desviación en
§9.3 da $D_*\le2as$ y el fracaso de probabilidad $O(t^{-4})$
contribuye $o(1)$ en esperanza. Aquí la constante de reserva es
**dos, independiente de $a$**. Reutilizar $100/a$ de §4.4 habría
dejado sin justificar la contradicción para anchos decrecientes.

Quedan verificadas las tres hipótesis incompatibles de la
Proposición 4.1. La cota (9.1) excluye toda faceta interior. Para
(9.2) basta tomar $q=R(c)$ y $L=C\log^2(2/|x|)$ de modo que
$e^{-d_0\sqrt L}\le |x|/2$. La inclusión simultánea de $c$ y $c+x$
en ese subnivel sería imposible. Las constantes se eligen para
cada compacto interior antes de variar la dirección.
