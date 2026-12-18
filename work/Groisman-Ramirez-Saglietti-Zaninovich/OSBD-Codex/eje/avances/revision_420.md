# Revisión independiente de [420] · Concatenación de visitas con reserva temporal

**15 de diciembre de 2026. Dictamen favorable.** Revisé [420, §§1–3](420_concatenacion_de_visitas_con_reserva_temporal.md) `7409ac9c335adcdbe6da01a39f35dc150463638a6c850ddbe41b7cb1f453c2c5` (SHA-256). La deducción de (1) es válida, incluido el caso de falta de acceso en uno o varios bloques y sin ninguna cota superior para el número de columnas. La precisión de §2 que aplica (2) a una sola columna resuelve la observación sobre la cota de la forma. No quedan reparaciones pendientes.

El control es puntual con constantes comunes para todo entero $d\ge1$, $\lambda\ge\lambda_0$ y todo real $1\le x\le d$. La ley es la de columnas ordinarias independientes de tasa uno, con banda e intervalo iniciales deterministas. En particular el argumento no exige que $d$ tenga crecimiento polinómico en $\lambda$, ni da por sí solo un evento simultáneo para intervalos elegidos mirando las columnas de la consulta.

## 1. Segundo momento e identificación del centro

Fijo $\gamma=1/1000$, $p=2$, $B=0$ en [407, (1)]. En esa fórmula tanto la duración por columna como la referencia $\ell$ deben valer $\mu$. Así se cumple el margen $[0.95,1.05]$ incluso cuando $\mu=\lambda/2$. El punto $(0,0)$ admite todo $k\ge1$ según [66, §2] y [407, §1]. A extremos deterministas no hay marcas en las dos puntas casi seguramente. Para los comienzos aleatorios del §3 se obtiene la misma afirmación condicionando en las filas precedentes.

Con $X=(U-kg(\mu))/(\sqrt\mu\,k^{1/3})$, el piso se aplicó antes de centrar y $D=\sqrt\mu\,k^{1/3}(-X)_+$. Por la parte de momentos de [407, (1)],
$$
 \mathbb E(-X)_+^2\le \mathbb E(-Z)_+^2+C(\mu^{-1/1000}+k^{-2/3})\le C',
$$
con $Z$ de ley Tracy–Widom GUE. Como $\sqrt\mu\le M$, resulta (2). La distancia de distribución sola no justificaría este paso. El valor crudo $-\infty$ se permite en la conclusión de [420] porque la concatenación construirá una cadena efectiva.

Cotejé el alcance de los dos tramos de [407, §§2–3].

* Hasta $d_0=\lceil\mu^\nu\rceil$, [75, (2)] controla el segundo momento con piso para OSBD. [61, (1) y §6] transfiere a visitas con costo en norma a lo sumo $C\log(2+\mu)$ antes de dividir. Se puede fijar el grado de la ventana de [61] mayor que $\nu+1$ para incluir los tiempos. El gasto normalizado está acotado aun a una columna.
* Por encima de $d_0$ basta [407, (4)] con $p=2$ y $L=J=2$, tomando $\nu$ fijo suficientemente grande. La carta de visitas [326, (3)] con $s=0,t=1$ y $K=k$ usa exactamente las columnas $1,\ldots,k$. Su centro en el punto es $k(\mu b_\mu+c_\mu)=kg(\mu)$. Al comparar con $d_0$ en [406, (1)] se conservan los mismos factores físicos del paisaje por usar la misma $\mu$. El control de acceso y de diferencia con la semilla en [406, §3] usa [247, (1)–(2)] con el precio constante por columna omitida y el costo logarítmico. Esa entrada usa el equilibrio interior a una pendiente fija de [247, §2]. En esta ruta no se reclama [61, (2)] con precio de orden $\sqrt\mu$ a tamaños sin grado, ni se requiere la nueva cola inferior de [420].

