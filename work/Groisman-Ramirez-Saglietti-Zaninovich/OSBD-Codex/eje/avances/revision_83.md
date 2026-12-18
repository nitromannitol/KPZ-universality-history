# Revisión adversarial de [83] · Geometría de las sustituciones

**13 de diciembre de 2026. Dictamen favorable a [83, (2)–(8)](83_geometria_de_la_sustitucion.md).** Se verifican las cotas en el rango de (1) con los parámetros positivos fijos antes del límite. Para la afirmación de esperanza en (5) conviene explicitar la medibilidad del supremo y la versión finita de los máximos intermedios. El reemplazo por cero en centrado en caso de inviabilidad puede destruir la semicontinuidad superior. Doy una justificación directa en §4. Los controles de leyes de (2) son para ventanas deterministas o fijadas por datos que conservan la ley de la banda. La simultaneidad sobre el ambiente corresponde a las estimaciones geométricas.

En §§1–5 reviso el argumento de la nota. En §6 doy por separado una mejora para el máximo diagonal y los cortes próximos a él. Las entradas de comparación son [75, (4)] y [82, (1)] con sus respectivos dominios. Sólo la segunda línea de (2) necesita la tasa de variación de [82]. La referencia de la introducción a Dauvergne y Zhang es de motivación.

## 1. Escalas, leyes y citas finitas

Uso $m=H^{1/\omega}$, $\ell\le H^{100/\omega}$ y $H\le\ell^{\nu\omega}$, con $\nu\omega\le10^{-17}$. Las uniones polinómicas, los costos polinómicos de momentos y las excepciones de potencia arbitraria se pueden convertir entre los dos parámetros. Con $\eta_0=\omega\eta/200$ se tiene
$$
 0<\eta_0<10^{-5},\qquad
 \ell^{\eta_0}\le L^{1/2},\qquad \ell^{\eta_0/2}\le L^{1/4}.
$$
Esto permite [74, (1)–(4)](74_cortes_con_dos_leyes.md) con $\kappa=1/1000$, simultáneamente en las bandas de cada tipo en una ventana polinómica ampliada que contenga los cortes. El umbral $\ell^\kappa$ rige para la parte retenida en (4). Las cotas superiores para partes de duración arbitraria permanecen disponibles. Las constantes de comparabilidad se amplían por factores fijos antes de usar la localización. Una pendiente efectiva cercana a $\lambda$ puede salir de $[0.95\ell,1.05\ell]$ y seguir en el rango de [74, §§1–2].

En una banda de altura $j$ la duración es $j\lambda+v-u$. Para el browniano con deriva uno, al quitar la duración del peso y del centro queda la sustracción $2j\sqrt\lambda+(v-u)/\sqrt\lambda$. Con $u=w_j x,v=w_j y$ y divisor $s_j$ es la referencia de [28, (1)](28_suavizado_browniano.md). Las visitas usan $g,b_\lambda$ y el libre de Poisson usa $a,b$, como en [74, §1]. En cada unión pura se cancelan las partes afines del corte interno. En una unión mixta se conserva la dependencia de las dos tangentes en el corte. Una traslación determinista vale en ley por estacionariedad de los incrementos. Para componer en una realización común se deben mantener los tiempos del mismo corte en las dos piezas, o trasladar coherentemente los relojes de las filas y sus coordenadas. La simultaneidad en ventanas de grado fijo no se extiende a todos los orígenes de la recta a la vez.

Para $m/H^2\le j\le m$ se tiene
$$
 j\ge\ell^{(1-2\omega)/100}\gg\ell^{1/1000}
        \gg m_b/3,\qquad m_b=\lfloor\ell^{1/2000}\rfloor
$$
en [75, §2](75_tasa_puntual.md) con $J=100$. En esa cita se puede tomar $\gamma=1/4$ y exponente auxiliar $10^{-12}$, independiente del $\eta$ de [83]. Así se satisfacen las tres restricciones de [75, §2]. En particular no hay que exigir $10(p_0+2)\eta<\gamma_J-\gamma$ al exponente de [83]. El lado en unidades $w_j$ se puede aumentar al máximo entre uno y el lado efectivo, prolongando por $-\infty$ los perfiles de [29, (1)](29_varias_sustituciones.md). Se cumple
$$
 H^2\le\ell^{2\nu\omega}\le R_e=\ell^{10^{-6}},
 \qquad
 C\ell^{-0.497495}H^{2\cdot10^8+200}
 \le C\ell^{-0.497495+(2\cdot10^8+200)\nu\omega}=o(1).
