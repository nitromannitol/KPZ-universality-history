# Revisión adversarial de [36] · inclinación de la hoja

**13 de diciembre de 2026. Dictamen favorable** para [36, (1)–(10)](36_inclinacion_de_la_hoja.md) en el modelo de series de [34, §§1 y 3](34_serie_browniana.md). Revisé la versión con SHA-256 1d9ae85ba8d34c4287759cdacb783fbf2760adc3647acf19760abcbc6b17e098. La curvatura es $-4\epsilon^3$ hasta error menor que cualquier potencia, con la orientación de [34, (2)]. Las dos igualdades de calibración son exactas bajo las hipótesis locales de [36, §6].

Hay una salvedad importante al aplicar el resultado. La cercanía a la hoja **sin recortar** en las pruebas con todos los perfiles es imposible para los núcleos de alcance acotado de [35, §1](35_ventanas_de_primera_variacion.md). En §6 de este dictamen pruebo la obstrucción y doy una variante del ajuste que admite recortes. En §5 doy también una mejora de la escala de validez y la estabilidad de la solución. Son deducciones adicionales, independientes del veredicto sobre el texto.

## 1. El escalar y la desintegración

Utilizo [33, §§1 y 5](33_factorizacion_entrada.md) y [34, (3)] con el espacio $E$ de peso exponencial. La variación total ponderada sirve para sumar palabras en una sola familia. La diferencia entre familias sólo se paga en norma de operadores. En efecto, al sumar duraciones y poner $v(x)=x$, el telescopio con las letras $P$ a la izquierda y $Q$ a la derecha de la única diferencia da
$$
 \mathcal C_Q-\mathcal C_P
 =\big[(A^Q-A^P)(I-GA^P)^{-1}v\big]\big((I-G(A^Q)^{\mathsf T})^{-1}v\big).
$$
Aquí la traspuesta es bilineal sin conjugación y se usa que $G$ es simétrico. Ésta es [34, (5)] con los mismos datos, también para argumento complejo. Con $\delta$ pequeño ambos inversos están acotados uniformemente. La convergencia absoluta local y Cauchy dan (2) y sus derivadas. Una traslación vertical cambia cada prueba a lo sumo en el módulo de la traslación. El término $b(v-u)$ mueve el argumento a $\zeta-b/2$ por la deriva $4\theta$ de $W$ y por continuación en la intersección de discos.

En (3) conviene desarrollar por **patrones deterministas** de celdas. Para cada patrón se imponen los mínimos y ensayos dentro del producto de transiciones. Condicionar primero en una partición aleatoria y luego considerar que los incrementos siguen siendo libres sería incorrecto. En cada palabra no vacía los intervalos libres de los dos exteriores y los intermedios tienen duración entera positiva. Ello fuerza las dos puntas de cada serie a ser no negativas incluso si hay valores negativos en las fronteras interiores de esa serie. La convención $\min X<0$ frente a $\min X\ge0$ hace disjuntos los patrones. Las pruebas sólo usan incrementos de $W$ dentro de cada serie. El núcleo se extrae independientemente de los movimientos y de las otras series en esa palabra. Así las letras son exactamente $A_l^J(\theta)$ y los tramos libres tienen densidad $k_j$.

Tras retirar el patrón todo libre queda una probabilidad no negativa. Fijado $B$, sólo puede contribuir para $-\min B-2\delta\le x<-\min B$, con $x\ge0$. Se integra la diferencia sin sustraer dos integrales infinitas. La simetría y la reflexión para varianza cuatro dan $L_a(u)=2\Phi(u/(2\sqrt a))-1$ en ambos exteriores. Al sumar $a+b=r$ el coeficiente de $uv$ tiende a $\pi/(2\pi)=1/2$ con error $O(r^{-1/2})$ por comparación integral en cada mitad. El resto cúbico se usa en un solo factor por vez, acotando el otro por su término lineal. Cuesta $C(u^3v+uv^3)r^{-1/2}$.

