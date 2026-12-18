# Revisión adversarial independiente de las secciones 36 a 40

15 de diciembre de 2026. Deposición balística bilateral. Versión en inglés conservada en [articulo_20261215_1216](../../historial/articulo_20261215_1216/BD_KPZ.tex). Verifiqué el manifiesto SHA256 completo. El identificador del PDF es `a9cb783d6507b3b254b93ae18c4de0ae164f2b4258e8c57e611c4860f261c7f1`.

## Dictamen y alcance

No encontré un enunciado falso ni una laguna que invalide el paso de las dos estimaciones de §35 a los resultados de §§36–40. Tampoco encontré una invocación circular de la curvatura, del movimiento browniano límite ni de la identificación del paisaje en ese paso. La parte más sensible es el control de una expectativa con premios arbitrarios de §37. Su tasa, mucho mejor que la obtenida allí para acoplar procesos, permite recuperar la magnitud de la curvatura en §38.

Leí el texto matemático del artículo y sus apéndices, sin dictámenes previos. Reconstruí los argumentos de §§36–40, rastreé sus entradas anteriores y revisé sus usos en §41, §§48–51 y la introducción. Este dictamen evalúa esa cadena. En particular tomo como entradas las estimaciones de contacto, el acoplamiento entre exteriores y los lemas sobre puertas de las secciones anteriores. Explico dónde hace falta cada hipótesis y qué verifiqué de su uso. La validez completa de esas construcciones y la del teorema de transición de §46 requieren además una revisión específica.

En lo que sigue todas las constantes pueden depender de un compacto de precios interiores, ligeramente agrandado para las perturbaciones. El control es uniforme para elecciones deterministas en ese compacto. El modelo usa \(\eta_i=h_{i-1}-h_i\), de media \(r\), \(c=v'(r)\) y \(g'(c)=-r\). En el equilibrio \(\nu^r\) a tiempo determinista,

\[
 Z_i=h_i-h_0+ri,\qquad Z_m=-S_m^r=-\sum_{j=1}^m(\eta_j-r)\quad(m>0).
\]

Cada argumento variacional emplea \(H\) con valor \(-\infty\) en ausencia de acceso. El observable \(H^+=\max(0,H)\) permite tomar momentos. Conceder una oferta cero en cada origen inaccesible alteraría la optimización en la recta entera.

## 1. Las dos estimaciones de cocientes y la ley de muestreo

### 1.1. Qué entrega §35

Los grupos de §32 tienen premios enteros deterministas, sin cota de magnitud. Están en \([-n^2,n^2]\) y su separación es al menos \(n^{4/5}\). Con \(X=G-F,\ Y=G^+-F+r\), la igualdad de sus medias se obtiene trasladando **todo** el grupo derecho y restando el nivel en el nuevo anclaje. Basta la estacionariedad espacial de los gradientes. Los máximos pueden estar correlacionados.

La identidad de respuesta se integra contra \(\phi((z+r)/\sqrt n)\) antes de introducir funciones de la muestra. La corrección procedente de \(t=z+r\) es

\[
 T_r=(X-z-r)^+-(X-z)^++r{\bf1}_{X>z}.
\]

Para \(r>0\) está soportada en \(0\le X-z\le r\) y para \(r<0\) en \(r\le X-z\le0\), salvo valores en los extremos. Es no negativa y tiene área \(r^2/2\) en ambos casos. En el soporte, \(|t-X|\le|r|\). Su reemplazo por el área multiplicada por \(\phi(X/\sqrt n)\) cuesta a lo sumo \(|r|^3\operatorname{Lip}(\phi)/(2\sqrt n)\). El signo en la ecuación «triangle» de §32 es negativo. La identidad vale también para \(r=0\).

En §33 la sustitución por el perfil auxiliar conserva la ley marginal a cada corte. No justificaría conservar cualquier función del perfil original. El texto introduce \(\phi(X/\sqrt n)\) después de la sustitución y los filtros, usando \(|z-X|\le C_4 L\) sobre los términos conservados y la masa total acotada. El error para norma y constante de Lipschitz a lo sumo uno es \(O(e^{-cL}+n^{-4}+L/\sqrt n)\).

Distingo la ley ordinaria \(\mathbb P\) de las dos medidas finitas

\[
 d\mathsf P=\Pi\,du\,d\mathbb P,\qquad
 d\mathsf M=(\Pi+\mathcal H^\sharp)\,du\,d\mathbb P .
\]

Aquí \(du\) incluye la cuenta en sitios. El fondo bajo \(\mathsf P^\circ\) resulta de borrar la marca separadora, restringida al volumen elegido. Por §§33–34, \(\mathsf P(1)=1+O(n^{-4})\), \(\mathsf M(1)=1+M+O(e^{-cL}+n^{-4})\) y \(M\) es acotada. En particular \(\lambda=\mathsf M(1)/\mathsf P(1)=1+M+O(e^{-cL}+n^{-4})\).

Revisé la última conversión de §35 en vista de tres posibles pérdidas.

