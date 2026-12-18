# Error condicional al cambiar una franja intermedia

**13 de diciembre de 2026.** Se cambia un intervalo de filas en un producto de tres núcleos. Los otros dos usan el libre o visitas completas, con los centros de sus propias leyes. La cota de la diferencia de medias se medirá en las unidades de la franja que se cambia, aun cuando la ventana total sea mucho más ancha. Esto permitirá telescopar los errores condicionales en varias escalas al estudiar los mismos relojes.

## 1. Datos

Sean $\nu\ge2$, $R\ge1$, $0<\gamma<1/2$ fijos, $\ell\to\infty$, $m\le\ell^\nu$. Usemos los desplazamientos de [77, §1] con $\lambda=\ell$, $s_j=\sqrt\ell\,j^{1/3}$, $w_j=2\ell j^{2/3}$. Para $0\le i<i+j\le m$, $C_{i,j}(u,v)$ es el libre de Poisson o las visitas completas en las filas $(i,i+j]$ a tiempos $i\ell+u,(i+j)\ell+v$, con puntas cerradas y sin piso. Se resta
$$
         j g_D(\ell)+b_D(\ell)(v-u)
$$
según la elección $D=L,V$ en [74, §1], con un mismo apoyo determinista para las visitas de todas las bandas. Se escribe $-\infty$ para tiempos inválidos o visitas inviables. Una banda de altura cero es el núcleo identidad, que vale cero en la diagonal y $-\infty$ fuera. Todas las leyes de Poisson se realizan con los mismos relojes de cada fila, independientes de tasa uno.

Escribamos $m=n+d+r$ con $d\ge\ell$ entero y $n,r\ge0$ enteros. Sean $f,g_0$ datos deterministas semicontinuos superiores sobre $I_m=[-Rw_m,Rw_m]$, cada uno de máximo cero, permitiéndose $-\infty$. Elegimos dos leyes puras $P,S$ para prefijo y sufijo respectivamente. En esta nota $P$ no denota la referencia browniana. Con la composición de [29, §1] sea
$$
 \begin{split}
    U_D^{\rm raw}
       &= f\star C^P_{0,n}\star C^D_{n,d}
                     \star C^S_{n+d,r}\star g_0,\\
    U_D&=\max\{-\ell^{3\nu+5},U_D^{\rm raw}\},\qquad D=L,V .
 \end{split}
$$
La palabra «crudo» en el superíndice sólo indica la ausencia de piso, una vez restados los centros. La maximización es sobre las dos puntas de $I_m$ y todos los tiempos intermedios. Las duraciones no negativas obligan a los cortes a permanecer entre las dos puntas físicas. Los máximos existen y son medibles por el argumento de [79, §2], también si se condiciona en los perfiles exteriores. Para todo $p$ fijo, $U_D$ tiene norma $L^p$ acotada por un polinomio en $\ell$ uniforme en las elecciones, por las cuentas totales en las ventanas y el piso.

Sea $\mathcal F$ la información de los relojes de todas las filas salvo las $d$ centrales. Entonces
$$
          \mathbb E\left|\mathbb E[U_L-U_V\mid\mathcal F]\right|
                                  \le C s_d\ell^{-\gamma}.        \tag{1}
$$
La constante puede depender de $\nu,\gamma,R$. El mismo resultado vale para $\max(b,U_L)-\max(b,U_V)$ con $b$ real $\mathcal F$-medible, sin pedir integrabilidad de $b$. Se condiciona en la diferencia. Una cota punto a punto para todas las realizaciones del exterior no forma parte de (1).

Además para cualquier $\alpha>0$ fijo, con fallo $O_A(\ell^{-A})$ para cada $A>0$, se tiene en ambos productos, para todo par $u,v$ de desplazamientos óptimos antes y después de la pieza central,
$$
                 |u-v|\le\ell^\alpha w_d.                       \tag{2}
