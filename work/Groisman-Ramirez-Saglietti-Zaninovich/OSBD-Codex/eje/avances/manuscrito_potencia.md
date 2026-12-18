# Tasas del equilibrio cerca del eje

**Contactos, transporte de alturas y aproximación browniana del perfil**

**Manuscrito de investigación · Tomo XVII · 15 de diciembre de 2026**

## Resumen

Para el equilibrio ordinario de OSBD damos una tasa de potencia en la aproximación del perfil espacial por el movimiento browniano, uniforme al tender la dirección al eje. Por otra vía acotamos el exceso de contacto en dos destinos orientados a cualquier potencia menor que uno del inverso de la escala de altura.

## Modelo y convenciones

Cada fila $i$ se actualiza por $h_i\gets 1+\max(h_i,h_{i-1})$ en sus marcas de Poisson de tasa uno, independientes entre filas. El gradiente es $\eta_i=h_{i-1}-h_i$. Su media es el precio físico $r$, el flujo es $v(r)$ y la dirección es $c=v'(r)$. En el estudio de contactos se toma $M=c^{-1/2}$. En el de transporte usamos $r=Mp$ en un compacto de precios reducidos $p<0$ y entonces $c^{-1/2}\asymp M$.

## Alcances

Los parámetros son deterministas. La masa de una arista se integra sobre las filas y en tiempo físico. En los recintos de [318] se pasa a la época reducida dividiendo por $M^2$. Los errores de la comparación del perfil en [356] son uniformes cuando la escala $M$ y el número $n$ de filas superan umbrales separados. Esta revisión es interna.

## Masa y renovación

En [351] y [352] se protege la prueba exterior a cada punto. Se acota la masa con un error aditivo independiente del horizonte. En [353] la renovación en tres filas sirve para estimar la frecuencia de exteriores favorables bajo la ley con punto. En [354] se prolonga el empalme por varios niveles. El control en variación total se obtiene en media para dos datos de partida independientes, a un mismo precio y con $n\le n'\le 2n$.

## Perfil y varianza

En [355] se transporta la suma sobre una ventana contra un test de alturas. El control de actividad se hace después de integrar en el tiempo. En [356] la entrada reducida y centrada se observa con interpolación lineal en $n\,\cdot$ sobre $[-D,D]$ fijo y se divide por $\sqrt n$. Para algún $0<b\le1/20$ y todo $0<e_2<b/4$, la aproximación browniana tiene error $O(n^{-e_2})$ en distancia de Wasserstein de orden uno para la norma uniforme. El browniano tiene amplitud $\sqrt{\chi(r)}/M$, con $\chi$ la varianza asintótica por fila.

## Exceso de contacto

En [359] se toman dos destinos deterministas distintos $(x,t),(y,s)$ con $x\le y$ y $t\ge s$. A tiempos iguales, al aumentar la distancia se deduce $0\le c\chi(r)-v(r)\le C_\epsilon c^{1/2-\epsilon}$. Su prueba usa el proceso inverso del modelo libre de [357]. Las barreras de [358] permiten cambiar las alturas entre dos filas de borde sin afectar a la evolución exterior durante la losa.

## Dependencias

Las construcciones de candidatos y el intercambio están en los tomos VIII y IX. La geometría a escala adaptada y la ley con punto se desarrollan en X, XII y XIII. Se usa también la concentración afín de [329] del tomo XIV. Las versiones de las propuestas de densidad fija [DFK] y los alcances de sus revisiones se identifican en los capítulos. En ningún paso se exige una tasa de convergencia al directed landscape.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[Corr]** *Corrientes y perfiles de OSBD cerca del eje. Contacto a todas las edades y movimiento browniano sin restricción de grado*. Tomo IX de la investigación cerca del eje, diciembre de 2026.

* **[Escala]** *Paisaje de OSBD y curvatura local. Semilla y perfiles en un régimen superpolinómico*. Tomo X de la investigación cerca del eje, diciembre de 2026.

* **[Pareja]** *El logaritmo de dos visitas vecinas. Cálculo de la forma de OSBD cerca del eje*. Tomo XI de la investigación cerca del eje, diciembre de 2026.

* **[Ramas]** *Ramas y contactos cerca del eje. Caminos y transporte en el equilibrio de OSBD*. Tomo XII de la investigación cerca del eje, diciembre de 2026.

* **[Empalme]** *OSBD hasta el eje. Tracy–Widom GUE y directed landscape con centro exacto*. Tomo XIII de la investigación cerca del eje, diciembre de 2026.

* **[Calculo]** *Escalas y cálculo de los centros. Potencias, intervalos de confianza y estimación por tres semillas*. Tomo XIV de la investigación cerca del eje, diciembre de 2026.

* **[Cancelacion]** *Cancelación y anticoncentración en la forma física. Inversión de perfiles, dos premios exteriores y el resto de tres correcciones*. Tomo XV de la investigación cerca del eje, diciembre de 2026.

* **[Orden]** *El soporte de las omisiones en la forma de OSBD. Listas ordenadas, duración y precisión del centro de tres correcciones*. Tomo XVI de la investigación cerca del eje, diciembre de 2026.

* **[DFK]** Auditoría de OSBD a densidad fija. Pruebas, alternativas y segundas lecturas de diciembre de 2026. Las estimaciones que dependen de la dirección se establecen en las unidades del eje.

## Índice de la demostración

### I. Protección de los contactos

