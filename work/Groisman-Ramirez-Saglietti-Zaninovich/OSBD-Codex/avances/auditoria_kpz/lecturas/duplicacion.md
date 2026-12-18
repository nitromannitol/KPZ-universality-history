# III.80–85 · Duplicación de la variación de la velocidad

**Segunda lectura matemática interna, 14 de diciembre de 2026.** Verifico las implicaciones de III.80–85 bajo los insumos de III.53–79 enumerados abajo. El dictamen sobre esos insumos queda separado. La ruta principal no usa (CU), (IB), presión cúbica ni una identidad del paisaje. La prueba de (Momentos-E) con (CU) concedida está en §3. En la búsqueda de referencias internas apareció accidentalmente una línea de síntesis de una revisión anterior. No usé sus conclusiones, ni consulté los dictámenes de otros lectores para esta prueba.

## 1. Alcance y dependencias

Los números de línea corresponden a los originales en [forma](../../objetivo_2/forma/). Los capítulos en el [manuscrito](../../objetivo_2/manuscrito_forma.md) comienzan en 2709, 2770, 2871, 3013, 3147 y 3246. El resultado de cada fila es **verificado en esta lectura, condicional a los insumos indicados**.

| Fuente | Conclusión | Dependencias decisivas y prueba adversarial |
|---|---|---|
| III.80, franja 3–56 | (FranjaLibre), ambas orientaciones | Máximo por una lista, media estacionaria y oscilación espacial. Una lista truncada puede perder todo su soporte, por lo que se la compara con la libre sólo mientras esté viva. |
| III.81, replicas 3–81 | (Retroaccion) con cualquier coeficiente positivo | Independencia únicamente de los máximos de relojes en franjas disjuntas. La comparación entre tránsitos usa una sola evolución. |
| III.81, replicas 84–96 y III.82, potencia_v 3–137 | (AnchuraLocal) y (PotenciaV) | Rama prescindible. Se verifican también por III.83 §1 y III.85 §1 respectivamente. En §4 examino la ruta larga. |
| III.83, inmovilidad 10–29 | (LocalExacto) y (EscalaPropia) | III.81 §§1–3. El paso variable evita toda comparación de masas vecinas. |
| III.83, inmovilidad 32–129 | (Barrera) y (CruceCostoso) | Horizonte múltiplo fijo antes del límite, entrada ordinaria independiente y fluctuaciones en ambos sentidos. |
| III.84, duplicacion 13–94 | (Duplicacion) uniforme en compactos | Cruces completados, colas de localización y sumas de variables dependientes. Se estima la suma simultáneamente en todos los orígenes. |
| III.85, escalas 5–63 | (RadiosRelativos), (Precio), (Reloj), (CeldaPrevia) | Duplicación en un compacto ampliado, III.80 y III.83 §1. No se presupone una densidad para $dv'$. |

**Hipótesis de entrada.** Sea $K\Subset(-\infty,r_*)$ y tómense ampliaciones compactas interiores con margen. Todas las constantes pueden depender de esas ampliaciones y del orden fijo de momento. Admito lo siguiente.

* Relojes de Poisson independientes de tasa uno. Las trayectorias saltan una fila a la derecha en una marca de llegada, cobran todas las marcas de la fila posterior en el intervalo abierto a izquierda y cerrado a derecha. Las búsquedas vacías valen $-\infty$. $H^+$ vale cero sin acceso y sólo sirve para momentos de la semilla. Aquí no reemplazo por cero el precio de una trayectoria inexistente. Véase cruces 7–17. Uso (PuenteForma), cruces 25–32, sólo al verificar la ruta larga de III.82.
* De concavidad 3–7 y limite_colas 18–26, $v$ convexa de clase $C^1$, $c_z=v'(z)\in(0,1)$ estrictamente creciente, $r=-g'(c_r)$, $j_z=v(z)$ y $g(c_z)=j_z-zc_z$. Equilibrio ordinario $\mu_z$ en la recta con gradientes estacionarios de media $z$, corriente media $j_z$ por unidad de tiempo y entrada independiente de los relojes posteriores. Así $\mathbb E(h_y(t)-h_x(0))=j_zt-z(y-x)$. Ningún sesgo de contacto, Palm o marca elegida.
* De difusivo 3–19, 63–70 y 91, para cada $p\ge1$ el máximo de los incrementos de altura corregida en radio $n\ge1$ desde un ancla determinista tiene norma $p$ a lo sumo $C_p\sqrt n$. Para el lado izquierdo se traslada el intervalo y se aplica la triangular. Además, si $S_z(x)=h_x(0)-h_0(0)+zx$, entonces para cada $A\ge0$ fijo hay $d_A>0$ tal que
  $$
  \inf_{z\in K,\ |x|\ge n_0(A)}
       \mathbb E(S_z(x)-A\sqrt{|x|})^+/\sqrt{|x|}\ \ge d_A .
  $$
  En efecto, si fallara, se extraen el signo y la pendiente convergentes y una ley límite unidimensional por la segunda norma. III.79 da dominio convexo de una normal de varianza $j_z/c_z>0$ en cada límite y la segunda norma da integrabilidad uniforme. Basta el test $(u-A)^+$. Equivalentemente, en (CompararCorriente) se paga $o(\sqrt{|x|})$ en primera norma, con ambos signos, para usar sobre la corriente ese test de Lipschitz uno. (ConvexoColas), limite_colas 59–64 con $m=0$, permite sustituir la corriente centrada por una Poisson centrada de parámetro $|x|j_z/c_z$ y aplicar el límite normal elemental. En particular por Cauchy–Schwarz la probabilidad de $S_z(x)>A\sqrt{|x|}$ tiene piso positivo. No se necesita convergencia conjunta del perfil.

