# Revisión adversarial de los contactos y la activación

Corte del artículo del 15 de diciembre de 2026 a las 13:35. Revisé la fuente congelada, con foco en §§10–13, sus premisas en §§1–9 y la aplicación a dos grupos en §§16 y 32–33. Usé únicamente la construcción del artículo y verificaciones finitas independientes. El dictamen se limita a esa cadena.

## Dictamen

**No encontré una implicación sustantiva sin justificar en la cadena examinada.** En particular, la ley de la caja reemplazada admite el conteo con el peso original, el paso al déficit desplazado cierra con una pérdida exponencial y las dos familias pueden tener tamaños y separación arbitrarios. Para esto último hacen falta las hipótesis escritas de finitud, orden total de un grupo respecto del otro y un residuo común de las recompensas dentro de cada grupo. El control es uniforme en datos determinísticos admisibles y en los precios de un compacto interior fijo. La cota de contactos es integrada en tiempo y sumada en sitios. La estimación espacial vale en cada tiempo determinístico, uniformemente en la edad.

Hay dos atajos falsos que conviene evitar al reutilizar el argumento. Hallé ejemplos finitos para ambos. Un aumento positivo de un máximo de clase puede medir media unidad, aun con recompensas enteras salvo constantes. Y el déficit desplazado puede ser cero aunque el ordinario sea arbitrariamente grande. El argumento impreso fuerza un incremento mayor que $h$ y paga la ausencia del reloj de transmisión. Incluyo los ejemplos y los controles reproducibles al final.

Las comprobaciones más sensibles se localizan en estas líneas de la fuente congelada.

| Paso | Fuente y líneas |
|---|---|
| Coste, redondeo y tiempos libres | `10_crossing.tex` 78–137, 139–229 |
| Niveles y clases | `11_contacts.tex` 100–134 |
| Detección, retirada de un intervalo y primera absorción | `11_contacts.tex` 136–280 |
| Bloques de velocidad interior y dos pruebas | `12_activation.tex` 77–184 |
| Excursiones y subida obligada | `12_activation.tex` 186–272 |
| Selección, cuenta integrada, absorción ordinaria y transmisión | `12_activation.tex` 274–366 |
| Peso convexo y ganancia uniforme | `13_spatial.tex` 20–168 |

## 1. Dependencias y orden lógico

El sentido de movimiento es el de la lista. En la regla original una marca señala el **destino** del salto. En la adjunta señala el **origen**. Usé $H=-\infty$ cuando falla el acceso, la pendiente $\eta_i=h_{i-1}-h_i$, el dato $h_i(0)=-ri$ y la recompensa corregida $A+r(y-x)$. El piso $H^+$ aparece en los déficits de §§3–4 y 9. En la activación y el empalme hacen falta listas accesibles.

Los dos insumos cuantitativos que podrían introducir una dependencia circular son distintos. El módulo de convexidad de §8 usa sólo la estimación espacial con pérdida logarítmica de §6. El déficit respecto de la tangente de §9 usa la cota inferior con pérdida de §7. En particular, el cálculo de §7 que lleva a §9 puede tomar $\rho=1$, $l=\lceil C\log(2+T)\rceil$ por una unión de coste $CT^2e^{-cl}$, sin usar el contacto de §11. Sólo al final de §13 se repite este último cálculo con $\rho,l$ fijos.

### Entradas de §§1–4

* Al fijar una columna en uno de los extremos, contar palabras de longitud $j$ da a lo sumo $(3\mathrm e\,t/j)^j$. Para una palabra con repeticiones se usa el momento factorial y el simplex de tiempos. Esto permite agotar cajas, y el único producto de leyes entre fragmentos que vuelven a la misma columna se toma en intervalos determinísticos disjuntos.
* En la cota afín, el salto esperado en la exploración retrógrada está en $[0,m'(s)]$ en unidades normalizadas por $(1+|r|)^{-1}$. La cota por la cuerda del exponencial vale también para parámetro negativo. El cambio de tiempo tiene derivada acotada y difiere del tiempo real en $O(|\theta|t)$. Para el centrado superior basta $m_r(t)\le tv(r)$. Para los dos signos, la suma submultiplicativa de exponenciales de §1 da sesgo $O(\sqrt{t\log(\mathrm e+t)})$ en un compacto. En el conector, los dos desplazamientos activos $q_1,q_2$ encierran $q_*$ incluso en un extremo del conjunto alcanzable. Si $q$ es el más próximo, $A/B\le1$ mantiene $q_*+(A/B)(q_*-q)$ dentro de ese intervalo. Esto permite interpolar la cota de forma, sin interpolar accesibilidad discreta. Uso la cota de dos puntos sólo con tolerancias entre cero y la duración.
* La versión de ocurrencia disjunta en §2 vale para testigos crecientes que se bastan solos. En la inducción binaria el coeficiente de la sección común es $1-2p\ge0$. En volumen $V$ la doble selección de una nube de intensidad $l$ comparte una nube de intensidad $1/l$. Sustituirla por copias independientes cuesta a lo sumo $3V/l$. La convergencia de segundo momento permite multiplicar probabilidades en el límite y luego agotar cajas. La condición de *no* compartir marcas se impone a los testigos antes de aplicar la desigualdad.
* Para el uso de las franjas de §§2 y 4 comprobé las elecciones de escalas que afectan a §9. En §2 se escoge $s$ minimizando $N(s)/s^4$ tras obtener $s/\rho^3<N(s)\le s^3$. Para $s'=\delta s$ queda $N(s')\ge\delta^4 N(s)$ y $s'/\rho^2=o(\delta^4N(s))$ a $\delta$ fijo. Las dos extensiones por tiempos de parada se estiman en dos eventos sucesivos bajo la ley original. Los fragmentos por exceso se toman sobre intervalos disjuntos de uso. Con $M$ etapas y $\lfloor M/10\rfloor$ testigos el factor exponencial es $[30(4q)^{1/10}]^M$ salvo constantes. De allí resulta el módulo logarítmico de $R=-g'$. La ley minimizante de §3 da $j=v(p)$ a pendiente alcanzada. El control de la martingala para una oferta finita usa $\alpha_s E(B_n-B_0)^+\le js$ eligiendo el sitio antes de observar el tramo. La cota condicional para reiniciar vale para todo vector actual, sin pagar el número de sitios.
* En §4 el producto para la competencia se usa para franjas disjuntas y, en los registros de trayectoria, para tramos temporales determinísticos. El registro que conserva su centro hasta error $w$ tiene a lo sumo $2\rho N$ cambios y variación registrada $\le3\rho N$ en unidades de $w$. Para cada tramo de reserva se pueden fijar $m-1$ franjas que el tramo no toca, pues $(2C_0+1)at/K<2w$. La contradicción requiere primero $\gamma(m-1)>1$ y después $\delta$ pequeña. La aplicación al frente usa $w=K_1\sqrt{t\log t}$ y el aumento de intensidad fuerza $Q\gtrsim(t/\log t)^{1/4}$, incompatible con el control por cualquier potencia positiva. Esto permite escoger ampliaciones interiores compactas de precios y direcciones antes de elegir las demás constantes.

### De los gradientes a las dos pérdidas logarítmicas

En §5, para comparar edades $s\le S$ y precios $p>q$, el exceso de desplazamientos satisface
$$
 (p-q)(k_p-k_q)/2\ge s A/2,\qquad
 A=v(p)+v(q)-2v((p+q)/2)
$$
fuera de un evento de coste $C(1+S)^C e^{-d s^2 A^2/S}$. El margen $sA\ge C$ hace que $k_p-k_q>1$ en un compacto. El camino más antiguo llega al extremo izquierdo y el otro al derecho. Así se cruzan en el último tramo y dan el sentido de comparación requerido. En el primer uso, el módulo logarítmico de §2 da $A\ge B^{-(3/2)^j/16}$ con $B$ fijo enorme. Para $s=nB^{(3/2)^j}$ y $S\le nB^{(3/2)^{j+1}}$ resulta $s^2 A^2/S\ge nB^{3(3/2)^j/8}$. Esto basta para la primera envolvente.

La probabilidad $Cs^{-1/3}$ de ancestros extremos distintos usa una energía media en el medio tramo y un **corte determinístico** de energía $\le C/s$. La inserción en $k$ mueve la diferencia entera hacia $L_k$ y el signo del cambio de indicador de nivel se conoce por el futuro. Dados acceso y orden, la pareja de ancestros distintos a distancia $\le M$ fuerza el cruce de un nivel dentro de $M$ sitios del borde. El número esperado de pares marcados es $O(M)$ por las cotas de semilla en los extremos. La separación media de los ancestros vale uno por traslación y orden. Queda $Ce^{-ds}+1/M+C\sqrt{M/s}$, con $M=\lceil s^{1/3}\rceil$. El redondeo con fase común conmuta con el máximo por integralidad de las recompensas. Si ambos extremos redondeados coinciden entre destinos, Monge hace constante la diferencia de los núcleos en todo el intervalo intermedio, lo que recupera los optimizadores reales.

