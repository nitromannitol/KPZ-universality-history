# Revisión independiente de [332] · Sesgo, inversión y calibración en todas las escalas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [332](332_el_sesgo_afin_depende_del_numero_efectivo_de_filas.md), SHA-256 `80c9c3dfcf17c8d9ee885b4ce6552942e103d0aa82b57d5818bc180a0242fcd9`. Verifiqué los ajustes de §§2 y 4 posteriores a `e962e34b93e7b625` y la extensión a razones reales posterior a `dbdcafca0f28ba18`, incluida la precisión final sobre la cobertura. La intersección obligatoria de los apoyos y las raíces redondeadas por exceso con extremos racionales resuelven las dos precisiones de alcance. Se sostienen (1)–(6) y el traslado de los centros bajo las hipótesis declaradas.

## 1. Insumos y orden lógico

Los identificadores cortos son prefijos SHA-256. Comprobé las siguientes interfaces.

| Referencia | Versión | Alcance |
|---|---|---|
| [208, (1)–(5)](208_forma_dual_y_curvatura_media.md) | `e6d08132f68154dd` | Convención del precio, dualidad y separación del extremo derecho |
| [267, (1) y §2](267_martingala_inversa_y_certificado_de_la_forma.md) | `751f46097f96af2e` | Exponencial unilateral, banda elemental y apoyos |
| [325, (9)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) | `9c3bed007210d13f` | Curvatura en todas las separaciones |
| [326, (1)–(5)](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) | `4381f4a96a32cd89` | Leyes con centro exacto, pisos y márgenes |
| [329, (2),(4),(7) y §4](329_maximo_afin_con_constantes_explicitas_uniformes_a_la_izquierda.md) | `be71d8d7d0e40c51` | Concentración respecto de la media y cota inferior de la suma exponencial |
| [330, §§1–4](330_inversion_de_una_sola_lista_con_probabilidad_de_error_prefijada.md) | `7c8acf25d9961ddd` | Cola superior, lista, truncamiento, dualidad y secantes |
| [331, §§1–3](331_muestreo_de_la_lista_afin_con_un_numero_finito_de_bits.md) | `32518826d66a21f0` | Ley aproximada de la palabra y costo en bits |
| [forma_afin.py](forma_afin.py) | `c1ff09090a19a81d` | Operaciones reutilizables y distinción de las dos inversiones |

La estimación de sesgo sólo requiere los límites de forma y los controles explícitos de [329] y [330]. La cobertura a tamaño fijo es independiente de la expansión de la forma. Para el ancho eventual se usan además la localización del precio y la separación de [208]. La cota de secantes a escala arbitrariamente pequeña necesita el resultado clásico de [325]. [326] interviene al trasladar los centros a leyes y acoplamientos. No se usa la conclusión con centro estimado para demostrar el teorema con centro exacto.

## 2. Sesgo por dos precios

En los relojes ordinarios y para precios deterministas, sea $H_n$ el premio de la semilla de $-n$ a cero. La fila de origen se puede omitir y se cobra en la fila de cada avance. La inviabilidad da $H_n=-\infty$ y peso exponencial cero. Para $p\ge1$ y $0<\theta<2/5$,
$$
 e^{\theta tv(-p)}\le Z_t=\sum_{n\ge0}\mathbb E e^{\theta(H_n-pn)} .
$$
Esta parte de [329, §4] vale para **todo** $\theta>0$ por composición en losas, Tonelli, Jensen y el límite de la media a precio fijo. La restricción $\theta<1/5$ de aquel cálculo posterior procedía de usar el momento de orden $2\theta$. Aquí se usa directamente el de orden $\theta$.

