# 100 · Acoplamiento de dos separaciones y conservación de los valores relativos

15 de diciembre de 2026, versión 1. BD clásico en $\mathbb Z$ con adhesión lateral. Los relojes de cada relleno son Poisson ordinarios de tasa uno dados los datos exteriores. Esta nota desarrolla la parte de empalme de revisiones/barreras_contacto.md, versión de las 02:32 del 15 de diciembre, incluida la adenda de cuatro filas. Antecedentes, ../avances/auditoria_kpz/prueba/45 a 48, y ../eje/avances/318 a 322 del 14 de diciembre. Usamos 001 v2 §§1–4, 088 v1 §6, 089 v1 §§1–2, 091 v1 §§1–4, 092 v1 §3, 097 v1 §1 y 099 v1 §§1–6. La frecuencia de los exteriores considerados se prueba por separado.

## 1. Recintos y datos de contorno

Tomamos dos experimentos con una misma pendiente $r$ en un compacto interior, $c=v'(r)$, y con dos grupos terminales cada uno como en 097 §1. Se eligen los ganadores inferiores. Los grupos y los premios pueden diferir entre experimentos. Los tiempos, la geometría de las celdas y las listas de opciones se identifican por traslación, incluidos los relojes en filas enteras. Damos la geometría que usaremos en las aplicaciones.

Para $N=\log_2 n$ tomamos el intervalo $I$ de índices enteros entre $N/4$ y $N/3$, con mínimo $j_-$. A índice $j$ usamos $S=2^j$, $B=B_S$, $R=B^2$ y la aproximación $\bar c$ más próxima a $c$ en múltiplos de $2^{1-j_-}$ con desempate fijo. Se tiene $|\bar c-c|S=o(R)$ uniformemente por (654). En coordenadas $t,i-\bar c t$ partimos el plano en celdas con intervalos cerrados a izquierda, abiertos a derecha, de longitudes $S$ y $d_j=2^{\lfloor\log_2 R\rfloor}$ respectivamente y extremos múltiplos de esas longitudes. Para una celda $C$ de centro $(t_C,x_C)$ usamos
$$
       s=(t-t_C)/S,\quad x=(i-\bar c t-x_C)/R,\qquad
                     U_C=\{|s|\le2,\ |x|\le W\}.
 \tag{723}
$$
$U_C$ es el recinto que se rellena. Los puntos en su borde pertenecen a él, aun si contienen una columna entera. En el exterior se conocen los relojes restantes y la entrada a un horizonte determinista anterior, con el ancla de alturas fijada en esa fecha. El corte $s=2$ debe preceder al terminal. Las variaciones de las alturas hasta $s=-2$ y los premios futuros desde $s=2$ se conocen en el exterior. En los cortes fijos se trabaja sin marcas, lo que rige simultáneamente casi seguramente.

Las traslaciones entre celdas de un mismo índice se hacen en filas enteras porque $\bar c S$ es entero, y conservan la subdivisión en celdas de índices menores. También los recintos son anidados para $W$ grande fijo. En efecto $R_{2S}/R_S\ge1+d_*$ con $d_*>0$ uniforme. Si $B_{2S}/B_S=1+\epsilon<2$ y $h=1/B_{2S}$, los dos trozos que añade el radio $(1+\epsilon)h$ tienen masa de $v''$ a lo sumo $C\epsilon^\alpha U(r,h)$ por (619) en sus respectivos centros y ampliación a radio $3h$ en $r$. Luego $2\le(1+\epsilon)^2(1+C\epsilon^\alpha)$ por (620). La posición del centro de una hija inmediata dista a lo sumo $1/2$ de la de la madre en cada coordenada de ésta. Basta $W/(1+d_*)+1/2<W$. Para $l\ge1$, $j-l\in I$, $q=2^{-l}$, hay por (654)
$$
                  2^l d_j/d_{j-l}\le C q^{-1-2\Theta}
 \tag{724}
$$
hijas de esa razón temporal, incluso si alguna longitud espacial se repite entre índices.


Para la entrada $f$ a $s=-2$ y las dos listas de continuación $P_1=P,P_2=Q$ a $s=2$ se usan las alturas corregidas $H$ y los premios $P_t^e$ de 097 §1 divididos por $B$, restando en cada lista su valor en la fila más próxima a $x=0$ en su propio corte. El anclaje del dato posterior se exige finito en cada grupo. De esta manera el problema en el recinto y su complemento durante la losa es el de maximizar
$$
                         f(x)+U(\pi)+P_e(y),
