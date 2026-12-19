# Revisión adversarial de [47] y de la variante elemental de [44]

**13 de diciembre de 2026.**

* **Dictamen favorable a [47](47_perfiles_y_compactos.md)**, SHA256 a28aa6683f4bc7911a6809ff49d47e9888d42c6b0f191e2a94da36c08ea48df2, bajo las entradas de su §1 para (1) y además (B) a altura actual para (2). El acoplamiento es para un perfil por vez. En §3 doy una construcción medible en el perfil de entrada que también permite condicionar en datos independientes de la franja.
* **Dictamen favorable a [revisión de 44, §§6–7](revision_44.md)**, SHA256 4c33b0663d52c366d0cbb80377a544b57442febf56437d81da1e043b6d643d01. La variante elimina los insumos probabilísticos de [08] y [25] para los resultados necesarios de [44]–[46]. En §6 indico el reemplazo en los tamaños menores que $m_0$ de [46]. No se recupera la cota numérica original de pérdida de visitas $C\ell^{1/50}$, que tampoco se necesita.

## 1. Un corte en cada extremo y el centro de la franja

Para el primer dictamen tomo [45, (2)](45_momentos_por_franjas.md) y [46, (4)](46_tubos_y_cortes.md) con las hipótesis de [45, §1]. Sólo se utilizan los casos $i=0$ o $j=m$ de la segunda cota. En ambos la uniformidad en las dos puntas es esencial. Las constantes pueden depender del compacto fijo y de $\chi$. Para la referencia y las alturas de la base tomo las entradas de [44, §§3–4](44_base_de_la_induccion.md), en particular la convergencia browniana en compactos.

Primero se fija $0<t<1/4$, luego se toma $\ell$ grande. Con $m>m_b$, $l=\lfloor tm\rfloor$ y $\tau=l/m$ se tiene uniformemente
$$
 m_0\le l\le\lfloor m/2\rfloor,\qquad
 t/2\le\tau\le t,\qquad d_{**}/m=o(t).
$$
El primer hecho usa $m_b/m_0\to\infty$. También $\lambda\in J_l$ por encaje. En las unidades de [46, §5] sea $z$ la coordenada del corte a $l$ filas de la salida. Se tiene $z_m=y$ y la posición interpolada del corte es $y+\tau(x-y)$. Por [46, (4)], en $Z'\le t^{-\chi}$,
$$
 |z-y|\le C\tau+C t^{-\chi}
                  (\tau+d_{**}/m)^{2/3-\chi}\le C't^{2/3-2\chi}.
$$
La excepción cuesta $C_q t^q$ tomando un momento de orden al menos $q/\chi$. La cota vale simultáneamente para todos los óptimos en el compacto. Para la entrada se usa el corte tras las primeras $l$ filas y el centro $x+\tau(y-x)$.

Si $|y'-y|\le t^{2/3}$, el corte anterior y las dos salidas, trasladados por un mismo punto de malla a distancia $\le t^{2/3}$ de $y$, quedan en una ventana de tamaño $C t^{-2\chi}$ de la última pieza, porque $w_m/w_l=\tau^{-2/3}$. En tiempo físico se resta además $(m-l)\lambda$ en el origen de esa pieza. Las duraciones relativas a $\lambda l$ son $1+O(t^{-2\chi}l^{-1/3})$. Para $t$ fijo todas son comparables y esas ventanas terminan por caber en $R_e$. La viabilidad de [44, §2] es simultánea, con error que se puede hacer menor que $t^q$.

Para cada ventana determinista la norma $Y$ del error respecto de la parábola satisface $\|Y\|_b\le C_b t^{-\chi/2}$ por [45, (2)] con $\rho_0=1/4$. La unión de las $O(t^{-2/3})$ ventanas para las dos caras cuesta, al umbral $t^{-2\chi}$,
$$
 C_b t^{-2/3+3b\chi/2}.