Para cada $n$, el premio con precio se acota por $W_t(-p)$ y por $W_t(-p/2)-pn/2$. Se toma el menor de los dos mayorantes de su esperanza exponencial. No se exige independencia entre los máximos. Por la cota libre $v(-u)\le1+1/u$ para $u>0$, ambas medias son $\le t(1+2/p)$ y la segunda excede a la primera en a lo sumo $2t/p$, pues ésta es $\ge t$. Aplicando [329, (7)] con $L=5$ a cada precio y poniendo $C=5(1+2/p)/2$,
$$
 Z_t\le \exp\left(\theta m_{-p}(t)+\frac{Ct\theta^2}{1-5\theta/2}\right)
      \sum_{n\ge0}\min\{1,e^{\theta(2t/p-pn/2)}\}.
$$
La suma cuesta a lo sumo uno más la integral, con cambio de tramo en $4t/p^2$ y masa restante $2/(\theta p)$. Para $x=t/p^2$, $D=\log(16(1+x))$ y $1/\theta=5/2+\sqrt{Ct/D}$ se tiene estrictamente $0<\theta<2/5$. En esa elección
$$
  1+4x+\frac{2}{\theta p}
   =1+4x+\frac5p+2\sqrt{Cx/D}
   \le6+4x+\sqrt{30x}\le16(1+x).
$$
Bastan $D\ge1$, $C\le15/2$ y $2\sqrt{30x}\le5+6x$. Dividiendo los logaritmos por $\theta$ se obtiene $D/\theta+Ct\theta/(1-5\theta/2)=(5/2)D+2\sqrt{CtD}$. La superaditividad da el otro signo. Esto prueba (1) incluso si $t/p^2$ tiende a cero. Un $D$ mayor se admite por monotonía del resultado.

La desviación inferior respecto de la media en [329, (2)] paga $\sqrt{10m_{-p}(t)u}\le\sqrt{10U(p)tu}$. Sumada al sesgo da $E(p)$. La superior se toma de [330, (5)], deducida de [267, (1)] con el máximo dividido por $v$. En particular el sumando lineal de $Q$ es $u/3$. Esta última estimación también vale para el precio auxiliar $-a$ si $a<1$, sin usar (1) fuera de su rango.

## 3. Inversión después de observar la lista

Se extiende la muestra a la izquierda por relojes ordinarios independientes. La lista observada $0\le n<d$ no utiliza ninguna de esas filas nuevas. Con dos desigualdades por precio de la malla y la superior en $-a$ se paga $\le2(|\mathcal S|+1)e^{-u}$. Aquí $-s\ge2a\ge4/3$ sobre la malla. Para $n\ge d$,
$$
  H_n+sn\le W_t(-a)-(-a-s)n
           \le(1+1/a)Q-(-a-s)d
$$
porque $-a-s\ge a>0$. Esto incluye el primer origen descartado. Resultan $W^d(s)\le W_t(s)\le V_s$ y $W^d(s)/Q\le v(s)\le(V_s+E(-s))/t$.

Sea $f_\lambda(s)=\lambda v(s)-s$. Por [208, (3)], $\min f_\lambda=g(\lambda)$ y $s_*=\lambda b_\lambda-g(\lambda)$ es minimizador. Siempre $g(\lambda)\le B(\lambda)$ en el acierto. Si $B(\lambda)<F(\lambda)$, en un minimizador $s_0$ del techo discreto se tiene
$$
 f_\lambda(s_0)\le B(\lambda)<F(\lambda)\le f_\lambda(z).
$$
Por ello $s_0<z$ y la secante positiva de la función convexa excluye todo minimizador en $[z,\infty)$. El apoyo de [208] cumple $s_*\ge-2\sqrt\lambda\ge-4R$. Tomando un punto de malla en $[s_*-h,s_*]$ y usando que $v$ es no decreciente se pierde a lo sumo $h$ al calcular la cota inferior. El factor $\lambda$ no multiplica esa pérdida. Si el criterio falla, incluso por igualdad, se usa la banda elemental. Para los apoyos, la secante derecha da la cota inferior y la izquierda la superior, con las cajas efectivamente conservadas.