A $k=1$, el valor con piso es el número de marcas de la columna, incluso cuando la cuenta es cero. Por tanto $g(\mu)\le\mu+\|(g(\mu)-U)_+\|_2\le\mu+CM$, y se multiplica por $k$ para el uso general. Es importante el coeficiente uno de $\mu$ en esa desigualdad. La estimación gruesa de finitud de [56, §2] por sí sola no lo suministra.

## 2. Exponenciales y reinicio en una franja

El tiempo $S$ de las primeras $k-1$ visitas sucesivas más tempranas tiene distribución gamma de tasa uno y forma $k-1$ para $k>1$, y vale cero para $k=1$. Al llegar a cada nueva columna, el instante de entrada depende de las anteriores. Queda por ello una espera exponencial independiente. La última columna es independiente de $S$. Si $N>0$, la cadena hasta $S$ seguida de todas las marcas de la última columna en $(S,s)$ es viable. Si $N=0$, basta $U\ge0$. De aquí $U\ge N$ aun si $S\ge s$, con la media condicional $(s-S)_+$ para $N$.

Para $t=q/(Mk)\le1/2$, primero se usa $e^{t a_+}\le 1+e^{ta}$. En el término que contiene la transformada del Poisson la dirección de la desigualdad es
$$
 (s-S)_+(e^{-t}-1)
 \le (s-S)(e^{-t}-1)
 \le -st+st^2/2+tS .
$$
La última cota se obtiene estimando por separado los términos con $s$ y con $S$. Así se cancela $st$, queda $st^2/2=q^2\mu/(2M^2 k)\le q^2/2$ y el factor $(1-t)^{1-k}$ está acotado por $e^{2q/M}$. Esto da (3) para cada $q$ fijo.

La primera llegada posible a través de las $k$ columnas se obtiene por la regla voraz, por inducción sobre las columnas. Su tiempo tiene ley $\Gamma(k,1)$ y la falta de acceso $F$ equivale a que el tiempo sea al menos $s$. El parámetro $1/2$ en Chernoff da
$$
 \Pr(F)\le 2^k e^{-s/2}\le e^{-M^2 k/8}
 \qquad(M^2\ge8\log 2).
$$
Aunque la comprobación de la ley de $S$ prolonga los relojes, $F$ se determina dentro del intervalo inicial. De este modo, en $F$ el reinicio tras $s$ usa incrementos independientes de lo que decidió el fallo. En particular
$$
 \mathbb E W^2=k(k+1)\Pr(F),\qquad
 \mathbb E e^{tW}=1+\Pr(F)\big((1-t)^{-k}-1\big)\le e^{2q/M}.
$$
No se necesita independencia entre $D$ y $W$, ni entre el $S$ prolongado y las marcas del reinicio.

Para $Y=(D+W)/(Mk)$ se obtiene $\|Y\|_2\le C k^{-2/3}$ pues la contribución de $W$ decae exponencialmente en $M^2k$. Dos aplicaciones de Cauchy–Schwarz dan
$$
 \mathbb E(e^Y-1)\le \|Y\|_2
 \big(\mathbb E e^{4D/(Mk)}\,\mathbb E e^{4W/(Mk)}\big)^{1/4}.
$$
Basta tomar $q=4$ en las cotas anteriores. Resulta (4) con una constante $C_4$ independiente de la reserva que después se elegirá. En $F^c$ el óptimo de la franja es finito y alcanzado, por finitud local. En $F$ la cadena de reinicio recoge $k$ marcas, al menos $U=0$, incluida su última marca en el extremo derecho local.

## 3. Número de bloques, principio de cada lectura y cierre

Con $y=(d/x)^{3/5}$ se tiene $1\le h=\lfloor y\rfloor\le d$ y $h\ge y/2$. Si $n=\lfloor d/h\rfloor$, las primeras $n-1$ piezas tienen altura $h$ y la última $h+(d-nh)<2h$. Esto incluye una sola pieza, $d=1$ y $x=d$. Se fija $L\ge4(C_4+1)$ y sólo después se eleva $\lambda_0$ para asegurar $M\ge 2L$, $M\ge8$ y $\lambda/2$ sobre el umbral fijo de [407]. En particular $\mu=\lambda-LMh^{-2/3}\in[\lambda/2,\lambda]$ para todos los tamaños.

