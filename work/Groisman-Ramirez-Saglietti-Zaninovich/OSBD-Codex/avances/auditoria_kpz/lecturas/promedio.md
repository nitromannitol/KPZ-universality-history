# N171 · Segunda lectura del promedio y las dos escalas de presión

14 de diciembre de 2026, Santiago de Chile. Revisión adversarial del agente refutar_presion_propia. Las líneas sin otra referencia pertenecen a [N171](../alternativas/coeficiente.md). Reconstruí primero las estimaciones y después cotejé los antecedentes indicados al final.

**Dictamen.** Verifiqué (Prom-propio) L7–15, 283–301 sin (CU) ni (Tangente), en los alcances de los insumos siguientes. El coeficiente propio L305–319 se obtiene agregando (Tangente). El cúbico L321–329 se obtiene del promedio y (Curvatura), incluso prescindiendo de (Tangente). Ambas conclusiones incluyen la presión de semilla. No usé el paisaje, la ley GUE ni el piso positivo de (Orden-presión). Esta lectura concede los lemas anteriores y no certifica sus pruebas. No encuentro una objeción sustantiva pendiente. El intento de uniformizar el descarte de bloques cuando la longitud del intervalo tiende a cero sí falla, como muestro en §4.

## 1. Alcance y reinicio afín

Fijo $K\Subset I$ y una ampliación interior. Admito sucesiones deterministas $r\in K$, $c=v'(r)$, $G(c)=v(r)-rc$ y los parámetros acotados de cada enunciado. La uniformidad es de estimaciones y límites. N173 L198–204 permite pasar entre compactos de precios y direcciones. Uso N017 L5–39 y N019 L5–28 con la entrada ordinaria $\mu_r$ independiente de los relojes futuros. En cada instante determinista los gradientes tienen esa ley, de media $r$, y la corriente tiene media $tv(r)$. Así $\mathbb E X_j=0$ exactamente, aun con $n=\lfloor ct\rfloor$. La semilla tiene avance $k-1$. En composición se conserva $H=-\infty$ y el peso exponencial cero en fallo. Sustituir $H$ por $H^+$ cambia esos pesos.

En L17–24 se usa N095 L20–30, 38–58, 62–76. Para un máximo afín al destino fijo se elige un origen ganador en la losa posterior y se prolonga hacia atrás hasta la entrada libre. Dada la losa posterior, el precio por desplazamiento se suma y el nuevo máximo tiene la ley del máximo afín de la duración agregada por traslación e independencia. De aquí la supermultiplicatividad y la cota **superior** $s\Delta_\lambda(z)$ para el logaritmo centrado de cada duración $s>0$. Jensen da $\Delta_\lambda\ge0$. Sólo empleo el techo $C\lambda^2w_\lambda(z)$. Para identificar [E] L43–47 con [I] L44–48, la suma sobre desplazamientos domina la media del peso máximo $\mathbb E e^{bW_t(r)}$ por traslación. Hasta $Dt$ cada sumando está dominado por esa media y el resto es exponencialmente pequeño por N095 L47–51. Las tasas coinciden con $\Phi(b,br)$, sin aproximar a tiempo finito la suma por un único peso.

Admito N068 L5–45, N078 L39–63, N079 L3–15, 77–91 y N145 L33–49 con $\chi$ continua positiva. Sólo empleo (IB) cualitativo en compactos fijos. Para $n_b=\lfloor b^{-2}\rfloor$ la interpolación del perfil reescalado es $b\sqrt{n_b}\,B_{n_b}^r(y/(n_b b^2))$. El cambio de argumento converge a la identidad y la continuidad del límite da (IB) en esta malla. No interviene ninguna tasa.

## 2. Recorte y ventanas antes de inclinar

**L29–61, 75–95.** Escribo $w=w_b(r)$ sólo en esta sección. En $t=T/(b^2w)$ el parámetro $L=(ab)^{-1}$ da $m_0=T a^2 w_{ab}(r)/w\in[T a^2,CTa^{2+\beta}]$. El evento de N078 se aplica a todos los caminos hacia la única celda que contiene la salida. Su término de oscilación es $k O(\pi)/L^2$ con $O$ en filas. Elijo $\kappa<k/32$ y $\epsilon$ con $C_0 C\epsilon^\beta\le\kappa/2$. Con $a=\epsilon A^{1/\beta}\ge1$ y exceso $\kappa a^2AT/2$, dividir por $a$ da exactamente L59, con fallo $\le C e^{-\gamma a^2AT}$. Aquí y debajo $\gamma>0$ puede reducirse y es independiente de $A,T$ una vez fijadas esas constantes.