Todo lo anterior es simultáneo en $\lambda$ y en los pasos admisibles de las secantes sobre un evento finito de precios. La decisión según $B<F$ no exige una unión extra ni condiciona la ley de los máximos en el minimizador empírico. La cobertura de las cajas, que dependen sólo de la lista observada, se transmite a su marginal.

## 4. El ancho cuando $A$ y $m$ se separan arbitrariamente

Se tiene $Am\le t<Am+1$, $16t/A\le d<32t/A$, $h=A/\lceil\sqrt t\rceil\le\sqrt{A/m}$. El largo de la malla es $O(\sqrt A)$, luego contiene $O(1+\sqrt m)$ puntos. Para todo precio de esa malla, $p=-s\ge2a\asymp\sqrt A$ y $t/p^2=O(m)$. El logaritmo de (1) y su techo en base dos son $O(\log(2+m))$. El entero $u$ es $O(b_0+\log(2+m))$. Los errores de una unidad por exceso al redondear $Q$ y $E$ añaden $O(1/t)$ a sus versiones relativas. Con $\eta=(b_0+\log(2+m))/m\to0$ se sigue
$$
       Q/t-1+\max_s E(-s)/t
              =O(\sqrt{\eta/A}+\eta/A)=o(1/\sqrt A).
$$
Aquí se vuelve a comprobar el argumento geométrico de [330, §3]. Sería incorrecto aplicar directamente [330, (8)] si $\log A$ domina a $m$.

En efecto, uniformemente en la malla,
$$
 \frac{(1+1/a)Q-(-a-s)d}t
 \le 1+\frac{3-16/3+o(1)}{\sqrt A}.
$$
El máximo ideal vale al menos $t-o(t/\sqrt A)$ en el acierto por (2) y $v\ge1$. Queda excluido estrictamente el origen remoto, de modo que $W_t=W^d=V_s$ a cada precio. Evaluando la cota superior en un minimizador de la inferior se obtiene
$$
 0\le B(\lambda)-L(\lambda)
 \le h+4A\max_s\{E(-s)/t+U(-s)(Q/t-1)\}
 =O(\sqrt{A\eta}).
$$
La primera desigualdad también es directa porque $Q\ge t$, $V_s\ge W^d(s)\ge0$ y $E\ge0$.

Por [208, (4)], para $A$ grande $s_*=-\sqrt\lambda+O(\lambda^{-1})<z$ en toda la banda, con lo que $L\le g$ independientemente del criterio. En $z$ las cotas nuevas dan
$$
 F(\lambda)\ge f_\lambda(z)
             -\lambda\{v(z)(Q-t)+E(-z)\}/Q
             \ge f_\lambda(z)-O(\sqrt{A\eta}).
$$
Por [208, (5)], $v(z)=1+1/(2a)+O(a^{-4})$. Restando el techo libre y poniendo $w=\sqrt{\lambda/A}\in[1,2]$, la diferencia $(f_\lambda(z)-g(\lambda))/\sqrt A$ es al menos $3w^2/2+2/3-2w+o(1)$, uniformemente. El polinomio crece en ese intervalo y su mínimo es $1/6$. Así $B\le g+O(\sqrt{A\eta})<F$ simultáneamente a partir de cierto índice. No hace falta conocerlo para emplear el criterio observable.

En $2A$, para $y\asymp A\eta^{1/4}$ se tiene eventualmente $0<y<A$. [325, (9)] da $\sup_{[A,4A]}|g''|=O(A^{-3/2})$ y por tanto la separación de las secantes exactas es $O(yA^{-3/2})$, incluso para pasos menores que cualquier potencia de $A^{-1}$. Las tres cajas de valor añaden a lo sumo cuatro veces el ancho máximo dividido por $y$. La suma cuesta $O(A^{-1/2}\eta^{1/4})$. La intersección con las bandas elementales no aumenta ese ancho.

## 5. La palabra de bits finitos y los momentos