## 2. Control de una franja y realimentación

**Precio de una lista, III.80.** Escribo $Z_z=H+z\Delta i-j_z t$, $X_z(t)=h_{\lfloor c_zt\rfloor}(t)-h_0(0)+z\lfloor c_zt\rfloor-j_zt$ y $U_z(T)=1+\sup_{t\le T}\mathbb E|X_z(t)|$. Para una lista $A$ de soporte finito no vacío sea $V_z(A)=\mathbb E\max_i(A_i+h_i(0))$ con $h_0(0)=0$. Si $A_s$ se lee hacia el pasado sin restricción, la esperanza de $V_z(A_s)$ es $V_z(A)+j_zs$ por estacionariedad. Aplicar esto condicionalmente en cada tiempo a la lista corriente demuestra directamente la propiedad de martingala de $M_s=V_z(A_s)-V_z(A)-j_zs$. La lista sigue finita a horizonte acotado por el cono de llegadas. Una marca aumenta $V_z$ entre cero y $j_z$, pues el máximo aumenta a lo sumo lo que aumenta la única altura afectada, de media $j_z$. Esto justifica el uso de conectores 18–30 para cualquier pendiente realizada, aunque aquel capítulo estudiaba una cara hipotética.

Sea $m=\lfloor c_zs\rfloor$. En una entrada ordinaria independiente, la esperanza del máximo de $A_i+h_{i-m}(0)$ es $V_z(A)+zm$. Compararlo con el máximo a tiempo $s$ condicionado en los relojes cuesta en valor absoluto la esperanza condicional del máximo de los módulos de los tránsitos centrados desde $i-m$ hasta $i$. En un intervalo de longitud $\le2R+6$ basta una fila de referencia y dos oscilaciones espaciales. Así $\mathbb E|M_s|\le C(U_z(T)+\sqrt R)$ para $R\ge1$, uniformemente en precios, posición y $s\le T$.

En la franja ampliada en dos filas se inicia la lista con precios $zi$. Su $V_z$ inicial vale a lo sumo $C\sqrt R$ restando una altura corregida de media cero. La pérdida de filas sólo disminuye $V_z$, y una ganancia en una marca sigue acotada por $j_z$. Tras una parada previa a la extinción, el incremento futuro del valor menos $j_zs$ está dominado por el de la lectura libre reiniciada. La independencia de los relojes futuros vale conjuntamente tras la parada. Se aproxima ésta por exceso en mallas diádicas, se usa independencia de incrementos en la malla y continuidad por la derecha en cada conjunto finito de coordenadas. En el horizonte restante, la probabilidad condicional de aumentar $2C(U_z(T)+\sqrt R)$ es a lo sumo $1/2$ por la maximal débil para $M^+$. Al iterar las subidas, cada exceso cuesta a lo sumo $j_z$. Jensen da $V_z(A)\ge\max_i(A_i-zi)$. Esto produce la cola exponencial de franja 16–23, sin restricción sobre la velocidad de la franja en $[0,1]$.

Para fijar el inicio se invierte la lista de cobros y se niega la fila. El primer cobro original está en la fila inicial o una más adelante, el último en la fila final. Entre cobros, la posición reflejada difiere de la fila negada en a lo sumo una unidad. Se completan posibles cobros verticales, sólo favorables, y se paga $|z|$ por el precio. Se incluye la vertical vacía. Si el corte variable deja una marca en la punta abierta, se prolonga por tiempo arbitrariamente pequeño, con holgura de una fila, o se toma la cara lateral correspondiente. El borde de tiempo fijo carece de marcas casi seguramente. Esto verifica oscilacion 53–57 y franja 56.

**Salir y volver, III.81.** Para $0<h\le1$ tomamos $w_h=v'(r+h)-v'(r-h)$, $b=h^{-1}+hTw_h$, $U=\max(b,U_r(T),U_{r-h}(T),U_{r+h}(T))$ y $R=U/h$. Aquí $R$ no designa aún $h^{-2}$. Se tiene $\sqrt R\le U$ y $R\ge Tw_h$. Fijados duración $t\le T$ y destino, en una corona de desvío máximo $[sR,2sR]$ se corta en el máximo absoluto, admitiendo ambos lados de un salto. Para el sufijo de duración $u$ se elige $z=r\pm h$ del signo de $\Delta i-c_ru$. Entonces
$$
 Z_r=Z_z-(z-r)(\Delta i-c_ru)+u[v(z)-v(r)-(z-r)c_r]
 \le Z_z-sU+hTw_h .
$$
El prefijo a precio $r$ y los dos sufijos se dominan por tres máximos positivos con cola exponencial en unidades $C\sqrt s\,U$, pues se restringen a una franja determinista de radio $2sR$. El error de entrada desde la fila característica tiene máximo de norma $p$ a lo sumo $C_p\sqrt{sR}$. Para $s\ge8a$, $a\ge1$, si el camino con entrada alcanza $-aU$, alguno de los tres términos agregados (prefijo, mayor de los sufijos, oscilación) supera $sU/8$. La suma en $s=8a\,2^j$ cuesta $C_q a^{-q}$ tomando $p>2q$ y, sin entrada, $Ce^{-d\sqrt a}$. La corona central da igualmente la cola derecha de $X_r(t)$.

