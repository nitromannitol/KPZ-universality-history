# Revisión adversarial de [53] · calibración e inserción interior

**13 de diciembre de 2026. Dictamen favorable a (1)–(4)** de [53](53_calibracion_interior.md), SHA-256 453c0c0a53be5e6ca10e6c5f4476c270c0d6442bc08b56941e9bb235e7b04827. No encontré una implicación inválida en la aplicación. El ajuste se puede elegir una vez para cada ley de pieza, incluido el parámetro $n$, antes de conocer los flancos. El costo $r^{-1}$ en las unidades del producto aprovecha el promedio de **ambas** caras de referencia.

El dictamen es condicional en las entradas a alturas menores de [52, §1](52_productos_separados.md) y en los resultados de calibración [36, §6](36_inclinacion_de_la_hoja.md), inserción [41, (4)](41_insercion_sin_recorte.md) y ventanas [48, §§3–5](48_ventanas_en_productos.md). Verifico a continuación el uso de esas entradas. No necesito [52, (2)–(3)] ni una expansión de varias sustituciones para esta implicación.

## 1. Parámetros, alturas y orden de límites

En [44, §1](44_base_de_la_induccion.md) las pendientes admisibles satisfacen $J_m\subseteq J_j$ para $m_0\le j\le m$. La altura del centro que se corrige es $u<m$. En (3) los flancos de alturas $d_i$ también son menores que $m$, y $d_i\ge c_0 t\ge c_0 r u\ge m_0$ a partir del umbral de $n$. Incluso si $t=m$, las entradas de [49, §1](49_propagacion_fuerte.md) que se usan corresponden exclusivamente al primer punto de esa sección. No hace falta conocer $A_m,B_m$ ni (B) a altura $m$.

Conviene separar el exponente $\alpha$ pequeño de [52, §1] y el exponente de crecimiento $\alpha_{\rm cel}=p$ de [34, (1)](34_serie_browniana.md). Por ejemplo, con $p=10000$ de [51, §1](51_ventanas_grandes.md) se pueden tomar
$$
 \alpha=\frac1{96p},\qquad \eta=\sigma=\frac{\xi}{10^4p},\qquad
 \rho=\frac{\sigma}{20},\qquad \rho_0=\frac{\rho}{2}.
$$
Al elegir $h$ por encima de los tres mínimos de [51]–[53] y $H_*\ge2h+4$ resultan [41, (1)] en sus condiciones sobre los exponentes y $\lambda_h>2$ en [48, (7)]. El valor pequeño de $\delta$ de [34]–[36] se fija antes de $n$. En [35, §3](35_ventanas_de_primera_variacion.md) basta una cota absoluta para la deriva por celda al tomar $N$ grande, de modo que $c_0$ puede afectar al umbral sin cambiar la calibración.

El orden relevante es fijar $n$ grande, tomar $\epsilon=n^{-\eta}$ y luego hacer crecer $\ell$. Para cada $n$ hay una lista finita de $r$. En cada uno se puede extraer una subsucesión con límites positivos para las tres fracciones en sus rangos compactos. Todas las estimaciones de límite superior de abajo se aplican a esa subsucesión con las mismas constantes indicadas. Esto basta para la uniformidad, también si las entradas deterministas, el umbral y la pendiente cambian con $\ell$. No se deduce una tasa conjunta para $n=n(\ell)\to\infty$.

## 2. Calibración de los sistemas completos

Escribo $l$ para la duración entera en celdas y $L=\epsilon^{-2}$ para la longitud de una celda en unidades de $u$. Si $lL\le R_e$, la prueba sobre $\epsilon K(Lx,Ly)$ con datos $f,g$ y nivel $z$ es $\epsilon$ veces la prueba sobre $K$ con datos $f(\cdot/L)/\epsilon,g(\cdot/L)/\epsilon$ y nivel $z/\epsilon$. Por (B) la diferencia se acota por
$$
          \epsilon e_u(lL)^p=d\,l^p\le d\exp(pl),
               \qquad d=e_u\epsilon^{1-2p}.
$$
La referencia de [44, (3)] tiene la ley de [28, (1)](28_suavizado_browniano.md), independiente de $\lambda$. Se usa la versión finita de las visitas de [44, §2], con el piso aplicado al máximo completo. Los dominios tienen duración positiva pues $R_e m_0^{-1/3}=o(1)$. La representación por un número finito de subcadenas en cada ventana y la continuidad de la referencia dan la medibilidad de los máximos. Para la integrabilidad bastan la cuenta de marcas en el intervalo abarcador y el piso finito en la ley real, y la suma de las oscilaciones brownianas más la duración en la referencia. No aparece el obstáculo de pares recortados de la [revisión de 36, §6](revision_36.md).

