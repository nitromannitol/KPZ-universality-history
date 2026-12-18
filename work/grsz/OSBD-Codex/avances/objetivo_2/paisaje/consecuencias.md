# De la identificación a las leyes de altura y de caminos

Se usa (Paisaje) de [OSBD](osbd.md), por tanto se mantiene (CU). Los factores $\sigma,\tau$ son los de esa nota. Se permite cualquier sucesión $\rho=\rho_T\in K\Subset I$, con $c=v'(\rho)$, incluso al variar el entero observado para elegir la dirección exacta $(k-1)/T$. Escribimos $\mathcal L$ para un único paisaje dirigido y $\mathcal A_2$ para el proceso Airy$_2$ en la convención de [MQR, ecuación (4.14)](https://arxiv.org/pdf/1701.00018). Todas las convergencias de campos mencionadas son locales uniformes en distribución tras interpolación, en compactos internos de los tiempos especificados.

## 1. Semilla, forma y varianza puntual

En el tiempo $T$ y con $n=\lfloor cT+\tau T^{2/3}y\rfloor$, como procesos en $y$,
$$
 \begin{aligned}
 \frac{H^+(T,n)+\rho n-Tv(\rho)}{\sigma T^{1/3}}
       &\Longrightarrow \mathcal A_2(y)-y^2,\\
 \frac{H^+(T,n)-Tg(n/T)}{\sigma T^{1/3}}
       &\Longrightarrow \mathcal A_2(y).
 \end{aligned}
 \tag{Airy}
$$
La primera convergencia es la sección $(0,0;y,1)$ de (Paisaje), usando la ley de esa sección de [MQR](https://arxiv.org/pdf/1701.00018). La segunda sigue de $g'(c)=-\rho$, $g''(c)=-1/v''(\rho)$ y $\tau^2=2\sigma v''(\rho)$, por [curvatura](../curvatura.md). La continuidad de la segunda derivada da el resto uniforme. La versión a varias duraciones $Tt$, $t>0$, con el centrado por la tangente y el denominador fijo $\sigma T^{1/3}$, tiene límite conjunto $\mathcal L(0,0;y,t)$.

En particular, si $c=(k-1)/T\in v'(K)$ y $\rho=(v')^{-1}(c)$,
$$
       \frac{H^+(T,k-1)-Tg(c)}{\sigma T^{1/3}}
                   \Longrightarrow \mathrm{TW}_{\rm GUE}.
 \tag{GUE}