$$
Esto verifica la primera línea de (2). Son las leyes con piso cero en crudo para las visitas, en cuadrados de duración comparable por $H^2 j^{-1/3}=o(1)$. La seminorma evalúa diferencias de esperanzas de pruebas positivas de máximos.

Para la segunda línea, disminuir el $p$ de [82, (1)](82_variacion_hoja_browniana.md) reduce el cuadrado y debilita el error. Por $p(1-2\omega)>20\omega$ se tiene $j^p\ge H^{20}$ y $Cj^{-20p}\le C H^{-400}\le H^{-200}$. Basta restringir la ley de todo ese cuadrado al cuadrado centrado de lado $\le H^2$ en unidades $w_j$. Son los campos continuos en esa carta. La comparación no impone una ley conjunta a núcleos de bandas superpuestas. El dictamen usa el enunciado finito de [82] y no requiere la mejora propuesta en [revisión de 82, §6](revision_82.md).

## 2. Incrementos para entradas o salidas y composición mixta

Para (3), la caja de referencia tiene duración relativa $1+O(L n^{-1/3})=1+o(1)$, puesto que $n\ge\ell^{1/1000}$. Su pérdida de tangente es a lo sumo $C L^2 s_n$ por [74, (2)]. Si el otro valor es $-\infty$ la comparación es automática, también fuera del dominio temporal. Si $j=\lceil d(1+|z|)^{3/2}\rceil\ge n/10$, entonces $s_n\le20^{1/3}s_d\sqrt{1+|z|}$. Sólo se invoca [74, (1)] en altura $n$, aunque el entero $j$ exceda $m$.

Si $j<n/10$, se tiene $j\ge d$, $w_d|z|\le w_j$ y la pendiente efectiva del todo es comparable. Escribo $t=y+w_dz$ y $a$ para el desplazamiento del corte tras las primeras $n-j$ filas en un óptimo hacia $t$. La interpolación en ese nivel es $t+(x-t)j/n$. Por [74, (4)],
$$
 |a-t|\le C L w_j+(10Lw_n+w_j)j/n\le C'L w_j,\qquad
 |a-y|\le C''L w_j .
$$
Aquí $w_n j/n=w_j(j/n)^{1/3}$ y $L j^{-1/3}=o(1)$. Ambas terminaciones son viables y su centro es el de la misma tangente. Con el prefijo conservado,
$$
 C_{i,n}(x,t)-C_{i,n}(x,y)
 \le C_{i+n-j,j}(a,t)-C_{i+n-j,j}(a,y)
 \le C L^2 s_j .
$$
La primera desigualdad sale de la optimalidad del original y del competidor admisible. La última usa [74, (1)–(2)] y $s_j\le 2^{1/3}s_d\sqrt{1+|z|}$. Para cambiar la entrada se conserva el sufijo y se corta tras las primeras $j$ filas. La composición con extremos cerrados se justifica por [44, §2](44_base_de_la_induccion.md) y [67, §3](67_defecto_medio.md), incluida una hilera vacía del libre.

En (4) los cortes de duración no negativa forman el compacto $[x-n\lambda,y+d\lambda]$. El máximo se alcanza por semicontinuidad superior y es finito gracias a $v=y$. Esta opción da la cota inferior $C_{i,n}(x,y)-CL s_d$. Para $z=(v-y)/w_d$, la pérdida de la corta en unidades $s_d$ se controla por
$$
 d^{2/3}\big(\sqrt{1-2z d^{-1/3}}-1\big)^2
  \ge \frac{z^2}{1+|z|d^{-1/3}}\ge \frac{z^2}{1+|z|}.
$$
Es la racionalización de [74, §4], válida incluso en duración cero. Poniendo $r=\sqrt{1+|z|}$, la última fracción es $r^2-2+r^{-2}$. Por (3), el aumento respecto de la pieza larga dividido por $s_d$ es $\le C L^2 r+C L+2c-c r^2$. Su máximo es $O(L^4)$ y para $|z|>C' L^4$ queda por debajo de $-L^4-C L$ eligiendo $C'$ después de la constante de la prueba inferior. En orden corto, largo, la prueba es $v=x$, se varía la entrada de la larga y la duración relativa de la corta es $1+2(v-x)d^{-1/3}/w_d$. Con niveles omitidos, identificar desplazamientos sólo fija los argumentos locales. No se asigna un peso ni un centro a las filas omitidas.

## 3. Orden y tamaños de los cambios