$$
entre las caras temporales, con $U=Z/B$ como en 091. Los valores físicos se recuperan multiplicando por $B$ y restituyendo las constantes. Un cambio artificial de fila de hasta cuatro sitios en un corte de ensayo es exclusivamente una consulta de valores. En el premio corregido se añade por ese salto $r$ veces el cambio de fila dividido por $B$, sin cobro físico.

## 2. Admisibilidad exterior

Fijamos $D_0\ge2$, $d>0$, $0<100\lambda<\min(1,d)$, $\zeta>0$, una malla finita de puntos en $[-D_0,D_0]$ y una constante $V_0$. Estos parámetros y los de la puerta son comunes a los dos experimentos. Escribimos $T^\nu$, $\nu=-,+$, para las dos posiciones elegidas de esa malla en **cada** experimento, consultando las listas en las filas más próximas. Esas elecciones pueden diferir entre los dos experimentos. Las siguientes condiciones sólo se refieren al exterior de $U_C$.

1. Se tiene $|f(x)|,P(x),Q(x)\le D_0(1+|x|)^{3/4}$. En dos posiciones $T^-<T^+$ separadas por al menos $d$, ambas listas posteriores son finitas y de módulo $\le D_0$ con oscilación $\le\lambda$ en sus radios $\zeta$. En esas posiciones
$$
                 (P-Q)(T^-)-(P-Q)(T^+)\ge d .
 \tag{725}
$$
2. Todo trayecto entre $s=-2$ y $s=2$ que evita el recinto, en ambas caras de cada salto, tiene valor total a lo sumo $D_0$ en cada problema. Se permite un salto artificial de hasta cuatro sitios en $[-1/2,1/2]$, con ambas caras fuera.
3. Al rellenar con la ley ordinaria, con probabilidad condicional $\ge1-p_c/100$ se tienen (655) y los enlaces en toda la losa $[-2,2]$ con constante $V_0$. Aquí $p_c$ es el piso de 099 §6 en radio propio dos. Se permite debilitar la potencia positiva de $\Delta$ en (655) a $\theta/2$ con las constantes ajustadas. En esta nota se usa $k>0$ fijo común para el descuento, reduciéndolo si hace falta.
4. Se preparan tres opciones deterministas de fechas de puertas según §§6–8. Losas de opciones distintas están a distancia positiva fija en las unidades de la madre. En al menos dos opciones, para cada ensayo de una lista finita de sucesos $E,G_0$ de 099 §1 se tiene
$$
                  \mathbb P(G_0^c\mid E,\mathcal O_C)\le\sqrt\pi .
 \tag{726}
$$
$\mathcal O_C$ es la información exterior. Se usan listas comunes por traslación. El parámetro $\pi$ de (719) se puede reducir después de fijar el tamaño de las listas y una separación temporal mínima entre las opciones.

Fijados los datos del primer inciso y $V_0$, para todo $W$ fijo suficientemente grande se completan los parámetros del cuarto inciso. Se precisará su orden para la aplicación en muchas escalas.


## 3. Registros y resultado

A un tiempo de ensayo $v$ sin marca de fondo, para una fila $i$ y $|m'|\le4$, sea $A^e_{i,m'}$ el máximo físico en el problema $e$ con salto obligatorio de $i+m'$ a $i$ en el corte, menos el máximo ordinario de ese mismo problema. En las unidades físicas y con las listas de 097,
$$
    A^e_{i,m'}=H(v,i+m')-r m'+P_v^e(i)-F_e,\qquad
           [A^e_{i,m'}]_{\rm inf}=\max(-10L,A^e_{i,m'}),
          \qquad L=(\log n)^3 .
 \tag{727}
$$
La longitud del salto no cambia la regla ordinaria. El caso $m'=0$ lee la pérdida negativa de pasar por una fila. Se permite $-\infty$ antes del recorte.

**Empalme.** Dados dos exteriores admisibles en un mismo índice, hay un acoplamiento de los rellenos ordinarios con la siguiente propiedad, de probabilidad $\ge p_*>0$ uniforme.