En §6 el criterio de empate asigna el empate a la derecha. Al enviar una oferta máxima a una fila de su misma clase o a una fila vacía, se cancela la actualización directa de la columna correspondiente, desplazada una unidad en la clase derecha. Si falta una clase, la suma es cero. Si hay un hueco a la derecha de la última fila izquierda, $f=-\infty$ y también da cero. En la interfaz adyacente, $e>f$ mueve $j$ a la izquierda al aplicar el adjunto en $k$, y $e\le f$ mueve $k$ a la derecha al aplicarlo en $j$. La primera contribución positiva requiere que la altura extrema con su oferta supere la altura intermedia con la oferta mayor. La segunda exige que la altura intermedia con la oferta menor gane a ambos extremos. Son incompatibles y dan la cota por $4(V_k-1)$. Para la carga a un salto del máximo de clase se traduce el pasado completo una columna en el caso $e>f$ a cada corte fijo. Se conservan por separado los dos indicadores de orientación. El corte varía después de aplicar la identidad de inserción. Con $V>B_0$ el coste es
$$
 Ce^y T(1+T)(1+B_0)^2 e^{-cB_0}.
$$
En $V\le B_0$ el intervalo de niveles y el tramo de variación del máximo de clase cuestan $O(B_0)$ cada uno. Con $B_0=K(\log(2+T)+y)$ y $\theta=\alpha\sqrt{y/N}/B_0$ queda un factor $e^{C\alpha^2 y}$, absorbido por la prueba de colas a $y/\theta$. Para $y>N$ basta la envolvente.

En §7 la asignación del reloj libre se decide con la información anterior a la marca. A cada columna de salida le corresponde en todo instante una fuente de intensidad uno y las fuentes no se repiten. La función generadora compensada en toda familia finita da la ley de Poisson conjunta. Si $z$ está fuera de la clase residual, la familia ganadora pasa por sitios de su clase a ambos lados de cada marca. En la primera reunión, $g_0=\Delta-z\in(1/8,1/4)$ y el prefijo de la familia perdedora antes de la reunión tiene $P_i-Q_i\le\Delta-1<z$, por integralidad. Para donante $k+1$ o $k$, el sitio de espera $d$ es respectivamente $k$ o $k+1$. En ambos casos el prefijo transferido de la perdedora llega al nuevo hueco $d$ con valor $a-g_0$. Tras $m_0=2+\lceil\sup |q|\rceil$ marcas libres, de las cuales la última salta, se gana al menos $m_0-1-g_0-q-\lambda\ge1/2$. Para $q\le0$ bastan dos marcas.

La reunión no es un tiempo de parada. Con la marca ya impuesta por Mecke en posición y tiempo fijos, la compresión desplaza toda sucesora de una marca movida en la misma columna o una vecina. Las demás inversiones son de operadores que conmutan, incluso a distancia dos. La familia movida se recupera de las cadenas en la imagen, con coste de densidad $(1+1/l)^l\le\mathrm e$. Con $N_\rho^+\le l$ basta la caja de radio $l+2$. La igualdad de los operadores de continuación conserva los conjuntos de posiciones óptimas hasta la reunión y permite descontar una sola marca al invertir Mecke. En la cota preliminar el evento de ancestro común se usa para verificar la masa previa a la compresión. No hace falta preservarlo a tiempo $T/2$ tras comprimir. Con $M_j=E|X_j|$, telescopar en $j$ da $c(n-1)\tau^2\le 2(4M_n+1)M_n$. La prueba por una o dos marcas en cero con silencio en las vecinas da $M_n\ge e^{-3}/2$, incluso para $n=1$. Se obtiene $M_n\gtrsim\tau\sqrt n$ hasta $c_0T^{1/3}$ y se extiende por monotonía.

### Entradas de §§8–9

En §8, en ausencia de origen común, las listas ganadoras dan testigos disjuntos de los sucesos superiores en dos destinos. Para la cola inferior se aplican los sucesos crecientes $W_0\ge M-t$, $W_n\ge M$ y se resta su intersección de la probabilidad del segundo. Con $b\ge\max(1,A_s^2,\|Z\|_p)$, $n=\lceil4u^{3/2} b\rceil$, $t=8uA_s\sqrt b$, los dos costes son $O(u^{-2p})$ y $O(u^{-3p/2})$. La interpolación en el sesgo da $A d_s^{5/8}\sqrt{b_0}$, sumable en escalas $2^ks$ con pesos $2^{-k-1}$. El supremo $\sup_j 2^{-j}U_j$ es finito primero a parámetros fijos por el cono. La penalización del corte y del origen usa $3h/16$ por distancia tras sumar las dos pérdidas auxiliares, absorbible porque la desviación del segundo tramo se cuenta a lo sumo dos veces frente al descuento $h/2$.

Con el insumo de §6 y $p=2$, si la diferencia segunda de $v$ no superara $h^3/(J\log^4(2/h))$, para $T=Jh^{-4}\log^6(2/h)$ se tendría $B\le C\log^2(2/h)/h$, con $C$ independiente de $J$ al fijar éste primero. La covarianza por inserción en el tubo de radio $CB/h$ es al menos $T/2$. Cauchy–Schwarz da $T\le CB^3/h$, contradicción para $J$ grande. En particular la diferencia segunda es $\ge c h^4$ a escalas pequeñas. Sólo esta consecuencia entra en §11.

En §9 la negación del módulo permite $M=e^{\sqrt L}$, $b=e^{-l}$ con $L/2\le l\le L$, $a\ge M^{-o(1)}$ y $|I_q(bM^4)|=(1+o(1))2a$. Basta que la proyección exterior del soporte de $q\pm bM^3$ rebase el extremo correspondiente a lo sumo en $o(a)$. La estimación inferior con pérdida de §7 a edad de orden $S^5$ y distancia $aS+O(1)$ da $F(S)\gtrsim\sqrt{aS}/L$ para $S=b^{-2}M^{-2}$. La selección de $t,n$ por déficit esperado excluye $t\le b^{-2}M^{-4}$ por el cociente $O(L^{3/2}M^{-1/2}/\sqrt a)=o(1)$. Así $bt/Q\lesssim L/(M\sqrt a)$ y $\sqrt{tL}/(bM^3at)\lesssim\sqrt L/(Ma)$. Ambas tienden a cero. Los dos controles de trayectoria y reserva de §4 se satisfacen a $K$ fijo, con fallo de reserva $O(t^{-4})$ y coste de déficit excepcional $O(t^{-3})$. Se obtiene
$$
 g(c)-R(c)x-g(c+x)\ge e^{-C\log^2(2/|x|)}.
$$
Este es el insumo sobre la forma en §10.

## 2. Reconstrucción del coste de una travesía (§10)

Fijo el compacto de velocidades y una ampliación interior. Todas las constantes de este apartado dependen a lo sumo de ellos, excepto los umbrales que explicito. Uso $p=R(c)$, $v(p)=g(c)+pc$ y $cL\in\mathbb Z$. Los órdenes son
$$
 L=h^{1.10},\quad N=\lceil h^{.55}\rceil,\quad m=L/N\asymp h^{.55},\quad
 J_0=h^{.75},\quad B_h=h(\log h)^{-102}.
$$
El coste de un tipo concreto es el logaritmo negativo de que **exista** una lista con ese número de marcas, desplazamiento y recompensa. El programa lineal no requiere disjunción de tipos. La probabilidad de una unión se estima separadamente al elegir el registro.

### Las dos mezclas

1. Para cada redondeo $d$ de $cm$ hay una lista a $d$ con recompensa al menos $mg(d/m)-Cm^{3/5}$ y longitud $\le Cm$ salvo probabilidad $o(1)$ uniforme. Se selecciona un tipo entre una cantidad polinómica con coste $O(\log h)$. Al mezclar los dos redondeos para centrar el desplazamiento, el coste total es $O(N\log h)=o(B_h)$ y la pérdida en $Y$ es $O(Nm^{3/5})=O(h^{.88})$. A velocidades $c\pm\epsilon$ con $\epsilon$ fijo pequeño se consigue $X=\pm\epsilon L$ y $Y\ge-CL$.
2. Pongo $s=h^{1/40}$, $\delta=(\log h)^{-250}$, $\alpha=(\log h)^{110}/s$, $b_h=(\log h)^{-102}$. La subdivisión de §10 tiene intervalos de longitud $t\asymp s\delta$. Para $c\pm\delta$, la pérdida respecto de la tangente supera $s^{-1/10}$ porque $\log^2(2/\delta)=o(\log h)$. Si $d'/t\ge c+\delta$, comparar con $p_+=R(c+\delta)$ da
$$
 a'+pd'\le t[v(p_+)-(p_+-p)(c+\delta)]+t^{3/5}
            \le t[v(p)-s^{-1/10}]+t^{3/5}.