$$
Se elige $b$ para que el exponente sea al menos $q$. La parábola en la ventana cuesta $O(t^{-4\chi})$. Ninguna cota de momentos se aplica condicionalmente en el corte ganador.

Escribamos $\widehat A,\widehat B$ para el centro elegido en la franja completa y
$$
 \widehat{\mathcal Z}_l(V)=l\widehat A+\widehat B(V-l\lambda),
 \qquad
 \widetilde Q_l=(K_l^f-\widehat{\mathcal Z}_l)/s_l .
$$
Al usar el provisional, [43, (12)](43_consistencia_de_centros.md) se aplica entre $l$ y $\lfloor m/2\rfloor$. Con el definitivo se aplica entre $l$ y $m$. Da
$$
 |\widetilde Q_l-Q_{l,\lambda}|
          \le C e_l(1+t^{-2\chi})
$$
en las ventanas indicadas. Para la modificación adicional $o(1)$ se puede probar todo con el provisional y sumar en la franja completa un error determinista $o(1)$ uniforme sobre el compacto. Esto preserva (1) en el orden de límites especificado.

Más explícitamente, al fijar una trayectoria ganadora en $(x,y)$ se conservan el primer tramo y su tiempo físico de corte. Sea $a$ el argumento local del corte y $b,b'$ los de las dos salidas en una ventana que los contiene. Por optimalidad de la restricción y [44, (2)] para los crudos en el evento viable,
$$
 D(x,y)-D(x,y')
   \le \frac{s_l}{s_m}\{\widetilde Q_l(a,b)-\widetilde Q_l(a,b')\}
   \le C t^{1/3-4\chi}.
$$
La cancelación de la primera pieza usa exactamente la aditividad de la recta del padre. No se aplicó la composición al piso en la excepción. Intercambiar las dos salidas exige el control del otro corte ganador, ya cubierto por el mismo evento. Se procede también en la entrada y se suman ambas cotas. El punto intermedio pertenece al cuadrado de trabajo. Esto prueba (1) uniformemente en los parámetros señalados en [47].

## 2. Interpolaciones y alcance de la identificación

Sean $I,J$ dos intervalos compactos fijos que contengan todas las entradas y salidas. Se incluye el caso puntual y se permite extender la entrada por $-\infty$. Al normalizar $\max f=0$, para $X=f\star D$ se tiene $\|X\|_\infty\le\|D\|_\infty$ y $\omega_X(\delta)\le\omega_D(\delta)$. Lo mismo vale para $Y=f\star P_{m,\lambda}$. Una interpolación bilineal del núcleo sobre una malla de diámetro $h$ dista de él a lo sumo $\omega_D(h)$ por convexidad de los pesos de interpolación. En una dimensión vale lo mismo con la interpolación lineal de $X$. Para $h\to0$ la diferencia tiende a cero en probabilidad por (1) y monotonía en el diámetro. La oscilación de la interpolación a distancia $\delta$ está acotada por la del original a distancia $\delta+2h$. Por [45, (2)] en un compacto y (1) se obtiene tensión en el espacio de funciones continuas con la norma uniforme. Los perfiles sin interpolar pueden tener saltos.

Para una lista finita de sitios distintos $y_i$ y umbrales $a_i$, el perfil $g(y_i)=-a_i$, igual a $-\infty$ en el resto, pertenece a [29, §1](29_varias_sustituciones.md). La prueba (B) de [39, §1](39_pruebas_de_distancia.md) se refiere entonces a $M_X=\max_i(X(y_i)-a_i)$ y $M_Y$ análogo. Se requiere el alcance uniforme en perfiles que figura en (B). Para cada $b$ y $\eta>0$ la diferencia de pruebas a umbrales $b,b+\eta$ da
$$
 \Pr(M_X>b+\eta)\le\Pr(M_Y>b)+2\varepsilon_\ell/\eta
$$
y la desigualdad recíproca, con $\varepsilon_\ell\to0$ la cota básica en el compacto común. Las interpolaciones cambian los máximos en $o_{\Pr}(1)$. En cualquier límite conjunto subsecuencial las dos leyes escalares coinciden, pasando primero por niveles comunes de continuidad y luego por continuidad de las funciones de distribución por la derecha. Así se identifica también el nivel cero, sin presuponer ausencia de átomos. Ese nivel determina la función de distribución conjunta en los sitios respectivos. Las evaluaciones en un denso determinan la ley en $C(J)$.

Por tanto la distancia de Prokhorov de las dos leyes de las interpolaciones tiende a cero. El argumento por acoplamiento y desintegración de [47, §3] es válido para cada sucesión de perfiles. En la dirección inversa se intercambian $f,g$ y las dos coordenadas, o se invierte el orden de las filas y el tiempo alrededor de $m\lambda/2$, lo que lleva $(x,y)$ a $(-y,-x)$ y conserva la duración. El piso y las puntas cerradas admiten esta operación. Una corrección afín de norma $o(1)$ en el compacto se absorbe directamente por la propiedad 1-Lipschitz del máximo en el núcleo. La conclusión concierne a la ley de una salida completa para cada entrada. No identifica las dependencias de las salidas de distintas entradas en un mismo ambiente.

## 3. Acoplamiento medible en la entrada

La última frase de [47] basta al integrar cotas uniformes condicionales. Si se quieren conservar ambientes completos en un acoplamiento de entradas aleatorias, se puede evitar una elección arbitraria de acoplamientos dependientes de $f$. Doy una construcción alternativa de (2).

Fijemos $h>0$ y una probabilidad de error $\epsilon>0$. Elijamos una malla finita $y_1,\ldots,y_n$ en $J$ tan fina que para $\ell$ grande las oscilaciones de $X,Y$ a un paso superen $h$ con probabilidad total $\le\epsilon$. Elijamos también $T$ de modo que sus normas superen $T$ con probabilidad total $\le\epsilon$. Se usan (1) y [45, (2)] para el perfil normalizado, uniformemente en $f$. Para las funciones de distribución de los vectores de malla, la comparación anterior da para todo $a\in\mathbb R^n$
$$
 F_Y(a-\eta\mathbf1)-2\varepsilon_\ell/\eta\le F_X(a)
       \le F_Y(a+\eta\mathbf1)+2\varepsilon_\ell/\eta .         \tag{R1}
$$

Tomemos $0<\eta<h/2$. En cada coordenada se usan los umbrales $U_i+kh$, $-N\le k\le N$, con $U_i$ uniformes en $[0,h)$ auxiliares e independientes y $Nh>T+2h$. Los productos de intervalos sucesivos abiertos a izquierda y cerrados a derecha, junto con una clase exterior, dan una partición finita. Para cada vértice aleatorio $a$ de estas cajas, (R1) implica
$$
 \mathbb E_U|F_X(a)-F_Y(a)|
       \le 2\varepsilon_\ell/\eta+2n\eta/h .
$$
En efecto la diferencia entre las dos evaluaciones de $F_Y$ queda acotada por la probabilidad de que alguna coordenada caiga a distancia $\eta$ de su umbral. Al promediar sobre los desplazamientos se obtiene la cota incluso para leyes con átomos. Por inclusión y exclusión se acota la suma de las diferencias absolutas de probabilidades de las cajas interiores, en promedio, por
$$
 (2N)^n 2^n(2\varepsilon_\ell/\eta+2n\eta/h).
$$
Con $h,n,N$ fijos se elige $\eta$ pequeño y luego $\ell$ grande para que este costo sea $\le\epsilon$.

Dados $f,U$, si una caja tiene probabilidades $p_i,q_i$, se asigna masa $\min(p_i,q_i)$ a la coincidencia de los dos índices. Las masas residuales se acoplan por producto normalizado cuando su total es positivo. Dentro de cada clase se muestrea cada ambiente original condicionado en que su salida esté en esa clase, mediante restricción y división por su probabilidad. Las clases de masa nula no intervienen. Son operaciones medibles en $f,U$ porque las evaluaciones de la salida en sitios fijos son borelianas en los hipógrafos de [29, §1] y en las filas. Al integrar se recupera en cada lado la ley completa de la franja. Cuando los índices coinciden en una caja interior y ambas oscilaciones son $\le h$, se cumple $\|X-Y\|_\infty\le3h$. La probabilidad total de excepción es $\le 3\epsilon$ por las cuentas anteriores. Se puede elegir una sucesión diagonal de $h,\epsilon\downarrow0$. Esto prueba (2) con elección medible. Para el supremo de la diferencia se usa que $Y$ es continua y $X$ semicontinua superior, como en [47, §3].

En [42, §§2 y 6](42_una_cara_larga.md) se fija el cociente $M$ antes de enviar las alturas a infinito. Multiplicar el error por $M$ conserva el $o_{\Pr}(1)$ y se puede pedir que sea $\le1/2$ fuera de una excepción $o_M(1)$. El perfil libre se acopla con [30, §1](30_caras_brownianas.md) conservando su marginal por desintegración. Si se condiciona además en la entrada opuesta, las leyes de las franjas deben conservarse tras **todo** el condicionamiento usado. Bajo esa hipótesis, o tomando la entrada opuesta independientemente del acoplamiento, se mantienen las condiciones de [42]. El argumento no concede independencia al seleccionar una entrada con los propios relojes de la franja.

## 4. Segundo dictamen · Cajas cortas, tangentes y suma sobre bloques

Para este dictamen uso la representación (R1) de [revisión de 44, §1](revision_44.md), la construcción fila por fila de su §2 **hasta** (4) de [44], y de su §3 la cota browniana uniforme en compactos fijos y el esquema geométrico de subdivisión. La entrada browniana da cola $C\exp(-c u^{3/2})$ para la norma del error respecto de la parábola, en las coordenadas de [28, (1)](28_suavizado_browniano.md), con constantes que pueden depender del compacto. Para el número finito de tamaños que no admiten la carta entera se usan directamente los movimientos en el intervalo físico necesario. Estas entradas no usan [08] ni [25]. Las etiquetas (R2)–(R6) en lo que sigue son las de [revisión de 44, §§6–7].

### 4.1. Visitas y ventanas simultáneas

Se fija la ventana física polinómica y un número polinómico de filas. Con $L=C_A\log\ell$ todo intervalo de longitud $L$ contiene un intervalo interior de extremos enteros de longitud al menos $L-2$. La probabilidad de que este último esté vacío es a lo sumo $e^{2-L}$. Todo intervalo de longitud $\le dL$ está contenido en uno de extremos enteros de longitud $\le dL+2$. Chernoff da para un múltiplo suficientemente grande de $dL$ una probabilidad de exceso $\le e^{-c dL}$. Basta ampliar la ventana por dos unidades para hacer las uniones. Las dos cotas valen simultáneamente en $1\le d\le m_b$, filas y puntas reales con fallo $O_A(\ell^{-A})$ ajustando $C_A$.

Si $V\asymp d\ell$, entonces $1-dL/V>0$. Para los cortes modificados de [revisión de 44, §6],
$$
 t'_i-t_i=L\{i-d(t_i-u)/V\},\qquad
 t'_i-t'_{i-1}=L+(1-dL/V)(t_i-t_{i-1}).
$$
Se conservan las dos puntas, la distancia máxima es $dL$ y cada fila tiene una marca en su intervalo nuevo. Las marcas que se pierden en una fila pertenecen a la unión de los dos intervalos entre puntas correspondientes, cada uno de longitud $\le dL$. Se pueden tomar cerrados en la cota, aun con marcas en cortes o tramos originales degenerados. Esto prueba (R2) para cualquier óptimo libre escogido con las filas. No se necesita una cota de oscilación del máximo con visitas al mover sus puntas.

En las unidades $\sqrt\ell\,d^{1/3}$, para $1\le d\le m_b$, los dos errores máximos de la comparación son
$$
 C d^{2/3}\ell^{-19/100}\le C\ell^{-47/300},\qquad
 C_A d^{5/3}\ell^{-1/2}\log\ell
          \le C_A\ell^{-5/12}\log\ell .
$$
Su suma es $o(\ell^{-1/8})$. Las excepciones se absorben en cada $L^q$ por el piso y los momentos polinómicos de las cuentas y las oscilaciones de los movimientos, aumentando primero $A$. Esto recupera [44, (5)].

### 4.2. La tangente uniforme en todas las duraciones de la ventana

Para $T=\ell^{21/20}\log^2\ell$ y $n\le T+4$ el término de fallo de la construcción por tiempos de salida es a lo sumo
$$
 C_q m_b n^{q+1}\ell^{-112q/100}
 \le C'_q\ell^{11/10-7q/100}(\log\ell)^{2q+2}.
$$
La oscilación de los movimientos y las cuentas de intervalos unitarios mantienen fallos menores que cualquier potencia de $\ell^{-1}$. Para cada caja entera se puede por tanto acoplar el libre de Poisson con el browniano con deriva con error $C d\ell^{31/100}$. El error browniano puntual al quitar $v+2\sqrt{dv}$ tiene ley $\sqrt v\,d^{-1/6}$ por una variable de cola uniforme como al inicio de §4. Para $v=0$ el peso en una punta entera fija es casi seguramente cero. Un umbral polilogarítmico fija el fallo deseado para (R3). La unión se hace sobre probabilidades de **Poisson** tras la transferencia en cada caja. No se está usando un mismo acoplamiento browniano entre cajas solapadas.

Al redondear al exterior, la forma cambia en $\le2+2\sqrt{2d}$ y el término $K\sqrt v\,d^{-1/6}$ en $\le K\sqrt2\,d^{-1/6}$. Para la cota baja en duración comparable se puede redondear al interior, porque $v$ crece uniformemente. El redondeo se aplica al libre y (R2) se usa sobre el intervalo real. Con $\theta\asymp\ell$, $x=v/(\theta d)$, la tangente vale $v+d\sqrt\theta+v/\sqrt\theta$ y excede la forma en $\sqrt\theta d(\sqrt x-1)^2$. Para el término que crece con $x$ se tiene
$$
 K d^{1/3}\sqrt x\le
 K d^{1/3}+\tfrac12 d(\sqrt x-1)^2+\tfrac12 K^2d^{-1/3}.
$$
Esto, multiplicado por $\sqrt\theta$, da (R4) para $v\le T$.

Para $v>T$ conviene conservar las duraciones $v_j\ge0$ de cada fila, cuya suma es $v$. La cota de Chernoff en intervalos redondeados al exterior absorbe los tramos muy cortos con $C_A\log\ell$. Se usa $\sum\sqrt{v_j}\le\sqrt{dv}$. El costo por encima de $v$, dividido por $v/\sqrt\theta$, es
$$
 O_A\!\left(\sqrt{\theta d\log\ell/v}
                   +\sqrt\theta\,d\log\ell/v\right)=o(1)
$$
uniformemente, pues $v/(\theta d)\ge c\log^2\ell$. Al sustraer media pérdida cuadrática de la tangente queda al menos $v+v/(2\sqrt\theta)$. Esto da (R4) también en el rango largo. La pendiente puede ser elegida después de este evento simultáneo. Para $v/d\asymp\ell$ basta (R2) y la cota baja de (R3), pues $v\le T$ eventualmente. Así se obtiene (R5).

### 4.3. Tubos grandes y cotas gruesas

En un óptimo con visitas de la base se aplica (R5) a la franja entera y (R4) a ambos tramos en cada corte. La pendiente $\theta=V/m$ es común. Para $1\le j<m$, la primera penalización es $(\sqrt v-\sqrt{\theta j})^2/\sqrt\theta$ y se puede descartar la segunda. Se obtiene
$$
 |\sqrt v-\sqrt{\theta j}|\le K\sqrt\ell\,m^{1/6},\qquad
 |v-\theta j|\le 2\sqrt V\,K\sqrt\ell\,m^{1/6}\le K'\ell m^{2/3}.
$$
La cota simultánea cubre todos los cortes. Añadir un paso de la recta por fila cubre los intervalos horizontales completos. Para $D\ge\ell^\zeta$ el margen $\sqrt D\,w_m/4$ absorbe este radio. Se recupera el acoplamiento necesario en [44, §5] a esos niveles.

Si $m>m_b$, el promedio de las alturas de las $\lceil m/m_b\rceil$ piezas es mayor que $m_b/2$ y a lo sumo $m_b$. Repartir por enteros equilibrados las deja en $[m_b/3,m_b]$ para $\ell$ grande. Para el alto se toman los cortes de cualquier trayectoria y se suman las tangentes comunes. La función $(\sqrt x-1)^2$ es convexa en $[0,\infty)$ por concavidad de $\sqrt x$, así que Jensen con pesos $d_i/m$ da al menos la penalización global, aun con piezas de duración cero. Para el bajo los cortes proporcionales hacen aditiva la forma y las visitas concatenan por [44, (2)]. El costo relativo en ambos sentidos, al dividir por $m\sqrt\ell$, es $O(Km_b^{-2/3})=O(K\ell^{-1/30})=o(\ell^{-1/200})$. Para alturas menores el costo polilogarítmico en unidades de $s_m$ se conserva. Finalmente [44, (7)] aporta $O(\ell^{-1/200}m^{2/3}(1+|x-1|))$ en unidades de $s_m$. Se usa $|x-1|\le 1+2(\sqrt x-1)^2$ para absorber una fracción de la penalización. Esto prueba [44, (8)–(9)] y la cota baja relativa a la forma en duración comparable.

## 5. Cortes casi óptimos en la referencia y acoplamiento a toda separación

### 5.1. Prueba de (R6)

La suma $H(x)$ representa conjuntamente en $x$ los pesos obligados a cortar en esa posición. Basta invertir el tiempo y las filas de la segunda franja y usar incrementos brownianos invertidos, independientes de la primera. El máximo $Z$ tiene la ley del peso completo. Es importante el control del suceso para **algún** $x$ y con tolerancia de peso $d^{-1/6}$.

Con $t=a/d$ y $a=\lfloor d/2\rfloor$, la pérdida determinista de forma es la suma de los dos cuadrados de §7.1 multiplicada por $\sqrt d$. Cada cuadrado es al menos $(x-t)^2/4$ por control del denominador de la diferencia de raíces. Para $r$ grande, fuera de $Z<2\sqrt d-r^2d^{-1/6}/8$, en un intervalo con $j\le d^{1/3}|x-t|\le j+1$ y $j\ge\lfloor r\rfloor$ se requiere para la suma de las desviaciones respecto de la forma, en unidades $d^{-1/6}$, el nivel
$$
 j^2/2-r^2/8-1\ge j^2/4 .
$$
La excepción inicial cuesta $Ce^{-c r^3}$ por la cola puntual.

En un intervalo de ese tipo en $[\delta,1-\delta]$, $\delta=1/100$, tomemos $x_0$ determinista en el intervalo. Por escalamiento, el proceso de la primera pieza, centrado por la tangente de su forma en $x_0$ y multiplicado por $d^{1/6}$, tiene ley
$$
 (d/a)^{1/6}\sqrt{x_0}\,P_a\left(0,
                          \frac{a^{1/3}(x-x_0)}{2x_0}\right).
$$
Los argumentos quedan en $[-1/(2\delta),1/(2\delta)]$. El cambio entre forma y tangente cuesta $C_\delta d^{1/6}\sqrt a\,d^{-2/3}=O_\delta(1)$ en esas unidades. Se obtiene la cola uniforme del supremo con la entrada de §4. Para $a$ por debajo del umbral del compacto se suma la oscilación de las finitas filas en $[0,1]$ y se amplían las constantes. La segunda pieza se trata con $1-x$. Por unión, un exceso de la suma de al menos $j^2/4$ cuesta $C e^{-c j^3}$. Hay como máximo dos intervalos por $j$ y $\sum_{j\ge\lfloor r\rfloor} e^{-c j^3}\le C e^{-c' r^3}$.

En $x\le\delta$, para el proceso $B_k(z)$ de §7.1 el primer alcance del nivel $\ge b$ es un tiempo de parada de las $k$ filas por continuidad y adaptación. Si se alcanza antes de $T$, prolongar en la última fila da al menos el valor alcanzado más el incremento de esa fila. Por Markov fuerte, condicionalmente en el tiempo y el pasado la probabilidad de incremento no negativo es al menos $1/2$, incluso si la detención ocurrió en $T$. De aquí la desigualdad de máximo usada en §7.1. La suma de las dos formas a los horizontes $\delta$ y $1$, dividida por $2\sqrt d$, es
$$
 \sqrt{t\delta}+\sqrt{1-t}\le 1.1\sqrt{2/3}<0.9.
$$
Tras excluir $Z<2\sqrt d-0.05\sqrt d$ y restar la tolerancia, al menos uno de los dos máximos debe exceder su forma terminal por $c\sqrt d$ para $d$ grande. El umbral normalizado correspondiente es de orden $d^{2/3}$, y la probabilidad es $\le C e^{-cd}$. Vale lo mismo en el otro extremo. En el caso no vacío $r\le d^{1/3}$, y para $r$ acotado se amplía la constante. Queda demostrada (R6) sin aplicar un lema para óptimos exactos a trayectorias casi óptimas.

### 5.2. Transferencia, redondeo y tubos

Para $2\le d\le m_b$ y duración $V'\asymp\ell d$ en puntas deterministas, sea $P^*$ el libre browniano con deriva y $P(x)$ su valor obligado a cortar en la fracción $x$. Si un óptimo crudo con visitas corta allí, la suma de los libres de Poisson de ambas partes es al menos $K_d^{\rm raw}$. En el **mismo** acoplamiento por filas, para todo corte a la vez, se tiene
$$
 P^*-P(x)\le
       (L_d-K_d^{\rm raw})+C d\ell^{31/100}
       \le C_A d^2\log\ell+C d\ell^{31/100}.
$$
Aquí se usa (R2) sólo en la franja entera, porque una pieza podría tener una duración muy corta. Por §4.1 el último miembro es $o(\sqrt{V'}\,d^{-1/6})$. Se cancela la deriva común y se divide por $\sqrt{V'}$. Así (R6) da la probabilidad $C e^{-c r^3}+O_A(\ell^{-A})$ para la existencia de un corte ganador desviado más de $r V'd^{-1/3}$. La inviabilidad también está en la excepción.

Las listas de cortes admisibles son cerradas. El mínimo y el máximo coordenados preservan las visitas y la suma de pesos, por la diferencia de acumulados con límites derecho e izquierdo en cada fila. Incluso con cortes en marcas, el mínimo prolonga a izquierda el intervalo que aportó su extremo derecho, y el máximo prolonga a derecha el que aportó su extremo izquierdo. En consecuencia se pueden tomar óptimos mayores ordenados en ambas puntas y heredados al restringir a subfranjas, por sustitución. Para conservar el peso en un rectángulo basta localizar ese óptimo mayor para cada pareja. Para encerrar todos los óptimos se puede usar además el menor.

En la malla de [revisión de 44, §3], los nodos activos con $d\ge C_3r^3(k+1)^6$ se ensayan en puntas deterministas. La transferencia anterior, con umbral local $r(k+1)^2$, da una suma sobre niveles acotada por
$$
 C(1+r)^2\sum_{k\ge0}2^{7k/3}
           \exp[-c r^3(k+1)^6]+O_A(\ell^{-A}),
$$
aumentando previamente la potencia de fallo por el número polinómico de ensayos. En la unión sólo se consideran leyes de los relojes. Las nuevas puntas reales son viables por restricción y las redondeadas por los ensayos. El error de pendiente heredado de los ancestros es a lo sumo $C\lambda r(k+1)^2d^{-1/3}$ y se hace menor que $\lambda/8$ tomando $C_3$ grande. El redondeo cuesta otro $O(\lambda d^{-1/3})$. Así se usan efectivamente duraciones entre $\lambda d/4$ y $4\lambda d$. La suma de errores de posición es $\le C r w_m\sum_k (k+1)^2 2^{-2k/3}$. En los nodos detenidos el costo residual por monotonía es $O(\lambda r^3(1+\log m)^6)$, absorbible en $O(rw_m)$ para $r\le m^{1/12}$.

Para [39, §2] basta $r=c'\sqrt D$ con $c'>0$ pequeño y $D$ mayor que una constante, pues $\sqrt D\le R_e=o(m_0^{1/12})$. Las esquinas diagonales dominan el haz por orden. Al cubrir la fila entera se pierde sólo un paso $O(\lambda)$ de separación. Los tubos deterministas de margen $\sqrt D\,w_m/4$ quedan disjuntos por fila. Copiar los relojes dentro del tubo pertinente y completarlos independientemente fuera produce dos ambientes independientes. Se exige el evento de contención y viabilidad en el ambiente original y en cada copia correspondiente para conseguir las dos desigualdades de pesos. La unión da fallo $\le C_H(1+D)^{-H}$, absorbiendo la excepción polinómica en $\ell^{-1}$ porque $D\le R_e^2$. Para $D$ acotado se ajusta la constante. Esto verifica también la afirmación opcional de §7.

## 6. Sustituciones precisas en [45] y [46]

* En [45, §2] la ventana de la base puede superar $R_e$ en unidades de $w_d$, pero hasta $u=r_0^2d^{2/3}$ su longitud física es a lo sumo $d\lambda(1+4\gamma r_0)$ y las duraciones son comparables. Por ello (R2) y la construcción por filas siguen dando [44, (5)]. En [45, §§2–3] se usan (8)–(9) de [44] tal como quedaron verificados en §4.3. En los dos bloques externos de [45, §4] basta de nuevo (5). Así queda disponible [45, (2)] sin [08] ni [25].
* En [46, §3] para $l>m_b$ basta la nueva justificación de [44, (8)] y [45, (2)] a alturas menores. Para $d_*\le l\le m_b$ se puede **sustituir el argumento entero** por §5.2 con $d=l$, $V'=l\lambda$. En esta notación $|x-\lfloor l/2\rfloor/l|=2l^{-1/3}|z|$, donde $x$ es la fracción de duración y $z$ el desvío de [46]. La pendiente del ensayo está en $[\ell/3,3\ell]$ para $\ell$ grande, aun si $l<m_0$. Por tanto el fallo es $\le C e^{-c r^3}+O_A(\ell^{-A})$ para $|z|>r$. Para $r\le l^{1/3}/2$ se absorbe la excepción en $C_q r^{-q}$ y más allá el desvío es imposible. Esto da [46, (2)] en todo el rango corto y evita reclamar de (R2) la pérdida $C\ell^{1/50}$ de la prueba original. En el browniano (R6) cubre en particular todos los máximos exactos para cualquier altura.

La cadena alternativa conserva como insumos la aproximación por filas y las cotas brownianas de [revisión de 44, §§2–3] señaladas al inicio de §4. Las hipótesis de comparación en alturas anteriores de [45]–[47] siguen siendo necesarias para estas deducciones. No se ha supuesto una distancia a la altura nueva para la tensión de [47, (1)].
