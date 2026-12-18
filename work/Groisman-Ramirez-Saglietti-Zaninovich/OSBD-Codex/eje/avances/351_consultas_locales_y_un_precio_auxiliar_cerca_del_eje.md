# Consultas locales y un precio auxiliar cerca del eje

**15 de diciembre de 2026. Objetivo B.** Extendemos [272] a una familia de sucesos exteriores protegidos. La falta de un control uniforme de la parte negativa del gradiente es relevante para el alcance de la renovación. Se puede usar sólo la parte positiva. Además podremos probar un incremento a otro precio, menos inclinado que el del contacto.

## 1. Datos y fuentes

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

Consultamos en sólo lectura las fuentes siguientes en `../avances/auditoria_kpz/` el 15 de diciembre. Indicamos los 16 primeros caracteres del SHA-256.

| Texto | Versión | Uso |
|---|---|---|
| `alternativas/masa_local.md` | eb5cfed1d42cc0d0 | §§1–2, renovación a igual corte |
| `lecturas/masa_local.md` | 6ddede33644b2376 | §§1 y 6, revisión y variante para una familia sin cota de volumen |
| `prueba/07_encaje.md` | 2bdf74abb1464766 | (Testigo), líneas 93–98, a un único precio fijo |
| `lecturas/encaje.md` | c8c9a1f144bbe9ea | §§1–2, lectura de 07 |

En la renovación de la fuente el precio vive en un compacto interior. El argumento para familias de la segunda fuente es una extensión del dictamen. Lo verificamos aquí en las unidades del eje usando los insumos de [272]–[275]. En particular no usamos ninguna estimación de masas condicionales a estas escalas.

## 2. Renovar el rectángulo anterior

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

## 3. Sumar los radios sin volumen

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

## 4. Incremento a un precio que puede diferir del del contacto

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
      \exp[C\log^{1024}(2+a_0)-(\log s)^{b_0}]+\mathfrak e .         \tag{3}
 \end{split}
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