$$
El otro signo usa $p_-\le p$. El caso central usa $p$. El coste por intervalo y sitio de los tres controles afines y la longitud máxima es $\le C e^{-d t^{1/5}}$, suficiente para la unión polinómica pues $t^{1/5}\asymp h^{.005}(\log h)^{-50}$. La proporción de intervalos rápidos en cualquier lista de la calidad de 1 es, a lo sumo,
$$
 C s^{1/10}(t^{-2/5}+m^{-2/5})=o(\delta).
$$
Por ello los bloques sin intervalos rápidos cubren al menos $m/2$ de duración. Dentro de esos bloques se suman los errores de pendiente en los cortes y se acota la oscilación interna por $C't$, dando radio $Cs\delta$.

Hay a lo sumo $\exp(C(m/s)\log h)$ registros de posiciones iniciales de bloques. Por la unión, alguna región fija de volumen $V_0\le Cms\delta$ contiene al menos $m/2$ de una lista válida con probabilidad $\ge \exp(-C(m/s)\log h)$. Elegida la lista en el campo original, los tiempos ocupados en cada columna forman intervalos disjuntos salvo extremos. Las marcas adicionales sobre la gráfica tienen media al menos $\alpha m/2$ y se pueden usar como permanencias. Con probabilidad condicional $\ge1/2$ se suman $\alpha m/4$ unidades. Como $\alpha m\gg m^{3/5}$, el nuevo evento de recompensa $\ge mg(c)+\alpha m/8$ cuesta bajo la ley original a lo sumo
$$
 C+C(m/s)\log h+C m s\delta\alpha^2.
$$
Aquí se usa el segundo momento $e^{V_0\alpha^2}$ de la densidad. Dividiendo los dos últimos términos por $b_h\alpha m$ se obtiene $O((\log h)^{-7})$ y $O((\log h)^{-38})$. La cola de longitud $>J_0$ vale $\le e^{-dJ_0\log h}$, despreciable frente a esta probabilidad. Seleccionar un tipo y mezclar redondeos da $X=0,\ Y\ge d_0\alpha L,\ D=o(b_h\alpha L)$. Este último $D$ puede superar $B_h$.

### Estabilidad y redondeo

La ocurrencia del tipo exige exceso afín al sitio $d$. De la cola superior, pasando a niveles crecientes si hay igualdad, se obtiene
$$
 a+pd-mv(p)\le C\big(\sqrt{m(1+r)}+1+r\big),\qquad
 Y\le C\big(\sqrt{L(N+D)}+N+D\big).
$$
Para $D\le B_h$ esto es $o(\alpha L)$, pues $\alpha L=h^{1.075}\log^{110} h$. Al mezclar en proporción $Ah/(\alpha L)$ la segunda construcción con la primera se gana al menos $d_0Ah-o(h)$ por coste $o(B_h)$ para todo $A$ fijo. Concluyo $S_*/h\to\infty$ y $S_*=o(\alpha L)=o(L)$.

Si $|X|\le C_0h$, $Y\ge S_*-C_0h$ y $D\le.95B_h$, el desplazamiento se corrige usando la alternativa de signo contrario con peso $|X|/(\epsilon L+|X|)$. Su pérdida es a lo sumo $C(C_0,\epsilon)h$ porque ambos valores de $Y$ están acotados en las direcciones necesarias por $O(L)$. Su coste adicional es $o(B_h)$. La mezcla de ganancia anterior, con $A$ fijo suficientemente grande tras elegir $C_0,\epsilon$, sigue dentro del presupuesto y supera $S_*$. Esta contradicción vale para cada $C_0$ fijo.

Un máximo requiere a lo sumo cuatro tipos, preservando los promedios de $(1,d,a,r)$. Con $R_0=m\lceil h^{.9}/m\rceil$ se reservan exactamente $R_0/m$ casillas. Tras el paso $l$ del algoritmo de partes enteras,
$$
 0\le l-\sum_i\lfloor lw_i\rfloor<4,\qquad
 \left|\sum_i d_i\lfloor lw_i\rfloor-lcm\right|\le 4J_0 .
$$
Entre cortes entran a lo sumo cuatro bloques de longitud de lista $\le J_0$ cada uno. La desviación respecto de la recta al tiempo físico real es $O(J_0+m)$ también al completar con esperas. Las posiciones al inicio de cada bloque están prescritas. La probabilidad es el producto de probabilidades por independencia de tiempos, y su coste es $\sum_i\lfloor N'w_i\rfloor r_i\le B_h$. La recompensa alcanzada es $\ge Lg(c)+S_*-O(R_0)$ porque $\bar a=mg(c)+S_*/N=O(m)$. Queda desplazamiento $cR_0+O(J_0+m)$, de velocidad aún interior, de cualquier signo incluido $c=0$. El conector monótono fresco tiene éxito con probabilidad $1-o(1)$ y desviación $O(R_0)=o(h)$. Con $S=S_*-h$ queda la primera cota $e^{-1.1B_h}$.

### Tiempos libres y dos testigos

Para cada lista se extiende por espera hasta los múltiplos exteriores de $m$ en $[0,L]$. No se añade ninguna marca al testigo. Si quedan $n$ bloques de duración total $nm$, desplazamiento $D'$ y recompensa $A'$, entonces
$$
 |D'-cnm|\le4h+2m,\quad
 A'+pD'-nmv(p)\ge S_*-(1+C_*)h-2m g(c)-|p|(4h+2m).