* En una celda \(D\) de masa \(p_D=0\) puede haber \(m_D>0\). El resto \(m_D-f_Dp_D=(m_D-A_np_D)^+\) incluye esa masa. La estimación por parada de §34 se proyecta hacia atrás por positividad. Dividir directamente por \(p_D\) en todas las celdas dejaría un hueco.
* La transición verdadera a una descendiente tiene peso \(p_D/p_C\). En un intento aún activo se usa dominación por esta transición antes de cancelar el denominador. Condicionar nuevamente por el éxito del intento podría destruir la cancelación. En «ratioagreement» se paga una vez \(A_n\), de orden a lo sumo \(C e^{C_{10} L}\). Con \(L=\epsilon\log n\), \(C_{10}\epsilon<\min(\kappa_F,\kappa_P)/4\), el término \(J(1+A_n)n^3 2^{-AJ/8}\) decrece como potencia para \(A/104>3+C_{10}\epsilon\), pues \(J\ge(\log_2 n)/13\). Se puede aumentar \(A\) en el último test sin volver a elegir el acoplamiento.
* Al iniciar dos copias independientes del mismo problema, cada esperanza final condicional a ambos estados iniciales es la de su propia transición. Esto se obtiene iterando las marginales en los pasos, incluidos los intentos. Jensen y el promedio en la segunda copia dan \(\mathbb E_{\mathsf P^\circ}|\bar f-\lambda|\le C n^{-\kappa}\). Al proyectar el resto anterior se obtiene \(\sum_C\mathbb E|m_C-\lambda p_C|\le Cn^{-\kappa}\). La comparación escalar de dos \(\lambda\) por sí sola no controlaría una función del exterior.

### 1.2. Paso a una función de \(X\) bajo la ley ordinaria

Para los pares unitarios a distancias \(m,2m,2^{\lceil\log_2 m\rceil}\), las tres geometrías son admisibles al mismo \(n=m\ge2\). Sumando las diferencias de masas a distancias diádicas y comparando con la potencia siguiente se obtiene un límite \(M_\infty(r)\), con error \(O(m^{-\kappa})\). Una comparación más a distancia \(\lceil n\rceil\) cubre ambos grupos generales.