* Las dos separaciones de ganadores inferiores coinciden por traslación en una marca de la parte central de la madre, con $|x|<1/8$ en la fila inferior tras la separación. La marca se encuentra en una losa media con relojes compartidos en el recinto, con margen temporal $\ge\beta>0$ hasta sus bordes.
* Para cualquier hija $D$ que contenga ese punto, con $q$ suficientemente pequeño y $qS$ suficientemente grande, reemplacemos $U_D$ en ambas muestras por un mismo relleno. Si el fondo resultante cumple las dos pruebas de §4, en todos los tiempos de ensayo de la hija coinciden por traslación los registros (727) recortados, para ambos problemas y todas las filas. Esto se refiere a tiempos en la **celda** de la hija, no a toda la duración de su recinto.

La cota de probabilidad se refiere al acoplamiento previo al reemplazo de la hija. No incluye la probabilidad de éxito de las dos pruebas del fondo nuevo. Tampoco se afirma que en el fondo reemplazado se mantenga la separación en la misma hija.

**Criterio de intercambio.** Bastará que en dos puertas que rodean a toda la zona de ensayo se dé lo siguiente para cada grupo, en las dos orientaciones del intercambio. Cualquier camino de una muestra con el salto indicado de valor físico superior al máximo ordinario menos $10L$ y cualquier óptimo ordinario del mismo grupo en la otra muestra comparten una marca en cada puerta. La parte entre las caras posteriores de las dos marcas queda en la región de relojes comunes en ambos caminos, incluyendo el salto.

En efecto, al intercambiar los segmentos entre esas caras, el primer recorrido es ordinario y el segundo admite el salto en la posición identificada por traslación. Se conserva la suma de premios, pues las dos ofertas exteriores quedan en su respectivo problema y los tramos intercambiados tienen las mismas marcas y duraciones. El primer registro sin recortar es así menor o igual al segundo. Intercambiando los papeles se obtiene la igualdad de los registros recortados. Esto sirve también para una fila alejada, pues si el salto no está en la zona común es imposible alcanzar el umbral. La comparación es con el máximo ordinario **de la propia muestra después del reemplazo**.


## 4. Losa común y prueba de la hija

En $|s_0|<1/8$, para $0<a<1/20$ pequeño ponemos $s_\pm=s_0\pm a$. Reservamos el intervalo $[s_-,s_+]$ para la losa media, y definimos
$$
                 e_a=d_2 a^{2\Theta}\le R_{2aS}/R
$$
con $d_2>0$ fijo pequeño por (654). En una primera realización que se llamará de referencia se comparten los relojes de esa losa en los dos recintos. Los completamos en el exterior con unos mismos relojes auxiliares ordinarios independientes de los datos previos. En esa completación ordinaria exigimos el suceso de reunión de 099 §6 para todas las puntas en radio $2e_a$ en las dos caras de la losa media. Tiene probabilidad $\ge p_c$, aun tomando $a$ muy pequeño fijo y $n$ después grande.

Pedimos (655) y sus enlaces en ambas referencias efectivas por el tercer inciso de §2 y en la completación con constante $V_0$. Se toma $V_0$ suficientemente grande para que el fallo auxiliar cueste $\le p_c/100$, considerando (655) en una extensión ordinaria de duración comparable con $S$ antes de fijar $a$. Con $a$ pequeño, cualquier recorrido de la losa media de premio $U\ge-1$ con extremos en radio $2e_a$ permanece en $|x|<1/8$, incluso usando el techo debilitado de §5. Así los premios de los óptimos de la reunión, que son no negativos, y sus opciones óptimas son comunes a las dos muestras y al auxiliar. La reunión se produce en el tercio medio. Para dos óptimos con salidas a distancia $\le e_a/10$ respectivamente de $z_0^-=-e_a$ y $z_0^+=e_a$, la separación se mantiene en las últimas $2\beta$ unidades para $0<\beta<a/10$ fijo pequeño. En efecto el premio del tramo final es $\ge-C_{V_0}$ descontando el techo del resto desde la punta inicial. Por (655) la oscilación del tramo final es $\le C_{V_0}(2\beta+1/S)^\theta<e_a/4$.

