# Revisión adversarial del paso del equilibrio al paisaje dirigido

14 de diciembre de 2026 · Santiago de Chile

**Dictamen favorable bajo (CU) y los resultados del tomo I.** La cadena de los capítulos 27–31 del [tomo II](../../avances/objetivo_2/manuscrito_paisaje.md) identifica la ley del campo de cuatro argumentos. Revisé también las consecuencias inmediatas del capítulo 32. No encontré objeciones sustantivas pendientes en esa cadena. Los puntos más sensibles son la igualdad exacta con las corrientes auxiliares, la separación de los datos al elegir una lectura adaptativa, las cuatro traslaciones de las barreras y el desplazamiento aleatorio de altura en el adjunto. Detallo abajo por qué los argumentos alcanzan y qué precisiones conviene conservar en la edición.

## 1. Alcance, fuentes y supuestos

Comparé los capítulos 27–32 con [interfaces](../../avances/objetivo_2/paisaje/interfaces.md), [barreras](../../avances/objetivo_2/paisaje/barreras.md), [identificación](../../avances/objetivo_2/paisaje/identificacion.md), [referencia](../../avances/objetivo_2/paisaje/referencia.md), [OSBD](../../avances/objetivo_2/paisaje/osbd.md) y [consecuencias](../../avances/objetivo_2/paisaje/consecuencias.md). Quitando el número y nivel de los títulos, las líneas de navegación y los destinos de los enlaces, coinciden los seis textos. Rehice las deducciones, contrasté los [dictámenes previos, §§1–4 y 14](../../avances/objetivo_2/paisaje/revision.md) y cotejé los enunciados externos citados más abajo. El [programa inicial](../../avances/objetivo_2/paisaje/programa.md) es histórico. En particular la primera barrera que se propaga en el argumento definitivo lleva una traspuesta.

Se trabaja en la recta entera, con relojes bilaterales de Poisson. El equilibrio $\mu_\rho$ es el ordinario en tiempo y sitio deterministas, con $\eta_i=h_{i-1}-h_i$ y ancla en cero al iniciar la losa. Se lo toma independiente de los relojes del futuro de ese corte. La medida $\mu$ de la prueba continua es distinta, un browniano bilateral de varianza 2 más Lebesgue en la altura. Ninguna de estas leyes es una ley de Palm.

Supongo (CU) en el intervalo abierto $I$, $\rho=\rho_T\in K\Subset I$ y $c=v'(\rho)$. Se eligen ampliaciones compactas antes de variar la pendiente. Uso los siguientes resultados en el alcance de sus enunciados.

| Dependencia | Uso en el tomo II |
| --- | --- |
| [Objetivo 1, §84](../../avances/prueba_objetivo.md), (PresionFinal), y [F, §§2 y 5](../../notas/F/OSBD_Bernstein_apertura.md) | Cota superior cúbica, momentos de los puentes, momentos del máximo lineal y de las sumas espaciales |
| [G, §§2.3–2.5 y 14.1–14.3](../../notas/G/OSBD_RepQ_mejora_polinomica.md) y [I.2, §2](../../avances/objetivo_2/consecuencias.md) | Acceso sobre compactos, ajuste, aproximación uniforme, composición e independencia de las losas |
| [I.1, §5.2](../../avances/objetivo_2/varianza.md), [I.6, §§1–2](../../avances/objetivo_2/anticoncentracion.md) e [I.11, §1](../../avances/objetivo_2/coronas.md) | (Transporte), (Tubo), (CeldaUna) y (Trayecto) |
| [I.19](../../avances/objetivo_2/browniano.md) e [I.22](../../avances/objetivo_2/curvatura.md) | (IB) bilateral con pendientes móviles, continuidad y positividad de $\chi$, desarrollo de segundo orden con resto uniforme |
| [I.26, §3](../../avances/objetivo_2/corrientes.md) | (OrigenVar), sólo para el variograma posterior a la identificación |

Los números romanos de esta tabla designan tomos. Las letras entre corchetes en las referencias designan las notas originales. Doy por establecidos los insumos del tomo I enunciados en la tabla. La [revisión de equilibrio](equilibrio.md) y la [revisión de la forma](forma.md) tratan las rutas previas. La presente auditoría mantiene (CU) como hipótesis. La extensión a todas las direcciones interiores usa además la verificación separada del tomo III. No hacen falta el valor exacto del coeficiente cúbico de I.23, una ley de semilla a niveles fijos, el horizonte estacionario ni los resultados cuantitativos posteriores. Tampoco se requiere suponer autosimilitud para un límite subsecuencial de OSBD.

## 2. Qué límite se extrae de OSBD

Pongo
$$
 \sigma^3=\frac{v''(\rho)\chi(\rho)^2}{2},\qquad
 \tau=\frac{2\sigma^2}{\chi(\rho)},\qquad
 \tau^2=2\sigma v''(\rho),\qquad
 \frac{\chi(\rho)\tau}{\sigma^2}=2 .
$$
Los factores y sus inversas están acotados uniformemente en cada ampliación interior. Para $s<t$ los extremos físicos son $i=\lfloor cTs+\tau T^{2/3}x\rfloor$ y $j=\lfloor cTt+\tau T^{2/3}y\rfloor$. El campo que se interpola es
$$
 A_T(x,s;y,t)=
 \frac{H^+_{Ts,Tt}(i,j)+\rho(j-i)-T(t-s)v(\rho)}{\sigma T^{1/3}} .
$$
Una conexión inviable aporta cero a $H^+$ y $-\infty$ al premio $H$ que se maximiza. Sólo en el evento de acceso simultáneo se intercambian esas versiones. La expresión con $H$ de la portada debe leerse con la convención de interpolación del capítulo 31.

### 2.1. Mallas, interpolación y cortes

En [G] (EscL) se toman $B=T^{1/3}$, $R=T^{2/3}$. Por (PresionFinal) se puede usar una ventana fija más amplia que el margen $d_0T^{-1/4000}$. El parámetro inferior $\epsilon/B$ y un coeficiente $M$ fijo suficientemente grande en [F] (SupPu) permiten trabajar hasta una duración $\tau_1 T$ dada, reduciendo $\epsilon$. En las losas de longitud $w\gtrsim T^{9/10}$ los árboles de [G] §2.3 llegan como mínimo a tiempos de orden $T^{9/20}$. El margen exigido por (Pu) en ellos es a lo sumo de orden $T^{-9/20000}$, menor que el disponible. Los cambios de pendiente para la comparación espacial, de orden $\delta^{-3/4}R/T$ con $\delta\ge T^{-1/10}$, caben también. Las escalas de altura y radio en la fracción $\delta$ son $\delta^{1/3}B$ y $\delta^{2/3}R$.

En la comparación de la última losa el desplazamiento adicional es del orden de $\delta^{1/4}R$ y la penalización de un desplazamiento excesivo es del orden de $\delta^{-1/2}B$. Los momentos de orden arbitrario de la ventana de la recta absorben las $O(\delta^{-2/3})$ subventanas y el exceso en las coronas más lejanas. Los dos comparadores quedan de lados opuestos al cruzarlos con el camino largo. El término por cambiar la pendiente en una distancia $\delta R$ es $\delta^{1/4}B$. La inversión del premio con nacimiento obligatorio controla el otro extremo espacial. La misma localización en la última losa y el módulo espacial a distancia $O(\delta^{1/4}R)$ dan el exponente temporal $1/16$. El nacimiento se impone antes del corte con excepción despreciable. Estos son los usos de (Todos), (SupTodos), (LinV) y (CerM) en [G] §14.1.