En cada duración de la lista inicial de [36, §6] la distancia de pruebas a la hoja $\mathcal S_\epsilon$ está acotada por
$$
          d l^p+\epsilon\,\mathbb E
               \|P_u-\mathcal S\|_{[0,lL]^2}
$$
en un acoplamiento de la referencia y la hoja. Para justificar que el segundo término se hace pequeño basta la convergencia en ley en el compacto de [28, §1] y los segundos momentos uniformes de [44, §4] y [36, §2]. En efecto se puede realizar la convergencia en norma casi segura en el espacio de funciones continuas en ese cuadrado y pasar a esperanza por integrabilidad uniforme. Las fuentes de la normalización y los momentos se cotejaron en las revisiones de [28, §1](revision_28.md), [44, §3](revision_44.md) y [36, §2](revision_36.md). Todo el argumento es a $n$ fijo, con $m_0\to\infty$, $e_u\le\ell^{-1/1000}$ y la lista finalmente contenida en $lL\le R_e$. Se obtienen la pequeñez y la proximidad requeridas por [36, (10)] uniformemente en $u,\lambda$.

Para $lL>R_e$ las leyes iniciales de ambos sistemas son iguales a las de la hoja escalada. [34, §1] admite esta elección separada para cada duración. Importa que el corte de la lista y las leyes añadidas se hayan definido sin referencia a la ventana de inserción. Se ajusta **todo** el sistema real, incluso en esas longitudes. Si en [36, §6] hubiera varios ceros, basta tomar el menor del intervalo compacto allí usado, pues la función es continua. Esto fija una elección determinista según las leyes. No se requiere seleccionar un centro según datos aleatorios de los flancos.

## 3. Signo de la inclinación y orientación de la marca

En unidades de celda tómense las caras $H,C$, el nivel $v$ y las variables de [35, §2] dadas por $X=v-H-C-\delta$ y $W_{\rm mov}=H-C$. Se cumple
$$
 2\delta+X(x)+X(y)+W_{\rm mov}(y)-W_{\rm mov}(x)
                 =2\big(v-H(x)-C(y)\big).
$$
En [34, (2)] inclinar $W_{\rm mov}$ con deriva $4\zeta$ equivale a usar $D(x,y)-2\zeta(y-x)$. Por tanto, al sumar $a_c+b_c(y-x)$ al núcleo de celda de ley $Q$, su escalar pasa a $\mathcal C_{Q+a_c}(\zeta-b_c/2)$. La solución $s$ de [36, §6] da $b_c=-2s$. La derivada que se iguala en ese paso es la parcial en inclinación con $a_c$ fijo.

Para verificar el orden, pongamos $A^J=\sum_l A_l^J(\zeta)$, $G=\sum_j G_j$ y $v_0(x)=x$. Con la convención bilineal $[A f](g)=\int f(x)g(y)A(dx,dy)$ de [33, §1](33_factorizacion_entrada.md), al desarrollar [36, (1)] y telescopar cada palabra dejando $P$ antes de la marca y $Q^*$ después, resulta
$$
 \mathcal C_{Q^*}(\zeta)-\mathcal C_P(\zeta)
  =\big[(A^{Q^*}-A^P)(I-GA^P)^{-1}v_0\big]
        \big((I-G(A^{Q^*})^{\mathsf T})^{-1}v_0\big).
$$
La simetría de $G$ permite leer desde la derecha los factores posteriores. La transposición intercambia las dos brechas de cada medida, conserva $\zeta$ y no conjuga los escalares. Las series se suman absolutamente por [34, (3)] y [33, (4)] con el peso exponencial de [34]. Ésta es la marca de [34, (5)] con las leyes ya ajustadas. Las dos anulaciones valen exactamente, sin hipótesis de simetría del núcleo real. El signo global que se introduce al integrar las diferencias de distribuciones para la parte positiva no altera ninguna de ellas.

## 4. Regreso al centro crudo y precio del ajuste