Sea $W_y$ el máximo de precio sin entrada a destino $y$ en la franja central de radio $8aR$. Por $\mathbb P(X<-aU/4)\le4/a$, el control de salida y el error de entrada, $\mathbb P(W_y<-aU/2)\le C/a$. En $m_0>q$ traslaciones enteras separadas por $\lceil32aR\rceil$ los $W_y$ son independientes por disjunción de los conjuntos de filas y tiempos que contienen las marcas cobrables. En una sola evolución las diferencias de los $X$ se pagan por dos incrementos espaciales en distancias $O_{m_0}(aR)$. Salvo probabilidad $C_q a^{-q}$, esas diferencias y los errores de entrada de cada franja cuestan individualmente a lo sumo $aU/8$. Si $X<-aU$ en la primera fila, necesariamente todos los $W_y<-aU/2$ salvo la excepción, pues $X_y\ge W_y-\sup|S|$. La cota resultante $C_q a^{-q}+(C/a)^{m_0}$ y la cola derecha implican
$$
 \sup_{t\le T}\|X_r(t)\|_p\le C_p U
$$
por integración a $q>p$. El valor $-\infty$ de $W_y$ es admisible en toda la cuenta.

Si $U/b\to\infty$ a lo largo de una sucesión, $\sqrt R/U=(hU)^{-1/2}\to0$. Para $a$ fijo, dos de esas réplicas y sus tránsitos cumplen $\|X_1-X_2\|_2/U=o(1)$. En cada réplica $|X_y-W_y|$ se paga por la oscilación de entrada salvo coste $C_q a^{-q}$, usando también la cola izquierda. Truncando las variables divididas por $U$ a $[-D,D]$, el límite superior de la norma dos de la diferencia de las dos réplicas truncadas es $\le C_q D a^{-q/2}$. Su cuadrado es dos veces la varianza de una réplica truncada. Comparar otra vez con el tránsito da la misma cota para su desviación estándar truncada. Primero se manda $a$ a infinito, luego $D$ a infinito usando la cuarta norma uniforme. Como los tránsitos están centrados, $\mathbb E|X_r(t)|/U\to0$ para **toda elección determinista** de $t\le T$. Esto alcanza el supremo de las medias por aproximación y $1/U\to0$. El fallo de
$$
 U_r(T)\le C_\epsilon b+\epsilon\max_\pm U_{r\pm h}(T)
$$
daría $U_r(T)/b\to\infty$ y $U_r(T)/U$ separado de cero. Así queda verificada (Retroaccion).

## 3. Paso variable y prueba independiente de (Momentos-E) bajo (CU)

Para $h$ suficientemente pequeño y $|z-r|\le h/2$, aplico (Retroaccion) en $z$ con paso $(h-|z-r|)/2$ y $\epsilon=1/4$. Al seguir el vecino con $U$ mayor, tras $l$ pasos la distancia al borde de $[r-h,r+h]$ es al menos $2^{-l-1}h$. Cada nuevo ancho de velocidad está acotado por $w_h(r)$ por inclusión. Con $B=h^{-1}$,
$$
 U_z(T)\le C\sum_{l=0}^{m-1}4^{-l}(2^lB+hTw_h(r))
      +4^{-m}\sup_{u\in[r-h,r+h]}U_u(T).
$$
El último supremo es $\le C(1+T)$ por los primeros momentos y la positividad de la corriente. Se manda $m\to\infty$ a $h,T$ fijos, antes de tomar sucesiones. Resulta (LocalExacto). Usando ahora paso $h/4$ para $|z-r|\le h/4$, los dos vecinos pertenecen a la mitad central. Así, si $Tw_h\le D B^2$ con $D$ fijo, el $U$ de las réplicas es $\le C_D B$ y el radio allí es $\le C_D B^2$. Quedan los momentos y la localización de inmovilidad 20–29. La uniformidad es para cada duración determinista en el rango, con probabilidad de salida $\le C_{D,q}a^{-q}$ de radio $aB^2$ para todos los óptimos de un destino fijo. No se toma un supremo aleatorio de los tránsitos en todas las duraciones.

**Bajo (CU) concedida.** Basta la cota superior $w_h(z)\le2\Gamma h$ en una ampliación. Para duración $w\ge0$ elijo $h=h_* (1+w)^{-1/3}$ con $h_*$ fijo pequeño por el margen. Entonces $ww_h(z)/B^2\le2\Gamma h_*^3$ y $B=h_*^{-1}(1+w)^{1/3}$. Por lo ya demostrado y la estimación espacial inicial, para $s,i,j$ deterministas, $m=\lfloor c_z w\rfloor$,
$$
 \begin{aligned}
 \|h_j^z(s)-h_i^z(s)+z(j-i)\|_p&\le C_p\sqrt{|j-i|},\\
 \|h_{i+m}^z(s+w)-h_i^z(s)+zm-j_z w\|_p&\le C_p(1+w)^{1/3}.
 \end{aligned}
$$
Es exactamente [Momentos-E](../prueba/60_compacidad.md), líneas 5–14, en la misma evolución ordinaria, con cualquier ancla y las ampliaciones compactas requeridas. Para el segundo miembro se traslada el origen y se usa el equilibrio al corte $s$ independiente del futuro. Redondear una fila más cuesta $C_p$. Esta rama acaba aquí y no depende de duplicación, del piso de fluctuación, de (IB) ni de los tomos I–II.

## 4. Control de la ruta opcional de III.81 §4 y III.82

El §3 anterior implica (AnchuraLocal) porque $\overline w_h(r)\ge w_h(r)$. En la prueba a paso constante, la pendiente $r+kh$ recibe peso total $\le\sum_{l\ge|k|}4^{-l}$. El resto $\le C4^{-\lfloor d/h\rfloor}(1+T)$ se absorbe uniformemente en $T$ pues (MedioApoyo), difusivo 83–89, da $hw_h\gtrsim h^3$. La iteración a paso variable evita incluso este último uso.

Revisé también el argumento original de potencia_v, que da una estimación absoluta de Hölder para $v'$.