Para \(\Phi=\phi(X/\sqrt n)\), borrar el intervalo temporal completo de una celda gruesa a lo largo de toda la recta deja una función \(\Phi_C\) de su exterior. El perfil inferior basta salvo una constante común. A la cara superior se lo transporta por espera. Por los conos de §1 y la envolvente de §5, simultáneamente en las celdas y los sitios relevantes de una caja polinomial, el aumento de cada altura en \(4S\) es a lo sumo \(CS\), con \(S\asymp n^{1/3}\). Basta limitar la longitud de las listas y la oscilación inferior en radio \(C'S\). Los fallos, menores que cualquier potencia inversa, sobreviven a la multiplicación por el volumen polinomial y la cota \(2+CL^2\) de las densidades. Sobre el éxito se usa la masa total acotada. Tomar los mismos máximos con premios cualesquiera cuesta \(O(S/\sqrt n)=O(n^{-1/6})\). Así

\[
 \mathsf M(\Phi)=\lambda\mathsf P(\Phi)+O(n^{-\kappa}+n^{-1/6}).
\]

Para recuperar la ley ordinaria, en cada inserción a sitio y tiempo fijos la envolvente acota el cambio de altura por \(C\log n\) con probabilidad de excepción \(O(n^{-A})\) para \(A\) arbitrariamente grande. El costo excepcional se integra sobre el volumen completo. En el resto el costo se multiplica por \(\mathsf P(1)\). Mecke y la unicidad en la imagen dan \(\mathsf P(\Phi)=\mathbb E\Phi+O(n^{-4}+n^{-1/2}\log n)\), absorbiendo el error excepcional. Esto evita suponer que a una marca elegida por separación le corresponde un gradiente de ley ordinaria.

Restando \(\mathsf P\), aplicando §33 y descontando el triángulo, resulta el coeficiente \(\chi/2=M_\infty-r^2/2\). Es suficiente \(0<d_0<\min(\kappa,1/6)\), tras reducir \(\kappa\) para cubrir la aproximación auxiliar. Homogeneidad en \(\phi\) devuelve la norma del enunciado.

### 1.3. Positividad y regularidad de \(\chi\)

Para sitios \(0,m\), \(X=-mr-S_m^r\) e \(Y=-mr-S_{m+1}^r\). Las medias iguales permiten usar la identidad de segundos momentos de §32. Por estacionariedad,

\[
 \operatorname{Var}S_{m+1}^r-\operatorname{Var}S_m^r
 =\gamma_0+2\sum_{j=1}^m\gamma_j
 =2M_m-r^2=\chi+O(m^{-d_0}).
\]

Sumar da el mismo error en \(\operatorname{Var}S_m^r/m\), sin hipótesis de sumabilidad absoluta de las covarianzas. La cota inferior de §13 para la primera norma de las partes positiva y negativa implica la inferior para la varianza por Jensen. La superior sale de la desigualdad maximal. La reflexión usa la unicidad del minimizador.

En el acoplamiento ordenado de §3 para \(\delta=|r-r'|\) y \(m=\lfloor1/\delta\rfloor\), la diferencia de sumas centradas y divididas por \(\sqrt m\) tiene norma primera a lo sumo \(2\delta\sqrt m\) y cuarta acotada. La interpolación a norma segunda da \(O(\delta^{1/6})\), pues el peso de la primera es \(1/3\). Cauchy–Schwarz y la aproximación por varianzas dan el exponente \(d_0\) anunciado. El argumento no divide por la velocidad característica y cubre el precio cero.

## 2. Reemplazo browniano y recuperación de la ley del proceso

### 2.1. Una distancia

En §37 escribo \(G_j=\max_{y\in B'}(h_{y+j}+b_y)\), \(X_j=G_j-F\), \(Y_j=G_{j+1}-F+r\), \(d_j=r(m-j)\). Para \(C_j(s)=\mathbb E\max(F,G_j-d_j+\sqrt s N)\), con \(N\) normal estándar independiente, la derivada en la varianza vale \(\tfrac12\mathbb E\rho_s(d_j-X_j)\), donde \(\rho_s\) tiene varianza \(s\). La segunda derivada está acotada por \(Cs^{-3/2}\). Como \(d_{j+1}=d_j-r\), el signo de la traslación coincide con el de \(Y_j\). El resultado de §36 se aplica con \(\phi(x)=\rho_s(d_j-\sqrt n\,x)\), de norma \(O(s^{-1/2})\) y constante de Lipschitz \(O(\sqrt n/s)\). Por Taylor,

\[
 |C_{j+1}(s)-C_j(s+\chi)|\le
 C\left[n^{-d_0}(s^{-1/2}+\sqrt n/s)+s^{-3/2}\right].
\]

Tomando \(s=1+(m-1-j)\chi\), la cota inferior local de \(\chi\) da sumas \(O(\sqrt m), O(\log(2+m)), O(1)\) para los tres términos en \(s\). Retirar una normal de varianza uno en ambos extremos cuesta \(O(1)\). El redondeo a enteros de premios reales se hace una sola vez para esta comparación completa. Cambia cada uno de los dos máximos extremos en a lo sumo \(1/2\). Repetir el redondeo en cada paso unitario perdería la tasa.

### 2.2. Conjunto arbitrario de ofertas

Con \(\tau=d_0/3<1/18,\ b=\lceil n^{1-\tau}\rceil,\ l=\lceil n^{4/5}\rceil\), hay \(k\le Cn^{2\tau}\) intervalos ocupados. Se lleva el premio mayor al extremo izquierdo, aunque el extremo no pertenezca al conjunto original. En cada realización, la pérdida en valor absoluto se acota por la oscilación máxima desde esos extremos. La octava norma de §13 da \(C k^{1/8}\sqrt{b/n}\le C n^{-\tau/4}\) en unidades de \(\sqrt n\). Vale lo mismo para el browniano.

Al contraer una distancia en \(m\) sitios queda un hueco \(l\) y las demás distancias internas se conservan. El término \(-rm\) transforma la corrección \(ri\) en \(r(i-m)\). Todas las etapas intermedias satisfacen la separación de §32 y permanecen en la caja de radio \(n^2\) para \(n\) grande. Cada normal agregada es común a la cola trasladada y se toma independiente de las previas y del perfil. Condicionar por las normales anteriores deja la ley estacionaria intacta. Para \(m\le C n^{1+\tau}\) el error acumulado normalizado es

\[
 O\big(n^{2\tau-1/2}+n^{-\tau/2}+n^{-\tau}\log(2+n)\big).
\]

Reemplazar el perfil residual por su primer valor y completar las varianzas gaussianas con incrementos de varianza \(l\chi\) cuesta \(O(\sqrt{kl/n})=O(n^{\tau-1/10})\), absorbido por \(O(n^{-\tau/4})\) porque \(\tau<1/18<2/25\). Un nivel común de media cero sale del máximo al tomar esperanza. Para ventanas que cruzan cero, la correlación del primer nivel browniano con incrementos posteriores es real, pero irrelevante en esta cuenta.

**Prueba de estrés de la independencia.** Si se permitieran premios que miran el perfil, en \(D=\{0,n\}\) tomar \(u_0=0,\ u_n=-Z_n\) anularía el primer máximo. Con un browniano independiente, Jensen da \(\mathbb E(\sqrt\chi\,\mathcal W(n)-Z_n)^+\ge\sqrt{\chi n/(2\pi)}\). Se perdería incluso el error \(o(\sqrt n)\). La hipótesis de §37 excluye este caso. En §38 la lámina futura, que determina premios y sitios viables, es independiente de la entrada de equilibrio.

### 2.3. Acoplamiento en un compacto

El máximo esperado por sí mismo no identifica un nivel aleatorio común. Añadir el sitio cero, anclado y con premio variable \(x\), permite usar las secantes de \(x\mapsto\mathbb E\max(x,M)\) en cero para encerrar \(\mathbb P(M\le0)\), incluso con átomos. Para \(m\) puntos de malla distintos de cero el error en los ortantes con \(\delta=n^{-\tau/8}\) es

\[
 2 C n^{-\tau/4}/\delta+C'\delta\sum_{j=1}^m|t_j|^{-1/2}
 \le C''(1+m^{3/2})n^{-\tau/8}.
\]

La cota usa solo densidades marginales gaussianas. Las \((2m^2)^m\) cajas semiabiertas de lado \(1/m\) en \((-m,m]^m\) cuestan \(2^m\) ortantes cada una. La masa del complemento queda controlada por las demás. Basta elegir \(m\sim a_0\log n/\log(2+\log n)\) con \(0<a_0<\tau/32\) para obtener variación total \(O(n^{-\tau/16})\). Se acoplan las etiquetas, luego las trayectorias con sus leyes condicionales. Por cuartos momentos el costo esperado de discrepancias y del complemento es \(O(n^{-\tau/32}+m^{-2})\). Dentro de una caja se agrega \(1/m\) y la oscilación de los dos procesos. Para \(p=\max(2,\log m)\) esta última cuesta a lo sumo

\[
 C(m+1)^{1/p}\left(\sqrt{p/m}+p^2/\sqrt n\right)
\]

por §13 y reflexión browniana. Alcanza la tasa logarítmica anunciada. La constante de §13 es uniforme en \(p\) en la forma allí escrita. Al variar el precio, la continuidad de \(\chi\) identifica la misma ley límite en cualquier subsucesión convergente de precios.

## 3. Curvatura clásica sin hipótesis de segunda derivada

### 3.1. Identidad, localización y error escalar

Uso de §§2, 4, 9 y 14 la dualidad, la diferenciabilidad de primer orden, la ausencia de facetas, el crecimiento estricto de \(c\) y la comparación de secantes de la medida \(v''\). No hace falta que esta medida tenga densidad en este punto. Para \(H>0\) pequeño, \(B=H^{-1},\ n=B^2,\ u=c(q+H)-c(q-H),\ T=n/u,\ m\) el entero más próximo a \(Tc(q)\), pongo

\[
 y_i=i/n,\qquad A_i=\frac{H_{0,T}(i,m)+q(m-i)-Tv(q)}B,\qquad
 Q_H(z)=\frac{v(q+Hz)-v(q)-Hzc(q)}{Hu}.
\]

Con \(p=q+Hz\) y entrada independiente de precio \(p\), el máximo de \(A_i+Z_p(i)/B-zy_i\) multiplicado por \(B\) es \(h_m(T)-h_0(0)+qm-Tv(q)\). La media exacta de equilibrio da

\[
 Q_H(z)=\mathbb E\max_i\{A_i+Z_p(i)/B-zy_i\}+z(m-Tc(q))/n .
\]

El término de redondeo tiene signo positivo. Basta esta identidad de expectativas para cada \(p\) por separado.

Los tres máximos de \(A_i-s y_i\), \(s=0,\pm4\), tienen todos los momentos uniformes por §14, usando los precios \(q+sH\) y las secantes. Si \(V\) domina los dos exteriores y \(D_0=\max A_i\), entonces \(A_i\le V-4|y_i|\) y cualquier ganador \(I\) de \(A\) satisface \(4|y_I|\le V-D_0\). Para \(P_i=Z_p(i)/B\) o \(\gamma\mathcal W(y_i)\), \(\gamma=\sqrt{\chi(q)}\), el exceso \(J=\sup_i(|P_i|-|y_i|)^+\) tiene momentos de orden \(a\) sumando en coronas el costo \(C_b2^{j(a-b/2)}\), \(b>2a\). Con cualquier deriva acotada en módulo por \(|y_i|\) la oferta superior es \(V+J-2|y_i|\) y la de \(I\) es al menos \(D_0-J-2|y_I|\). Así se controlan todos los ganadores a la vez.

Restringir a radio \(L\) y agregar \(-L\) en cero cuesta \(O(L^{-b})\) para cada potencia y cada norma fija. El costo en el evento excepcional se controla por el módulo del máximo real más \(L\). La oferta adicional también cubre la posible ausencia de sitios viables en la ventana. Con \(L=n^\tau/2\) se aplica §37 a parámetro \(\lceil n\rceil\) y premios \(B(A_i-zy_i)\) junto con \(-BL\) en cero, combinando duplicados. Dividir por \(B\) y usar la escala browniana con el \(n\) real da \(O(n^{-\tau/4})\). Cambiar \(\sqrt{\chi(p)}\) por \(\gamma\) cuesta \(O(\sqrt L H^{d_0})=O(n^{-\tau})\). El redondeo cuesta \(O(n^{-1})\). En consecuencia, para \(f_H(z)=\mathbb E\max_i\{A_i+\gamma\mathcal W(y_i)-zy_i\}\),

\[
 \sup_{|z|\le1}|Q_H(z)-f_H(z)|\le C H^\eta,\qquad \eta=\tau/2=d_0/6 .
\]

### 3.2. Suavidad y cota inferior uniforme

Para una ventana de radio \(L\), \(W_R=-(\mathcal W(R)-\mathcal W(-R))/\gamma\), \(R\ge L\), tiene varianza \(2R/\gamma^2\) y covarianza \(-y\) con \(\gamma\mathcal W(y)\) dentro de la ventana. El multiplicador exponencial es \(\exp(tW_R-Rt^2/\gamma^2)\). Su derivada \(j\) en cero tiene norma segunda \(\sqrt{j!}(2R/\gamma^2)^{j/2}\). Usar el mismo \(R=2L\) para radios \(L\) y \(2L\) permite multiplicar esta cota por el error de localización en segunda norma. La serie diádica converge para \(b>j/2\), dando en particular derivadas hasta cuarto orden uniformes en \(|z|\le1/2\).

Para la cota inferior se recorta solo el coeficiente de la deriva, \(d_L(y)=\max(-L,\min(L,y))\). Las secantes positivas de §14 dan segunda diferencia a paso uno de \(Q_H\) al menos \(d_*>0\). Se fija \(L\) grande y después \(H\) pequeño. La segunda diferencia de la función recortada \(F_L\) es al menos \(d_*/2\). La coordenada \(N=-\gamma(\mathcal W(L)-\mathcal W(-L))/(2L)\) tiene varianza \(\rho^2=\gamma^2/(2L)\) y covarianza \(-\rho^2d_L(y)\) con la entrada browniana en toda la recta. El residuo y la lámina son conjuntamente independientes de \(N\). De ahí \(F_L''=\varphi_\rho*\nu\) con \(\nu\ge0\) de masa a lo sumo \(2L\), por convexidad y la cota de Lipschitz. Para \(|z|\le1\),

\[
 \frac{\varphi_\rho(z-s)^2}{\varphi_\rho(-s)}
 =\frac1{\sqrt{2\pi}\rho}
   \exp\!\left(\frac{z^2}{\rho^2}-\frac{(s-2z)^2}{2\rho^2}\right)
 \le C_L.
\]

Cauchy–Schwarz e integración contra \(1-|z|\) dan \(F_L''(0)\ge d_*^2/(8L C_L)\). Esta cota podría ser muy pequeña al crecer \(L\). Transferirla mediante un error polinomial de truncación en las derivadas sería injustificado.

Lo que salva el paso es la desigualdad muestral para \(D(s,t)=\max_i\{a_i-s d_L(y_i)-t(y_i-d_L(y_i))\}\). Ambos coeficientes con su signo negativo son no crecientes en \(y_i\). Para \(z\ge0\), asignar el menor de los ganadores de \(D(z,0)\), \(D(0,z)\) a \(D(z,z)\) y el otro a \(D(0,0)\) conserva la suma de las ordenadas y mejora o conserva ambos términos lineales. Para \(z<0\) se invierte la asignación. Sumando los dos signos y usando la convexidad de \(D(0,\cdot)\), la segunda diferencia de \(f_H\) domina la de \(F_L\) a cada paso pequeño. Resulta \(f_H''(0)\ge d>0\) sin perder ninguna constante de truncación.

### 3.3. Tangentes, magnitud y regularidad

Sea \(\lambda=h^{\eta/(4+\eta)}\), \(H=h/\lambda\). Se tiene \(H^\eta=\lambda^4\). Las secantes de paso \(\lambda^2\) y la convexidad de \(Q_H\) dan \(|Q_H'-f_H'|\le C\lambda^2\) en \([-1/4,1/4]\). En la fórmula para \(Q_h'\) el denominador es \(U(q,h)/U(q,H)=2\lambda f_H''(0)+O(\lambda^2)\), estrictamente positivo de orden \(\lambda\). Por Taylor, \(Q_h'(z)=z/2+O_D(\lambda)\) y \(Q_h(z)=z^2/4+O_D(\lambda)\). Las derivadas en \(\pm(2D+1)\) encierran estrictamente \([-D,D]\). La dualidad da \(G_h'(x)=2x+O_D(\lambda)\), \(G_h(x)=x^2+O_D(\lambda)\), con el signo de \(g'=-R\) del artículo.

Para identificar la magnitud se necesita otro paso. Escribo \(A_h(q)=[v(q+h)+v(q-h)-2v(q)]/h^2\). Para todo \(l\in[1/2,1]\) con el mismo \(H\),

\[
 \frac H{U(q,H)}A_{lh}(q)
 =\frac{Q_H(l\lambda)+Q_H(-l\lambda)-2Q_H(0)}{(l\lambda)^2}
 =f_H''(0)+O(\lambda^2).
\]

El error escalar \(O(\lambda^4)\) y el resto simétrico de cuarto orden se dividen por \((l\lambda)^2\). El factor \(H/U(q,H)\) se cancela al comparar con \(l=1\). La cota inferior previa permite tomar logaritmos con error uniforme \(O(h^\alpha)\), \(\alpha=2\eta/(4+\eta)\). La serie de errores a escalas sucesivamente divididas por dos converge, y el último cociente en \([1/2,1]\) cubre todas las escalas. La positividad y continuidad en un radio fijo sobre el compacto dan cotas en ambos sentidos al límite \(a\) y \(\|A_h-a\|_\infty\le C h^\alpha\).

Para descartar el problema de una derivada solo simétrica, las funciones

\[
 P_h(t)=h^{-2}\int_0^h[v(t+s)-v(t-s)]\,ds
\]

satisfacen \(P_h'=A_h\) y convergen uniformemente a \(c\) porque \(v\) ya es \(C^1\). Integrando entre dos precios se obtiene \(c'=a\) clásicamente. Recién entonces se emplea que \(c\) es Lipschitz, de donde \(\|A_h'\|_\infty\le C/h\). Balanceando con el error de aproximación,

\[
 \beta=\frac{\alpha}{1+\alpha}=\frac{2\eta}{4+3\eta}
      =\frac{2d_0}{24+3d_0}>0.
\]

La inversa \(R\) tiene derivada \(1/a\) en la característica correspondiente y \(g''(c(q))=-1/a(q)\). Los resultados previos de §§2, 4 y 9 permiten cubrir cada compacto de \((-1,1)\). El cálculo no decide comportamiento de los frentes.

**Prueba de estrés de la tasa.** Cerca del origen considérese

\[
 b(s)=2+\tfrac12\sin(\log\log(e/s)),\qquad
 v(x)=\int_0^{|x|}(|x|-s)b(s)\,ds .
\]

Esta función par es \(C^{1,1}\), estrictamente convexa, con medida de curvatura entre \(3/2\) y \(5/2\) veces la medida de Lebesgue. Para cada \(D\) fijo, \(\int_0^D |b(ht)-b(h)|\,dt=O_D(1/\log(e/h))\), por la cota del logaritmo de \(1+\log(1/t)/\log(e/h)\) y la integrabilidad de \(|\log t|\). Así \(U(0,h)=2hb(h)+o(h)\) y \(Q_h\to z^2/4\) en \(C^1\) local en el precio central cero. Pero \(v'(h)/h=b(h)+o(1)\) y \(A_h(0)=b(h)+o(1)\) oscilan. Las tangentes normalizadas y el control de secantes solos admitirían esta patología. El paso sumable de §38 la excluye.

## 4. Exponentes, normalizaciones y soporte

### 4.1. Sección 39

Integrar dos veces la estimación Hölder da las dos expansiones con restos \(O(|h|^{2+\beta})\) y \(O(|x|^{2+\beta})\). De \(B_T^3/T=U(r,h_T)/h_T=2a+O(h_T^\beta)\) y \(h_T=1/B_T\) resultan

\[
 B_T=(2aT)^{1/3}(1+O(T^{-\beta/3})),\qquad
 R_T=B_T^2=(2aT)^{2/3}(1+O(T^{-\beta/3})).
\]

En desplazamiento \(cT+zT^{2/3}\), el centro por forma menos el tangente, dividido por \(T^{1/3}\), vale \(-z^2/(2a)+O_D(T^{-\beta/3})\). Para obtener \(-z^2/d\) en tiempo \(dS\) y varianza estacionaria \(2|z|\) se precisan \(\ell^2=2a\sigma,\ \ell\chi=2\sigma^2\). La única solución positiva es \(\sigma^3=a\chi^2/2,\ \ell^3=2a^2\chi\). Confundir \(B_T\) con \(\sigma T^{1/3}\) introduciría una constante incorrecta.

Las cotas de altura y de error mínimo de predicción de §§15–17 dan las de §39 por esta sustitución. Para equilibrio el ancla inicial debe estar a distancia acotada de \(y-cT\) en el enunciado usado, o se paga el desplazamiento por §13. La cota inferior de \(\mathbb E\operatorname{Var}(Y\mid\mathcal G)\) se obtiene probando el predictor media condicional y aplicando Jensen. Para línea plana en tiempos acotados, comparar dos copias en un sitio, con cero marcas en una y al menos una en la otra, da \(e^{-T}(1-e^{-T})\). En semilla la falta de acceso es exponencialmente improbable en los compactos interiores. Los momentos se afirman para \(H^+\), bajo la ley ordinaria.

Para los orígenes libres, la anticoncentración \(C|J|/R_T\) usa la elección extrema consistente de §21. El transporte de masa cuenta los cambios de origen de un destino a su vecino. Tomar un intervalo corto alrededor de la media da la cota inferior de varianza de orden \(R_T^2\). La cota para intervalos abiertos pasa al límite por convergencia débil y da densidad acotada. Para la misma elección en equilibrio, la cola de edad es comparable a \(\min(1,n/T^{2/3})\). La otra cola está acotada por \(C_p(T^{2/3}/n)^p\) al requerir que al menos un camino haya recorrido \(n/2\) transversalmente. El tiempo \(n^{3/2}\) describe la escala de la ley y la media es infinita.

### 4.2. Construcción del tubo en §40

Me concentré en la posible dependencia circular del número de puertas y la constante de oscilación. En unidades \(x=(i-b-ct)/R_T,\ s=t/T\), la cota de §18 en la lámina entera permite elegir \(V_0\) independiente de \(k\) y de la duración \(\sigma\) de cada puerta. Se impone solamente su restricción a los conectores. Ese evento es medible en los relojes de los conectores. La cota del perfil de §21 vale en el ancla \(i_0\) prescrita, pagando una constante que depende de \(A\) al trasladar el peso espacial.

Para \(\sigma<1/(4k)\) cada conector tiene duración comparable a \(T/k\). Las distancias transversales entre las ventanas a conectar en sus propias unidades son \(O_A(k^{2\Theta-1})\), acotadas porque \(\Theta<1/2\). §19 controla simultáneamente las parejas de sitios de los dos extremos. La pérdida al exigir recompensa al menos \(-1\) en unidades de \(T\) es \(O_p(k^{1-p\theta})\) al sumar los conectores, más el fallo de acceso absorbible para \(T\) grande a \(k\) fijo. Se elige \(p\theta>1\). Queda probabilidad al menos \(1/2\) independiente de las puertas.

Con radio \(1/k<1/10\), tolerancia \(1/10\), parámetro de fallo \(1/2\) y \(L_1=1\) de §26, la ruta de prueba alcanza \((k-1)(H-1/10)-k\). En el problema libre arranca en \(i_0\), con premio cero. Si una ruta usa solo \(l<k-1\) puertas activas y su máximo radio es \(Z_*\), su cota superior es

\[
 l(H+1)+C_k(1+Z_*)^{3/4}
       -c_0[Z_*-A-1-2(k-1)/k]^+.
\]

Cada tramo activo aporta diámetro a lo sumo \(2/k\). Para ir desde la excursión máxima hasta el final, el diámetro restante se paga en piezas con descuento. Los dos últimos términos tienen supremo finito independiente de \(H,\sigma\), así que se puede exigir una diferencia mayor que \(d\) y un máximo por encima de \(H_*\).

Una vez activas todas las puertas, cada conector de una ruta de déficit a lo sumo \(d\) da al menos \(-1-d\), incluyendo el premio inicial si corresponde. De lo contrario se lo sustituye por una conexión certificada, desde \(i_0\) en el primer tramo libre. El extremo final de cada conector queda en radio acotado independientemente de \(k\). Para \(\Delta\le3/k\), su contribución es a lo sumo \(C+CD^{3/4}-c_1\Delta^{-\theta}D\), con \(C\) independiente de \(k,H,\sigma\). Por absorción se obtiene \(D\le C'(1+d)k^{-\theta}\). Se puede por tanto fijar primero \(k\) para que \((2+2A)/k+C'(1+d)k^{-\theta}<\epsilon\), luego \(H\), luego \(\sigma\), y finalmente \(T\). La probabilidad conjunta es al menos \(\tfrac12(p_\sigma/2)^{k-1}\). La lectura simultánea cubre semilla, línea a edad cero y una de las entradas aleatorias autorizadas. La uniformidad en funciones deterministas no exige una única muestra favorable a funciones incompatibles.

### 4.3. Cualquier selector y el origen libre

En el evento de acceso se usa como test la semilla en \(i_0\). Para el problema libre en fallo se usa la trayectoria vertical desde \(i_1\) con costo polinomial en un evento exponencialmente raro. Para la semilla se conserva el segmento redondeado de la convención del artículo. La cota superior por diámetro de §18 absorbe el crecimiento sublineal del perfil. En un tiempo \(s\in[\rho,1-\rho]\), dos polígonos por \(-1\) y \(1\) tienen constantes de Lipschitz uniformes. Tubos de radio \(1/4\) dan dos eventos de probabilidad al menos \(p>0\) separados por \(3R_T/2\). Dos copias independientes dan \(\operatorname{Var}X_T(s)\ge p^2(3R_T/2)^2\), para cualquier selección medible permitida.

Restar las cotas superiores de prefijo y sufijo deja una inferior para todo subsegmento. §18 da el módulo de continuidad con constante ajustada en probabilidad. Para soporte, se aproxima una curva continua por un polígono y se corrigen los extremos prescritos. En el caso libre la elección de \(i_0\) cambia una constante común de las ofertas. Una bola cerrada menor, interior a la bola abierta buscada, conserva probabilidad positiva por la desigualdad de conjunto cerrado de Portmanteau. El soporte completo vale con déficit normalizado acotado. La identificación de los límites como geodésicas requiere déficit normalizado tendiente a cero.

**Prueba de estrés del origen.** Para línea a edad cero se puede elegir la semilla de un sitio determinista \(i_0\) cuando hay acceso y su déficit frente al óptimo libre es a lo sumo \(dB_T\), y elegir el óptimo libre en el resto. Por §§15–17, para \(i_0\) sobre la característica y \(d\) fijo suficientemente grande la probabilidad de la primera opción es al menos \(1/2\) para \(T\) grande. Las leyes límite del origen centrado en \(i_0\) y dividido por \(R_T\) tienen un átomo en cero. Así, extender la densidad acotada de §39 a cualquier selector de déficit acotado sería falso. Este ejemplo es compatible con el soporte de §40 y respeta la distinción que hace el artículo.

## 5. Aplicaciones a los teoremas principales

### 5.1. Parábola y flujo de §41

Para duración \(T=dS\), un cuadrado \(x=x_*+x_0,\ y=y_*+y_0\), \(m=y_*-x_*\), el precio auxiliar es \(\hat r=r+\ell m/(aT^{1/3})\). El desplazamiento residual en unidades \(L_T^*\) es \(y_0-x_0+o(1)\). La diferencia de centros en unidades \(D_T\) es

\[
 \frac{T[v(\hat r)-v(r)]-(\hat r-r)(j-i)}{D_T}
 =-m^2-2m(y_0-x_0)+o(1).
\]

Al agregar \((x-y)^2\) queda \((y_0-x_0)^2+o(1)\). El umbral discreto puede depender de \(m,d\). Los momentos en el límite se obtienen primero para cada cuadrado y duración, por truncación, con las mismas constantes. Esta forma de uniformidad permite sumar después sobre una malla numerable.

Para \(p=r-2uD_T/L_T^*\), el perfil estacionario centrado al precio \(r\) tiene deriva \(+2u\) y varianza límite dos. La entrada es independiente del núcleo. \(T|c(p)-c|=O_u(T^{2/3})\) mantiene ajustados los orígenes por §21. Se puede tomar el máximo primero en un compacto y luego aumentar el radio. La estacionariedad da la ley reanclada de la salida, y §§13 y 39 dan integrabilidad uniforme para su nivel en cero. La media es

\[
 \frac{T[v(p)-v(r)]-(p-r)j}{D_T}
 =\frac{2a\sigma}{\ell^2}u^2+o(1)=u^2+o(1).
\]

En la dirección vertical ambos argumentos siguen siendo válidos. La localidad exacta de §42 y la comparación de transiciones de §§43–46 son pasos adicionales. El flujo y la parábola solos no identifican la ley conjunta del paisaje.

### 5.2. De una transición a la lámina en §48

Revisé la interfaz con §46, cuyo resultado es para una entrada a la vez. En cada intercambio, \(B,R_s,A_{t,1}\) son exteriores a las láminas comparadas. Para exteriores compatibles la función pegada \(F\) es una entrada admisible, continua en un intervalo compacto y con valor \(-\infty\) fuera. En toda ventana relevante copia exactamente los incrementos requeridos. Comparar la ley condicional de la salida completa para esa sola \(F\) precede al descuento de los fallos de localización. Para exteriores incompatibles, los pesos y las derivadas en \(m\) son exteriores y §46 cancela los términos lineales coordenada por coordenada.

En §47 el costo por celda es \(O((4\alpha u^{14})^4)=O(\lambda^2u^{72})\). Las \(O(\lambda^{-1}u^7)\) celdas dan \(O(\lambda^{0.921})\). En §48 se usa la cota más débil \(\lambda^{0.9}\) y \(\alpha=\sqrt\lambda\,u^4,\ u=\lambda^{-1/1000}\). El costo del resto vale \(O(\lambda^{1.892})\), suficiente para los \(O(\lambda^{-3/2})\) pasos. A \(\gamma\) fijo el error acumulado anunciado \(O_\gamma(\lambda^{0.39})\) tiende a cero. El último intervalo cuesta \(O(\gamma^{1/3})\) y se envía a cero al final.

Retener \(B\) completo permite pesar la igualdad por la densidad del cambio de medias de los incrementos gaussianos. En el argumento de las rampas el largo total de subida es a lo sumo uno porque los picos se recorren en orden no creciente. El castigo \(W\min(r_p,1)\) excluye, para cada realización, listas alejadas del origen deseado. La cota parabólica da supremos de partida finitos. Para la ley de una lista arbitraria solo se ordenan los orígenes y se aplica la misma permutación a las parejas. Los destinos así arrastrados pueden estar en cualquier orden. Convendría explicitar esto en la frase «in the corresponding order» de §48. Es una aclaración de alcance.

### 5.3. Perfiles y caminos de §§49–50

La entrada de equilibrio del teorema conjunto se toma independiente de todos los relojes, incluidos los tiempos negativos. Esta elección importa al considerar la ley conjunta con el campo de cuatro coordenadas. La realización como función del pasado usada para otras pruebas no daría automáticamente esa independencia.

El máximo absoluto del perfil inicial en radio \(2^{j+1}\) cuesta \(C_p2^{j/2}\) en unidades \(D_S\). El peso \((1+|x|)^{3/4}\) deja \(C_p2^{-j/4}\), sumable. Para el control inferior de la línea cerca de tiempo cero, §18 produce una conexión desde algún origen con pérdida \(V\Delta^{3\theta/4}\). Dividir por \(\Delta^{\theta/2}\) deja \(V\Delta^{\theta/4}\) tendiente a cero, donde \(\Delta=t+1/S\). Este registro adicional evita invocar acceso desde el único sitio cero a tiempos microscópicos. La penalización espacial y la cota de crecimiento de la entrada dan \(|x-y|\le W_m\Delta^\theta\) para todo origen a déficit a lo sumo uno. Con esto la convergencia uniforme incluye tiempo cero para las dos entradas libres. La semilla requiere tiempos positivos. Los momentos de orden superior aseguran la integrabilidad uniforme.

La unicidad para un origen elegido al optimizar requiere la versión de §22 con premio independiente en todo un compacto. Un resultado para cada pareja determinista por separado no bastaría. En §50, los conjuntos finitos de paso de las dos láminas exteriores son independientes de la lámina central. Se pueden enumerar por sus consultas racionales antes de aplicar §22. La cota de §21 se usa con \(m=\lceil\sqrt k\rceil\) hasta \(k=S^{3/2}\), cuando el tiempo de cada paso aún es al menos de orden \(S^{1/4}\). Para \(k>S^{3/2}\), en el evento de radio \(k^{1/4}\) la capacidad de un corte es \(1+Ck^{1/4}S^{2/3}<k\) a \(S\) grande. La consistencia de los caminos extremos permite contar las restricciones distintas mediante el producto de los dos números de caminos disjuntos. La unicidad de los subcaminos estrictamente interiores permite agotar el intervalo y variar extremos al aproximar cualquier geodésica por óptimos exactos. Con extremos simplemente redondeados, la afirmación simultánea de aproximación de todas las geodésicas admite déficit \(o(D_S)\). El teorema principal mantiene esta distinción.

### 5.4. Leyes y momentos de §51

Contrasté las convenciones externas en las versiones citadas.

* [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7), definiciones 8.1 y 10.1, lema 10.2, proposición 10.6 y teoremas 2.3 y 11.1, fijan la parábola, la inversión simultánea, el control de colas, la escala GUE y la aproximación browniana. [Busani, Seppäläinen y Sorensen](https://arxiv.org/pdf/2203.13242v8), §§2.3–2.4, teorema 2.1 y apéndice D, usan varianza dos y deriva \(2\xi\). Corresponde usar \(\xi=a_i/2\) en §47. La conservación tras reanclar solo determina incrementos. El argumento aditivo de §41 para la media usa la cota \(O(t^{1/3})\) a tiempos múltiplos y recupera el nivel.
* [Nica, Quastel y Remenik](https://arxiv.org/pdf/2002.02922v3), ecuaciones (4.1)–(4.2) y corolario 4.2, se aplican a una duración fija. La transposición se justifica tras identificar el campo, combinando la inversión simultánea anterior con la reflexión de la deposición a precio cero. [Matetski, Quastel y Remenik](https://arxiv.org/pdf/1701.00018v3), ecuaciones (4.14)–(4.15), dan los perfiles \(\mathcal A_2(y)-y^2\) y \(2^{1/3}\mathcal A_1(2^{-2/3}y)\). El teorema 1 de [Corwin, Quastel y Remenik](https://arxiv.org/pdf/1106.2717v4) da la distribución \(F_{\rm GOE}(4^{1/3}z)\) del máximo, de modo que el factor del valor es \(2^{-2/3}\) y el de la varianza \(2^{-4/3}\).
* En el apéndice estacionario, las ecuaciones (2.1), (3.1), (3.3) y el teorema 3.8 de [Matetski, Quastel y Remenik](https://arxiv.org/pdf/1701.00018v3) permiten pasar a tiempo uno desde el paseo simple inicial, cuya varianza espacial reescalada es dos. Su altura de corriente decrece en \(2N_\tau\). La de [Ferrari y Spohn](https://arxiv.org/pdf/math-ph/0504041v3), ecuaciones (1.11), (1.14), teorema 1.2, corolario 1.3 y proposición A.1, tiene el signo opuesto. Para \(\tau=2\varepsilon^{-3/2}\), \(2(1/4)^{2/3}\tau^{1/3}=(\tau/2)^{1/3}\), de modo que la variable con la convención de Baik–Rains empleada es \((\tau/2-2N_\tau)/(\tau/2)^{1/3}\). La representación variacional también aparece en [Chhita, Ferrari y Spohn](https://arxiv.org/pdf/1611.06690v3), corolario 2.3.

En las tres lecturas se obtiene el centro \(Sv(r)-rj\) y el factor \(\sigma^2S^{2/3}\) para la varianza. Los signos estrictos de los sesgos y la no degeneración provienen de §39 junto con los momentos superiores de §49. Para la covarianza temporal estacionaria, el incremento sobre \([s,t]\) se identifica en ley por estacionariedad y relojes frescos, con error de un sitio de norma \(O(1/D_S)\). Polarizar las tres varianzas produce el factor \(\operatorname{Var}(G_0)/2\). La convergencia en segunda norma del supremo de §49 da uniformidad local incluso en la diagonal y en cero.

## 6. Recomendaciones de edición

1. En §36, separar explícitamente el costo de fallo multiplicado por el volumen y el costo en éxito multiplicado por la masa total. Así queda visible por qué no se necesita una cota de Palm adicional.
2. En §38, destacar que el control absoluto de \(H/U(q,H)\) sería prematuro y que usar el mismo \(H\) para todas las escalas \(lh\) elimina ese factor. La derivación de \(P_h'=A_h\) cierra el paso a la derivada ordinaria.
3. En §40, hacer explícito que la constante final del diámetro depende de \(A,V_0\) y del compacto, mientras la cota previa para una puerta omitida sí puede depender de \(k\). En §48, aclarar la permutación de los destinos mencionada arriba.

Estas precisiones facilitarían la verificación. No identifico una reparación matemática obligatoria en las implicaciones revisadas. Los tres ejemplos adversariales delimitan extensiones que sí fallarían. El dictamen se refiere únicamente a la versión identificada al comienzo.