Para el ruido ordinario $Y(i)$, el radio $\lceil y/\lambda\rceil$ y las coronas al doble cuestan $C\exp(-\gamma 2^l\lambda y)$ por N079, usando prefijos y sufijos. Basta $\lambda y\ge1$, $0<\lambda\le1$. Aplicar con $\lambda=kab/4$ e $y=\kappa aAT/b$ cuesta el mismo exponencial del recorte. La posición transversal final difiere de $j$ en menos de uno. Por ello $|i|\le O+1$ y toda salida del tubo obliga a $O\ge D-1$. La contribución es $\le3\kappa aAT-(3k/4)ab^2O$. Como $b^2 D\ge AT$ y $7\kappa<3k/4$, una salida cuesta estrictamente más que el margen hasta $-K_*$. Esto incluye un origen exterior.

**L64–70.** Para $|z-r|\le C_1 b$ comparo $t_z(1/b)$ con $t_r(1/b)$ por radios en los dos centros. A $T\ge1$ resulta $R_t(z)\ge c_1 b^{-2}$ por el reloj. Sería injustificado aplicar directamente la comparación de centros a radio $1/B_t(r)$ para todo $T$. La ventana de $N$ salidas toca un número acotado de celdas deterministas de ancho $R_t(z)$. Elijo $a_1>C_1+1$ y $a_1>2q/\gamma_0$, con $\gamma_0$ la tasa de N078. Por inclusión y (Radios),
$$
 1\le T a_1^2\le t/t_z((a_1 b)^{-1})\le C_{a_1,C_1}T .
$$
Descartando la penalización e integrando la cola a parámetro $q/a_1$ se obtiene (Ventana-variable). Para $0<d\le q$ el logaritmo se acota por $C_{q,C_1}dT/q$. Este factor $d$ permite elegir $A$ antes de subdividir.

**L97–113.** Con $\lambda=L_0 b$ y $\gamma L_0>2q$, la variable $b\sup_i(|Y(i)|-\lambda|i|)$ tiene momento exponencial uniforme a parámetro $q$. El resto se acota por $b\lambda(1+|n-i-ct|)$. El valor absoluto selecciona uno de los máximos afines a $z=r\pm\lambda$, con pérdida determinista $bt\lambda w_\lambda(r)\le C_{L_0}T$. Para esos dos máximos $t\Delta_{qb}(z)\le C_{q,L_0}T$ por comparación primero a radio $b$ y luego en el nuevo centro. La independencia inicial permite separar el momento y resulta (Positivos). Para la parte negativa basta la media cero y $\mathbb E X_j^+\le\log(1+\mathbb E e^{X_j})$.

En L111 «disjunción de relojes» significa disjunción de conjuntos de espacio y tiempo. Dos tubos pueden consultar una misma fila en épocas disjuntas. Los procesos de Poisson restringidos a esos conjuntos deterministas son independientes. El segundo tubo con otra entrada tiene éxito al nivel $-K_*/8$ con probabilidad al menos $1-8CT/K_*-C e^{-\gamma a^2AT}>1/2$ si $A$ es grande. Retornar a la primera entrada cuesta a lo sumo $K_*/8$ en altura fuera de dos errores, por comparación desde el mismo origen y usando el ancla de cada perfil. Si simultáneamente $X_0^\circ<-K_*$, fuera de (Altos) se tiene $X_0<-K_*$ y por ello $X_M-X_0>K_*/2$. La diferencia suma con signos dos incrementos centrados sobre $M$ filas. Las excepciones cuestan $C e^{-\gamma a^2AT}$ porque
$$
 \min(K_*^2/(b^2 M),K_*/b)\ge \gamma a^2AT
$$
para $b$ pequeño según $A$. Se divide por la probabilidad de éxito del segundo tubo. La independencia requerida corresponde a la copia que se usó antes de restituir la entrada.