1. **Líneas 13–52.** Si no hay exponente positivo, la función $m(s)=\max_K w_s$ verifica $\sup_{s>0}m(s)s^{-\alpha}=\infty$ para todo $\alpha>0$ usando puntos medios. Con la extensión constante de $v'$ el máximo para $s$ por encima de un corte es alcanzado. Si el valor supera $i$ para $\alpha_i\downarrow0$ con $\alpha_i<1/2$, el radio elegido $s_i$ tiende a cero pues $m\le1$. En $r_i$ maximizador, $w=w_{s_i}(r_i)$, $h=\eta_i s_i$ como en línea 26, se tiene $w_{Ah}(r_i)/w\to1$ para cada $A\ge1$ fijo. Para $e=v'(r_i+\xi s_i)$, $\xi=\pm1$, la parte positiva de $v(r_i+\xi Ah)-j_{r_i}-\xi Ahe$ es a lo sumo $Ah(w_{Ah}-w)$. El defecto de la tangente en $e$ es a lo sumo $s_iw$. A $T=h^{-2}/w$, $B=1/h$, $R=B^2$, la suma de anchuras desplazadas en línea 49 dividida por $w$ tiene límite superior $\le3$ por dominación por $C_A 2^{-|k|}\sqrt{1+|k|}$. Más directamente se usa §3 en cada $|z-r_i|\le Ah$ con $w_h(z)\le w_{(A+1)h}(r_i)$. Da $U_z(T)\le CB$ con constante independiente de $A$ desde un índice dependiente de $A$.
2. **Líneas 55–96.** En la losa $k$ el supremo $Y_{kn}$ de las cuatro pruebas divididas por $Bl^{3/4}$ tiene cola exponencial por $\sum_{l\ge1}Ce^{-d x l^{1/4}}$ para $x\ge1$. Para listas de variación $\le qN$, la probabilidad de $m$ excedencias de $x$ se acota por $[Cq(N/m)^2e^{-dx}]^m$ contando sólo los tiempos excedidos y los incrementos enteros entre ellos desde cero. A lista fija hay independencia temporal. Con $x=C_2\log(2+q)+u$, $m=\lceil Ne^{-du/4}\rceil$ el corchete queda $\le(2q)^{-1}e^{-du/2}$, sumable en $q$ diádico y $u\ge0$ entero. El límite en $N$ es cero por dominación. Sumar niveles da $\sum Y_{kn_k}^4\le CN\log^4(2+q)$ simultáneamente. Al cortar cada losa en el máximo desvío, los avances menos $e$ por la duración suman en módulo al menos $RNQ$, mientras su suma algebraica tiene módulo $\le1$. En el signo favorable aportan al menos $(RNQ-1)/2$. Los centros redondeados tienen variación $\le(1+Q)N$. Hölder con $\sum l_k\le(3+Q)N$ da
   $$
    Z/(NB)\le C(1+Q)^{3/4}\log(3+Q)-A(Q-1/(RN))/2+o_i(1)A.
   $$
   Para $Q\ge\mu$ fijo el cociente del primer término por $Q$ está acotado. Se fija $A$ grande, luego $i$ grande, por último $N\to\infty$. (PuenteForma) a $i$ fijo da algún camino de precio $\ge-2s_iwNT$ con probabilidad tendiente a uno, incluyendo el redondeo por continuidad de $g$. Como $s_iwT/B=s_i/h\to0$, ese camino tiene $Q<\mu$.
3. **Líneas 99–123.** El tránsito entre los extremos aproximados de la recta tiene segunda norma $CB$ por §3 y el error espacial $\le R+2$ respecto de la característica. Su media cero y la segunda norma dan por la desigualdad unilateral de segundo momento una probabilidad $\ge d_\epsilon>0$ de no superar $\epsilon B/2$. Las oscilaciones de ambos extremos en radio $\gamma R+2$ cuestan $C(\sqrt\gamma B+1)$ en media. A $\gamma$ pequeño fijo todas las $\lfloor c\gamma/\delta\rfloor$ copias disjuntas de radio $2\delta R$ fallan a nivel $\epsilon B$ con probabilidad $\ge d_\epsilon/2$. Las copias son iid por traslación entera. Cada éxito cuesta por tanto $O_{\epsilon,\gamma}(\delta)$ en probabilidad. La cola exponencial uniforme de III.80 da la convergencia del momento exponencial pequeño en (TiraPotencia).

   Si algún centro fallase a precio $-\epsilon B$ con probabilidad $\ge p>0$, todo centro con radio reducido a $2\eta R$, $4\eta<\delta$, falla con probabilidad al menos $p$ por traslación entera y holgura. El cambio de centro a paso $\eta R$ sólo cuando se supera dicho paso cuesta a lo sumo tres veces la variación acumulada desde el cambio anterior, pues ésta fue al menos medio paso. Para $d=\lfloor3\mu N/\eta\rfloor$ hay $\le2^d\binom{N+d}d$ listas por signos y composiciones. El logaritmo por losa tiende a cero con $\mu/\eta$ tras $N\to\infty$. Para lista fija la probabilidad de menos de $pN/2$ fallos está acotada por $[e^{tp/2}(1-p+pe^{-t})]^N$ para $t>0$ pequeño. El momento exponencial anterior, elegido con logaritmo $\le\lambda\epsilon p/32$, hace que la suma de ganancias positivas supere $\epsilon p NB/16$ con probabilidad $\le e^{-\lambda\epsilon p N/32}$. Se toma $\eta$ pequeña y luego $\mu$ aún menor para unir sobre listas. El aporte de las losas con $D_k>\eta$ es $\le C(\mu/\eta)^{3/4}NB$ por el cuarto momento simultáneo anterior. Esto absorbe incluso un conjunto aleatorio de excepciones. Con al menos $pN/4$ fallos restantes el precio total es $\le-\epsilon p NB/8$, incompatible con el punto 2. Se elige $A$ después de $\mu$.