$$
El piso no interviene en el acierto. Si se reemplaza la pieza central por otra cualquiera de las dos leyes en una copia independiente de sus relojes, el cambio en $U_D$ tiene módulo $\le C\ell^\alpha s_d$ con igual tipo de excepción.

## 2. Variación del dominio de las celdas activas

Tomamos $J$ como en [77, §1] con $\gamma_J>\gamma$. Elegimos $\eta>0$ cumpliendo [77, (1)] y
$$
       10^4(\nu+p_0+1)\eta<\gamma_J-\gamma,\qquad 100\eta<\alpha .
$$
En lo que sigue una excepción arbitraria es de probabilidad $O_A(\ell^{-A})$ para cada $A$ fijo. Usaremos [74] con umbral de altura $\ell^{\kappa/4}$ y exponente $\eta$, y también con exponente $\eta/100$ cuando se indique.

Para las celdas de [77, §1] con altura total $m'$ y nivel $l$ en el rango $m_b/3\le l\le m'/2$ podemos permitir
$$
        1\le R'\le\ell^{\eta/8}
$$
en lugar del radio fijo $R$. Siguen valiendo la cota $\mathbb E N_l\le C\ell^{600\nu\eta}$ y [78, (1)] con las demás definiciones intactas. Verificamos los cambios de uniformidad.