Para una hija que contenga un punto $|x|<1/8$ con margen temporal $\beta$ a los bordes de la losa media, todo el recinto de la hija queda en $|x|\le1/2$ con al menos la mitad de ese margen si $q$ es suficientemente pequeño. En efecto $W R_{qS}/R\le C W q^{2\theta}$. En su intervalo de reemplazo de duración $4q$ en las unidades de la madre pedimos al fondo resultante las dos pruebas siguientes, en esas mismas unidades.
* Toda trayectoria en cualquier subintervalo que permanezca en $|x|\le2$ satisface $U\le q^{\theta/4}-k_2 q^{-\theta}D_{\rm osc}$, con $D_{\rm osc}$ su diámetro transversal.
* Hacia cada salida en $|x|\le1/2$ hay un enlace de la duración completa $4q$ en $|x|\le2$ con $U\ge-q^{\theta/4}$ y $D_{\rm osc}\le q^{\theta/2}$.

Se fija $k_2>0$ pequeño. Las pruebas son comunes a ambas muestras y medibles en el recinto de la madre. Para una hija determinista en un Poisson ordinario el fallo cuesta $\le C_p q^p$ para cualquier $p$ fijo por (655) con $V\le q^{-\theta/4}$. Se puede entonces pedir incluso el techo en radio tres y enlaces hacia toda fila en radio uno en cada subintervalo, en radio dos y con las tres tolerancias positivas divididas por diez. En efecto los errores de premio quedan en $O(q^{\theta/2})$ y el diámetro de cada enlace en $O(q^{3\theta/2})$ por los dos signos de (655). Esto último sólo estima el ensayo sin selección de hija.


## 5. Estabilidad de la losa media

Tras sustituir el recinto de esa hija y bajo las dos pruebas anteriores, en el intervalo de reemplazo todo camino, admitiendo un salto artificial de hasta cuatro filas en cualquier posición, satisface para cualquiera de sus puntas $x$
$$
              U\le C_{V_0}q^{\theta/4}(1+|x|)^\xi
                                      -k_3 q^{-\theta} D_{\rm osc}.
 \tag{728}
$$
Sin salto, se empieza en versión interior si $|x|\le1$ y exterior en otro caso. Se pasa del interior al exterior al alcanzar $|x|\ge3/2$ y del exterior al interior al retornar a $|x|\le1$. Se incluye una marca de cruce en el segmento que termina allí. Con una unidad física de salto, para $R$ grande los segmentos interiores usan la primera prueba de §4 y los exteriores evitan el recinto de la hija y usan (655) de la referencia, incluso para contactos con un borde espacial del recinto. Cada segmento adicional salvo los dos extremos paga al menos $1/3$ de oscilación en unidades de la madre. En dichos segmentos se usa como referencia una punta de cambio en un compacto. El descuento absorbe el coste positivo al reducir $q$. Los dos tramos de borde cuestan a lo sumo un múltiplo de $q^{\theta/4}$ si tocan una frontera de cambio, y en un solo tramo se usa la punta prescrita. Se obtiene la cota en todo subintervalo.

Partiendo además en el salto artificial, éste cuesta a lo sumo $C(B^{-1}+q^{-\theta}/R)=O(q^\theta)$ en premio más descuento por (654) y $qS\ge1$. Para las otras partes se usan sus extremos exteriores, absorbiendo una contribución en $D_{\rm osc}^\xi$ por una parte del descuento y otro error de orden $q^{\theta/4}$. Esto prueba (728), y con (655) en las dos partes complementarias y $q^{\theta/4}\le a^{\theta/2}$ se tiene en toda la losa media
$$
             U\le C_{V_0}a^{\theta/2}(1+|x|)^\xi
                                    -k_4 a^{-\theta}D_{\rm osc}.
 \tag{729}
$$
Se absorben las potencias de la distancia de las puntas intermedias del mismo modo. Las constantes de (729) se toman para que valga asimismo en la referencia. Se elige $a$ de entrada con
$$
          2e_a+k_4^{-1} a^\theta
             (1+C_{V_0}a^{\theta/2}(1+2e_a)^\xi)<1/8 .
$$