## 3. Balance bajo la ley correcta

**L118–158.** Denoto por $D_0,D_t$ las densidades normalizadas de entrada y final respecto de la ley ordinaria. N079, Hölder y Jensen dan a cada $p$ fijo $\|D_s\|_p\le e^{C_{p,U_0} AT}$ para $s=0,t$ pues $b^2 M\le C AT$. El ancla final es $n$, y los denominadores coinciden por estacionariedad en la ley ordinaria. Puntualmente
$$
 D_0 \exp(-uX_{-M}+(u-w)X_0+wX_M)=D_t .
$$
La integral del producto crudo sobre un fallo se controla por la segunda norma de $D_t$. El producto recortado se controla por la de $D_0$ multiplicada por $e^{4U_0 K_*}$. Con la unión de tres fallos y Cauchy–Schwarz basta que $\gamma a^2$ domine $C_{U_0}+16U_0\kappa a$. Se asegura aumentando $A$ una sola vez. Ninguna exponencial negativa se separa antes del recorte.

Las tres ventanas caben en $[-9b^2D,9b^2D]$ de radio acotado a $A,T$ fijos. Cada máximo recortado es constante en vacío o $2$-Lipschitz en el ruido de entrada por la resta del ancla. El exponencial recortado y el numerador de la densidad truncado a altura fija dan tests acotados Lipschitz uniformes en $b$, aun promediando los relojes. Las segundas normas de los numeradores controlan retirar el truncamiento. Se comparan también los denominadores, ambos $\ge1$. (IB) móvil y compacidad justifican este paso uniformemente.

El signo izquierdo se comprueba con $-B_b(-Mb^2)$, incremento en sentido creciente. En la ley gaussiana, completar cuadrados con la densidad agrega derivas $\chi u,\chi w$ en los intervalos izquierdo y derecho y cero fuera. Cada ancla elimina todos los incrementos exteriores a su ventana. Recién aquí se factorizan los tres momentos con parejas $(0,u),(u,w),(w,0)$. Los productos difieren de uno en límite superior por $Ce^{-\gamma a^2 AT}$, así se toman logaritmos del producto y se resta la versión $w=0$, donde $F_b(0,0)=0$. Queda (Aditividad).

## 4. Transferencia, reinicio por bloques e intento de refutación

**L164–201.** Sea $d=u-w>0$ fijo y $m=(u+w)/2$. A la izquierda $u-d/2=m$, a la derecha $w+d/2=m$. El momento gaussiano es exactamente $e^{d\chi m y}$. Para la entrada real inclinada la comparación anterior se aplica al numerador multiplicado por $e^{dB_b(y)}$, con segunda norma uniforme por N079 y Hölder. El error es relativo pues el mínimo de la referencia es positivo a $A,T$ fijos. Para $r_m=r-\chi bm$, la identidad de centrado se verifica por
$$
 C_r(i,x)-C_{r_m}(i,x)+\chi m b^2 i
 =\chi m b^2(n+x)+bt[v(r_m)-v(r)]
 =TQ_b(m)+\chi m b^2(n+x-ct).
$$
En el mayorante L188–193 separamos las ramas en cero y cada bloque tiene longitud reescalada $\le2$. El exponencial del ruido compensado en el extremo interior tiene media uno y hacia afuera se usan incrementos independientes de deriva acotada con supremo de momento exponencial acotado. El máximo afín libre al destino $n$ depende sólo de los relojes. El piso recortado agrega a lo sumo $e^{-dK_*}$, incluso en vacío. En la comparación con el momento real se aplican Hölder de pesos $1/4,1/4,1/2$ a $D_0,e^{dX_0}$ y el fallo, y Cauchy–Schwarz para la parte recortada. (Positivos) a parámetro $8U_0$ basta por interpolación. El costo de pasar a logaritmos es a lo sumo $2e^{d K_*}$ una vez que el error es menor que $e^{-d K_*}/2$, posible por aumento de $A$ independiente de $d\le2U_0$.