- [351 · Consultas locales y un precio auxiliar cerca del eje](#capitulo-351)
- [352 · Masa local de contacto uniforme sin restricción de volumen](#capitulo-352)

### II. Renovación y continuación del empalme

- [353 · Tres filas para transferir la frecuencia de los exteriores](#capitulo-353)
- [354 · Prolongar el empalme y comparar áreas a tasa de potencia](#capitulo-354)

### III. Transporte y aproximación del perfil

- [355 · Actividad integrada y transporte puntual en todas las escalas](#capitulo-355)
- [356 · Tasa de potencia para el perfil y la varianza](#capitulo-356)

### IV. El proceso inverso y el exceso de contacto

- [357 · Comparar perfiles finales por el núcleo traspuesto del libre](#capitulo-357)
- [358 · Dos barreras de entrada bajo la medida de candidatos](#capitulo-358)
- [359 · El exceso de contacto a una potencia de logaritmo del flujo](#capitulo-359)

---

<a id="capitulo-351"></a>

## [351] Consultas locales y un precio auxiliar cerca del eje

Extendemos [272] a una familia de sucesos exteriores protegidos. La falta de un control uniforme de la parte negativa del gradiente es relevante para el alcance de la renovación. Se puede usar sólo la parte positiva. Además podremos probar un incremento a otro precio, menos inclinado que el del contacto.

### 1. Datos y fuentes

Trabajamos con el equilibrio ordinario a $r=r(M^{-2})$, para $M$ grande, las dos puntas deterministas de [273, §1] y las aristas en $v=(i,u)$ con $-N<u<0$. Aquí $u,N$ son tiempos **físicos** y $N$ es arbitrario finito. Las alturas enteras usan los mismos relojes de Poisson de tasa uno y el ancla común anterior a los cálculos finitos. Las diferencias estacionarias se leen del pasado. Para $R\ge1$ sea
$$
 \mathcal B_R(v)=\{(x,t): |x-i|\le R,\ u-R<t<u\}.
$$
Fijemos $\rho$ grande. En cada punto sea $A_v$ un suceso de los relojes exteriores a $\mathcal B_\rho(v)$ y eventualmente de un auxiliar independiente común, conjuntamente medible en el punto y la realización. Se admiten restricciones deterministas del dominio tomando $A_v=\varnothing$ fuera de él. Escribimos $C_i(z)=J_i\cap\{e_i\le z,d_i(h)\le z\}$ de [273, §1]. Sean
$$
 \begin{gathered}
  L=\log\rho,\qquad H_\rho=\exp(L^{1/5}),\qquad
              w_*(z)=\exp[(\log(2+z))^{1024}],\\
  \mu^A_z(Y)=\int_{-N}^0\mathbb E\sum_i
           \mathbf1_{A_v\cap C_i(z)}Y_i(u)\,du,\qquad
  \Lambda_A=\sup_{z\in\mathbb Z_{\ge0}}\mu^A_z(1)/w_*(z).
 \end{gathered}
$$
En particular $\Lambda_A<\infty$ por [275, (1)], con el peso menor $w$ de [272, (1)]. En las estimaciones con resto aditivo pedimos
$$
                    0\le z\le H_\rho,\qquad z\ \text{entero}.
$$
Denotamos por $\mathfrak e$ un error de módulo $\le C\exp(-\rho^\omega)$ con algún $\omega>0$ fijo, que puede disminuir. Admite sumas y productos por factores $\exp(C(1+L)^D)$ para $C,D$ fijos, incluyendo $w_*(z)$ y $w(z)$ en este rango.

Consultamos en sólo lectura las fuentes siguientes en [DFK] el 15 de diciembre. Indicamos los 16 primeros caracteres del SHA-256.

| Texto | Versión | Uso |
|---|---|---|
| `alternativas/masa_local.md` | eb5cfed1d42cc0d0 | §§1–2, renovación a igual corte |
| `lecturas/masa_local.md` | 6ddede33644b2376 | §§1 y 6, revisión y extensión sin cota de volumen |
| `prueba/07_encaje.md` | 2bdf74abb1464766 | (Testigo), líneas 93–98, a un único precio fijo |
| `lecturas/encaje.md` | c8c9a1f144bbe9ea | §§1–2, lectura de 07 |

En la renovación de la fuente el precio vive en un compacto interior. El argumento para familias de la segunda fuente es una extensión del dictamen. Lo verificamos aquí en las unidades del eje usando los insumos de [272]–[275]. En particular no usamos ninguna estimación de masas condicionales a estas escalas.

### 2. Renovar el rectángulo anterior

Sea $E_v$ una prueba de los relojes de $\mathcal B_D(v)$, $1\le D\le \rho/2$, y auxiliares privados independientes de los relojes y del auxiliar común de los $A_v$. Admitimos elegir la prueba mediante el futuro de $u$ si su probabilidad ordinaria dados esos datos es $\le b$ uniformemente. Para $0\le b\le1$,
$$
   \boxed{\displaystyle
   \mu_z^A(\mathbf1_{E_v})\le
       C\Lambda_A w_*(z)\exp[C\log^{1024}(2+D)]\sqrt b
                    +\mathfrak e .}                               \tag{1}
$$
No hace falta que el evento exterior tenga la misma probabilidad a cada punto. Tampoco se supone que la ley de la entrada dado el exterior sea estacionaria.

Para $R$ entero grande reemplazamos los relojes de $\mathcal B_R(v)$ por los de una copia ordinaria. En el ambiente original requerimos

1. todo camino en las últimas $R$ unidades hacia cualquier fila a distancia $\le100R$ de $i$ cobra $\le16R$ marcas,
2. en el corte $u-R$ todos los gradientes $\eta_x=h_{x-1}-h_x$ de ese radio cumplen $\eta_x\le R$.

En la copia completa basta la primera condición, de probabilidad $\ge1/2$ por el conteo de [255, §2]. Entonces las alturas al tiempo $u$ en los ambientes original y renovado difieren a lo sumo en $C R^2$ uniformemente en todas las filas. En efecto en el renovado, un camino con algún cobro en la región cambiada tiene sus cobros en tres listas sucesivas, a la izquierda, dentro y a la derecha. Cada lista se realiza en el ambiente de origen prolongando por permanencia hasta ambos bordes, con posibles cobros extra. La primera, de existir, termina en $i-R-1$ por los avances de una fila, y la segunda termina en la región cambiada. La tercera no puede tener $16R+1$ cobros porque hasta ese cobro su extremo estaría a distancia $\le R+16R+1$ de $i$. En total son $\le48R$ y el mismo control vale en el original. Para la fila inicial $x$ y la terminal $y$ se tiene $x\le y$ con $y-x\le48R$ y ambas dentro del radio $100R$. Sólo se necesita
$$
             h_x(u-R)-h_y(u-R)\le48R^2 .
$$
Esto sigue de la segunda condición aun si la caída de los gradientes hacia valores negativos es arbitraria. La permanencia en $y$ conserva su altura inicial en ambos ambientes. Un camino que no cobre dentro de la región cambiada puede repetirse al otro lado al menos con el mismo valor. El argumento en ambos sentidos prueba el control, con la misma entrada a $u-R$, y por tanto la variación del déficit $d_i$ es $\le C'R^2$.

### 3. Sumar los radios sin volumen

Sea $R_0=\max(R_{\min},\lceil D\rceil)$ y $R_j=2^j R_0$. Cubrimos los fallos de las dos condiciones de §2 para cada $R_j$ por pruebas de los relojes de $\mathcal B_H(v)$ con radio de soporte $H\ge R_j$. La primera sólo requiere las últimas $16R_j+1$ marcas posibles por palabra, en radio $\le120R_j$, con costo total $\le C e^{-dR_j}$. En la segunda, por orden en los mismos relojes utilizamos (Testigo) de 07 a precio fijo mayor que todos los $r(M^{-2})$ considerados, igual que en [272, §2]. Para cada fila hay un número acotado de pruebas por intervalo diádico de duraciones $t\ge c_* R_j$, de costo $\le C\exp[-d R_j(t/R_j)^{2/9}]$, con $H=C(t+R_j)$. Por Tonelli los nulos a tiempo fijo no afectan las integrales. La unión $V_k$ de todas las pruebas de todos los radios con $R_k\le H<R_{k+1}$ cumple
$$
         V_k\in \sigma(\mathcal B_{R_{k+1}}),\qquad
         \Pr(V_k)\le C\exp(-d R_k^{2/9}).
$$
Se absorbió el factor polinómico de escalas, filas y duraciones. Casi seguramente no hay ocurrencias o hay un último $k$. En el primer caso renovamos a radio $R_0$. En el segundo renovamos a radio $R_{k+2}$, para el cual valen las dos condiciones originales, pues un fallo produciría una ocurrencia posterior.

Si $R_{k+2}>\rho$ soltamos el exterior para pagar el descarte. Por [272, (2)] y [275, (1)] la suma de estos costos es a lo sumo
$$
   Cw(z)\sum_{R_k>\rho/4}
          \exp[C\log^{100}(2+R_{k+1})-d R_k^{2/9}/2]
                 \le\mathfrak e .
$$
Así no se multiplica el error por el volumen de la región ni por $M^2$.

En los demás términos fijamos el radio antes de integrar. Los relojes cambiados quedan dentro de la protección. En la llegada se preservan $A_v$, las opciones de futuro y la condición $C_i(z+C'R^2)$ en el éxito de la copia, aumentando $C'$ a entero. Esta última condición es una implicación desde el candidato original. Retiramos las restantes condiciones sobre el nuevo ambiente. Dado el futuro, los relojes descartados son independientes de la llegada y contienen la prueba $E_v$ con sus auxiliares privados y, en el término $k$, también $V_k$. Su costo conjunto se acota por la media geométrica de las cotas marginales. El éxito de la copia tenía probabilidad al menos $1/2$ para cada punto y ambiente de partida. Al sumar,
$$
 \mu_z^A(\mathbf1_{E_v})\le
   2b\,\mu_{z+C'R_0^2}^A(1)+
   C\sqrt b\sum_{k\ge0} e^{-dR_k^{2/9}/2}
                   \mu_{z+C'R_{k+2}^2}^A(1)+\mathfrak e .
$$
Se extendió la suma positiva. El supremo $\Lambda_A$ incluye **todos** los umbrales. Por [272, §2] con la potencia 1024,
$$
   w_*(z+C'R^2)\le C w_*(z)\exp[C\log^{1024}(2+R)].
$$
La serie converge uniformemente tras este pago. Esto da (1). En particular para $k=i$ o $i+1$, $1\le y\le H_\rho$, por los mismos testigos de la segunda condición se obtiene
$$
   \mu_z^A(\mathbf1_{\{\eta_k(u)>y\}})
           \le C\Lambda_A w_*(z)e^{-dy}+\mathfrak e .               \tag{2}
$$
En efecto para los radios $H\le\rho/2$ se suma (1), absorbiendo la potencia del logaritmo en la exponencial ya que $t\gtrsim y$ y $y(t/y)^{2/9}\gtrsim t^{2/9}$. Los demás se pagan soltando el exterior como para $V_k$. Para $y$ acotado basta la definición de $\Lambda_A$.

### 4. Incremento a un precio que puede diferir del del contacto

Sean $M'$ grande, $r'=r((M')^{-2})$, y $s,a,a_0,k,m$ deterministas, con $k$ también elegible por el futuro posterior a $u$. Pedimos
$$
          (M')^8\le s\le H_\rho,\quad
          0\le a\le a_0\le H_\rho,\quad
          1\le m\le s,\quad |k-i|\le a_0+s .
$$
Tomamos $m$ entero y $Y=h'_k(u-a)-h'_{k+m}(u-a)$ en el equilibrio a $r'$ de los mismos relojes. Para todo $b_0>0$ fijo se dispone de $C_2=C_2(b_0)$ tal que
$$
 \begin{split}
  &\mu_z^A(\mathbf1_{\{|Y-r'm|>(M')^2\sqrt m\,(\log s)^{C_2}\}})\\
  &\quad\le C\Lambda_A w_*(z)
      \exp[C\log^{1024}(2+a_0)-(\log s)^{b_0}]+\mathfrak e .         
 \end{split} \tag{3}
$$
Se pueden aumentar los umbrales de $M',\rho$ según $b_0$. El caso de $m\le C_0 s$ o de distancias a $i$ acotadas por un múltiplo fijo de $a_0+s$ se obtiene cambiando los factores constantes en las cotas de soporte de la prueba y aumentando $C_2$.

En [272, §§3–4] se ensayan rectas de precio próximo a $r'$ con $\Delta=s^{-4}$, $T=\exp(C_0\log^2 s)$ y $T_j=T^{(3/2)^j}$. Hasta introducir el peso de la arista las afirmaciones valen con $M'$ en lugar de $M$. Son pruebas de los relojes anteriores a $u-a$, no del perfil ponderado. En detalle, [272, (5)] encierra $Y$ entre las diferencias de dos rectas evolutivas de horizonte $T$, salvo nulos y fallos a costo $\le C\exp(-d T_j^{5/12})$ por nivel. El segundo uso de las rectas en [272, §4] sirve sólo para acotar en la ley ordinaria el fallo del ensayo de esas dos rectas de duración $T$, a precio $\le C\exp[-(\log s)^{b_1}]$ para cualquier $b_1$ fijo al aumentar $C_2$. Se usa $s\ge(M')^8$.

Precisamos los soportes. Para las rectas a duración $T$ hacia cada uno de los dos sitios se calcula el máximo desde la entrada afín con el cono truncado a $3T+2$ filas, declarando fallo si la exploración llega al borde. Para la comparación entre horizontes de [272, §3] basta proceder igual a duración $T_{j+1}$ para ambos horizontes y todos los máximos auxiliares en un radio $C T_{j+1}$, pues las filas intermedias posibles se restringen a $3T_j$ alrededor de cada punta. La restricción a $3T_j$ en la losa corta cuesta $C e^{-dT_j}$, ya incluido en [272, §3]. En el truncamiento espacial adicional la salida del cono cuesta $\le C(1+T_{j+1})^2e^{-dT_{j+1}}$ usando el margen $3T_{j+1}+2$ para las exploraciones individuales, y análogamente para $T$. Sirve por tanto como radio de soporte de cada prueba $D=C(a_0+T_{j+1})$, o la misma expresión con $T$ para el ensayo inicial. Se usa $s\le T$. El primer radio $C(a_0+T)$ es $<\rho/2$ por $\log T\le C_0 L^{2/5}$. 

En (1) para ese ensayo inicial se absorbe $C\log^{1024}(2+T)$ tomando $b_1>b_0+2050$. En los restantes niveles que caben en radio $\rho/2$ el precio, descontado $C\Lambda_A w_*(z)\exp[C\log^{1024}(2+a_0)]$ y los errores aditivos, suma a lo sumo
$$
       \sum_{j\ge0} C\exp[C\log^{1024}(2+T_{j+1})-d T_j^{5/12}/2]
                    \le C'\exp[-2(\log s)^{b_0}].
$$
Hay $O(1+\log L)$ niveles que caben. Para los demás se tiene $T_{j+1}\ge c\rho$, luego $T_j\gtrsim \rho^{2/3}$. Soltamos el exterior y aplicamos [272, (2)] con [275, (1)] a los eventos de relojes, de duración total $a+T_{j+1}$. El costo sumado es $\le C w(z)\exp[-c'\rho^{5/18}]\le\mathfrak e$. Así se obtiene (3), usando siempre $M$ en la masa de candidatos y $M'$ en los ensayos.

La posibilidad de distinto precio será útil cuando $M$ sea tan grande que un horizonte de orden $\exp(C\log^2 M)$ quede fuera del recinto de renovación. No se ha restringido $M$ en relación con $\rho$. $\square$

---

<a id="capitulo-352"></a>

## [352] Masa local de contacto uniforme sin restricción de volumen

Aplicamos la renovación de [351] para acotar la masa condicional de [322] a todas las escalas ensayadas. El argumento debe funcionar incluso cuando $M$ es arbitrariamente grande comparado con la distancia entre los destinos.

### 1. Protección física y afirmación

Usamos los sucesos $A_v$, el radio físico de protección $\rho$, $L=\log\rho$ y los demás datos de [351, §1]. Todos los $A_v$ implican un mismo evento $A_*$, salvo nulos en la integración. Las dos puntas de [273] son deterministas. Con la arista en $v=(i,u)$, las dos inserciones de [254] y los datos de [275, (2)], ponemos
$$
   m_i=f_i+f_{i+1},\qquad
   Y(v)=\mathbf1_{\{X_F>0,\ d_G>d_F\}}\exp[d(m_i+k_i)] .
$$
Entonces, para $M,\rho$ suficientemente grandes y algún $d>0$ fijo,
$$
   \boxed{\displaystyle
    \int_{u<0}\mathbb E\sum_i\mathbf1_{A_v}Y(v)\,du
                    \le C_*\Pr(A_*)+C e^{-c_*(\log\rho)^2}.}     \tag{1}
$$
El factor de intensidad será $M^2$ al pasar de $u$ a la época reducida. No se pone en la cota aditiva ningún factor dependiente de $M$ ni del horizonte de integración.

La forma de (1) sigue la propuesta de `../avances/auditoria_kpz/lecturas/masa_local.md`, 6ddede33644b2376 §6, que en §10 identifica la versión N200 bb0f696a3a9117c0 de la prueba revisada. Consultamos en sólo lectura el 15 de diciembre el dictamen y la versión actual `alternativas/masa_local.md`, eb5cfed1d42cc0d0, con la precisión sobre auxiliares privados. Aquí la parte de déficit moderado usa semillas y un precio auxiliar. Para la de déficit alto damos los cambios a la prueba de [275], en particular la restricción que permite usar asociación con una condición exterior arbitraria.

Trabajamos en $-N<u<0$ y escribimos $\mathfrak e$ como en [351]. Sea
$$
                   z_*=\exp[L^{1/512}].
$$
Por [275, (1)] podemos soltar $A_v$ en los umbrales $z>z_*$. Entonces $\mu_z^A(1)/w_*(z)\le C e^{-L^2/2}$ porque $w$ usa potencia logarítmica 100 y $w_*$ usa 1024. Probaremos para $z\le z_*$ que
$$
       \frac{\mu_z^A(1)}{w_*(z)}
         \le C\Pr(A_*)+\tfrac12\Lambda_A+\mathfrak e .              \tag{2}
$$

### 2. Déficits $0\le z\le\min(z_*,M^{1/20})$

Sea $r=r_0(1+z)$ con $r_0$ entero grande fijo, $S=r^{200}$ y
$$
             M'=\min\{M,z_*^{40}\}.
$$
Se cumple $r\le(M')^{1/10}$ para $M,\rho$ suficientemente grandes. Aplicamos [256, (1)] con $K=r$ y $\epsilon=1/r$, para candidatos de [273] con $A_v$. El término principal queda multiplicado por $\Pr(A_*)$. En efecto los cambios de [256, §§3–4] tienen lugar en $\mathcal B_\rho(v)$, pues la contracción mueve sólo el cono de una unidad con $k_i\le r$ y las nuevas marcas siguen un óptimo de longitud $\le S(1+1/r)$ o quedan en la fila vecina. Se preserva $A_v$ hasta el ambiente de llegada. Después del cambio de ley y del conteo de las inversas se usa $\mathbf1_{A_*}$ común en [256, (5)], con el cruce único de [273, §2]. El término es a lo sumo $C r^{203}\Pr(A_*)$ como en [273, §4]. El fallo por $k_i>r$ se cubre explorando el cono hasta $r+1$ marcas o hasta agotarlo. Es un ensayo en radio $r+3$, de probabilidad ordinaria exponencial por [255, §3]. Por [351, (1)] cuesta $C e^{-d' r}\Lambda_A w_*(z)+\mathfrak e$.

Queda el fallo de $V_i(S,1/r)$ de [256, §1]. Para todo $q>0$ fijo tiene precio
$$
                       C_q r^{-q}\Lambda_A w_*(z)+\mathfrak e.     \tag{3}
$$
En la entrada a $u-S$ los incrementos de altura **derecha menos izquierda** del equilibrio verdadero son mayores o iguales que los del equilibrio a $r((M')^{-2})$ en los mismos relojes, por orden de los gradientes. Por tanto basta excluir [257, (5)] para el segundo equilibrio. Sólo este paso usa la sustitución del precio. La existencia del orden a precios deterministas es la usada en [272, §2], con la realización a partir del pasado de [306, §1]. Los nulos se integran a tiempos deterministas.

Con $D_0$ entre $r^{196}$ y $4S$ aplicamos [257, §3] hasta el primer $D_J\ge(M')^{24}$ como en [273, §3]. Así $D_J\le2(M')^{144/5}$, $b_J\le(M')^{1/2}$, y la suma de las longitudes de los intervalos sucesivos es $\le C D_J$ por crecimiento geométrico. Los tres ensayos de semillas del nivel $j<J$ se leen con radio $\le C D_j^2$ alrededor de $v$. En efecto las filas están desplazadas en total $O(D_{j+1})$, la duración es $\le D_j^{13/10}$ y $S\le D_0^{200/196}$. Entre dos extremos se usan sólo sus filas intermedias. Estos radios caben en la protección pues $M'\le z_*^{40}$. Por [351, (1)] y [257, (6)] su costo sumado por $D_0$ se acota por
$$
  C\Lambda_A w_*(z)\sum_{j<J}
        \exp[C\log^{1024}(2+D_j)-d' D_j^{1/20}]
         +\mathfrak e
       \le C'\Lambda_A w_*(z)e^{-d''D_0^{1/20}}+\mathfrak e.
$$
En el nivel terminal usamos [351, (3)] con $s=m=D_J$, $a=S$, $a_0=C D_J$, $b_0=1026$ y el mismo $M'$. El desvío requerido es al menos $M'D_J/2$, mayor que la tolerancia para $M'$ grande por $D_J\ge(M')^{24}$. El exponente negativo domina la pérdida en $a_0$ y deja al menos $(\log M')^{1025}$. Se cumplen los márgenes de [351] porque toda potencia fija de $z_*$ es $o(H_\rho)$.

Se suman los $\le4S$ valores de $D_0$, con $S\le(M')^{20}$. El resto de [257, §4] sólo pide conteos de los últimos $S$ tiempos en radio $\le C S$ con fallo ordinario $\le C e^{-d' r^{1/2}}$. Para el cono basta detectar la salida del radio $4S$ y en los ensayos de palabras se usan las de desplazamiento $\le4S$. Por [351, (1)] este costo cabe en (3) aumentando el umbral de $r$. La parte determinista de [257, §4] se aplica con la entrada verdadera. Esto prueba (3). Tras dividir por $w_*(z)$, $r^{203}/w_*(z)\le C r_0^{203}$ y se elige $r_0$ suficientemente grande en los dos fallos para obtener (2).

### 3. Déficits $M^{1/20}<z\le z_*$

#### Escalas y pagos de fallos

Usamos $h,P,W,Z,L_1,a,S$ de [275, (3)], escribiendo $L_1$ para el parámetro que allí se llama $L$. Valen $M\le h^{1/5}$, $Z=W^4$, $S=2a$, $a=L_1 g_0(L_1)$ y
$$
            \log S\le C(1+\log(2+z))^{64}\le C' L^{1/8}.
$$
Así $S^D\le H_\rho$ para todo $D$ fijo si $\rho$ es suficientemente grande. Todas las modificaciones en filas y tiempo de radio $O(S)$ anteriores a $u$ conservan $A_v$. Para umbrales hasta $Z$, llamamos error al precio
$$
       C_b\Lambda_A\exp[-(\log h)^b]+\mathfrak e
$$
disponible para cada $b>0$ fijo elevando si hace falta el umbral de $M$. Las listas de pruebas en [275, §§2–6] cuestan este error en $\mu^A_Z$ cuando allí se indican fallos pequeños. Detallamos el alcance.

* Para las de relojes de duración y alcance $\le C S$ se usa [351, (1)]. Se aceptan auxiliares privados. Los conos se truncan en el borde de las listas de filas o a radio adicional $C S$ con fallo exponencial en $S$ por la cuenta de palabras. Si se añaden relojes de tasa $\le1$ la misma cuenta admite aumentar $C$. Se pagan $\log w_*(Z)$ y $C\log^{1024}(2+S)$, acotados por potencias fijas de $\log h$.
* Para [274, (2)] se usa el procedimiento de [274, §5] a escala $s=P,L_1,a,S$. Se verifica [274, (1)] porque $\sqrt{\log P}\ge\log^2 h$. Los libres afines, el máximo restringido y los techos de los conos en [274, §§2–3] son pruebas de relojes de las anteriores. Para los incrementos de perfil de [274, (6)] y de su §3 se toma [351, (3)] con $M'=M$, parámetro $4s$, posiciones y antigüedades de módulo o desplazamiento $\le C S$ respecto de $v$, $a_0=C' S$. Se tiene $s\ge M^8$, y los factores alrededor de $(\log s)^{C_2}$ caben en las tolerancias de [274, §§2–3] para cualquier $C_2$ fijo. En especial $M^2\sqrt{R_s}(\log s)^{C_2}=o(\sqrt s L_s^{-3})$ con $L_s,R_s$ de [274]. Se paga la pérdida en $a_0$ eligiendo $b_0$ suficientemente grande antes del umbral. No se presume que las réplicas de [274] sean independientes en la medida con exterior. Se usan sus estimaciones ordinarias de los libres y la comparación determinista con el perfil.
* Para las cotas $|\eta|\le h$ se usa [351, (3)] con $s=h^2$, $m=1$ y $a_0=C' S$. Aquí $s\ge M^8$ y $M^2(\log s)^{C_2}=o(h)$. La elección de exponentes en las tres clases de pruebas permite la unión sobre cualquier lista determinista de longitud polinómica en $S$ y trasladada con $v$. En efecto todos los logaritmos de las escalas $h,P,L_1,a,S$ son comparables a potencias fijas positivas de $\log h$.

#### Las dos modificaciones de intensidad

En los pasos deterministas y de cambio de medida de [275] escribimos $\mu^A$ para la integral sobre $A_v\cap J_i$, sin las restricciones de déficit. Se puede verificar
$$
 \begin{split}
    \mu_z^A(1)&\le C\mu^A(E)+\text{error},\\
    \mu^A(E)&\le4\mu^A(E,Q_{\chi_0}^c)+\text{error},\\
    \mu^A(E,Q'_{\chi_0})&\le\text{error}
 \end{split}                                                       \tag{4}
$$
con las mismas condiciones $E$ de [275, (4)], lista elegida $\chi_0$ y competencia lejana $Q$. Para $Q'$ se precisa abajo el uso de una restricción local.

En la primera línea la banda de aumento de tasa de [275, §3] tiene radio $2P$ y duración $P$. La variación de alturas, la densidad $\le2$ fuera del error y la ganancia del óptimo se usan antes de soltar las condiciones de partida. Se conserva el exterior y el futuro. En la segunda línea se representa $E$ mediante la fórmula factorial para la lista elegida hasta $i$ desde $u-S$. Se retiene el indicador $A_v$ evaluado en la configuración **con** la lista reinsertada. A lista fija la tasa se aumenta sólo en $\mathcal R_\pi$ de [275, §4], región disjunta de esa lista y en radio $O(S)$ alrededor del punto. Se conserva $A_v$. Al añadir, $E_\pi$ sigue siendo decreciente como allí, sin pedir monotonía de $A_v$. La competencia $Q_\pi$ hace perder ese evento salvo fallo de probabilidad $\le C e^{-d'Z}$ en el sorteo adicional. El costo integrado del fallo cabe en el error por $\mu^A(E)\le\Lambda_A w_*(Z)$ y $\log w_*(Z)=o(Z)$. Para la cota inferior de la densidad de la ley aumentada respecto de la original se aplican en la configuración con la lista los controles de conteo de [275, §4] sobre la región entera y sobre cada caja de la partición. Los fallos se pagan tras volver por Mecke, mediante la primera clase de pruebas de esta sección. Se preserva la cota $o(1)$ de aquel logaritmo de densidad en las listas regulares. La irregularidad se paga por la segunda clase. Esto prueba las dos primeras líneas.

#### Asociación y conteo con el exterior

En la tercera línea de (4) exigimos en $Q'_\pi$ que el camino se mantenga dentro de $|x-i|\le 10S$ en su mitad. Esto basta porque los caminos usados para la contradicción de [275, §6] permanecen en $\mathcal B$ de [275, §4], contenida en ese radio por $c<1$ y $R_S=o(S)$. Para usar la inclusión de [275, §5] tomamos el evento creciente de existencia en el fondo solo, conservando el radio y permitiendo ignorar cobros verticales. La cuenta de tiempo en $\mathcal U_\pi$ se refiere a la trayectoria. Al retirar las marcas de $\pi$ que el camino evitaba, la misma trayectoria sigue disponible. Su precio ordinario en el fondo es pequeño por [274, (3)] para cada lista regular, pues las secciones siguen acotadas por $C R_{L_1}\le L_a$.

Condicionamos, a lista fija, en el exterior de $\mathcal B_\rho(v)$ del fondo, antes de aplicar asociación. Esto fija el futuro, la entrada a $u-\rho$ en diferencias y el indicador $A_v$ después de insertar la lista, dado también su auxiliar. Para fijar la entrada a $u-S$ condicionamos además en la parte anterior a $u-S$. La prueba creciente está dentro de la región aún ordinaria, por el radio $10S$ y por las fechas de ambas mitades. Los cortes en los extremos no cuestan por las convenciones y la ausencia de marcas en fechas fijas del fondo. Así conserva su precio ordinario. El evento $E_\pi$ de [275, §4] es decreciente en los relojes restantes a entrada fija. Se acota la intersección por el producto condicional, se reintegra la lista y se usa $\mu^A(E)\le\Lambda_A w_*(Z)$. Esto demuestra la tercera línea con la restricción indicada.

La contradicción de [275, §6] se aplica ahora en cada realización a los candidatos con $A_v$. En el buen caso de (4) uno de los dos máximos laterales creció en las últimas $S$ unidades hacia el nivel de [275, (8)]. Los fallos adicionales de banda, de perfil o de irregularidad son errores por las pruebas ya indicadas. El conteo de niveles, aumentos y aristas de [275, §7] es simultáneo en el punto. Por tanto tras soltar los $A_v$ conservando $\mathbf1_{A_*}$ se obtiene
$$
      \mu_z^A(1)\le C S Z^2\Pr(A_*)+
               C'\Lambda_A/h+\mathfrak e .
$$
En particular, en la comparación por asociación no se sustituyó $A_v$ por $A_*$ antes de completar el cambio de ley. Puesto que $\log(S Z^2)\le C(1+\log(2+z))^{64}$ y $h\ge M^5$, esto da (2) también en el segundo rango.

### 4. Absorber y sumar las masas

Por finitud del supremo resulta
$$
           \Lambda_A\le C\Pr(A_*)+C e^{-L^2/2}.
$$
En la clase $m_i+k_i=l\le z_*$ del contacto de (1) usamos $C_i(l)$ de [275, §7]. Cuando $l$ es grande una de las dos partes positivas de los gradientes o el conteo del cono supera $l/4$. Por [351, (1)–(2)] y la exploración truncada del cono de §2, el precio es $\le C\Lambda_A w_*(l)e^{-d'l}+\mathfrak e$. Las clases acotadas cuestan $C\Lambda_A$. Como $\log w_*(l)=o(l)$ se suma con el factor $e^{dl}$ eligiendo $d$ suficientemente pequeño. También $\exp(d z_*) z_*\mathfrak e$ se absorbe pues $z_*=\rho^{o(1)}$. Para $l>z_*$ se aplica [275, (2)] con exponente mayor que $d$, soltando los exteriores, a precio $\le C e^{-d'' z_*}$. Se envía $N$ a infinito por monotonía y se obtiene (1).

En una partición numerable determinista del pasado en celdas $C$, con recintos $U_C$ que contienen $\mathcal B_\rho(v)$ para $v\in C$, definimos
$$
      w_C=\int_{u<0}\sum_{i:(i,u)\in C}
                          \mathbb E[Y(v)\mid\mathcal O_C]\,du .
$$
En particular $w_C$ es finito casi seguramente, con suma de medias finita por [275]. Tomamos $A_v=\{w_C>C_*\}$ en cada celda y $A_*$ igual a la unión. Por (1), restando $C_*$ por la suma de las probabilidades, obtenemos
$$
                 \boxed{\sum_C\mathbb E(w_C-C_*)^+
                               \le C e^{-c_*(\log\rho)^2}.}       \tag{5}
$$
En las celdas de [318] a cada nivel usamos el cambio $(i,u)\mapsto(u/M^2,i-u/M^2)$. Cabe tomar $\rho=n^\delta$ con $0<\delta<\theta/2$ fijo, pues los márgenes en tiempo físico son al menos $M^2 S$ y los transversales al menos $R/2\gtrsim n^{\theta/2}$. Un paso en la caja de protección cambia la coordenada transversal en $\le 2\rho$. Tenemos $m_C\le C_d w_C$ por $I\le m_i^2$ en el contacto y el mismo factor $M^2$ en (1) de [322]. Al dividir por $\mathfrak m_n\ge1/2$, (5) implica
$$
             \nu_n\{\exists j\in\mathcal J_n:
                    w_{C_j}>2C_*\}\le C e^{-c'(\log n)^2}.        \tag{6}
$$
En efecto allí $w_C\le2(w_C-C_*)^+$ y hay $O(\log n)$ niveles. Este límite de masa es constante en los parámetros y no descarta la excepción aditiva de (5). $\square$

---

<a id="capitulo-353"></a>

## [353] Tres filas para transferir la frecuencia de los exteriores

En el traslado de [306, (5)] el precio factorial para imponer una separación en una sola unidad física impide retener una potencia completa de $n$. Usamos una ventana creciente de tiempo físico. Se conserva la comparación por niveles de [306, (3)] para otras tareas, en particular las pruebas del interior de una hija.

### 1. Un cambio de ley a tiempo físico

Sean el equilibrio de [306, §1], $M=c^{-1/2}$ suficientemente grande, los destinos $0,n$ en la época cero y
$$
    I=I_{0n},\quad m_i=f_i+f_{i+1},\quad
    \mathfrak m_n=\int I\,d\lambda,\qquad
    d\nu_n=I\,d\lambda/\mathfrak m_n .
$$
Aquí $\lambda$ integra en la época física $u<0$ del punto, suma las filas $i$ y promedia los relojes ordinarios sin inserciones. Usamos los pesos en alturas físicas enteras. Para un entero $l\ge2$ renovaremos los relojes de $i,i+1,i+2$ en $(u-l,u)$. En la parte buena, el éxito que se especifica en §2 produce una separación ordinaria de los dos elegidos inferiores en fila baja $b=i$ y época física $s\in(u-l,u)$. Si en esa parte buena un evento marcado $E$ fuerza un mismo evento ordinario $A$ tras el éxito, entonces
$$
           \boxed{\nu_n(E)\le C e^{-d l}+C e^{C' l}\Pr(A).}       \tag{1}
$$
La implicación se requiere casi seguramente en los sorteos exitosos. $A$ no consulta el punto original oculto. Los auxiliares conservados tienen una ley común independiente del ambiente y del punto, y la renovación es independiente de todo lo anterior. Las constantes son uniformes en $M,n,l$ una vez superado el umbral de $M$.

Usamos las fuentes de [DFK] consultadas en sólo lectura el 15 de diciembre. Todas las versiones se indican por prefijo del SHA-256.

| Fuente | Versión | Paso |
|---|---|---|
| `alternativas/tres_filas.md` | ac5fcbeaf2b047af | §§1, 3–4, imposición de la separación |
| `lecturas/tres_filas.md` | abd340e86da94255 | §§1–3 y 6.1, revisión y cambio de ventana |
| `alternativas/continuar.md` | 607b10837aba39d6 | §2, frecuencia en ley marcada |
| `lecturas/continuar.md` | 91194eb30717138f | §1, comprobación del cambio de fechas |

La sustitución de la entrada usa [327, (2)], que trabaja en tiempo físico con el precio del eje. El cambio de ventana se comprobará en época **reducida** y con las posiciones de [318]. No usamos las probabilidades del interior cuando $c$ varía.

### 2. Forzar el cruce

En $I>0$ pedimos
$$
            m_i\le l,\qquad h_i(u)-h_i(u-l)\le C_0 l .
$$
Su complemento tiene probabilidad marcada $\le C e^{-dl}$. En efecto el primer fallo está en [306, (2)]. En el segundo con el primer requisito, por [275, §7] el candidato cumple $e_i,d_i(h)\le l$ en $J_i$ y $I\le l^2$. Usamos [327, (2)] en la arista **antes de imponer $D>0$**, con los dos destinos presentes y $k=i$. Esa prueba de crecimiento es para toda la medida de candidatos al umbral $l$. La constante $C_0$ es uniforme. El factor $l^2$ se absorbe en la exponencial, usamos $\mathfrak m_n\ge1/2$ y dejamos crecer el horizonte. Las longitudes acotadas se cubren aumentando $C$.

Escribamos $a=i+1$, $b'=h_i(u)+f_i$, $P_z,Q_z$ para los premios futuros desde $z$ a los dos destinos. Siguiendo [306, §2], $F,G$ son sus alturas sin inserciones y $d_0,d_n$ las diferencias por el orden de dos inserciones. Por las desigualdades allí demostradas,
$$
 \begin{gathered}
     b'>\max(h_{i-1}(u),h_a(u)),\qquad 0\le d_0<d_n\le f_i,\\
     b'+P_i>F,\qquad 1+P_a\le P_i+d_0,\\
     1+b'+Q_a>G,\qquad Q_i+d_n\le1+Q_a .
 \end{gathered}                                                     \tag{2}
$$
Tomamos $K=\lceil(C_0+1)l\rceil$. Reponemos con ley ordinaria las tres filas en la ventana indicada y pedimos estos conteos completos en sus tercios consecutivos.

| Fila | Primero | Segundo | Tercero |
|---|---|---|---|
| $i$ | $K$ | $0$ | $d_0$ |
| $a$ | $0$ | $1$ | $0$ |
| $a+1$ | $0$ | $0$ | $0$ |

Dado el ambiente original, la probabilidad de éxito es
$$
              e^{-3l}(l/3)^{K+1+d_0}/(K!\,d_0!)\ge e^{-C'l}.
$$
Al final del primer tercio la fila $i$ llega a un nivel $B\ge h_i(u-l)+K\ge b'$. La fila $i-1$ no cambia respecto de su trayectoria original. En la única marca de $a$ se avanza estrictamente desde $i$ pues $B>h_a(u)\ge h_a(u-l)$. Las últimas marcas de $i$ eligen quedarse. Al llegar a $u$ las alturas en $i,a$ son $B+d_0,1+B$, y todas las demás son a lo sumo las originales con el mismo anclaje. En efecto $a+1$ no se actualiza y la comparación se propaga por monotonía a su derecha.

Para el destino cero, $i$ gana en el corte $u$ frente a $a$ admitiendo empate y supera las demás filas por (2). En caso de empate elige $i$ por el desempate inferior de [306, §3]. Hacia $n$ gana $a$ estrictamente. Las trayectorias pasadas hasta esa marca de $a$ son comunes, y desde el corte no se vuelven a tocar por la herencia de los elegidos inferiores. Así se tiene la separación anunciada. A punto fijo la ley marginal del ambiente renovado es la ordinaria. Tras acotar $I/\mathfrak m_n\le 2l^2$ en la parte buena y soltar las restricciones de partida,
$$
 \nu_n(E,\text{parte buena})
   \le 2l^2 e^{C'l}\int_{u<0}\sum_i
        \Pr(A,\ b=i,\ s<u<s+l)\,du
   \le 2l^3 e^{C'l}\Pr(A).
$$
La última desigualdad usa la unicidad de la separación ordinaria en una misma realización. La causalidad de la entrada es la de [306], a épocas deterministas, con los nulos integrados por Tonelli. Esto prueba (1) ajustando $C'$.

### 3. Localización y frecuencia en ley marcada

En las unidades de [307] ponemos $u_*=u/M^2$ y $s_*=s/M^2$. En la llegada de §2 se tiene $b=i$ y
$$
                   0<u_*-s_*<l/M^2\le l .
$$
Tomamos $l=\lfloor a_0\log n\rfloor$ para $0<a_0\le1$ fijo suficientemente pequeño al final de cada aplicación. Se obtienen las mejoras siguientes para algún $\kappa>0$ que puede cambiar y depender de las tolerancias.

1. El precio de [308, (7)] baja a $C_\epsilon n^{-\kappa}$.
2. En [318, (2)] se puede usar $C n^{-\kappa}$, con las mismas condiciones de §§3–4 de esa nota y [321, §1], para el punto en ley $\nu_n$. Se admiten también los índices comunes de [318] con otro tamaño $n'\in[n,2n]$, a igual precio.

Para la primera, los fallos de (7) de [308] implican en la llegada los de (6) de allí con los umbrales ajustados por factores constantes, pues las tres longitudes crecen al menos como potencias fijas. En (1) basta elegir $C'a_0$ menor que la mitad del exponente de (6).

Para la segunda se amplía el requisito ordinario de [318] hasta todas las celdas de la fila $b$ a épocas en $[s_*,s_*+\log n]$. Damos las comprobaciones. En el centro entero candidato $(b,\lfloor s_*\rfloor)$ basta el intervalo de épocas desde $\lfloor s_*\rfloor$ hasta $\lfloor s_*\rfloor+1+\log n$. Las celdas posibles son a lo sumo cuatro por índice ya que $1+\log n<\min(S,d_j)$ en [318, §1]. Los corrimientos de centros respecto del entero tienen módulos a lo sumo $S/2+1+\log n$ en época y $R/2+1+\log n$ en transversal.

* En [318, §3] el corte $2$ sigue a la separación por lo menos en $3S/2-1\ge S$ y el corte $3$ cae antes de $s_*+4S$. Queda margen hasta el presente por [316, (2)] en el rango $N/4\le j\le N/2$, $N=\log_2 n$. La cota de [318, (5)] sigue por monotonía de [316, (1)] y [317, (1)]. Las consultas a los cortes $-2,2,3$ caben en la ampliación de índice fijo de [315] y [318]. En los dos últimos se conserva la separación respecto del centro entero por una fracción fija de $S$. El número acotado de candidatas mantiene las cotas de los ensayos de [288] y [315, §4].
* En [318, §4] para el fondo se usa el mismo $W_k$ común de [315, §2] a centro entero fijado y se toma el mayor índice fallido en la lista ampliada de candidatos de cada corona. La probabilidad condicional se calcula en el recinto determinista de cada candidata, con la misma cota de Markov y a costo de unión acotado. El dato exterior de cada corona sigue dependiendo sólo de los relojes de esa corona. Se conserva así la independencia entre las pruebas de coronas distintas y el precio exponencial en el número de índices. En los premios locales para cada candidata sigue habiendo a lo sumo una opción cerca del centro entero, por la distancia $\sigma_0 S$ entre las opciones. Las dos restantes se ensayan como en [315, §4] a distancias entre fracciones positivas fijas y acotadas de $S$, reuniendo las pruebas de cada lado.

Esto da para la frecuencia ordinaria ampliada un fallo $\le Cn^{-\kappa_0}$ con $\kappa_0>0$ independiente de $a_0$. El rectángulo cambiado está dentro de todos los recintos del punto marcado, pues los desplazamientos son $\le l$ y $\le2+l$ frente a los márgenes de [318, §1]. Como en [318, §5] las alturas ancladas, los premios, el requisito sobre caminos que evitan el recinto y las probabilidades de las pruebas internas integradas con ley ordinaria se leen sólo en los exteriores. Las celdas del punto están en la lista ampliada de la llegada. Aplicamos (1) con $C'a_0<\kappa_0/2$. Las decisiones de [321] se toman desde la misma lista finita de opciones. Para $n'$ en el rango indicado los cambios acotados de los extremos de índices se tratan como en [318, §2], aumentando si hace falta la ventana a $1+\log(2n)$ desde el entero. Esto prueba la segunda mejora.

### 4. El test de alturas en el exterior

El precio de [324, (2)] baja también a $C n^{-\kappa}$ con $\kappa>0$ fijo. En efecto el único uso de [308, (7)] en esa prueba es el recorte inicial de la lista a $n\le -u_*\le n^2$ y $|i-u_*|\le n^{3/2}$, ahora de costo de potencia inversa por §3 y $1<1/(2\Theta)\le1/(2\theta)<2$ de [307]. Los otros precios son $O(e^{-d N})$ y $n^{-1/20}$ por [324, §2]. Para el fallo dentro de la lista se conserva el traslado de [306, (3)] con $l=\lceil N\rceil$, que preserva el perfil hasta un cambio controlado por $l$. La renovación de tres filas no se ha usado para controlar el cambio de las alturas en esa lista. $\square$

---

<a id="capitulo-354"></a>

## [354] Prolongar el empalme y comparar áreas a tasa de potencia

Combinamos [352] y [353] con las pruebas de [319]–[323]. Un empalme observado a una profundidad fija se prolonga revelando los relojes de a un nivel. En cada continuación se conservan las restricciones de las dos franjas que quedaron visibles.

### 1. Resultado y preparación

A precio común $r=r(c)$, $M=c^{-1/2}$, sean $n\le n'\le2n$. En las leyes con punto $\nu_n,\nu_{n'}$ de [306] sea $Y_n=(I_{0n},B_{0n})$ el par en el punto antes de imponer las inserciones virtuales, calculado sobre el fondo con las pruebas de [254, §1]. Escribimos $G_j$ para los datos de [322, §1] a las escalas de [318]. Tomemos
$$
       N=\log_2 n,\qquad j_0=\lfloor2N/5\rfloor,\quad
       j_b=\lfloor N/3\rfloor,\qquad j_1=\lceil(N+1)/4\rceil .
$$
Los índices se usan en común para los dos tamaños. Sea $\pi_{n,r}$ la ley marcada de $Y_n$ y $K_{j,n}$ su ley condicional dado $G_j$. Para los datos de partida independientes existe $e>0$ tal que
$$
 \boxed{\displaystyle
   \mathbb E d_{\rm TV}(K_{j_0,n},K_{j_0,n'})
              +|\mathfrak m_n-\mathfrak m_{n'}|
                      \le C n^{-e} .}                              \tag{1}
$$
La distancia de variación es el supremo sobre eventos. El radio $W$ del recinto es el de [321] para una tolerancia fija $\eta<1/1000$. La cota es uniforme en $M,n$ suficientemente grandes sin otra relación y en $n'$ determinista en ese rango.

Usamos `../avances/auditoria_kpz/alternativas/continuar.md`, 607b10837aba39d6 §§3–5, y su lectura `lecturas/continuar.md`, 91194eb30717138f §§1–5, consultadas el 15 de diciembre en modo de sólo lectura. Se adaptan la prueba en subintervalos, el núcleo de un nivel y el argumento del costo de los fallos. Aquí las unidades de la madre son las de [318], con $S=2^j$ en época reducida, $B=B_S$ en altura reducida y $R=B^2$ en filas. No se presupone [325]. El insumo de paisaje usado en [321] es el de escala adaptada.

Un dato de una madre $C$ es **admisible** si cumple el requisito exterior de [321, §1] y $w_C\le2C_*$ en [352, (6)]. Salvo probabilidad $\le C n^{-e_0}$, una lista completa tiene a lo sumo $2\eta N$ índices no admisibles por [353, §3] y [352, (6)], con $e_0>0$. La masa de un dato admisible es $\le t_*=2C_dC_*$ con la notación de [352, §4]. En cada pareja admisible el acoplamiento de [321] tiene éxito ordinario con probabilidad $\ge p_*>0$. Por [323, (4)] esto da en ambas madres $m_C\ge p_*/2$. Todas las afirmaciones condicionales se usan en versiones fuera de nulos para los datos, con la justificación de §4.

### 2. Una descendiente bajo la ley de la madre

Escribamos $q_l=2^{-l}$ y tomemos una descendiente $D$ a profundidad $l$, con $l\ge K$ suficientemente grande fijo y $j-l\ge j_1$. El recinto $U_D$ tiene losa temporal $L_D$ de longitud $4q_l$ en unidades de la madre. Sea $\mathcal H_l(D)$ la conjunción de estos requisitos en **todo subintervalo** de $L_D$ para el fondo antes de las inserciones.

* Cada camino en radio $|x|\le2$ tiene premio $U$ y oscilación $D'$ que cumplen $U+k_2 q_l^{-\theta}D'\le q_l^{\theta/3}$.
* Hacia cada salida en $|x|\le1$ existe un camino contenido en $|x|\le2$ con $U\ge-q_l^{\theta/3}$ y $D'\le q_l^\theta$.

Usamos $k_2>0$ suficientemente pequeño, el mismo en [319, (1)]. Se consideran ambas caras. Se leen en estos radios las filas y épocas en la losa. En recinto finito se pueden enumerar los cobros y el orden de los dos extremos temporales respecto de ellos. Una vez fijados los órdenes y lados, las restricciones son combinaciones finitas de desigualdades afines en las épocas de los extremos, con cada brazo de una oscilación probado en sus puntas y saltos. La eliminación de las variables reales en estas desigualdades da la medibilidad también para los tests universales.

Para la celda del punto $D_l$ bajo $\nu_n$ y casi todo dato de la madre que satisface $w_C\le 2C_*$ y $m_C\ge b_0>0$, se tiene
$$
      \nu_n(\mathcal H_l(D_l)^c\mid G_j)
                             \le C_{b_0}e^{-d_1 l}.               \tag{2}
$$
Lo mismo vale para la otra distancia. Precisemos por qué (2) es condicional en la madre. En la ley ordinaria reforzamos el techo a radio tres, el enlace a salidas de radio $3/2$ con contención en dos, y dividimos por diez las tres tolerancias positivas. La prueba de [319, §2] para todo subintervalo como en [322, §3] cuesta a lo sumo $C_h q_l^h$ en fallo por descendiente para cada $h$ fijo. En efecto con el control de [313] a lo sumo $q_l^{-\theta/4}$ la tolerancia de premio es $O(q_l^{\theta/2})$, el descuento por oscilación al menos $k_2 q_l^{-\theta}$ y la oscilación del enlace $O(q_l^{3\theta/2})$. Usamos $(4q_l S+1)/S\le5q_l$ y $q_l S$ suficientemente grande. Para la unión $A_l$ de fallos reforzados de todas las descendientes de esa profundidad de una madre fija, [318, (1)] da
$$
                \Pr(A_l)\le C_h q_l^{h-1-2\Theta}.
$$
La unión es independiente de $\mathcal O_C$, pues sólo necesita el recinto materno.

En la masa interior de $C$, la parte $m_i+k_i>l$ de [306] cuesta a lo sumo $C e^{-d l/2}w_C$ por definición del peso en [352]. En el resto usamos el cambio por niveles de [306, §2]. El soporte de la contracción y de las dos inserciones queda en $U_C$ y en la losa de $D_l$, porque los desplazamientos en filas son $O(l+1)$, la duración física es uno y las dimensiones reducidas tienen márgenes de potencia en $n$. Si en la llegada se cumple el refuerzo para la descendiente, en la partida valen las dos pruebas.

En detalle, para el techo se realiza el mismo camino adelantando los cobros contraídos y respetando su orden por [322, §4], con extensión a lo sumo de una unidad física del extremo inicial, recortada en el borde de la losa. Los extras respecto del techo reforzado son
$$
              \frac{j_p}{M B}+\frac{2 k_2 q_l^{-\theta}}{M^2 R}
                       \le C q_l^\theta
$$
por [307, (1)], donde $j_p=v(r)$. El radio aumentado alcanza para los desplazamientos de los saltos. Para el enlace de un subintervalo se mantiene la fila a través de la intersección con la unidad física modificada y se usan los enlaces reforzados en los dos complementos no vacíos, empezando por el posterior. Si no hay tal intersección basta un enlace. Se cargan las fronteras de esa unidad hacia la parte modificada, como en [322]. La segunda salida queda en radio $1+q_l^\theta/10+1/(M^2 R)<3/2$, la pérdida se acota por $q_l^{\theta/3}/5+j_p/(MB)$ y la oscilación por $q_l^\theta/5+1/(M^2R)$. Por tanto un fallo marcado implica $A_l$ tras las operaciones.

Multiplicando por cualquier indicador $E$ de $\mathcal O_C$ y usando el conteo de [306, §2] en la parte no descartada, sin cobrar dos veces su cola, se obtiene
$$
 \begin{split}
   &\mathbb E\left[\mathbf1_E m_C
       \nu_n(\mathcal H_l(D_l)^c\mid G_j=(C,\mathcal O_C))\right]\\
   &\hspace{5mm}\le C l^3\Pr(E)\Pr(A_l)
                    +C e^{-d l/2}\mathbb E[\mathbf1_E w_C] .
 \end{split}
$$
La expectativa exterior es ordinaria. En efecto en el conteo queda un mismo suceso de llegada $E\cap A_l$ para todos los puntos de la madre y se usa tiempo físico, que da $M^2dt$ en la celda. La arbitrariedad de $E$ da la desigualdad entre integrandos exteriores. Con $h>1+2\Theta$ fijo se concluye (2). La afirmación no presupone que la ley observada al llegar a la descendiente sea la de una muestra ordinaria.

### 3. Mantener las regiones ya vistas

A un índice $j\ge j_b$ con dos madres admisibles se intenta el paso de profundidad fija $K$, con $j-K\ge j_1$ para $n$ grande. Se aplica [323, §2] con esa profundidad, reteniendo en la parte de éxito también las realizaciones ordinarias testigos de [321]. Al promediar el indicador del paso se tienen las transiciones marginales verdaderas de [322, (2)]. La probabilidad de éxito inicial es al menos
$$
              p=\min\{1/2,p_* /(2t_*)\}>0 .
$$
Los dos datos de llegada en ese éxito corresponden a la misma hija $D_K$ por traslación, que contenía la separación de los testigos. No se retiene como dato del núcleo marginal el interior sorteado por los testigos.

Para una pareja que se sigue desde el éxito inicial hasta profundidad $l\ge K$ se conserva lo siguiente.

1. Las descendientes $D_K,\ldots,D_l$ coinciden por traslación. Cada versión conserva su exterior de la realización testigo fuera de $U_{D_K}$. En el radio $W$ de la madre dentro de $L_{D_K}$ los relojes fuera de $U_{D_l}$ coinciden por traslación.
2. Para $K\le t<l$ se cumplen en cada una de las dos franjas de $L_{D_t}\setminus L_{D_{t+1}}$ las condiciones de $\mathcal H_t$ restringidas a los subintervalos de esa franja. Esta información es exterior a $U_{D_l}$.

Inicialmente la primera condición sigue de [319, §1] y [321, §1] y la segunda es vacía. En efecto $L_{D_K}$ es interior a la losa media y $U_{D_K}$ está en radio $1/2$ de la madre para $K$ grande. Los bordes temporales deterministas no portan marcas casi seguramente en la familia numerable de celdas.

Consideremos ahora un relleno común de $U_{D_l}$ que satisface $\mathcal H_l(D_l)$. Las pruebas de [319, (1)–(2)] se cumplen para la **primera hija** $D_K$. Para el techo cortamos cualquier tramo de $L_{D_K}$ en las franjas anteriores y la losa central. Los premios se suman, la suma de oscilaciones domina la oscilación total y cada descuento es al menos $k_2q_K^{-\theta}$. Para el enlace partimos desde la salida en radio $1/2$ y atravesamos las mismas franjas hacia atrás. Basta tomar $K$ grande para que
$$
       2\sum_{t\ge K}q_t^{\theta/3}\le q_K^{\theta/4},
       \qquad
       2\sum_{t\ge K}q_t^\theta\le q_K^{\theta/2}<1/2.
$$
Así las salidas sucesivas quedan en radio uno y los enlaces dentro de radio dos. Las dos versiones completadas proceden de los testigos de éxito inicial por un solo reemplazo común de $U_{D_K}$. De aquí, por [321, (1)], en todos los puntos de prueba de $D_l$ salvo épocas nulas coinciden el área $I$ y el valor de $B_{0n}$ con el de $B_{0n'}$ respectivo. No se pide que una separación posterior pase por $D_l$.

Sean $m'_i$ las dos masas actuales, $i=1,2$, y
$$
          r_i(l)=\nu^{(i)}(\mathcal H_l(D_l)^c\mid G_{j-l}^{(i)}).
$$
Para cada experimento la madre inicial se conoce por restricción, dado su índice $j$. En el espacio común de rellenos y puntos, con la medida de Poisson ordinaria por el conteo de filas y $M^2dt$, la medida de densidad $I\mathbf1_{\mathcal H_l}$ es la misma en ambas versiones y lleva las mismas etiquetas $Y$. En efecto las pruebas pueden leer fuera del recinto actual pero sólo en la parte común de radio $W$ a esas fechas. El dominio trasladado se encuentra antes del presente en ambos experimentos. La masa es $m'_i(1-r_i(l))$ para los dos $i$.

Si $j-l>j_1$ dividimos esa medida por $\max_i m'_i$ y proyectamos en los dos datos del nivel siguiente inducidos por el mismo relleno con punto. Se obtiene una submedida con marginales dominadas por las transiciones verdaderas de un nivel y masa $1-\max_i r_i(l)$. La completamos, si es necesario, con el producto de los restos normalizado por su masa común. Si se elige la primera parte se continúa, olvidando el interior oculto de la nueva descendiente. Las franjas recién expuestas satisfacen la segunda condición porque $\mathcal H_l$ incluía todos los subintervalos. En caso de usar el resto, el intento termina con fallo al nivel alcanzado. Los núcleos son medibles por [322, §1] y la descripción de las pruebas en §2. Al llegar en pareja a $j_1$ se tiene éxito definitivo. En ese caso la misma submedida, ahora proyectada sobre las etiquetas, da
$$
                d_{\rm TV}(K_{j_1,n},K_{j_1,n'})
                           \le r_1(j-j_1)+r_2(j-j_1).             \tag{3}
$$

### 4. Duración de intentos fallidos y conclusión

Partimos en $j_0$ de datos independientes. Con índice al menos $j_b$ se intenta si los dos son admisibles y en otro caso se baja una unidad con transiciones independientes. Un inicio fallido consume $K$ niveles. Después de cada fallo se vuelve a la regla en el índice alcanzado. Un intento en curso se continúa incluso por debajo de $j_b$ y se completa siempre la exploración hasta $j_1$, usando los núcleos verdaderos si no quedan intentos.

Como en [323, §3], en cada paso dada toda la historia conjunta previa se conoce la longitud de la transición y cada marginal nueva promediada en su indicador tiene el núcleo verdadero a esa distancia. Se aplica la torre a las esperanzas condicionales de cualquier función acotada del dato de $j_1$, que son así martingalas observadas en los pasos. La inducción de [323] para los nulos se mantiene con las dos longitudes $1,K$, y se llega en un número acotado de pasos. Luego cada marginal completada tiene su ley marcada y su lista reconstruida por restricción también. Esto vale además desde cualquier inicio dada su historia previa, partiendo de cada ley condicional de la madre. En particular se usa la torre **antes** de condicionar en el indicador de éxito del paso.

Dada esa historia al comienzo de un intento, la probabilidad de ruptura de $l$ a $l+1$ es a lo sumo la esperanza de $\sum_i r_i(l)$ en las listas completadas. En efecto si se llega en pareja al nivel respectivo el costo condicional es el máximo de esos dos valores, y al acotar por la suma se puede soltar la restricción de llegada. Por la torre y (2) con $b_0=p_*/2$, la cota es $C e^{-d_1 l}$. La misma cuenta en $l=j-j_1$ da el costo medio de (3) multiplicado por el indicador de éxito definitivo.

Para el número $D$ de niveles gastados en un intento y $\alpha>0$,
$$
    \mathbb E[\mathbf1_{\{\text{fallo}\}}e^{\alpha D}
                    \mid \text{historia al inicio}]
         \le (1-p)e^{\alpha K}
                   + C\sum_{l\ge K} e^{-d_1l}e^{\alpha(l+1)} .
$$
Las constantes $p,C,d_1$ son independientes de $K$ grande. Primero lo tomamos suficientemente grande para que con $\alpha=0$ la suma con su factor cueste a lo sumo $p/4$. Después elegimos $\alpha>0$ suficientemente pequeño para que el lado derecho sea $\le1-p/2$. Se eleva el umbral de $n$ al final.

Por la torre, el producto de los factores de fallo ponderado en los intentos tiene media $\le1$, con factor uno en las decisiones sin inicio y tras terminar. Si no hubo éxito definitivo y se cumplen ambas frecuencias de §1, las longitudes de los intentos fallidos suman al menos $j_0-j_b-4\eta N\ge c_0 N$, con $c_0>0$. Se concluye que la probabilidad de no tener éxito es $\le C n^{-e_0}+e^{-\alpha c_0N}$. En los éxitos, la esperanza del costo de (3) con sus indicadores se acota por
$$
                   \sum_{j=j_b}^{j_0} C e^{-d_1(j-j_1)}
                               \le C' n^{-e_1}
$$
para $e_1>0$. En el resto se paga uno. Para cada par inicial las leyes condicionales de sus etiquetas son las medias de sus respectivas leyes a la llegada a $j_1$ por la propiedad de las listas. Por convexidad de la variación total en la pareja resulta la cota sobre los núcleos de (1). Las etiquetas viven en un conjunto numerable por [254, §1].

Promediando se tiene la misma cota para $d_{\rm TV}(\pi_{n,r},\pi_{n',r})$. El test $Z_*=B_{0n}/(2I_{0n})\in[0,1]$ tiene esperanza $j_p/(2\mathfrak m_n)$ por [306, (1)]. Usar $j_p\ge1$ y las masas acotadas prueba (1). Con $n'=n$ y Jensen en los datos independientes resulta también
$$
      \mathbb E_{\nu_n}d_{\rm TV}(K_{j_0,n},\pi_{n,r})
                    \le C n^{-e}.                                 \tag{4}
$$
Comparando las distancias $n,2n,\ldots$ con el último factor en $[1,2]$ y sumando la serie geométrica, tanto $\mathfrak m_n$ como $\pi_{n,r}$ tienen límites con error $C' n^{-e}$, en variación total para la segunda por completitud de $\ell^1$. Se mantienen las mismas unidades en cada comparación de separaciones a un precio dado. $\square$

---

<a id="capitulo-355"></a>

## [355] Actividad integrada y transporte puntual en todas las escalas

Para transportar el perfil hasta tiempos de orden $n/c$ no basta estimar la actividad instantánea con la cota difusiva de [304]. Aparece el factor $M$ en ese error. Aquí se usa el incremento sobre todo un intervalo de tiempo y se refina en el interior de una unidad de avance de la característica.

### 1. Planteo

Usamos [282, (1)] y [304, §§1–2] en el equilibrio ordinario bilateral a precio $r=Mp$ con $p$ en un compacto negativo con ampliaciones. Tenemos $c=v'(r)$, $c'=M^2 c$ entre constantes positivas, $j=v(r)=1+O(1/M)$, $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$ y para un intervalo de filas $A$,
$$
       X(A,t)=\sum_{i\in A}(f_i(t)-j),\qquad
       Y(A,t)=\sum_{i\in A}(\eta_i(t)-r).
$$
Las épocas $t$ son físicas. Escribimos $X(A),Y(A)$ en cero y $D_i(\tau)=h_i(\tau)-h_i(0)-j\tau$ para el incremento centrado de altura en la fila $i$. Para todo $\epsilon>0$ y $D>0$ fijos, $M$ suficientemente grande y $1\le\tau\le D M^2$ probaremos
$$
 \boxed{\displaystyle
   \left\|\sum_{i\in A}D_i(\tau)\right\|_2+
       \left\|\int_0^\tau X(A,t)\,dt\right\|_2
                \le C_{\epsilon,D}|A|^{1/2+\epsilon}\sqrt\tau .}  \tag{1}
$$

Sea $n\ge1$ entero, $|A|\le D n$, y sea $\Phi$ una función invariante por adición común sobre cualquier lista finita de alturas en la época cero, con costos Lipschitz $\Lambda_i$ por coordenada de altura física, sumando en una misma fila sus repeticiones. Admitimos funciones sobre alturas reales. La invariancia da segunda norma finita por [279]. Sea $\Theta=7/20$. Con los mismos márgenes,
$$
 \boxed{\begin{aligned}
   &\left|\mathbb E[(X(A)-cY(A))\Phi(h(0))]\right|\\
   &\qquad\le C_{\epsilon,D}
       \left[\frac{n^\Theta}{M}\|\Phi(h(0))\|_2
                      +n^{\Theta+1/2+\epsilon}\sum_i\Lambda_i\right].
 \end{aligned}}                                                       \tag{2}
$$
La uniformidad es simultánea en los tamaños $n,M$, con umbral para $M$ independiente de $n$. No se usa una posición inicial común de las filas de la lista respecto de $A$.

En [DFK] consultamos en modo de lectura el 15 de diciembre `lecturas/potencia.md`, b6560cef93dbce3f §6.1, propuesta de transporte, y la comprobación `lecturas/transporte_puntual.md`, a8d33bae0861f05e §1. Al adaptar la cuenta, el control del cambio de test por la actividad instantánea a cada época usando [304, (2)] daría $M n^{\Theta+1/2+\epsilon}$ en el segundo coeficiente de (2). Damos la prueba de (1) y rehacemos ese paso. No suponemos una tasa en las masas de contactos.

### 2. Incrementos temporales a distancia grande

Fijado $\tau$ en el rango de (1), por [278, (1)] y $c^{-1/2}\asymp M$ tenemos para cada orden fijo $q$
$$
                 \|D_i(\tau)\|_q\le C_q\sqrt\tau .                 \tag{3}
$$
Sea $d$ grande la distancia de dos filas. Tomemos los parámetros de [304, §2],
$$
     0<\gamma<1/8,\qquad B=d^{1/2-\gamma},\quad
        T=t_p(B),\quad a=B^\gamma,\quad z_\pm=p\pm a/B,
$$
y la información real $\mathcal F$ de gradientes y relojes hasta la época física $-M^2T$. Anclamos allí la entrada real en la fila cero. No se incluyen en $\mathcal F$ niveles absolutos fijados por un ancla futura. En ese corte se inicia para cada precio auxiliar $M z_\pm$ una entrada de equilibrio independiente de $\mathcal F$ y de los relojes futuros, y se usan los mismos relojes hasta $\tau$ en todas las evoluciones. Los anclajes iniciales no afectan los incrementos de cada proceso.

Para una fila $i$ y los dos tiempos $0,\tau$, los orígenes óptimos del precio mayor en el corte inicial están a la izquierda de todos los del precio real, y los del menor a su derecha, salvo probabilidad $\le C_{D,H}d^{-H}$ para cada $H$ fijo. En efecto, para puntos al mismo tiempo la distancia entre centros es al menos $d_0 a^{1-\eta} B^2$ con $\eta=1/12$ por [286, (2)]. El corrimiento adicional al variar el tiempo es acotado por $C D$ en filas. El radio de las fluctuaciones en los dos horizontes $T$ y $T+\tau/M^2$ es a lo sumo $C a^{2\eta}B^2$ con momentos de todo orden fijo por [282, (4)] y [286, §2]. La comparabilidad de los dos relojes de un mismo precio a esas duraciones viene de [285, (5)]. Se usa $1-3\eta>0$.

En el acierto se encierran los incrementos **sin centrar** en la fila $i$. Para la cota superior se cruza el óptimo del precio mayor hacia $(i,0)$ con el real hacia $(i,\tau)$. Al tiempo cero el segundo está en fila $\le i$ por unilateralidad y el orden en la entrada era el inverso. Al intercambiar tramos después del encuentro se obtiene
$$
           h_i^{z_+}(0)+h_i(\tau)
                         \le h_i^{z_+}(\tau)+h_i(0).
$$
Para la inferior se cruza el real hacia $(i,0)$ con el del precio menor hacia $(i,\tau)$. La comparación vale para todas las trayectorias que satisfacen ese orden, aun si el encuentro es en el corte final de la más corta.

La media condicional de los incrementos auxiliares sin centrar es $v(Mz_\pm)\tau$, a distancia de $j\tau$ a lo sumo
$$
        C\tau\, a/(M B)\le C_D \sqrt\tau\,a/B
$$
por $C_M$ acotado. En el fallo se pagan (3) y la misma cota para ambos incrementos auxiliares centrados por sus medias. Por Jensen condicional y Hölder a orden cuatro, eligiendo el exponente de fallo suficientemente grande, se obtiene
$$
    \|\mathbb E[D_i(\tau)\mid\mathcal F]\|_2
                       \le C_{D,\gamma}\sqrt\tau\, d^{-1/2+3\gamma/2}.
                                                                    \tag{4}
$$

Para las dos filas a distancia $d$, en el cálculo real de cada una conservamos los relojes de la losa de épocas $t\in[-M^2 T,\tau]$ en
$$
                      |k-i-ct|\le d/4
$$
y reponemos los demás con una copia privada independiente. Condicionalmente en $\mathcal F$ los dos cálculos tienen las leyes originales respectivas y son independientes. Por [282, (4)] hacia cada una de las dos épocas de llegada, tanto en la versión real como en la repuesta, los óptimos permanecen dentro de ese tubo salvo fallo $C_{D,H}d^{-H}$. El corrimiento al extremo temporal es a lo sumo $c\tau\le C D$ y $d/B^2=d^{2\gamma}$. Para $d$ grande el margen permite incluir los dos lados de cada salto. En el acierto los valores en ambas épocas son los mismos por comparación en los dos sentidos, manteniendo la entrada real. Los productos se comparan por (3) y Hölder en el fallo. Por (4) y la independencia condicional resulta
$$
           |\mathbb E[D_i(\tau)D_{i+d}(\tau)]|
                   \le C_{D,\gamma}\tau(1+d)^{-1+3\gamma}.
$$
Se cubren también las distancias acotadas por (3). Sumando con $3\gamma<2\epsilon$ se obtiene la cota de la primera norma de (1). La diferencia con la integral de (1) es una martingala de segunda norma $(\tau |A|\mathbb E f_0^2)^{1/2}$, por compensación de los saltos y ortogonalidad entre filas. Los segundos momentos están acotados en [304, §1]. Esto prueba (1).

### 3. Trasladar un intervalo y una función de las alturas

Sea $A=(a,b]\cap\mathbb Z$. Para $0\le t\le T_0=n/c$ ponemos
$$
 \begin{gathered}
    q(t)=\lfloor ct\rfloor,\quad t_k=k/c,\qquad
    U_i(t)=h_{i+q(t)}(t)+r q(t)-jt,\quad Z_i(t)=U_i(t)-h_i(0),\\
    \Phi_t=\Phi(U(t)),\qquad X_t=X(A+q(t),t).
 \end{gathered}
$$
Por [286, (3)] y [285, (5)] se tiene $\|Z_i(t)\|_2\le C M n^\Theta$ para cada $t$ determinista. Por telescopado,
$$
    Y(A+q(t),t)-Y(A,0)=Z_a(t)-Z_b(t).
$$
Entre dos épocas $t_k$ consecutivas se actualiza cada altura por saltos de tamaño $f_{i+k}$. En el cambio de fila en $t_k$ el incremento de $U_i$ es $r-\eta_{i+k}(t_k)$. Luego
$$
       \sum_{i\in A}Z_i(T_0)=
        \int_0^{T_0} X_t\,dt+\mathcal M(T_0)
                         -\sum_{k=1}^n Y(A+k,t_k).                 \tag{5}
$$
Se ha incluido el cambio de fila en $T_0$. La martingala compensada es de cuadrado integrable por [304, §1] y tiene media cero contra $\Phi_0$. No hay saltos de relojes en estas épocas deterministas casi seguramente. Multiplicando (5) por $\Phi_0$, promediando y dividiendo por $T_0$, el error en sustituir los $Y$ por $Y(A)$ y retirar la suma de $Z$ es a lo sumo
$$
           C_D (|A|+2n) M n^\Theta T_0^{-1}\|\Phi_0\|_2
              \le C'_D n^\Theta M^{-1}\|\Phi_0\|_2 .
$$
El coeficiente de $Y(A)$ es $n/T_0=c$. Por estacionariedad en espacio y tiempo e invariancia de $\Phi$, $\mathbb E X_t\Phi_t=\mathbb E X(A)\Phi_0$. Sólo queda controlar el cambio de $\Phi_0$ a $\Phi_t$ contra $X_t$.


### 4. Refinamiento en tiempo físico

Escribimos $\Lambda=\sum_i\Lambda_i$. Partimos en los $n$ intervalos semiabiertos de base $[t_k,t_{k+1})$ de ancho $H_0=1/c\asymp M^2$. En cada uno reemplazamos primero el test por $\Phi_{t_k}$. Su diferencia con $\Phi_0$ tiene segunda norma $\le C M n^\Theta\Lambda$ por §3. Para el cambio de $\Phi_0$ a los tests de base, Cauchy y (1) con $\tau=H_0$ dan
$$
  \frac1{T_0}\sum_{k=0}^{n-1}
    \left|\mathbb E\left[(\Phi_{t_k}-\Phi_0)
                         \int_{t_k}^{t_{k+1}}X_t\,dt\right]\right|
       \le C_{\epsilon,D}n^{1/2+\epsilon}H_0^{-1/2}
                                M n^\Theta\Lambda .
$$
En lo que sigue no se cambia de fila dentro del intervalo. Para $[s,s+w)$ contenido en una base, $w\ge1$, vale
$$
           \left\|\sup_{s\le t<s+w}|\Phi_t-\Phi_s|\right\|_2
                                   \le C \sqrt w\,\Lambda .        \tag{6}
$$
En efecto para cada fila se interpolan las alturas centradas en las unidades físicas contadas desde $s$. Por [278, (1)] la norma cuarta de cada incremento interpolado de duración $v$ es $\le C\sqrt v$, para $v<1$ partiendo a lo sumo en dos incrementos lineales. El máximo de los incrementos de una malla diádica de paso $2^{-l}w$ tiene norma cuarta $\le C 2^{-l/4}\sqrt w$. Se suma en $l\ge0$ y se pasa al continuo por continuidad de la interpolación. La diferencia con el original se paga por el mayor incremento bruto entre las $\lceil w\rceil$ unidades, por monotonía de la altura sin centrar. Su norma cuarta es $\le C w^{1/4}$ por [278, (1)] y $j$ acotado. Se suman los costos de las coordenadas.

En cada base pasamos sucesivamente del test del extremo izquierdo a los de los extremos izquierdos de las dos mitades, hasta profundidad
$$
           J=\lfloor\log_2\min(H_0,n)\rfloor.
$$
En una hija de ancho $w$ se usa (6) en la madre y (1) en la hija, pues $w\ge1$. La contribución de esa diferencia por unidad de tiempo, en valor absoluto después de integrar y tomar esperanza, es a lo sumo
$$
   C_{\epsilon,D} w^{-1}\sqrt w\,\Lambda\, n^{1/2+\epsilon}\sqrt w.
$$
La suma sobre las profundidades cuesta $O_{\epsilon,D}(n^{1/2+\epsilon}(1+\log n)\Lambda)$, admisible en (2).

El ancho final $w$ está entre $\max(1,H_0/n)$ y su doble. Si $w\le2$, se vuelve al test de cada tiempo por (6), Cauchy y [304, (2)] a cada tiempo, a precio medio $C_{\epsilon,D}n^{1/2+\epsilon}\Lambda$. Si $w>2$ se usa en cada intervalo final $I=[s,s+w)$ que $f_i\ge1$ y $0\le j-1\le C/M$, de modo que
$$
         \int_I|X_t|\,dt
                \le \left|\int_I X_t\,dt\right|+2|A|(j-1)w.
$$
Por (1), (6) y $w\le2H_0/n$ resulta
$$
  w^{-1}\left|\mathbb E\int_I X_t(\Phi_t-\Phi_s)\,dt\right|
       \le C_{\epsilon,D}\Lambda\left(n^{1/2+\epsilon}
                                         +n\frac{\sqrt w}M\right)
       \le C'_{\epsilon,D}n^{1/2+\epsilon}\Lambda .
$$
Así se corta el refinamiento sin sumar un número de términos del orden de $\log M$. Sumando los tres cambios se concluye (2). $\square$

---

<a id="capitulo-356"></a>

## [356] Tasa de potencia para el perfil y la varianza

Agrupamos las derivadas en direcciones de norma uno antes de quitar el sesgo de cada contacto. Así, el error de potencia más lenta no lleva el número completo de pares de argumentos del test.

### 1. Ley y estimaciones

En las unidades de [282, (1)] y [325, (1)] usamos el equilibrio ordinario bilateral a $r=Mp$, $c=v'(r)$, $c'=M^2 c=C_M(p)$, $j=v(r)$, con $p$ en un compacto negativo y las ampliaciones habituales. Sea $\Gamma=\Gamma_M(p)=\sqrt{\chi(r)}/M$. Se usan alturas físicas $h$ en la época cero y el perfil reducido centrado $S_p(i,0)=(h_i-h_0+ri)/M$ con interpolación lineal. Para algún $0<b\le 1/20$ se tiene
$$
 \boxed{\begin{aligned}
  \left|n^{-1}\operatorname{Var}(S_p(n,0))-\Gamma^2\right|
      &\le C n^{-b},\\
  |\Gamma_M(p)-\Gamma_M(z)|
      &\le C_\lambda |p-z|^\lambda,\qquad
                0<\lambda<2b/(1+2b).
 \end{aligned}}                                                    \tag{1}
$$
Para $\mathcal B$ browniano bilateral estándar, $D>0$ fijo y norma uniforme en $[-D,D]$, a todo $0<e_2<b/4$ se cumple
$$
 \boxed{\displaystyle
  \sup_{|z-p|\le n^{-1/4}} W_1\!\left(
   \mathcal L(S_z(n\,\cdot,0)/\sqrt n),
   \mathcal L(\Gamma_M(p)\mathcal B)\right)\le C_{D,e_2}n^{-e_2}.}      \tag{2}
$$
Los dos tamaños $n$ entero y $M$ se toman suficientemente grandes con umbrales separados que pueden depender de los exponentes fijos.

En la línea de densidad fija se consultaron en sólo lectura el 15 de diciembre las propuestas de `../avances/auditoria_kpz/lecturas/potencia.md`, b6560cef93dbce3f §§6.2–6.3, y la verificación en `lecturas/transporte_puntual.md`, a8d33bae0861f05e §§2–3, 6 y 7.1, dentro del mismo directorio. Rehacemos el transporte y la comparación con las unidades del eje, separando dos precios de la factorización y agrupando las derivadas direccionales en la interpolación. No se usa una tasa en la identificación del paisaje.

### 2. Dos costos en la comparación de contactos

Para dos filas distintas $a,l$ a distancia $d$ y cualquier función acotada $\Phi$ invariante por adición común de alturas físicas en filas a distancia a lo sumo $d^2$ de la menor de las dos, con costos Lipschitz por coordenada $L_i$, se tiene
$$
 \left|\mathbb E[\mathcal I_{al}\Phi]-
                    \mathfrak m_\infty\mathbb E\Phi\right|
      \le C\left(d^{-b}\|\Phi\|_\infty
                         + M d^{1/4}\sum_i L_i\right).              \tag{3}
$$
Aquí $\mathfrak m_\infty=c'\Gamma^2/2$ por [325, (1)] y se permiten listas finitas de cualquier longitud. Se usa [354, (4)] tras el cambio a $M_r=c^{-1/2}\asymp M$ como en [325, §2]. En el producto marcado con $Z_*$ de [324, §3] esto da un costo $C d^{-e}\|\Phi\|_\infty$ contra el aproximante exterior de [324, §2]. El mismo orden basta para cambiar $\mathfrak m_d$ a $\mathfrak m_\infty$ por [354, §4].

Para retirar el aproximante usamos la prueba de [324, (2)] con dos precisiones. La probabilidad marcada de quedar fuera de la lista inicial es $\le C d^{-\kappa}$ con $\kappa>0$ por [353, §§3–4]. En la lista, el umbral de error en las alturas puede reducirse de $M_r d^{9/20}$ a $M_r d^{1/4}$, pues $1/4>1/5$. La cota de orden arbitrario por celda y fila tiene escala $M_r d^{1/5}$ antes de la unión polinómica, y el costo en alturas de las inserciones a nivel $\lceil\log_2 d\rceil$ es despreciable frente a la mitad del nuevo umbral. El resto del fallo dentro de la lista tiene precio $\le C d^{-\kappa'}$ por [306, (3)] como en [324]. En los fallos se usa $2\|\Phi\|_\infty$, en el acierto $M_r d^{1/4}\sum_i L_i$. La última comparación con la ley ordinaria por [304, (1)] cuesta $C\sum_i L_i$. Con $b=\min(e,\kappa,\kappa',1/20)$ queda (3), incluyendo distancias acotadas por la cota de las masas.

### 3. Identidad aproximada para una lista

Sean $|x_i|\le Dn$, $1\le i\le m$, filas deterministas con posibles repeticiones. Definimos
$$
 \begin{gathered}
       W_i=\frac{S_p(x_i,0)}{\sqrt n},\qquad
       s_i=\operatorname{sgn}(x_i),\qquad
       A_i=(\min(0,x_i),\max(0,x_i)]\cap\mathbb Z,\qquad
       u_{ia}=-s_i\mathbf1_{a\in A_i},\\
       \Sigma_{ik}=\frac{\Gamma^2}{2n}
                 (|x_i|+|x_k|-|x_i-x_k|).
 \end{gathered}
$$
Para $\phi_i\in C_b^2(\mathbb R^m)$ usamos
$$
 \begin{aligned}
     C_j(F)&=\sum_{i_1,\ldots,i_j=1}^m
                         \|\partial_{i_1\ldots i_j} F\|_\infty,\\
     U(\phi)&=\sum_{k=1}^m\sup_a
                       \left\|\sum_i u_{ia}\partial_k\phi_i\right\|_\infty,
       \qquad
     V(\phi)=\sum_i\left(\|\phi_i(W)\|_2+
                               C_1(\phi_i)+C_2(\phi_i)\right).
 \end{aligned}
$$
Entonces
$$
 \left|\sum_i\mathbb E W_i\phi_i(W)
      -\sum_{i,k}\Sigma_{ik}\,\mathbb E\partial_k\phi_i(W)\right|
        \le C_D(n^{-b}U(\phi)+n^{-1/8} V(\phi)).                   \tag{4}
$$

Para probarlo, $W_i=-s_i Y(A_i)/(M\sqrt n)$ en las variables de [355]. El test $\phi_i(W)$ tiene suma de costos por alturas físicas a lo sumo $2C_1(\phi_i)/(M\sqrt n)$. Por [355, (2)] con $\epsilon=1/50$ sustituimos $W_i$ bajo la esperanza por $-s_i X(A_i)/(cM\sqrt n)$ al costo total
$$
                 C_D n^{\Theta-1/2+\epsilon} V(\phi),
                 \qquad \Theta=7/20 .
$$
Esto usa $c M^2=c'$ separado de cero. Aplicamos [304, (1)] para el sitio $a$ en la lista de filas distintas que incluye $a,0$ y los $x_k$. Cada derivada en la altura de la fila $l$ se escribe a través de
$$
      \partial_{h_l}W_k=
                 \frac{\mathbf1_{x_k=l}-\mathbf1_{0=l}}{M\sqrt n}.
$$
Reemplazar la integral del último salto por $f_a\phi_i(W)$ cuesta en media $\le C\sum_k|\partial_{h_a}W_k|\|\partial_k\phi_i\|_\infty$ por el segundo momento de $f_a$. Sumando sobre $a\in A_i$ y dividiendo por $cM\sqrt n$ se paga $\le C C_1(\phi_i)/n$. El resto de la fórmula de flujo tiene cota por sitio $C C_2(\phi_i)/(M^2 n)$, por la regla de la cadena también con índices repetidos. Sumado y dividido cuesta $\le C_D C_2(\phi_i)/(M\sqrt n)$.

Queda, poniendo $J_{al}(\Psi)=\operatorname{sgn}(a-l)\mathbb E\mathcal I_{al}\Psi$ y $J_{aa}=0$,
$$
    \frac1{c'n}\sum_{a,k}
        \left[J_{a,x_k}(F_{ak}(W))-J_{a,0}(F_{ak}(W))\right],
            \qquad F_{ak}=\sum_i u_{ia}\partial_k\phi_i .
$$
En esta cuenta se agrupan los argumentos $i$ **antes** de estimar las integrales. Para $l=x_k,0$ reemplazamos $J_{al}$ por $\operatorname{sgn}(a-l)\mathfrak m_\infty\mathbb E$. Con $0<d=|a-l|<n^{2/3}$ pagamos $C\|F_{ak}\|_\infty$ por pareja, $\le C n^{-1/3}U(\phi)$ en total tras dividir por $c'n$. Con $d\ge n^{2/3}$ las consultas están dentro del alcance $d^2$ para $n$ grande. Por (3) se paga
$$
       C d^{-b}\|F_{ak}\|_\infty+
              C_D n^{-1/4}\sum_{i,j}\|\partial_{kj}\phi_i\|_\infty,
$$
pues $d\le2Dn$ y el costo por coordenadas al pasar a alturas físicas se divide por $M\sqrt n$ con un factor a lo sumo dos. Para cada $k,l$ la suma de $d^{-b}$ sobre las $a$ que intervienen es $\le C_D n^{1-b}$. El total de errores lejanos queda así acotado por $C_D(n^{-b}U(\phi)+n^{-1/4}V(\phi))$.

Finalmente, $\operatorname{sgn}(t)=|t|-|t-1|+\mathbf1_{t=0}$ para enteros. Luego
$$
 \sum_a u_{ia}[\operatorname{sgn}(a-x_k)-\operatorname{sgn}(a)]
      = |x_i|+|x_k|-|x_i-x_k|
            -s_i(\mathbf1_{A_i}(x_k)-\mathbf1_{A_i}(0)).
$$
El término de borde cuesta $\le C n^{-1} V(\phi)$ y el resto da $\Sigma$ por (3) y su identificación de $\mathfrak m_\infty$. Esto prueba (4), también para $x_i=0$ con $A_i$ vacío.

### 4. Varianza y cambio de precio

Aplicamos (4) con un solo argumento, $x_1=n$, y test $U\psi(w/U)$ con $\psi$ suave de soporte compacto, igual a la identidad en $[-1,1]$. Al enviar $U\to\infty$, las derivadas de órdenes uno y dos están uniformemente acotadas y los valores se dominan por $C|W_1|$, de segunda norma acotada por [282, (2)]. Como $W_1$ está centrada, resulta la primera cota de (1).

Para precios $p,z$, el acoplamiento ordenado usado en [325, §3] da $\mathbb E|W_1^p-W_1^z|\le 2\sqrt n\,|p-z|$, cambiando el centro con el precio. Cortemos los cuadrados a $n^{2\xi}$ con $\xi>0$ fijo. Los dos errores de corte cuestan $C_\xi n^{-b}$ en media por [282, (2)] a orden suficientemente alto. La función recortada es $2n^\xi$-Lipschitz. Como $\Gamma$ está uniformemente separada de cero,
$$
        |\Gamma_M(p)-\Gamma_M(z)|
          \le C_\xi (n^{-b}+n^{1/2+\xi}|p-z|).
$$
Tomando $n=\lceil |p-z|^{-1/(1/2+\xi+b)}\rceil$ para precios cercanos y $\xi$ suficientemente pequeño se obtiene (1).

### 5. Interpolación en el espacio de caminos

Sea $Z$ independiente de $W$ con la ley de $(\Gamma\mathcal B(x_i/n))_i$, de covarianza $\Sigma$. Para $G\in C_b^3$ y $V_t=\sqrt t\,W+\sqrt{1-t}\,Z$, al derivar $\mathbb E G(V_t)$ en $0<t<1$ usamos (4) condicionalmente en $Z$ con
$$
              \phi_i(w)=\partial_iG(\sqrt t\, w+\sqrt{1-t}\,Z).
$$
El término con $\Sigma$ dividido por $2\sqrt t$ cancela la contribución de $Z$ por integración gaussiana por partes, pues esta última es $-\sum_{i,k}\Sigma_{ik}\mathbb E\partial_{ik}G(V_t)/2$. Se puede escribir $Z$ como imagen lineal de normales independientes aun en el caso singular. Se justifica derivar e integrar por las primeras normas de $W_i,Z_i$ y los factores integrables $t^{-1/2},(1-t)^{-1/2}$. Así,
$$
 \begin{split}
 |\mathbb EG(W)-\mathbb EG(Z)|
  &\le C_D n^{-b}\sum_k\sup_a\left\|
                  \partial_k\sum_i u_{ia}\partial_iG\right\|_\infty\\
  &\quad+C_D n^{-1/8}\big(C_1(G)+C_2(G)+C_3(G)\big).
 \end{split}                                                        \tag{5}
$$

Para $P=\lceil n^\rho\rceil$ con $0<\rho<1$ se escoge una malla de $m\le C_D P$ puntos $x_i/n$ que cubra $[-D,D]$ desde fuera, con cero, paso a lo sumo $2/P$ y dentro de $[-D-1,D+1]$. Se usa esa ampliación en (5). El costo en media de interpolar en la malla para ambas leyes es $\le C_{D,\gamma} P^{-\gamma}$ para todo $0<\gamma<1/2$. En efecto por [279, §3] los incrementos normalizados sobre el intervalo fijo tienen norma $q$ acotada por $C_q$ veces la raíz de la distancia, también por interpolación en distancias menores que $1/n$. Vale lo mismo para el browniano. Basta $1/q<1/2-\gamma$ en la suma de los máximos de incrementos a pasos diádicos, ponderados por el paso a la potencia $-\gamma$, como en [305, §3].

Sea un test 1-Lipschitz en norma uniforme que vale cero en el camino nulo. Acotamos sus valores a módulo $R$ y lo componemos con la interpolación y restricción al intervalo. El resultado es 1-Lipschitz en supremo para todas las ordenadas en $\mathbb R^m$. Convolucionamos con un producto de densidades suaves idénticas de soporte $[-\delta,\delta]$ por coordenada, reescaladas desde una fija, con $\delta=P^{-1/2}$. El costo uniforme es $\le\delta$. Para el resultado $G$ se tiene
$$
  C_j(G)\le C_j' m^j\delta^{1-j}\quad(1\le j\le3),\qquad
      \left\|\partial_k\sum_i u_{ia}\partial_iG\right\|_\infty
                                       \le C/\delta .
$$
Para la primera cota tomamos la primera derivada por cocientes del test, acotados por uno, y las demás sobre la densidad, de normas integrales $\le C_j'\delta^{1-j}$ incluso con índices repetidos. Para la segunda tomamos los cocientes en la dirección $(u_{ia})_i$ de norma suprema a lo sumo uno y sólo una derivada sobre la densidad.

Enviamos $R\to\infty$ en la comparación de los tests recortados por integrabilidad del supremo. El costo final por (5) es
$$
         C_{D,\gamma}\left(P^{-\gamma}+P^{-1/2}+
                       n^{-b}P^{3/2}+n^{-1/8}P^4\right).
$$
Dado $0<e_2<b/4$ podemos tomar
$$
         2e_2<\rho<\min\{2(b-e_2)/3,\ (1/8-e_2)/4\},
                  \qquad e_2/\rho<\gamma<1/2 ,
$$
por $b\le1/20$. Esto demuestra (2) para $z=p$ por dualidad de Wasserstein. Si $|z-p|\le n^{-1/4}$, primero aplicamos esta conclusión a $z$ y luego (1) con $4e_2<\lambda<2b/(1+2b)$ para acoplar las amplitudes con el mismo browniano. Se conserva (2). $\square$

---

<a id="capitulo-357"></a>

## [357] Comparar perfiles finales por el núcleo traspuesto del libre

El problema local es acotar la probabilidad de que dos alturas adyacentes sean casi iguales mientras una de ellas compite con todos los otros sitios. Para el modelo libre podemos separar esas alturas bajando un tramo entero del perfil final y pagar una razón de probabilidades acotada. El argumento trabaja a volumen finito.

### 1. Los dos núcleos

Sean $K$ entero grande, $1\le m\le4K$, $S\ge K^{20}$ real, $R=\lfloor\sqrt S/K^6\rfloor$. En el espacio $\mathcal W_m$ de las $m$-uplas de enteros en orden no decreciente, a una marca de la fila $i$, definimos
$$
 (U_i x)_j=\begin{cases}
          x_j,&j<i,\\
          \max(x_j,x_i+1),&j\ge i.
       \end{cases}
$$
A cada fila corresponde un reloj independiente de Poisson de tasa uno. Se permiten coincidencias de alturas. Es el modelo libre, pues cada cobro en una fila puede llevarse en el instante a todas las siguientes, y a la nueva marca se llega con el máximo anterior entre los sitios a su izquierda incluido el propio. Escribimos $P_S(x,y)$ para la probabilidad de pasar de $x$ a $y$ en duración $S$.

Para cualesquiera $x,y,y'\in\mathcal W_m$ tales que $0\le y_i-y'_i\le R$ para todo $i$, se tiene
$$
      \boxed{\displaystyle P_S(x,y)\ge e^{-K^2}
          \quad\Longrightarrow\quad P_S(x,y')\ge\tfrac12 P_S(x,y).}  \tag{1}
$$
No hay restricciones sobre los saltos o el rango del dato inicial $x$. El umbral en (1) sólo sirve para limitar el error relativo de la comparación. Más abajo se controlará directamente la probabilidad total de los resultados bajo ese umbral.

En el proceso inverso una marca de $i$ actúa por
$$
 (V_i y)_j=\begin{cases}
         \min(y_j,y_i-1),&j\le i,\\
          y_j,&j>i.
        \end{cases}
$$
Denotamos su núcleo por $Q_S$. Entonces $P_S(x,y)=Q_S(y,x)$. En efecto, si en $x$ el salto de $i$ aumenta la meseta desde $i$ hasta $l$, en $y=U_i x$ el salto inverso de $l$ baja exactamente ese intervalo. La altura en $i-1$ si existe es estrictamente menor que $y_i$. La inversa desde una bajada vale por simetría. Queda una biyección para las trayectorias con un número fijo de marcas, leyendo la lista de operaciones a la inversa y cambiando los índices en cada paso. Las dos listas tienen la misma probabilidad $m^{-k}$ con $k$ marcas y la ley del número es la misma.

### 2. Acoplamiento desde el final

En el proceso inverso, partimos de $Y(0)=y$ y $\widetilde Y(0)=y'$. Usamos relojes comunes de tasa uno y dividimos $[0,S]$ en $m$ partes iguales, dedicadas sucesivamente a $i=m,m-1,\ldots,1$. En la parte de $i$ damos marcas extra a $Y$ en esa fila a tasa
$$
                         \lambda=2mR/S
$$
sólo mientras $Y_i>\widetilde Y_i$, según la condición inmediatamente antes de la marca. Se pueden usar propuestas de Poisson independientes a esa tasa durante toda la parte. La trayectoria de $\widetilde Y$ es la ordinaria.

Se preserva $0\le Y_j-\widetilde Y_j\le R$ para toda fila. En un salto común se usa la monotonía de $V_i$ y su conmutación con traslaciones. En un salto extra, para $j\le i$ tenemos $\widetilde Y_j\le\widetilde Y_i\le Y_i-1$, usando integralidad. Por tanto se conserva el orden y la cota superior se mantiene al disminuir sólo $Y$. Un sufijo ya emparejado permanece igual si sólo se agregan marcas a su izquierda, por la dirección de las bajadas.

Si al comienzo de la parte de $i$ coinciden las filas a la derecha, la diferencia en $i$ es no creciente durante esa parte. Una marca común en $i$ la conserva y una a la derecha toma el mínimo de los dos valores en $i$ con el mismo techo. Cada marca extra aceptada la reduce en uno. Basta por tanto que haya al menos $R$ propuestas en cada parte. Por la cola inferior de Poisson de media $2R$, salvo probabilidad $\le m e^{-dR}$ con $d>0$ absoluto, se alcanza $Y(S)=\widetilde Y(S)$.

### 3. Costo relativo

Describimos explícitamente el cambio de ley para evitar condicionar en la coincidencia de los dos procesos. Bajo la ley del acoplamiento $\mathbb P_1$, el reloj observado de $Y$ en la fila dedicada tiene tasa $1+\lambda$ cuando la condición está activa, y en ese caso se trata de una marca sólo de $Y$ con probabilidad $\lambda/(1+\lambda)$. En los demás casos las marcas se comparten. Tomemos una ley de referencia $\mathbb P_0$ con todos los relojes de $Y$ de tasa uno, etiquetando las marcas para $\widetilde Y$ con las mismas probabilidades dadas las trayectorias hasta justo antes de cada salto. En esta segunda ley $Y$ es ordinario. Denotemos por $N$ el número de marcas de $Y$ en la fila dedicada con condición activa y por $D$ la duración total activa. En las trayectorias etiquetadas
$$
          L=\frac{d\mathbb P_0}{d\mathbb P_1}
                          =e^{\lambda D}(1+\lambda)^{-N}.
$$
En efecto entre marcas y cortes de parte no cambian las tasas. Basta multiplicar las densidades de los tiempos y filas observados, ya que las probabilidades de etiqueta se cancelan. Hay un número finito de marcas casi seguramente por las tasas acotadas.

Para $p=K^3$ estimamos
$$
       \mathbb E_1 L^p\le
          \exp\left(S\left[p\lambda+(1+\lambda)^{1-p}
                                                    -(1+\lambda)\right]\right)
          \le\exp(C S p^2\lambda^2).
$$
Para la primera cota se divide $L^p$ por la densidad respecto de $\mathbb P_1$ de la ley en que la tasa activa de $Y$ es $(1+\lambda)^{1-p}$ y las etiquetas se sortean igual. El cociente es la exponencial del corchete por $D\le S$. El corchete es no negativo y tiene la cota indicada por Taylor, con valor y derivada nulos en $\lambda=0$. Por tanto para $A=\{Y(S)=x\}$,
$$
 \begin{aligned}
       P_S(x,y)=\mathbb P_0(A)
            &\le e^{C S p\lambda^2}\mathbb P_1(A)^{1-1/p},\\
       \mathbb P_1(A)
            &\le P_S(x,y')+m e^{-dR}.
 \end{aligned}
$$
Si $P_S(x,y)\ge e^{-K^2}$ se obtiene
$$
        \mathbb P_1(A)\ge P_S(x,y)
             \exp\left(-\frac{K^2+C S p^2\lambda^2}{p-1}\right).
$$
Como $S\lambda^2\le64 K^{-10}$ y $R\ge K^4-1$, resulta (1) para $K$ suficientemente grande.

### 4. Salidas de probabilidad pequeña y separación de un par

Bajo $P_S(x,\cdot)$, la masa de las salidas de probabilidad menor que $e^{-K^2}$ es a lo sumo
$$
                          C e^{-d m S}+(2mS+1)^m e^{-K^2}.                      \tag{2}
$$
En efecto para cada $j$ la altura aumenta a lo sumo en la cantidad total de marcas de las $m$ filas. Se usa ese conteo con umbral $2mS$ a precio $e^{-d m S}$ y luego se suma en las salidas posibles. En particular si $\log S\le K^{1/2}$ el costo en (2) es $\le C e^{-K^2/2}$.

Para $1\le a<m$ denotemos por $v_a$ la indicadora de las primeras $a$ coordenadas. Sean $\mathcal A,\mathcal C\subset\mathcal W_m$ tales que para todo $y\in\mathcal A$,
$$
       0\le y_{a+1}-y_a\le b,\qquad
        y-l v_a\in\mathcal C \quad(0\le l\le R,\ l\text{ entero}),
$$
donde $b$ es entero no negativo. Por (1),
$$
 \boxed{\displaystyle P_S(x,\mathcal A)\le
         \frac{2(b+1)}{R+1} P_S(x,\mathcal C)+C e^{-K^2/2},
           \qquad \log S\le K^{1/2}.}                              \tag{3}
$$
Se suman los $R+1$ desplazamientos de cada salida por encima o en el umbral de (1). Cada imagen determina a lo sumo $b+1$ preimágenes con su desplazamiento, pues el salto entre $a$ y $a+1$ aumentó exactamente en $l$. El resto se paga con (2). No se aplica (3) al proceso de visitas sin un control adicional de la aproximación y del término aditivo. $\square$

---

<a id="capitulo-358"></a>

## [358] Dos barreras de entrada bajo la medida de candidatos

Para renovar los relojes de varias filas durante casi $M^2$ unidades físicas necesitamos un corte en cada lado que impida la transmisión de cualquier cambio durante toda la losa. La comparación de pendientes se hace con dos perfiles afines, usando la concentración de [329] que no pierde el tamaño del precio negativo.

### 1. Escalas y afirmación

En [273, §1] fijamos las dos puntas deterministas, de época mínima cero y $M=c^{-1/2}$ suficientemente grande. Se usan alturas físicas en equilibrio ordinario a precio $r(c)$, la arista $(i,i+1)$ a época $u\in(-N,0)$, los eventos $C_i(z)$ y la medida $\mu_z$ de [272, (1)]. Así $\mu_z$ integra en tiempo físico la suma de las esperanzas con $\mathbf1_{C_i(z)}$, con $N$ arbitrario. Tomamos
$$
   K=\lceil(\log M)^{500}\rceil,\qquad b=M/K,\qquad
   S=M^2/K^{16},\qquad \Delta=K^2\sqrt S.
$$
Escribimos $\mathcal E$ para una cota $C\exp[-d(\log M)^{101}]$, con $C,d>0$ que pueden cambiar. Son admisibles uniones polinómicas en $M$. Para $0\le z\le K^{12}$ entero y $h^0_k=h_k(u-S)$, salvo excepciones de masa $\mu_z$ a lo sumo $\mathcal E$, se cumplen los puntos siguientes.

1. En todos los saltos con índice $j$ entre $i-3K$ e $i+3K$ se tiene $h^0_{j-1}-h^0_j\le K$. Hay $p\in[i-K,i-1]$ y $q+1\in[i+2,i+K+1]$ tales que
$$
           h_p^0-h_{p-1}^0\ge b/2,\qquad
           h_{q+1}^0-h_q^0\ge b/2 .                                \tag{1}
$$
Se eligen los primeros que cumplen cada requisito usando sólo la entrada. En particular $i-1,i,i+1\in[p,q]$ y $q-p+1\le 4K$.

2. Con esas elecciones, para $0\le s\le S$ se tiene
$$
 \begin{aligned}
    h_{p-1}(u-S+s)&\le h^0_{p-1}+s+2\Delta,\\
    N_{q+1}(s)&\ge s-\Delta,
 \end{aligned}                                                     \tag{2}
$$
donde $N_j(s)$ cuenta las marcas de la fila en $(u-S,u-S+s]$. Estas cotas se leen con la entrada y los relojes exteriores a las filas $[p,q]$ de la losa.

3. Dadas la entrada y la parte exterior con las propiedades anteriores, para **todo** juego de relojes simples sin coincidencias en esas filas que cumpla
$$
            \max_{p\le j\le q}\sup_{0\le s\le S}|N_j(s)-s|
                                  \le\Delta,                       \tag{3}
$$
la evolución interior es la aislada con vertical en $p$ y sin influencia de la izquierda. La exterior es la misma para todos esos juegos. El fallo de (3) para los relojes originales también tiene masa $\le\mathcal E$.

Los niveles absolutos se anclan al inicio de la losa o antes. Toda información de la entrada se emplea a través de diferencias o con esa convención.

### 2. Inclinación a partir de distancia $K$

Para cada extremo derecho $y$ con $|y-i|\le 2K+2$, y cada entero $K\le m\le\lceil4S\rceil$, vamos a probar, en las mismas condiciones de masa,
$$
                   h_y^0-h^0_{y-m}\ge b m/2 .                        \tag{4}
$$
Usamos la iteración de [273, §3], sustituyendo el ensayo de semilla. Sea $m_0=m$, $m_{l+1}=\lceil m_l^{6/5}\rceil$, $b_l=8^l b$, y detengámonos en el primer $J$ para el que $m_J\ge M^{24}$. Los extremos derechos sucesivos son $y_0=y$ y $y_{l+1}=y_l-m_l$. Tenemos $m_J\le 2M^{144/5}$ y $8^J\le C(\log M)^{12}$, pues $(6/5)^{J-1}\log m<24\log M$ y $\log 8/\log(6/5)<12$. En particular $b_J=o(M)$ y $b_l$ tiende a infinito uniformemente.

En el paso $l<J$ escribimos $d=m_l$, $d'=m_{l+1}$, $a=b_l$ y trasladamos $y_{l+1}$ a la fila cero. Terminamos en la época $u-S$. En los mismos relojes de las últimas
$$
                   T=100d'a^2
$$
unidades anteriores a esa época probamos las dos rectas de precios $-a,-2a$, con niveles iniciales $a j,2a j$ en la fila $j$. Denotamos por $W_T^{(j)}(r)$ el máximo afín de [329] hacia $j$ tras restar el nivel inicial en $j$. Para las dos rectas y $j\in\{-d',0,d\}$ pedimos
$$
            |W_T^{(j)}(r)-T v(r)|\le a d/20.                       \tag{5}
$$
También lo pedimos para los precios $-11a/10$ y $-19a/10$. Por [329, (3)] la probabilidad de fallo es $\le C\exp(-c_1 d^{4/5})$ con $c_1>0$. En efecto $\sqrt{T d^{4/5}}\le C a d$, $\log(2+T)=O(\log M)=o(d^{4/5})$ y basta tomar el parámetro de cola igual a $c_1 d^{4/5}$ con $c_1$ chico. Las constantes de [329] son comunes en estos precios.

Un óptimo de $W_T^{(d)}(-a)$ tiene al menos $80d'$ avances. En efecto su cantidad de avances está acotada inferiormente por la secante de $W_T^{(d)}$ entre $-11a/10$ y $-a$. Por [208, (5)] la secante para $T v$ es $(10/11+o(1))T/a^2$, y el error por (5) es $\le d$. Todo óptimo de $W_T^{(-d')}(-2a)$ tiene a lo sumo $35d'$ avances por la secante hacia $-19a/10$, pues $T v$ aporta $(5/19+o(1))T/a^2$ y el mismo error basta.

Si $h_d^0-h_0^0<a d/2$ en estas filas trasladadas, todo óptimo real hacia cero nace estrictamente a la izquierda del óptimo de precio $-a$ hacia $d$. De lo contrario por cruce, intercambiando las partes posteriores al encuentro, la diferencia sería al menos el incremento de la primera recta, que por (5) es $\ge 9ad/10$. Por tanto el origen real está a la izquierda de $d-80d'\le-79d'$, y en particular a la izquierda del origen de la segunda recta hacia $-d'$, situado en $[-36d',-d']$. Volvemos a cruzar, esta vez con la segunda recta, para deducir
$$
         h_0^0-h_{-d'}^0\le 2ad'+ad/10 < b_{l+1}d'/2 .
$$
Así cada infracción propaga la siguiente incluso con empates, salvo el ensayo fallido.

Para cada par de partida las filas de todos los ensayos están fijadas dados $i,u$. Aplicamos [272, (2)] con duración $S+T$ y [275, (1)] a los fallos de (5). Las probabilidades ordinarias se mantienen dadas las informaciones de allí por independencia de incrementos. El factor $w(z)\exp[C\log^{100}(2+S+T)]$ es $\le\exp[C'(\log M)^{100}]$ y $d^{4/5}\ge(\log M)^{400}$. En la llegada a $J$, el fallo del incremento implica una desviación de al menos $M m_J/2$ de la media por [208, (4)] y $b_J=o(M)$. Aplicamos [272, (4)] a distancia y parámetro $s=m_J$, antigüedad $S$ y $b_0=102$. La tolerancia $M^2\sqrt{m_J}(\log m_J)^{C_2}$ es $o(Mm_J)$. Los costos anteriores quedan dominados por el exponente negativo en $(\log m_J)^{102}$. Sumando también en todas las parejas iniciales queda (4).

Por [272, (3)] a antigüedad $S$ se tiene asimismo la cota de $K$ para los gradientes indicados, pues $K$ domina las pérdidas logarítmicas en el exponente. Aplicamos (4) a distancia $K$ en los intervalos de saltos de (1) y tomamos un salto mayor o igual al promedio en cada caso. Esto demuestra el primer punto.

### 3. Control exterior y aislamiento

Para cada candidato a $p$, sea $y=p-1$. Las fuentes en $u-S$ de caminos hacia $y$ durante $[0,S]$ se hallan a distancia $\le\lceil4S\rceil$ salvo fallo ordinario $\le e^{-c_2 S}$ de los relojes, por el cono de [208, §1] hasta $S$ y prolongación vertical. Por (4) para este $y$ y la cota de los gradientes para distancias menores que $K$ tenemos en todo el cono de entrada
$$
            h^0_{y-l}\le h_y^0+2K^2-bl/2\quad (l\ge K)
$$
y $h^0_{y-l}\le h_y^0+K^2$ si $0\le l<K$. En la primera desigualdad se puede quitar $2K^2$. Para las fuentes a menos de $K$ no usamos una recta de pendiente $b/2$.

En los enteros $1\le s\le S$ y en $S$, el aporte de las fuentes a distancia $\ge K$ queda por tanto acotado por $h_y^0+W_s^{(y)}(-b/2)$. Por [329, (3)] y [208, (5)] pedimos
$$
 W_s^{(y)}(-b/2)\le s+C S/b+\Delta/4 .
$$
El fallo ordinario simultáneo tiene probabilidad $\le C(1+S)e^{-c_3 K^4}$ por el parámetro de cola $c_3 K^4$ con $c_3$ suficientemente chico, pues $\Delta=K^2\sqrt S$. Se tiene $S/b=o(\Delta)$.

Para las fuentes a distancia menor que $K$ imponemos en las $K$ filas hasta $y$ que
$$
       \sup_{0\le s\le S}|N_j(s)-s|\le \Delta/(10K).
$$
La probabilidad de fallo para cada fila es $\le C(1+S)e^{-c_4 K^2}$ por Chernoff en enteros, el extremo final y monotonía entre ellos. Una trayectoria de esas fuentes recoge a lo sumo $s+2K\Delta/(10K)+2K$ marcas hasta tiempo $s$, sumando sobre los intervalos de permanencia y permitiendo los extremos de salto. Se obtiene $h_y(u-S+s)\le h_y^0+s+2\Delta$, pues $K^2=o(\Delta)$ y para las fuentes lejanas se puede prolongar hasta el siguiente entero o $S$ a costo de una unidad en la cota. También para esta parte se usan sólo estimaciones con las filas prefijadas, sin condicionar las probabilidades en la elección de $p$. Las otras cotas sobre relojes en (2) y (3) siguen de los mismos ensayos por unión sobre las posibles filas. Todos los fallos de ensayos de la losa pasan a masa $\le\mathcal E$ por [272, (2)], [275, (1)] y $K^2\gg(\log M)^{101}$.

Finalmente (2) es un requisito exterior, ya que la dinámica en $p-1$ sólo lee las filas de índice $\le p-1$. En el interior con (3), la vertical en $p$ domina en todo instante previo a una marca de $p$ la altura en $p-1$, por $b/2>3\Delta$ y (1). Se admiten los límites izquierdos de (2)–(3). De aquí que no se use la fila anterior. Hacia $q$ las alturas iniciales de todas las fuentes en $[p,q]$ son $\le h_q^0+4K^2$ por los gradientes acotados por arriba. La cuenta de intervalos de permanencia da para toda la duración
$$
         h_q(u-S+s)\le h_q^0+4K^2+s+8K\Delta+8K .
$$
Como $K\Delta=o(b)$, la vertical de $q+1$ supera la cota en los instantes de comparación. Así tampoco se usa la fila $q$ en las actualizaciones de $q+1$. En las filas exteriores a la derecha la igualdad entre juegos de relojes interiores se propaga por la regla de máximo. Esto prueba el tercer punto y concluye. $\square$

---

<a id="capitulo-359"></a>

## [359] El exceso de contacto a una potencia de logaritmo del flujo

Usamos [357]–[358] para separar dos coordenadas consecutivas del perfil en la arista. Sólo se imponen los sucesos de salida escasa bajo la medida original de candidatos. Al sumar las salidas en el ambiente de llegada hace falta una desigualdad sin término aditivo.

### 1. Resultado

Tomemos en la ley ordinaria las puntas $a,b$ de [276, (1)], las mismas que en [327], distintas, con la orientación $x\le y$ y $t\ge0$. Usamos $M=c^{-1/2}$, $r=r(c)$, la arista $(i,i+1)$ en tiempo físico $u<0$, y $d\lambda$ de [276]. Sea $K=\lceil(\log M)^{500}\rceil$. Entonces uniformemente en ambas puntas deterministas
$$
          \boxed{\displaystyle 0\le\int D\,d\lambda
                              \le C K^{1500}/M .}                   \tag{1}
$$
En particular el precio es $O_\epsilon(M^{-1+\epsilon})$ para todo $\epsilon>0$. El factor logarítmico de (1) es grande y no se propone como óptimo. Por [208, (4)] el flujo en exceso respecto de uno es asintótico a $1/M$. Para la varianza a precio fijo, aplicando [325, (1)] a puntas simultáneas y luego haciendo crecer la distancia,
$$
              0\le c\chi(r(c))-v(r(c))\le C K^{1500}/M .            \tag{2}
$$
Sólo esta consecuencia usa la existencia de la varianza a partir de contactos.

En $-N<u<0$, con $N$ arbitrario, escribimos $C_i(z)$ y $\mu_z$ como en [273], y $S,\Delta,\mathcal E,h^0$ como en [358]. Probaremos el siguiente control con el gradiente en el fondo antes de las dos marcas,
$$
          \mu_K\{\eta_i(u)\ge 1\}\le
                   \mathcal E+\frac{C K^{20}}M\,\mu_{K^7}(1).       \tag{3}
$$
Esta parte admite las puntas de [273]. Para deducir (1), si $D>0$ entonces $X_a>0$, $d_b>d_a$ y $\eta_i(u)\ge1$ por [254, (4)–(5)] en la orientación de [276, §3]. Por [275, (2) y §7], $D\le f_i^2$, la integral en $f_i>K$ tiene costo $\le C e^{-dK}$ y el resto exige $C_i(K)$. Así basta multiplicar (3) por $K^2$, controlar la masa del lado derecho y dejar crecer $N$.

### 2. La masa en el umbral ampliado

Para $z=K^7$ se tiene
$$
                         \mu_z(1)\le C K^{1421}.                    \tag{4}
$$
Usamos [273, §§3–4] con el supremo $A$ ya acotado en [275, (1)]. Retomamos los errores antes de debilitarlos a una potencia inversa fija del parámetro auxiliar. Más precisamente tomamos $r_*=r_0(1+z)$ con $r_0$ entero grande fijo y $S_*=r_*^{200}$. Aquí $r_*\le M^{1/10}$ para $M$ grande. En [256, (1)] aplicado mediante [273, §2] el costo principal es $\le C r_*^{203}$.
El fallo del conteo en el cono tiene precio $\le C w(z)e^{-d r_*}$. El de los conteos en $S_*$ es
$$
             \le C w(z)\exp(C\log^{100}(2+S_*)-d r_*^{1/2}).
$$
El de las semillas en [273, §3] se acota, antes de sumar las distancias $D_0\ge r_*^{196}$, por $C w(z)e^{-d D_0^{1/20}}$. En el caso terminal se usa la cota $C w(z)e^{-(\log M)^{101}}$ de su prueba. Aun multiplicados por $4S_*$, todos esos errores son acotados pues $\log w(z)=O((\log K)^{100})$. Queda (4) por $7\cdot203=1421$. Con esto (3) da (1), pues $1421+20+2<1500$.

### 3. Aproximar el interior por el libre

A $i,u$ fijos, en la ley ordinaria, exponemos la entrada al inicio de la losa de duración $S$, los relojes posteriores a $u$ y los de la losa exteriores a $[p,q]$, donde $p,q$ se eligen por la entrada como en [358, §1]. Cuando no existen se puede elegir un intervalo fijo admisible para definir las pruebas, descartando el caso en la estimación de partida. Fijamos una misma ancla de la entrada. En este condicionamiento **no** se revela $C_i(z)$ ni el evento sobre $\eta_i$. Las $m=q-p+1$ filas interiores conservan la ley de relojes independientes, puesto que la decisión de cuáles son se tomó sólo con la entrada.

Retenemos las condiciones de los dos primeros puntos de [358, §1]. El fallo tiene costo $\le\mathcal E$ bajo $\mu_K$. Son datos de la información expuesta. Llamemos buenas a las muestras interiores que satisfacen [358, (3)] y además las dos condiciones siguientes, con $H=K^3$.

* En cada fila, para todo $0\le s\le S-H$, hay una marca en $(s,s+H]$.
* En cada fila, todo intervalo de longitud a lo sumo $H$ tiene a lo sumo $4H$ marcas.

La probabilidad condicional de fallo es $\le C e^{-d K^3}$. Para la primera condición se buscan celdas enteras vacías de una malla de paso $H/3$, y para la segunda se cubre por celdas de paso $H$ de dos en dos, usando Chernoff. Los extremos se recortan al intervalo total y no hay marcas en los nodos deterministas casi seguramente. Para [358, (3)] se usa Chernoff en enteros y extremo a costo $C m(1+S)e^{-dK^4}$ por $\Delta=K^2\sqrt S$. Las uniones se absorben por $\log S\le K^{1/2}$. Por [272, (2)] con duración $S$ y [275, (1)] el fallo para la muestra de partida tiene masa $\mu_K$ a lo sumo $\mathcal E$. La probabilidad condicional ordinaria dada sólo la entrada y el futuro posterior a $u$ tiene la misma cota.

Tomemos
$$
                 x_j=\max_{p\le l\le j} h_l^0,\qquad p\le j\le q ,
$$
y sea $Y$ la salida del libre de [357] desde $x$, en estos mismos relojes interiores, con ley condicional $P_S(x,\cdot)$. Para una muestra buena se tiene
$$
                 0\le Y_j-h_j(u)\le K^6,\qquad p\le j\le q.         \tag{5}
$$
En efecto por [358] el proceso físico interior evoluciona aislado. Las alturas en las filas exteriores durante la losa son comunes a todas las muestras buenas. El libre permite todo camino físico. Se puede ver cada uno de sus máximos como una trayectoria desde algún nivel original $h_l^0$ con cruce instantáneo de filas, pues el máximo en la entrada $x$ equivale a permitir esos cruces al inicio.

Dada una trayectoria libre hacia $j$ con $d=j-l$ cruces de filas, llamemos $0\le s_1\le\cdots\le s_d\le S$ a los tiempos elegidos. Desde $s'_0=0$ se programan los nuevos avances en las marcas de las respectivas filas de llegada. Para el avance $a$ tomamos la primera de esas marcas estrictamente después de
$$
                     \max\{s'_{a-1},(s_a-mH)^+\}.
$$
Inductivamente $s'_a\le(s_a-mH)^++aH$. En efecto el tiempo desde el que se busca es $\le(s_a-mH)^++(a-1)H\le S-H$ pues $d<m$ y $mH\le S$. Se cumple $|s'_a-s_a|\le mH$. Con esos avances y cobrando las verticales resulta un camino permitido. Las posibles pérdidas están en intervalos de longitud $\le mH$ entre cada par de cortes, contando también sus extremos en las dos filas vecinas al cruce. El costo es $\le 8m(m+1)H\le K^6$ para $K$ suficientemente grande por la segunda condición. Esto vale incluso para filas originalmente vacías y cruces repetidos a un mismo tiempo. Se obtiene (5).

### 4. Sumar los perfiles desplazados

En la muestra de partida retiramos los casos en que $P_S(x,Y)<e^{-K^2}$. Por [357, (2)] su probabilidad dadas la entrada y los relojes posteriores a $u$ es $\le C e^{-K^2/2}$, ya que $S\ge K^{20}$ y $\log S\le K^{1/2}$. Por [272, (2)] y [275, (1)] el costo bajo $\mu_K$ es $\le\mathcal E$.

Dada la información de §3 con los dos primeros puntos de [358], sea $\mathcal A$ el conjunto de salidas $y$ por encima o en el umbral de probabilidad $e^{-K^2}$ que permiten una muestra buena de partida con $C_i(K)$ y $\eta_i(u)\ge1$. Basta tomar los $y$ para los que esta intersección con $\{Y=y\}$ tiene probabilidad condicional positiva. El conjunto es medible por la numerabilidad de las salidas. Para cada una de ellas, (5) implica
$$
                      0\le y_i-y_{i-1}\le K^6 .
$$
Bajamos todas las coordenadas de $p$ hasta $i-1$ en la misma cantidad entera $l\in[0,R]$, con $R=\lfloor\sqrt S/K^6\rfloor$. Se mantiene el orden. Denotamos por $y'$ el resultado. Por [357, (1)],
$$
           P_S(x,y')\ge \tfrac12 P_S(x,y)\ge\tfrac12 e^{-K^2}.
$$
Al menos la mitad de esa masa corresponde a muestras interiores buenas, ya que su fallo tiene probabilidad condicional $\le C e^{-dK^3}$. Esto se exige a cada salida de llegada antes de sumarlas.

Para toda muestra buena de llegada de salida $y'$ se cumple $C_i(K^7)$. En efecto, en la definición [273, §1] los premios $P_k,Q_k$, el evento $J_i$ y el umbral $e_i$ sólo leen el futuro posterior a $u$. Las alturas exteriores en $u$ son las mismas que en una muestra buena testigo de la partida, con la misma entrada anclada. Por (5) cada altura interior aumenta a lo sumo en $K^6$ respecto de ese testigo y la de $i$ disminuye a lo sumo en $K^6$, pues su coordenada libre quedó fija. Luego
$$
              d_i(h_{\rm llegada})\le K+2K^6\le K^7 .
$$
No se requiere mantener una identidad de ganadores.

La multiplicidad inversa es a lo sumo $K^6+1$ por la diferencia en $i-1,i$ como en [357, §4]. Sumando las probabilidades para los $R+1$ desplazamientos y recordando que sólo se usan las llegadas buenas, obtenemos para la información expuesta $\mathcal F$ de §3
$$
  P_S(x,\mathcal A)\le
       \frac{4(K^6+1)}{R+1}\Pr\{ C_i(K^7)\mid\mathcal F\}.
$$
La ley de esa probabilidad es la ordinaria. El factor es $\le C K^{20}/M$ pues $\sqrt S=M/K^8$. Promediamos quitando las restricciones exteriores en la cota superior y sumamos en $i,u$, lo que deja la masa $\mu_{K^7}(1)$. Todos los descartes se habían hecho en el lado de partida con $\mu_K$ y uniformemente en $N$. Esto prueba (3) y por §§1–2 la afirmación. $\square$