Para cada prefijo de la losa media de duración normalizada $\ge\beta/2$ pedimos que en las puntas de $[-1,1]$ se pueda conectar sin salir de $|x|<W$ y el premio óptimo varíe en $\le\varepsilon_0$ al cambiar una punta en radio $\rho_0$, para $0<\varepsilon_0<1/10$. La elección de $\rho_0>0$ y los ensayos para la referencia se detallan en §6. Con ellos, entre cada par de puntas en radio $2e_a$, el máximo de la losa media después del reemplazo, en el problema ordinario o permitiendo un salto opcional de hasta cuatro filas en la fecha de ensayo de la hija dentro del intervalo de reemplazo, difiere del de la referencia en $\le3\varepsilon_0$.


En efecto tomemos un óptimo ordinario de referencia, cuyo premio es no negativo. Sus dos fragmentos complementarios al intervalo de reemplazo tienen techos fijos por (655) desde las puntas externas. El fragmento a reemplazar tiene así premio $\ge-C_{V_0}$, oscilación $O_{V_0}(q^\theta)$ y premio $\le C_{V_0} q^{\theta/2}$. Se conserva su punta posterior y se usa la segunda prueba de §4. La punta anterior cambia menos que $\rho_0$ para $q$ chico. Se reajusta el prefijo por el módulo y se conserva el sufijo, perdiendo $\le\varepsilon_0+q^{\theta/4}+C_{V_0}q^{\theta/2}$. En el sentido opuesto cualquier camino que alcance $-1$ después del reemplazo, incluso con salto, queda confinado en $|x|<1/8$ por (729). Su fragmento a quitar tiene oscilación $O_{V_0}(q^\theta)$ y premio $\le C_{V_0}q^{\theta/4}$ por (728) y los techos de los complementos. Se usa el enlace de la referencia de (655) hacia su salida, de premio $\ge-C_{V_0}q^{\theta/2}$ y diámetro $O_{V_0}(q^{3\theta/2})$ por los dos signos de (655). Con el mismo ajuste del prefijo se obtiene la cota opuesta. Los caminos por debajo de $-1$ no afectan el máximo.

## 6. Conectores y referencia

La primera puerta termina en $s_-$ y tiene centro cero. La segunda comienza en $s_+$ con centros $z_0^\pm$. Cada puerta durará $\sigma$ en unidades de la madre, suficientemente pequeño. En el conector inicial desde $s=-2$ hasta la primera puerta el máximo desde $f$ hacia cualquier sitio en $|x|\le1$ vale en módulo $\le A_0$ y basta un compacto fijo de inicios. En efecto el descuento lineal de (655) domina el crecimiento de potencia $3/4$ de $f$, y el enlace de (655) hacia ese sitio con origen en un compacto da el piso. Llamamos $V_f$ a ese máximo hacia el centro redondeado. Aumentamos $A_0$ para cubrir también los máximos $M^\nu$ de la losa media de referencia entre cero y $z_0^\nu$, $\nu=-,+$, que son comunes y no negativos por la reunión y (655). Las constantes sirven uniformemente en $|s_0|<1/8$ y para todo $\sigma$ suficientemente pequeño.

La última puerta empieza en $2-b$, para $b$ en un compacto de números positivos suficientemente chicos y $\sigma<b/2$. Sus centros son $T^\pm$ de §2. En el conector final, desde toda salida de la puerta a distancia $\le r_0$ del centro $T^\nu$, con $r_0<\zeta/4$, el máximo hasta $P_e$ dista de $P_e(T^\nu)$ en $\le3\lambda$. Si se aleja más de $\zeta/2$ de su punto de partida, el descuento por unidad $k b^{-\theta}$ de (655) vence al error, al crecimiento permitido de $P_e$ y al coste de su referencia. En el resto basta la oscilación $\lambda$ y el error $O_{D_0,V_0}(b^{\theta/2})$. Desde el sitio dado se tiene el enlace de (655), de oscilación $O_{D_0,V_0}(b^{3\theta/2})$, para el piso. Las holguras absorben los redondeos al crecer $S$.


La segunda puerta tiene índice cero entre las dobles. Añadimos $m$ puertas dobles, incluida la última, interpolando fechas de inicio y posiciones para $1\le l\le m$,
$$
         t_l=(1-l/m)s_+ +(l/m)(2-b),\qquad
         z_l^\nu=(1-l/m)z_0^\nu+(l/m)T^\nu .
 \tag{730}