**L204–231.** Para $l$ losas fijo $j_l=0$ y salida $ln$. La celda a tiempo $kt$ es $kn+I_{j_k}$. Al relajar la igualdad de los dos extremos en cada corte, el momento centrado queda acotado por
$$
 \sum_{j_0,\ldots,j_{l-1}\in\mathbb Z}\prod_{k=1}^l
       \mathbb E Z^*_{j_{k-1}-j_k}
   =\left(\sum_{j\in\mathbb Z}\mathbb E Z_j^*\right)^l .
$$
En efecto, primero se suma sobre índices deterministas. Trasladar el tramo por $-(k-1)n-j_k N$ da las dos celdas usadas en $Z^*$. La suma de los precios por desplazamiento es exacta en cada trayectoria compatible. La relajación posterior únicamente aumenta el peso. Los incrementos de índices parametrizan libremente las sucesiones con $j_l=0$. Tonelli e independencia temporal justifican la cuenta. El destino $ln$ es equivalente al origen por traslación del ambiente para el máximo afín corregido. Se toma la raíz y $l\to\infty$ a parámetros microscópicos **fijos**, obteniendo $e^{t\Delta_{db}(r_m)}$ como minorante de la suma. No se multiplica por $N$ en cada reinicio.

En un bloque lejano, sobre los pares accesibles, pongo $\xi=\operatorname{sgn}(j)$, $z=r_m-b\xi$ y $R(z)=v(z)-v(r)-c(z-r)$. Entonces
$$
 C_{r_m}-C_z=b^2\xi(n+x-i-ct)+bt[R(z)-R(r_m)]
          \le -|j|+C_{U_0}(1+T).
$$
Usé $1\le b^2 N\le2$, $|R|\le C_{U_0} b w_b(r)$ y el mismo precio de referencia en ambas restas. (Ventana-variable) a $q=2U_0$ e interpolación dan como mayorante de la suma lejana
$$
 \frac{C_{U_0}}{1-e^{-d}}\exp((C_{U_0}-2A)dT).
$$
Fijar $A$ grande permite pagar menos de $1/2$ al crecer $T$ para cada $d>0$ fijo. Se absorbe por $\exp(t\Delta_{db})\ge1$.

**Una extensión falsa.** El descarte anterior no vale uniformemente en $d\downarrow0$. Fijo $A,T,r$, escojo $j=-\lfloor 2AT\rfloor-1$, $i=jN$, $x=0$, $u=-w=d_b/2$ con $d_b=t^{-2}$. El desplazamiento $(n-i)/t\to c$ porque $N/t\to0$. El acceso tiene probabilidad tendiente a uno por N017 L9. En acceso, $H\ge0$ y $C_{r_m}(i,0)\ge-Cbt$, luego $\liminf_{b\downarrow0}\mathbb E Z_j^*\ge1$. Incluso un solo bloque lejano impide el descarte por $1/2$. En estas condiciones $t\Delta_{d_b b}(r)\le C T d_b^2\to0$. Esto explica el orden obligatorio de la subdivisión.

**L233–279.** Para $|j|\le2AT$ todo origen consultado satisface $|i|\le (2AT+1)N\le M$. El desempate lexicográfico de $i,x$ usa sólo los relojes independientes de la entrada inclinada. En acceso, integrar primero la entrada en la identidad de centrado, con el momento relativo calculado arriba, reemplaza $e^{d C_{r_m}}$ por
$$
 (1+o_b(1))e^{-dTQ_b(m)-d\chi m b^2(n+x-ct)}
       \mathbb E_{u,w}\!\left[e^{d(C_r+B_b(i b^2))}\mid\text{relojes futuros}\right].
$$
El término con $x$ cuesta $e^{O_{U_0}(1)}$. Por composición $C_r+B_b(i b^2)\le X_0+V_b$, con una única entrada hasta todos los destinos. Esto prueba (Cercanos) sin unión de $N$ cotas. Para $V_b$ la ley ordinaria final da cola $C\exp[-\gamma\min(y^2,y/b)]$. El momento a parámetro $4d/\delta$ cuesta $O_{\delta,U_0}(1)$ en logaritmo al bajar $b$ según $\delta$. Se paga la densidad inicial por separado en segunda norma. Los pesos $1-\delta,\delta/2,\delta/2$ de L250–261 dan coeficientes netos $d,d$ para $X_0,V_b$ y costo adicional $C_{U_0}\delta AT+C_{\delta,U_0}$. Al reemplazar $(1-\delta)F_b$ por $F_b$ se agrega a lo sumo $\delta d K_*$. Tras sumar los $O(1+AT)$ bloques y dividir por $T$, el error en límite superior queda acotado por
$$
 C_{U_0}\delta(A+aA)+
 \frac{C_{U_0}\log(2+AT)+C_{\delta,U_0}}{T}
 + C_{U_0}e^{-\gamma a^2AT}.