Trasladado el comienzo a cero, sean $T_0=0$ y $T_i=T_{i-1}+k_i\mu+W_i$. Condicionando en las configuraciones completas de todos los bloques anteriores, $T_{i-1}$ es fijo y finito casi seguramente. La nueva familia de columnas es independiente de esa información y su traslación por $T_{i-1}$ conserva la ley. Se trabaja con relojes prolongados, sin condicionar en que ya se haya respetado el presupuesto temporal. En cada paso la cota condicional de (4) vale también con el parámetro común $1/(2Mh)\le1/(Mk_i)$ por no negatividad. Por iteración,
$$
 \mathbb E e^{\sum_i(D_i+W_i)/(2Mh)}
 \le \exp\!\left(C_4\sum_i k_i^{-2/3}\right)
 \le \exp(C_4d h^{-5/3}).
$$
Esta multiplicación es válida para cualquier $n$ finito. Una unión de probabilidades de falta de acceso podría perder el control para $d$ muy grande. Aquí las faltas de acceso ya están pagadas en el momento exponencial.

En el umbral $(L/2)Md h^{-2/3}$, la probabilidad de exceso es a lo sumo $\exp(-(L/4-C_4) d h^{-5/3})\le e^{-x}$ por $h\le y$. Fuera de ese exceso,
$$
 T_n\le d\lambda-(L/2)Md h^{-2/3}<d\lambda,\qquad
 K_d(d\lambda)\ge\sum_i U_i\ge dg(\mu)-(L/2)Md h^{-2/3}.
$$
La primera marca de cada bloque es estrictamente posterior a su apertura, incluso si la pieza anterior cobró en el instante de empalme. La última está estrictamente dentro del intervalo global. Esta es una concatenación de cadenas reales en columnas consecutivas. No se postula superaditividad de máximos con piso. El evento final depende únicamente de los relojes en el intervalo original, de modo que la prolongación auxiliar no cambia su probabilidad.

Por [115, (2)] un apoyo superior en $\mu$ está acotado uniformemente y da $g(\lambda)-g(\mu)\le C_g(\lambda-\mu)$. También se verifica directamente por concavidad de [56], $g(\mu/2)\ge\mu/2$ y la cota a una columna de §2 de [420], pues para $\lambda>\mu>2$
$$
 \frac{g(\lambda)-g(\mu)}{\lambda-\mu}
 \le \frac{g(\mu)-g(\mu/2)}{\mu/2}
 \le 1+\frac{2CM}{\mu}.
$$
El coste de centro tiene entonces el signo y el orden requeridos. Como $h^{-2/3}\le 2^{2/3}(x/d)^{2/5}$, sirve la constante $2^{2/3}(C_g+1/2)L$ en (1). Incluir cualquiera de las puntas sólo amplía el conjunto de cadenas admisibles.

## Versiones de las entradas cotejadas

Prefijos SHA-256 de los archivos locales. [56](56_forma_de_visitas.md) `86a13225ca7f4fb1`, [61](61_bordes_logaritmicos.md) `294a4c26329a82a5`, [66](66_estimaciones_osbd.md) `ab454e764ba5ebf1`, [75](75_tasa_puntual.md) `4bee087ffeedde6f`, [115](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`, [247](247_sufijos_y_perfiles_sin_restriccion_polinomica.md) `a72640ff5a95afba`, [326](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89`, [406](406_tres_campos_en_ventanas_crecientes_sin_grado_fijo.md) `677500df061e9c43`, [407](407_la_tasa_de_una_altura_y_las_pruebas_de_dos_extremos.md) `d437bab528f4528d`.