Para $p_j=j^{-3/2}$ en los positivos, $p*p\le C_1p$. La norma en variación con peso $e^{u+v}$ de una letra de duración $l$ es $\le\eta e^{-2l}\le C\eta p_l$. Cada enlace aporta $\sup e^{-u-v} k_j(u,v)\le Cp_j$ por reflexión y Taylor. La palabra con $h$ letras se acota por $(C\eta)^h C^{h-1} C_1^{2h-2}p_j$ en duración $j$. Reducir $\delta$ permite sumar en $h$. Esto prueba la cota sobre $T_j^J$ aun para $|\zeta|\le1$. En $j\le n/2$ se aplica el error de los dos exteriores y en $j>n/2$ la cola sumable, incluida la parte no presente en el intervalo finito. Se obtiene (3) uniformemente y el caso $n=2$ entra por acotación.

## 2. Fuentes de DOV y acoplamiento de cuadrados separados

Cotejé el PDF público de Dauvergne, Ortmann y Virág. En [DOV, Def. 10.1 y Lema 10.2, pp. 53–54](https://arxiv.org/pdf/1812.00309#page=54) la duración uno da la hoja parabólica y se permite la traslación espacial común. En [Prop. 10.6, p. 58](https://arxiv.org/pdf/1812.00309#page=58) la desviación respecto de la parábola a duración uno se acota por $Z_b\log^{4/3}(4b)$ en tamaño $b\ge2$, con cola $\Pr(Z_b>t)\le C b^{12}\exp(-ct^{3/2})$. Basta $b$ polinómico tras deshacer la escala $\epsilon^2$. Integrando la cola truncada por uno se obtienen (4) y los momentos con $K=C_A(1+\log(1/\epsilon))^2$ para grado fijo.

Pongo $D=\epsilon^{-2}$. Para la separación aplican los [Teos. 1.5, 1.7 y 1.8, pp. 7–8](https://arxiv.org/pdf/1812.00309#page=7) y el [Teo. 13.5, p. 73](https://arxiv.org/pdf/1812.00309#page=73). Comprobé los siguientes detalles.

* A duración uno, en el modelo de índice $m$ hay filas de $0$ a $-m$ inclusive. Para la diagonal de extremo $x$ el cambio de tiempo es $h(r)=r+2xm^{-1/3}$. La variable que converge es $(\pi_m(h(r))+mh(r))/(2m^{2/3})$. Es precisamente $(j+ms)/(2m^{2/3})$ en la fila $j$ y tiempo físico $s$. Para todo compacto fijo, los pares de extremos tienen tiempos físicos ordenados al crecer $m$.
* Basta la unicidad para cada una de las finitas diagonales. Para su módulo uso la diagonal de cero del Teo. 1.7 y la estacionariedad espacial del paisaje, sin necesitar una fórmula de escala para duraciones arbitrarias. El incremento desde el extremo más cercano tiene longitud $\le1/2$. La probabilidad de desviación mayor que $D/8$ es $\le C\exp(-cD^3)$ por el momento exponencial del cubo de la constante. Con el margen hasta $D/4$, la convergencia de trayectorias da la misma cota en límite superior para el fallo del tubo discreto. Si se parte sólo de la convergencia en probabilidad local uniforme del Teo. 1.5, de cada subsucesión se extrae una de convergencia casi segura en una exhaustión numerable y se usa el Teo. 13.5 para cualquier elección de maximizadores. Esto da el límite superior sobre la sucesión entera.
* Los límites laterales de las trayectorias discretas están en la misma banda cerrada. Los saltos verticales completos quedan dentro por convexidad, añadiendo los extremos prescritos si hace falta. Por el [Lema 3.6, p. 20](https://arxiv.org/pdf/1812.00309#page=20), los tiempos de salto de los caminos derechos están ordenados al aumentar cualquiera de las dos puntas. Así cada entrada y salida de una fila para un par en $[a,b]^2$ está entre las correspondientes a las diagonales de $a,b$. La coordenada en la fila es creciente en el tiempo. Basta una trayectoria óptima confinada por par y la contención vale simultáneamente en el cuadrado sin unión no numerable de eventos de unicidad.
* En cada fila $j$ los tubos deterministas dan intervalos disjuntos $I_{ji}$ de tiempo físico. Si $\xi_j$ son los ruidos blancos originales y $\xi'_{ji}$ innovaciones independientes, usar para la copia $i$ el ruido
$$
          {\bf1}_{I_{ji}}\xi_j+{\bf1}_{I_{ji}^c}\xi'_{ji}.
$$
Las copias son independientes entre sí por disjunción de los incrementos usados. Las alturas absolutas de las filas pueden diferir, pero el peso de cualquier camino en el tubo es idéntico. Cuando ambas realizaciones contienen un óptimo en él, los máximos coinciden en las dos direcciones. Hay a lo sumo $4r$ fallos de diagonal que unir entre original y copias.
* Se aplica la misma normalización determinista a todos los campos. La tensión conjunta en el producto finito de espacios de funciones continuas sigue de la de los marginales. Las copias conservan la ley producto en cada límite. La coincidencia de todas las restricciones es cerrada, luego su probabilidad límite es al menos el límite superior de las probabilidades de coincidencia. Se obtiene el error $Cr\exp(-c\epsilon^{-6})$. El umbral para $m$ puede depender de todos los intervalos. Se fija primero la familia finita y $\epsilon$, y la cota final es uniforme en las ubicaciones y longitudes.

Esto justifica la ley acoplada de [36, §2] sin postular independencia exacta de la hoja ni una misma realización para todas las familias de intervalos.

## 3. De los ensayos al máximo y su inclinación

Las combinaciones $B=-H-C$ y $W=H-C+4\theta\,\mathrm{id}$ tienen las varianzas y derivas de [34] y son independientes por gaussianidad y covarianza nula. La condición (2) de esa nota se convierte exactamente en
$$
       H(u)+D(u,v)-2\theta(v-u)+C(v)\le x+\delta=t.
$$
Para $x,H,C$ fijos, las series se determinan antes de revelar la hoja. La invariancia bajo traslación común da las leyes marginales correctas. En el tramo $Y_*-\delta\le t<Y_*+\delta$ el error de pasar del producto condicional a las restricciones de una hoja es $\le Cn\exp(-c\epsilon^{-6})$, a integrar sobre longitud a lo sumo $2\delta$. Basta una desigualdad entre probabilidades para cada partición, de una lista finita a $n$ fijo. No se necesita seleccionar acoplamientos conjuntamente en el umbral.

Para el módulo de (6), tomar **todos los pares** de puntos de la malla $\epsilon^2$ y ampliar el intervalo entre ellos una celda por lado. La unión sigue siendo polinómica. La reflexión acota cada oscilación por $K$ veces la raíz de la longitud, luego para puntos arbitrarios separados por $r$ sirve $K\sqrt{r+\epsilon^2}$. Sobre $Y(u)$ se usa el incremento de $C$ y sobre $Y(v)$ el de $H$. Con $r=\epsilon^2 z$ la cota del exceso queda
$$
       \epsilon\left(K-z^2+K\sqrt{1+z}+\epsilon z\right).
$$
Su máximo es $\epsilon$ por un polilogaritmo y para $r\ge1$ se puede exigir que sea $\le-2\delta$. Esto último justifica los pares entre series distintas. Si una punta es libre, su altura $Y$ es $\le t-\delta$. La diagonal da la otra desigualdad de (6).

En el evento bueno, imponer la primera y última celda libres y el ensayo de una hoja equivale, tras descontar el caso todo libre, a integrar en
$$
       \max(M_\theta,Y_\partial+\delta)\le t<Y_*+\delta .
$$
En efecto el extremo izquierdo ya implica $t\ge Y_*-\delta$ y $t\ge\delta$. El superior es al menos el inferior. Fuera del evento bueno se acota la integral original por $2\delta$ y la expresión sustitutiva por las normas de los movimientos y de la hoja en el cuadrado. Los segundos momentos tienen crecimiento polinómico por (4) y la parábola determinista. Cauchy–Schwarz permite todo orden de error fijando primero $L$ y luego el exponente de fallo. Para retirar la restricción de borde se condiciona en $Y|_{[0,1]}$ y se usa que el máximo desde 1, relativo a $Y(1)$, tiene densidad $\le C/\sqrt{n-1}$. En el otro borde vale el mismo argumento para $Y(n-\cdot)-Y(n)$. Así
$$
      \Pr\{Y_\partial\ge Y_*-D\}\le C(D+1)/\sqrt n
$$
para todo $D\ge0$, incluso creciente. Sobre (6) la pérdida al retirar el borde está acotada y sólo se da en ese evento con $D$ fijo. Queda (5).

Por el [Lema 9.1 de DOV, p. 46](https://arxiv.org/pdf/1812.00309#page=46), con $c=\epsilon\theta$, la traslación de la salida es $s=\epsilon^3\theta$ y el término constante es $+\epsilon^3\theta^2$ en el máximo. La ley del proceso $C(v'-s)-C(-s)$ es la requerida por incrementos estacionarios en dos lados. La constante extraída puede estar correlacionada con el máximo restante, pero tiene media cero. Este argumento es para la esperanza.

Ambos dominios de salida contienen $[1,n-1]$ para $n$ grande. Si difieren los máximos, una punta ganada o perdida está en los intervalos de borde ampliados. En el evento de oscilaciones $\le K$ allí y con (6) en el intervalo ampliado, la diagonal común alcanza $Y_*-K-\delta/4$ como mínimo. Los candidatos exclusivos están a lo sumo en $Y_\partial+K+\delta/4$. La pérdida es entonces $O(K+1)$ y requiere $Y_\partial\ge Y_*-2K-2$. Resulta un costo $O((K+1)^2/\sqrt n)$ más el error arbitrario, admisible al renombrar el polilogaritmo. La elección $L>2R+2$ da (7) con el signo y el factor dos de (3).

La cota holomorfa de (2) controla las derivadas tercera y cuarta sin pérdida. Los cocientes centrados de paso $h=\epsilon^{R+1}$ con error de función $O(\epsilon^{4R+6})$ cuestan a lo sumo $O(h^2+\epsilon^{4R+6}/h^2)$. Esto prueba (8) y funciona en cualquier centro real de módulo $\le1/4$.

## 4. Monotonía y ajuste tal como están escritos

Todos los sumandos son positivos o nulos para inclinación real y no crecientes en la traslación vertical. En la serie única de duración uno la condición en $x$ es $x\ge U+a-\delta$ dentro de
$$
   [m-2\delta,m)\cap[0,\infty)\cap[-B(1),\infty).
$$
En el evento de §5 de [36] los dos umbrales están en $[m-11\delta/8,m-5\delta/8]$, con $x(x+B(1))$ acotado inferiormente por una constante positiva. La condición sobre $m,B(1)$ tiene probabilidad fija positiva. Para la hoja, el máximo $U$ difiere de $m$ a lo sumo en $\delta/8$ con probabilidad que tiende a uno, uniformemente en $|\theta|\le1/4$. Para la otra ley, fijados $B,W$, se aplican las dos diferencias finitas de [29, (4)](29_varias_sustituciones.md) con margen $\delta/8$ a las dos colas en $m\pm\delta/4$. El error adicional conjunto es $\le32d_1/\delta$, con $d_l$ la distancia de pruebas del lado izquierdo de [34, (1)]. Se pueden usar colas estrictas para el fallo, aun con átomos de $U$. Así se conserva probabilidad uniformemente positiva. La longitud de la porción eliminada es $a_2-a_1$. Esto verifica (9).

Una lista suficiente en §6 de [36] es $l\le l_1=\lceil6\log(1/\epsilon)\rceil$ con $d_l(Q,J^\epsilon)\le\epsilon^{12}$. Intercalar un sistema idéntico a $Q$ hasta $l_1$ y a $J^\epsilon$ después. En la comparación con la hoja se aplica [34, (3)] con $\alpha=0$. En la comparación con $Q$ la primera cota de esa fórmula da error $O(e^{-2l_1})$ en la suma de las diferencias en norma. La identidad de §1 y Cauchy prueban el control de las derivadas que se usa allí.

En el argumento del texto basta $d\le c_D\epsilon^6$ con $c_D$ pequeño. El cambio de curvatura en $|s|\le Dd/\epsilon^3$ es $\le C Dd/\epsilon^3$, y el término cuadrático se paga con $C D^2 d^2/\epsilon^6\le d/2$. El término lineal cuesta $\le 2D\epsilon^7d$. Se elige $D$ grande según constantes previas, después $\epsilon$ pequeño y al final $c_D$ pequeño. El valor $a(s)$ existe dentro de $[-\delta/8,\delta/8]$ por (9), es único y continuo. La función para el segundo ajuste evalúa la derivada **parcial** en inclinación en ese nivel. El error vertical de esa derivada es $\le C|a(s)|$ por (2) y Cauchy. El cambio de signo se obtiene tal como en la nota. Para $b=-2s$ se tiene $\mathcal C_{Q^*}(\zeta)=\mathcal C_{Q+a}(\zeta+s)$ en un entorno de cero, lo cual da ambas igualdades, incluida la de derivadas.

Al aplicar luego [34] hay que actualizar la distancia. En general
$$
         d_l(P,Q^*)\le d e^{\alpha l}+|a|+l|b|.
$$
Para $\alpha>0$ se absorbe con $C_\alpha\epsilon^{-3}d e^{\alpha l}$. Si $\alpha=0$, se puede usar exponente positivo con la elección correspondiente de $\delta$, o conservar el crecimiento lineal en $l$ en la prueba de [34, (3)]. Para alcance $\rho$ del núcleo ajustado se reemplaza $l|b|$ por $\rho|b|$. Las restricciones de amplitud de [35] requieren margen para este cambio.

## 5. Mejora local propuesta, con unicidad y estabilidad

El cálculo de (7) se conserva al añadir una traslación vertical constante en cada serie. Más precisamente, uniformemente para $|a|\le\delta/8$ y $|\theta|\le1/2$,
$$
 \mathcal C_{J^\epsilon+a}(\theta)
   =\mathcal C_{J^\epsilon}(0)-2a-2\epsilon^3\theta^2
       +O_R(\epsilon^R).                                             \tag{A}
$$
En la comparación de §3 se reemplaza $M_\theta$ por $M_\theta+a$. La tolerancia de $\delta/4$ pasa a $3\delta/8$ y para $r\ge1$ se parte de $-2\delta$. Siguen siendo válidas todas las comparaciones con $t$, incluida la retirada de los bordes. El aumento del máximo es exactamente $a$ para una sola hoja. La constante implícita es uniforme. Las dos primeras derivadas en $\theta$ de (A) tienen el mismo control en $|\theta|\le1/4$ por los cocientes de §3. No se deriva en $a$.

Fijados $\alpha,\delta$ como en [36], existen constantes positivas $r,\tau,c_1$ independientes de $\epsilon$ pequeño con la siguiente propiedad. Bastan
$$
 \begin{split}
       l_0&=\lceil 2\log(1/\epsilon)\rceil,\qquad
       d_l(Q,J^\epsilon)\le\tau\epsilon^3\quad(1\le l\le l_0),\\
       d_l(P,Q)&\le d e^{\alpha l}\quad(l\ge1),\qquad d\le c_1\epsilon^3 .
 \end{split}                                                         \tag{B}
$$
La conclusión de (10) vale con solución única en $|a|\le\delta/8$, $|b|\le2r$. En particular se mejora el radio suficiente $O(\epsilon^6)$ de §4 a $O(\epsilon^3)$.

En efecto, poner $q(a,s)=\mathcal C_{Q+a}(s)$. Intercalar como en §4 una ley con sólo las primeras $l_0$ duraciones cambiadas, trasladando ambas leyes por el mismo $a$. La distancia de pruebas es invariante por ese traslado, que se absorbe en el umbral. El error de las derivadas es $\le C(\tau\epsilon^3+e^{-2l_0})$ con $e^{-2l_0}\le\epsilon^4$. Por (A), para cualquier $\gamma>0$ pequeño fijado de antemano, eligiendo $\tau$ y luego $\epsilon$ suficientemente pequeños, se tiene
$$
      |q_s(a,s)+4\epsilon^3s|\le\gamma\epsilon^3,\qquad
      -5\epsilon^3\le q_{ss}(a,s)\le-3\epsilon^3
                 \quad (|a|\le\delta/8,\ |s|\le1/4).
$$
Sea $K_0$ una constante de Lipschitz para $q_s$ en $a$ y para las comparaciones de (2) con sus primeras derivadas. Tomar $\gamma,r>0$ de modo que $r\le1/4$ y $K_0(4r+\gamma)\le c_0$ con $c_0$ de (9). Para $|s|\le r$ se tiene
$$
     |q(0,s)-\mathcal C_P(0)|
         \le K_0 d+(4r+\gamma)\epsilon^3 r<c_0\delta/8 .
$$
Existe entonces un único $A(s)$ en el intervalo vertical con $q(A(s),s)=\mathcal C_P(0)$. Aplicando (9) en un mismo $s$ y la cota de $q_s$ con $a$ fijo,
$$
       |A(0)|\le K_0d/c_0,\qquad
        \operatorname{Lip} A\le (4r+\gamma)\epsilon^3/c_0 .
$$
Para $g(s)=q_s(A(s),s)-\mathcal C'_P(0)$, cada pendiente secante está entre $-6\epsilon^3$ y $-2\epsilon^3$. Basta variar primero $s$ con $a$ fijo y luego $a$, operación cuyo aporte a la pendiente es $\le K_0\operatorname{Lip}A\le\epsilon^3$ en módulo. Como $|g(0)|\le K_1d$ con $K_1$ fijo, tomar $K_1c_1<2r$ da un único cero $s_*$ y $|s_*|\le K_1d/(2\epsilon^3)$. Luego $|A(s_*)|\le C d$, $b=-2s_*$, como se quería.

Para dos pares que cumplen (B) con el mismo $\epsilon$ y las mismas constantes, definir
$$
      D_{12}=\sup_{l\ge1} e^{-\alpha l}
          \max\{d_l(P_1,P_2),d_l(Q_1,Q_2)\}.
$$
Si es finito, (2), (9) y la invariancia de la distancia por traslado común dan primero $\|A_1-A_2\|_\infty\le C D_{12}$, y entonces $\|g_1-g_2\|_\infty\le C D_{12}$. Las pendientes secantes de $g_i$ y la cota de $\operatorname{Lip}A_i$ implican
$$
            |a_1-a_2|+\epsilon^3|b_1-b_2|\le C D_{12}.                \tag{C}
$$
Esto permite comparar calibraciones cercanas sin elegir ramas de soluciones ni exigir una densidad de la ley del núcleo.

## 6. Obstrucción para el recorte y una reparación del ajuste

Sea $Q$ de alcance $\rho<1$ con $\sup D\le\delta/8$ como en [35]. Entonces $d_1(Q,J^\epsilon)=\infty$ a cada $\epsilon>0$ fijo. En $[0,1]$ tomar $f(u)=-M u$, $g(v)=-M(1-v)$ y $t=-M(1-\rho)/2$. Bajo $Q$ el máximo es $\le\delta/8-M(1-\rho)$ y la prueba vale cero para $M$ grande. Bajo la hoja se admite el par $(0,1)$, así que el valor esperado de la prueba es $\ge\mathbb E\mathcal S_\epsilon(0,1)+M(1-\rho)/2$ y diverge. Esto impide encadenar directamente las hipótesis de [35, §1] con las de [36, §6] para el mismo $Q$. No afecta al enunciado de [36].

**Referencia recortada.** Para el ajuste se puede sustituir en la primera línea de (B) a $J^\epsilon$ por la ley $\widehat J^\epsilon$ obtenida de la hoja suprimiendo $|u-v|>\rho$, aplicando el techo $\delta/16$ en los pares conservados y el piso $-\delta/16$ sólo en la diagonal. Basta
$$
                \epsilon^2\log^2(1/\epsilon)\le\rho<1 .
$$
Las leyes de series de esta referencia se usan por separado y cumplen las condiciones de medibilidad e integrabilidad de [34, §1]. El máximo se calcula en la banda compacta con el techo y se compara con el máximo de la corrección en la diagonal.

Para verificar la sustitución, acoplar la hoja y su recorte, independientes de $B,W$ sin deriva. En longitud $l\le l_0$ sean $U,\widehat U$ los máximos con perfiles $(-B+W)/2,(-B-W)/2$. Se tiene
$$
             \Pr\{U\ne\widehat U\}\le C_A\epsilon^A
                      \qquad\text{para todo } A>0.
$$
En efecto (4) deja inactivos el techo y el piso salvo fallo de ese orden. El cálculo de §3 con $\theta=0$ da, para $z\ge\log^2(1/\epsilon)$, exceso a lo sumo $-\epsilon z^2/2$ sobre cualquiera de las dos alturas diagonales brownianas. Aquí se puede tomar $K=C_A(1+\log(1/\epsilon))^2$ tanto para la hoja como para las oscilaciones. El valor sobre la diagonal con hoja está a distancia $\le K\epsilon$ de la altura browniana. Por ello ningún par suprimido puede maximizar. Todo es uniforme hasta $l_0$.

En la definición de las medidas de contacto, si los máximos coinciden, los dos indicadores coinciden para todo $x$ y todo traslado común $a$. Para $|\zeta|\le1$, la norma de la diferencia de operadores de duración $l$ está acotada por
$$
  2\delta\,\mathbb E\left[
       e^{M_1+M_2+|W(l)|+2l}{\bf1}_{\{U\ne\widehat U\}}\right]
     \le C e^{6l}\Pr\{U\ne\widehat U\}^{1/2},
$$
donde $M_1=-\min_{[0,1]} B$ y $M_2=B(l)-\min_{[l-1,l]}B$. Son las cotas sobre las puntas en [34, §1], con momentos exponenciales uniformes. Se usaron independencia de $B,W$, Cauchy–Schwarz y $\mathbb E e^{2|W(l)|}\le2e^{8l}$. La suma hasta $l_0$ pierde sólo $O(\epsilon^{-12})$, pagable con cualquier potencia. Las duraciones mayores cuestan $O(e^{-2l_0})$ como en §5. Así se conservan las dos cotas de derivadas para $q$, por (A), Cauchy y el mismo argumento con la lista finita. Para (9), en duración uno la probabilidad de discrepancia de los máximos sigue siendo arbitrariamente pequeña con deriva $4\theta$ por cambio de medida gaussiano. Luego se transfieren las dos colas de $\widehat J^\epsilon$ a $Q$ como en §4. Esto completa la reparación y mantiene (C).

Este último argumento sólo trata la referencia para calibrar. El recorte de la hoja así definido no garantiza independencia exacta entre cuadrados alejados. La comparación signada de un núcleo completo con productos de series a costo proporcional a $d$, objeto de [37, §1](37_plan_distancias.md), y las hipótesis sobre las leyes concretas de OSBD quedan fuera del resultado.