$$
El otro sentido viene de (Arriba) por $Q_b,\Delta_{db}\ge0$. Esto verifica (Transferencia) al hacer $T\to\infty$ y luego $\delta\downarrow0$ a $A$ fijo.

## 5. Subdivisión y coeficientes

**L283–301.** Primero se fija $U_0$ y un $A$ admisible, después $p$ con $\ell=d/p\le1$. Para el intervalo entero y los $p$ trozos se aplica §4 a sus diferencias positivas fijas. El orden es $l\to\infty$ en el reinicio, $b\downarrow0$ a ventanas fijas, $T\to\infty$, $\delta\downarrow0$ y finalmente $p\to\infty$. Para $p$ fijo, la aditividad cuesta en límite superior $C(p+1)e^{-\gamma a^2 AT}/T$ en unidades de tasa. Los términos principales son independientes de $T$, así que su diferencia tiene límite superior absoluto cero al bajar $b$. Para los centros $m_i$,
$$
 0\le \sum_i \frac{\Delta_{\ell b}(r_{m_i})}{b^2w_b(r)}
 \le C\sum_i\ell^2
    \frac{w_{\ell b}(r_{m_i})}{w_b(r_{m_i})}
    \frac{w_b(r_{m_i})}{w_b(r)}
 \le C_{U_0}p\ell^{2+\alpha}.
$$
El cambio de centro se efectúa a radio $b$, evitando una constante que crezca con $p$. Por $|Q'_b(s)|=\chi|v'(r_s)-c|/w_b(r)\le C_{U_0}$ la cuadratura cuesta $O_{U_0}(d^2/p)$. Ambos errores se anulan. Así
$$
 \frac{\Delta_{db}(r_m)}{b^2w_b(r)}
    =\int_w^u Q_b(s)\,ds-dQ_b(m)+o_{K,U_0,d}(1).
$$
Para $d=1$, $m=-\theta/\chi(r)$ el cambio $s=m-y$ cancela las partes lineales y da (Prom-propio). Elegir $U_0\ge U/\inf_K\chi+1$ basta para toda la familia. Se usó la comparación de radios, sin identificar $w_b$ con un múltiplo de $b$.

**L303–329.** Con
$$
 q_{r,b}(x)=\frac{v(r+bx)-v(r)-cbx}{b w_b(r)},\qquad
 f_{r,b}(\theta)=\frac{P(b,r+b\theta)-bv(r)-cb^2\theta}{b^2w_b(r)},
$$
el promedio da $f_{r,b}(\theta)=\int_{-1/2}^{1/2}q_{r,b}(\theta+\chi y)\,dy+o_{K,U}(1)$. Ahora sí incorporo N157 L7–21. La convergencia uniforme de $q_{r,b}(x)$ a $x^2/4$ en compactos da $\theta^2/4+\chi^2/48$ para $f$, pues la media de $y^2$ es $1/12$. Restar $q_{r,b}(\theta)$ deja $\chi^2/48$ en el cociente para $\Delta_b(r+b\theta)$. Para semilla, por N095 L38–57,
$$
 \min_{\theta\in\mathbb R} f_{r,b}(\theta)
   =\frac{L_c(b)-bG(c)}{b^2w_b(r)} .
$$
La convexidad global de $P$ en el precio y la brecha límite $U^2/4$ entre cada extremo $\pm U$ y cero encierran el mínimo en cualquier intervalo así fijado, para $b$ suficientemente chico según $U>0$. Se sigue el mismo límite $\chi^2/48$ y todo precio minimizante es $r+o_K(b)$.