Para $\mu=td$ entero, [331, §1] usa $k_0=b_0+5$, radio $R_0=\lceil\sqrt{2\mu k_0}\rceil+k_0$ y $P=k_0+2\lceil\log_2 n\rceil$ bits en el cuantil para una tabla de $n$ entradas. El error de variación total de la ley del conteo es a lo sumo
$$
 2e^{-k_0}+n^2 2^{-P}+n2^{-P}\le4\cdot 2^{-k_0}.
$$
Los tres cargos corresponden al descarte, a los pesos redondeados con factores de recursión $\le1$ y al cuantil. Dado el conteo, la ley uniforme de las letras es exacta con bits nuevos porque $d$ es potencia de dos. Se pueden acoplar los conteos y usar las mismas letras en el acierto. Para extender la palabra ideal a los relojes completos basta asignar los tiempos ordenados según su ley condicional y añadir las filas restantes. La lista coincide al coincidir las palabras. Con $N=|\mathcal S|+1$ se tiene $2Ne^{-u}\le2^{-b_0-1}$ por la elección de $u$. Sumando el error de la cinta queda el presupuesto $2^{-b_0}$, sin supuesto de independencia entre fallos. La confianza exige bits independientes y uniformes en su ley marginal.

Para $A$ racional, la progresión, los redondeos enteros, las comparaciones de precios y el techo del logaritmo en base dos admiten aritmética racional. Las raíces superiores pueden calcularse con raíz entera y se pueden reconocer cuadrados de racionales comprobando numerador y denominador reducidos. Para $E$ bastan errores de hasta $1/4$ en cada una de sus dos raíces finales, pues una lleva coeficiente dos. Usar un $Q$ superior conserva la cota inferior del valor y del test $F$, y aumenta el techo remoto. En particular la decisión estricta con esas cantidades sigue siendo válida. Los errores ya se incluyeron en §4.

Con (5), $J\asymp K^{1/3}$ y $\eta\asymp J^{-4}j^{-2}$ porque $\log(2+m)=O(j)$. El paso prescrito satisface $y\asymp A\eta^{1/4}$. En el acierto, las cotas (4) dan errores $O(\sqrt A J^{-2}j^{-1})$ y $O(A^{-1/2}J^{-1}j^{-1/2})$. En el fallo, aunque ninguna contradicción sea detectada, todos los puntos medios permanecen en sus respectivas bandas elementales por la intersección obligatoria del texto revisado. Los errores quedan acotados por $2(\sqrt\ell+1)$ y $2(\sqrt\ell+1)/(\ell-1)$. El error de una unidad permitido es en la raíz, lo que evita un error aditivo de orden uno en la pendiente. Para cada $1\le r<\infty$ se obtiene
$$
 \begin{aligned}
 \left\|\frac{K^{2/3}}{\sqrt\ell}(\widehat g-g)\right\|_r
 &\le C/j+C K^{2/3}2^{-j^2/r},\\
 \left\|\sqrt\ell K^{1/3}(\widehat b-b_\ell)\right\|_r
 &\le C/\sqrt j+C K^{1/3}2^{-j^2/r}.
 \end{aligned}
$$
Los dos términos de fallo son despreciables a cada orden fijo. El argumento usa únicamente la probabilidad marginal de la cinta, incluso si se prescribe dependencia con los relojes de observación.

En (5) resulta $\mu\asymp A m^2$, $k_0=O(\mu)$ y por tanto $\mu+R_0=O(\ell K^{8/3}(\log K)^8)$ en el peor caso. Las filas son $O(K^{4/3}(\log K)^4)$. El total de bits aleatorios se controla por $P+7+8(\mu+R_0)\lceil(\log_2 d)/8\rceil$. La dependencia en el largo binario del tiempo y de los racionales no desaparece del trabajo aritmético. [331] aporta el muestreo y el barrido inverso. En la versión de `forma_afin.py` consultada, `invertir` aplica [330]. Para reproducir [332] se requiere usar su propia malla, $D,E$, el extremo $z$ y la decisión $B<F$. La prueba nueva no equivale a ejecutar sin cambios la inversión anterior.