Como $H\to\infty$ y $m/H\to\infty$, eventualmente $2\lceil H^{31/32}\rceil<\lfloor H\rfloor$ y todos los bloques tienen altura comparable a $m/H$. Cada extremo agrupado mide $\asymp mH^{-1/32}$ y los cambios interiores satisfacen (6). Todas las alturas de (6) superan $m/H^2$ y $\ell^{1/1000}$ para $m$ grande.

En el primer cambio la pieza común de referencia es $Q_{d,m-d}(x,y)$, con la entrada física $d\lambda+x$, y en el último es $B_{0,m-d}(x,y)$. En ambos, $m-d\ge m/2$ y $|x-y|\le2Lw_m\le10Lw_{m-d}$. Al comparar cada alternativa con su pieza común por (4), se paga dos veces $C L^4 s_d$. Así se obtiene (5) pues $s_d/s_m\asymp H^{-1/96}$. En los casos puros se compone el crudo y se apela a la viabilidad de la caja entera para las visitas. La cota en esperanza requiere las versiones de §4.

En el cambio interior, antes de sustituir, se compone la unión real de altura $d+h$. El corte exterior $u$ satisface $|u|\le C L^4 w_m$ por (4). Después de sustituir se compone la unión browniana de altura $n+d$ y el corte exterior $v$ cumple la misma cota. En ambos casos la mayor altura es al menos $m/2$, de modo que el dominio de las puntas es admisible. La duración de la unión que se desdobla es comparable porque $L^4w_m/(\lambda\min(n,h))=O(m^{-1/3}H^{1/32+4\eta})=o(1)$.

Para todo óptimo antes del cambio se aplica [74, (4)] desde las **primeras** $d$ filas de la unión real. Después se usa desde las **últimas** $d$ de la unión browniana. Resultan, respectivamente,
$$
 |u-v|\le C Lw_d+|y-u|d/(d+h),\qquad
 |u-v|\le C Lw_d+|v-x|d/(n+d).
$$
La contribución adicional dividida por $L w_d$ es $O(H^{3\eta-1/3+1/32})=o(1)$. Así los dos cortes quedan en $I$ para todos los óptimos. La estimación de $|u-v|$ se refiere a esos cortes. En todo $I^2$ se necesita únicamente el control de las duraciones, que se obtiene de
$$
 \frac{L^{40}w_m}{\lambda d}=O(m^{-1/3} H^{1+40\eta})=o(1).
$$
Allí se puede poner piso en todas las piezas reales a la vez por [74, (2)]. El lado $|I|/w_d=O(H^{2/3+40\eta})$ está además en el rango de (2) y los lados en unidades de las otras piezas son menores. Las tres piezas restringidas de cada alternativa usan filas disjuntas. Tras apartar el fallo se calculan los promedios con sus leyes producto sin condicionar en el recorte.

## 4. Versiones en los fallos y medibilidad de las normas

Para separar las dos convenciones, escribo $X=x$ e $Y=m\lambda+y$ como tiempos físicos. Sea $R_a(x,y)$ la composición cruda **centrada** con prefijo browniano de altura $a$ y sufijo real de altura $m-a$, maximizada en el tiempo físico de corte $\tau\in[X,Y]$. En particular el centro de cada parte se resta antes del máximo. Los valores que comparo en (5) son
$$
 M_0=\widetilde Q_{0,m},\qquad M_m=B_{0,m},\qquad
 M_a=\begin{cases}
 R_a& R_a>-\infty,\\
 0& R_a=-\infty
 \end{cases}
                       \quad(0<a<m).
$$
El cero de $M_a$ se asigna al final y sólo si **todos** los cortes fallan. Tomar $\max(0,R_a)$ cambiaría también los valores centrados negativos viables. En el extremo puro real, si las visitas son inviables el valor es el opuesto del centro de la caja completa. El libre admite la cadena vacía.

**Objeción a un posible atajo.** No se puede justificar la medibilidad de (5) sólo diciendo que $M_a$ es semicontinuo superior. Fijemos $0<a<m$, $x=0$ y pidamos en la ventana de observación una sola marca en cada fila del sufijo, ordenadas en tiempos positivos, con la última de tiempo $\beta$ estrictamente dentro del intervalo de salidas. En las filas brownianas pidamos oscilaciones menores que uno en toda la ventana. Tiene probabilidad positiva a parámetros fijos. En $Y=\beta$ hay una cadena viable y todo corte viable da suma centrada negativa para $\lambda$ grande. La parte browniana es $\le a-a\sqrt\lambda-(\tau-X)/\sqrt\lambda$ y la de visitas es $\le(m-a)(1-g(\lambda)+\lambda b_\lambda)$ por $b_\lambda>0$ y [57, (2)](57_centro_de_forma.md). Para $Y<\beta$ la asignación de $M_a$ da cero. Esto descarta la semicontinuidad superior en ese borde.

