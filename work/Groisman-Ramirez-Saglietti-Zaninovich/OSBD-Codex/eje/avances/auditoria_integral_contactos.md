# Auditoría integral · Contactos, dos puentes e inserción interior

**13 de diciembre de 2026. Dictamen favorable a la cadena que usa [53, (1)–(3)](53_calibracion_interior.md).** Rehice el cálculo de [33](33_factorizacion_entrada.md), [34](34_serie_browniana.md) y [36](36_inclinacion_de_la_hoja.md), y el paso por [35, §§2–6](35_ventanas_de_primera_variacion.md) en [41](41_insercion_sin_recorte.md). No encontré una implicación inválida en esta parte de la ruta a [59](59_transferencia_osbd.md). La cota de una marca interior es de orden $d q^{-5/2}$ **por posición fija** para el valor signado del ensayo de dos puentes. La curvatura en inclinación es $-4\epsilon^3$ hasta error menor que toda potencia. El costo de la inserción ya ajustada, en las unidades de la pieza, es $K e\epsilon^{-4p-3}N^{-2}$. Detallo las condiciones de estos tres cálculos porque confundir el condicionamiento, la orientación o las unidades alteraría la conclusión.

Las versiones auditadas tienen los siguientes SHA-256.

| Nota | Versión |
|---|---|
| [33] | e36711ad2719f235e58345d840632091f54a481f4adf3ce918b4094fd2db4429 |
| [34] | 2144f11f9440bd15fe2f9b40dace546d59148a70e0e667de40a83ff43863be21 |
| [35] | ed64084224c272ab800a79dcc205a2f01b8e62a44f7848b07d67bb7c7b8688c9 |
| [36] | 1d9ae85ba8d34c4287759cdacb783fbf2760adc3647acf19760abcbc6b17e098 |
| [41] | ce81bac5313dc38d01fe03c321cf6af3d6be347d857059471c1627319db4a06e |

## 1. Entradas y alcance

Tomo las entradas brownianas de [28, §1](28_suavizado_browniano.md) sobre representación por líneas ordenadas, ley de puentes y convergencia en ley del núcleo en compactos. Para las caras tomo el encierro de incrementos de [30, (1)–(2)](30_caras_brownianas.md), la recursión, las oscilaciones y el ensayo de brecha de [31, (1), §2.1 y (6)](31_pisos_en_el_maximo.md), con la adaptación a escalas comparables de [38, §2](38_probabilidad_intervalo.md). Para la inserción las pruebas y la hipótesis sobre copias son las de [39, §§1–2](39_pruebas_de_distancia.md). Compruebo su uso en esta cadena. Quedan fuera del dictamen la prueba interna de ese ensayo de brecha y las etapas posteriores de identificación y transferencia del campo.

No hay en los archivos locales de esta línea una copia primaria de *The directed landscape* de Dauvergne, Ortmann y Virág (DOV). Para precisar la dependencia, en §6 deduzco las propiedades de la hoja que usa [36] desde la convergencia de [28, (1)], la representación matricial de una línea de [31, §2.1] y la cola puntual de DOV, Teo. 2.5 empleada allí. Esos resultados de partida permanecen como entradas bibliográficas. La deducción permite verificar la separación de cuadrados y la identidad de inclinación sin hacer depender la calibración de una lectura de los teoremas de convergencia de trayectorias ni de una convención de signo en la simetría de la hoja.

## 2. Factorización uniforme en el extremo interior