* En [74, (5)] basta que el desplazamiento inicial sea $\le C\ell^{\eta/8}w_{n+d}$ en módulo. La pendiente de la primera pieza sigue siendo comparable cuando se usa (2) de ese capítulo. En el caso $L\ge n/10$ de su prueba, la pérdida en el punto $t_0$ por la parábola a lo sumo cuesta $C\ell^{\eta/4}s_n$, absorbida por $C'\ell^\eta s_n$. En el otro caso las dos desviaciones finales en unidades $w_L$ llevan una contribución adicional de orden $\ell^{\eta/8}$, menor que $\ell^{\eta/2}$. Así se mantienen [74, (5) y (7)] y [77, (6)–(7)].
* En [77, §3] y [78, §3] los desplazamientos de interpolación del tipo $|x-y|d/(m'-l)$ son a lo sumo $C\ell^{\eta/8} w_d$ cuando $d$ es la altura que se separa del prefijo largo. Junto a $C\ell^{\eta/2} w_d$ caben en la misma ampliación $\ell^{2\eta}w_d$. Las ventanas de aplicación de [77, (5)] y de comparación con copias de [78, §2] conservan exactamente sus tamaños. La prueba de [77, (5)] está en unidades de la banda recién revelada y no usa el radio original.
* En la cuenta recursiva al final de [77] se parte de $N_l\le C\ell^{\eta/8}$ cuando $l>m'/4$. La potencia resultante está acotada por $(40(\lceil11\nu\rceil+1)+1/8)\eta<600\nu\eta$. En [78, §3], si el evento de (1) allí no es imposible por longitud, se tiene $m'/l\ge c\ell^{(128-1/8)3\eta/2}\ge\ell^{190\eta}$, suficiente para separar las $\lceil l\ell^{90\eta}\rceil$ últimas filas. En la unión de [78, §4] hay ahora $O(\ell^{\eta/8+2\nu/3})$ comienzos deterministas. El margen uno del exponente de fallo sigue siendo suficiente.

## 3. Restricción de los cortes

Se pueden invertir filas y tiempo físico en el intervalo determinista de referencia $[0,m\ell]$, reflejando todos los relojes en la recta, intercambiando los dos perfiles con reflexión de sus argumentos y mandando $(u,v)$ a $(-v,-u)$. La duración y el centro de cada pieza se conservan. Las leyes y la sigma-álgebra condicionante se transportan a los datos invertidos. Podemos por tanto tomar $n\ge r$.

Usamos primero [74, (1)–(2)] con pérdida $\ell^{\eta/100}$ para todas las bandas y tiempos en las ventanas polinómicas necesarias. Elegimos dos puntos $x_*,y_*$ donde los perfiles valen cero. Hay al menos una banda con altura $\ge m/3$. Le asignamos todo el cambio de $x_*$ a $y_*$, manteniendo desplazamientos constantes en las otras dos.
Se obtiene $U_D^{\rm raw}\ge-C_R\ell^{\eta/100}s_m$. Por la cota superior de las tres bandas y los perfiles no positivos, en cada pieza de altura $j>0$ de un óptimo, con duración $V$, es necesario
$$
           j\sqrt\ell\,(\sqrt{V/(j\ell)}-1)^2
                                     \le C_R\ell^{\eta/100}s_m.
$$
Por la identidad $x-1=2(\sqrt x-1)+(\sqrt x-1)^2$ esto implica
$$
 |V-j\ell|\le C_R\ell\left(\ell^{\eta/200}\sqrt j\,m^{1/6}
                           +\ell^{\eta/100}m^{1/3}\right).
$$
En particular ambos cortes cumplen $|u|,|v|\le \ell^{\eta/20}w_m$ para $\ell$ suficientemente grande.

Si $d>n$, tenemos $d\ge m/3$. Se restringen determinísticamente los dos cortes a la ventana anterior, de longitud $\le\ell^\eta w_d$. En el caso $n\ge d$ se usa en cambio como dominio para $v$
$$
           I'=[-\ell^{\eta/8}w_{n+d},\ell^{\eta/8}w_{n+d}],
$$
que contiene la ventana anterior y $I_m$, porque $n+d\ge m/2$. Para cada $v\in I'$ y $x\in I_m$, en la composición de las dos primeras bandas con entrada $x$ y salida $v$, se tiene por el primer punto de §2 y [74, (7)]
$$
                       |u-v|\le \ell^{6\eta}w_d
$$
para todo corte óptimo. En efecto corresponde trasladar por $v$, quedando desplazamiento de entrada $x-v$. La elección $u=v$ es viable y los tiempos en el prefijo son comparables a $n\ell$. Esto prueba (2) en ambos casos.

En todos los cortes así localizados la duración de la pieza central es comparable a $d\ell$, y su valor centrado está acotado en módulo por $C\ell^{12\eta}s_d$ usando [74, (1)–(2)]. Esto vale también para una copia, con las mismas restricciones impuestas a los dos ambientes. Evaluando en cada uno los cortes óptimos del otro se demuestra la última afirmación de §1.

Supongamos $n\ge d$. Para $v\in I'$ pongamos
$$
         F_n(v)=(f\star\widetilde C^P_{0,n})(v),\qquad
         G(v)=(C^S_{n+d,r}\star g_0)(v).
$$
La tilde usa piso cero en la altura de la banda antes de centrar, como en [77]. Extendemos $f$ a $I'$ por $-\infty$. El perfil $G$ se conserva crudo. Si es idénticamente $-\infty$ se lo sustituye en el ensayo de celdas por el perfil cero. Esto ocurre sólo en excepción arbitraria, por la prueba en $v=y_*$ de duración $r\ell$ o por identidad para $r=0$. Este perfil es independiente del prefijo. Por [77, (6)] en la versión de §2, al maximizar las dos primeras bandas con $f$ a salida fija $v$ el valor queda a distancia $\le C\ell^{4\eta}s_d$ de $F_n(v)$, a la vez para todos esos $v$ y las dos elecciones centrales. Se retiene siempre el valor $-\infty$ de $G(v)$ en los puntos que no pueden servir como corte.

Formamos las celdas de [77] en altura $m'=n+d$ y nivel $l=d$, con $F_n+G$ como función de actividad. Sólo se usa el exterior de la pieza central. Con $T=\ell^{10\eta}$ de [77, (3)], todo $v$ óptimo en cualquiera de las dos alternativas está en una celda activa, porque $2C\ell^{4\eta}<T$. Tras condicionar en el sufijo, §2 da
$$
                   \mathbb E N_d\le C\ell^{600\nu\eta}
$$
y, salvo excepción arbitraria, la cota de longitud $\ell^{128\eta}w_d$ para cada grupo formado según [78, §1].

## 4. Comparación de las medias condicionadas

En el caso $n\ge d$, a cada grupo $a$ con envolvente $J_a$ de celdas le asignamos
$$
                 I_a=J_a+[-\ell^{7\eta}w_d,\ell^{7\eta}w_d].
$$
En ese grupo se restringe $u\in I_a$, $v\in J_a$. Se incluyen todos los cortes óptimos por §3. En el caso $d>n$ se usa un único grupo, con $I_a=J_a$ la ventana determinista de §3. Si falla la cota de longitud de los grupos, suceso $\mathcal F$-medible, se puede omitir la comparación y pagar ambos términos por los momentos polinómicos y Cauchy–Schwarz.

En los grupos restantes tomamos los perfiles exteriores **crudos** $f\star C^P_{0,n}$ sobre $I_a$ y $C^S_{n+d,r}\star g_0$ sobre $J_a$, extendido el segundo por $-\infty$ a $I_a$. Se omiten los grupos donde alguno es idénticamente $-\infty$. Se admiten dominios puntuales y perfiles con puntos no viables. En la franja central usamos la versión con piso cero en crudo. En efecto, los intervalos $I_a$ son de longitud $\le\ell^{130\eta}w_d$ y las duraciones en cada cuadrado son comparables a la nominal. Así la franja central es viable simultáneamente en todos esos cuadrados salvo excepción arbitraria. Por [78, §2] se puede dar a cada grupo una copia independiente de esa franja conservando en el acierto el núcleo entero sobre el cuadrado. Las ampliaciones de los $I_a$ por $\ell^{2\eta}w_d$ son disjuntas gracias a la separación de $\lceil\ell^{12\eta}\rceil w_d$ entre los $J_a$. Se fijan los grupos antes de realizar esas copias, condicionalmente a $\mathcal F$. Se pueden usar los mismos relojes de la copia para sus dos elecciones $L,V$.

Para cada alternativa se toma el máximo entre los resultados de los grupos y el piso $-\ell^{3\nu+5}$, conservando además $b$ cuando corresponda. Se obtiene la diferencia original salvo excepción arbitraria. El costo de esta sustitución en el lado izquierdo de (1) se acota por la esperanza del error absoluto entre las diferencias. Es de orden arbitrariamente pequeño en potencias de $\ell^{-1}$ por los momentos polinómicos, también para el máximo de las copias, pues son a lo sumo polinómicamente muchas. Si se introduce $b$ se usa que la aplicación $x\mapsto\max(b,x)$ es de constante de Lipschitz uno. Esto evita usar momentos de $b$ o de las partes negativas de los perfiles.

Dados los datos exteriores se telescopan las copias independientes, cambiando una a la vez. Condicionando además en todas las demás, queda el máximo escalar de [29, (1)] con dos perfiles semicontinuos superiores de máximos reales y un umbral real. En las unidades $s_d,w_d$, por [77, (2)] en cada ley de Poisson respecto de la misma referencia, el costo en unidades físicas es
$$
                      \le C s_d\ell^{-\gamma_J+130p_0\eta}.
$$
Se usó la traslación por el centro del intervalo y se permite agrandar el cuadrado hasta longitud $w_d$ si fuera más corto, extendiendo los perfiles por $-\infty$. El umbral incluye el piso y, si hace falta, $b$. En el caso de umbral no integrable la telescopía se hace con las diferencias, integrables como se explicó arriba. Al multiplicar por el número medio de grupos, acotado por $1+C\ell^{600\nu\eta}$, queda (1) por la elección de $\eta$. En esta prueba ninguna comparación de leyes se hizo condicionando en la localización de un óptimo que dependiera de la franja sustituida.