**Justificación del supremo.** En la ventana común se enumeran las finitas cadenas posibles del sufijo. Para una cadena no vacía con primera y última marcas $\alpha,\beta$, la admisibilidad exige $X\le\alpha$, $\beta\le Y$. Su contribución optimizada es un máximo sobre $\tau\in[X,\alpha]$ de una función continua de $X,Y,\tau$, formada por el browniano, el peso de la cadena y los centros. Es continua en su dominio cerrado y medible por parametrización del intervalo en $[0,1]$. En el libre se agrega la cadena vacía con $\tau\in[X,Y]$. Las dos opciones puras se tratan por continuidad del núcleo browniano o por la misma enumeración sin el corte.

Si $x_r\uparrow x$ e $y_r\downarrow y$, las cadenas admisibles en el límite siguen disponibles y las otras quedan excluidas eventualmente por finitud y cierre. Por tanto $M_a(x_r,y_r)\to M_a(x,y)$ simultáneamente en las versiones comparadas, incluida la asignación por inviabilidad. Basta tomar un denso numerable con las dos puntas del intervalo de argumentos para calcular el supremo de la diferencia absoluta en (5). Esto prueba su medibilidad sin exigir que se alcance el supremo.

Para la comparación con el máximo restringido sobre $I^2$ se tiene la misma aproximación exterior. Una visita con piso se representa agregando la opción ficticia de peso crudo cero para toda duración admisible. Elegidas las cadenas, las restricciones sobre $u,v$ son intervalos cerrados determinados por sus primeras y últimas marcas y por $I$. Las duraciones son siempre admisibles. El dato $y$ sólo controla la última marca del sufijo y aparece en el centro afín, y $x$ entra en el primer browniano continuo. Se maximiza una función continua sobre esos intervalos, omitiendo los vacíos. Se recupera la medibilidad por parametrización y el mismo argumento de denso con extremos.

Todos los valores finitos anteriores se acotan en módulo por las cuentas totales, las oscilaciones en toda la ventana multiplicadas por el número de filas y una potencia determinista de $H$ para los centros, usando [57, (2)]. Esta cota vale también para las duraciones no comparables de los cortes sin restringir, porque permanecen en la ventana. Tiene norma segunda $O(H^K)$ para algún $K$ fijo. Cauchy–Schwarz en un fallo de probabilidad $O(H^{-2K-2A})$ permite cargar $O(H^{-A})$ a la esperanza del supremo. Así se completa (5) y el pago de la restricción en (7). La sustitución por el máximo con pisos en $I^2$ sólo usa igualdad en el acierto.

## 5. El máximo diagonal

En (8) el tiempo de llegada del prefijo es $n\lambda+v$ y el de partida del sufijo es $(n+d)\lambda+v$. Las pruebas $v=y$ si $n\ge h$ y $v=x$ en el caso contrario pertenecen a $I$. En todo $I$ el piso del sufijo es inactivo en el evento de viabilidad de las bandas exteriores. Con $j=\min(n,h)$ se tiene $s_j\ge s_d$ y la altura mayor es al menos $m/3$. Por tanto $|x-y|\le2Lw_m\le10Lw_{\max(n,h)}$. La prueba de exclusión de §2, con la tolerancia mayor $L^4s_j$, funciona respecto del máximo restringido porque sólo requiere el valor del testigo. Se obtiene $|v|\le Lw_m+C L^4 w_j$. Todo el evento suficiente se construye con las filas exteriores, sin usar siquiera una cota de la pieza central.

Para la medibilidad basta ese evento suficiente de [74]. También se puede detectar directamente una violación de (8). Fijado el conjunto de cadenas habilitadas por $Y$, el término en $y$ es afín y común a todos los $v$, de modo que se cancela contra $b_{x,y}$. Se puede recorrer $y$ por un denso con las puntas, aproximando desde arriba como en §4. Para cada $y$, $b_{x,y}$ es continuo en $x$ por continuidad uniforme del prefijo sobre el compacto. Se ensaya cada cadena en su intervalo cerrado de $v$, intersectado con $|v|\ge C L^4w_m+1/r$ para $r$ natural. Maximizar la diferencia respecto de $b_{x,y}$ en $x,v$ se reduce a funciones continuas sobre compactos, por la enumeración anterior. Esto trata la desigualdad débil aun en caso de igualdad. Para cada par fijo, el conjunto de puntos que cumplen la premisa de (8) es compacto y no vacío, como requiere [84, §1](84_bifurcaciones_en_celdas_activas.md).