N151 L55–70 da $w_b(r)/b\to2v''(r)$ uniformemente al promediar $v''$ en el compacto ampliado. Se obtienen entonces $\chi^2v''/24=\sigma^3/12$ para ambas presiones centradas y divididas por $b^3$. Alternativamente, de (Prom-propio) y Taylor uniforme se obtiene directamente para el cociente de $f$ con denominador cambiado a $b^3$ el límite $v''(r)(\theta^2+\chi^2/12)/2$. La brecha en los extremos es uniforme por $\inf_K v''>0$. Así se evita N157 en la vía cúbica. La sola acotación bilateral de secantes (CU) no justifica ese Taylor. El factor $1/12$ aislado corresponde a sustituir $b$ por $b/\sigma$ en el premio centrado.

## 6. Contraste posterior

V416 L1351–1411, 1549–1591, 1633–1730, V113 L55–237 y V145 L13–36 usan la versión clásica. Al conceder (CU), integrar secantes da (CS), N079 da (BE) y el techo de N095 da (UC) incluso sin término mixto. Los signos de la inclinación, el ancla, los grupos de filas y la minimización coinciden. N050 L255–330 reconstruye ese caso. Su propuesta L332–380 separa el parámetro de penalización y el tamaño del tubo. En N171 la elección $a=\epsilon A^{1/\beta}$ absorbe $C_0m_0$ por $\epsilon^\beta$ y conserva la ganancia $a^2AT$ frente a los costos $AT,aAT$. Verifiqué esa diferencia en §§2–3. N099 L5–21 distingue el reinicio afín de la concatenación prescrita para la semilla. Su vía posterior a GUE no interviene aquí.

## 7. Versiones consultadas

Fechas locales de modificación en America/Santiago con desplazamiento UTC $-03$. SHA-256 recalculados contra VERSIONES.tsv. Las rutas N se entienden desde avances/auditoria_kpz y las V desde la raíz.

| Versión | Archivo | Fecha y hora | SHA-256 |
|---|---|---|---|
| N171 | `alternativas/coeficiente.md` | 2026-12-14 23:09:31 | `8a24999564a9a150df768924ed9c3b32334242e378f4136c8fd0238523555873` |
| N017 | `prueba/01_modelo.md` | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | `prueba/03_equilibrio.md` | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N173 | `prueba/06_velocidad.md` | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N068 | `prueba/22_escalas.md` | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N078 | `prueba/25_excesos.md` | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N079 | `prueba/27_bernstein.md` | 2026-12-14 20:57:47 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| N095 | `alternativas/presion.md` | 2026-12-14 21:23:16 | `2f1758f715ba1c62c9feb55df1720ab0d528435193b6804bc637253b1ca5e739` |
| N145 | `prueba/53_browniano.md` | 2026-12-14 22:30:50 | `b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47` |
| N157 | `alternativas/tangentes.md` | 2026-12-14 22:48:11 | `02e70f1ce944234f57d3c9cc9d8e4b8680e1e4f466330815b85cc0aa8f3916a6` |
| N151 | `prueba/55_cocientes.md` | 2026-12-14 22:39:09 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| V416 | `notas/E/OSBD_limite_singular.md` | 2026-12-12 18:36:08 | `4ca3ab3cba04105914b4d2846bbec112d28b2ccf34dc0d623fdaabf14187848e` |
| V420 | `notas/I/OSBD_varias_lineas.md` | 2026-12-12 18:36:08 | `24dc17c62c30bcaa47017d0d31f9ed21138b93e5e0d47743a8d171ed42de4b70` |
| V113 | `avances/objetivo_2/coeficiente.md` | 2026-12-13 19:03:44 | `3903108a253703b4ca21a4501f26f4431192377c2934869818e2c95e3718b222` |
| V145 | `avances/objetivo_2/forma/aplicacion.md` | 2026-12-13 23:30:06 | `c70b74bfc9a3b6aadc5f674c4184d14bedd9a37948e8de3715cb05085b3dc111` |
| N050 | `lecturas/presion.md` | 2026-12-14 19:23:28 | `51c8812aa99d1aabf78eafc95237651944c802d26d231d4db42b5d0d80839a6c` |
| N099 | `lecturas/presion_celdas.md` | 2026-12-14 21:32:07 | `c66e0b3a3f5d3d10c9308e9ba7a329d2ccd060ac0dbfaa1816ebd15e6c7daca5` |