[36, (10)] da $|a_c|\le Cd$, $|b_c|\le C\epsilon^{-3}d$, con $C$ independiente de $\epsilon$. La identidad
$$
 \epsilon\big(Q'_u(Lx,Ly)-Q_u(Lx,Ly)\big)
              =\epsilon a+\epsilon Lb(y-x)
$$
da $a=a_c/\epsilon$ y $b=\epsilon b_c$, exactamente (1). En las unidades crudas $V-u\lambda=w_u(y-x)$, de modo que la modificación del centro de [43, (1)](43_consistencia_de_centros.md) es $-s_u a-s_u b(V-u\lambda)/w_u$. Resulta (2), con los dos signos negativos. Usando ahora $J_u$ para el tamaño del cambio de [52, §1], se tiene
$$
  J_u=|a|+|b|\le C e_u\epsilon^{-2p-1},\qquad
  E_u=e_u+J_u\le C' e_u\epsilon^{-2p-1}.
$$

Aunque $J_u/e_u$ pueda crecer con $n$, en toda ventana verdadera de diámetro $1\le R\le R_e$ el cambio tiene norma a lo sumo $J_u R=o(1)$ con el orden de límites fijado. [39, §4](39_pruebas_de_distancia.md) da (B) y las tres pruebas fuertes para el cambio, con el descuento requerido porque $H_*\ge h$ y $\rho_0\le\rho$. Se suma al costo anterior usando $R\le R^p$. En las hipótesis de una sola ley se conserva el acoplamiento al trasladar idénticamente las restricciones y copias. La cota de norma parabólica se conserva a nivel $D/2$ cuando $D\ge2$, y para $D<2$ basta una constante mayor. Así se puede usar tamaño $e'=C_1 e_u\epsilon^{-2p-1}$ con constantes fuertes uniformes en $n$ como en [52, §1]. Esto cubre la salvedad sobre exponentes de la [revisión de 41, §5](revision_41.md).

En las celdas de **cualquier** duración, la cota tras el ajuste es
$$
 d l^p+|a_c|+l|b_c|\le C d\epsilon^{-3}l^p
    =C e_u\epsilon^{-2p-2}l^p
    \le e'\epsilon^{1-2p}l^p
$$
aumentando $C_1$, pues $p\ge1$. Así se cumple incluso para $lL>|I|$ la exigencia adicional de [41, §1]. Aplicar [41, (4)] al par ajustado de tamaño $e'$ reproduce [41, (10)] con $e=e_u$. El costo del ajuste entra una sola vez.

## 5. Ventana de los dos cortes

Escribamos $\gamma_i=d_i/t$, $\tau=u/t$, $b_i=(\gamma_i/\tau)^{1/3}$ y $N=r^{1/3}$. Entonces
$$
 (2r)^{-1}\le\tau\le r^{-1},\qquad
 c_0^{1/3}\le b_i/N\le 2^{1/3},\qquad
 N^{-1/2}\le\epsilon\le N^{-\sigma}.
$$
En la última pareja basta $r\ge n^{6\eta}$ y $N\le n$. En particular $L\le N$ y $\sqrt N\le N\epsilon\le N$. Los logaritmos de los dos parámetros de [41, §5] son comparables. En unidades de celda la banda de $3N^2$ pasa a $3(N\epsilon)^2$ y el margen en altura a dos, como se requiere en [35, (1)]. Con la elección de [53, §3],
$$
     0\le T'-T_0<L\tau^{2/3}\le N^{-1},\qquad
     |I|=2U\le C T_0 N^2.
$$
El intervalo es determinista con puntas en $L\mathbb Z$. Para $n$ suficientemente grande $T_0\ge8R_0$ y para $\ell$ suficientemente grande $2U\le R_e$, $2T_0<W$ y $3\le\kappa\le C_{c_0}r\le\ell^{1/60000}$. Se puede usar $R=R_0$ en [48, (1)].

La comparación entre los topes $W$ y $T'$ es para la **diferencia de esperanzas** $L_{\rm int}$. Desde $T_0$ hasta $W$ se suman [48, (7), (10)] con tres factores, $e=E_u$ y constantes $B_1,B_2$ independientes de $n$ por el §4 de este dictamen. Los dos exteriores son referencias, por lo que la hipótesis de [48, §5] sobre exteriores reales es vacua. La mayoración de [48, (8)] para $q$ grande permite pasar al límite superior en la suma diádica con las fracciones fijadas primero. Desde $T_0$ hasta $T'$ se usa [48, (7)] una vez. El acierto en toda la caja de radio $2T_0$ sirve para la menor y conserva el testigo inferior de [48, §3]. Por eso basta [48, (9)] con $T_0$ fijo aunque el redondeo de $T'$ cambie con $\ell$.

Tras dividir por $e_u$ queda la cota (4) de [53]. El factor del primer término es $\tau^{\lambda_h}\le r^{-\lambda_h}$, el del fallo es $\tau^{(1-2p)/3}\le (2r)^{(2p-1)/3}$ y el factor común es $O(\epsilon^{-2p-1})$. Con $B$ grande fijo, $T_0=\log^B(2+N)$ absorbe en $\exp(-cT_0^2)$ las potencias fijas de $r$ y de $T_0$. De ahí el costo relativo $O_{c_0}(\epsilon^{-2p-1}r^{-2})$. No se usa un fallo absoluto de orden $N^{-A}$ como si fuera $o(e_u)$ a $N$ fijo.

## 6. Caras de referencia, margen y escala final

Para perfiles $f,g$ en unidades de $t$, definamos
$$
 f_1(x)=\gamma_1^{-1/3}f(\gamma_1^{2/3}x),\qquad
 g_2(y)=\gamma_2^{-1/3}g(\gamma_2^{2/3}y).
$$
Tienen soportes en $[-c_0^{-2/3}R_0,c_0^{-2/3}R_0]$. Con $H_0=f_1\star P_{d_1}$, $C_0=P_{d_2}\star g_2$, se obtienen en unidades de $u$ las caras
$$
 H(x)=b_1H_0(x/b_1^2),\qquad C_r(y)=b_2C_0(y/b_2^2).
$$
El flanco derecho recibe el dato por la salida. La inversión usada en [31, §1](31_pisos_en_el_maximo.md) para estudiar esa cara no invierte la pieza central. [48, (2)] da exactamente $M_{T'}=\tau^{1/3}(H\star K_u\star C_r)$, con ambos cortes restringidos a $I$. El nivel de prueba es $z\tau^{-1/3}$ en estas unidades. Son dos flancos completos e independientes entre sí y de la pieza. En una aplicación que parta de más factores hay que justificar la reunión de los flancos al tope $W$ mediante [48, §2] antes de reducir los cortes.

En unidades propias del flanco $i$ el radio es $U/b_i^2=T'\gamma_i^{-2/3}$ y la ampliación de $4N^2$ de [35, §1] cuesta a lo sumo $4c_0^{-2/3}$. Las ventanas caben en un compacto de radio $D_0=C_{c_0,R_0}T_0$. Se cumplen las condiciones de [30, §1](30_caras_brownianas.md) y la adaptación a cocientes de alturas de [38, §2](38_probabilidad_intervalo.md). Los números de filas $d_i$ tienden a infinito para cada $n,r$ y el compacto común evita umbrales según la posición exacta de los cortes.

En las bandas marginales de [41, (2)], $|x|/b_i^2\ge T_0-3c_0^{-2/3}$. Si ambos núcleos de referencia en sus compactos propios distan a lo sumo $E$ de la parábola, con $S=b_1\max f_1+b_2\max g_2$ se tiene
$$
 Y(0)\ge S-CN(1+E),\qquad
 \max_{\mathrm{bandas}}Y\le S-cNT_0^2+CNE,
                  \qquad Y=H+C_r.
$$
La primera desigualdad ensaya los máximos de los datos. La segunda usa la distancia de las bandas a sus soportes. Con $E=c' T_0^2$ y $c'$ suficientemente pequeño la diferencia excede $2/\epsilon\le2\sqrt N$.

En la hoja, por la [revisión de 36, §2](revision_36.md) la probabilidad de error mayor que $E-1$ está acotada por
$$
 C D_0^{12}\exp\!\left(-c(E-1)^{3/2}/\log^2(4D_0)\right).
$$
Es menor que $N^{-100(p+10)}/4$ para $B,N$ suficientemente grandes. A $N$ fijo se reserva otro cuarto por flanco para la aproximación uniforme con tolerancia uno del §2. Esto prueba [41, (2)] con margen suficiente, uniformemente en los datos. El evento controla todas las entradas permitidas, mientras la inserción se hace con entradas y nivel fijados antes de revelar las franjas.

Finalmente [41, (4)] en $I$ da, **después de promediar las dos caras**, una cota en unidades de $u$ de
$$
 K e'\epsilon^{-2p-2}N^{-2}
          \le C K e_u\epsilon^{-4p-3}N^{-2},
             \qquad K\le C_{c_0}\log^{C_{c_0}}(2+N).
$$
Para $z=-\infty$ también se obtiene la media por integrabilidad y paso al límite en $\Phi_z(v)+z$ al decrecer $z$. Al multiplicar por $\tau^{1/3}\le N^{-1}$ se gana $N^{-3}=r^{-1}$ en total. El error del §5 cabe en esa misma cota. Resulta [53, (3)] con las uniformidades enunciadas. No se obtiene una esperanza del módulo de la diferencia condicionada en las dos caras ni una cota para la elección de perfiles según sus realizaciones.

## 7. Alcance al sumar posiciones

Como control del uso posterior, si hay $O(r)$ términos que ya cumplen las hipótesis de (3) con $c_0$ común, la suma de sus módulos dividida por $e_u$ cuesta en límite superior a lo sumo $C\log^C(2+r)n^{(4p+3)\eta}$. Para $r$ comparable a $n$ esto es $o(e_t/e_u)$ al crecer después $n$, por $e_t/e_u=(t/u)^\xi$ y $(4p+3)\eta<\xi$. Para $r$ cercano al umbral $n^{10\eta}$ esa última absorción no se desprende de esta cuenta. La cota de [53] conserva explícitamente la pérdida en $n$, como se necesita al usar el mismo ajuste a escalas distintas. Tampoco reemplaza la expansión que justifique obtener esas sustituciones individuales.