$$
Los centros a un mismo nivel distan al menos $d_1=\min(2e_a,d)$. Se tomará $r_0<d_1/25$. Para $m$ grande y después $\sigma$ suficientemente pequeño los conectores intermedios tienen duración comparable con $1/m$. Para unir centros de signos diferentes en niveles consecutivos hay que pagar al menos $d_1/2$ en desplazamiento, aun usando los radios permitidos. Por (655) esto da $U\le-10-2A_0$ en tal conector.

Entre centros del mismo signo, en cambio, el desplazamiento transversal en radios propios es $O_{D_0}((1/m+1/R)m^{2\Theta})+o(1)$, acotado uniformemente al tomar $m$ grande y $S$ después grande, pues $2\Theta<1$. En la ley ordinaria auxiliar, por (622), (10) y (654), el módulo del premio óptimo entre estos centros es $\le1$ salvo fallo $\le C_p m^{-p\theta}$ incluyendo inaccesibilidad. Fijamos $m$ con coste sumado en los dos signos, niveles y muestras $\le p_c/100$. Llamamos $U_l^\nu$ al premio óptimo entre los centros consecutivos de signo $\nu$ al llegar al nivel $l$, que puede diferir entre las dos muestras.

Con $m$ fijo, las fechas de puertas a $\sigma=0$ son funciones afines no constantes de $(s_0,b)$. Elegimos tres pares en los márgenes anteriores evitando que se igualen fechas de opciones diferentes, para lo que basta evitar un número finito de rectas al elegir cada nuevo par. Así se conserva una separación temporal mínima $\sigma_0>0$ entre las losas de opciones diferentes al reducir $\sigma$ al final.

Fijamos ahora $0<\varepsilon_0<\lambda/(100(m+3))$. Para la primera opción que satisfaga (726) en los dos exteriores, escogida antes de las referencias, se generan las dos referencias ordinarias con la parte de la losa media compartida en ambos recintos y con relojes independientes fuera de la media dentro de los recintos. Cada una se completa además con relojes auxiliares nuevos en todo el exterior, con la misma completación en la media. Los campos efectivos conservan sus exteriores originales.


Para los auxiliares pedimos los pisos, acceso y módulos de §5, y que variar hasta distancia $r_0$ las puntas de los conectores salvo el final cambie el premio entre centros en $\le\varepsilon_0$ en total para cada conector. Para el inicial se pide variación de la salida, uniformemente en el compacto de inicios ya fijado. Para los intermedios se usan las conexiones de igual signo. Para la media pedimos asimismo el módulo al variar ambas puntas de cada $M^\nu$ en esos radios. Se eligen $r_0,\rho_0$ suficientemente pequeños con (657) a coste de fallo $\le p_c/10$, incluyendo los pisos fijos en todos los compactos. La uniformidad al reducir $\sigma$ vale porque las duraciones pertinentes tienen mínimo positivo para $m,\beta$ fijos.

Las conexiones auxiliares necesarias entre los pares de esos compactos se realizan en $|x|<W$ para $W$ suficientemente grande por esos pisos y (655) en el auxiliar, aumentando el coste de fallo en $\le p_c/100$ si se requiere un control adicional en el auxiliar fuera de la losa media. Las rutas son entonces realizables en la referencia efectiva. En ella ningún candidato que salga de la región compartida puede llegar a los pisos citados por el descuento lineal de (655) para $W$ grande. En consecuencia los valores y módulos necesarios se conservan en la referencia efectiva. En el conector inicial se maximiza sobre la misma lista compacta de entradas, sin pedir módulo de $f$.

Se obtiene probabilidad condicional de los éxitos de referencia al menos $p_c/2$ por la reunión y la unión con todos los fallos mencionados. En particular se usaron las probabilidades del inciso 3 de §2 en una muestra de referencia de marginal ordinaria, sin condicionar ese inciso en la reunión. Los ensayos necesarios son en los conectores y la losa media, de modo que permanecen vigentes al sustituir luego las puertas. Se fija $W$ antes de elegir la altura global de los premios, admitiendo aumentarlo de antemano para las otras aplicaciones de la misma jerarquía.

## 7. Compensar los premios de continuación

En cada muestra ponemos
$$
        Z^+=0,\qquad
        Z^-=\tfrac12\big[P(T^+)+Q(T^+)-P(T^-)-Q(T^-)\big].