$$
La duración cero es imposible para $h$ grande. Si el evento para extremos fijos y esos umbrales tuviera probabilidad al menos $e^{-.90 B_h}$, se podría imponer longitud total $\le CL$ perdiendo a lo sumo la mitad. Hay $\le(1+C'L)^{3N}$ registros. Un registro fijo determina recursivamente cada sitio inicial, por lo que tiene probabilidad producto en los tramos determinísticos. Como $N\log L=o(B_h)$ algún registro cuesta $\le.92B_h$. Para $j>J_0$ se tiene $r\ge j\log(j/(4\mathrm e m))\ge d j\log h$. Reemplazar todos esos bloques por esperas altera tanto desplazamiento como recompensa en $O(B_h/\log h)=o(h)$. Completar las $N-n$ casillas con la mezcla barata, ahora en el programa y sin realizarla, pierde $O(h^{.88})$. Esto contradice la estabilidad anterior con cierto $C_0$ dependiente de $C_*$.

El argumento admite $n=1$ y $n=N$, y cualquier número de excursiones intermedias. La existencia sin truncar ni confinar es creciente porque la lista puede ignorar todas las demás marcas. La desigualdad de testigos disjuntos cuesta $e^{-1.80 B_h}$ por pareja de extremos. Las opciones de sitios y tiempos después de la espera son polinómicas. Se obtiene $e^{-1.7 B_h}$. El umbral $S$ se elige antes de $C_*$. Sólo el requisito de cuán grande debe ser $h$ en la segunda cota depende de $C_*$.

## 3. Muestreo, familias y primera absorción (§11)

Fijo $K$, $q\in K$, un dato real $f$ con $|f_{k-1}-f_k-q|\le\delta_0<\gamma/8$, un inicio mínimo $a_0>-\infty$, grupos y pagos admisibles, $\rho$ y $\Omega$. La comparación de pesos hace a $\log\Omega$ Hölder de orden $1/2$. Escribo
$$
 W_i=\mathbf1_{J_i}\Omega(Q_j-P_i+\rho),\qquad
 X=G-F+\rho,\qquad \mathfrak M=\sup_{a_0\le a\le0}E\Omega(X).
$$
El peso $W_i$ sólo usa el futuro estricto de $u$. La medida es $\mathfrak M^{-1}\int_a^0 E\sum_i W_i(\cdot)\,du$. La normalización común a todos los inicios es esencial. Para este conjunto fijo de datos, $\mathcal A,\mathcal H$ de §11 son finitas antes de absorber. Basta el tamaño medio total de los conos de los destinos, $\|\Omega\|_\infty<\infty$ y la cola exponencial a sitio determinístico, independiente del futuro. La cota final pierde toda dependencia de esos tamaños, de $a_0$ y de $\|\Omega\|_\infty$.

### Niveles, empates y filas ausentes

Ahora el empate va a $F$. A nivel $l$ la clase de $F$ usa $P_k\ge Q_k-l$. Una inversión de clases daría dos conexiones a destinos en orden inverso. Monge permite el canje preservando los pagos de los mismos destinos, contradiciendo la desigualdad estricta de la clase de $G$. Esto vale para familias con huecos, en cualquiera de las dos orientaciones. Sólo una pareja adyacente puede realizar el borde a nivel fijo. Para un camino que optimiza su oferta de grupo, toda continuación sigue optimizando esa oferta. Una comparación adversa de clases posterior se propagaría hacia atrás sumando el mismo prefijo. Así los máximos restringidos a las clases son no decrecientes incluso al atravesar una marca. Esta justificación vale para todas las opciones óptimas.

Sea $L_0=Q_j-P_i$ y $H_0=h_i-h_j$. En el contacto ordinario con $D_i\le z$,
$$
 0\le F-P_i-h_i\le z,\qquad -H_0\le G-Q_j-h_i\le z .
$$
Se puede proyectar $L_0$ al intervalo de niveles admisibles $[Q_i-P_i,Q_j-P_j-1]$ intersectado con el residuo común. Se omiten los límites infinitos. El coste es $\le1+z+|H_0|$ porque $Q_i-Q_j\le z$ y $P_j-P_i\le z+H_0$. Resulta
$$
 |l-(G-F)|+|L_0-(G-F)|\le1+3(z+|H_0|).
$$
Con el dato inicial directamente en $u$, $|H_0|\le\sup_K|q|+\delta_0$, y desplazar columnas en la segunda parte cambia cualquier máximo en a lo sumo esa cantidad. La suma de pesos en edad cero para cualquiera de los dos déficits es por ello $\le C(1+z)e^{C\sqrt{1+z}}\Omega(X^0)$.

### Detección en ventanas finitas

Para una traslación $m\ne0$, $n=\lceil x+|m|\rceil$ y $s_j=2^jn$, se encierra el perfil por orden entre las evoluciones afines de precios $q\pm\delta_0$. En la cota superior de sumas de gradientes, dos precios sucesivos $p_j=q+\delta_0+\gamma/(4(j+1))$ y $p_{j+1}$ tienen separación $\gamma/(4(j+1)(j+2))$. Por §8, $A\ge c_\gamma(j+1)^{-8}$, tomando $\gamma$ dentro de la ampliación de precios. Así $s_j A\to\infty$ uniformemente en $j$ al aumentar $n$. La prueba de comparación a edades $s_j$ y $\min(2s_j,\text{edad})$ falla en algún borde con probabilidad
$$
 p_j^{\rm fallo}\le C(1+s_j)^C e^{-d s_j/(j+1)^{16}} .
$$
Se usa sólo si está disponible la edad menor. En la última edad se aplica orden a tiempos iguales, incluso si coincide exactamente con $s_j$. Si la edad es menor que $n$ se usa directamente la recta a precio $q+\delta_0$. Al principio la diferencia de medias cuesta menos de $\gamma|m|/2$ y el exceso restante $x+\gamma|m|/2$ se prueba en los dos extremos a edad $\le n$. La cota afín centrada en la media cuesta $Ce^{-d n}$. Se refleja para el otro signo. Al probar $B\ge x$ puede usarse $x/2$ para $x$ grande. La suma es exponencial en $x$ ya que $2^j/(j+1)^{16}\ge c 2^{j/2}$.

### Quitar un intervalo sin condicionar por el contacto

En las últimas $L\ge1$ unidades disponibles agrupo la longitud máxima hacia $i$ con topes $m=2^j\lceil C_0L\rceil$. Para $j>0$ exijo longitud $>m/2$. Elijo $C_0>12\mathrm e$. Dados el futuro y el pasado hasta $u-L$ en edades largas, o sólo el dato y el futuro en edades cortas, la probabilidad de la clase junto con $E$ es $\le\sqrt\varepsilon$ para $j=0$ y $\le C\sqrt\varepsilon e^{-dm}$ después. Basta la media geométrica de las dos cotas. Este cálculo antecede a cualquier restricción por el déficit actual.

* Si $u-a<L$, $h_i(u)-f_i\le Cm$ y las demás alturas son no decrecientes. Por tanto $D^0\le z+Cm$ en $\{D\le z\}$. Al contar con el dato puesto en $u$ se tiene $E\Omega(X^0)\le\mathfrak M$. El intervalo de integración mide $\le L$. Los factores polinomiales y $e^{C\sqrt{1+y}}$ se acotan por $C'w(y)$ y $Lw(C_1L)\le C_2w(C_3L)$ para $C_3>C_1$. Para edades $<\eta\le1$, usar las clases de una unidad sin evento raro deja $C\eta w(z)$.
* Si $u-a\ge L$, la ganancia de altura en $i$ está acotada por $(1+|q|+\gamma)m+B_i(u-L)$. Mantener las ofertas posteriores a $u$ y sustituir el perfil por el de $u-L$ da un déficit $\le z+Cm+k+1$ cuando $k\le B_i(u-L)<k+1$. Esta restricción es medible desde los dos exteriores. El par perfil previo y ofertas estrictamente posteriores tiene la misma ley, a cada $u$ fijo, que el perfil a $u$ desde $a+L$ y esas ofertas. El inicio $a+L$ es común a todos los cortes retenidos. Se puede integrar con la misma $\mathfrak M$ y pagar
$$
 \mathcal H\sum_{k\ge0} e^{-\theta k} w(z+Cm+k+1)
 \le\mathcal H w(z)w(Cm)\sum_{k\ge0}e^{-\theta k}w(k+1).
$$

Aquí $w$ es creciente, submultiplicativa y $\log w(y)=o(y)$. La suma en $k$ converge para todo $\theta>0$. Sumando después sobre los topes de longitud se obtiene
$$
 \Lambda(D\le z,E)\le C_\theta \mathcal H w(z)w(CL)\sqrt\varepsilon.
$$
El parámetro $C$ dentro de $w$ se fija antes de $\theta$. Para estimar $B_k(u-\ell)$ con $k$ elegido desde $i,u$ y el futuro, aplico esta fórmula a cada prueba anterior con $L=\ell+2s_j$. Dicho $k$ queda fijo en el condicionamiento. Las pruebas leen únicamente evoluciones afines en el tramo disponible y la restricción $u-a\ge\ell$ es determinística. El factor adicional en cada prueba es admisible porque
$$
 \sup_{j\ge0}
 \frac{(j+1)^{16}\log w(C s_j)}{s_j}
 \le C'\sup_{j\ge0}\frac{(j+1)^{16}}{(\log n+j\log 2)^{100}}
 =O((\log n)^{-84}),
$$
para $n$ grande. El logaritmo del prefactor polinómico satisface la misma condición de desaparición por el factor $2^{-j}/n$. Con la raíz cuadrada de la probabilidad de fallo todavía queda $e^{-d x}$ para algún $d>0$ independiente de $\theta$.

Tomo $0<\theta<d$ menor también que el exponente de la cola a sitio fijo. Con $\ell=0$ y $k=i$, para $x\ge x_0$ el cociente en $\mathcal H$ vale a lo sumo $C_\theta e^{-(d-\theta)x}\mathcal H\le\mathcal H/2$. Para $x<x_0$ es $\le e^{\theta x_0}\mathcal A$. De aquí $\mathcal H\le C\mathcal A$ por finitud previa. Esta primera absorción se hace por separado para $D_i$ y $D'_i$. En los dos casos queda un factor $\mathcal A$ pendiente, potencialmente diferente.

## 4. Ventana, sustitución y segunda absorción (§12)

Fijo $0<d_0<d_1<d_2<1$ y $\sup_K|q|<p<R(d_0)$. Sirve
$$
 \Delta=(d_0-c(p))(p-\sup_K|q|)>0 .
$$
Por simetría y convexidad, a desplazamientos $|n|\ge d_0s$ el precio $\operatorname{sgn}(n)p$ penaliza la lectura a $q$ por al menos $\Delta s$. Sea $E_s(y)$ la parte positiva del mayor exceso afín de los tres precios a destino $y$. Se obtiene $E e^{\theta E_s(y)}\le C e^{C\theta^2 s}$ con $0<\theta\le(1+p)^{-1}$. Fijo $D_0$ grande por el cono, después $\epsilon,\gamma$ con $3\epsilon+2\gamma D_0<\Delta/8$ y la restricción de ampliación de §11. Elijo $a_1,a_2$ para que $d_0+1/a_1<d_1$ y $d_0+2/a_2<d_2$. Se pueden agrandar antes de fijar los demás errores.

### Elegir un bloque sin emplear independencia en un optimizador

Pongo $h=h_0+z$, $t_*=a_1h$, $B=L+2a_2 h$, $\mathcal R=\lceil e^{\sqrt h}\rceil$, $m=\lfloor\mathcal R/B\rfloor$ y $S_0=mB+t_*$. Para $h_0$ suficientemente grande, $mB\asymp\mathcal R$, $S_0\le2\mathcal R$. Un fallo local de probabilidad $Ce^{-dh}$ en los últimos $O(h)$ tiempos cuesta $C'\mathcal A w(z)e^{-d'h}$ por §11. Un fallo de probabilidad $C e^{-d\mathcal R h^{-1/5}}$ en los últimos $2\mathcal R$ tolera la raíz cuadrada, cualquier potencia fija de $\mathcal R$ y $w(C\mathcal R)$ pues $\log w(C\mathcal R)\le C'\mathcal R h^{-50}$. La envolvente en retraso y umbral comparables a $\mathcal R$ cuesta aún menos.

