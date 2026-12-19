# Lectura integral de 27–30 · Del máximo afín a las celdas altas

**Dictamen de la lectura independiente del 14 de diciembre de 2026, Santiago.** Verifico las implicaciones B01–B10 y C07–C13 de las cuatro versiones identificadas al pie, concediendo los resultados previos indicados en cada paso. No encuentro una brecha matemática. Conviene corregir dos referencias del grafo en §5. En §6 separo un refuerzo de (Pocos) para segunda lectura. Ninguna conclusión del dictamen depende de ese refuerzo.

El muestreo es ordinario en cortes deterministas, con $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$, $j=v(r)=\mathbb E f_i$ y $c=v'(r)\in(0,1)$. Se permiten sucesiones deterministas en cualquier compacto de $I$, con ampliaciones fijas antes de elegir los radios. La uniformidad de las cotas no exige realizaciones simultáneas para un continuo de precios. Se usan N017 L5–31, N018 L3–6, N019 L5–28 y 67, N173 L198–204. Cada composición se hace con $H$, valor $-\infty$ sin acceso. Reemplazarlo por $H^+$ en los máximos a precio libre introduciría opciones ficticias, incluso un supremo infinito para un precio positivo. No intervienen (CU), el orden cúbico de la presión, (IB) ni la identificación del paisaje.

## 1. N079 · B01–B07

**L15–22.** Para el déficit $D_t$ de N079, $F_t=D_t/B_t(z)$ tiene media acotada por $C$ de N068 L31–52, con el alcance de N063 L100–109. Al leer las losas en orden inverso, el destino para la búsqueda siguiente es medible en los relojes ya leídos. Basta elegir el menor origen realizador entre los del cono finito. Condicionalmente a lo leído, el máximo desde la recta en la losa nueva tiene la ley del de destino cero. Por iteración, los valores de los máximos son independientes. Se conservan los cobros al empalmar y los precios corregidos se suman. De aquí $D_t\le\sum_{\nu=1}^m D^{(\nu)}_{t/m}$.

Elijo $m$ entero con $d m^\theta\ge2$ en (Reloj). La inducción de $t/m$ a $t\ge m$ da $\mathbb E e^{2uF_t}\le2^m$. Por Cauchy–Schwarz y Markov,
$$
 \mathbb E e^{uF_t}\le e^{uA} + 2^{m/2}\sqrt{C/A}.
$$
Bastan $A\ge2^{m+2}C$ y luego $u>0$ con $e^{uA}\le3/2$ y la cota en $[1,m]$ por $D_t\le t v(z)$. Esto cubre los tiempos reales por intervalos sucesivos.

**L27–50.** Uso N068 L5–26, N071 L3 y N078 L39–45, 57–63. Para $0<a\le a_0$ suficientemente pequeño y $0<s\le T\le Ls$, fijo $w=w_a(r)$, $N=sa^2w$ y $Q=T/t_z(M/a)$. Para $|z-r|\le a$,
$$
 Q=\frac{T}{s} N M^{-2}\frac{w_{a/M}(z)}{w_a(r)},
 \qquad dNM^{-2-\beta}\le Q\le CLNM^{-2-\alpha}.