Escribo $w(x)=(1+x)^8$ o $e^x$, y $\|f\|_E=\sup (|f|+|f'|)/w$ en el semieje. Es un espacio de Banach por convergencia uniforme local de función y derivada y convergencia uniforme de ambos cocientes. Los operadores son lineales complejos y la dualidad es bilineal. El vector $v(x)=x$ pertenece a ambos espacios. Para un núcleo regular la norma $E^*\to E$ se controla por la suma de los supremos de $|\partial_x^i\partial_y^j k|/(w(x)w(y))$ para $i,j=0,1$. La derivada en $x$ existe en la norma de la segunda variable por Taylor con una derivada adicional. Esto sirve también para funcionales que no sean medidas.

Para $\phi_t(u)=(8\pi t)^{-1/2}e^{-u^2/(8t)}$ y $k_t(x,y)=\phi_t(x-y)-\phi_t(x+y)$,
$$
 \partial_x\partial_y k_t(0,0)=-2\phi_t''(0)
      =c_*t^{-3/2},\qquad c_*=(2\sqrt{8\pi})^{-1}.
$$
El gradiente de esa derivada mixta se anula en cero y su hessiano es $O(t^{-5/2})$ en toda la recta de cada argumento. La derivada temporal de la mixta cuesta también $O(t^{-5/2})$. Integrando desde los ejes, donde el núcleo se anula, se obtiene
$$
 \|G_j\|\le Cj^{-3/2},\qquad
 \|G_{j+1}-G_j\|+\|G_j-c_*j^{-3/2}V\|\le Cj^{-5/2},
 \qquad V\mu=\mu(v)v .
$$
Para $H_n(y)=k_n(a,y)$ se expande en $y=0$. La derivada primera es $r_n=c_*a n^{-3/2}e^{-a^2/(8n)}$, la segunda nula, la tercera $O(n^{-2})$ uniforme en $a$. La primera derivada espacial cuesta $O(n^{-1})$ y su derivada temporal $O(n^{-2})$. Resultan las tres cotas de [33, (4)] para $H_n$, incluida la del residuo en $C^1$ ponderado. Los dos pesos absorben los polinomios de Taylor.

Para $U_s=\sum_{l+j=s}G_jA_l$, la parte $l\le s/2$ usa esas cotas y la parte $l>s/2$ cuesta en norma $O(\eta s^{-4})$ tanto para el valor como para la diferencia, incluido el sumando que entra con $j=1$. Así $\|U_s\|\le C\eta s^{-3/2}$ y $\|\Delta U_s\|\le C\eta s^{-5/2}$, donde en este apartado $\Delta$ es la diferencia hacia adelante. Con $Y_i=0$ para $i\le0$, sobre la bola unidad de $\sup_{i\ge1}(i\|Y_i\|+i^2\|\Delta Y_i\|)$, la convolución en $n$ cuesta
$$
        C\eta(n^{-1}+n^{-3/2}\log(2+n)).
$$
Para su diferencia, con $b=\lfloor n/2\rfloor$, la identidad exacta es
$$
 \Delta(U*Y)_n=\sum_{s\le b} U_s\Delta Y_{n-s}
       +U_{b+1}Y_{n-b}
       +\sum_{t=1}^{n-b-1}\Delta U_{n-t}\,Y_t .
$$
Los índices de suma empiezan en uno. Los costos son respectivamente $C\eta n^{-2}$, $C\eta n^{-5/2}$ y $C\eta n^{-5/2}\log(2+n)$. La contracción con $\eta$ suficientemente pequeño da $\|F_n\|\le C/n$ y $\|\Delta F_n\|\le C/n^2$. También $\|S\|\le1/2$ para $S=\sum_s U_s$.

Definamos $P_0 f=f(1)v$ y $R_0=I-P_0$. La identidad útil es
$$
 R_0(I-S)F_n=R_0H_n+
     \sum_{j,l\ge1} R_0 G_j A_l(F_{n-l-j}-F_n).
$$
Como $R_0V=0$, $\|R_0G_j\|\le Cj^{-5/2}$. En $j+l\le n/2$ se puede sumar $(j+l)j^{-5/2}\|A_l\|$ después de extraer $Cn^{-2}$ de la diferencia. Si $l>n/4$ el costo de toda esa cola es $O(\eta n^{-4})$. En el resto con $j>n/4$ se paga $O(\eta n^{-5/2})$ para $F_n$ y $O(\eta n^{-5/2}\log(2+n))$ para $F_{n-l-j}$, sumando $1/(n-l-j)$ sólo donde el índice es positivo. Esto evita utilizar el primer momento divergente de $j^{-3/2}$. Se deduce, con $h=(I-S)^{-1}v$ y $p_n=((I-S)F_n)(1)$,
$$
   F_n=p_n h+O_E(n^{-2}),\qquad
   |p_n|\le C/n,\quad |\Delta p_n|\le C/n^2 .
$$
La recursión en índice fijo es finita. Las series de los operadores y la de Neumann convergen localmente de manera uniforme por las cotas dadas. En la variante holomorfa se puede derivar por Cauchy el residuo completo $F_n-p_nh$.

Para la marca ponemos $D_l=A_l^Q-A_l^P$. A la izquierda se usa $A^P$ desde $a$ y a la derecha $(A^Q)^{\mathsf T}$ desde $b$, con $[A^{\mathsf T}f](g)=[Ag](f)$. Sean $m=q-n$, $n,m\ge\gamma q$, $\sum l^4\|D_l\|\le d_0$. Entonces
$$
 \begin{split}
 M_{n,m}&=\sum_{l\ge1}[D_l F_n^P](F_{m-l}^{Q,-}),\\
 M_{n,m}-p_n^P p_m^{Q,-} c&=O_\gamma(d_0 q^{-3}),\qquad
 c=\sum_{l\ge1}[D_l h^P](h^{Q,-}).
 \end{split}                                                     \tag{A}
$$
Para $l\le m/2$ el error de ambos reemplazos por $ph$ cuesta $C_\gamma\|D_l\|q^{-3}$. Cambiar $p_{m-l}$ a $p_m$ añade $C_\gamma l\|D_l\|q^{-3}$. Para $l>m/2$ se usa la cola $O(d_0 m^{-4})$, $\|F_n^P\|\le C_\gamma/q$ y la cota uniforme del otro factor, que vale cero si $m-l\le0$. No se aplica (A) a una marca que llegue hasta la última celda.

### Peso para puntas desiguales

Con $w(x)=e^x$, $|\lambda|\le1/2$ real y $t\ge1$, completar el cuadrado da
$$
 e^{\lambda u-2\lambda^2 t}
 |\partial_t^p\partial_u^i\phi_t(u)|
 \le C_{p,i}t^{-1/2-p-i/2}(1+|\lambda|\sqrt t)^{2p+i}.
$$
Al sustituir $u=a\pm y$ y usar $\lambda a$ en el peso, se pierde a lo sumo $e^{y/2}$, absorbible incluso después de Taylor. Para la diferencia temporal se paga como mucho $e^{2\lambda^2}$ al integrar de $n$ a $n+1$. Se tienen las cotas de $H_n$ al multiplicar el lado izquierdo por $w_n^a=e^{\lambda a-2\lambda^2 n}$, con pérdida polinómica en $1+|\lambda|\sqrt q$ hasta $n=q$. En la convolución y en la proyección la propiedad usada es $w_n^a\le w_i^a$ si $i\le n$, también cuando se acota una diferencia en $i$. Así las cotas previas valen con esos pesos en el espacio truncado hasta $q$. Usando $-\lambda$ desde $b$ se obtiene (A) con el error multiplicado a la izquierda por
$$
                     e^{\lambda(a-b)-2\lambda^2 q},              \tag{B}
$$
y la misma pérdida polinómica a la derecha. En efecto $w_m^b\le w_{m-l}^b$ con el signo ya invertido. El término principal, sin cancelación, tiene cota $C_\gamma d_0 q^{-2}$ con los mismos factores.

## 3. Leyes de una serie y orden de la marca

Tomemos los dos movimientos independientes de varianza cuatro $B,W$ de [34, §1] y $X=x+B$. Antes de ensayar el núcleo, las condiciones en $x$ forman un intervalo $I$ de longitud a lo sumo $2\delta$, posiblemente vacío. Con $m_i=\min_{[i-1,i]}B$, si $I\ne\varnothing$ entonces $|m_i-m_1|\le 2\delta$ para $i\ge2$. Dado el pasado hasta $i-1$, el mínimo relativo de la celda nueva tiene densidad acotada por reflexión. Por iteración $\Pr(I\ne\varnothing)\le(C\delta)^{l-1}$. En $I$, $x\le-m_1$ y $y=x+B(l)\le B(l)-m_l$. Ambos mayorantes tienen momentos exponenciales absolutos de todo orden uniformes en $l$. Cauchy–Schwarz da
$$
   \mathbb E[{\bf1}_{I\ne\varnothing}\sup_{x\in I}e^{x+y}]
       \le C(C\delta)^{(l-1)/2}.
$$
La esperanza del módulo de $e^{\zeta W(l)-2\zeta^2l}$ es $e^{2(\Im\zeta)^2l}$ y para la normalización con $-2(\Re\zeta)^2l$ es uno. $I$ depende sólo de $B$. La variación de la medida $A_l^J$ con peso $e^{x+y}$ se acota por $C\delta e^{2l}(C\delta)^{(l-1)/2}$ en el disco, o con el mismo mayorante en toda la banda de la segunda normalización.

Para la diferencia hay que conservar el factor de distancia. Fijados $B,W$, el máximo ensayado es
$$
 U_J=\max_{u,v\in[0,l]}\left\{
 D_J(u,v)+\frac{-B(u)+W(u)}{2}+\frac{-B(v)-W(v)}{2}\right\}
                \le x+\delta
$$
donde la desigualdad indica el evento. Por [34, (1)] la diferencia de funciones de distribución integrada en cualquier subintervalo de $x$ tiene módulo $\le2d e^{\alpha l}$. Esto sale de restar dos pruebas de parte positiva, también con átomos. Para $f,g$ en la bola de $E$, la norma más la variación de $f(x)g(x+B(l))$ en $I$ se acota por $(1+4\delta)\sup_I e^{x+y}$. Integrar por partes y promediar da $C d e^{(\alpha+2)l}(C\delta)^{(l-1)/2}$ para la norma de operador de la diferencia. Elegir $\delta$ pequeño según $\alpha$ permite sumar con $e^{2l}$ y hacer tan pequeña como se quiera la primera suma de [34, (3)]. La cota proporcional a $d$ es en **norma de operador**. Para la integración de palabras se usa por separado la variación pequeña de cada ley. La dependencia holomorfa en el disco se sigue del mismo dominio de ensayo y de los momentos gaussianos de $W(l)$ para cada duración, y después de las sumas uniformes.

Una palabra de contactos lleva un tramo libre estrictamente positivo entre dos series consecutivas. Escribiendo $A^J=\sum_l A_l^J$, $G=\sum_jG_j$, la integral de una palabra con $k$ letras, pesada por $xy$ en las puntas, es $[A^J(GA^J)^{k-1}v](v)$. La suma de todas las palabras es $\mathcal C_J$ de [36, (1)]. En cada diferencia de dos palabras se deja $P$ antes de la marca y $Q$ después. Al transportar los factores posteriores a la prueba derecha por simetría de $k_j$ se obtiene
$$
 \mathcal C_Q-\mathcal C_P
  =[(A^Q-A^P)(I-GA^P)^{-1}v]
          \big((I-G(A^Q)^{\mathsf T})^{-1}v\big)=c.             \tag{C}
$$
Los dos desarrollos convergen absolutamente por las cotas anteriores. Para las integrales, cada enlace se controla por $\sup e^{-u-v}|k_j(u,v)|\le C j^{-3/2}$ y cada letra por su variación ponderada. La transpuesta intercambia sólo las dos brechas. El desplazamiento $W(l)$ sigue orientado como en la palabra original. Cambiar el signo de la inclinación en la parte derecha daría en general otro escalar. Por (C), $|c|\le C_\alpha d$ en el disco y análogamente para derivadas de orden fijo en discos interiores.

## 4. El ensayo exacto de [34, (7)]

El patrón de celdas libres y series se determina con el primer movimiento. El mínimo de $X$ en cada celda no libre debe pertenecer a $[-2\delta,0)$ y las celdas libres exigen mínimo no negativo. La primera y la última deben ser libres **como parte del evento**. Las series llevan muestras independientes, y se marca la que empieza en el entero determinista $n$. Integrando desde el inicio fijo $a$ hasta la densidad terminal en $b$, un tramo libre de longitud $j$ da $k_j$ por reflexión. La transformada en el desplazamiento terminal $w$ del otro movimiento, con factor $e^{\zeta w-2\zeta^2 q}$, da uno en el tramo libre y la letra de §3 en cada serie. Por Markov en los cortes deterministas de cada patrón, la transformada de la densidad conjunta signada es exactamente $M_{n,q-n}(\zeta)$ de (A). La última letra puede ocupar $l$ celdas sólo cuando quedan $q-n-l\ge1$ celdas a la derecha. El mismo cálculo se obtiene condicionando en los cortes interiores de cada partición de los puentes. Los tramos libres exteriores permiten la densidad a puntas fijas en la brecha y una convolución gaussiana de duración al menos dos en el desplazamiento. En particular la inversión identifica la versión de puentes para todo $w$. Si $a=0$ o $b=0$ la exigencia de libertad inicial o terminal da probabilidad cero.

Supongamos $c(0)=c'(0)=0$. Por Cauchy, $|c(\zeta)|\le C_\alpha d|\zeta|^2$ en $|\zeta|\le1/2$. Tomemos $\lambda=(a-b)/(4q)$, $\theta=w/(4q)$. Las hipótesis dan $|\lambda|\le1/2$ y $|\theta|\le1/8$. El peso (B) es $e^{(a-b)^2/(8q)}$. Para $\zeta=\theta+i\xi$ con $|\xi|\le1/4$, (A) y el término principal dan
$$
 e^{(a-b)^2/(8q)} |M_{n,q-n}(\zeta)|
 \le C d(1+|\lambda|\sqrt q)^C
                    \big(q^{-3}+q^{-2}(\theta^2+\xi^2)\big).
$$
Para invertir queda el factor de módulo $e^{2\theta^2 q-\theta w-2\xi^2q}$. La integral con $e^{-2\xi^2q}$ de la última suma es $\le C q^{-7/2}(1+w^2/q)$. La ganancia $q^{-1}$ del término principal usa las **dos** anulaciones.

Si $|\xi|\ge1/4$ se normaliza con $-2\theta^2 q$. Cada tramo libre lleva $e^{4i\theta\xi j-2\xi^2j}$. Se retira $e^{-\xi^2}$ de un tramo exterior y en todos queda al menos el descuento $e^{-j/16}$ porque $2j-1\ge j$ para $j\ge1$. Se puede pagar $e^{c_0 q}$ distribuyéndolo en todas las duraciones con $0<c_0<1/32$. Para los dos exteriores se usa el peso de sus duraciones individuales, cuyo producto domina (B), y se conserva sólo el polinomio de $1+|\lambda|\sqrt q$. Quitada ahora la restricción de duración, la suma de las normas de los exteriores es finita por el descuento. La de los enlaces libres internos es acotada, la de letras ordinarias suficientemente pequeña y la de la diferencia $\le C d$ por la segunda normalización del §3. Las dos sumas geométricas dan, tras el peso (B), cota $C d(1+|\lambda|\sqrt q)^C e^{-c_0q-\xi^2}$. Así también aquí se conserva el precio de la marca.

Finalmente $2\theta^2q-\theta w=-w^2/(8q)$. Se divide por
$$
         \phi_q(b-a)\phi_q(w)
              =(8\pi q)^{-1} e^{-((a-b)^2+w^2)/(8q)}.
$$
Se cancelan ambos exponenciales, se gana un factor $8\pi q$ y queda exactamente la cota
$$
 |\mathcal B_n(a,b,w;q)|
 \le C_{\alpha,\gamma}d q^{-5/2}
           (1+(|a-b|+|w|)/\sqrt q)^C .                          \tag{D}
$$
No hay división por la probabilidad de libertad en las puntas. El resultado estima una diferencia ya promediada en los puentes. No se ha estimado su variación total con respecto a trayectorias interiores.

## 5. Cálculo de las dos puntas integradas de [36, (3)]

Sea $T_j$ la suma de las palabras de duración $j$ que empiezan y terminan en contacto, sin los tramos libres exteriores. Con $r_j=j^{-3/2}$ para $j\ge1$ se tiene $(r*r)_j\le C r_j$ separando las mitades. La cota de variación de §3 permite dominar cada letra por $\eta e^{-2l}\le C\eta r_l$ y el enlace intermedio por $C r_j$ retirando los pesos ya pagados en las letras. En consecuencia una palabra de $k$ letras cuesta a lo sumo $(C\eta)^k C_1^{k-1}r_j$ con otra constante $C_1$. Se deduce
$$
           \iint e^{u+v}|T_j|(du,dv)\le C j^{-3/2}.
$$

Para la inclinación real $\theta$, sea $S_n(x;\theta)$ la probabilidad sin marca de [36, §1]. Se resta el evento todo libre **antes** de integrar en $x$. La diferencia es no negativa. Si $B$ está fijado, para contribuir se requiere $-\min B-2\delta\le x<-\min B$, además de $x\ge0$. No hay resta de dos integrales infinitas. Al integrar el extremo inicial y el final de cada patrón, las dos duraciones libres $a,b\ge1$ aportan
$$
 L_a(u)L_b(v),\qquad
 L_a(u)=2\Phi\big(u/(2\sqrt a)\big)-1
       =\frac{u}{\sqrt{2\pi a}}+O(u^3a^{-3/2}).
$$
Además $0\le L_a(u)\le u/\sqrt{2\pi a}$. En la suma con $a+b=r\ge2$, el producto de los términos lineales da $uv/2+O(uv/\sqrt r)$ al comparar $\sum_{a=1}^{r-1}(a(r-a))^{-1/2}$ con la integral $\pi$ en ambas mitades monótonas. Para el error se usa un residuo cúbico cada vez y la cota lineal en el otro factor. La suma de $a^{-3/2}(r-a)^{-1/2}$ es $O(r^{-1/2})$. El error total es $\le C e^{u+v}r^{-1/2}$. Con $r=n-j$, los $j\le n/2$ pagan $O(n^{-1/2})$. En la cola, incluida la parte $j\ge n-1$ ausente en el intervalo finito, basta sumar $Cj^{-3/2}$. Así
$$
 \int_0^\infty [S_n(x;\theta)-L_n(x)]\,dx
             =\tfrac12\mathcal C_J(\theta)+O(n^{-1/2}).          \tag{E}
$$
El factor $1/2$ proviene de las **dos** puntas de varianza cuatro. El error es uniforme por la elección de $\delta$.

## 6. Entradas de la hoja y escala de la inclinación

Rehago aquí la reducción a resultados de la referencia browniana para poder controlar el uso de la hoja en ventanas y series elegidas después de fijar los movimientos. Sean $P_m$ los núcleos sin deriva de [28, (1)] y $\mathcal S$ su límite en ley uniforme en cada compacto. Escribo $B_j(t)=L_j^B(0,t)$ para el peso libre de $j$ filas, sin deriva. La entrada puntual empleada es
$$
 \Pr\{j^{1/6}|B_j(1)-2\sqrt j|>u\}\le C e^{-c u^{3/2}}
                     \qquad(u\ge1).
$$
Es la cola de DOV, Teo. 2.5 en las unidades de [30, §4](30_caras_brownianas.md) y [31, §2.1].

### 6.1. Rectángulos, traslaciones e inclinación

En un intervalo fijo de tiempos positivos alejado de cero, sobre cualquier subintervalo de longitud $\le C_0 j^{-1/3}$, la misma cola con otras constantes vale para el supremo de $j^{1/6}|B_j(t)-2\sqrt{jt}|$. Detallo la uniformidad. Por [31, §2.1], para $s<t$ las dos variables se representan por los mayores valores propios de $\sqrt s M_1$ y $\sqrt t(M_1\cos\gamma+M_2\sin\gamma)$, con $M_i$ matrices gaussianas hermitianas independientes de tiempo uno y $\cos\gamma=\sqrt{s/t}$. El mayor valor propio $\Lambda_\gamma$ de la combinación sin $\sqrt t$ es Lipschitz en el ángulo en cada realización. A cada ángulo fijo la matriz derivada es independiente de la primera y la derivada del valor propio tiene ley normal estándar por invariancia unitaria y simplicidad casi segura. Jensen en el ángulo da
$$
       \mathbb E e^{v(\Lambda_\gamma-\Lambda_0)}
                    \le e^{v^2\gamma^2/2},\qquad v\in\mathbb R.
$$
Para $t-s\le C_0 j^{-1/3}2^{-k}$ la parte de rotación tras normalizar tiene escala subgaussiana $C2^{-k/2}$. La parte restante es $j^{1/6}(\sqrt t-\sqrt s)(\Lambda_0-2\sqrt j)$ y se usa la cola puntual. El costo de que la suma supere $u2^{-k/4}$ en módulo es $\le C\exp(-c u^{3/2}2^{k/2})$ para $u\ge1$. Al sumar en las mallas diádicas, con a lo sumo $2^k$ pares por nivel, y añadir un punto inicial, queda la cota del supremo por continuidad.

En un cuadrado fijo de argumentos se aplica esta cota a los perfiles de $P_m$ con entrada fija y a uno con salida fija por inversión. La diferencia entre la tangente y $2\sqrt{mt}$ es acotada tras normalizar en esta ventana. Para $x_0\le x\le x_1$ y $y\ge y_0$, el incremento $P_m(x,y)-P_m(x,y_0)$ está entre los de $x_0$ y $x_1$ por cruce y recombinación de caminos. En efecto se pueden tomar mínimo y máximo de sus tiempos de corte coordenada a coordenada preservando la suma de los dos pesos. Así los tres perfiles indicados controlan toda la norma sobre el cuadrado. Por convergencia en ley se obtiene la cola para la hoja, usando el evento abierto de exceder el nivel.

La traslación común en $x,y$ deja la ley invariante por incrementos estacionarios en las filas. Para desplazar sólo la salida por $z$ fijo, sea $c_m=1+2z m^{-1/3}$. Por escalamiento browniano, como funciones en el compacto,
$$
 \begin{split}
 P_m(x,y+z)\ \stackrel d={}&
 \sqrt{c_m}P_m(x/c_m,y/c_m)
     +2m^{2/3}(\sqrt{c_m}-1)-2z m^{1/3}\\
 &+2m^{1/3}(y-x)(c_m^{-1/2}-1).
 \end{split}
$$
El término determinista tiende a $-z^2-2z(y-x)$. El primer término converge a $\mathcal S(x,y)$ por la convergencia compacta y continuidad del límite. Por tanto $\mathcal S(x,y)+(y-x)^2$ es estacionaria por traslaciones de ambos argumentos por separado. Para $\mathcal S_\epsilon(u,v)=\epsilon\mathcal S(u/\epsilon^2,v/\epsilon^2)$, una cubierta de cantidad polinómica de cuadrados unitarios después de desescalar da [36, (4)] con $K$ polilogarítmico y fallo $O_A(\epsilon^A)$ para cualquier $A$. Integrar la cola truncada por uno da los momentos de la norma. Con $z=\epsilon\theta$ la identidad de desplazamiento da precisamente
$$
 \mathcal S_\epsilon(u,v)-2\theta(v-u)
       \ \stackrel d=\ \mathcal S_\epsilon(u,v+\epsilon^3\theta)
                         +\epsilon^3\theta^2 .                   \tag{F}
$$

### 6.2. Separación de cuadrados en una sola hoja

Verifico la estimación de [36, §2] por una bisección browniana. Para $d\ge2$, $a=\lfloor d/2\rfloor$, $\tau=a/d$, un corte a fracción de duración $x$ tiene peso, como proceso en $x\in[0,1]$, de ley $B_a(x)+B'_{d-a}(1-x)$ con independencia. Su máximo $Z$ tiene ley $B_d(1)$. La pérdida determinista es
$$
 2\sqrt d-2\sqrt{ax}-2\sqrt{(d-a)(1-x)}
 =\sqrt d\big[(\sqrt\tau-\sqrt x)^2+
          (\sqrt{1-\tau}-\sqrt{1-x})^2\big]
 \ge\tfrac12\sqrt d\,(x-\tau)^2 .
$$
Para $R\ge1$ se excluye $Z<2\sqrt d-R^2 d^{-1/6}/8$ a costo $C e^{-cR^3}$. En $[1/100,99/100]$ se separan los intervalos $j\le d^{1/3}|x-\tau|\le j+1$ a cada lado. Si algún corte óptimo tiene $d^{1/3}|x-\tau|\ge R$ allí, al menos una de las dos líneas debe exceder su forma en $\ge c j^2 d^{-1/6}$ para $j\ge\lfloor R\rfloor$, con $R$ grande. Por §6.1 y suma en $j$ cuesta $C e^{-c'R^3}$. En $x\le1/100$ basta acotar los supremos de las dos líneas hasta tiempos $1/100$ y $1$. Para tiempo $T$ se tiene $\Pr(\sup_{[0,T]}B_j\ge b)\le 2\Pr(B_j(T)\ge b)$, pues al primer alcance se puede prolongar en la última fila con incremento no negativo con probabilidad condicional al menos $1/2$. La suma de las formas terminales es a lo sumo $2\sqrt d(1-c_0)$ por $\tau\in[1/3,2/3]$. Excluir $Z<2\sqrt d-c_0\sqrt d/2$ y usar la cola puntual para los dos supremos cuesta $C e^{-cd}$. El otro borde es simétrico. Para $R>d^{1/3}$ el evento es vacío. Queda para cualquier duración física $V$ y puntas fijas una desviación del corte central respecto de la interpolación mayor que $V R d^{-1/3}$ con probabilidad a lo sumo $C e^{-cR^3}$.

Para pasar de ese corte a los de toda una trayectoria hay que evitar aplicar el cálculo a puntas seleccionadas por los mismos movimientos. Escalemos [28, (1)] a $m$ filas y duración $m$ en el par diagonal $x=y=z$, con recta de cortes $b_i=i+2m^{2/3}z$. Se elige el mayor óptimo en tiempos de corte. Existe por compacidad y cierre bajo máximo coordenada a coordenada, es monótono en las dos puntas por la recombinación de §6.1 y sus restricciones son óptimos mayores entre sus puntas por sustitución.

Bisequemos los intervalos de filas en mitades enteras. En profundidad $k$, para un nodo de $d$ filas, ensayemos pares de puntas deterministas en mallas de paso $d^{2/3}$ alrededor de las dos posiciones $b_i$, en radios $C_1R m^{2/3}+2d^{2/3}$. Sólo se ensayan duraciones en $[d/4,4d]$. Para cada par usemos el corte central con parámetro $R(k+1)^2$. La unión de fallos en todas las mallas y niveles cuesta a lo sumo
$$
 \sum_{k\ge0} C_{C_1}(1+R)^2 2^{7k/3}
          \exp\{-cR^3(k+1)^6\}\le C' e^{-c'R^3}.
$$
En efecto hay a lo sumo $2^k$ nodos y $C_{C_1}(1+R)^2 2^{4k/3}$ pares por nodo. Deténgase la bisección para $d<C_2R^3(k+1)^6$. En un nodo anterior a la detención, redondear las dos puntas reales ambas por abajo y ambas por arriba encierra el corte por monotonía. Se obtiene error respecto de su propia recta $\le C R(k+1)^2 d^{2/3}$, incluido un paso de malla. Las hipótesis de esta inducción se verifican sumando los errores de los ancestros. El error en duración por fila está acotado por $C'R(k+1)^2 d^{-1/3}$ por suma geométrica de los cambios de pendiente. Es $\le1/8$ tomando $C_2$ grande y ambos redondeos están en el rango de ensayo. El error total de posición es $\le C R m^{2/3}\sum_{k\ge0}(k+1)^2 2^{-2k/3}$, que permite elegir $C_1$ de antemano. En un nodo terminal basta la monotonía en el índice de corte y la duración $O(d)$ heredada del padre. Para $R$ fijo, $O(R^3(1+\log m)^6)=o(m^{2/3})$. El mismo control incluye los tramos horizontales de las filas, añadiendo un paso de la recta. Así la probabilidad en límite superior de salir de un tubo transversal de radio $C R$ es $\le C'e^{-c'R^3}$.

En coordenadas sin el factor $\epsilon$, las separaciones de [36, §2] son $\ge\epsilon^{-2}$. Para cada intervalo se usan las dos diagonales de sus puntas y el orden del mayor óptimo para encerrar simultáneamente los óptimos mayores de todo el cuadrado. Tomando $R$ una fracción fija suficientemente pequeña de $\epsilon^{-2}$, los tubos ampliados son disjuntos en cada fila. Para cada cuadrado se conserva el ruido browniano en su tubo y se rellena fuera con innovaciones independientes. Por disjunción de incrementos, las copias son independientes entre sí. En el acierto de las dos contenciones, en el ambiente común y en la copia, los máximos son iguales en todo el cuadrado porque los caminos en el tubo tienen idénticos incrementos. Para $r$ intervalos hay a lo sumo $4r$ fallos de diagonal que sumar. Fijada cualquier familia finita antes de $m\to\infty$, la tensión de los marginales en compactos permite el paso a un límite conjunto con la ley producto en las copias. La igualdad de restricciones es cerrada. Se obtiene un acoplamiento con fallo $\le C r e^{-c\epsilon^{-6}}$ para la hoja. Esto justifica la parte probabilística de [36, §2] sin ninguna independencia exacta entre restricciones de una hoja.

## 7. De la supervivencia a la curvatura de [36]

Sean $H,C$ movimientos independientes de dos lados de varianza dos, desde cero, independientes de la hoja. Con $Y=H+C$, $B=-Y$ y $W=H-C+4\theta\,{\rm id}$, los procesos $B,W$ son independientes de varianza cuatro, el segundo con deriva $4\theta$. Si $X=x+B$ y $t=x+\delta$, entonces
$$
 2\delta+X(u)+X(v)+W(v)-W(u)
        =2[t-H(u)-C(v)+2\theta(v-u)].
$$
El máximo $M_\theta$ de [36, §3] lleva por tanto $-2\theta(v-u)$ dentro de la función maximizada. Esta convención es esencial para el signo del ajuste.

Fijemos $n=\lceil\epsilon^{-L_0}\rceil$ con $L_0$ constante y la celda de longitud uno. La primera y la última libres exigen $t\ge Y_\partial+\delta$, y el evento todo libre es $t\ge Y_*+\delta$. Para la diferencia en (E) sólo contribuye $t\in[Y_*-\delta,Y_*+\delta)$. Por §6.1 y reflexión para los movimientos en los intervalos con puntas de una malla de paso $\epsilon^2$, salvo fallo de cualquier potencia de $\epsilon$ se tiene, con $r=|u-v|$,
$$
 H(u)+\mathcal S_\epsilon(u,v)-2\theta(v-u)+C(v)
 \le \min(Y(u),Y(v))+K\epsilon-r^2/\epsilon^3+
                                       K\sqrt{r+\epsilon^2}+r .
$$
Se usan ampliaciones de un paso para las dos puntas y una unión polinómica, también en $[-1,n+1]$. Sustituir $r=\epsilon^2 z$ acota la corrección por $K'\epsilon$ uniformemente en $z\ge0$. Con la diagonal resulta $|M_\theta-Y_*|\le\delta/4$ para $\epsilon$ pequeño. Si $r\ge1$ el lado derecho está por debajo de $Y_*-\delta$ en $[0,n]$.

Fijados los movimientos y el umbral, la partición en series se determinó sin la hoja. El paso de muestras independientes por serie a una sola hoja en sus cuadrados cuesta $\le C n e^{-c\epsilon^{-6}}$ en probabilidad condicional por §6.2 y traslación común. Cada partición pertenece a una lista finita. No se tiene que construir un acoplamiento simultáneo en $t$. Para una pareja con un extremo en una libre se tiene $\min(Y(u),Y(v))\le t-\delta$. Si los extremos están en series distintas, $r\ge1$. En ambos casos la pareja pasa el ensayo en el evento bueno. Quedan exactamente las restricciones internas de las series. La comparación se integra en longitud a lo sumo $2\delta$. En el evento bueno el tramo resultante tiene longitud
$$
              Y_*+\delta-\max(M_\theta,Y_\partial+\delta).
$$
El extremo inferior es $\ge\delta$ porque $Y_\partial\ge0$, y es también $\ge Y_*-\delta$ por la diagonal. La expresión fuera del evento bueno tiene costo despreciable en esperanza por Cauchy–Schwarz, aumentando el orden del fallo y usando los segundos momentos polinómicos de las normas de los movimientos y de la hoja.

Para $D\ge1$, $\Pr(Y_\partial\ge Y_*-D)\le C(D+1)/\sqrt n$. En la unidad inicial se condiciona hasta tiempo uno y se usa la densidad acotada por $C/\sqrt{n-1}$ del máximo posterior relativo al valor en uno. La oscilación de la primera unidad tiene media acotada. La otra punta se reduce al mismo cálculo con $Y(n-\cdot)-Y(n)$. Así retirar el máximo con $Y_\partial+\delta$ cuesta $O(n^{-1/2})$ en el acierto, pues la pérdida está acotada y exige cercanía al borde. Resulta
$$
 \tfrac12\mathcal C_{J^\epsilon}(\theta)
    =\mathbb E[Y_*+\delta-M_\theta]+O(K n^{-1/2})+O_A(\epsilon^A)
                       \qquad(|\theta|\le1/2).                  \tag{G}
$$

Por (F), si $s=\epsilon^3\theta$, se puede sustituir $v$ por $v'=v+s$. El proceso $C(v'-s)-C(-s)$ tiene la ley del movimiento original y sigue independiente de la hoja y de $H$. El sumando $C(-s)$ puede estar correlacionado con él, pero se extrae del máximo antes de promediar y tiene media cero. Por tanto $\mathbb E M_\theta=\epsilon^3\theta^2+\mathbb E M_0^{[s,n+s]}$, cambiando sólo la ventana de salida. En ambos dominios se admite la diagonal en $[1,n-1]$. Acotando las oscilaciones de $Y$ en los bordes ampliados por $K$, salvo fallo arbitrario, esa diagonal llega al menos a $Y_*-K-\delta/4$ y cualquier candidato exclusivo vale a lo sumo $Y_\partial+K+\delta/4$. La diferencia es de módulo $\le 2K+1$ y para ser no nula necesita $Y_\partial\ge Y_*-2K-2$. La esperanza cuesta $O((K+1)^2 n^{-1/2})+O_A(\epsilon^A)$.

Con $L_0>2R+2$ y $A$ grande se obtiene de (G)
$$
 \mathcal C_{J^\epsilon}(\theta)=
 \mathcal C_{J^\epsilon}(0)-2\epsilon^3\theta^2+O_R(\epsilon^R)
                     \quad (|\theta|\le1/2,\ \theta\ \text{real}).
$$
No se deriva el error real. Se usan las cotas holomorfas de §3 para las derivadas tercera y cuarta y cocientes centrados en cero con paso $\epsilon^{R+1}$. El error de función tomado de orden $\epsilon^{4R+6}$ aporta a lo sumo $O(\epsilon^{2R+4})$ y el del cociente $O(\epsilon^{2R+2})$. Así
$$
       \mathcal C'_{J^\epsilon}(0)=O_R(\epsilon^R),\qquad
       \mathcal C''_{J^\epsilon}(0)=-4\epsilon^3+O_R(\epsilon^R).
                                                                    \tag{H}
$$

## 8. Ajuste simultáneo exacto

Para $\theta$ real, toda palabra positiva decrece al elevar el núcleo. Para una minoración de la diferencia basta la palabra de una sola letra de duración uno. Con $m=-\min_{[0,1]}B$ y $U_J$ de §3, en el evento
$$
      1\le m\le2,\quad |B(1)|\le1/4,\quad |U_J-m|\le\delta/4
$$
el umbral de $x$ para el núcleo trasladado verticalmente por $a$ es $U_J+a-\delta$. Para $|a|\le\delta/8$ cae en $[m-11\delta/8,m-5\delta/8]\subset[m-2\delta,m)$ y en el interior de $x\ge0,x+B(1)\ge0$. El peso $x(x+B(1))$ allí está separado de cero. Al pasar de $a_1$ a $a_2>a_1$ se pierde longitud exacta $a_2-a_1$.

La probabilidad del evento está acotada por debajo uniformemente en $|\theta|\le1/4$ y $\epsilon$ pequeño. Los dos primeros requisitos tienen probabilidad positiva fija. Para la hoja se obtiene el tercero con $\delta/8$ en lugar de $\delta/4$ por la comparación con la diagonal de §7 en longitud uno. Para el sistema próximo se condiciona en $B,W$. Si la distancia de [34, (1)] en longitud uno es $d_1$ respecto de la hoja, la diferencia de dos partes positivas a distancia $\delta/8$ acota cada probabilidad de cola con ese margen a costo $16d_1/\delta$. Para la cola inferior se usa el complemento de la rampa creciente. Esto admite átomos del máximo y umbrales dependientes de $B,W$ ya fijados. Se obtiene la cota inferior de [36, (9)]. La superior y su versión para las derivadas en inclinación se deducen de (C) y Cauchy con precio $C|a_2-a_1|$. En ningún paso se pide una derivada vertical.

Para que las dos primeras derivadas en cero de $\mathcal C_Q$ estén a distancia $\le\epsilon^{10}$ de las de la hoja basta comparar una lista finita. Por ejemplo, sustituyamos en un sistema intermedio las longitudes $l>l_0=\lceil6\log(1/\epsilon)\rceil$ por las de la hoja. Para el cambio en la cola, §3 da $O(e^{-2l_0})$ en la suma de normas de las diferencias. Para la lista corta basta distancia $\le\epsilon^{12}$ en cada longitud y §3 con exponente de crecimiento cero. Por (C) y Cauchy se tiene la precisión pedida para $\epsilon$ suficientemente pequeño, y se incluye la comparación de duración uno. Con (H) resultan $|\mathcal C'_Q(0)|\le2\epsilon^{10}$ y $\mathcal C''_Q(0)\le-3\epsilon^3$.

Sea $d$ el tamaño en [34, (1)] para $Q,P$. Si $d=0$, (C) ya da la igualdad holomorfa. En el otro caso, para $D$ grande fijo y $d\le c_D\epsilon^6$ suficientemente pequeño, en $|s|\le Dd/\epsilon^3$ se tiene
$$
 \mathcal C''_Q(s)\le-2\epsilon^3,\qquad
 |\mathcal C_Q(s)-\mathcal C_P(0)|
       \le C_\alpha d+2D\epsilon^7d+C D^2d^2/\epsilon^6
       \le (C_\alpha+1)d .
$$
Se usó la cota de tercera derivada y que el intervalo queda en $[-1/4,1/4]$. La monotonía anterior permite elegir de manera única y continua $a(s)\in[-\delta/8,\delta/8]$ con $\mathcal C_{Q+a(s)}(s)=\mathcal C_P(0)$, $|a(s)|\le C_1d$. La constante $C_1$ se fija independientemente de $D$. La función continua
$$
            s\longmapsto \mathcal C'_{Q+a(s)}(s)-\mathcal C'_P(0)
$$
difiere de $\mathcal C'_Q(s)-\mathcal C'_Q(0)$ en $\le C_2d$ por (C) y la cota del ajuste vertical. La prima es la derivada **parcial en inclinación**, con la modificación vertical mantenida fija. En los extremos del intervalo el segundo incremento tiene signos opuestos y módulo al menos $2Dd$. Se selecciona $2D>C_2$ antes de elegir $\epsilon$ y luego $c_D$. Esto da un cero $s_0$ por continuidad.

En [34, (2)] una inclinación $\zeta$ real añade $4\zeta(v-u)$ al segundo miembro y trasladar el núcleo por $b_c(v-u)$ añade $2b_c(v-u)$ al primero. De ahí
$$
    \mathcal C_{Q+a_c+b_c(v-u)}(\zeta)
               =\mathcal C_{Q+a_c}(\zeta-b_c/2).
$$
Con $a_c=a(s_0)$ y $b_c=-2s_0$ se igualan los dos escalares en cero, con
$$
             |a_c|\le C_\alpha d,\qquad
             |b_c|\le C_\alpha\epsilon^{-3}d.                   \tag{I}
$$
El ajuste vale para todas las duraciones, incluidas las auxiliares, antes de conocer los flancos. No usa simetría del sistema real ni existencia de una densidad de sus pesos.

## 9. Cómo se obtiene el producto auxiliar a partir de una sola inserción

En [41, §1] conservo por ahora las unidades originales y escribo $Y=H+C_r$, $Y_*=\max_I Y$, $L=\epsilon^{-2}$, $B=\delta/\epsilon$, $R=\max(1,|I|)$. Las entradas se fijan antes de muestrear los dos flancos independientes. Al fijar ambos flancos y las entradas, la ley del núcleo central sigue siendo la prescrita en cada ensayo. Uso las ventanas de salida y sus ampliaciones en compactos polilogarítmicos de las coordenadas propias de [30, §1] y [31, §1]. En [53, §3] se verifica directamente esta ubicación, además de la longitud.

Por el encierro de incrementos de las dos caras y reflexión en una malla entera ampliada, con fallo de cualquier potencia de $N^{-1}$ se tiene, para $r=|x-y|$,
$$
 H(x)+C_r(y)-(y-x)^2
    \le\min(Y(x),Y(y))+K\sqrt{1+r}+Kr/N-r^2
    \le\min(Y(x),Y(y))+B/20-r^2/2 .
$$
El máximo del error tras reservar $-r^2/2$ es polilogarítmico y $B\ge\delta N^\sigma$. Para $t\ge Y_*-B$ una celda libre tiene máximo de $Y$ a lo sumo $t-B$. Un par que la toca queda por debajo de $t-19B/20$ en la referencia determinista y un par entre series distintas queda por debajo de $Y_*+B/20-L^2/2$. Se tiene $Y_*\le m(H,C_r)\le Y_*+B/20$. En [39, §1] usemos $D=B/4\le R^2$ y $\pi=N^{-20(p+10)}$. Como $R\le N^3$, $D/R^\rho\ge c_\delta N^{7\sigma/10}$ y $\min(h,H_*)\ge100(p+10)/\sigma$, resultan $T(R,D)\le C e\pi$ y $U(R,D)+U(R,D/3)\le C\pi$, aun pagando $R^p$ en $T$.

Sea $F_J$ la función de distribución del máximo con una muestra de ley $J$. Sea $\widehat F_J$ el producto de las probabilidades en las series para $t\ge Y_*-B$, con valor uno para el producto vacío y cero por debajo del corte global. La partición cambia en los máximos de celda más $B$. Se usan las clases de nivel de partición constante, ignorando los puntos aislados en la integral. La prueba de parte positiva tiene la diferencia de funciones de distribución integrada con **signo opuesto**. Para cobrar la diferencia en un intervalo finito bastan pruebas de parte positiva en sus dos puntas.

* Debajo del corte global se paga (C) inferior en los extremos integrados de la ley completa. Para $t\ge Y_*+B$ ambas auxiliares son uno y se usa (C) superior. Para $Y_*+B/2<t<Y_*+B$ se paga además (C) superior en las series de cada clase, cambiando una copia independiente por vez con umbral elevado por los otros máximos.
* En $[Y_*-B,Y_*+B/2]$ alguna serie contiene el máximo de $Y$. Retirar las puntas en celdas libres tiene margen al menos $9B/20$ en la referencia. Se usa (U), admitiendo las dos pertenencias en las fronteras cerradas. Se conserva una serie que contiene un máximo global y se desprende cada vez una serie extrema distinta de ella. Antes de cada separación el máximo de la sublista admite $Y_*$ y los cruces tienen margen $\ge D$ dado que $L^2/B\to\infty$. Las envolventes de los dos grupos se separan por $L\ge\sqrt D$ en las dos coordenadas. Se usa (S) en la sublista y [39, (6)] con las opciones independientes ya separadas. La discrepancia en una sola ley tiene probabilidad $\le C\pi$ por el acoplamiento y la cota de norma en [39, §2]. Para $j$ series, el costo incluidas las supresiones es $\le jT(R,D)+Cj^2 e R^p\pi$ por punta. No se exige que el máximo particular de cada serie compita con el máximo global.

Hay a lo sumo $C N^3$ clases y $j\le N^3$. El costo es $\le C e N^{-6}$ en la integral signada de [41, (7)]. La cota auxiliar se obtuvo mediante ensayos sobre **leyes completas** y alternativas independientes de [39]. No se impuso independencia a las restricciones de la única muestra original.

Fijemos en una partición la marca de comienzo $i$ y usemos $P$ antes, $Q-P$ en la serie marcada y $Q$ después. El término integrado se denota $V_i$. En cada clase la diferencia de funciones de distribución de la marcada tiene primitiva acotada en oscilación por $2eR^p$. Los otros factores forman una función monótona con valores en $[0,1]$. Integrar por partes da la cota burda $C e R^p(1+R)$, válida para todas las caras y también para uniones de clases con un número acotado de cortes adicionales. Esta cota, sumada en las posiciones, y (B) para la ley completa pagan el fallo de la geometría anterior.

Para mejorar la cota, fijemos además la longitud $l$ de la marca. Los niveles que la imponen, las vecinas libres donde existen, el umbral de integración y el mínimo global forman un intervalo. En cada lado se consideran todas las celdas de ese lado, incluidas las libres adyacentes. El máximo en el lado completo tiene una única función de distribución en ese intervalo. En cada clase de partición, la ley de las restricciones a los cuadrados de las series se puede acoplar a la de copias independientes con fallo $\le Cj\pi$, retirando una serie extrema por vez frente a la envolvente del resto y proyectando a los cuadrados. Se puede realizar el acoplamiento en las restricciones y extenderlo a la copia completa por desintegración en los espacios borelianos de [29, §1](29_varias_sustituciones.md). Junto con $\|K_J-p_0\|\le D/3$ en la copia completa, los dos indicadores de máximo $\le t$ coinciden **simultáneamente en toda la clase**. Las opciones retiradas tienen holgura respecto de $t$ aun si el lado no contiene el máximo global. Esto incluye la clase vacía de series.

Como ambos indicadores son monótonos en una clase, su diferencia promediada tiene norma y variación acotadas por $C(1+j)\pi$ allí. Los saltos entre clases se acotan por los dos supremos laterales del error y se eligen versiones en los extremos, irrelevantes para la integral. Sumadas las clases, la función de distribución del lado completo cuesta variación a lo sumo uno, y los errores adicionales están acotados. El producto de los dos lados tiene así variación $O(1)$ en el intervalo de la longitud fijada. Para la marcada basta pagar $C e(lL)^p$ por integración por partes. Cuando las series tienen longitud polilogarítmica, esto da
$$
                         |V_i|\le K e\epsilon^{-2p} .            \tag{J}
$$
En las unidades de celda, que multiplican alturas y niveles por $\epsilon$, las cotas burda y fina son respectivamente $C d(1+|I|/L)^{p+1}$ y $Kd$, con $d=e\epsilon^{1-2p}$. La primera en estas unidades se obtiene directamente por las clases a escala de celda.

## 10. De la ventana elegida al ensayo de dos puentes

Tras dividir los argumentos por $L$ y multiplicar las alturas por $\epsilon$, el parámetro grande es $M=N\epsilon\ge\sqrt N$. Los factores de las caras son $\epsilon b_i$, comparables con $M$, y se mantiene la varianza dos porque el cambio de tiempo es el inverso del cuadrado del cambio en altura. El margen de [41, (2)] cubre $3M^2$ a altura dos. La extensión de los ensayos de brecha a las dos escalas es la de [38, §2]. En las unidades nuevas se vuelve a escribir $H,C,Y$, $W=H-C$, $X=t-Y-\delta$. La condición global es $\min X\ge-2\delta$. Toda contribución desde $i$ requiere
$$
              \max Y-\delta\le t<\max_{[i,i+1]}Y+\delta .
                                                                    \tag{K}
$$
En el margen terminal se usa la cota burda y la probabilidad de fallo del margen. $A=100(p+10)$ basta tras sumar todos los sitios. Las posiciones restantes tienen el margen interior de [35, §4.2]. El parámetro $\delta$ se fija pequeño antes de hacer crecer $N$.

**Series cortas.** Por [30, (1)–(2)] en el evento de comparación, $Y$ se representa salvo constantes como un movimiento de varianza cuatro de deriva $O(K/M)$ más dos términos monótonos en las respectivas orientaciones. Para todo bloque de $J$ celdas la suma de las variaciones de esos términos es $\le K'\sqrt J$ salvo fallo arbitrario, usando las diferencias de movimientos superiores e inferiores en las dos puntas. El factor $K'$ se puede tomar antes de elegir el grado polilogarítmico de $J$. Si los máximos de las $J$ celdas están en una banda de altura $2\delta$, en al menos $J/3$ pares disjuntos de celdas vecinas los dos máximos brownianos deben diferir en $\le3\delta$, pues a lo sumo $K'\sqrt J/\delta$ pares gastan variación mayor que $\delta$. En cada par, dado lo ocurrido en su primera celda, el máximo relativo en la segunda tiene densidad acotada por reflexión con deriva acotada. Los eventos de comparación de máximos brownianos usan sólo incrementos de cada par y son independientes entre pares. Se suman todos los subconjuntos posibles antes de mirar las correcciones monótonas. El costo $\le 2^J(C\delta)^{J/3}$ permite la unión sobre inicios al tomar $J$ grande. Así se verifica la hipótesis de (J) simultáneamente en los niveles relevantes. No se ha condicionado el movimiento en las correcciones ni en el éxito del encierro.

**Selección.** Para un radio determinista $q$ de la lista diádica de [35, §4], hasta $M^2/4$, se fijan en cada cara las líneas desde la segunda y la primera fuera de la ventana abierta $(i-q,i+q)$. Con la orientación de esa cara, estos datos fijan $X_2$ y el valor inicial $u$ del regulador $U=H-A_1$. Por [31, (1)] la constancia de $U$ equivale a imponer a $A_1$ el piso $X_2-u$, además de $A_2$. La condición de cuerda con margen $D_0\sqrt q$ es exterior. Sobre la constancia, el regulador dentro es conocido y su continuación al salir se reconstruye con la misma recursión. En particular se puede decidir desde fuera si pasa cualquier radio mayor. Lo mismo vale para la cara invertida. Al pedir el **mayor** radio apto y [35, (8)] se conservan, dados estos exteriores, dos puentes independientes con sus pisos. Por reflexión, quitar los pisos y conservar las constantes de los reguladores al reconstruir las caras cambia la ley con costo en probabilidad $\le C e^{-cD_0^2}$. Para la esperanza se multiplica por la cota burda válida incluso en las realizaciones rechazadas. No se incluye entre las condiciones la localización del máximo, la geometría de §9 ni la de series cortas.

**Precio de la selección.** Las oscilaciones en las ventanas y celdas pertinentes son $\le K_0\sqrt q$ y $\le K_0$ respectivamente salvo fallo arbitrario, por [30, (1)] y [31, §2.1]. Si un radio falla debe haber un punto con $\min(A_1-A_2,H-X_2)\le K\sqrt q$ en alguna cara. Para falta de constancia se usa el contacto de la recursión, y para falla de cuerda se acota su desplazamiento por la oscilación. Sin selección y con $V_i\ne0$, (K) da un punto próximo al máximo en la misma ventana que la falla de $q_0$. [31, (6)] con $r=\sqrt{q_0}/M$ cuesta $K q_0^2/M^4$. Se usa (J) en escala de celda y la cota burda para las excepciones.

Si se selecciona $q$ se pide además [35, (8)] con $D_1>4K_0+4$. Su fallo con contribución implica una oscilación excepcional por (K), que se paga antes de remuestrear. Salvo esas oscilaciones, [35, (8)] coloca $Y_-=Y(i-q)$ a distancia $\le K\sqrt q$ del máximo global. Excepto en el radio mayor de la lista, falla $2q$. En su ventana están tanto el punto de brecha pequeña como $i-q$, con el margen para el ensayo de máximo local. Usando [31, (6)] con $r=\sqrt q/M$ se obtiene
$$
  \Pr\{q\ \text{seleccionado y se cumple [35, (8)]}\}
                       \le K q^2/M^4 .                           \tag{L}
$$
Para el mayor radio la cota uno basta pues $q\asymp M^2$. En la aplicación a $[i-2q,i+2q]$ la longitud común normalizada es $4r^2$, y el margen de las marcas asegura que el ensayo local de horizonte uno desde $i-q$ cabe en la ventana total. La probabilidad (L) es en la ley original.

**Puentes sin pisos.** Dados los exteriores seleccionados, se restringe a $|t-Y_-|\le D_2\sqrt q$. Por (K), los datos exteriores y las colas de los puentes, la contribución eliminada cuesta una potencia arbitraria por la cota burda con dos cortes de nivel adicionales. Entre las primeras $J'$ celdas y entre las últimas $J'$ debe haber al menos una libre salvo otro fallo arbitrario para niveles que contribuyen. De lo contrario los máximos de una lista entran en una banda de altura $2\delta$. En las primeras $J'$ unidades la densidad del puente de $Y$ respecto del movimiento de deriva igual a la pendiente de la cuerda es $\le\sqrt{2q/(2q-J')}$ por el cociente de las transiciones gaussianas. La deriva tiene módulo $\le D_1/(2\sqrt q)$ y se usa la estimación por pares, también desde la derecha. La restricción eliminada es una unión de clases de nivel. Se enumeran la primera y la última libres en las listas, $[u,u+1]$ y $[v-1,v]$. Para cada uno de los $\le(J')^2$ pares deterministas se impone $|Y(u)-Y(v)|+|W(u)-W(v)|\le D_3\sqrt q$, pagando el fallo por las colas antes de pedir libertad. Se pueden escoger $J',D_2,D_3$ y luego $q_0$ mucho mayor que $J,J',D_1^2,D_3^2$, todos polilogarítmicos. Las oscilaciones iniciales valían uniformemente desde radio uno. Todas las restricciones suprimidas cuestan con factor $d$ porque usan clases de la partición y un número acotado de cortes adicionales.

Ahora se fija cada nivel $t$ y cada par $u,v$ antes de revelar los exteriores a $(u,v)$ de los dos puentes. Exigir que no haya libre anterior en la primera lista ni posterior en la última usa sólo estos exteriores. La primera y última celda de $[u,v]$ se exigen libres **en el ensayo interior**. Esto separa por definición del producto a las series exteriores, incluso si cruzaban las puntas de la ventana original de remuestreo. La restricción global de mínimo se divide entre interior y exterior para el $t$ fijo. Los factores exteriores son de módulo a lo sumo uno. Si $a=X(u)$ o $b'=X(v)$ es negativo, el ensayo vale cero. De otro modo $X$ y $W-W(u)$ dentro son dos puentes independientes de varianza cuatro, por la igualdad de covarianzas de los dos puentes gaussianos originales y la transformación suma y diferencia. Sus desplazamientos son $b'-a$ y $w=W(v)-W(u)$.

Queda exactamente (D) con duración $q'=v-u\asymp q$ y marca $i-u$, a distancia comparable a $q$ de ambas puntas. Se tiene $|a-b'|+|w|\le D_3\sqrt q$, admisible en (D) por la elección de $q_0$. El factor polinómico se absorbe en $K$. Es importante la uniformidad en el nivel común de $a,b'$ y que la elección de las dos libres siga dentro de la integral. Se obtiene una cota $Kd q^{-5/2}$ del módulo tras integrar los puentes interiores. La integración en una longitud $\le 2D_2\sqrt q$ y la suma de pares cuestan en total $Kd q^{-2}$. Se intercambian integrales de funciones acotadas en un intervalo de longitud finita.

Multiplicar por (L) da $Kd/M^4$ por radio y posición. El caso sin selección tiene ese mismo costo salvo factores polilogarítmicos. Sumados los radios y los $\le K M^2$ sitios queda $Kd M^{-2}$ en unidades de celda. Ésta es la aplicación de [35] que requiere [41]. Las hipótesis de alcance finito y amplitud de [35, §1] se usaban para producir el producto y controlar los lados. En esta aplicación ambas funciones quedaron justificadas en §9 con los núcleos completos.

## 11. Pérdidas de potencia y uso a altura finita

Pasando de la celda a la unidad de inserción se divide por $\epsilon$. Así el precio sin nuevo ajuste, siempre bajo la doble anulación, es
$$
   Kd M^{-2}/\epsilon
       =K e\epsilon^{-2p-2}N^{-2}.
$$
El error $Ce N^{-6}$ de §9 cabe en él. Para un ajuste nuevo de [41, §5], si el núcleo en unidades originales se modifica en $a+b(y-x)$, la modificación de la celda es $a_c+b_c(v-u)$ con $a_c=\epsilon a$, $b_c=\epsilon L b$. De (I) se obtiene
$$
       |a|\le C e\epsilon^{-2p},\qquad
       |b|\le C e\epsilon^{-2p-1}.
$$
En una ventana de diámetro $r\ge1$ cuesta en norma $\le C e\epsilon^{-2p-1}r$, que se puede exigir $\le1$ para $e$ pequeño a $N,\epsilon$ fijos. En [39, (8)] se usa $h'=\min(h,H_*)$ como en la versión auditada de [41]. Para niveles inferiores a ocho veces el costo se usa la cota sin descuento y el descuento es entonces acotado por debajo. La misma función se suma en las dos copias de (S). Se mantienen las hipótesis de una sola ley con cambio de constantes y las cuatro pruebas con tamaño $e'=C e\epsilon^{-2p-1}$, pues $r\le r^p$. Para las longitudes auxiliares también se modifica el núcleo. La suma de $|a_c|+l|b_c|$ cuesta $\le C d\epsilon^{-3}l$, dominada por $C d\epsilon^{-2p-1}e^{pl}$ puesto que $p\ge1$. Así se puede aplicar la prueba al par ajustado con las dos anulaciones y tamaño de celda $e'\epsilon^{1-2p}$. Queda [41, (10)] con precio $K e\epsilon^{-4p-3}N^{-2}$.

En [53, §2] las duraciones con $lL\le R_e$ usan el núcleo finito de [44, (3)](44_base_de_la_induccion.md). Para él la prueba (B) anterior a altura $u$ en diámetro $lL$ da exactamente $e_u\epsilon(lL)^p=d l^p$ con $d=e_u\epsilon^{1-2p}$ al multiplicar las alturas por $\epsilon$. Se usa la ley de la hoja en ambos sistemas para duraciones mayores. Para la lista finita del §8, primero se fija $\epsilon$ y se hace crecer $\ell$. La lista acaba dentro del rango verdadero. La convergencia compacta de la referencia con integrabilidad uniforme de la norma en cada compacto permite un acoplamiento con la hoja con error medio de norma tendiente a cero. El máximo seguido de la parte positiva es 1-Lipschitz en esa norma independientemente de ambos perfiles y del umbral. A esto se añade $d l^p$ para la ley real. La proximidad para calibrar se obtiene de este modo incluso si la lista depende de $\epsilon$. Un núcleo con pares prohibidos no daría automáticamente esa proximidad. El piso de [44, §2] elimina aquí esa posible obstrucción.

Para $N=r^{1/3}$ y $\epsilon=n^{-\eta}$ de [53, §§1 y 3] se tiene $N^{-1/2}\le\epsilon\le N^{-\eta}$ por $n^{10\eta}\le r\le n$. El intervalo en piezas de longitud $L$ y su ampliación están en compactos polilogarítmicos en las unidades de los flancos porque $b_i\asymp N$, el radio es $\le C T_0N^2$ y $T_0$ es polilogarítmico. En las bandas extremas el costo determinista respecto del ensayo en cero es de orden $NT_0^2$. Basta exigir error sobre la parábola menor que una fracción fija de $T_0^2$ en las unidades de cada flanco, pues $1/\epsilon\le\sqrt N$. Por §6.1 la hoja paga en el compacto de radio $O(T_0)$ un fallo $\le C(1+T_0)^2 e^{-cT_0^3}$ ajustando constantes. Para cada $N$ fijado se transfiere a la referencia por convergencia uniforme en ley con margen uno en la cota. Se logra [41, (2)] con el exponente indicado y perfiles deterministas uniformes. El tiempo de entrada o salida del flanco derecho se invierte sólo al construir su cara. La orientación de la marca se conserva. El cambio de centro crudo lleva los signos $A_u-a s_u/u$ y $B_u-b s_u/w_u$. Al volver a las unidades del producto se multiplica por $(u/t)^{1/3}\le N^{-1}$, de donde $N^{-3}=r^{-1}$ en la contribución interior de [53, (3)]. La comparación de topes de [53, (4)] es otra estimación, asumida en esta identificación del término interior.

**Límites del dictamen.** Se controló una diferencia de esperanzas para pruebas fijadas antes de los flancos, promediando ambos flancos. No se puede llevar el valor absoluto a través de ese promedio. Las partes positivas de nivel real dan también la media al hacer decrecer el umbral y compensar la constante, por integrabilidad. No se tomó una tasa de proximidad conjunta en $\epsilon\downarrow0$ y $\ell\to\infty$. La elección de la escala y del número de piezas precede al límite en filas. Con estos alcances no queda pendiente una corrección del cálculo de contactos para su uso en [53].