Primero excluyo $B_i(u)>h$. Para edad $<S_0$, la cuenta de niveles del apartado 3 con $|h_i-h_j|\le Ch$ da $Ch e^{C\sqrt h}\Omega(X)$ por corte. Al integrar y dividir por $\mathfrak M$ queda $C(1+\mathcal R)^C$. No convendría aplicar la cota de ventanas cortas con $L=S_0$, pues $w(CS_0)$ sería demasiado grande.

Para edad suficiente, tomo un optimizador a $i$ desde $u-S_0$. A cada una de las duraciones $s=t_*,mB$ y destino especificado $y$, cualquier candidato óptimo desde las alturas reales satisface
$$
 A+qn-sv(q)\ge-(3\epsilon+2\gamma D_0)s\ge-\Delta s/8 .
$$
En efecto, se ensaya el desplazamiento entero más cercano a $s c(q)$, con pérdida $\epsilon s$ por el conector y Lipschitz local. Se compara dos veces con la recta inicial anclada en $y$ usando $\epsilon s+\gamma D_0s$. Los comienzos lejanos se excluyen por el cono. Para $s=mB$ pruebo **todos** los $O(h)$ destinos del radio $D_0t_*$ en $u-t_*$, antes de determinar el lugar del optimizador. El retraso de la envolvente inicial es $S_0$, su umbral $\epsilon mB$. Para el último tramo se concluye velocidad de módulo $<d_0$, coste de recompensa $O(h)$ y acceso también a $j$ desde cualquier inicio permitido. La distancia adicional de una columna se absorbe por $a_1$. Todo el optimizador queda en un radio $C\mathcal R$ de $i$.

Fijada de antemano una sucesión de sitios en los $m+1$ cortes anteriores, los excesos $E_B$ son independientes entre bloques. La probabilidad de que sumen más de $\Delta mB/8$ es a lo sumo
$$
 \exp\{m\log C+C\theta^2mB-\theta\Delta mB/8\}\le Ce^{-d mB}
$$
para $\theta$ fijo pequeño y $h$ grande. El logaritmo del número de sucesiones es $O((m+1)\sqrt h)=o(mB)$. La comparación con la cota inferior deja a lo sumo $m/4$ bloques de velocidad de módulo $\ge d_0$.