## 6. Los centros y los argumentos reales

En [326, (1)] el cambio de centro en unidades de la altura es el primer error de (6) con $K=k$. Para los campos, escribo $i_0,j_0$ para los índices de columna. Los coeficientes del error de valor y del de pendiente antes de dividir son, en cada carta,
$$
 \begin{array}{c|cc}
   [326] & \widehat g-g & \widehat b-b_\ell\\ \hline
   (2)& K(t-s)&\widehat w(y-x)\\
   (3)& j_0-i_0 &(v-u)-\ell(j_0-i_0)\\
   (4)& j_0-i_0 &T(t-s)-\ell(j_0-i_0).
 \end{array}
$$
Aquí $s,t,x,y$ son las coordenadas del campo y los tiempos de las fórmulas son los nominales. El avance en la última fila de la tabla incluye los cambios efectivos admitidos. Su diferencia con $K(t-s)$ es $O_{\mathcal C}(K^{2/3})$ por los redondeos y el margen $o(K^{2/3})$. Las dos columnas valen en módulo $O_{\mathcal C}(K)$ y $O_{\mathcal C}(\ell K^{2/3})$, respectivamente, en las tres cartas. Al dividir por $\sqrt\ell K^{1/3}$ o una escala equivalente se recuperan los dos controles de (6). Se evita cargar la pendiente con el tiempo macroscópico entero.

El acoplamiento de [326] se puede ampliar por núcleos condicionales de la cinta dado el ambiente de cada índice. Los relojes se realizan en espacios estándar de configuraciones y las cintas de cada cálculo tienen largo máximo finito. Esto conserva la ley conjunta prescrita en cada índice, sin exigir independencia entre índices. El control del supremo no depende de los perfiles. Se conserva la convergencia en probabilidad y, aplicando el piso antes del centrado, la convergencia en cada norma fija por desigualdad triangular. A nivel puntual se conservan los momentos con piso. Los errores del centro tampoco alteran la interpolación sobre compactos ampliados.

Verifiqué la extensión a $\ell$ real. Con $j=\log_2 K+O(1)$ entero positivo y $|\ell'-\ell|\le2^{-2j}$, la razón racional $\ell'$ es equivalente a $\ell$ y puede usarse para toda la calibración. [267, §2] y [325, (9)] dan desplazamientos de valor y apoyo $O(2^{-2j})$ y $O(\ell^{-3/2}2^{-2j})$. Tras escalar cuestan $O(K^{2/3}2^{-2j}/\sqrt\ell)$ y $O(K^{1/3}2^{-2j}/\ell)$, despreciables en (6). Cambiar el intercepto a $\widehat g-\ell'\widehat b$ añade $O_{\mathcal C}(K^{2/3}2^{-2j}/\sqrt\ell)$ porque la banda acota $\widehat b$ aun en el fallo. No se cambian las observaciones reales. Bastan los datos racionales y enteros con la precisión indicada, sin decidir una igualdad diádica de un real.

Para cobertura finita, las cajas sólo en $\ell'$ certifican esa entrada. En la versión final se evalúan además, cuando las secantes caben en la banda, $q_\pm=\ell'\pm2^{-2j}$. El valor buscado está entre $g(q_-)$ y $g(q_+)$ por monotonía. Los apoyos en puntos distintos se ordenan al revés, y en caso de igualdad la cobertura en el extremo incluye todos los apoyos. Por tanto sirven el extremo inferior de apoyo en $q_+$ y el superior en $q_-$. Se aplica el mismo suceso de precios. Esta precisión separa correctamente la confianza a tamaño dado de las constantes asintóticas en (6).

**Conclusión.** No encontré una brecha pendiente. La calibración usa una cinta con ley especificada y produce errores de centro despreciables para toda sucesión determinista con $K,\ell\to\infty$. El resultado no exige una cota de crecimiento mutuo ni afirma una realización favorable simultánea sobre todas las sucesiones.