$$
El mismo resultado vale con $c$ prefijado y $k-1=\lfloor cT\rfloor$, y con $H$ condicionado a acceso. La marginal puntual se identifica por [DOV, §§2 y 10](https://arxiv.org/pdf/1812.00309). Para cada orden finito hay convergencia de momentos conjuntos de listas puntuales en (Airy) y (GUE). En efecto, la cota superior de momentos centrados usa (PresionFinal) y la inferior [F, (Pu)](../../../notas/F/OSBD_Bernstein_apertura.md), como en [anticoncentración §1](../anticoncentracion.md). Los fallos de acceso tienen probabilidad exponencialmente pequeña en los compactos interiores y $H^+$ vale cero allí. En particular,
$$
 \begin{aligned}
  \mathbb E H^+(T,k-1)&=Tg(c)+\sigma T^{1/3}\mathbb E\mathrm{TW}_{\rm GUE}+o_K(T^{1/3}),\\
  \operatorname{Var}H^+(T,k-1)&=\sigma^2 T^{2/3}\operatorname{Var}\mathrm{TW}_{\rm GUE}+o_K(T^{2/3})
 \end{aligned}
$$
en la dirección exacta. A nivel de distribuciones la uniformidad incluye uniformidad en el umbral en (GUE), por continuidad de la función de distribución y compacidad de las pendientes.

## 2. Evoluciones desde perfiles iniciales en la misma realización

En el corte inicial cero, para $x_i=i/(\tau T^{2/3})$ tomamos las entradas
$$
                f_T(x_i)=\frac{h_i(0)+\rho i}{\sigma T^{1/3}}
$$
con interpolación lineal. Se suponen reales. Se admite una lista finita conjuntamente independiente de los relojes futuros y con convergencia conjunta a perfiles continuos $f$ en $C_{\rm loc}$. Pedimos además
$$
             f_T(x_i)\le C |x_i|+Z_T\quad\text{para todo }i
 \tag{Lineal}
$$
para $C$ determinista y $Z_T$ ajustado. Entonces conjuntamente con la restricción de (Paisaje) a $0\le s<t$ se tiene para $t>0$, $j=\lfloor cTt+\tau T^{2/3} y\rfloor$,
$$
 \frac{h_j(Tt)+\rho j-Tt v(\rho)}{\sigma T^{1/3}}
             \Longrightarrow
    \mathfrak h_f(t,y)=\sup_x\{f(x)+\mathcal L(x,0;y,t)\}.
 \tag{Perfiles}
$$
El paisaje futuro es independiente de la lista de entradas y común a todas. Para incluir un pasado independiente se puede completar el ambiente con relojes nuevos a tiempos negativos, independientes de la lista y del futuro. Si el perfil se construye con el pasado original, no se hace esa afirmación sobre él. Se pueden agregar entradas de soporte finito no vacío. Para cada punto prefijado $(x,a)$ del dato reescalado se toma $i=\lfloor\tau T^{2/3}x\rfloor$ y $h_i(0)=-\rho i+\sigma T^{1/3}a+o(T^{1/3})$. Se conserva $-\infty$ fuera del soporte y en las conexiones inaccesibles dentro del máximo.

**Recorte uniforme.** Fijemos $|y|\le A$, $d\le t\le D$ con $d>0$. Hay una variable $W_T$ con momentos de todo orden acotados uniformemente en $T$ grande tal que para todo $i$ y todos esos $t,y$,
$$
  \frac{H_{0,Tt}(i,j)+\rho(j-i)-Tt v(\rho)}{\sigma T^{1/3}}
                   \le W_T-(C+1)|x_i|.
 \tag{Libre}
$$
Aplicamos (Trayecto) de [coronas §1](../coronas.md) en la losa de longitud $DT$, con las pendientes $\rho+\lambda$ para $\lambda=\pm a T^{-1/3}$. En esos marcos los destinos están a distancia $O_{A,D,a,K}(T^{2/3})$ de su característica respectiva por (CU). Se usa sólo el término positivo de (Trayecto). Para volver al centrado original se agrega $[Tt(v(\rho+\lambda)-v(\rho))-\lambda(j-i)]/(\sigma T^{1/3})$, a lo sumo $C_{A,D,a,K}-a\tau |x_i|/\sigma$ tomando el signo opuesto al de $i$. Se fija $a$ suficientemente grande. Esto da (Libre), con valor $-\infty$ sin acceso.

En la fila $i=0$ hay un candidato cuyo ínfimo en el compacto es ajustado inferiormente, por (Paisaje), acceso simultáneo y ajuste de $f_T(0)$. Por (Lineal) y (Libre), se puede recortar entonces el máximo a un compacto inicial determinista, con fallo arbitrariamente pequeño uniformemente en la lista. La misma prueba localiza todos los candidatos a una distancia vertical reescalada acotada del máximo. En el límite $f$ tiene una envolvente de la misma forma, como se ve extrayendo conjuntamente $Z_T$. La cota parabólica del paisaje en el infinito, uniforme para los tiempos y destinos de ese compacto, se obtiene de [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309) aplicándola en cajas de radio entero $l$ creciente con umbral $l^{1/4}$ y sumando las excepciones. Luego se puede recortar también el máximo límite. En compactos, la continuidad del máximo, la convergencia conjunta de las entradas y del ambiente, y la densidad de las mallas prueban (Perfiles). En particular las expresiones discretas originales se aproximan localmente por las mismas operaciones con las interpolaciones continuas de los núcleos.

Dos casos especiales son los siguientes.

* Para $h_i(0)=-\rho i$ o un redondeo de error uniformemente acotado, $f=0$. El límite en $t=1$ es $2^{1/3}\mathcal A_1(2^{-2/3}y)$ por [MQR, (4.15)](https://arxiv.org/pdf/1701.00018). En cero tiene distribución $F_{\rm GOE}(4^{1/3}s)$ en el umbral $s$, pues es el supremo de $\mathcal A_2(x)-x^2$ por la sección de origen variable del paisaje y la [fórmula de Johansson, expuesta en Quastel y Remenik](https://arxiv.org/pdf/1111.2565). La entrada horizontal en las alturas originales corresponde a $\rho=0$ si está en $I$.
* Para $\mu_\rho$ ordinaria en la recta, con ancla $h_0(0)=0$, se tiene $f=\beta$ por (IB). En (Lineal) se puede usar $C=1$ y $Z_T$ con todos los momentos uniformes por (EspP), aplicando el máximo de los incrementos en ventanas diádicas como en [curvatura §2](../curvatura.md). En $t=1,y=0$ resulta
$$
   \mathfrak h_\beta(1,0)
    \ \overset{\rm ley}=\sup_x(\sqrt2 B(x)+\mathcal A_2(x)-x^2)
    \ \overset{\rm ley}=\mathrm{BR}
 \tag{BR}
$$
   con procesos independientes en el supremo y la ley de Baik–Rains por [Chhita, Ferrari y Spohn, corolario 2.3](https://arxiv.org/pdf/1611.06690). Para la sección de origen variable se puede usar [MQR, ejemplo 4.17](https://arxiv.org/pdf/1701.00018), o la inversión de DOV, lema 10.2, reflejando $x$ en todo el supremo.

En ambos casos convergen los momentos de cualquier orden fijo en listas finitas de puntos. Para el equilibrio se usa (Transporte) y (EspP) como en [OSBD §3](osbd.md). Para la entrada afín con posible redondeo, (Libre) controla por arriba, y por abajo se usa el puente desde cero con [F, (Pu)] donde hay acceso. Si falla ese acceso se usa el candidato vertical desde $j$, que pierde a lo sumo $O(T^{2/3})$ en unidades de altura reescalada en ese evento exponencialmente raro.

## 3. Origen estacionario y covarianzas

Sea $\mathcal Z$ el punto de máximo del proceso en (BR). Es casi seguramente único. Para dos intervalos compactos disjuntos separados por una distancia positiva, condicionar en la otra función, $\mathcal A_2(x)-x^2$, y en los incrementos de $\beta$ interiores a ambos intervalos deja la diferencia de sus máximos con una componente gaussiana independiente de varianza positiva del hueco. El ancla desaparece en la diferencia. Se concluye por una lista numerable de intervalos racionales y existencia de máximo. La parábola, los momentos en cuadrados y los máximos brownianos dan momentos de todo orden de $\mathcal Z$. Su ley es simétrica por reflexión del proceso Airy$_2$, o por [MQR, teorema 4.5(v) y (4.14)](https://arxiv.org/pdf/1701.00018).

Sea $I_0$ el origen de cualquier óptimo estacionario para el destino $\lfloor cT\rfloor$. Entonces
$$
                   I_0/(\tau T^{2/3})\Longrightarrow\mathcal Z .
$$
Se usa el recorte de §2 y la unicidad casi segura del máximo límite. La ley de la sección de origen variable es la de $\mathcal A_2(x)-x^2$, por inversión y reflexión. Convergen los momentos por (OriM) de [G](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) o por (Libre), (Lineal) y los momentos del candidato óptimo. Para cualquier punto fijo $(t,y)$, $t>0$, el origen reescalado converge en ley a $y+t^{2/3}\mathcal Z$ por traslación, estacionariedad de incrementos y escala.

Por [corrientes §3, (OrigenVar)](../corrientes.md), poniendo allí $n=\lceil (Tt)^{2/3}\rceil$ y el corrimiento entero igual a $\lfloor cTt+\tau T^{2/3}y\rfloor-\lfloor cTt\rfloor$, y usando $\chi\tau/\sigma^2=2$, se obtiene
$$
       \mathcal V(t,y):=\operatorname{Var}\mathfrak h_\beta(t,y)
                =2\,\mathbb E|y+t^{2/3}\mathcal Z|,
                    \qquad t\ge0.
 \tag{Variograma}
$$
Para $t=0$ se entiende la entrada. En particular $\operatorname{Var}\mathrm{BR}=2\mathbb E|\mathcal Z|$. En sentido de distribuciones en $y$, $\partial_y^2\mathcal V$ es cuatro veces la ley de $-t^{2/3}\mathcal Z$.

Para $0\le s\le t$,
$$
  \operatorname{Cov}(\mathfrak h_\beta(s,x),\mathfrak h_\beta(t,y))
  =\tfrac12\big[\mathcal V(s,x)+\mathcal V(t,y)-
                                     \mathcal V(t-s,y-x)\big].
$$
En efecto, al restar el valor en el primer punto, reanclar y trasladar, la entrada en ese tiempo tiene la ley de $\beta$ y es independiente del ambiente futuro. Para $t=s$ basta la estacionariedad de los incrementos. La fórmula vale también como límite de las covarianzas de OSBD normalizadas por $\sigma^2 T^{2/3}$. En la característica el resultado es $\tfrac12\operatorname{Var}(\mathrm{BR})(s^{2/3}+t^{2/3}-(t-s)^{2/3})$. La gaussianidad espacial de la ley anclada no se ha extendido al proceso temporal.

## 4. Trayectorias óptimas y casi óptimas

Fijemos extremos deterministas $(x,s),(y,t)$, $s<t$, en las coordenadas de (Paisaje). Sean $\pi_T$ trayectorias de OSBD entre las correspondientes filas tales que su pérdida respecto del premio óptimo, dividida por $\sigma T^{1/3}$, tienda a cero en probabilidad. En falta de acceso, de probabilidad tendiente a cero, se interpola linealmente entre los extremos. Cualquier otra elección auxiliar medible da el mismo límite en ley. Para $s\le u\le t$ escribimos
$$
                 z_T(u)=\frac{\pi_T(Tu)-cTu}{\tau T^{2/3}}.
$$
Se tiene, conjuntamente con (Paisaje),
$$
                     z_T\Longrightarrow \Pi_{x,s;y,t}
 \tag{Geodesica}
$$
en norma uniforme tras interpolación, donde $\Pi$ es la geodésica entre esos puntos del mismo paisaje. Se permite cualquier selección medible y una lista finita de pares. En particular para dos selecciones de los mismos extremos su distancia uniforme reescalada tiende a cero en probabilidad.

**Ajuste.** En el evento de acceso se aplican las estimaciones de premios que siguen. A la trayectoria se le suma el mismo centrado afín que al premio en (Paisaje). Su premio en unidades de altura reescalada está acotado inferiormente por $-M_T$ con $M_T\ge1$ ajustado. (Trayecto) de [coronas §1](../coronas.md) en toda la losa acota entonces por otra variable ajustada el diámetro de $z_T$. El centro del sistema transversal de esa nota se toma en la fila inicial, con un corrimiento reescalado acotado respecto del marco de aquí. En un subintervalo $[u,v]\subset[s,t]$ se acotan por arriba los dos tramos complementarios mediante el término positivo de (Trayecto), usando sus extremos ya acotados. El premio centrado en el subintervalo queda así acotado inferiormente por el negativo de una variable ajustada común. Aplicando ahora también la penalización de (Trayecto) en él, hay $B_T$ ajustado tal que
$$
              \operatorname{osc}_{[u,v]} z_T
                 \le B_T (v-u+1/T)^{1/3}
$$
simultáneamente para todos esos intervalos, con constantes que pueden depender de los extremos fijos. Por ello la interpolación en una malla determinista de paso a lo sumo $1/T$ da una familia ajustada y a distancia uniforme tendiente a cero en probabilidad de la trayectoria reescalada.

**Identificación.** En cualquier partición fija del intervalo la suma de los premios óptimos entre posiciones sucesivas del camino está entre el premio del camino y el óptimo total. El centrado se suma exactamente. Pasando a cualquier límite conjunto de los campos y los caminos, la continuidad de la evaluación, la aproximación uniforme en compactos y el ajuste de las posiciones dan igualdad de la suma con $\mathcal L(x,s;y,t)$. Esto vale simultáneamente en una colección densa numerable de particiones y por continuidad en todas. La trayectoria límite es entonces una geodésica en el sentido de [DOV, §12](https://arxiv.org/pdf/1812.00309), única casi seguramente para cada par determinista por su teorema 1.7. Así se determina la ley conjunta en (Geodesica). Se puede elegir la geodésica mediblemente por la unicidad en el espacio de caminos continuos, o recuperarla en una malla densa por los maximizadores intermedios. La convergencia para dos selecciones se sigue aplicando la misma prueba conjuntamente y usando la unicidad sólo en esa lista finita.

Las conclusiones de §§1–4 son para las direcciones cubiertas por (CU). Ninguna deduce esa hipótesis de la identificación del límite.