4. **Líneas 125–137.** En cada velocidad extrema hay pues camino de pérdida $\le\epsilon B$ y errores transversales $\le\delta R+1$ con probabilidad tendiente a uno. Las dos oscilaciones espaciales, Cauchy–Schwarz en el fallo y el centrado llevan a $\limsup_i\mathbb E|X_e|/B\le2\epsilon+C\sqrt\delta$. Al restar con destino común se anularía en unidades $B$ la primera norma de un incremento de longitud $R+O(1)$, contra §1. No se exige independencia de los dos tránsitos.

La demostración mínima puede suprimir esta rama completa y obtener (PotenciaV) de (RadiosRelativos) con radio mayor fijo.

## 5. Inmovilidad sin comparar aún $w_{2h}$ con $w_h$

Sea una sucesión $r=r_i\in K$, $h=h_i\downarrow0$, $B=h^{-1}$, $R=B^2$, $T=T_i>0$, $Tw_h/R\to0$. Es crucial que $NTw_h/R\le1$ **para cada $N$ fijo, desde un índice dependiente de $N$**.

**Líneas 32–43.** Si para $\delta,\epsilon$ fijos fallara con probabilidad $\ge p>0$ la búsqueda de precio $\ge-\epsilon B$ desde origen libre a la celda de radio $\delta R$ en $m=\lfloor c_rT\rfloor$, se cubre en cada losa la sección final del tubo $|i(u)-c_ru|\le DR$ por $k=k(D,\delta)$ traslaciones enteras. La ausencia simultánea cuesta al menos $p^k$ por asociación de eventos decrecientes. Agregar marcas conserva los caminos y sólo aumenta los cobros. Puede primero restringirse el origen a un intervalo finito y luego agotarse la recta. Las ausencias de distintas losas son independientes.