En un bloque de extremos fijos $x,y$ y $|c|\le d_0$, redondear la cuerda en los dos cortes interiores da $|c'-c|\le1/L$ y $|c'|\le d_1$. Para la primera prueba la pérdida transversal es $\le h+6$ y las duraciones de los conectores son $\ge a_2h$, luego las velocidades están en $[-d_2,d_2]$. La malla incluye ambos extremos aunque $L$ no sea entero. La probabilidad de fallo es $\le Ce^{-d h^2/B}\le Ce^{-d' h^{9/10}}$ tras la unión polinómica. Si $x,y$ son los sitios del optimizador, se obtiene
$$
 |h_k(t\pm)-h_x(v)-(t-v)g(c)|\le C_1h
$$
en el radio $h+3$ del eje corto. Para la cota inferior se llega a $k$ en la malla previa y se espera. Para la superior se espera hasta la malla siguiente y se continúa a $y$, donde $h_y(v+B)=h_x(v)+H_{v,v+B}(x,y)$. El movimiento del eje entre mallas es $\le1$. Los extremos determinísticos de malla carecen de marcas casi seguramente a $i,u$ fijos y hay sólo finitas opciones. Esto cubre ambos lados de las marcas, incluso al evaluar alturas antiguas en tiempos de marcas nuevas.

La segunda prueba usa la probabilidad condicional del par prohibido o de una lista de longitud $>C_2 L$ que arranca en radio $h+4$ dentro de la parte central. La espera hacia atrás y la unión sobre $O(L)$ sitios cuestan $Ce^{-dL}$ para esta última. La probabilidad de fallo de la prueba del exterior queda acotada por
$$
 e^{1.4 B_h}\big(e^{-1.7B_h}+Ce^{-dL}\big)
 \le Ce^{-.3 B_h}\le Ce^{-d' h^{9/10}}.
$$
La versión de la condicional integra explícitamente el campo ordinario de la región a sustituir. Para cada sucesión prescrita las dos pruebas juntas son independientes entre distintos bloques. La unión por al menos $m/4$ fallos en bloques de velocidad interior cuesta a lo sumo
$$
 (C\mathcal R)^{m+1}2^m(Ce^{-d h^{9/10}})^{m/4}
 \le C'e^{-d'\mathcal R h^{-1/5}},
$$
pues $m\asymp\mathcal R h^{-11/10}$. Queda un bloque admisible, incluso con las partes enteras y las igualdades de los cortes. Hasta aquí todas las independencias han sido para opciones determinísticas.

### De la sustitución a una subida de clase

Condicionado el campo viejo completo, reemplazo la región central $\mathcal B$ de radio $h+2$ por sus marcas ordinarias independientes. La travesía alta usa únicamente ese campo nuevo. La prueba exterior permite restar las dos prohibiciones sin requerir que sean independientes de la travesía. Queda probabilidad $\ge e^{-1.1B_h}-e^{-1.4B_h}\ge e^{-1.2B_h}$. Los conectores de los dos extremos están fuera del intervalo sustituido. Valen en conjunto al menos $2a_2 h g(c)-O(h)$ y $L|g(c')-g(c)|=O(1)$. El resto de la lista vieja sigue disponible y se puede cambiar su último tramo para llegar a $j$ perdiendo $O(h)$. En ambos sitios la nueva altura domina $h_i(u)+S-C h$. El futuro, el peso y el nivel $l$ elegido con el perfil viejo se mantienen. Como $D_i\le z\le h$,
$$
 M_l^{F\prime}(u)\ge F+S-C_3h,\qquad M_l^{G\prime}(u)\ge G+S-C_3h .
$$

Si una nueva lista mejora el máximo viejo de su grupo, usa al menos una marca de $\mathcal B$. Tomo el sitio $k_1$ anterior al primer uso y $k_2$ posterior al último, en tiempos $t_1\le t_2$. El prefijo anterior y el sufijo estrictamente posterior son factibles bajo los relojes viejos. El coste terminal es el del mismo destino, incluso cuando hay otros ganadores en el grupo. Para el aumento respecto del máximo viejo el límite superior es
$$
 A_0+h_{k_1}(t_1-)-h_{k_2}(t_2)
 \le A_0-(t_2-t_1)g(c')+C_4h.
$$
El fragmento incluye **todos** los usos de la lista entre ambos extremos, con sus excursiones exteriores y retornos. Si los extremos coinciden se cuenta una marca. El primer salto puede proceder de fuera de la región pero su origen queda a distancia $\le h+3$. Se puede comenzar un tiempo $<1$ antes del primer uso, dentro de la parte central, pagando a lo sumo $\sup g$ de exceso y ampliando el radio a $h+4\le2h$. La prohibición de longitud da $F'-F,G'-G\le C_5B$. Las cotas inferiores y la comparación de niveles dejan
$$
 |l-(G'-F')|+|Q_j-P_i-(G'-F')|\le C_6B,\qquad
 M_l^{F\prime}(u)\ge F'-C_6B,\quad M_l^{G\prime}(u)\ge G'-C_6B .
$$

Si en $u-S_0$ ambas clases hubiesen alcanzado ya los respectivos máximos viejos más $S-(C_3+1)h$, sus dos continuaciones óptimas seguirían en clases opuestas hasta $u$. Ninguna marca puede servir a ambas, pues justo después de usarla estarían en el mismo sitio. Como $S/h\to\infty$, ambas mejoran los máximos viejos y por la desigualdad anterior certifican el par prohibido con cualquier $C_*>C_3+C_4+2$ para $h$ grande. $C_3,C_4$ se fijan por geometría, Lipschitz y tolerancias de la primera prueba antes de $C_*$. El umbral asintótico de §10 se toma después. Al menos una clase sube más de $h$ en la ventana, admitiendo que partiese vacía. Al truncar por abajo en su valor terminal menos $C_7B$, con $C_7>C_6+2$, sube al menos $\min(h,(C_7-C_6)B)\ge1$.

### Ley de la imagen y suma integrada

A $i,u$ fijos, $V$ es el evento retenido e $I$ el evento de incremento truncado en la imagen con las restricciones de nivel y aproximación al contraste. Para cada opción determinística $b$ de bloque y extremos, $W_i$ permanece igual bajo $\omega\mapsto\omega^b$. Hay $O((1+\mathcal R)^3)$ opciones. Se tiene
$$
 e^{-1.2B_h} E[W_i\mathbf1_V]
 \le\sum_b E[W_i\mathbf1_{\{V,b\ {\rm elegido}\}}\mathbf1_I(\omega^b)]
 \le C(1+\mathcal R)^3 E[W_i\mathbf1_I(\omega)].
$$
La última desigualdad elimina primero la selección y $V$. Para cada $b$ fijo la sustitución determinística por un campo de igual ley conserva la distribución conjunta con $W_i$. La sustitución dependiente de la configuración carece en general de esa propiedad. El argumento sólo necesita la igualdad para $b$ fijo.

En la ley ordinaria el intervalo alrededor de $G-F$ se fija para la evolución completa de inicio $a$. Hay $O(1+B)$ niveles en ese intervalo y a lo sumo una fila elegible por corte y nivel. En cada una $\omega_i\le e^{C\sqrt B}\Omega(X)$. Para un máximo truncado de rango $\le C_7 B$, la integral del incremento en ventanas móviles de duración $S_0$ vale a lo sumo $S_0 C_7 B$ por monotonía. También se obtiene restando las integrales en los dos tramos extremos de longitud $S_0$. Esto incluye ventanas solapadas. El coste total de ambas clases es $\le C B^2 S_0 e^{C\sqrt B}\Omega(X)$. El evento $I$ y los parámetros determinísticos del truncamiento son comunes a todas las opciones de sustitución. Las selecciones se pueden hacer por enumeración en conos finitos, agotando cajas, y las condiciones sobre tiempos libres se reducen a desigualdades en extremos de las listas.

Al integrar, la esperanza del peso terminal se divide por $\mathfrak M$ una sola vez. Los errores descartados antes de la sustitución quedan fuera del factor $e^{1.2B_h}$. Así,
$$
 \Lambda_a(D_i\le z)\le C(1+\mathcal R)^C e^{1.2B_h+C\sqrt B}
              + C'\mathcal A w(z)e^{-dh}.
$$
Elijo $h_0$ por encima de todos los umbrales y con $C'e^{-dh_0}<1/2$. A $h_0$ fijo, $\log(1+\mathcal R)=O(\sqrt h)$, $\sqrt B=O(h^{.55})$ y $B_h=h/(\log h)^{102}$ son $o(\log w(z))$ al crecer $z$. En el intervalo acotado restante, incluido $z=0$, el primer término sobre $w(z)$ tiene supremo finito. Queda $\mathcal A\le C''+\mathcal A/2$, con la finitud previa de §11. Esto cierra el caso ordinario.

### Transmisión al caso desplazado

Aquí $j=i+1$. Fijo $L\ge1$, mantengo $b_{i,k}$ del futuro de $u$ y en el perfil de $u-L$ elijo el menor ganador ordinario $k$. Es una elección desde los dos exteriores. Si $k\le i$ su altura se conserva o aumenta sin desplazamiento. Si $k>i$, una marca en $k+1$ basta para transmitir la altura anterior de $k$, por monotonicidad en tiempo. La probabilidad condicional de que falte es $e^{-L}$, incluso con ganador aleatorio determinado por los exteriores.

Se excluyen también longitud hacia $i$ superior a $C_0L$ y $B_i(u-L)>L$. Por §11 para el caso desplazado con factor pendiente, el coste conjunto en $D'_i\le z$ es $\le C\mathcal A' w(z)w(CL)e^{-dL}$. En el resto $h_i(u)-h_i(u-L)\le CL$ y el déficit ordinario del perfil anterior con esas mismas ofertas es $\le z+CL$. Se usa la cota ordinaria probada con inicio $a+L$. Para edades $<L$ se usa la cuenta directa de §11 sin factor $\mathcal A'$. Se obtiene $\mathcal A'\le C_L+C\mathcal A'w(CL)e^{-dL}$. Los $C,d$ del coeficiente son independientes de $L$, por lo que basta fijar $L$ grande y absorber. No se usa una inclusión incondicional entre los dos déficits.

## 5. Cierre espacial y uso con grupos (§13)

Para el control superior, $X_n=h_b-h_a+rn$, $n=b-a\ge1$. Con $x\ge1$, $0<\theta\le x^{-1/2}$ tomo $\psi(s)=\cosh(\theta\min(|s|,x))$ y su prolongación convexa por tangentes $f$. Vale $\psi\le f$, $f''\le\theta^2\psi$ casi en todas partes y $\psi(s+t)\le\psi(s)e^{\sqrt{|t|}}$. Esta última desigualdad es uniforme porque $\theta\min(|t|,x)\le\sqrt{|t|}$. El peso se toma con $\rho=rn$ y el argumento de la derivada segunda es $z+r$ por la compensación de pendiente en el salto de distancia.

Cada contribución positiva del cálculo de §6 fuerza $J_k$. Con $j=k+1$, $e=P_k$, $f_*=Q_j+rn-z$, ambas versiones del máximo de §13 usan exactamente las alturas $h_{\iota_k(i)}$, incluidas las filas vacías que no aportan. Su diferencia tras restar $e$ al primero está acotada por $|f_*-e|$. Se obtiene
$$
 |z-(Q_j-P_k+rn)|+\mathcal D R+D'_k\le C V_k,\qquad
 V_k\le C(1+B_k(u)).
$$
En $m\le V_k<m+1$ el intervalo en $z$ y la contribución cuestan cada uno $O(m+1)$. El peso cuesta $\omega_k e^{C\sqrt{m+1}}$ porque $r$ está acotado. Tras soltar la interfaz sólo quedan $J_k$, $D'_k\le C(m+1)$ y una envolvente $\ge cm-C$ independientes de $z$. El coste relativo a $\mathfrak M$ está acotado por
$$
 C\sum_{m\ge0}(m+1)^2e^{C\sqrt{m+1}} w(C'(m+1))e^{-dm}<\infty .
$$
Puesto que $\mathfrak M\le M_n=\sup_{T\le T_0}E f(X_n)$, la desigualdad convexa de §6 da $M_{n+1}\le(1+C\theta^2)M_n$. La envolvente inicial de §5 da $M_1\le C$ para $\theta$ pequeño. Con $\theta=\epsilon\min(x/n,x^{-1/2})$ se cumple $n\theta^2\le\epsilon\theta x$. Resulta la cola $Ce^{-d\min(x^2/n,\sqrt x)}$ sin depender de $T_0$. Se pasa a equilibrio para la desigualdad estricta a $x/2$ por atracción de gradientes a ventana fija. Integración da norma $C(\sqrt{np}+p^2)$ para un incremento. Para $n\le2p^3$ la unión de prefijos en norma cuesta a lo sumo $(4p^3+1)^{1/p}$. En longitudes mayores se biseca hasta $[p^3,2p^3]$ sumando $C2^{j(1/p-1/2)}\sqrt{np}$ para $p\ge4$. Para los restantes órdenes basta usar el cuarto. El corte $n$ cercano a $p^3$ y los dos sentidos espaciales quedan incluidos.

Para la cota inferior y el uso con familias arbitrarias, aplico Mecke al primer encuentro de §7. Antes de quitar restricciones se integra en $z$, con longitud $\le1/8$ por configuración y marca impuesta. En el fondo sin esa marca,
$$
 P_k+Q_{k+1}>P_{k+1}+Q_k,\qquad
 \max(F^0-P_k,G^0-Q_{k+1})-h_d=0.
$$
Ambos máximos sin la marca están acotados por los originales y el de la familia que espera queda igual. La familia que saltó sí puede perder valor. En el tiempo físico invertido el dato $qy-\psi_0(y)-b$ tiene gradiente $-q+\psi_0(y)-\psi_0(y-1)$, dentro de la banda del compacto reflejado si $\lambda\le\delta_0$. La edad en el corte $-u$ es $T-u$. Las dos lecturas para el déficit ordinario son

| Donante adjunto | Espera $d$ | Primer grupo | Segundo grupo | $(i,j)$ |
|---|---|---|---|---|
| $k+1$ | $k$ | $A$ | $B$ | $(k,k+1)$ |
| $k$ | $k+1$ | $B$ | $A$ | $(k+1,k)$ |

Ambas usan $D_i=0$. Para $T-u\ge\rho$, $N_\rho^+>l$ sólo lee las últimas $\rho\le1$ unidades **anteriores** al corte físico. La cola a sitio y tiempo determinados sigue válida condicionada a los exteriores del tramo. Si sale del radio $\lfloor l/10\rfloor$, hay una cadena de longitud comparable a $l$. En caso contrario basta un conteo de Poisson de media $\le l/5+3$. El coste tras §11–12 con peso uno y $L=1$ es $C'e^{-d'l}$. Para edades $<\rho$ es $C\rho$. Se toma primero $\rho$ pequeña y luego $l$ grande para perder a lo sumo $\zeta/2$. La ganancia queda acotada por abajo por
$$
 \frac{\zeta}{4\mathrm e^2 m_0!}\left(\frac{\rho}{l+1}\right)^{m_0}.
$$
Las constantes pueden depender de $\zeta$ y del compacto, sin coste por diámetro, número de sitios, intervalo de integración ni recompensas. Reutilizando la prueba de §7 con $\tau$ fijo y dejando $T\to\infty$ a $n$ fijo, la integrabilidad uniforme sigue de la cota superior. El incremento centrado tiene media cero y ambas partes tienen media $\ge d\sqrt n$ en equilibrio para $n$ grande.

**Usos posteriores del carácter uniforme.** En §16 los pagos trasladados son $\lfloor-qi\rfloor+ql$ con el mismo residuo en el primer grupo, el siguiente paso añade $q$, los grupos siguen separados y el minimizador de la integral es determinístico. La ganancia uniforme es aplicable. En §32 las recompensas son enteras y el máximo por familia conmuta con el adjunto. En §33 el paso a equilibrio se hace primero con peso uno desde rectas, margen uno para el déficit, testigo finito de exceso estricto y Fatou en sitios y cortes. Para sucesos condicionales generales se vuelve a quitar el tramo a edad estacionaria, usando independencia del perfil en gradientes previo y de las ofertas futuras a cada corte fijo. Así se evita imponer al dato estacionario una banda determinística o requerir continuidad del suceso raro bajo la aproximación por rectas.

## 6. Intentos de ruptura finitos

Las siguientes comprobaciones son de álgebra local, selección y trayectorias. Las cotas uniformes provienen de los argumentos anteriores.

* **Transmisión ausente.** Con dos destinos aislados $i,i+1$, pagos cero y futuro vacío, tomo $(h_i,h_{i+1},h_{i+2})=(0,M,0)$ con $M$ entero grande. Es realizable desde una recta plana por $M$ permanencias en $i+1$ sin marcas en los vecinos. Si sigue el silencio, $D_i=M$ y $D'_i=0$ sin crecimiento en $i$. El ganador ordinario $i+1$ requiere precisamente la marca de $i+2$ para que funcione la transmisión. En el tercer barrido de abajo encontré 3.469 fallos de la desigualdad sin exigir la transmisión en las ventanas que carecían de ella.
* **Subida positiva menor que uno.** En el tercer barrido tomo unidades de $1/4$, dato $h_j=-2(j-2)$ en esas unidades y pagos $(-3,1)$ en $(2,3)$, $(3,-1)$ en $(4,5)$. La palabra nueva es $(3,4,3,2,4,3)$, la vieja sólo conserva la marca de $2$ y en ambos casos sigue $(4,3)$. Para $l=-2$, $(F,G)=(5,3)$, $(F',G')=(15,13)$. Las clases nuevas pasan de $(15,11)$ a $(15,13)$ y sólo suben dos cuartos. El mejor valor común de dos fragmentos disjuntos, medido con la diferencia exacta de alturas antiguas, es $8$. La mejora simultánea al final es $10$, con margen de sólo dos cuartos. El paso de §12 requiere que el margen exceda una unidad y lo consigue mediante la holgura $h$.
* **La familia que salta pierde al borrar la marca.** En el segundo barrido ocurrió en 3.795 de las 5.600 reuniones. La igualdad del máximo de los dos términos en el déficit permanece exacta.

### Barridos reproducibles

Los tres programas son independientes y usan Python 3 con biblioteca estándar. El valor $-\infty$ representa una oferta ausente. Los códigos usan una escala entera para que todos los empates sean exactos.

#### A. Identidad de la separación

Enumeré los 443 pares de vectores admisibles de tres filas con entradas en $\{-\infty,0,1\}$, al menos una oferta y clases ordenadas, por todas las alturas de seis sitios en $\{-3,0,3\}$. Son 322.947 configuraciones. Verifiqué la diferencia de generadores por actualización directa, las dos fórmulas locales, el control por el gradiente, el déficit desplazado y la carga en el salto de la clase elegida. Hubo 202.662 configuraciones con una sola clase, 10.935 con hueco, 58.320 empates centrales y 21.186 contribuciones positivas.

```python
from itertools import product
from collections import Counter
N=float('-inf')
T=Counter()
def R(h,p,q):
    return max(max(x,y)+h[i+(x<=y)] for i,(x,y) in enumerate(zip(p,q)))
def upr(h,i):
    a=h[:];a[i]=max(h[i]+1,h[i-1],h[i+1]);return a
def adj(p,i):
    a=p[:];a[i]+=1;a[i-1]=max(p[i-1],p[i]);a[i+1]=max(p[i+1],p[i]);return a
def classes(p,q):
    return ([i for i in range(5) if p[i]>q[i]], [i for i in range(5) if q[i]>=p[i] and q[i]!=N])
def clmax(h,p,q,which):
    J=classes(p,q)[which];f=(p,q)[which]
    return max([N]+[h[i]+f[i] for i in J])
for pair in product(product([N,0,1],repeat=2),repeat=3):
    p=[N]+[w[0] for w in pair]+[N]
    q=[N]+[w[1] for w in pair]+[N]
    A,B=classes(p,q)
    if not A and not B:continue
    if A and B and max(A)>min(B):continue
    T['prices']+=1
    pp=[adj(p,i) for i in (1,2,3)]
    qq=[adj(q,i) for i in (1,2,3)]
    for h0 in product([-3,0,3],repeat=6):
        h=list(h0)
        r=R(h,p,q)
        DR=sum(R(upr(h,i),p,q)-r for i in (1,2,3,4))-sum(R(h,a,b)-r for a,b in zip(pp,qq))
        T['cases']+=1
        if not A or not B:
            assert DR==0
            T['single']+=1;continue
        k=max(A);j=k+1;e=p[k];f=q[j]
        if f==N:
            T['hole']+=1;assert DR==0;continue
        if f==e:T['tie']+=1
        x,y,w=h[k:j+2]
        a=max(h[k-1],x+1)+e;b=max(w+1,h[j+2])+f
        ne=lambda l:max([N]+[h[i]+p[i] for i in A if i!=l]+[h[i+1]+q[i] for i in B if i!=l])
        if e>f:
            g1=max(0,w+f-max(ne(j),a,y+e));g2=max(0,y+f-max(r,b))
        else:
            g1=max(0,x+e-max(ne(k),b,y+f));g2=max(0,y+e-max(r,a))
        assert DR==g1+g2 and g1*g2==0
        if DR:
            T['pos']+=1;T[('>',g2>0) if e>f else ('=',g2>0) if e==f else ('<',g2>0)]+=1
            assert p[k]+q[j]>p[j]+q[k]
            assert DR+abs(e-f)+abs(r-x-e)+abs(r-w-f)<=4*max(abs(h[l]-h[l-1]) for l in range(k,k+4))
            shifted=max(h[l+(l>k)]+max(p[l]-e,q[l]-f) for l in range(5))-x
            assert 0<=shifted<=abs(r-e-x)+abs(e-f)
            d=int(e>f)
            l=(k if d else j) if g1 else (j if d else k)
            H=h[d:]+([0] if d else [])
            before=clmax(H,adj(p,l),adj(q,l),d)
            after=clmax(upr(H,l),p,q,d)
            upper=r if g1 else y+min(e,f)
            assert before<=upper-DR and after>=upper
print(T)
```

#### B. Primera reunión y eliminación del donante

Enumeré las $5^6$ palabras de marcas para cada uno de tres datos, en unidades de $1/16$. Reconstruí todas las posiciones óptimas por prefijo y continuación, sin romper empates. En las 46.875 palabras con sus datos hubo 5.600 reuniones, con 3.087 saltos de la primera familia, 2.513 de la segunda, 3.504 con multiplicidad de posiciones en alguna familia al reunirse y 98 en la marca final. Verifiqué la identidad de déficit cero tras borrar la marca y el aumento de al menos media unidad al insertar los relojes auxiliares inmediatamente después de la reunión. Esta última operación comprueba la desigualdad de recompensas, sin simular el cambio de densidad de la compresión.

```python
from itertools import product
from collections import Counter
N=float('-inf');T=Counter()
def U(h,i):
    b=h[:];b[i]=max(h[i-1],h[i]+16,h[i+1]);return b
def adj(p,i):
    a=p[:];a[i]+=16;a[i-1]=max(p[i-1],p[i]);a[i+1]=max(p[i+1],p[i]);return a
def old(a,b,c,d):
    P=[N]*8;Q=[N]*8;P[2:4]=[16*a+1,16*b+1];Q[5:7]=[16*c+7,16*d+7]
    return P,Q
def opt(p,h):return max(x+y for x,y in zip(p,h))
def sites(p,h,V):return {i for i in range(8) if p[i]+h[i]==V}
def lastleft(p,q,z):return max([N]+[i for i in range(8) if p[i]>q[i]+z])
for q,lam,bias in ((0,0,(0,0,0,0)), (8,4,(-2,0,0,-1)), (-16,-4,(2,0,2,0))):
    f=[q*(i-2)-lam*(i%2) for i in range(8)]
    for w in product(range(2,7),repeat=6):
        T['words']+=1
        p,g=old(*bias)
        P=[p];Q=[g];H=[f]
        for i in w:
            P.append(adj(P[-1],i));Q.append(adj(Q[-1],i))
        for i in w[::-1]:H.append(U(H[-1],i))
        H.reverse()
        F=opt(P[-1],f);G=opt(Q[-1],f)
        if not(sites(P[-1],f,F)&sites(Q[-1],f,G)):continue
        T['meet']+=1
        z=F-G-3
        for t in range(7):
            X=sites(P[t],H[t],F);Y=sites(Q[t],H[t],G)
            if X&Y:break
            assert max(X)<min(Y) and all(P[t][i]>Q[t][i]+z for i in X) and all(P[t][i]<Q[t][i]+z for i in Y)
        assert t>0 and len(X&Y)==1
        d=next(iter(X&Y));j=w[t-1];k=min(d,j)
        assert abs(d-j)==1
        T['A jumps' if j==k else 'B jumps']+=1
        T['late']+= t==6
        T['ties']+= int(len(X)>1 or len(Y)>1)
        a=P[t-1];b=Q[t-1]
        assert lastleft(a,b,z)==k and lastleft(P[t],Q[t],z)==d
        assert a[k]+b[k+1]>a[k+1]+b[k]
        assert F==a[k]+H[t][d] and G==b[k+1]+H[t][d]
        F0=opt(a,H[t]);G0=opt(b,H[t])
        assert max(F0-a[k],G0-b[k+1])==H[t][d]
        T['deleted loss']+=int(G0<G or F0<F)
        A=[x+q for x in p[1:]]+[N];B=g[:]
        for s,i in enumerate(w):
            u=i-int(i<=lastleft(P[s],Q[s],z))
            A=adj(A,u);B=adj(B,u)
            if s+1==t:
                assert B[d]+z>=a[k]-3
                for _ in range(2+(q>0)):
                    A=adj(A,d);B=adj(B,d)
        assert max(opt(A,f),opt(B,f)+z)>=F+8
print(T)
```

#### C. Excursiones, incremento y transmisión

Para cada una de cuatro variantes enumeré las $4^6$ palabras centrales con marcas en $\{2,3,4,5\}$. La región modificada consta de las columnas $3,4$ durante esos seis pasos. Se conservan las marcas exteriores. En dos variantes se añaden a la realización vieja marcas dentro de la región entre el segundo y tercer paso y entre el quinto y sexto. Cada variante tiene su continuación común. Las alturas están en cuartos de unidad.

Para cada máscara de lista entre dos usos de la región modifiqué la comparación de §12 reemplazando la cota de forma por su expresión exacta $A_0+h_{k_1}(t_1-)-h_{k_2}(t_2)$. Al final se puede esperar hasta justo antes del siguiente paso, incluyendo en el perfil antiguo una posible marca intermedia. El mejor valor al primer uso se calcula aplicando una actualización directa al perfil antiguo inmediatamente anterior. Sea $Z$ el máximo entre cero y el mayor de los mínimos de esa expresión en dos máscaras disjuntas. Si las dos clases ya mejoraban los máximos antiguos al inicio, su mejora conjunta no puede exceder $Z$. Si al final la supera en $d$, una clase sube al menos $d$. La comprobación del par disjunto recorre todas las máscaras de forma independiente del cálculo por clases. Se comprueba aparte el paso al déficit desplazado a cada corte, con el menor ganador ordinario.

En 16.384 palabras con sus datos y 344.064 combinaciones de palabra, dato y nivel, verifiqué monotonía de las dos clases y el límite por $Z$. Hubo 23.752 máscaras con salida y retorno, 11.425 casos de mejora previa de ambas clases y 14.504 casos de subida forzada, de los cuales 10.318 tenían margen de al menos una unidad. Verifiqué 49.152 bordes estrictos contando ambas orientaciones y 27.902 transmisiones con ganador estrictamente a la derecha. En los tres barridos se cumplieron las desigualdades con las hipótesis usadas en el artículo.

```python
from itertools import product
from collections import Counter
N=float('-inf');T=Counter()
def U(h,i):
    b=h[:];b[i]=max(h[i-1],h[i]+4,h[i+1]);return b
def adj(p,i):
    a=p[:];a[i]+=4;a[i-1]=max(p[i-1],p[i]);a[i+1]=max(p[i+1],p[i]);return a
def maxv(h,p):return max(a+b for a,b in zip(h,p))
def split(h,p,q,l):
    i0=8;bf=bg=N
    for i in range(8):
        if p[i]==q[i]==N:continue
        if p[i]>=q[i]-l:
            assert i<i0
            bf=max(bf,h[i]+p[i])
        else:
            i0=min(i0,i)
            bg=max(bg,h[i]+q[i])
    return bf,bg
def cap(w,pre):
    score=[];both=0
    for mask in range(1,64):
        I=[i for i in range(6) if mask>>i &1]
        if not (w[I[0]] in {3,4} and w[I[-1]] in {3,4}):continue
        if any(abs(w[i]-w[j])>1 for i,j in zip(I,I[1:])):continue
        i=I[0];j=I[-1]
        e=U(pre[i],w[i])[w[i]]+4*sum(w[i]==w[j] for i,j in zip(I,I[1:]))-pre[j+1][w[j]]
        T['leave_return']+=int(any(w[k] in {2,5} for k in I))
        T['positive_fragments']+=e>0
        if e<=0:continue
        for other,c in score:
            if mask&other==0:both=max(both,min(e,c))
        score.append((mask,e))
    return both
for q,extra,tail in [(0,False,()), (2,False,(4,3)),(-2,True,()), (0,True,(3,4))]:
    P=[N,N,-3,1,N,N,N,N]
    Q=[N,N,N,N,3,-1,N,N]
    for s in tail[::-1]:P=adj(P,s);Q=adj(Q,s)
    f=[-q*(j-2) for j in range(8)]
    for w in product(range(2,6),repeat=6):
        T['words']+=1
        h=[f];old=[f];p=[P];r=[Q]
        for t,x in enumerate(w):
            h.append(U(h[-1],x))
            v=U(old[-1],x) if x not in (3,4) else old[-1][:]
            if extra and t in (1,4):v=U(v,3+(t==4))
            old.append(v)
        for x in w[::-1]:
            p.append(adj(p[-1],x));r.append(adj(r[-1],x))
        p.reverse();r.reverse()
        F=maxv(old[-1],P);G=maxv(old[-1],Q);FF=maxv(h[-1],P);GG=maxv(h[-1],Q)
        Z=cap(w,old)
        T['avail_pair']+=Z>0
        for l in range(-38,43,4):
            M=[split(h[t],p[t],r[t],l) for t in range(7)]
            for (a,b),(c,d) in zip(M,M[1:]):
                assert a<=c and b<=d
            T['levels']+=1
            x,y=M[0];s,t=M[-1]
            assert min(x-F,y-G)<=Z
            T['pre_both']+=int(min(x-F,y-G)>0)
            d=min(s-F,t-G)-Z
            if d>0:
                T['at_least_one']+=int(d>=4)
                T['forced']+=1
                assert max(s-x,t-y)>=d
                assert max(s-max(x,FF-80),t-max(y,GG-80))>=d
        for a,b,V,W,step in [(P,Q,F,G,1),(Q,P,G,F,-1)]:
            for i in range(1,6):
                j=i+step
                if not a[i]+b[j]>b[i]+a[j]:continue
                T['strict']+=1
                D=max(V-a[i],W-b[j])-old[-1][i]
                g=abs(old[-1][i]-old[-1][j])
                L=b[j]-a[i];l=max(b[i]-a[i],min(b[j]-a[j]-4,L))
                assert D>=0 and b[i]-a[i]<=l<b[j]-a[j]
                assert abs(l-(W-V))+abs(L-(W-V))<=4+3*(D+g)
                if step<0:continue
                costs=[max(a[z]-a[i],b[z]-b[j]) for z in range(7)]
                Ds=max(h[-1][z+(z>i)]+costs[z] for z in range(7))-h[-1][i]
                for t in range(6):
                    j0=h[t];k=max(range(7),key=lambda z:j0[z]+costs[z])
                    prior=j0[k]+costs[k]-j0[i]
                    if k<=i or k+1 in w[t:]:
                        assert prior<=Ds+h[-1][i]-j0[i]
                        T['transmitted']+=int(k>i)
                    else:T['untransmitted_failure']+=int(prior>Ds+h[-1][i]-j0[i])
print(T)
```