En cuatro coordenadas, (IncL) a orden $q>64$ da una serie sumable de máximos de incrementos en las mallas diádicas, con exponente $1/16-4/q>0$. Esto da momentos arbitrarios para el supremo de las **interpolaciones**. Para los valores intermedios hace falta el segundo paso de [G] §14.2. Con $\delta_*\asymp T^{-1/10}$ se encajan los intervalos entre uno de malla interior y otro exterior. Los conectores acortados por dentro hasta tiempos físicos enteros tienen error transversal $O(1+\delta_* R)$ y costo de tangencia $O(1+\delta_*B)$. A orden $Q$ el costo de unión de los déficits sobre las $O(T^4)$ parejas es
$$
 O\big(T^4(\delta_*^{1/3}/\delta_*^{1/4})^Q\big)
   =O(T^{4-Q/120}).
$$
Se elige $Q>480$ y se suma el fallo exponencial de acceso. Extender en los dos extremos manteniendo la fila sólo aumenta el premio sin centrar. Concatenar da a la vez acceso simultáneo y aproximación uniforme en probabilidad en cada compacto interior. Un mero redondeo de los tiempos perdería muchas filas.

La independencia se pasa al límite sobre listas finitas de evaluaciones **originales** de losas de interiores disjuntos. La interpolación de un extremo no tiene por qué ser independiente de la losa adyacente antes del límite. La continuidad y una lista densa numerable recuperan las restricciones completas. Cuando se traslada el tiempo por $h$ y el espacio por $z$, se trasladan también las filas por $\lfloor cTh+\tau T^{2/3}z\rfloor$. El residuo es de a lo sumo una fila por extremo y desaparece por el módulo anterior. Esto prueba estacionariedad para cada límite $A$.

Para el máximo en el punto intermedio, [G] §14.3 toma una quíntupla fija y localiza los óptimos antes de usar la igualdad discreta. En el límite el evento de diferencia estrictamente mayor que $\eta$ con el máximo en $[-D,D]$ es abierto. Portmanteau transfiere la cota superior de fallo y se hace crecer $D$. Para pasar de las quíntuplas racionales a todas, (ColL) cambia la pendiente para cada franja de índice entero $m$ fijado. Se usan $O((1+|m|)^2)$ celdas temporales y momentos de orden arbitrario para absorber la pérdida cuadrática. La suma es finita después del límite en $T$. Esto da un compacto de maximización común en cada compacto interior de las cinco variables.

**Comprobación independiente de esta última localización.** También basta la parte superior de (Trayecto) de I.11, obtenida de (CeldaUna) de I.6 por suma diádica. Para (CeldaUna) sólo se cambia la pendiente en $\pm s^{-1/3}$, se prolonga el ganador a un destino fijo con (Pu) y se usa (PresionFinal). Esa parte es previa a la identificación. En una caja temporal determinista de duración $C T$ que contiene los tres cortes, se centra el sistema transversal sobre la característica y se aplica (Trayecto) con el extremo exterior acotado de cada tramo. Para un sitio de corte $\ell$ se pone $z_\ell=(\ell-cTu)/(\tau T^{2/3})$. Cada premio centrado de tramo, en unidades $\sigma T^{1/3}$, es a lo sumo
$$
 Z_T-k |z_\ell|,
$$
con $k>0$ fijo de la caja y $Z_T$ de todos los momentos uniformes. En efecto el diámetro transversal domina la diferencia de las puntas y la duración relativa es acotada superiormente. Se permite $-\infty$ en el premio del tramo. El ínfimo del premio directo sobre la caja interior es ajustado inferiormente por el ajuste y acceso anteriores. De aquí sale un radio de corte ajustado común. En una representación de una extracción se incluyen $Z_T$ y los errores de aproximación sobre una exhaustión numerable de compactos. Pasando primero en sitios de corte que aproximan cada $z$ fijo, la misma cota lineal vale en el límite por densidad y continuidad. Así se vuelve a justificar el máximo simultáneo sin exigir cotas de aproximación uniforme sobre un dominio espacial infinito.

### 2.2. Losas de duración variable y parábola

Para cada $t>0$ fijo, a lo largo de la extracción del campo y de las pendientes, la losa
$$
 D_t(x;y)=t^{-1/3} A(t^{2/3}x,0;t^{2/3}y,t)
$$
es límite de una losa física de duración $S=tT$ con las mismas pendientes y las unidades de $S$. El paso $S\to\infty$ se hace para cada $t$ fijo. Los insumos que siguen tienen constantes independientes de la sucesión usada. Por tanto se obtienen constantes comunes para las leyes de todos los $D_t$, sin tomar un supremo aleatorio en $t$ ni interpolar una sucesión de duraciones microscópicas decrecientes junto con $T$.

En el cuadrado $x=a+x_0$, $y=b+y_0$, $0\le x_0,y_0\le1$, fijar $m=b-a$ antes de $S\to\infty$. La pendiente $\rho_*=\rho+d$ con $v'(\rho_*)=c+\tau m S^{-1/3}$ está en la ampliación fija para $S$ grande. Se tiene $d=\tau m S^{-1/3}/v''(\rho)+o(S^{-1/3})$ por (Curvatura). El cambio del centrado, del nuevo al original, es
$$
 \frac{S[v(\rho+d)-v(\rho)-cd]-d(j-i-cS)}
      {\sigma S^{1/3}}
       =m^2-2m(m+y_0-x_0)+o(1).
$$
Por traslación de las filas los extremos en las coordenadas nuevas están en un compacto común. La suma de $(x-y)^2$ deja sólo $(y_0-x_0)^2+o(1)$ además del campo recentrado. Basta aplicar el límite inferior de los momentos a las interpolaciones con ese centrado, usando la aproximación en probabilidad para identificar su ley límite. Se obtiene (Par) para todos los cuadrados con la **misma** constante. No se intercambia un supremo en $m$ con el resto de Taylor.

## 3. La entrada estacionaria y las copias de OSBD

### 3.1. La deriva y la media