$$
Se tiene $|Z^-|\le2D_0$. En $Z^\nu+P_e(T^\nu)$ gana $-$ para el primer grupo y $+$ para el segundo, en ambos casos con margen $\ge d/2$ por (725). Para $H$ grande por fijar, pedimos en las dos primeras puertas el mismo valor $H$ en todos sus centros. En las otras puertas, al nivel $l=1,\ldots,m$ pedimos en el centro $\nu$
$$
            H-U_l^\nu-\mathbf1_{\{l=1\}}M^\nu
                                  +\mathbf1_{\{l=m\}}Z^\nu ,
 \tag{731}
$$
con redondeo a una malla fija con error $\le\varepsilon_0$. Los pedidos distan de $H$ en $\le C_0=A_0+2D_0+3$, y elegimos $H\ge H_0+C_0$. Se usa 099 con $H_{\max}=H+C_0$, tolerancia $\varepsilon_0$, descuento $L_1=1$ y radio $r_0$. Las dos primeras pruebas locales son las mismas entre las dos muestras. La lista de (726) incluye las opciones deterministas de fechas y las combinaciones posibles de posiciones de la malla y alturas redondeadas, en cantidad acotada antes de fijar $\pi,\sigma$. El piso de probabilidad de una solicitud no se usa para fijar su magnitud.


Consideremos cada realización con los éxitos de referencia y de las puertas. Las cuentas siguientes se hacen en el ambiente así formado y también después de cualquier sustitución de hija permitida por §4. En la primera aplicación elegiremos la hija al conocer la separación. En la segunda las mayoraciones admiten un salto artificial en la fecha de ensayo y las minoraciones usan sólo caminos ordinarios.

Para cada $\nu,e$ se obtiene concatenando un activo alto en cada puerta y las conexiones óptimas correspondientes un valor ordinario al menos $A_{\nu,e}-E_0$, donde
$$
 \begin{aligned}
          A_{\nu,e}&=V_f+(m+2)H+Z^\nu+P_e(T^\nu),\\
          E_0&=3\lambda+(3m+8)\varepsilon_0 .
 \end{aligned}
 \tag{732}
$$
En efecto los errores son $\varepsilon_0$ en la conexión inicial, $4\varepsilon_0$ en la media incluyendo su posible cambio por §5, $m\varepsilon_0$ en las intermedias, $(m+2)\varepsilon_0$ en las puertas, $m\varepsilon_0$ en redondeos y $3\lambda$ en la salida. Se cancelan los $M^\nu,U_l^\nu$.

Para cualquier ruta sea $Z_*$ el máximo de $|x|$ en la caja y $b_*$ la cantidad de puertas en que está activa. Si evita el recinto, el valor total es $\le D_0$ por el inciso 2 de §2, aun si hay salto artificial. Si lo toca, el valor total se acota por
$$
 \begin{aligned}
       b_*(H+C_0+1)&+2D_0(1+Z_*)^{3/4}+C'(1+Z_*)^\xi\\
                        &- k'[Z_*-W-2(m+2)]^+ .
 \end{aligned}
 \tag{733}
$$
En efecto la suma de los diámetros paga al menos $Z_*-W$ y cada puerta activa consume a lo sumo $2r_0\le2$ sin descuento. Todos los demás segmentos conservan su descuento por (720), (655) o (729). En esta cota $k',C'$ se fijan independientemente de $H,\pi,\sigma$ al mantener $\sigma$ suficientemente pequeña. El supremo de los tres últimos términos es finito. Podemos fijar $H$ tal que aun el menor de los pisos de (732) supere en más de uno a los dos techos para $b_*\le m+1$.

En una ruta activa en todas las puertas, sean $\nu_0,\ldots,\nu_m$ sus signos en los niveles dobles, $J$ la cantidad de cambios de signo y $\Lambda\ge0$ la suma en todas las puertas del premio solicitado más $\varepsilon_0$ menos su premio efectivo. El cálculo del piso, hecho ahora por arriba, da el techo
$$
 \begin{aligned}
     A_{\nu_m,e}+E_0-\Lambda-9J
           +M^{\nu_0}-M^{\nu_1}-2A_0\mathbf1_{\{\nu_0\ne\nu_1\}} .
 \end{aligned}
 \tag{734}
$$
En cada cambio hacia el signo $\nu_l$ el conector aporta $\le-10-2A_0$ frente al $U_l^{\nu_l}\ge-1$ sustraído en (731). Se conserva el descuento $2A_0$ sólo en el paso $l=1$ si hay cambio allí. Los tres últimos términos de (734) suman a lo sumo cero.