Por §3 a duración $NT$, con probabilidad al menos $9/10$ un óptimo ordinario a $\lfloor c_rNT\rfloor$ queda en el tubo y tiene precio sin entrada $\ge-DB$. Se elige $D$ fijo grande usando la oscilación inicial de tamaño $C\sqrt D B$ y el tránsito de tamaño $CB$. Por §2 y (LocalExacto) hay $D'$ fijo con probabilidad al menos $9/10$ de que todo prefijo desde el tiempo inicial y sufijo hasta el final dentro del tubo cuesten por arriba $\le D'B$. Ni $D$ ni $D'$ dependen de $N$. Fíjese $M\epsilon>D+2D'$ y luego $N$ tan grande que $1-(1-p^{kM})^{\lfloor N/M\rfloor}>1/2$. En la intersección de los tres sucesos habría $M$ losas consecutivas que fuerzan precio total $\le(2D'-M\epsilon)B<-DB$. Así se prueba (CasiGratis), incluso si $T$ no crece.

**Líneas 46–82.** Una diagonalización lenta da radios $\delta_iR$ y tolerancias $\delta_i B$ con $\delta_i\downarrow0$ y fallo $o(1)$. Elijo un testigo por los relojes, con origen $D_i$ relativo al centro desplazado en $-m$, y asigno $D_i=0$ en fallo. Las búsquedas en $k$ losas desde el centro $km$ hacia el pasado producen $x_0=\sum_{l=1}^k D_{i,l}$ con sumandos iid, por independencia de la losa de todas las posteriores y equivariancia por traslación entera. También la lista de éxitos e $x_0$ son independientes de la entrada a tiempo cero. Se usa una sola dinámica estacionaria.

En el éxito conjunto $E_k$, aplicar la desigualdad variacional en cada pieza y corregir el desajuste al final de cada una da
$$
 S_r(x_0)^+\le (X^{(k)})^++k\delta_i B+\sum_{l=1}^k O_l ,
$$
donde $X^{(k)}=h_{km}(kT)-h_0(0)+rkm-j_rkT$. El centro de $O_l$ sólo usa losas posteriores al corte $lT$, por lo cual su media sin condicionar es $\le C(\sqrt{\delta_i}B+1)$. La norma dos del tránsito es $\le CB+C\sqrt{k}$ por redondeo. Por el piso de §1 a $A=0$ y la independencia del perfil inicial, condicionando sólo el término izquierdo,
$$
 \limsup_i\mathbb E[\sqrt{|x_0|/R}\,\mathbf1_{E_k}]\le C
$$
con la misma constante para todo $k$ fijo. Los desplazamientos pequeños cuestan $O(1/B)$ y no se estima $S_r(x_0)$ en el fallo.

Con $k=1$ hay ajuste de $D_i/R$. Si una subsucesión converge a $D$, la convergencia de leyes producto y el test $\min(M,\sqrt{|\sum u_l|})$ permiten eliminar $E_k$ pagando $M\,o(1)$ y luego mandar $M$ a infinito. Así $\mathbb E\sqrt{|\sum_{l=1}^k D_l|}\le C$ para copias iid y todo $k$. Por $|e^{ix}-1|\le2\sqrt{|x|}$ se tiene $|\phi_D(u)^k-1|\le2C\sqrt{|u|}$. Para $u$ pequeño el módulo de $\phi_D(u)$ debe ser uno, pues de ser menor sus potencias tenderían a cero. Tomando una sucesión de esos $u$ hacia cero, $e^{iuD}$ es constante casi seguramente para cada uno, lo que fuerza $D$ constante. El ajuste de las sumas la fuerza cero. Esto prueba la convergencia en probabilidad reclamada, sin suponer momentos del desplazamiento en los fallos.

**Líneas 85–119.** Para cualquier sucesión determinista $|z-r|\le h/4$ el mismo testigo tiene precio a $z$ al menos $-o_{\mathbb P}(B)$, pues el error de desplazamiento es $o_{\mathbb P}(R)$, $hR=B$ y $Thw_h=o(B)$. Las puntas quedan a $o_{\mathbb P}(R)$ de las de la característica a $z$. Los errores espaciales se controlan en radios deterministas $\gamma R+2$ dejando $\gamma\downarrow0$ después de $i\to\infty$. La parte negativa de $X_z(T)/B$ tiende a cero en probabilidad y en media por la segunda norma de §3. Su media cero da $\|X_z(T)\|_1=o(B)$.

Con la lista de precio $zi$ en una celda determinista de radio $o(R)$, $V_z(A)=o(B)$ y $\mathbb E|M_T|\le\mathbb E|X_z(T)|+o(B)$ por la resta del §2. Doob sin recortar el soporte y la inversión dan simultaneidad sobre todos los prefijos o sufijos anclados en esa celda a un extremo temporal fijo. Se eligen celdas deterministas de ese orden que contengan las puntas del testigo con alta probabilidad. A precio $r$ ambos trozos tienen cota superior $o_{\mathbb P}(B)$ y su suma es $\ge-\delta_iB$, así que tienen también la cota inferior correspondiente. Para los prefijos a $r\pm h/4$ se obtiene
$$
 (h/4)\sup_{u\le T}|\Delta i(u)-c_ru|
 \le o_{\mathbb P}(B)+hTw_h .
$$
Sólo se unen tres pendientes. Existe por tanto $\eta_i\downarrow0$ con $\eta_iR\ge2$ tal que con probabilidad tendiente a uno existe barrera en $|i(u)-c_ru|\le\eta_iR$ con ambos precios en $[-B,B]$ para cada corte. El testigo usado para probarlo puede mirar fuera del tubo. El **evento de existencia** se comprueba dentro de él, enumerando trayectorias entre las marcas de la región acotada, con los dos límites de cada salto.

**Líneas 121–129.** Una conexión a precio $\ge-LB$ entre celdas de radio $o(R)$ con separación transversal asintótica $dR$, $0<d<\infty$, trasladada al destino $m$, daría $X_r(T)\ge S_r(x)-LB-o_{\mathbb P}(B)$ con $|x|/R\to d$ y $x$ determinista. Se pueden incluir redondeos en los radios. Por §1, el suceso $S_r(x)>(L+1)B$ tiene probabilidad separada de cero. Este suceso, a diferencia del control de la oscilación final, es independiente de la existencia de la conexión. Restando después la probabilidad de errores $\ge B/2$ se contradice $\|X_r(T)\|_1=o(B)$ si la conexión tiene probabilidad separada de cero. Queda (CruceCostoso) para ambos signos.

## 6. Cuenta de barreras y contradicción de III.84

**Líneas 13–44.** Para $a_n=n\lceil R\rceil$ y radio $2\eta_iR$, sea $Y_n$ el máximo positivo de $Z_r/B$ de duración completa a la celda final de centro $a_n+m$. Para desvío entre $sR$ y $2sR$ del eje que parte de $a_n$, el desplazamiento del sufijo difiere del previsto en al menos $(s-2)R$ a índices grandes. El precio $r\pm h/4$ descuenta $(s-2)B/4-hTw_h$. Los tres máximos de franja en unidades $\sqrt{s}B$ tienen cola exponencial uniforme por §3. Sumando en $s=A2^j$ se obtiene $C_L e^{-d_L\sqrt A}$ para la salida de radio $AR$ con precio $\ge-LB$, tomando $A$ grande según $L$. Dentro de la franja central se usa el precio $r$ y fuera basta la cota anterior con $L=1$, dando $\mathbb P(Y_n>A)\le Ce^{-d\sqrt A}$ sin dependencia de $L$. No hay unión sobre las filas de llegada.

En cada lado $\sigma=\pm1$, para $n=\sigma(2l+1)$ y $n'=\sigma(2l+2)$, sea $G_l$ el indicador de ambas barreras y de ausencia de conexión de precio $\ge-LB$ desde la celda inicial $n'$ a la final $n$. Las barreras caben en las celdas por $\eta_iR\ge2$. Por §5, $\inf_{l,\sigma}\mathbb E G_l\to1$ a $L$ fijo por traslación y separación $\lceil R\rceil/R\to1$. Sea $V_l=Y_n+Y_{n'}+4-LG_l$. Al restringir todas las búsquedas a la unión de los dos tubos de radio $AR$ resulta $V_l(A)$, idéntica salvo el fallo de localización de una llegada positiva o de una conexión de precio $\ge-LB$. Por Hölder y la cola de los $Y$,
$$
 \|V_l-V_l(A)\|_p\le C_{L,p}e^{-d_{L,p}\sqrt A}.
$$
Las diferencias de radios $2A,A$ son independientes dentro de cada clase módulo $\lceil8A+8\rceil$, por disjunción de regiones espacio-temporales deterministas. Para $p$ par, la expansión del momento de una suma de $k$ variables centradas independientes de norma $p$ a lo sumo $b$ contiene a lo sumo $C_pk^{p/2}$ términos no nulos, sin índices solitarios. Cada término cuesta $\le b^p$. Esto reemplaza la cita de Khintchine y cubre todo $p$ por aumento al siguiente par. La triangular sobre clases cuesta a lo sumo $C(A+1)\sqrt k$ por unidad de norma. Sumando el radio inicial $4$ y las diferencias diádicas se obtiene (SumarCeldas), pues $\sum_{j\ge2}2^j e^{-d2^{j/2}}<\infty$. Las variables originales no son independientes.

**Líneas 46–74.** Para $x\ne0$ tómese $\sigma=\operatorname{sign}x$ y $k=\max(0,\lfloor(|x|/\lceil R\rceil-1)/2\rfloor)$. Si $k\ge1$, $|x|\ge(2k+1)\lceil R\rceil$. Toda trayectoria de $x$ a $m$ debe tocar las barreras de las parejas buenas de $l<k$, desde la más lejana a la más cercana. Sus tubos son disjuntos para $i$ grande y los saltos son de una fila. Las marcas de filas distintas no son simultáneas casi seguramente. Se elige la posición posterior al salto de encuentro. El prefijo cobra esa marca y el sufijo empieza con la punta abierta. En particular se puede cambiar de trayectoria sin omitir ni duplicar un cobro.

Si hay $p_0>0$ parejas buenas, se completa cada tramo entre encuentros a duración $T$ con prefijo y sufijo de sus barreras. En unidades $B$ un tramo interno de pareja cuesta por arriba $2-L$ por la ausencia de conexión. Entre dos parejas cuesta $2+Y_j$ con $j$ la barrera de llegada. Al comienzo se paga $1+Y_j$ y al final $1+Y_0$. El costo constante total es $2p_0+2(p_0-1)+2=4p_0$, cada $Y_j$ se usa a lo sumo una vez. Con cero parejas basta $Y_0$. Las parejas descartadas aportan cantidades no negativas. Así simultáneamente
$$
 Z_r/B\le Y_0+\sum_{l<k}V_l .
$$
Se elige $L$ grande fijo usando la media uniformemente acotada de $Y_n$ y después $i$ grande, de modo que $\mathbb EV_l\le-40$ en ambos signos. Para $D_k=\sum_{l<k}(V_l-\mathbb EV_l)$ se tiene $\mathbb E(D_k-10k)^+\le C k^{-2}$ usando orden seis. Sumando sobre $k\ge1$ y ambos signos y agregando $Y_0$ se obtiene una variable integrable uniforme que domina $Z_r/B+30k$. Como $|x|/R\le4k+6$, agregar 36 da
$$
 Z_r/B\le F-6|x|/R,\qquad \sup_i\mathbb EF<\infty
$$
desde el índice indicado, incluido $x=0$. No se condiciona en los tiempos de encuentro.

**Líneas 76–94.** Para $z=r\pm3h$ uso sólo la estimación espacial de §1 en $z$. En $2^jR\le|x|\le2^{j+1}R$ la esperanza del exceso positivo de $S_z(x)/B-|x|/R$ maximizado cuesta $C_p2^{j(1-p/2)}$ por Markov integrado a $p>2$. En el centro basta primera norma. La media exacta del máximo con entrada independiente da, puesto que $|z-r||x|/B=3|x|/R$,
$$
 T(v(z)-v(r))-(z-r)m
 =\mathbb E\max_{x,\pi:x\to m}[S_z(x)+Z_r(\pi)-(z-r)x]\le CB .
$$
En la suma de ambos signos se cancela el redondeo. La identidad integral de la diferencia segunda implica
$$
 hTw_{2h}(r)\le T\int_0^{3h}w_u(r)\,du\le2CB .
$$
Si fallase la cota de duplicación local uniforme habría $r_i\in K$ y $h_i\downarrow0$ con $w_{2h_i}/w_{h_i}\to\infty$. Ambos anchos son positivos. A $T_i=R_i/\sqrt{w_{h_i}w_{2h_i}}$ vale $T_iw_{h_i}/R_i\to0$ pero $T_iw_{2h_i}/R_i\to\infty$, contradicción. El índice a partir del cual funcionan las barreras puede depender de la sucesión. Es suficiente una cota finita a lo largo de esa misma sucesión.

## 7. III.85 y alcance final

En escalas 7–25, si $D$ es la constante de duplicación sobre la ampliación, un intervalo adyacente de igual longitud cabe en el de radio cuádruple con centro en el primero. Las masas se comparan por $D^2$ en ambos sentidos. Las dos mitades exteriores dan $w_{2h}\ge(1+D^{-2})w_h$. Iterar ambas desigualdades y redondear $H/h$ entre diádicos produce (RadiosRelativos) con $0<\alpha<1<\beta$ disminuyendo el exponente inferior y aumentando el superior si hace falta. Cada semiancho es comparable al total. Integrar sobre $[h/2,h]$ da el piso de (Precio). Para $|z-r|\le AH$ se usan inclusiones con radio $(1+A)H$ en ambos sentidos. Aplicar la cota relativa inferior en $z=r\pm ah$ entre $h$ y $ah$, y luego la comparación de centros a radio $ah$, da (PrecioVecino).

En escalas 27–45, $t_r(B)=B^2/w_{1/B}(r)$ es continua estrictamente creciente. Para $B_2\ge B_1$ su razón de tiempos queda entre constantes por $(B_2/B_1)^{2+\alpha}$ y $(B_2/B_1)^{2+\beta}$. Al invertir salen $\theta=1/(2+\beta)$ y $\Theta=1/(2+\alpha)<1/2$. El tiempo inicial de la inversa está acotado uniformemente porque $\min_K w_{h_0}>0$. La extensión constante cuesta factores fijos para $1\le s\le t$. Así $R_t=B_t^2=o(t)$ uniformemente y el cambio de centro $\le A/B_t$ compara primero tiempos a $B_t$ fijo y después alturas por (Reloj).

Para escalas 53–63 se tiene $Thw_h\le B$ con $h=1/B_T$, incluso en la extensión a tiempos cortos. Por eso el primer cálculo de §6 sigue funcionando, ahora con desvío del sufijo $\ge(s-C_A)R$. Con origen en vez de destino fijo se cambia el precio en el prefijo. Para celdas a distancia de índices $d$, si $l\ge2kd$ el precio exigido es al menos $lB/2$. Si $l<2kd$, un camino que lo alcance tiene precio $\ge-kdB$ y desvío $\ge(d-O(1))R$. Para $k$ bastante pequeño el control de desvío a nivel $kd$ lo excluye salvo costo $Ce^{-d_0\sqrt{l+d}}$. Los niveles e índices acotados se absorben por la constante. Esto prueba (CeldaPrevia). El precio de los óptimos de equilibrio se controla por el tránsito menos la oscilación de entrada en el radio localizado, de norma $C_q\sqrt l B$. El costo de fallo es de todo orden por §3 y Markov. Aquí tampoco hacen falta estimaciones del tomo I.

**Dictamen.** No encontré una implicación falsa en este bloque. La ruta mínima usa III.80, III.81 §§1–3, III.83, III.84 y III.85. No deduce aún $w_h\asymp h$ ni continuidad o positividad de $v''$. Por ejemplo, la medida $|x|\,dx$ tiene masas duplicantes en intervalos y masa $h^2$ en $[-h,h]$. Basta para duplicación observar que la masa de un intervalo de radio $h$ y centro $x$ es comparable a $h(|x|+h)$. La etapa de recuperar la derivada sigue siendo necesaria.

## 8. Control externo y versiones

Los seis capítulos carecen de enlaces bibliográficos externos directos. Contrasté el 14 de diciembre de 2026 las herramientas probabilísticas no elementales usadas aquí.

* La asociación para funciones decrecientes acotadas de una configuración de Poisson es [Last y Penrose, Lectures on the Poisson Process, teorema 20.4](https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf#page=229) tomando vacío el conjunto de crecimiento. Se itera con el producto de los indicadores previos.
* La desigualdad maximal en primera norma usada para la martingala de lista es [Watkins, Stochastic Processes in Continuous Time, proposición 3.39(1)](https://public.econ.duke.edu/~get/browse/courses/883/Spr16/COURSE-MATERIALS/Z_Papers/notesc.pdf#page=27). Las trayectorias son continuas por la derecha con límites laterales. La extinción sólo afecta la comparación con la lista recortada.
* [Berestycki y Sousi, Applied Probability, teorema 1.5](https://www.statslab.cam.ac.uk/~ps422/notes-new2015.pdf#page=7) enuncia Markov fuerte para un reloj. La extensión conjunta necesaria está justificada en §2 por aproximación de paradas. En §§1, 4 y 6 se dieron directamente las cuentas que reemplazan Portmanteau, Chernoff y Khintchine respectivamente.

Las fechas de archivo son locales de Santiago. Los seis capítulos y los insumos están en la carpeta de forma salvo el índice y el enunciado de compacidad ya enlazados.

| Archivo | Modificación local | SHA-256 |
|---|---|---|
| `franja.md` | 2026-12-13 22:39:32 | `6fa9b74269415414efc0118a44d5b53937cad982ddca3f582312f97d89df32ee` |
| `replicas.md` | 2026-12-13 22:41:07 | `65cd418ae477337b412155dfa4acbc915cbba5fe1d3026b0cc6947c3472d8b88` |
| `potencia_v.md` | 2026-12-13 22:44:18 | `b084356abe480c047822bfee72a0b4d0354b42341a762ab45d6639c2bfbdde03` |
| `inmovilidad.md` | 2026-12-13 22:51:55 | `d9eb4e8520842e303bfc252b1388734eafbe1e9fe75d877deb9e0e3e0d0aee14` |
| `duplicacion.md` | 2026-12-13 22:54:34 | `2c7b97dfb999043d877f12d29fce679ff15aea1611e9f758a37e0c8a4d87ef15` |
| `escalas.md` | 2026-12-13 22:55:34 | `f3f338a66790d4be63cc30ea566f0068fe909527ae7b410b98ca7f784c8aa356` |
| `manuscrito_forma.md` | 2026-12-13 23:42:17 | `1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25` |
| `cruces.md` | 2026-12-13 23:32:23 | `b68013866c326de8aee7209313d37967431cc92bb47b96c2dedaa0f373643921` |
| `concavidad.md` | 2026-12-13 21:35:25 | `7b5e62a65e7d22d60dff61b10090cb2f044010bd18132c456eb951b4440e53fa` |
| `limite_colas.md` | 2026-12-13 21:30:53 | `e0074de208a575f187541ca9c281b07faec482e9d14d45867b2c9268817abcbb` |
| `conectores.md` | 2026-12-13 21:34:40 | `144225f6a4723edf7619a14a86f16d6901a28bd7527dacb4a3d2417dffa21312` |
| `oscilacion.md` | 2026-12-13 23:40:06 | `c702a48ce313680973ab22f3015a99b6e36dacc84375eaf49370244e21234610` |
| `difusivo.md` | 2026-12-13 22:41:07 | `028a437bd4957c861413b60c2eaac9fac04aceb9a63b2465d9a9bf82b46c0bff` |
| `velocidades.md` | 2026-12-13 21:37:23 | `84b7c961c0f01467bec80e5426b58297a1137100392dfe41391d0b7b24ea7577` |
| `estirado.md` | 2026-12-13 22:30:18 | `5ff40caeb6be3b3d4e3f611a10861ee24e32fc3047785a103b59d402403406b7` |
| `60_compacidad.md` | 2026-12-14 18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