Con $|u|\le1$ se toma la pendiente $\rho'=\rho-2u\sigma/(\tau S^{1/3})$. El signo se debe a $\eta_i=h_{i-1}-h_i$. En $x_i=i/(\tau S^{2/3})$ vale
$$
 \frac{h_i(0)+\rho i}{\sigma S^{1/3}}
   =\frac{h_i(0)+\rho' i}{\sigma S^{1/3}}+2u x_i.
$$
(IB) en la escala entera próxima a $\tau S^{2/3}$ da el límite $\beta+2u\,\mathrm{id}$, con $\beta$ bilateral de varianza 2, independiente del núcleo. Por estacionariedad de los gradientes, la lista de incrementos de la salida tiene el mismo límite, incluidas las dos ramas. Para identificar el valor absoluto de la salida hay que pasar el máximo con entrada infinita y controlar la media.

Para cada destino fijo $j=\lfloor cS+\tau S^{2/3}y\rfloor$ el desfase con la característica de $\rho'$ es $O((1+|y|)S^{2/3})$. (Transporte) y (EspP) dan momentos uniformes de todo orden para la altura centrada y reescalada $V_S(y)$. Para excluir $|x_i|>L$, el máximo libre a la pendiente $\rho+\lambda$ con $\lambda=-\operatorname{sgn}(i) C S^{-1/3}$ domina el premio tras pagar
$$
 \frac{S[v(\rho+\lambda)-v(\rho)]-\lambda(j-i)}
      {\sigma S^{1/3}}
 \le C_{K,C,y}-6|x_i|
$$
al elegir $C$ grande. Son sólo dos máximos libres. Sus partes positivas centradas tienen cola exponencial uniforme por supermultiplicatividad y (PresionFinal). En las coronas $2^jL<|x_i|\le2^{j+1}L$ la norma de orden $p>2$ del máximo de la parte centrada de la entrada es $O_p((2^jL)^{1/2})$ por el encadenamiento diádico y (EspP). Comparar con $2^jL$, sumar y aumentar $p$ deja un costo menor que cualquier potencia de $L^{-1}$. El término $2u x_i$ consume a lo sumo $2|x_i|$. El competidor ganador supera $-L$ salvo un costo del mismo orden por los momentos de $V_S$. Se localiza así para toda lista fija, sin unir probabilidades sobre todas las filas.

En la ventana compacta se aplica la convergencia conjunta, con $H$ en el máximo y acceso simultáneo. Después se hace crecer $L$ usando también la parábola del límite. La integrabilidad uniforme permite pasar la media. El ancla y la media estacionaria exacta dan
$$
 \mathbb E V_S(0)
 =\frac{S[v(\rho')-v(\rho)]-(\rho'-\rho)\lfloor cS\rfloor}
        {\sigma S^{1/3}}
 =\frac{2\sigma v''(\rho)}{\tau^2}u^2+o(1)
 =u^2+o(1).
$$
Queda (Est). No se necesita independencia entre la altura de salida en el ancla y los incrementos de esa salida.

### 3.2. Igualdad de secciones en copias independientes por grupos

Para la lista finita determinista $\mathcal Y$ y el radio $D$ se conserva en la copia de $y$ el tubo $|i-cw-\tau S^{2/3}y|\le D\tau S^{2/3}$, con fuente privada independiente en todo el complemento. Subfamilias con distancias mutuas estrictamente mayores que $2D$ usan conjuntos disjuntos de marcas originales y fuentes privadas disjuntas. Esto da independencia conjunta por grupos. No se condiciona en el éxito de una localización.

Para $i_\pm=\lfloor\tau S^{2/3}(y\pm D/4)\rfloor$ y el destino $j$, el punto importante es aplicar (Tubo) a la pendiente de velocidad **exacta** $(j-i_\pm)/S$. Así la constante del lema no depende de una ventana de extremos de tamaño creciente con $D$. Las rectas de estos dos pares están a distancia $\le D\tau S^{2/3}/4+1$ del eje del tubo. El radio adicional $D\tau S^{2/3}/3$ cabe estrictamente. Para cada $D$ fijo, las pendientes pertenecen a la misma ampliación para $S$ suficientemente grande y el radio está en el rango del lema. Cada una de las cuatro pruebas, dos pares en dos ambientes, falla con límite superior $\le C_pD^{-p}$. Alternativamente, (Trayecto) en cada marco exacto obliga a una pérdida lineal en $D$ al salir de ese radio, y (Pu) controla el déficit del ganador con todas las potencias.

Para un origen intermedio hay acceso esperando a la trayectoria que viene del inferior. Se añade cualquier óptimo desde él y se ordenan las tres posiciones a cada tiempo. En una marca de $i$ sólo se puede avanzar de $i-1$ a $i$, y la suma de premios en esa marca es el número de posiciones iguales a $i$ después del paso. Así se conserva la admisibilidad y la suma de los premios. Puesto que los pares de extremos ordenados siguen siendo los mismos, cada camino reordenado es óptimo. La mediana queda entre los dos caminos extremos originales aunque éstos se crucen. El máximo restringido se calcula con las marcas comunes del tubo, incluida la marca de llegada. Se prueba simultáneamente la igualdad de secciones en todo el intervalo de orígenes, con costo por destino.

Se extrae el vector de la losa inicial y todas sus copias por ajuste marginal y finitud de $\mathcal Y$. Para el supremo en el compacto de la diferencia de secciones interpoladas se pasa al abierto donde supera $\eta>0$ y luego se hace $\eta\downarrow0$. La independencia de los grupos pasa por las leyes producto. La extracción puede depender de la lista y del radio. Los costos por punto son uniformes en la lista. Se agrega $\beta$ independiente de todo. La copia calcula la corriente con radio $D/4$ y truncamiento a $D$. (Recorte) a radio $D/4$ y la exclusión adicional de $|X|\ge D/4$ aseguran que el valor exacto no cambió. Sin esa exclusión la igualdad de dos truncamientos distintos requeriría justificación. Esto da (Tubos).

## 4. Comprobación independiente de la referencia

### 4.1. Normalización y ley de equilibrio

La [definición 10.1 y el lema 10.2 de Dauvergne, Ortmann y Virág, DOV](https://arxiv.org/pdf/1812.00309v7#page=53) dan la composición, la independencia, las simetrías y la escala de la referencia $R$. Combinando la traslación común con la cizalla se traslada el campo $R_1(x;y)+(x-y)^2$ por cualquier vector de las dos coordenadas. La [proposición 10.6 de DOV](https://arxiv.org/pdf/1812.00309v7#page=58) en una caja fija da (Par). Para la independencia de campos restringidos a dos losas basta refinar cualquier lista de intervalos internos por todos sus extremos y aplicar composición a los incrementos elementales. La continuidad permite recuperar las restricciones de una familia numerable.

Para identificar la acción de $R$ con el punto fijo KPZ de Matetski, Quastel y Remenik (MQR) se puede citar, además de la [ecuación (6) de Dauvergne y Zhang](https://arxiv.org/pdf/2412.13032v3#page=4), el [corolario 4.2 de Nica, Quastel y Remenik](https://arxiv.org/pdf/2002.02922#page=9). La convención inequívoca con el origen en la primera variable y el destino en la segunda figura también en [Dauvergne y Virág, §16.1](https://arxiv.org/pdf/2104.08210#page=122). Aquí sólo hacen falta entradas semicontinuas superiores con cota lineal superior, no idénticas a $-\infty$. Se usa igualdad en ley para un dato a la vez. La identificación conjunta de todos los datos para el candidato $A$ se hace recién al final.

Por [MQR, teorema 4.5(ii)](https://arxiv.org/pdf/1701.00018v3#page=23) los incrementos tras reanclar una entrada browniana de varianza 2 conservan su ley. Si $m_t=\mathbb E(R_t\beta)(0)$, su finitud viene de la parábola. Independencia de la losa siguiente, composición y conmutación con constantes dan $m_{s+t}=m_s+m_t$. A su vez $m_t=t^{1/3}m_1$ por escala. De aquí $m_1=0$. Completar el cuadrado para $2ux-x^2$ y trasladar el campo corregido da media $u^2$. Al restar $\beta(u)$ se requieren incrementos estacionarios y $\mathbb E\beta(u)=0$. La dependencia de $\beta(u)$ con esos incrementos no altera el cálculo.

### 4.2. El adjunto bajo la medida vertical infinita

El cambio de signo tras invertir el tiempo es verificable antes de escalar. En el anillo de longitud par con igual número de signos, los máximos y mínimos estrictos se alternan. Son iguales la tasa total de salida y la de entrada bajo la ley uniforme. El generador adjunto invierte los intercambios. Cambiar el signo del perfil invierte de nuevo la regla. El número de actualizaciones efectivas en cero se conserva al invertir la historia y negar el perfil. Por eso para el perfil reanclado $H_s^\circ$ y la corriente $C_s=H_s(0)-H_0(0)$ la transformación es
$$
 (H_0^\circ,H_s^\circ,C_s)\ \longmapsto\
 (-H_s^\circ,-H_0^\circ,C_s).
$$
No cambia el signo de $C_s$. En anillos de longitud al menos cuatro los intercambios quedan identificados por sus aristas. La ley inicial sobre cada lista finita de incrementos tiende a la de signos independientes y simétricos. A tiempo microscópico fijo el error del dominio finito para las observaciones y la cuenta en cero se controla por la cola factorial de las cadenas ordenadas de relojes vecinos. El tamaño del anillo tiende a infinito antes de escalar el tiempo.

Contrasté el salto en un máximo y el ancla $H_0(0)=0$ con [MQR, (2.1)](https://arxiv.org/pdf/1701.00018v3#page=4). La [escala (3.1)](https://arxiv.org/pdf/1701.00018v3#page=13) es $\sqrt e\,[H_{2e^{-3/2}t}(2x/e)+e^{-3/2}t]$. El centrado suma la misma constante a la tercera coordenada en ambos miembros. No se requiere corrección adicional de paridad.

En el uso de [MQR, teorema 3.13](https://arxiv.org/pdf/1701.00018v3#page=20) hay dos cuestiones distintas.

1. Donsker da convergencia de la entrada en compactos. Para la norma con peso $(1+|x|)^{-1}$ la desigualdad maximal cuadrática da costo $\le C\eta^{-2}2^{-J}$ por fuera del radio $2^J$. Se obtiene convergencia en el espacio separable de perfiles sublineales. En una realización casi seguramente convergente hay una envolvente lineal común para cada sucesión y convergencia uniforme local. Se puede aplicar el teorema para entradas deterministas a cada sucesión de esa realización e integrar tests del par. La aleatoriedad de evolución es independiente. Se obtiene la ley conjunta con la entrada, indispensable para invertir.
2. La convergencia de hipógrafos por sí sola no garantiza convergencia de la evaluación en cero. El máximo del perfil sobre $[-1,1]$ sí converge en ley hacia el máximo de la salida continua. La cota superior se obtiene por compacidad y para la inferior se aproximan los puntos de máximo por puntos interiores. El perfil final reanclado es ajustado en la norma sublineal por estacionariedad de incrementos. Restando su máximo al máximo anterior se obtiene ajuste de la altura en cero. Cada extracción continua del par tiene la misma ley de hipógrafos y las evaluaciones racionales medibles determinan esa ley sobre perfiles continuos. Se justifica así el paso de la corriente al límite.

Sean $X=(R_t\beta)(0)$, $\gamma=R_t\beta-X$. La identidad límite es $(\beta,\gamma,X)\overset{\rm ley}=(-\gamma,-\beta,X)$. Para $\Psi\ge0$ el lado invertido de la integral del par es
$$
 \mathbb E\int_{\mathbb R}\Psi(z-\gamma,z+X-\beta)\,dz
 =\mathbb E\int_{\mathbb R}\Psi(w-R_t\beta,w-\beta)\,dw .
$$
El cambio $w=z+X$ se hace para cada realización, antes de cualquier restricción de la altura. Es válido por Tonelli y traslación de Lebesgue. Con $k=w-\beta$ se tiene $w-R_t\beta=-R_t(-k)$ y la ley integrada de $k$ es $\mu$, independiente del núcleo en esta representación. Éste es (Adj). Una inversión del mero perfil anclado no bastaría para obtenerlo.

### 4.3. Independencia espacial de las copias de la referencia

En las coordenadas del [teorema 1.5 de DOV](https://arxiv.org/pdf/1812.00309v7#page=7), la trayectoria va de $(2xn^{-1/3},0)$ a $(1+2yn^{-1/3},-n)$. El tubo a conservar en cada fila $i$ es el intervalo de abscisas $a$ con $|(i+na)/(2n^{2/3})-y|\le D$. Se conservan **incrementos** y se completan con incrementos privados, anclando los nuevos brownianos en cero. Conservar valores absolutos en esos intervalos podría introducir datos de fuera del tubo. La construcción por incrementos da independencia para los grupos separados.

Los [teoremas 1.7 y 1.8 de DOV](https://arxiv.org/pdf/1812.00309v7#page=8) y el [teorema 13.5](https://arxiv.org/pdf/1812.00309v7#page=73) controlan en norma uniforme la coordenada $(i+na)/(2n^{2/3})$ tras parametrización afín. El teorema 1.5 da convergencia en probabilidad sobre compactos en su acoplamiento. Para usar la hipótesis casi segura de 13.5 se puede subextraer en una exhaustión de compactos. Los segmentos verticales de un salto quedan entre sus dos valores extremos. Para la desviación respecto de la recta basta la cota de 1.7 en $(0,0;0,1)$ y la cizalla de 10.2, cuya corrección suma un término dependiente sólo de las puntas. Se evita así usar la fórmula general impresa de parametrización de 1.7, que invierte los tiempos en su miembro izquierdo.

Para $x=y\pm D/4$ la recta está a distancia a lo sumo $D/4$ del eje del tubo. El límite superior de la probabilidad de salida es $\le C_pD^{-p}$ con cada $p$. Ordenar las tres listas de tiempos de paso por fila preserva el orden temporal de cada lista y la suma de premios, porque se conservan por separado las entradas y salidas en cada fila. La mediana es óptima para toda abscisa inicial intermedia y queda en el tubo. En los dos ambientes el máximo restringido es idéntico. La extracción de las copias y el paso al límite por el evento cerrado de igualdad son válidos como en §3.2. La lista se fija antes de la extracción y las cotas finales por punto son independientes de su cardinal. El recorte a $D/4$ con exclusión de $|X|\ge D/4$ da (Tubos) para $R$.

## 5. Comparación de corrientes y dos huecos

### 5.1. Qué controles se necesitan

Para una ley de losa normalizada, (Par) implica que las desviaciones respecto de la parábola en todos los cuadrados unitarios de índices $i,j$ están acotadas simultáneamente por $Z(1+|i|+|j|)^{1/4}$. Basta tomar el momento de orden $p>8$ del supremo ponderado, mayorar por la suma y aumentar $p$ para cada orden requerido. El máximo browniano en intervalos diádicos da $|\beta(x)|\le Z'(1+|x|)^{3/4}$. Ambas variables tienen todos los momentos uniformes. Para la corriente en cero con deriva determinista de constante de Lipschitz a lo sumo 2, el competidor en cero da un piso y la función maximizada está acotada por
$$
 -x^2+2|x|+(Z+Z')(1+|x|)^{3/4}.
$$
El valor absoluto del máximo y la distancia de todo maximizador quedan dominados por un polinomio fijo de $1+Z+Z'$. Por traslación, funciona en cada destino. Ésta es la prueba de (Recorte), incluidas las derivas truncadas de II.27. No produce la independencia de (Tubos), verificada aparte en §§3–4.

### 5.2. Inclinaciones, coeficientes y ciclo

En II.27, sea $T_L(p,q)$ la inclinación de los dos incrementos de longitud $L$ y $H_L(p,q;z)=\mathbb E[T_L(p,q)e^{zX(0)}]$ como serie formal. A grado fijo, los coeficientes de la inclinación tienen normas de crecimiento polinómico en $L$. Para $L\le L'\le2L$, sustituir la corriente por el mismo recorte de radio $L$ deja series idénticas tras integrar los incrementos exteriores. El error, por Hölder y (Recorte), es menor que cualquier potencia inversa. La comparación diádica da el límite $H$ y su precisión coeficiente a coeficiente.

Para identificar $\partial_zH(u,u;0)$ como serie hace falta más que la convergencia en valores de las medias inclinadas. En $\mathbb E[T_L(u,u)X(0)]$ la nueva ley agrega deriva $2u$ en $[-L,L]$ únicamente. La derivada de orden $k$ de la densidad, dividida por la propia densidad, es un polinomio en el incremento centrado bajo esa ley y en $L$. Sus normas crecen a lo sumo polinómicamente, uniformes para $|u|\le1$. Las medias recortadas a radio $L$ para longitudes $L,L'$ son idénticas como funciones de $u$. Los errores en las derivadas se estiman bajo las **dos** leyes inclinadas usando (Recorte), aplicable porque ambas derivas son de constante de Lipschitz admisible. La suma diádica da convergencia con derivadas de todo orden fijo. La media con deriva completa es $u^2$ por (Est), y el mismo recorte la aproxima. Así $\partial_z H(u,u;0)=u^2$ formalmente.

Reescribiendo la inclinación normalizada de los incrementos de salida sobre intervalos contiguos, el coeficiente de $X(x_i)$ es $p_i-p_{i+1}$, con pendientes exteriores cero. La esperanza del producto vale uno por la **ley conjunta** de los incrementos. Se localizan los centros a radio $L/8$ con $L\ge8$. La inclinación se parte por incrementos disjuntos, los factores de los huecos se integran a uno y los centros localizados son conjuntamente independientes. Se restituye la corriente original en cada factor y se toma el límite. Con $F(p,q)=H(p,q;p-q)$, los ciclos con uno y dos intervalos dan
$$
 F(0,p)F(p,0)=1,\qquad F(0,p)F(p,q)F(q,0)=1 .
$$
Por tanto $F(p,q)=J(p)/J(q)$ con $J(p)=F(p,0)$ y $J(0)=1$. Como $H(p,q;0)=1$, derivar en $p$ y poner $p=q=u$ da $J'(u)/J(u)=u^2$. Se sigue $F(p,q)=\exp((p^3-q^3)/3)$. No hay una inferencia de determinación por momentos ni una extensión analítica de la transformada de la corriente.

### 5.3. De los momentos contra un test a variación total

En (DosHuecos) el test de los incrementos interiores $W$ puede ser boreliano acotado. El reemplazo local le conserva exactamente el argumento salvo una unión de fallos. A grado fijo los factores no acotados dependen sólo de incrementos en los dos huecos y de un número fijo de corrientes. Sus segundas normas son polinómicas en $L$, independientes de la longitud del segmento $[a,b]$. Cauchy–Schwarz y el aumento del orden en la cota de fallo dan error $\le C_{m,j}(1+|\mathcal Y|)L^{-j}$. Una mera proximidad en probabilidad de las corrientes no permitiría este paso.

Separar los centros exteriores $a-L,b+L$ da $F(0,u)F(w,0)=\exp((-u^3+w^3)/3)$. En el factor central **todavía localizado** se pueden reintegrar los trozos de la inclinación de entrada que se habían quitado, usando incrementos independientes de su información. Sólo entonces se restituye la corriente original. El factor central es $e^{-L(u^2+w^2)}\mathbb E[e^{uU+wV}\phi(W)]$. Al despejar queda el signo $+(u^3-w^3)/3$ de (DosHuecos), también si $a=b$.

Con $Q\ge64$, $L=\sqrt Q$ y $D=L/8$, las extensiones de longitud $Q-L$ son independientes entre sí y del vector central localizado. Para dos leyes, las medidas de los momentos de $(\widehat U,\widehat V)$ contra tests de $\widehat W$ difieren menos que toda potencia, con pérdida lineal en el cardinal. La convolución en los dos escalares con una gaussiana de covarianza $2(Q-L)\operatorname{Id}$ convierte esto en (TV). La norma $L^1$ de una derivada de orden $d$ de la densidad es $\le C_dQ^{-d/2}$. En Taylor hasta grado $m-1$, el resto integrado es $\le C_mQ^{-m/2}L^{m/2}=C_mQ^{-m/4}$ por los momentos de los incrementos y corrientes localizadas. Para cada término de menor grado integrar primero contra esa derivada deja un test acotado de $\widehat W$. Se eligen $m$ y el orden del error después de fijar la potencia requerida. Por ello la comparación sirve para pruebas conjuntas arbitrarias y para listas que crecen polinómicamente. No se aplica convergencia débil a discontinuidades de una regla de decisión.

## 6. Auditoría de las dos barreras

### 6.1. Tamaños y medida de observación

En II.28 se cambia la notación de $L$. Para una losa de duración $\delta$ se toman
$$
 r=\delta^{2/3},\quad q=r^{0.99},\quad
 Q=q/r=r^{-0.01},\quad \alpha=q^{0.49}=r^{0.4851},\quad
 L=r^{-0.01},\quad M=L^2.
$$
El $L$ de la convolución anterior corresponde ahora a $\sqrt Q$, en unidades de la losa. La malla tiene $N=2\lceil L/q\rceil=O(r^{-1})$ celdas grandes y $H=O(r^{-10.01})$ puntos finos. El requisito $Q\ge64$ es asintótico. Puede obligar a tomar $\delta$ muy pequeño, suficiente para el telescopio. Las dos razones $\alpha/\sqrt q$ y $\alpha/\sqrt r$ divergen como potencias.

La identidad de medidas al escribir $h(x)=z+\beta(x)-\beta(x_0)$ con $x_0=-q\lceil L/q\rceil$ sigue de trasladar Lebesgue para cada trayectoria. Restringir $|h(x_0)|\le M$ y dividir por $2M$ deja el valor inicial uniforme independiente de todos los incrementos. Esta independencia sería falsa si se restringiera primero el valor en cero y se usara después el de $x_0$ como valor uniforme independiente.

### 6.2. Dos casi contactos

Para una forma fija $f$ semicontinua superior, con soporte contenido en la caja y algún valor finito, la traslación horizontal por $a$ sustituye la referencia $x$ por $z=x-a$ en ley de incrementos. Si se cumple $E_x(f,a)$, el máximo de $f$ en $[z,z+2q]$ es finito. En un punto donde se alcanza, $f-\beta$ queda a distancia vertical $\le(C_0+1)\alpha$ de su máximo global, salvo la oscilación browniana excepcional. El costo gaussiano es menor que toda potencia de $r$ para cada $z$, suficiente por integración. No se necesita un evento uniforme sobre todas las traslaciones.

Para una celda $I$ de largo $d=\alpha^2$ se levanta $f-\beta$ en $(C_0+2)\alpha$ sobre $I$, con dos rampas en las celdas vecinas. Restar el valor del desplazamiento en el ancla conserva los puntos de máximo. La energía de las rampas es $2(C_0+2)^2\alpha^2/d=2(C_0+2)^2$. El cambio gaussiano tiene densidad de norma $p$ acotada para cualquier $p>1$ fijo. Si $I$ contenía un casi ganador, todo máximo nuevo está en la terna ampliada $I^+$. La probabilidad de la primera condición queda acotada por $C_p\mathbb P(Z\in I^+)^{1-1/p}$, tomando $Z$ como el primer maximizador original. El solapamiento de las ternas es acotado, luego el número medio de celdas candidatas es $\le C_p(1+L/\alpha^2)^{1/p}$. Para cada una, los $z$ que pueden verla tienen longitud a lo sumo $d+2q\le3d$. Se obtiene (Lugar) sin hipótesis de regularidad cuantitativa de la barrera.

En los incrementos $\beta(y)-\beta(x)$ de las dos ramas orientadas desde $x$, la condición inferior es creciente y la superior decreciente. Cada lista finita se representa a través de sumas de incrementos independientes con coeficientes no negativos. Harris da, en ese sentido, una **cota superior por el producto**. Para la condición global, los puntos deterministas de máximo de $f_a$ y $-g_b$ en las celdas cerradas de mallas sucesivas forman listas suficientes por continuidad del browniano, incluso si hay picos aislados. Se agotan las listas y se promedian $a,b$ independientes. El resultado es
$$
 C_p\alpha^4(1+L/\alpha^2)^{2/p}.
$$
Las formas pueden depender entre sí antes de ese promedio si son independientes de la entrada y la losa. La hipótesis de hipógrafos cerrados aleatorios medibles cubre los supremos de las barreras trasladadas. En la aplicación las formas son funciones continuas recortadas o una lista finita de picos, según la duración exterior.

### 6.3. Elección del final de una lectura

Es esencial localizar de una sola vez la lista completa de la malla con radio $D=\sqrt Q/8$ en las coordenadas normalizadas. Se paga a lo sumo $C_j H D^{-j}$ por el reemplazo. Para una excursión a la salida que comienza tras leer $h(a_0-q)$ y termina en $b_0$, los datos diferenciales necesarios hasta volver a la entrada son el vector (Trozo). Se reconstruyen los valores absolutos sumando a la altura ya observada. El regreso ficticio en la terminación definitiva sólo añade un incremento de entrada, que puede descartarse.

Para extremos prefijados, el vector usa incrementos en $[a_0-q,b_0+q]$ y auxiliares con centros en $[a_0,b_0]$. El pasado usa incrementos hasta $a_0-q$ y centros a lo sumo $a_0-2q$. Las lecturas siguientes usan incrementos desde $b_0+q$ y nuevos centros a partir de $b_0+2q$. Los incrementos contiguos pueden compartir un punto. Los centros de grupos sucesivos tienen distancia estrictamente mayor que $2rD$. Por (Tubos) y la independencia de toda la familia auxiliar respecto de la entrada, para cada itinerario determinista los grupos de datos son conjuntamente independientes.

Fijado el historial anterior, para cada posible $b_0$ se restringe la ley de (Trozo) al evento de decidir ese final a partir de los prefijos observados. Luego se aplica la función que forma la historia ampliada. La suma sobre $b_0$ es un núcleo de probabilidad, pues todas las leyes provienen de una sola lista localizada compatible y el retorno se fuerza al final. Para cada itinerario la ley así generada coincide con el producto de las leyes de los grupos restringido por los indicadores de las decisiones. Esta descripción justifica el uso adaptativo sin condicionar una ley continua en una historia puntual de probabilidad cero. Incluye el regreso inmediato $a_0=b_0$. No se divide por la probabilidad de elegir $b_0$.

La distancia de los dos núcleos de excursión está acotada por la suma de las distancias incondicionales para sus $N+1$ finales posibles. Las transiciones sólo de entrada son iguales. Tras a lo sumo $N+1$ pasos agrupados, con pasos inertes si ya se terminó, la pérdida total es
$$
 C_j\big[H D^{-j}+(N+1)^2(1+H)Q^{-j}\big].
$$
Se elige $j$ tan grande como se necesite. La cota absorbe cualquier potencia prescrita, incluida la masa $2M$. Sumar una vez por itinerario completo no daría este resultado.

### 6.4. Certificaciones y presupuesto total

En cada par consecutivo de celdas se garantiza oscilación conjunta de las dos alturas $\le\alpha$ mediante las oscilaciones brownianas marginales y la corriente en un extremo, cuyas normas son $O(\sqrt r)$. Sobre los subintervalos de largo $\le r^{10}$ se toma oscilación individual $\le r^3$. Los fallos tras unión son menores que toda potencia. Al reemplazar el test de cada subintervalo por el valor de su extremo izquierdo contra el extremo de la barrera, el **umbral global** de cada desplazamiento vertical cambia en $\le r^3$. El costo medio adicional es $O(r^3)$, sin factor $H$.

Al entrar a una celda, la prueba del otro tipo en ella ya fue certificada, inicialmente por vacío. Si se lee el tipo actual se certifica antes el otro para la siguiente. Si se omite la celda al cambiar se certifica el tipo que se abandona en ambas. En buena oscilación todas esas certificaciones son válidas, por lo que no cabe una falsa aceptación. Si el test continuo y el de malla son ciertos y se rechaza por seguridad, entonces en $J=[x_j,x_j+2q]$ y con $z_j$ la altura conocida,
$$
 \inf_J G-2\alpha\ \le z_j\ \le \sup_J F+2\alpha,
 \qquad |z_j-h(x_j)|\le\alpha .
$$
La verdad de las restricciones da $h\ge F$ y $h\le G+\alpha$ en los soportes. Restando el valor en $x_j$ se obtienen a la vez los dos eventos de incrementos opuestos con $C_0=4$. Además, a $h,a,b$ fijos,
$$
 \begin{aligned}
 u&\in h(x_j)-\sup_J f_a+[-3\alpha,\alpha],\\
 v&\in h(x_j)-\inf_J g_b+[-\alpha,3\alpha].
 \end{aligned}
$$
Para estos intervalos se usó la oscilación conjunta en puntos de máximo y mínimo en $J$. El resultado ya no depende del tipo de lectura ni de qué historial condujo a ese sitio. Integrar los dos desplazamientos verticales independientes cuesta $O(\alpha^2)$, y los dos eventos restantes se pagan con (Opuestos). La unión se hace sólo sobre $N$ celdas.

Con $p=100$, al recuperar la masa $2M$ el gasto relevante es
$$
 \begin{aligned}
 M r^3 &= r^{2.98},\\
 M N\alpha^6(1+L/\alpha^2)^{2/p}
   &\le C r^{\,6(0.4851)-1-0.02-(0.01+2(0.4851))\,2/100}
    = C r^{1.870996}.
 \end{aligned}
$$
Ambos exponentes superan $9/5$. Se obtiene el error medio absoluto $O(r^{9/5})=O(\delta^{6/5})$ de (Barreras), para las formas fijas y uniformemente en éstas. La ganancia sobre el exponente temporal uno es la que habilita el paso siguiente.

## 7. Interpolación, transición y caracterización

### 7.1. Sentido de las dos traspuestas

Para esta sección $T>0$ es una duración macroscópica fija de los campos continuos. Escribo $P_t h(y)=\sup_x(h(x)+P_t(x;y))$ y $P_t^\top f(y)=\sup_x(f(x)+P_t(y;x))$. Para dos barreras $F,G$ sea
$$
 K_t(P;F,G)=\mathbb E\mu\{h\ge F,\ P_t h\le G\}.
$$
Hay dos equivalencias distintas. Para cualquier núcleo, $P_t h\le G$ equivale a $h\le-P_t^\top(-G)$. Bajo (Adj) para la referencia se sustituye el par por $(-R_t(-k),k)$ y la condición $-R_t(-k)\ge F$ equivale a $k(y)\ge F(x)+R_t(y;x)$ para todo $x,y$. De ahí
$$
 K_t(R;F,G)=\mathbb E\mu\{k\ge R_t^\top F,\ k\le G\}.
$$
No hace falta invertir la ley de OSBD ni presuponer simetría espacial del núcleo candidato.

Con $f$ finita sobre una lista no vacía y $-\infty$ fuera, y $g$ finita sobre otra lista no vacía y $+\infty$ fuera, se considera
$$
 J(s)=\mathbb E\mu\{h\ge R_s^\top f,\ h\le-A_{T-s}^\top(-g)\}.
$$
Los campos $R,A$ son independientes en esta fórmula. A duración cero el operador es la identidad. Por tanto $J(0)=K_T(A;f,g)$ y $J(T)=K_T(R;f,g)$. Trasponer una composición de losas invierte el orden. Separando la losa contigua a la entrada, con $F=R_s^\top f$ y $G=-A_{T-s-\delta}^\top(-g)$ se obtiene
$$
 J(s)-J(s+\delta)=
 \mathbb E\big[K_\delta(A;F,G)-K_\delta(R;F,G)\big].
$$
Los núcleos centrales son independientes de los exteriores y de la entrada integrada. En esta igualdad se usa $\mu$ **sin cortar**. Una restricción vertical previa se transformaría en una restricción sobre la otra coordenada aleatoria del par.

### 7.2. Qué se traslada, qué se recorta y en qué orden

Se desplazan $f,g$ por sus respectivos pares $(a,u),(b,v)$. Para cada cuádrupla de desplazamientos, estacionariedad espacial, conmutación por constantes e independencia de los dos campos exteriores permiten representar la ley de $F,G$ por las dos formas originales trasladadas separadamente. La demostración sólo usa la igualdad de las esperanzas para cada cuádrupla. Se toma el valor absoluto después de esa igualdad y se aplica Jensen para promediar la diferencia absoluta a formas fijas. Así se pueden usar las mismas formas aleatorias al integrar las cuatro traslaciones. No se identifica la ley conjunta de varias versiones sobre un mismo campo exterior. Las cuatro traslaciones siguen presentes en ambos términos hasta después del telescopio.

La cota ponderada de §5.1 en escala de duración $t$ da, para $0<t\le T$,
$$
 \left|P_t(x;y)+(x-y)^2/t\right|
 \le Z t^{1/3}\big(1+(|x|+|y|)t^{-2/3}\big)^{1/4}
 \le C_T Z (1+|x|+|y|)^{1/4}.
$$
Se piden momentos uniformes en cada duración separada. El factor remanente para el término espacial es $t^{1/6}$. Por tanto las barreras exteriores trasladadas cumplen
$$
 F_*(x),\ -G_*(x)\le Z(1+|x|)^{1/4}
                  -T^{-1}(|x|-C)_+^2
$$
y cada una de $F_*,-G_*$ alcanza al menos $-Z$ en un punto de su lista original trasladada. Esto último se obtiene usando el mismo punto en los dos extremos del núcleo. Para la duración cero son directamente los datos originales. Se recortan las formas a la caja $[-L/2,L/2]$ **antes** de trasladarlas. Así se conservan los puntos garantizados y las formas recortadas siguen siendo independientes de las cuatro traslaciones.

En la losa central, (Est) para los incrementos y (Recorte) en cero dan $|P_\delta\beta(x)|\le Z(1+|x|)^{3/4}$ simultáneamente en $x$, con momentos uniformes. Lo mismo vale para $\beta$. Escribiendo $h=z+\beta$, los dos puntos garantizados de las barreras imponen $|z|\le Z$ aun después del recorte espacial. El control $Z$ puede elegirse independiente de la variable de integración $z$. Si la suma de los controles es $\le L^{1/2}$, la parábola absorbe las restricciones omitidas para $L$ grande y $|h(x_0)|\le C L^{5/4}<M$. El error de la integral se acota por $\mathbb E[2Z\,\mathbf1_{\{\text{excepción}\}}]$, menor que toda potencia de $r$ por los momentos arbitrarios. El mismo argumento da finitud de los términos originales, incluidos los pasos extremos. La hipótesis (Adj) ya se aplicó antes de ambos recortes.

Ahora (Barreras) se aplica a los dos términos condicionando en las formas recortadas. Para $m$ intervalos iguales de amplitud $T/m$, el promedio del valor absoluto de la diferencia de extremos es a lo sumo $C m(T/m)^{6/5}$, que tiende a cero. Así hay igualdad para casi todas las traslaciones, sin postular la cota de un paso a desplazamientos fijos. Para recuperar los desplazamientos cero se integra la altura vertical en los extremos. Se obtiene
$$
 \mathbb E\left(\left[
  \inf_y(g(y)-P_T\beta(y))-\sup_x(f(x)-\beta(x))
 \right]_+\right),
$$
con la parte positiva tomada **dentro** de la esperanza. Sobre los soportes finitos trasladados son máximos y mínimos de listas continuas en los parámetros, dominados por variables integrables en compactos. Los valores extremos son continuos, por lo que coinciden también sin traslado. Queda (Pruebas).

### 7.3. De las pruebas integradas a cada dato determinista

Para $g$ racional sobre una lista racional fija, las medidas con densidad $\mathbb P(P_T h\le g)$ respecto de $\mu$ se identifican sobre intersecciones finitas de $\{h(x)\ge u\}$, $x,u$ racionales. Se restringen primero a $\{h(0)\ge-n\}$, donde son finitas por la fórmula de longitud. Esa restricción conserva la clase de intersecciones. La unicidad de medidas finitas y la unión creciente dan igualdad de ambas densidades casi por doquier. Se intersecta sobre la lista numerable de $g$ y se usa continuidad de las salidas para concluir igualdad de leyes de procesos para casi toda entrada. Sólo se intersecta en pruebas numerables a $T$ fijo.

El soporte de $\mu$ es pleno en el espacio de funciones continuas sublineales con la norma $\|h\|_*=\sup_x|h(x)|/(1+|x|)$. La aproximación a una función dada en $[-D,D]$ tiene masa positiva por el soporte browniano y la altura Lebesgue. Las ramas exteriores, en incrementos desde los extremos, son independientes de esa información. Su costo de exceder $\eta(1+|x|)/4$ tiende a cero por suma diádica. Tomar $D$ grande antes de exigir la aproximación compacta es suficiente, aunque esa masa compacta se haga pequeña. Las evaluaciones racionales generan los borelianos de la norma por separabilidad.

Para cada muestra con la cota parabólica, sobre una bola de esa norma los orígenes se localizan en un compacto común para destinos compactos. Hay un competidor común en cero con altura acotada por abajo. Esto da continuidad de $h\mapsto P_T h$ hacia $C_{\rm loc}$ y por convergencia dominada continuidad de su ley. La igualdad casi por doquier se extiende a todo el espacio. Para una lista finita de picos se aproxima de arriba por
$$
 h_n(x)=\max\{-n,\ \max_i(f(x_i)-n|x-x_i|)\}.
$$
Cada perfil es continuo y acotado. La cota por $h_1$ y un pico fijo localizan los máximos. En una subsucesión de maximizadores convergente, comparar primero con $h_j$ fijo y luego hacer $j\to\infty$ da la cota superior por el máximo de la lista. La inferior es inmediata por orden. Se concluye (Transicion) en las distribuciones finitas, por tanto en ley de perfil continuo para duración positiva.

### 7.4. Qué requiere el teorema de caracterización

Verifiqué la [ecuación (2), el teorema 1.3 y la observación 1.4 de Dauvergne y Zhang, versión 3](https://arxiv.org/pdf/2412.13032v3#page=5). La clase de entrada es la de combinaciones finitas racionales de cuñas, de soporte racional **no vacío**. El espacio de llegada permite funciones semicontinuas superiores no idénticas a $-\infty$ con límite superior del cociente por $x^2$ a lo sumo cero en ambos infinitos. Los cuatro requisitos se verifican para $K_{s,t}f=A_{s,t}f$ con $s<t$ racionales y $K_{s,s}$ identidad.

| Requisito | Verificación |
| --- | --- |
| Ley del perfil a un tiempo para toda entrada de la clase | (Transicion), estacionariedad temporal y fórmula variacional de la referencia. Para $s=t$ se tiene el dato original. Para $s<t$ la salida es continua, finita y con cota parabólica superior |
| Independencia para intervalos disjuntos | Losas independientes del campo límite, argumento de §2.1. Cada operador es medible por sus evaluaciones en la familia numerable |
| Si $g\le K_{s,r}f$, entonces $K_{r,t}g\le K_{s,t}f$ para $s\le r<t$ | Maximización, orden y composición. Cuando $s=r$ basta el orden. Para hacer la comparación se usa la acción del núcleo sobre la salida intermedia, aun si ésta ya no es una lista de picos |
| Conmutación por desplazamiento de altura racional | Se suma la constante al máximo sin cambiar las posiciones candidatas |

El teorema da una realización simultánea por un paisaje dirigido. Las entradas de un solo pico de altura cero en un racional recuperan el núcleo en todas las cuádruplas racionales de tiempos estrictamente ordenados. Por continuidad se determina la ley de todo el campo. El teorema 1.1 por sí solo pediría marginales a varios tiempos desde una cuña. La demostración utiliza 1.3, con un tiempo y varias entradas. Su [prueba en §5](https://arxiv.org/pdf/2412.13032v3#page=29) es independiente de las aplicaciones a procesos de exclusión de §7. En particular esta cadena no usa la convergencia general de exclusiones atribuida a [Quastel y Sarkar en la versión retirada](https://arxiv.org/abs/2008.06584).

## 8. Conclusión para el modelo y pruebas de consistencia

Toda sucesión de tiempos divergentes y pendientes en $K$ admite una extracción con pendiente convergente y límite continuo. Las verificaciones anteriores hacen que la ley de cada límite sea la de $\mathcal L$. Si la distancia a esa ley en una métrica de convergencia débil de $C_{\rm loc}(\{s<t\})$ no tendiera a cero uniformemente en $K$, la sucesión de testigos admitiría la misma extracción. Esto prueba (Paisaje), con uniformidad local en la pendiente. El resultado no afirma convergencia simultánea de todos los marcos de pendientes en una misma realización, ni control en la diagonal temporal.

### 8.1. Altura de semilla

Para $n=\lfloor cT+\tau T^{2/3}y\rfloor$, la sección $(0,0;y,1)$ tiene límite $\mathcal A_2(y)-y^2$ por [MQR, (4.14)](https://arxiv.org/pdf/1701.00018v3#page=26). Al reemplazar el centrado tangente por $Tg(n/T)$ se suma $y^2+o(1)$ uniformemente en compactos. En efecto, $g'(c)=-\rho$, $g''(c)=-1/v''(\rho)$ y $\tau^2/(2\sigma v''(\rho))=1$. Para la dirección exacta $c_T=(k-1)/T$ en $v'(K)$, $\rho_T=(v')^{-1}(c_T)$, queda
$$
 \frac{H^+(T,k-1)-Tg(c_T)}
      {\sigma(\rho_T)T^{1/3}}
   \ \Longrightarrow\ {\rm TW}_{\rm GUE}.
$$
El fallo de acceso es exponencialmente raro. La cota superior cúbica y (Pu) dan momentos de órdenes superiores, luego convergencia de momentos conjuntos para listas finitas. También vale la ley límite de $H$ condicionada al acceso. La sola relación $k-1\sim cT$ permite usar la dirección exacta en un compacto ampliado. No autoriza en general a reemplazar $Tg(c_T)$ por $Tg(c)$.

### 8.2. Datos iniciales y geodésicas

En (Perfiles), el dato independiente del futuro puede depender del pasado original. Se afirma independencia respecto del paisaje de $0\le s<t$. La restricción es necesaria y ya está incorporada. Para un pasado independiente hay que agregar otros relojes. En (Libre), las pendientes $\rho\pm a T^{-1/3}$ dejan los destinos en ventanas características acotadas. El término positivo de (Trayecto) da una variable con momentos uniformes y el cambio de centrado penaliza $a\tau|x_i|/\sigma$ eligiendo el signo opuesto al de $i$. Se toma $a$ suficientemente grande para absorber la envolvente lineal. El competidor en cero sirve para los perfiles continuos reales. Para listas finitas basta conservar uno de los picos con su altura prescrita. El recorte precede al máximo límite.

Para el plano afín en toda la recta la ley de proceso es $2^{1/3}\mathcal A_1(2^{-2/3}y)$ por [MQR, (4.15)](https://arxiv.org/pdf/1701.00018v3#page=26). En cero la función de distribución es $F_{\rm GOE}(4^{1/3}s)$ según [Quastel y Remenik, (1.1)](https://arxiv.org/pdf/1111.2565#page=2). Para el equilibrio anclado, la representación del supremo con $\sqrt2 B$ independiente de la sección Airy coincide con [Chhita, Ferrari y Spohn, corolario 2.3](https://arxiv.org/pdf/1611.06690#page=6). La reflexión de la sección de origen se justifica por DOV 10.2 y [MQR, teorema 4.5(v)](https://arxiv.org/pdf/1701.00018v3#page=23). La unicidad del origen estacionario usa el incremento gaussiano de un hueco entre dos intervalos separados. El ancla se cancela en la diferencia de los máximos. En (OrigenVar) de I.26 el factor al normalizar y pasar al límite es $\chi\tau/\sigma^2=2$, de donde $\operatorname{Var}\mathfrak h_\beta(t,y)=2\mathbb E|y+t^{2/3}\mathcal Z|$. La fórmula de covarianza usa estacionariedad de incrementos y composición, sin suponer gaussianidad temporal.

En (Geodesica) se consideran pares deterministas y cualquier selección medible de pérdida $o_{\mathbb P}(T^{1/3})$. En acceso, el premio centrado total tiene un piso ajustado en unidades de altura. (Trayecto) acota primero el diámetro y luego los premios de los dos tramos complementarios de cualquier subintervalo. Restándolos se obtiene un piso ajustado común para el subtramo. La penalización de (Trayecto) en él da la oscilación $\le B_T(v-u+1/T)^{1/3}$ con $B_T$ ajustado. En la excepción de inaccesibilidad basta la interpolación auxiliar. Las sumas de premios óptimos sobre particiones están entre el premio observado y el óptimo global. Los centrados se suman exactamente. Primero se pasa sobre una familia densa numerable de particiones y luego por continuidad. [DOV, teorema 1.7](https://arxiv.org/pdf/1812.00309v7#page=8) da unicidad para cada par determinista, suficiente para una lista fija. No se extiende esa unicidad a todos los pares elegidos a partir del campo.

## 9. Dictamen para la edición

Conservaría la formulación condicional del capítulo 31 y la versión de (Perfiles) restringida al futuro. Para facilitar la lectura incorporaría al resumen de la prueba la distinción entre (Recorte) y (Tubos), el orden de los dos recortes después de (Adj) y la clase de entradas del teorema 1.3. En la bibliografía se puede añadir el corolario 4.2 de Nica, Quastel y Remenik como referencia directa de la fórmula variacional. Son precisiones de exposición. No se necesita una nueva hipótesis ni una reparación sustantiva para la identificación.

Esta revisión cubre la ruta hasta (Paisaje) y las consecuencias de II.32. Los capítulos 33–52 sobre discrepancias, procesos en pendiente, geometría posterior y semirrecta tienen sus propios dictámenes. No los doy aquí por auditados de nuevo. Tampoco verifiqué los PDF de la edición ni modifiqué las fuentes originales.