Por comparación con ambos pisos, para $\delta_0=\min(1,d)/10$, toda ruta con valor superior al máximo ordinario menos $\delta_0$ satisface $J=0$, usa el signo de su grupo y cumple $\Lambda\le 2E_0+\delta_0<1$. Se usa $2E_0+\delta_0<d/2$. Por tanto en cada puerta gana al menos lo pedido menos uno. En la losa media su premio es $\ge-1$, pues haciendo el mismo cálculo con la contribución media real en vez de su techo se obtiene el piso $M^{\nu_0}-2E_0-\delta_0$, con $M^{\nu_0}\ge0$. Por (729) y los radios de las primeras puertas queda en la media en $|x|<1/8$.

## 8. Muestreo y coincidencias

Una vez fijados $W,H$ y la lista finita, tomamos $\pi$ suficientemente pequeña con $2(m+2)\sqrt\pi<1/2$ y luego $\sigma$ suficientemente pequeña para todos los pasos. Las restricciones de los conectores y los márgenes precedentes se conservan. Se elige antes de sortear las referencias la primera opción de fechas que cumpla (726) en ambas muestras, existente por haber al menos dos de tres en cada una. Dadas las referencias se resortean los relojes interiores de todas las puertas con la ley ordinaria, incluso si se falla en la preparación. En las dos primeras puertas se usan los mismos relojes entre muestras, en las otras se usan relojes independientes. Hay independencia entre puertas. Los pedidos calculados con las referencias son ensayos que deben verificarse en las nuevas realizaciones.

Los $2m+2$ sucesos $E$ independientes tienen probabilidad conjunta $\ge p_\sigma^{2m+2}$ por (719). Dados esos éxitos el coste de fallo en cada $G_0$ en cada muestra es $\le\sqrt\pi$ por (726), pues las otras losas no intervienen y en una puerta compartida sólo se ha condicionado en un mismo $E$. La probabilidad de éxito del acoplamiento es por tanto al menos
$$
           p_*=(p_c/2)\,p_\sigma^{2m+2}
                          (1-2(m+2)\sqrt\pi)>0 .
 \tag{735}
$$
Las marginales son las ordinarias en los respectivos recintos dados sus exteriores, porque el cambio por relojes frescos se realiza para todos los resultados de las referencias y las regiones de reemplazo para este muestreo se fijan antes de verlas.


Antes de reemplazar cualquier hija, los dos ganadores inferiores ordinarios de cada muestra son óptimos en la losa media entre las puntas elegidas, que están en radio $2e_a$. Se encuentran en el tercio medio de ella y siguen separados en sus últimas $2\beta$ unidades por los signos distintos de las salidas y §4. Comparten todo el pasado hasta un encuentro por consistencia. La separación es una marca de esa losa, con la fila inferior en $|x|<1/8$ y margen temporal $\ge\beta$. Esto está en el interior de la celda por su ancho y la elección de $s_0,a$.

Para el mismo grupo en las dos muestras los ganadores inferiores tienen marcas comunes en la primera puerta y en la segunda por los niveles obtenidos y 099 §1. Entre los cortes posteriores a esas marcas los tramos son intercambiables, pues permanecen en los radios compartidos y en el centro de la losa media. Sus premios son iguales por optimalidad. Cada tramo es el inferior entre sus puntas dentro de su propia muestra. El tramo de la otra resulta igualmente óptimo allí y por tanto el inferior está por debajo de él. Usando ambas orientaciones los dos tramos coinciden. En particular se identifica la misma separación entre los dos grupos en las dos muestras.

Tenemos así una hija común para cada razón permitida. Tras reemplazarla, un registro superior al piso de (727) se realiza mediante un camino en el rango de la comparación anterior porque $10L/B<\delta_0$ uniformemente para $n$ grande por (654). Cada camino de ese tipo y cada óptimo ordinario del grupo correspondiente en la otra muestra tienen una marca común en cada una de las dos puertas que rodean la losa media. La región entre marcas es compartida. Aplicamos el criterio de §3. Esto concluye la prueba sin exigir que una entrada o una lista completa se conserve, ni que toda una familia tenga la misma marca de paso.