## 6. Mejora independiente del dictamen · Control de las dos puntas del corte

En un cambio interior de (6), para $u,v\in I$, pongo
$$
 z=|u-v|/w_d,\qquad \Phi(t)=F_x(t)+G_y(t),
 \qquad T=\widetilde Q_{n,d}\ \text{o}\ B_{n,d}.
$$
Hay un evento exterior y uno de la pieza central, cada uno con excepción arbitraria, en cuya intersección se tiene para todos los datos de puntas de §3
$$
 F_x(u)+T(u,v)+G_y(v)
 \le \min\{\Phi(u),\Phi(v)\}
                   +s_d(C L^{1/2}-c z^2).                       \tag{R}
$$
En consecuencia el máximo en $I^2$ dista de $b_{x,y}$ a lo sumo $C L^{1/2}s_d$. En un óptimo $z\le C L^{1/4}$. Incluso a distancia de altura $\le L^4s_d/2$ del máximo, ambas puntas están en el conjunto de (8) y $z\le C L^2$.

**Prueba.** Uso los exponentes sin redondear de §1. En la pieza central [74, (1)–(2)] da
$$
 T(u,v)/s_d\le C L^{1/2}-c_0 z^2,\qquad
                  T(v,v)/s_d\ge -C L^{1/2},
$$
pues la duración relativa es $1+o(1)$ en todo el cuadrado y el piso de visitas está inactivo. Por separado tomo los eventos de [74] en las dos bandas exteriores con todas sus subbandas. Probaré allí que para $P=F_x,G_y$ se tiene
$$
 |P(u)-P(v)|/s_d\le C L^{1/2}+(c_0/2)z^2 .                     \tag{S}
$$

Si $z>H^{1/4}$, la cota en módulo para la banda exterior de altura $a=n$ o $h$, por [74, (1)–(2)], dividida por $s_d$, es
$$
 C\left(L^{1/2}+L^{80}(m/a)^{4/3}\right)(a/d)^{1/3}
             \le C' L^{80} H^{1/3+1/32}=o(H^{1/2}).
$$
La pérdida se estima usando que los desplazamientos difieren en $\le 2L^{40}w_m$. Así se obtiene (S) para este rango.

Para $z\le H^{1/4}$ tomo
$$
 j=\left\lceil d(1+z/L^{1/4})^{3/2}\right\rceil .
$$
Se tiene $d\le j\le C d H^{3/8}=o(\min(n,h))$ y $|u-v|\le L^{1/4} w_j$. Al conservar la trayectoria salvo las $j$ filas contiguas a la punta variable, el desplazamiento interpolado del corte difiere de esa punta en unidades $w_j$ a lo sumo en
$$
 \frac{2L^{40}w_m j}{a w_j}
     \le C L^{40}H^{-1/3+1/32+1/8}=o(1).
$$
El error geométrico adicional es $\le C L^{1/4}$ por [74, (4)]. Por tanto al reparar hacia cualquiera de las dos puntas la duración relativa es $1+O(L^{1/4}j^{-1/3})=1+o(1)$. La pérdida de tangente y los errores de [74, (1)–(2)] son $\le C L^{1/2}s_j$. Usando ambos sentidos de la reparación, desde el final en $F_x$ y desde el inicio en $G_y$, resulta
$$
 \frac{|P(u)-P(v)|}{s_d}
 \le C L^{1/2}\sqrt{1+z/L^{1/4}}
 \le C' L^{1/2}+(c_0/2)z^2 .
$$
La última desigualdad se ve al dividir por $L^{1/2}$ y poner $r=z/L^{1/4}$. Esto completa (S). Al restar $\Phi(v)$ queda el incremento de $F_x$ y al restar $\Phi(u)$ el de $G_y$, además de $T(u,v)$ en ambos casos. Se obtiene (R). El testigo $u=v$ en un maximizador de $\Phi$ da la cota opuesta y las consecuencias anunciadas. El argumento usa solamente estimaciones simultáneas propias de cada banda y permite aplicar la ley original de la central tras fijar los datos exteriores en su evento.

Se revisó [83] en la versión con prefijo SHA-256 33c919c3b15b.