$$
La comparación de centros se hace a radio $a$. El factor decreciente en $M$ viene del cambio de radio a centro fijo. Para $Q\ge2$, (Multiescala) a precio $z$ permite prescribir la celda de llegada y el término de oscilación es la diferencia física entre supremo e ínfimo transversales dividida por $b^2$, con $b=M/a$. La duración $T/\lfloor Q\rfloor$ está entre $t_z(b)$ y $2t_z(b)$ y su unidad de altura es $\le C b$. Por el cálculo anterior,
$$
 \mathbb P(D_T>K b Q)\le 2^{\lfloor Q\rfloor}e^{-uKQ/C}\le e^{-d'Q}
$$
para $K$ fijo grande. En el éxito, $|W_T^i(z)-Tv(z)|\le C bQ$ y cada óptimo tiene oscilación transversal $\le C b^2Q$. Son a lo sumo $CLM^{-1-\alpha}saw$ y $CLM^{-\alpha}sw$. Se fija $M$ según $L,\varepsilon$ y se absorbe el intervalo restante $Q<2$ aumentando el prefactor. La consulta de un instante interior se paga con la misma cota.

**L54–72.** Con $C_D$ de N067 L3–7 elijo $L\ge8C_D$. Para $a_l=2^{-l}a$, $s_l=L^ls$, $w_l=w_{a_l}(r)$ y $N_l=s_la_l^2w_l$, se tiene $N_{l+1}\ge2N_l$ y $s_{l+1}w_{l+1}\ge8s_l w_l$. Por N068 L11, cada cuarto exterior del intervalo de radio $a_l$ tiene masa de $dv'$ al menos $d_2w_l$. Si $n\le d_2sw/4$ y $\varepsilon<d_2/8$, a edad $s_l$ la fila hacia $n$ del precio mayor menos la fila hacia cero del menor es a lo sumo
$$
 n-(d_2-2\varepsilon)s_lw_l<0.
$$
Para el horizonte largo se usa su propio precio $r\pm a_{l+1}$, con parámetros de control $a_l,s_l$ y duración $T=Ls_l$. Ese precio es el mayor en la rama negativa y el menor en la positiva. Después del cruce se intercambian colas, conservando la suma de ambas entradas y todos los cobros. Las alturas óptimas satisfacen $h_n^{\rm mayor}+h_0^{\rm menor}\le h_0^{\rm mayor}+h_n^{\rm menor}$, los signos de L58–59. Sólo se unen $O(1)$ excepciones por nivel. La suma es $\le C\sum_l e^{-d2^lN}\le C'e^{-dN}$ para $N\ge1$.

Para cada $n$ fijo, N031 L3–20 da en los mismos relojes
$$
 \|Y_{s_l}^{r\pm a_l}(n)-S_n\|_1
 \le n a_l+\|Y_{s_l}^{r}(n)-S_n\|_1\longrightarrow0.
$$
Una subsucesión determinista común da convergencia casi segura de las dos ramas. No se necesita una tasa conjunta en $s_l,n$. Con $a=\min(a_0,x/(4n))$, $x>0$, $s=C_3x/(aw)$, basta $C_3\ge1/d_2$ pues $x/a\ge4n$. Por $Y_s^z(n)=zn+W_s^0(z)-W_s^n(z)$, la distancia total a $rn$ de cada comparador es $\le na+2\varepsilon C_3x\le3x/4$ tras una nueva aplicación a las puntas con $\varepsilon\le1/(4C_3)$. El exponente es $C_3\min(a_0x,x^2/(4n))$. En $x=0$ o $N<1$ basta una constante.

**L74–91.** Para $Y=S_n-rn$, la cola de $|Y|/\sqrt n$ desde uno es $\le Ce^{-dy}$. Con $|u|\sqrt n\le d/2$ y $\mathbb E Y=0$, Taylor da $\mathbb E e^{uY}\le 1+Cnu^2$. Fuera de ese rango y con $|u|\le d/4$, la integral de la cola contra $|u|e^{|u|y}$ hasta $n$ cuesta $C|u|\sqrt n\,e^{Cnu^2}$ completando el cuadrado y desde $n$ cuesta una constante. Se puede absorber el prefactor porque $nu^2$ está separado de cero.

Integrando la cola en cada bloque de longitud $k$ se obtiene $C(\sqrt{kp}+p)$ en norma $p$, con $C$ independiente de $p\ge1$. Para $p\ge\log(n+2)$ la unión sobre los prefijos cuesta a lo sumo un factor $\mathrm e$. Para $p$ menor se amplía a la potencia de dos siguiente. En cada nivel $l$ la unión en norma $p+l$ cuesta $\le2$, la suma de las raíces queda acotada por $C\sqrt{np}$ y las partes lineales por $C\log^2(2+n)\le C'\sqrt n$. Los sufijos admiten la misma partición por bloques trasladados. Ni reversibilidad ni independencia espacial son necesarias. Con $p$ una fracción pequeña de $\min(x^2/n,x)$ se recupera la cola del máximo cuando $p\ge1$.

**L93–117.** N029 L20–35 da la cola superior de $W_t-jt$ a parámetro positivo pequeño proporcional a $\min(x/t,1)$. Para la inferior basta $x\le jt$. Con $\epsilon\sup j^2\le1$ y $\epsilon x^2/t\ge2$ se tiene $\epsilon x^2/(2t)\le m'\le t$. Usando $B_s\le C\sqrt s$ para $s\ge1$, el logaritmo del mayorante es $\le(\epsilon\log2-d_1\sqrt{\epsilon/2})x^2/t$, negativo al elegir $\epsilon$ suficientemente pequeño. Otra verificación bilateral usa (Recta) de N017 L53–83 junto con $|\mathbb E W_t-jt|\le C B_t$ y Chernoff a partir de $2C B_t$.

En el cono de origen de alcance $\le m=\lceil4(t+x)\rceil\le5(t+x)$, la diferencia absoluta entre la corriente y el máximo afín queda dominada por el máximo de sufijos hacia cero. La excepción tiene costo $\le Ce^{-d(t+x)}$ y $x^2/m\ge \min(x^2/t,x)/10$. Bajo el acoplamiento ordenado ordinario, al no haber diferencia de actividades $f(\eta_0(u-))$ en las marcas coinciden las dos corrientes. En el vacío espacial coinciden las dos sumas. Las separaciones de medias son al menos $n\delta\inf v'$ y $n\delta$, respectivamente, con ínfimo positivo sobre el casco compacto. Se usa cada marginal al tercio del hueco. No hay un sesgo de Palm ni una hipótesis de renovación.

## 2. N082 · B08–B10

**L7–23.** Para ambos originales se usan los mismos comparadores $z_\pm$. Tomo $0<\delta<1/2$ fijo en N076 L15–40. La ventana de destinos comprende la fila previa del primer gradiente y se traslada a una de radio $DR_T$ con $D$ fijo. Los orígenes extremos son no decrecientes en el destino por el intercambio de N017 L22. Si un origen interior fuera menor que el mínimo de la primera salida, ese intercambio daría otro óptimo en la primera salida con origen menor todavía. El mismo argumento con máximos se aplica al otro extremo.

Escribo $B=B_T$ y $A=w_{a/B}(r)/w_{1/B}(r)$. La separación es de orden $A B^2$. Una fracción pequeña de ella domina en unidades propias tanto $d a^\alpha$ radios originales como $d a^\alpha$ radios auxiliares, por $A\gtrsim a^\alpha$ y $B_T(z_\pm)^2\le C a^{-\alpha}A B^2$. Así N068 L47–52 en los extremos, aumentando el orden del momento, da costo $C_q a^{-q}$. El óptimo alto hacia $i$ empieza a la izquierda del original hacia $i-1$. Intercambiándolos, $h_i^{z_+}+h_{i-1}\le h_{i-1}^{z_+}+h_i$, de donde $\eta_i\le\eta_i^{z_+}$. Invertir papeles con $z_-$ da el otro lado.

En el primer éxito, la suma de los módulos se domina por la diferencia de dos sumas auxiliares. Por N055 L3–9 su norma $2p$ sin la indicadora es $\le C_p(1+a)B$, incluido el cambio de media $2a|J|/B$. Para $a_j=2^j a_0$, hasta el último $a_J\le B^\delta$, cada término $j>0$ cuesta en norma $p$ a lo sumo
$$
 C_{p,q}(1+a_j)B\,a_{j-1}^{-q/(2p)}.
$$
El fallo total cuesta $C_{p,q}B^2a_J^{-q/(2p)}$ por N031 L88–92. Basta $q>2p/\delta$ porque $a_J>B^\delta/2$. En tiempos acotados basta el momento crudo. Se admite cualquier acoplamiento de las dos entradas conjuntamente independiente del futuro. La cota por sitio $C/B$ usa además invariancia conjunta por traslación, al dividir por una longitud comparable a $B^2$.

**L27–58.** Sea $g$ cualquier test exterior medible acotado en módulo por uno. Elegir la mayor potencia de dos con $R_T\le l/32$ da $R_T\asymp l$ a $l$ grande por (Reloj). Inicialmente $(Y_T,\eta)$ es una pareja invariante por traslaciones y la sustitución en la covarianza cuesta $O(Lm/B_T)$. La copia $Y_0$ es independiente del ambiente verdadero.

Para cada diferencia de edades, separo los relojes verdaderos en el pasado hasta $-s$ y las partes $I_s,O_s$ de $(-s,0]$ dentro y fuera del tubo determinista. Tomo dos copias frescas independientes $I'_s,O'_s$. La pareja interna usa $I_s,O'_s$, con los mismos relojes en la parte común de los dos horizontes, y entradas auxiliares independientes. La configuración exterior usa el pasado verdadero e $I'_s,O_s$. Ambas familias son independientes y conservan sus respectivas leyes conjuntas. Por eso la esperanza de cada producto con el exterior centrado es cero después de reemplazar. El promedio en traslaciones se toma antes de estimar el error, aprovechando la invariancia de las consultas originales.

En todas las traslaciones $0\le x\le\lfloor R_s\rfloor$, el radio interno incluyendo el margen de trayectoria es a lo sumo $l/4+l/32+1+l/10<l/2$ y la distancia exterior al eje por lo menos $l-l/32-1-l/10>l/2$. Se tomó margen para la fila previa. Basta controlar los dos extremos del intervalo interior y los dos destinos exteriores más cercanos, en ambos ambientes y a cada horizonte pertinente. Elegir en empates el predecesor menor usando el perfil de cada evolución da trayectorias que al encontrarse comparten el pasado. La ausencia de saltos simultáneos y los pasos unitarios garantizan el orden casi seguro de los caminos para los destinos enteros numerables. En el evento de localización de los extremos, ese orden protege ambas semirrectas a la vez. Cada óptimo elegido conserva su premio en el otro cálculo, incluidas las permanencias. Las dos direcciones de comparación dan igualdad. Una sola dirección dejaría abierta una mejora en el ambiente modificado.

El fallo común a las traslaciones cuesta $\le C_q(R_s/l)^{2q}$ por (Tránsito-propio). Si el radio solicitado es inferior a la unidad del lema, basta aumentar la constante. En cada ambiente y para cada $i\in I$, la suma en $x$ de las discrepancias de $Y_s,Y_{s/2}$ tiene norma dos $\le C B_s$ por el futuro común desde $-s/2$. En ese corte, las entradas tienen ambas ley $\mu_r$ y son conjuntamente independientes de ese futuro. Como $R_s/R_{s/2}$ es acotado basta un número acotado de intervalos. A $s=1$ se usa directamente (Gradiente) y la edad cero. Por Cauchy–Schwarz sobre el fallo y división por $\lfloor R_s\rfloor+1$ queda
$$
 C_q Lm B_s^{-1}(R_s/l)^q .
$$
Con $q=2$ es $\le C Lm\,l^{-1/2}(s/T)^{3\theta}$ por N068 L36–45. Se suma y se usa dualidad, incluido como test el signo de la diferencia condicional. Para $l$ acotado se resta $F(0)$ y se suman las primeras normas. No hace falta aproximar el test exterior por funciones de soporte finito.

**L62–81.** Tomo $0<\gamma<\min(\delta,1/8,2\epsilon/3)$, $B=d^{1/2-\gamma}$, $T=t_r(B)$ y $a=B^\gamma$. Las entradas auxiliares son independientes del pasado real y de los relojes posteriores. Las actividades auxiliares tienen medias condicionales $v(z_\pm)$ dadas $\mathcal F_{-T}$. Por monotonía y Jensen, el error de la comparación en segunda norma es $\le C\mathbb P(\mathrm{fallo})^{1/4}$ por la cuarta norma de las tres actividades. Se puede hacer de cualquier orden fijo en $1/d$ y $|v(z_\pm)-j|\le a/B$. Se acota así la norma de la media condicional, sin una cota uniforme en cada pasado.

Las regiones de radio $d/4$ centradas en las dos características son disjuntas. Con reposiciones privadas del complemento, los nuevos cálculos son independientes **dado** el pasado común y preservan sus medias condicionales. El fallo al comparar con los originales cuesta toda potencia inversa de $d$ porque $d/R_T=d^{2\gamma}$, usando los dos destinos de cada gradiente, con margen para la fila previa. Las cuartas normas permiten retirar el fallo en la esperanza del producto. Por Cauchy–Schwarz sobre las dos medias centradas queda $C(a/B)^2=C d^{-1+3\gamma-2\gamma^2}$. Al sumar se obtiene $\mathbb E X(A)^2\le C_\gamma |A|^{1+3\gamma}$, suficiente para B10. El argumento no demuestra sumabilidad absoluta de las covarianzas.

## 3. N086 · C07–C09

**L12–30.** Para $A=(a,a+\ell]\cap\mathbb Z$ con $a$ entero, $q=\lfloor ct\rfloor$ y $\rho=ct-q$, sea $M_A(t)=\sum_{i\in A}\int_0^t f_i(u-)(dN_i(u)-du)$. Tiene segunda norma al cuadrado $\ell t\,\mathbb E f_0^2$ por ortogonalidad de los relojes compensados. Con el $Z_i$ de N086 L20, la identidad completa es
$$
 R_A(t)=\sum_{i\in A} Z_i(t)-M_A(t)-\rho Y(A-q)(0)
        -c\int_0^t[Z_a(u)-Z_{a+\ell}(u)]\,du .
$$
En efecto, $h_{i-q}(0)-h_i(0)-rq$ suma gradientes centrados desde $i-q+1$ hasta $i$. La integral en $c\,du$ de los valores iniciales trasladados incluye además la fracción $\rho$ del último bloque. Los signos de los extremos vienen de $Y(A)=h_a-h_{a+\ell}-r\ell$. Por N062 L3–17, N068 L31–52 y N055 L3–9 los costos respectivos en segunda norma son $O(\ell^{1+\Theta}),O(\ell),O(\sqrt\ell),O(\ell^{1+\Theta})$. Se incluye $q=0$. Es un supremo de normas a fechas deterministas.

**L34–63.** Escribo $b_{ik}=\mathbf1_{\{k\in A_i\}}/(\ell\sqrt n)$. Con el ancla fijada al comienzo, sólo alteran el test las marcas de $\bigcup A_i$. La invariancia por constantes implica $\sum_i\partial_i\phi=0$. En el generador,
$$
 \mathcal L\phi=\frac1{\ell\sqrt n}\sum_i \partial_i\phi\,X(A_i)+E,
 \quad
 \|E\|_2\le \tfrac12\|f_0\|_4^2
      \sum_{i,j'}\|\partial_{ij'}\phi\|_\infty \sum_k b_{ik}b_{j'k}
 \le C C_2/(\ell n).
$$
Incluso para ventanas idénticas, la intersección tiene a lo sumo $\ell$ filas. El primer término cuesta $C_\epsilon C_1\ell^{-1/2+\epsilon}/\sqrt n$ por B10. En el producto con $R_A$, continuo de variación finita, no hay covariación de saltos. El segundo momento de la integral martingala es a lo sumo $4 C_0^2 |\bigcup A_i|\int_0^\ell\mathbb E R_A(u)^2\,du<\infty$. La cardinalidad sólo justifica el centrado. La esperanza del producto de la derivada de $R_A$ y el test es estacionaria porque el ancla común desaparece. Al dividir por $\ell$ se paga $\ell^\Theta C_0$ en el borde y $\ell^{1+\Theta}\|\mathcal L\phi\|_2$ en la integral, con los factores de N086 L44–46.

**L65–97.** Para $\Phi(h)=\phi(Q(h))$ en la lista de alturas distintas, N059 L3–18 y 100–106 permite integrar los contactos por Fubini en el fondo ordinario, con diagonal cero. Se tienen
$$
 \|\partial_a\Phi\|_\infty\le C_1/(\ell\sqrt n),\qquad
 \sum_k\|\partial_k\Phi\|_\infty\le C_1/\sqrt n,\qquad
 \sum_{k,l}\|\partial_{kl}\Phi\|_\infty\le C_2/n
$$
pues $\sum_k b_{ik}=1/\sqrt n$. En (Flujo), N059 L44–57, el reemplazo del término terminal por $f_a\Phi$ cuesta en media $\le\mathbb E[f_a^2]C_1/(2\ell\sqrt n)$. El resto de segundo orden cuesta $C C_2/n$. Al sumar sobre $a\in A_i$ con multiplicador $-\sqrt n/\ell$, la derivación en cada $b\in A_{j'}$ deja $1/\ell^2$ y cambia el signo de $\operatorname{sgn}(a-b)$ a $\operatorname{sgn}(b-a)$. La matriz es antisimétrica incluso con solapamientos.

Los dos costos agregados son $O(C_1/\ell+C_2/\sqrt n)$. La sustitución multiplicada por $\sqrt n/\ell$ cuesta, salvo constantes locales,
$$
 \sqrt n\,\ell^{\Theta-1}C_0+
 \ell^{\Theta-1/2+\epsilon}C_1+
 n^{-1/2}\ell^{\Theta-1}C_2.
$$
Para $\ell=\lfloor\delta n\rfloor\ge1$, $\delta>0$ fijo y costos acotados, todo es $O_{\delta,\epsilon}(n^{\Theta-1/2+\epsilon})$, que tiende a cero para $0<\epsilon<1/2-\Theta$. En una lista fija de centros, después de quitar $h_0/\sqrt n$, $Q_i$ es una suma de Riemann del perfil y
$$
 T_i=\frac n\ell\left[B_n^r((a_i+\ell)/n)-B_n^r(a_i/n)\right].
$$
La convergencia es conjunta por continuidad local, con integrabilidad uniforme por N055 L3–9 y 63–68, usando también los sufijos por traslación. Este paso no separa al perfil de $\mathcal A$.

## 4. N087 · C10–C13

**L15–30.** En N036 L19–33 y 53–64, $Z_k=h_k^l$, $X_k=(L_k-Z_k)^+$ y $W_k=X_k+d_k=\max(0,L_k-Z_k,R_k-Z_k)$. En el caso relevante $X_a>0$ y $d_e>d_a$ se tiene $X_a=L_a-Z_a$ y $W_e=R_e-Z_e$. Tomo un origen $o$ de $Z_b$. Si $o\le i$, al cruzar las opciones desde $o$ a $b$ y desde $i$ a $a$ quedan $Z_a+L_b\ge Z_b+L_a$, luego $X_b\ge X_a$. Si $o\ge l=i+1$, con la opción de $l$ a $e$ se obtiene $Z_e+R_b\ge Z_b+R_e$, luego $W_b\ge W_e$. Esto vale con orígenes iguales y usa sólo conexiones accesibles.

Con $t=d_e-d_b$ y $r_0=d_e-d_a>0$, se tiene $X_b\ge X_a$ o $X_b\ge X_e+t$. En $0\le z<r_0$ con $z<t$ se paga $\min(X_a,X_e+z)$ con $\min(X_b,X_e+z)$ en $be$. Para $z\ge t$ se paga con $\min(X_a,X_b+z-t)$ en $ab$, pues $0\le z-t<d_b-d_a$. Si $t<0$ sólo interviene la segunda parte, si $t\ge r_0$ sólo la primera. La traslación preserva enteros y longitud. Así el triángulo vale para las sumas y las integrales. Con la integración en el fondo fijo y la numerabilidad de las ternas vale simultáneamente para $\mathcal D$ casi seguramente.

**L34–69.** Cada posición distinta se conserva una vez. Las derivadas de los pesos son polinomios en probabilidades con coeficientes dependientes de los parámetros fijos. El test $p_xV_xw_x(s)$ es invariante y de costos acotados al crecer $n$ con $m,N,\alpha,\beta,\delta$ fijos. La derivada $\partial_t w_x(s)=\alpha w_x(s)(\mathbf1_{s=t}-w_x(t))$ se anula contra $\mathcal A_{st}$ al sumar. Poniendo $\bar w(t)=\sum_y p_yw_y(t)$ se obtiene
$$
 \partial_t(p_xV_x)=\beta p_x\left[V_xw_x(t)+
               \sum_y p_y g(x-y)w_y(t)-2V_x\bar w(t)\right].
$$
El primer producto de pesos del mismo centro también se anula. Con una tercera muestra $z$, la parte antisimétrica en $x,y$ de $g(x-y)-2g(x-z)$ es $G=g(x-y)-g(x-z)+g(y-z)$. Promediar las tres rotaciones deja el factor $\beta/3$. La suma de los errores de C09 es $o(1)$ a esa malla fija.

**L71–96.** Tras expandir cada término lineal en los contactos, su coeficiente aleatorio es un producto invariante de pesos. N059 L73–80 aplicado al producto $\psi$ da para cada pareja fuera de la diagonal
$$
 |\mathbb E[(\mathcal U_{ab}-j)\psi]|
 \le C\sum_k\|\partial_{h_k}\psi\|_\infty
 \le Cn^{-1/2}\sum_s\|\partial_{Q_s}\psi\|_\infty .
$$
El factor $\ell^{-2}$ paga todas las parejas de cada par de ventanas. La sustitución sólo vale dentro de la esperanza completa. La diagonal sigue anulada por el signo. Para $a<b<e$, el ciclo de la nueva matriz $H$ vale $\mathcal D_{ab}+\mathcal D_{be}-\mathcal D_{ae}+j/2\ge j/2$ en el ambiente de los pesos.

En la terna $x<y<z$, $G\le0$ por subaditividad de $\min(u/2,1)$ para $u\ge0$. Es cero si $z-x\le2$, y $-1$ con ambos huecos $\ge2$. Para centros separados por al menos dos, los soportes físicos están estrictamente ordenados porque $\lfloor ns\rfloor+\ell\le\lfloor n(s+\delta)\rfloor\le\lfloor nz\rfloor$ para $s$ de la primera ventana y $z$ el centro posterior. La fila del segundo soporte comienza después de $\lfloor nz\rfloor$.

Al quitar factores positivos por fila y columna, $w$ es una matriz de intervalos con extremos no decrecientes. Lo mismo vale para la matriz de pertenencia a las ventanas físicas. En cada una, dos entradas cruzadas positivas implican las dos directas, y por expansión de los menores del producto se obtiene el signo no negativo de todos los menores ordenados de tamaño dos de $P$. Si $z-x>2$, los soportes extremos disjuntos obligan a que en cualquier submatriz de tres columnas alguna fila extrema tenga a lo sumo una entrada positiva. Si en la primera fila es única y está en columna $j>1$, el menor con columnas $k,j$ para $k<j$ y cualquier fila inferior obliga a que la columna $k$ sea nula. El argumento de la última fila es simétrico. Sólo quedan filas nulas o la expansión por una esquina diagonal con cofactor no negativo.

Las tres muestras de filas son independientes dado el ambiente. Las coincidencias anulan $J_H$ y las seis ordenaciones restantes producen exactamente el determinante por alternancia. El signo se necesita sólo en el caso anterior. Si ambos huecos son al menos dos, las tres filas están en orden estricto y la cota sube a $j/2$. Como el producto de ambos ciclos es simétrico, el costo de separación es $-\beta j P_3/6$, sin otro factor combinatorio.

**L98–122.** Extraigo si hace falta una subsucesión de precios, manteniendo la misma ley límite del perfil. Primero paso $n\to\infty$ en el primer miembro y en $P_3$, cuyo indicador a malla fija es determinista por terna. Luego $m\to\infty$. Las sumas de Riemann de $e^{\alpha Q_\delta}$ y $Q_\delta'e^{\alpha Q_\delta}$ convergen uniformemente en los centros por continuidad en el compacto. Los denominadores son positivos para cada perfil y el promedio completo se domina por $2\|X\|_{\infty,[0,N+1+\delta]}/\delta$, integrable por truncación y (Difusivo). Las fronteras a distancia dos son nulas para la densidad producto. El borde incompleto cuando $mN$ no es entero se absorbe en el límite de Riemann.

Se tiene $V'(x)=\frac12\int_{|y-x|<2}p(y)\,dy$, por el cociente incremental dominado y ausencia de átomos. El borde $p(N)V(N)-p(0)V(0)$ es no negativo, y se puede descartar por perfil. Así
$$
 -\frac{c_*}{2\beta}P_2\le c_*\mathbb E\int pVF'
 \le-\frac{\beta j_*}{6}P_3,\qquad
 1-3P_2\le P_3\le\frac{3c_*}{\beta^2 j_*}P_2 .
$$
A $\beta=1$ resulta $P_2\ge1/6$. Hago $\delta\downarrow0$ y luego $\alpha\to\infty$ sólo en las probabilidades. La primera aproximación es uniforme por continuidad del perfil. En la segunda el error en el máximo se acota por $\omega_X(\rho)+|\log\rho|/\alpha$ para $0<\rho<1$, incluyendo maximizadores en un extremo. Las probabilidades están acotadas por uno. La densidad final es $\le1/Z_N$, de modo que la cercanía condicional es $\le1/12$ si $Z_N>48$. Se recupera $1/6\le1/12+(11/12)\mathbb P(Z_N\le48)$ y por tanto $1/11$, suficiente para (Pocos). Para cada celda con testigo $s\in[1,N]$, el intervalo $[s-1,s]$ aporta al menos $e^{-h}$. A lo sumo tres intervalos cubren un centro y las celdas de borde son acotadas, también para $N<1$. El evento puede variar con $N$, y en él la cuenta vale para todos los niveles $h\ge0$.

## 5. Contraste posterior y alcance de las dependencias

El examen autónomo coincide con N085 L11–53, N084 L26–44 y N089 L13–89, incluidas la verificación bilateral alternativa de N085 y la mejora a $1/11$ de N089. Reproduje el ensayo de O51. Con $m=3$, $\delta=1/6$, $n$ múltiplo de seis y $N\ge1$, las filas $0,1/3,2/3$ y una columna de cada ventana de $1/3,2/3,1$ dan después de quitar factores positivos
$$
 \det\begin{pmatrix}1&1&0\\1&1&1\\0&1&1\end{pmatrix}=-1 .
$$
La extensión del signo a todas las ternas falla. Justo allí $G=0$. En O49 comprobé la necesidad de conservar un futuro común en la pareja interna para utilizar B08 en el fallo. Los dictámenes anteriores se consultaron sólo después de rehacer las pruebas.

Para la versión de [DEPENDENCIAS.md](../DEPENDENCIAS.md) de las 23:20:51, L235–244 y 260–267, propongo dos precisiones de edición.

- B03, L237. La frase «el precio relevante es el del horizonte anterior» puede invertir la aplicación. La recta larga usa $r\pm a_{l+1}$, con control a escala $a_l,s_l$ en el corte de edad $s_l$. Si se asignara a las dos el precio anterior, desaparecería la separación de velocidades. N079 L54–59 sí distingue los precios.
- C11 y C12, L264–265. El álgebra de C11 corresponde a N087 L34–69. C12 debe incluir L71–96, en particular L73 donde se invoca (Unidad). La arista C04 ya está en C12.

B07 se obtiene directamente de B04, B06, el acoplamiento y las medias de N019 y la positividad de N173. El paso por P01 es prescindible. B08 aprovecha el intercambio de N059 L36–40, reproducido en §2, sin la conclusión ponderada de (Retirada). B10 usa el encierro de B08 y la localización, sin B09. Para C07–C13 no hace falta el capítulo 27. En este bloque no se ha usado la compacidad del campo de 26. El argumento se cierra sin una cita externa adicional.

## 6. Candidata para segunda lectura · Conservar las tres muestras al recortar

Puede mejorarse la probabilidad usando también la cota sobre $P_3$ del §4 antes de debilitarla a una cota sobre $P_2$. Tras los límites con $\beta=1$, sean $q_2(X)$ y $q_3(X)$ las probabilidades **condicionales** de cercanía de dos muestras y separación mutua de tres, respectivamente, a umbral dos para la densidad $e^{U-M}/Z_N$. La desigualdad que se conserva es
$$
 \mathbb E[q_3(X)-3q_2(X)]\le0
$$
por $3c_*/j_*\le3$. Sólo se aplica en media.

Para $\Lambda\ge8$ escribo $a=4/\Lambda$. En $Z_N>\Lambda$ cualquier intervalo de longitud cuatro tiene masa $\le a$. Por tanto $q_2\le a$. Tras la primera muestra, la segunda cae a distancia al menos dos con probabilidad $\ge1-a$. Dadas las dos primeras en ese caso, la tercera evita ambos entornos con probabilidad $\ge1-2a$. Estas dos estimaciones usan la independencia de las muestras dado $X$. En consecuencia $q_3-3q_2\ge b=1-6a+2a^2$ en ese evento y en el resto basta $q_3-3q_2\ge-3$. Cuando $b>0$,
$$
 \mathbb P(Z_N\le\Lambda)\ge\frac{b}{3+b}.
$$
En la cuenta final, para casi todo $x$ el intervalo $[x,x+1]$ toca a lo sumo **dos** celdas enteras cerradas. La excepción de los centros enteros tiene longitud cero. Hay a lo sumo cuatro celdas con testigo sólo en los bordes $[0,1)$ o $(N,N+1]$. Resultan los dos pares siguientes, uniformes en $N>0$, para los mismos límites ordinarios.

| Umbral $\Lambda$ | $b$ | Probabilidad mínima de $Z_N\le\Lambda$ | Celdas en ese evento para todo $h\ge0$ |
|---|---|---|---|
| $48$ | $37/72$ | $37/253$ | $\le 4+96e^h$ |
| $32$ | $9/32$ | $3/35$ | $\le 4+64e^h$ |

## 7. Versiones

Las fechas de modificación son del 14 de diciembre de 2026, hora de Santiago, UTC−03. Cotejé las huellas completas de los insumos, los capítulos auditados y los dictámenes de contraste con [VERSIONES.tsv](../VERSIONES.tsv).

| Clave | Archivo | Hora local | SHA-256 |
|---|---|---|---|
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N018 | [02_apoyo.md](../prueba/02_apoyo.md) | 18:35:39 | `17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914` |
| N019 | [03_equilibrio.md](../prueba/03_equilibrio.md) | 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N029 | [04_listas.md](../prueba/04_listas.md) | 18:50:29 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| N173 | [06_velocidad.md](../prueba/06_velocidad.md) | 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N031 | [07_encaje.md](../prueba/07_encaje.md) | 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N036 | [09_intercambio.md](../prueba/09_intercambio.md) | 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N055 | [16_difusivo.md](../prueba/16_difusivo.md) | 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N059 | [17_contactos.md](../prueba/17_contactos.md) | 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N062 | [18_franja.md](../prueba/18_franja.md) | 20:38:10 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| N063 | [19_replicas.md](../prueba/19_replicas.md) | 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N067 | [21_duplicacion.md](../prueba/21_duplicacion.md) | 20:45:24 | `c5bc3bcceeb6fc6052903e6e9397ee63d6c898f3e56ab23cc87fc09bdce648b8` |
| N068 | [22_escalas.md](../prueba/22_escalas.md) | 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [23_puentes.md](../prueba/23_puentes.md) | 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [24_tramos.md](../prueba/24_tramos.md) | 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [25_excesos.md](../prueba/25_excesos.md) | 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N079 | [27_bernstein.md](../prueba/27_bernstein.md) | 20:57:47 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| N082 | [28_mezcla.md](../prueba/28_mezcla.md) | 21:00:53 | `820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7` |
| N086 | [29_ventanas.md](../prueba/29_ventanas.md) | 21:08:21 | `d862fd27913b5f9c2ee6c4e200e4b464d3a3348791b3f7c16da050c59769bbed` |
| N087 | [30_maximos.md](../prueba/30_maximos.md) | 21:10:13 | `c5f724c9cb8bdaf29b4ea39b9f6e50ddb2dcaff6e47d8a98e837680a4815dae0` |
| N084 | [actividad.md](../lecturas/actividad.md) | 21:04:37 | `6f831c352e335969d1d632c9deadde768f212863206adf7b99e9bc0b9b237f3f` |
| N085 | [bernstein.md](../lecturas/bernstein.md) | 21:05:29 | `e3cccafb47304d594879264f0d872ac657df99ebe3b6414c75e1936c86dad6df` |
| N089 | [ciclo.md](../lecturas/ciclo.md) | 21:13:19 | `a10ddeb01722f8dca06207872ca56f145159c04ce66926e5fdf2c207a208f7d7` |
| Grafo | [DEPENDENCIAS.md](../DEPENDENCIAS.md) | 23:20:51 | `2914fcb51d77df41891fcb60066ade736d9e072994220ad2c93c2be8dbb63b71` |
| O49 y O51 | [OBJECIONES.md](../OBJECIONES.md) | 23:16:26 | `13531c8c8bad265afe67e1089afde6490821cc209294e1a4d407423522c11a02` |
