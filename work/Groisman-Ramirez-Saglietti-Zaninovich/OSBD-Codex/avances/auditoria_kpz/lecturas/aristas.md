# Segunda lectura de III.72–79. Aristas y cotas difusivas

14 de diciembre de 2026, Santiago. Lectura matemática interna independiente de los originales, sin consultar dictámenes. Las líneas citadas son de los archivos en `avances/objetivo_2/forma/` salvo indicación expresa.

**Dictamen.** Verifiqué la implicación desde los insumos de III.53–71 que detallo abajo hasta (DifusivoLibre) y (PisoLibre). No encontré una brecha sustantiva en III.72–79. En particular, el paso a dos destinos de tiempos diferentes funciona aunque las diferencias de premios dejen de ser monótonos. La comparación de las dos leyes de Poisson en III.78 necesita dos estimaciones distintas de la densidad y las dos conservan margen. La cota con peso para el cambio de dos marcas en III.79 usa una sola corriente en el ambiente de llegada. No se necesita (CU), (IB), una estimación KPZ de la semilla ni la equivalencia entre presión y vacío. Este veredicto está condicionado a los insumos anteriores, cuya prueba completa queda fuera de esta lectura.

## 1. Alcance y orden lógico

Trabajo en un compacto de pendientes de $(-\infty,r_*)$, ampliando su envolvente convexa dentro del mismo abierto. $j=v(r)>1$, $c=v'(r)$ queda en un compacto de $(0,1)$, $g(c)=j-cr$, $r=-g'(c)$. El equilibrio ordinario bilateral de gradientes enteros $\eta_i=h_{i-1}-h_i$ tiene media $r$ y $\mathbb E f_i=j$ para $f_i=1+\eta_i^+$. El perfil en cada corte determinista es independiente de los relojes posteriores. Las alturas se anclan antes de toda alteración del ambiente. En las búsquedas de caminos se usa $H=-\infty$ sin acceso. Sólo para momentos se pone $H^+=0$ en ese caso. Las probabilidades son ordinarias salvo la medida explícita de III.77–78 y los cambios de medida indicados. Las constantes son locales al compacto, uniformes al mover las pendientes. Los destinos y horizontes de (AristaLibre) son deterministas y arbitrarios.

| Insumo admitido | Original y líneas | Uso preciso |
|---|---|---|
| Dualidad, existencia, orden y ley de la entrada | III.57 y 60, `limite_colas.md` 18–28, 45–55, `concavidad.md` 60–63 | La pendiente inversa es continua y estrictamente creciente. Por III.63, línea 58 de `encaje.md`, se puede promediar en la antigüedad de una recta redondeada hasta obtener $\mu_r$. |
| Ruido Poisson en orden convexo | III.57, `limite_colas.md` 59–73 | Para III.74 basta $\mathbb E\lvert J_0(t)-jt\rvert\ge d\sqrt t$ a tiempos grandes. Para el piso de III.79 basta $\operatorname{Var}J_0(t)\ge jt$. |
| Conos y máximos afines | [A] 79–87, III.53 `cruces.md` 25–32, III.58 `conectores.md` 18–36, III.61 `puntual.md` 3–26, 56 | Acceso a velocidad interior, forma a tolerancia fija, concentración del máximo de precio $z$ a ambos signos y de $H$ a errores $\le t$. La identidad de saltos inversos admite toda lista finita. |
| Testigos de un sitio y orígenes a tolerancia fija | III.63, `encaje.md` 40–84, 89–110 | Se necesita la cobertura de una excedencia por sucesos de relojes. Una cola marginal del gradiente sola no la reemplaza. |
| Extinción, variación de una respuesta y copia remota | III.65–68, `densidad.md` 97–105, `dos_bloques.md` §§1–2, `acoplar.md` 22–30 | $\mathbb E\sum_i\lvert A_F-A_R\rvert\le CD(T+t)^{-1/12}$ y fallo de la copia $\le CD^{-1/60}$. |
| Intercambio a tiempo finito y comparación espacial | III.69–70, `momentos_tiempo.md` 27–54, 61–137, 147–153, `momentos_espacio.md` 14–48 | Rehice las partes que multiplican el orden del momento o introducen el peso en la ley de llegada. |
| Separación de secantes | III.71, `umbral.md` 78–94 | Para $\Delta$ pequeño, $v'(z+\Delta)-v'(z)\ge d\Delta^3$. En efecto el punto medio da $\gtrsim\Delta^2\log^{-6}(2/\Delta)$. |

El orden de prueba es III.72–74 por un lado y III.75 por otro, después III.76, III.77, III.78 y III.79. El ahorro de III.76 se demuestra con la pérdida logarítmica de III.75. El refuerzo de las secantes de III.79 se obtiene al final.

**Tomos y notas.** En el tomo I sólo se necesita la observación de palabras de `avances/objetivo_2/presion.md` 40, reconstruida en §2 abajo. La fórmula de intercambio que usa III.69 se obtiene por conmutación y Mecke, como en III.56 `poisson.md` 51–71, sin importar la parte de signo de ese capítulo. En `avances/prueba_objetivo.md` §§79–84 se reutilizan las cuentas deterministas y factoriales de 420–490 y la idea de 1035–1098, 1110–1138. El supuesto de §81.1, líneas 969–1008, exige tiempos iguales y usa $p=11/4$ y (CU). Por eso no basta citar el resultado de §81. Las estimaciones nuevas que reemplazan esos requisitos están en §§3–5 abajo. Se excluyen del argumento la comparación de §80, la variante de §83 y las implicaciones de §§82 y 84, en particular la presión de 1189–1199.

De [A] 432–469 sólo importa como contexto el equilibrio de una fila. La martingala de [B] §2 y el control (Gauss) de [C] 71–76 se usan en sus versiones de III.58 y III.61. La construcción de testigos de [C] 437–461 y [E] 236–262 se usa por III.63. Quedan fuera las hipótesis de covarianzas cuestionadas en [D], (EspP) de [F] 667–694, (Pol) y (TubM) de [G], y los criterios de [H]. De [I] 1538–1565, 1638–1651, 2130–2158 se conserva el significado de la observación ordinaria. No se cambia a la ley que condiciona un sitio ocupado.

## 2. Excesos y módulo de $v'$ en III.72–74

**Parada e inversión.** En `oscilacion.md` 11–27 la lista $A$ se prueba con un perfil independiente $\xi$. El índice $x$ que maximiza $A_i+\xi_{i-m}$ depende sólo del perfil. Su máximo tiene media $V_z(A)+zm$. Si falta acceso desde $x-m$, se usa la vertical en $x$. Al condicionar primero en el perfil, el precio esperado de ese fallo es a lo sumo
$$
C e^{-db}\left(b+\sum_{i\in\operatorname{supp}A}\mathbb E|\xi_{i-m}-\xi_i|\right)
\le C e^{-db}(b+b^5).
$$
Por Jensen para la parte negativa y centrado, $\mathbb E|M_b|\le CB$. Esta prueba evita evaluar un gradiente ordinario en el ganador. En 32–50, tras detenerse al salir del intervalo ampliado hay a lo sumo $3T^2+O(1)<b^4$ sitios hasta la salida. En cada parada previa se puede continuar sin detener por $b$ y aplicar Jensen al incremento hasta cualquier nueva parada acotada por ese plazo. La suma de tasas de cuadrados de salto es $\le j_z^2$, que basta para el muestreo. Iterar los cruces de $2CB$ con sobrepaso $\le j_z$ da cola geométrica. Por Taylor condicional para el incremento de cada tramo, a $|\theta|B\le d_0$ el logaritmo del momento es $\le C\theta^2 B^2$. Con $n=\lceil L/b\rceil$ y $|\theta|=d_0/(B\sqrt n)$, Doob cuesta $O(1)$ en el exponente. La salida antes de $3T$ exige $T^2$ llegadas sucesivas. Para $x\ge T^2$, la cota directa $\exp(C_1 T-d_1xB\sqrt n)$ de ambos signos absorbe el error de salida. Basta la desigualdad elemental de III.64 `subcuadratica.md` 34–43, sin su estimación de varianza.

La inversión de 55–57 funciona también con un único avance. La lista de filas cobradas desde $i$ hasta $y>i$ empieza por $i$ o $i+1$ y termina en $y$. Leyéndola al revés y negando filas se sale de $-y$ hacia $-i$ o $-i-1$, con cambio de precio $\le |z|$. Para la vertical no hay error. Una marca en el extremo variable se incluye prolongando desde el lado abierto y tomando límite. En las losas del conteo se restringen los supremos al interior de cada losa. Los cortes deterministas no llevan marca casi seguramente. Esta operación no requiere reversibilidad del equilibrio ni simetría exacta del premio puntual.

**Dos escalas.** En `ventanas.md` 7–46, el fallo del módulo da $B=\sqrt H\to\infty$ y ancho inicial $\ge e^{-o(B)}$. La suma de los incrementos de logaritmos de anchos es $o(B)$ en al menos $B/3$ pasos. El par de radios elegido satisface $d_*=e^B\sigma$ y $w\ge e^{-o(B)}$. Para $e^{-3B/4}\le\sigma\sqrt T\le e^{-B/4}$ se tiene $\log T\asymp H$, $w^2\le D(T)\le CB$, $U=D(T)\sqrt T$ y $\sigma T=o(U)$. En particular, para $A$ fijo, $\theta=AU/(wT)$ satisface $\theta\sqrt T=e^{o(B)}$ y $d_*\sqrt T\ge e^{B/4}$. Integrar la derivada hasta $r+\xi\theta$ desde el extremo correspondiente da
$$
v(r+\xi\theta)-v(r)-\xi\theta e\le o(1)\theta w.
$$
Se necesita sólo esta cota superior. No se puede reemplazar por una equivalencia cuadrática.

En 65–78 se usa $b=T/A$ y el entero más próximo a $c_0b$. El costo es $\le U A^{-1/2+\nu}+2U+\theta$ con $\nu=1/16$. Para el abanico de duración $b$ y radio $wb/100$, el paso de malla en el tramo $l_k=2^{-k}b$ es comparable a $wl_k$ hasta $l_k\ge b^{1/4}$. Hay $O(2^k)$ parejas porque el ancho inicial es $O(wb)$. La cuarta norma del peor déficit del nivel es
$$
O\big(U A^{-1/2+\nu}2^{-k(1/4-\nu)}\big).
$$
El costo final $O(b^{1/4})$ y el fallo de acceso $O(e^{-db^{1/4}})$ son admisibles, pues $w,D(T)$ dominan toda potencia inversa de $T$. Se usa aquí la malla de `conectores.md` 49–58 y `modulo_v.md` 65–74. Así el precio de cambiar a $z$ en la conexión es $O(U)$ y $O(A)$ ventanas bastan. En la prolongación exterior basta éxito con probabilidad al menos $1/2$, independiente de la losa examinada. El máximo de punta variable tiene momento exponencial $\le CA$ en unidades $\sqrt A\,U$ para parámetro fijo pequeño. Las constantes no crecen con $A$ salvo el factor mostrado y el umbral inicial de $T$.

Para 82–101, el máximo afín centrado $X$ tras prolongar en $\alpha L$ tiene media $\le0$ y $\|X^-\|_2\le CU$ por dos mitades con desplazamiento redondeado al centro. En fallo de acceso se utiliza el máximo afín $\ge0$. Si $p=\mathbb P(X>\epsilon U/2)$, entonces $\epsilon p/2\le C\sqrt{1-p}$. Por eso se puede elegir $\alpha$ antes de la anchura $\eta$, con costo de fallo de prolongación menor que la mitad de la cota inferior para $1-p$. Las $\lfloor c\alpha/\eta\rfloor$ traslaciones disjuntas de la tira dejan probabilidad por tira $O_\epsilon(\eta/\alpha)$ de éxito al nivel $\epsilon U$. El momento exponencial previo da (FinaRelativa) por Cauchy–Schwarz. No se paga una unión de orden $1/w$.

**Entropía de las trayectorias.** En `estirado.md` 13–46 se corta en el máximo de cada desviación $B_k$. Los desplazamientos corregidos de todas las piezas suman a lo sumo uno en módulo, luego $\sum(\xi d_i)^+\ge(\sum B_k-1)/2$. Con $L\ge\beta T$ y $\sum B_k/(NwL)\in[q-1,q)$, la probabilidad de lograr $Z\ge-2\sigma NL$ y desviación media $\ge\mu wL$ se suma con razón por losa
$$
CA(q+2)\exp\{-d\beta\sqrt A\,\max(\mu,q-1)\}.
$$
Primero se toma $A$ grande, después un término suficientemente avanzado de la sucesión y recién entonces $N\to\infty$. El costo de las $O(A)$ ventanas no anula la ganancia. Se aplica la forma a tolerancia fija $\sigma$ a cada término de la sucesión.

En 51–55, si una tira de radio $\delta wL$ falla con probabilidad $\ge p$, toda tira reducida de radio $2\eta wL$ también falla con esa probabilidad mínima por traslación entera y margen $(\delta-2\eta)wL>1$. Al mantener el centro hasta alejarse un paso, la variación discreta es $\le3\mu N/\eta$ y hay $\le\mu N/\eta$ excepciones. El costo de elegir lista y excepciones por losa es $O((\mu/\eta)\log(\eta/\mu))+o_N(1)$ en el logaritmo. Para lista fija las losas son independientes. Se fijan $\lambda$, luego $\eta$, luego $\mu/\eta$ pequeño para que sobrevivan tanto la cota exponencial de tener $pN/2$ fallos como la de que los máximos positivos sumen $\le\epsilon pNU/8$. Al menos $pN/4$ fallos ordinarios implican pérdida neta $\ge\epsilon pNU/8$, imposible por $\sigma T=o(U)$.

En 64–84 las dos duraciones de velocidades extremas son $\ge(1/4-2\alpha)t>t/8$, las cuatro conexiones cuestan $O(\alpha^{1/2-\nu}U)$ en cuarta norma fuera de fallo de acceso. El déficit dividido por $U$ tiende a cero en probabilidad para $t\ge\beta_0T$. Para el paso a cuarta norma hace falta otro argumento. Partiendo $m$ en $k$ enteros casi iguales, con tiempos proporcionales para conservar la velocidad exacta aun en el borde de $K$, las pérdidas de las piezas son independientes. Las potencias mixtas desaparecen por integrabilidad uniforme en órdenes inferiores a cuatro y el resto tiene límite superior $k^{-1+4\nu}=k^{-3/4}$. La falta de acceso cuesta $O_k((T/U)^4e^{-d_kT})$. Esto da $F(T)=o(D(T))$.

Si $F(t)>2w^2$ en la ventana interior, elegir $(T/t)^\nu F(T)\ge D(t)/2$ da $\log(t/T)=O(\log B+\log(1/w))=o(B)$ y $(T/t)^\nu D(T)\le D(t)$, contradicción. Con $\sigma\sqrt{t_0}=e^{-B/2}$, $n=\lfloor c_0t_0\rfloor$, $t_1=4n/w$, ambos tiempos pertenecen a esa ventana. En $t_1$ las velocidades de $m=\lfloor(c_0-w/8)t_1\rfloor$ y $m+n$ siguen en $K$. La resta con destino común cuesta $Cw^2\sqrt{t_1}$ en primera norma para $S_n-rn$. A $t_0$ queda $Cw^{3/2}\sqrt{t_0}$ para la corriente, contradiciendo (RuidoTemporal). Esto verifica (ModuloEstirado).

## 3. De órdenes crecientes a dos bandas en III.75–76

Es importante cuantificar la dependencia en el orden. Una familia de constantes $C_p$ arbitrarias en III.69–70 no da (ListaRara). Para $p\ge2$ par, $n=2+t+p$, $D=\lceil n^{1000(p+1)}\rceil$, $T=D^{100}$, $b=\lceil C_*p\log T\rceil$, rehice los costos de `orden.md` 18–46.

* Para el incremento en una unidad, con $N$ marcas, la esperanza de su potencia de orden $a$ es $\le(\mathbb E N^{2a-1})^{1/2}(\mathbb E\sum f^{2a})^{1/2}$. La compensación usa $f$ justo antes de cada marca, de modo que $\|Y\|_a\le Ca^2(1+t)$ para $Y=J_0(t)-jt$. La suma de respuestas de un destino al corte remoto tiene norma $\le Ca(1+T+t+a)$ condicionando en el cono posterior al corte.
* El factor $D^{-1/120}$ de la copia remota absorbe $(Cp^2(1+t))^{p-1}$, pues $1000/120>3$. Con $b\le Cp^2\log n\le Cn^3$, el término de la entrada queda acotado por $(Cn^7)^{p-1}D^{1-100/12}$. La excepción $T^{-50p}$ cuesta a lo sumo $(Cp^2T)^pT^{-25p}$. Todo ello está acotado uniformemente en $p,t$ tras ajustar los $n$ acotados.
* Para las áreas de III.69 se usa el valor medio con factor $p-1$ y el peso **sin separar**. El conteo truncado explicado en §6 cuesta $Cpb^3\mathbb E(|Y|+4b)^{p-2}$. Las excepciones en volumen $O(T^2)$ cuestan $\le CpT^2(Cp^2(1+t))^p e^{-db/2}$ por Cauchy–Schwarz, que un único $C_*$ absorbe para todos los órdenes. Las colas de los conos fuera del volumen y las áreas entre tiempos cero y $t$ tienen ganancias exponenciales en $T$ y $D$ respectivamente. Las últimas requieren $\ge D-i-1$ avances, $i\le0$.
* Bordes y generador a partir del orden dos cuestan a lo sumo $Cp^2$ veces el mismo peso con dos amplitudes locales, que se truncan a $b$ del mismo modo. Separar en $|Y|\ge4pb$ y su complemento da
$$
m_p'(t)\le Cp^2b^3\big(m_{p-2}(t)+(8pb)^{p-2}\big),\qquad m_p(t)=\mathbb E|Y|^p .
$$
Para $R=C_0p^4\log^{3/2}n$, $8pb\le R$ y $2Cp^2b^3\le R^2$. Inducción a todo tiempo menor que $t$ con los parámetros mayores de $p,t$ da $m_p(t)\le R^p(2+t)^{p/2}$.

Para espacio, `orden.md` 50–62 y `momentos_espacio.md` 14–48, un signo usa la semilla con $t=n/c$. El otro usa el primer avance desde cero de un óptimo iniciado a tiempo $-Dn$ en fila negativa, aquí $D$ fijo grande. Prolongar desde el entero anterior al avance deja dos máximos de duración entera y un error $\le j$. El fallo cuesta en norma $q$ a lo sumo $Cqn e^{-dn^{1/4}/q}\le C'q^3\sqrt n$. Para la semilla o el máximo de $O(n)$ excesos afines, integrar las colas de III.61 cuesta
$$
 C\left(\sqrt{n(q+\log(2+n))}+q+\log(2+n)\right).
$$
Para $H^+$ entre errores de $t$ y $Ct$ se congela la cola al nivel $t$ y encima sirve (Cam). Los dos encadenamientos diádicos a orden $\max(q,4)$ tienen razón $\le 2^{-1/4}$. Resulta (OrdenExplicito) con $Cq^4$ en ambas normas. Con $q=\lceil(\log N)^{b_0+2}\rceil$ se puede elegir, por ejemplo, $C_2=4(b_0+2)+4$ en (ListaRara) para cada $b_0,C_1$ fijos y $N$ suficientemente grande. Al pasar a otra escala $a$ con $\log a\ge(\log N)^{1/C}$ se pide de entrada exponente en $\log a$ mayor que $C$ veces el deseado en $\log N$ y que el costo de la unión.

En `bandas.md` 14–26, a cada $\sqrt s\le u\le s$ de la malla, el óptimo hacia $y$ leído desde $-u$ pierde respecto de la recta a lo sumo $O(u^{2/3})$ por (ListaRara) y el candidato de desplazamiento $\lfloor cu\rfloor$. Los precios $r\pm u^{-1/8}$ dan
$$
 |l-cu|\le C u^{19/24}+C u e^{-d\sqrt{\log s}}.
$$
Se elige $8\kappa<d$. La monotonía de la fila en cada camino cubre entre cortes y los primeros $\lceil\sqrt s\rceil$ tiempos desde el destino con margen dentro de $R_s=s/L_s^8$, $L_s=e^{\kappa\sqrt{\log s}}$. El fallo cuesta menos de $C_b e^{-(\log s)^b}$ para cada $b$ fijo.

En 31–52 la misma prueba sin error de entrada da el desplazamiento total del óptimo afín. Con $a_s=\sqrt s/L_s^3$, los errores espaciales en $10R_s$ son menores que $a_s$ a todo exponente fijo de fallo. El óptimo estacionario confinado da $|X_y-(V_y-js)|\le a_s$ porque cualquier candidato de la banda sólo cambia por ese error al sustituir la entrada. El piso cero del máximo restringido no actúa por $|X_y|\le s^{2/3}$. Lo mismo vale para el libre $W_y$ por las dos posiciones iniciales. Para $y'=y+\lceil4R_s\rceil$ las dos diferencias espaciales dan $|X_y-X_{y'}|\le2a_s$. Las variables $V_y,V_{y'}$ son iid por disyunción de las regiones deterministas de relojes. Cada cola respecto de una mediana $d_s$, a distancia $4a_s$, se acota por el doble del fallo de $|V_y-V_{y'}|\le4a_s$. Como $\mathbb E X_y=0$ y las segundas normas son $O(s)$, $|d_s-js|\le5a_s+o(1)$. Así el umbral $\sqrt s/L_s^2$ de (AhorroCaracteristico) tiene holgura de un factor de orden $L_s$.

En 56–62 se puede fijar un testigo antes de añadir un Poisson de tasa $1/(\sqrt s L_s)$ en una región determinista de volumen $\le sL_s$. La segunda media de la densidad es $\le e^{1/L_s}$. La ganancia $\sqrt s/(4L_s)$ por ocupación de media duración excede dos veces el umbral anterior para $s$ grande. Se paga la unión de hasta $s^2$ destinos y se vuelve a la ley ordinaria por Cauchy–Schwarz. En particular (PocoTiempo) es para origen libre y región fijada antes de mirar el fondo.

## 4. Ley con peso en III.77

En `testigos.md` 7–27, $\mu$ es la integral en los cortes de $\mathbb E\sum_i\mathbf1_{J_i(u)}$ con la prueba indicada. Cada lista de precios $b_{i,k}$ y $J_i$ se decide en los relojes posteriores a $u$. El déficit es $D_i=\max_k(h_k+b_{i,k})-h_i\ge0$. Para $w(z)=\exp((\log(2+z))^B)$, $A=\sup_z\mu(D_i\le z)/w(z)$, se introduce $A_*$ incluyendo $\Phi(|\eta_k|)=\exp((\log(2+|\eta_k|))^{2B})$ en el numerador y tomando supremo también en $k$ medible en el futuro. Es finito por (GradExp), independencia y $\mu(1)<\infty$.

En 37–57, en la clase con máximo de cobros hasta $a$ en la losa reciente de duración $L$, se acota el aumento de $h_i$ por $a(1+Y)$ con $Y=\max_{0\le l<a}|\eta_{i-l}(u-L)|$. El máximo con los mismos precios no baja. De ahí la condición necesaria al corte viejo $D_i^{\rm viejo}\le z+a(1+Y)$. Dados futuro y pasado viejo, el costo de un ensayo de probabilidad condicional $\le\delta$ intersectado con la clase es $\le\delta$ en la primera hasta $\lceil16L\rceil$ y $\le C\sqrt\delta e^{-da}$ en las clases diádicas restantes por (Cam). La condición necesaria sólo depende de las dos partes fijadas. Al integrar, el perfil viejo tiene la misma ley conjunta con el futuro que el actual. Para $2^{l-1}<Y\le2^l$ se paga
$$
 a A_* w(z+a(1+2^l))/\Phi(2^{l-1}).
$$
Si $z\ge(a(1+2^l))^2$, la variación del logaritmo del peso es acotada, por debajo se limita por $C(\log(2+a))^B+C(1+l)^B$. La suma converge por el exponente $2B$ y da (PruebaPeso) con $A_*$.

Para (SitioPeso) se aplica esta versión a la cobertura de III.63 de una excedencia grande $v$. El costo logarítmico en la escala $m$ es $\le C[(\log(2+\ell))^B+(\log(2+v))^B+(3/2)^{B(m+1)}+1]$ y el término negativo es de orden $v(C_*^{(3/2)^m-1})^{1/3}$. La suma deja $C\exp(C(\log(2+\ell))^B-d'v)$. A $\ell=0$ integrar a partir de $v_0$ contra $\Phi'$ cuesta $\le A_*/2$ eligiendo $v_0$ grande. Hasta ahí basta $\Phi(v_0)A$. Así $A_*\le2\Phi(v_0)A$. Este paso evita un supuesto de cola exponencial **bajo el peso**.

En 62–87, los precios intermedios $z_1+\Delta/4,z_2-\Delta/4$ separan velocidades en $\ge4d_0\Delta^3$ por (SecantesUmbral). La tolerancia $d_0\Delta^4 t/16$ en tres máximos dividida por el salto de precio $\Delta/4$ cuesta $\le3d_0\Delta^3 t/4$. Con $t'\ge t$ la probabilidad por comparación es $\le C(1+t')^2 e^{-d_1\Delta^8t^2/t'}$ por (Gauss) y los conos, también si $t'-t<1$ usando (Cam). Para $n\le d_0\Delta^3t$ las trayectorias a los dos destinos en orden invertido al inicio se encuentran. El intercambio ordena las dos diferencias aun si el horizonte mayor corresponde al precio menor.

Con $T=s^{100}$, $T_m=T^{(3/2)^m}$, $\Delta_m=1/(s(m+1)(m+2))$, el exponente antes de constantes es $\Delta_m^8 T_m^{1/2}$. La razón a $T_m^{1/3}$ es
$$
 \frac{s^{(100/6)(3/2)^m-8}}{((m+1)(m+2))^8}\longrightarrow\infty
$$
uniformemente en $m$ por crecimiento de $(3/2)^m$. También $n\le C_1s$ cumple la condición de encuentro. Para justificar la cobertura en el propio equilibrio, fijar un nivel $J$, comparar hasta la recta redondeada de horizonte remoto $U\in[T_j,T_{j+1}]$, $j\ge J$, y promediar en $U$ antes de enviar $J$ a infinito. Al corte $-T_J$ las pruebas de índices menores son posteriores, y las marginales discretas de la entrada convergen en variación total tras truncar el cono. El residuo es $\le\sum_{m\ge J}Ce^{-dT_m^{1/3}}$. A horizonte $T$ las dos rectas de pendientes $r\pm s^{-1}$ se comparan por afuera con equilibrios de pendientes $r\pm 2s^{-1}$ en la ley ordinaria. El error $\sqrt T(\log s)^C=o(s^{-4}T)$ y el cambio de centro $2n/s=O(1)$ dejan margen.

Lo transferido por (PruebaPeso) es el evento de la **recta determinista**, junto con los fallos del encaje, todos funciones de los relojes recientes. Para $b_1>b_0+B+1$, la pérdida de raíz cuadrada en probabilidad y el costo de duración quedan absorbidos. Esto prueba (SumaPeso). En 92–94, el umbral $\sqrt{R_a}(\log a)^C=o(\sqrt a/L_a^3)$ y la holgura de III.76 permiten las mismas pruebas con los destinos elegidos por el futuro. Si se elige un sitio usando la losa examinada, hace falta unir sobre la lista determinista antes de elegirlo. En III.78 se cumple este requisito.

## 5. Prueba adversarial de (AristaLibre) en III.78

**Orden a diferentes tiempos, aristas.md 7–35.** La afirmación más fuerte de que $Q-P$ es monótona es falsa. Si el destino temprano es la fila cero, no hay marcas tempranas en $-1,0,1$, el tardío es la fila uno y después del primero sólo suenan cero y uno en ese orden en estas tres filas, los valores de $Q-P$ en $-1,0,1$ son $+\infty,2,+\infty$. Es un suceso de probabilidad positiva y a nivel dos aparecen dos cambios de lado. Hay un solo cambio de izquierda a derecha del tipo que se cobra.

Para probarlo en general, si $F$ es temprano en $x$, su acceso es un intervalo. Dentro de él la condición $Q>P+l$ es la unión en $y$ de $H(k,y)+C_y>H(k,x)+l$. Para $y\le x$ cada condición corta un intervalo inicial. En efecto, de una opción exitosa en $k_2$ y un acceso a $x$ en $k_1<k_2$ se obtienen por cruce el acceso a $y$ en $k_1$ y la desigualdad en esa fila. Para $y\ge x$ se obtiene un intervalo final. Las filas que sólo llegan a $G$ caen todas del lado estricto. Así el lado $Q\le P+l$ es un intervalo en la lista viable. Cuando $G$ es temprano se intercambian los dos destinos tomando nivel $-l-1$ por integralidad, y es el otro lado el que forma un intervalo. A tiempos iguales basta Monge con la orientación pertinente. Siempre hay a lo sumo una arista consecutiva $i,i+1$ con $Q_i-P_i\le l<Q_{i+1}-P_{i+1}$. Las continuaciones óptimas hacia el destino propio preservan el lado, por empalme si se perdiera la desigualdad, así que los dos máximos son no decrecientes hasta el tiempo temprano.

**Presupuesto de errores, 40–51.** Sea $H_0=\log(2+h)$, $h=r_0\lceil1+z\rceil$. Con los parámetros de (EscalasLibres),
$$
 \log P\asymp\log Z\asymp H_0^4,\quad
 \log L\asymp H_0^{16},\quad
 \log a\asymp\log S\asymp H_0^{64}.
$$
El costo logarítmico de $w(Z)$ es $O(H_0^{400})$ y el de (PruebaPeso) a duración $S$ es $O(H_0^{6400})$. Para obtener un error $\le C_b A e^{-(\log h)^b}$ tras un número polinómico en $S$ de pruebas, basta pedir en las probabilidades ordinarias exponente en $\log h$ mayor que $\max(6400,b)+2$. III.75 permite fijar ese orden antes del umbral de tamaño y después tomar $h$ suficientemente grande. En lo que sigue $D(t)=\exp(\kappa\sqrt{\log t})$.

**Primera adición, 53–68.** La banda hacia $i$ es determinista al fijar el futuro. Con $D_i\le z$ y salvo errores, un óptimo ordinario se queda en ella. Añadir intensidad $\lambda=12h/P$ le da al menos $6h$ cobros con probabilidad condicional $\ge3/4$. El volumen $V$ satisface $\lambda^2V\le Ch^2/D(P)^8$. Bajo la ley aumentada, el fallo de que la densidad sea $\le2$ tiene cota
$$
 C\exp[-d\min\{1/(\lambda^2V),1/\lambda\}].
$$
El mínimo domina cualquier potencia de $\log h$ porque $\log D(P)\asymp H_0^2$. Este fallo se evalúa bajo la ley original con auxiliares, y (PruebaPeso) permite descontarlo aun en $D_i\le z$. Para que cambie una fila exterior se requieren más de $8P$ avances desde el borde de la banda en tiempo $P$ a tasa a lo sumo dos. En el interior se limitan los cobros por $40P$ y los gradientes en los dos cortes por $P$ dentro de $60P$. Se paga $O(P^2)$ en las alturas y en los precios de los vecinos, absorbido por $Z=W^4$. Lejos, $z-6h\le-3h$. El evento $E$ se cumple en el ambiente aumentado. Al imponer densidad $\le2$ y soltar las otras restricciones se obtiene $\mu(D_i\le z)\le C\mu(E)+\text{error}$.

**Selección, 73–79.** Fijados la entrada en $u-S$ y el futuro posterior a $u$, Mecke múltiple integra la lista de cobros en tiempos ordenados, las filas y las decisiones, incluida la lista vacía. Por prioridad determinista cada realización contribuye una sola vez. A lista insertada $\pi$ fija, su valor $Y_\pi$ queda fijo. La selección excluye certificados mejores o de prioridad anterior. Un certificado sigue siendo factible al añadir marcas porque se pueden omitir cobros verticales. Sustituido $Y$ por $Y_\pi$, las restricciones restantes de $E$ son cotas superiores en alturas o condiciones de precios. Así $E_\pi$ es decreciente en el fondo. No se añade aquí ninguna condición de regularidad del ambiente. Para descartar listas irregulares se vuelve al ambiente completo con $D_i\le Z$ y se unen las bandas hacia todas las filas en radio $3S$ en todos los cortes de duración $L$. Cada segmento del óptimo recorre un intervalo lateral de longitud $\le2R_L+2$, así que se retiran $O(1)$ cajas por tramo.

**Segunda adición, 84–105.** En el fondo, con la lista insertada fija, la nueva intensidad adicional es $40Z/S$ en las cajas restantes $\mathcal R_\pi$. Si se cumplen $E_\pi,Q_\pi$, el rival exterior gana una Poisson de media al menos $10Z$. Una ganancia $>3Z$ viola la cota $Y_\pi+Z$. Por monotonía y condicionando sólo para elegir el rival antes de la adición,
$$
 \mathbb P_+(E_\pi)\le
 \mathbb P(E_\pi,Q_\pi^c)+Ce^{-dZ}\mathbb P(E_\pi).
$$
Para la desigualdad inversa de medida no se puede tratar el conteo en $\mathcal R_\chi$ como Poisson una vez elegido $\chi$. La lista insertada no tiene puntos en $\mathcal R_\pi$. Tras reintegrar se usa el conteo ordinario de la unión fija de cajas y se restan sólo $O(S/L)$ conteos de cajas retiradas. Se imponen las tolerancias $(1+\sqrt V)(\log S)^{B_2}$ a la unión y a cada caja de volumen $V$, con $B_2$ suficientemente grande para el presupuesto anterior. En todas las listas regulares así controladas,
$$
 |\log(d\mathbb P_+/d\mathbb P)|\le
 C Z^2 D(S)^{-8}
 +CZ(\log S)^{B_2}\left(D(S)^{-4}+D(L)^{-4}\right)=o(1).
$$
En efecto $\log D(L)\asymp H_0^8$ domina $\log Z+B_2\log\log S=O(H_0^4+B_2\log H_0)$. La izquierda integrada es al menos $\mu(E)/2$ menos errores. También $e^{-dZ}w(Z)$ es admisible. Se sigue (RivalExterior).

**Rival disjunto, 109–114.** A $\pi$ fija, la búsqueda en una mitad de un camino que no cobra marcas de $\pi$ es creciente en el fondo. La restricción es sobre sus cobros, y en esa mitad el origen se deja libre. Se aplica Harris al indicador de esta búsqueda y al negativo del indicador de $E_\pi$. Para la prueba fresca, las secciones de la región retirada tienen tamaño $\le CR_L\le D(a)$ pues $\log D(a)\asymp H_0^{32}$ frente a $\log L=O(H_0^{16})$. Hay $O(S)\le a^2$ destinos para $h$ grande. Por (PocoTiempo), el factor fresco es menor que cualquier $C_b e^{-(\log h)^b}$. El otro factor se integra a lo sumo a $A w(Z)$, que se absorbe escogiendo un exponente mayor. Las listas irregulares se pagan separadamente. Esto prueba (RivalInterior).

**Aumento y conteo, 119–137.** En $E$ y salvo errores, $|h_{i+1}-Y|\le h$. Los óptimos hacia todas las filas a distancia $\le W$ de $i$ se confinan en la unión de las cajas, y en cada mitad tienen precio centrado $\ge-\sqrt a/D(a)^2$. Se prueba en las dos mitades para todas las filas en radio $3S$. Las posiciones aleatorias de corte se escogen sólo después de la unión. Con $j_1=i+1$ y $b_*=Q_{j_1}-P_i$, el nivel admisible más cercano satisface $|l-b_*|\le Z+1$. En efecto los excesos de los dos bordes del intervalo respecto de $b_*$ se acotan por $b_{i,i}$ y $b_{i,j_1}$. Las candidaturas de $i,j_1$ dan
$$
 0\le F-P_i-Y\le Z,\qquad -h\le G-Q_{j_1}-Y\le Z.
$$
Quedan $|l-(G-F)|\le5Z$ y ambos máximos de lado a distancia $\le2Z$ de sus cotas terminales. Sus ganadores están dentro de $W$ y tienen altura $\ge Y-2Z$.

Si ambos máximos fueran constantes, seguir desde sendos ganadores iniciales las dos continuaciones óptimas. En cada corte realizan la altura ordinaria, pues una mejora de prefijo haría crecer el máximo de su lado. Si el primer camino se encuentra con $\chi$ y más tarde lo hace el segundo, el empalme a través de $\chi$ da $M_l^G-M_l^F\le l$ por la clasificación del primer origen. El orden opuesto da $M_l^G-M_l^F>l$. Se distinguen los instantes anterior y posterior a una marca. Por incompatibilidad, en una mitad uno de los caminos no se encuentra con $\chi$. La ausencia de rival exterior le deja menos de $S/4$ de ocupación exterior en toda la losa, y por tanto al menos $S/4=a/2$ en las cajas retiradas en la mitad disjunta. Éste es el rival interior excluido. El argumento de `avances/extincion_marca.md` 188–216 sólo usa aquí empalmes anteriores a los dos destinos.

Se fija un ancla común antes de $-N-S$. Hay $\le10Z+1$ niveles posibles en todos los cortes juntos. Para cada nivel hay a lo sumo una arista por corte. El último aumento de un máximo en la losa alcanza el rango terminal de longitud $2Z$. Por integralidad hay $\le2Z+1$ aumentos relevantes por máximo, incluido un salto desde $-\infty$. Cada uno se cobra por a lo sumo $S$ unidades de tiempo. Por consiguiente
$$
 \mu(D_i\le z)\le CSZ^2+C' h^{-1}A.
$$
Las constantes del error son uniformes en $r_0$ grande porque las condiciones se plantearon en $h$ con $z\le h$. Fijar ahora $r_0\ge2C'$ suficientemente grande. El cociente $SZ^2/w(z)$ está acotado, puesto que $64<100$. El supremo $A$ era finito por el cono a horizontes fijos, así que se absorbe $A/2$. La constante final es independiente de $N$ y de ambas coordenadas de ambos destinos.

**Amplitudes, 141–149.** Para las dos inserciones en $i,i+1$ del intercambio, $X_F>0$ implica $h_i+f_i+P_i>F$ y $d_F=(1+P_{i+1}-P_i)^+$. Si $d_G>d_F$ entonces $1+h_i+f_i+Q_{i+1}>G$ y $d_G\le(1+Q_{i+1}-Q_i)^+$. Esto fuerza $J_i$ incluso si falta un acceso cruzado. Por integralidad $D_i=\max(F-P_i,G-Q_{i+1})-h_i\le f_i$. En la clase $n\le m_i+k_i<n+1$ con $m_i=f_i+f_{i+1}$ y $k_i$ número de antecesoras, para $n$ grande hay algún gradiente de módulo $\ge n/4$ o $k_i\ge n/4$. La cola de $k_i$ se obtiene limitando la profundidad por $\lfloor n/40\rfloor$, con costo $3^{\lfloor n/40\rfloor}/\lfloor n/40\rfloor!$, y contando marcas en la banda de ese radio en una unidad. (SitioPeso) o (PruebaPeso) a duración uno dan $Ce^{-dn}w(n+1)A$, sumable aun con un peso exponencial pequeño porque $\log w(n+1)=o(n)$. Así se obtiene (ContactoLibre) en cada orientación.

## 6. Área con peso y cierre de III.79

En `difusivo.md` 23–53 interpreté por separado el costo en el ambiente de partida y en el de llegada. Con $a,k$ dos coordenadas terminales distintas de la lista $(h_0(t),h_0(0),h_D(t))$ y $u<0$, en la notación de `momentos_tiempo.md` 72–104,
$$
 I_{ak}=\int_0^{(d_k-d_a)^+}\min(X_a,X_k+s)\,ds .
$$
Al deslizar la inserción sólo importan filas vecinas. Con $H=h^{i+1,i}=h^i\vee h^{i+1}$, $X=H-h^{i+1}$, $U=H-h^i$, $d=h^{i,i+1}-H$, se separa el recorrido $U+d$ en $U$ seguido de $d$ porque toda coordenada con $U>0$ alcanza en $d$ el máximo posible $(1+b_i'-b_{i+1}')^+$. Aquí $b_q'=h_q+f_q$. En el otro recorrido la coordenada $k$ relativa a $H_k$, al nivel $H_a+z$, es $\max(-X_k,d_k-d_a+z)$. En la ruta partida es $\max(-X_k,z)$ si $z<0$, y $(d_k-d_a+z)^+$ si $z>0$. Integrar el módulo de la diferencia en $-X_a<z<d_a$ da $I_{ak}+I_{ka}$. Si $d_k\ge d_a$, sólo contribuye el tramo negativo con longitud $\min(X_a,X_k+s)$ para $0<s<d_k-d_a$. Si $d_k<d_a$, los tramos negativo y positivo suman $\min(X_k,X_a+s)$ para $0<s<d_a-d_k$. El valor medio para $\phi(y)=y^{p-1}$ cuesta $(p-1)(|Y|+2m_i)^{p-2}$. El signo no requiere ordenar los destinos. A $u>0$ la respuesta en tiempo cero se anula y el resto es el fallo de cono de §3.

Sea $\nu$ la medida ordinaria en ambiente, filas y cortes de $[-T,0)$ multiplicada por $I_{ak}$, y $B_i=m_i+k_i$. En el ambiente de partida $I_{ak}\le m_i^2$ y el área positiva exige $X_a>0,d_k>d_a$. Por (ContactoLibre), $\nu(B_i\ge l)\le Ce^{-dl}$. Para el **otro peso** se precisa, a cada entero $l\ge1$,
$$
 \int_{B_i\le l} (|Y|+2m_i)^p\,d\nu
 \le C l^3\mathbb E(|Y|+4l)^p .
$$
El factor exterior $C$ es independiente de $p$. Lo comprobé como sigue.

1. Anclar antes de $-T-1$. Contraer las $k_i\le l$ antecesoras de $(i,u)$ en la unidad anterior por $l/(l+1)$ desde el extremo izquierdo. Una marca vecina anterior a una movida también se mueve si está en esa unidad. Se conserva todo orden en filas iguales o vecinas, y se recupera el conjunto por la definición de antecesoras. Las operaciones en filas a distancia mayor conmutan. En los símplices de tiempos el jacobiano inverso es $\le(1+1/l)^l\le e$. Basta examinar $2l+3$ filas hasta detectar exceso. No hay factor de multiplicidad.
2. Insertar en $i$ uniformemente en el hueco final de longitud $1/(l+1)$ y en $i+1$ al tiempo $u$. No había marcas de $i-1,i,i+1$ en ese hueco. Todas las observaciones terminales están después de la transformación. En la nueva realización $|Y'-Y|\le2l$. Se conserva $(|Y'|+4l)^p$ entero como mayorante del peso.
3. Si $I_{ak}>0$, los nuevos valores finales son $a'=b_i'+P_i^a+d_a$, $k'=1+b_i'+P_{i+1}^k$. El máximo estricto para $P_s^k<P_s^a+k'-a'$ es no decreciente por continuación óptima a $a$. Justo antes de la segunda marca, $i$ queda excluida por igualdad y $i+1$ no califica en ninguno de los dos cortes. Después, $b_i'+P_i^k\le k'-d_k<k'-d_a$, así que entra $i$. Los otros puntajes a $a$ no superan el antiguo valor $a$. El salto alcanza $a'-d_a$ y cruza al menos $X_a$ niveles de $[a'-2l,a']$. Además $I_{ak}\le l X_a$.
4. Por Mecke para pares reales, la primera marca sólo puede ser la última de $i$ anterior a la segunda. En cada ambiente de llegada la diferencia $k'-a'$ y la variable $Y'$ son comunes a todos los pares. Los niveles se cuentan una vez por monotonía. El total truncado cuesta $\le e(l+1)l(2l+1)\mathbb E(|Y|+4l)^p$, como se requería. Si se evaluase el peso separadamente en los diferentes ambientes de partida, el argumento de niveles no lo acotaría.

Para $p>2$ par, en $l-1<B_i\le l$ Hölder con exponentes $p/2,p/(p-2)$ da
$$
 \int (|Y|+2m_i)^{p-2}\,d\nu
 \le C\sum_{l\ge1} e^{-2d(l-1)/p} l^{3(1-2/p)}(\|Y\|_p+4l)^{p-2}
 \le C_p(1+\|Y\|_p^{p-2}).
$$
Para $p=2$ basta la masa total. La uniformidad aquí es para cada $p$ fijo. Los bordes de la corriente a cero y $t$ se pagan ahora por Hölder y (GradExp), conservando la misma potencia de $\|Y\|_p$. Los términos remotos y las áreas de tiempos positivos cuestan $O_p(1)$ por el cálculo previo. El generador y la continuidad absoluta de $m_p$ dan $m_p'\le C_p(1+m_p)^{1-2/p}$ casi en todas partes. Integrar la derivada de $(1+m_p)^{2/p}$ prueba $\|J_0(t)-jt\|_p\le C_p\sqrt{1+t}$.

En `difusivo.md` 63–70, para $t=n/c$ y $Q=h_{-n}(0)-h_0(0)-rn$, la diferencia es exactamente $Y-Q=h_0(t)-h_{-n}(0)+rn-jt$. Por III.76 su norma $p$ es $\le C_p\sqrt n e^{-d\sqrt{\log(2+n)}}$, usando norma doble cruda $O_p(n)$ en la excepción. Por traslación $Q$ tiene la ley de $S_n-rn$. El encadenamiento diádico a orden mayor que dos prueba
$$
 \left\|\max_{k\le n}|S_k-rk|\right\|_p\le C_p\sqrt n
$$
para todo $p\ge1$ fijo. La triangular inversa y $\|Y\|_2\ge\sqrt{jt}$ dan uniformemente $\operatorname{Var}(S_n)/n\ge j/c-Ce^{-d\sqrt{\log(2+n)}}$. La identificación de la varianza límite requiere otro argumento.

En 75–100, la coincidencia de dos corrientes o sumas ordenadas exige una desviación de al menos $d n\delta$ en una marginal. Markov de orden $\ge2p$ recupera (ObjetivoLibre) en la ley ordinaria. La suma de raíces de (BalanceUmbral) queda $O(\sqrt m)$ por orden cuatro, y entonces $\lambda_m(T)\le C(m^2/T)^{1/3}$. Las elecciones $n=\lceil C_0 h^{-2}\rceil$, $T=C_1 n^2$ en `adelantar.md` 40–55 dan $\ge n/(8T)\gtrsim h^2$ para la diferencia de secantes. El ajuste del perfil interpolado se comprueba sumando en niveles diádicos los máximos de incrementos reescalados por $2^{k\gamma}$ con $\gamma<1/2-1/p$, $p>2$, cuya serie de normas converge. Para (IncrementoComparador), la suma a comparar antes del signo de alturas es la de índices $1-\lfloor bn\rfloor$ a $\lfloor an\rfloor$. El otro miembro conserva la Poisson independiente de (ConvexoColas), que centrada, dividida por $\sqrt n$ y cambiada de signo converge a la normal indicada por expansión de su función característica. Los primeros momentos pasan por uniformidad de segundos momentos. Esta comparación unidimensional no identifica un proceso de incrementos independientes.

## 7. Controles reproducibles y referencias

Como prueba de refutación finita enumeré las palabras de longitud $0$ a $3$ en tres filas $0,1,2$ hasta el primer destino y de longitud $0$ a $2$ adicionales hasta el segundo, todas las filas terminales y ambas orientaciones. Tomé exterior izquierdo inaccesible, las tres semillas de altura cero para obtener los premios de cada origen y niveles de $-6$ a $6$. En $9\,360$ pares de listas nunca hubo dos cruces ascendentes a un mismo nivel. Para cada par examiné las $27$ alturas en $\{-1,0,1\}^3$ y las dos inserciones en $1,2$. De $252\,720$ casos, $15\,239$ cumplieron $X_F>0,d_G>d_F$, entre ellos $192$ con ambos accesos cruzados. En todos se verificaron $J_1$, $D_1\le f_1$, el máximo estricto previo $\le F$, el posterior $=F'-d_F$ y el aumento sobre $F$ de al menos $X_F$. La enumeración sólo controla las convenciones finitas. El argumento uniforme es el de §§5–6.

Para la parada y la desigualdad maximal en §2 comprobé las hipótesis de los resultados 3.23 y 3.39 de [J. C. Watkins, Stochastic Processes in Continuous Time, versión de 14 de diciembre de 2007](https://public.econ.duke.edu/~get/browse/courses/883/Spr15/COURSE-MATERIALS/Z_Papers/notesc.pdf). La martingala inversa se toma continua a derecha con el reloj revelado en el extremo. Las paradas son acotadas. La independencia de la continuación de los relojes se obtiene aproximando la parada por arriba en mallas diádicas y comprobando primero cilindros de un número finito de filas.

Para Mecke múltiple, el teorema 4.4, fórmula (4.11), de [G. Last y M. Penrose, Lectures on the Poisson Process, versión de 21 de agosto de 2017](https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf#page=42) permite el producto de conteo de filas por tiempo de Lebesgue, de intensidad sigma finita. Se usan integrandos no negativos o de valor absoluto integrable. El orden temporal de la lista está incorporado al integrando. El [teorema 20.4 del mismo texto](https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf#page=229) da Harris con funciones cuadrado integrables. A datos y lista fijos se toma como segunda función el negativo del indicador decreciente. No se pide asociación tras condicionar en la selección.

## 8. Versiones

Se comparó el cuerpo de cada original con `manuscrito_forma.md`. Tras excluir los dos renglones añadidos de navegación, los cambios de nivel de los títulos y las rutas de los enlaces, no hubo diferencias. Cada línea $l\ge3$ del original corresponde a $n+l+1$ en el manuscrito, donde $n$ es la línea del título.

| Capítulo | Archivo | Título en el manuscrito |
|---|---|---:|
| III.72 | oscilacion.md | 1958 |
| III.73 | ventanas.md | 2020 |
| III.74 | estirado.md | 2126 |
| III.75 | orden.md | 2215 |
| III.76 | bandas.md | 2282 |
| III.77 | testigos.md | 2351 |
| III.78 | aristas.md | 2450 |
| III.79 | difusivo.md | 2604 |

Fechas de modificación locales y huellas SHA-256 de las versiones usadas. Las rutas parten de la raíz del proyecto. La presencia en la lista no implica revisión íntegra de una fuente auxiliar.

```text
2026-12-13 23:40:06 -0300  c702a48ce313680973ab22f3015a99b6e36dacc84375eaf49370244e21234610  avances/objetivo_2/forma/oscilacion.md
2026-12-13 23:31:07 -0300  81b66ee85660c0466d52cd0eaee6c4dab4cca993ab749be12104ee53fe4d056a  avances/objetivo_2/forma/ventanas.md
2026-12-13 22:30:18 -0300  5ff40caeb6be3b3d4e3f611a10861ee24e32fc3047785a103b59d402403406b7  avances/objetivo_2/forma/estirado.md
2026-12-13 22:31:07 -0300  9c958e85d965ce308e9778cb87cf59802ab6ad6e826f4bb041fc02552698a8cd  avances/objetivo_2/forma/orden.md
2026-12-13 22:31:35 -0300  c1f2a5c5bc97894f45c68651c1c537d3ddb817a5d6aad5db9d0524c9e2772cab  avances/objetivo_2/forma/bandas.md
2026-12-13 22:33:09 -0300  b446e9e3d39d2012491280be639caa6d2f20b9c3c616066a11960cbba2efc035  avances/objetivo_2/forma/testigos.md
2026-12-13 23:32:23 -0300  383984825e5ca43d3e5ca4da5d3762e22b114afa64cd098cc52a5dd89a4aecfd  avances/objetivo_2/forma/aristas.md
2026-12-13 22:41:07 -0300  028a437bd4957c861413b60c2eaac9fac04aceb9a63b2465d9a9bf82b46c0bff  avances/objetivo_2/forma/difusivo.md
2026-12-13 23:42:17 -0300  1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25  avances/objetivo_2/manuscrito_forma.md
2026-12-13 16:11:21 -0300  7aee037f6303ef625d33f477aef0583e097a15064e3c36035fb7d0b648c66991  avances/prueba_objetivo.md
2026-12-13 16:08:41 -0300  7e28fdaaeda2bfee40256ee112c23d9aaa9bd7e772a506992de1fbf377416fa6  avances/extincion_marca.md
2026-12-13 15:59:16 -0300  01498969b6329d93a62322fb0952b164a3f9336ed8d19e624f28149b12d40245  avances/candidato_estricto.md
2026-12-13 17:22:03 -0300  efa282d28b9351096c0f1876dc5e67e9f335c05ed733ae641cc7ae28b832b9fa  avances/objetivo_2/presion.md
2026-12-13 23:32:23 -0300  b68013866c326de8aee7209313d37967431cc92bb47b96c2dedaa0f373643921  avances/objetivo_2/forma/cruces.md
2026-12-13 23:40:06 -0300  669cca7bf0230a086590cd08389aebc14b61a550ec8485ae14b76c91245edfb3  avances/objetivo_2/forma/poisson.md
2026-12-13 21:30:53 -0300  e0074de208a575f187541ca9c281b07faec482e9d14d45867b2c9268817abcbb  avances/objetivo_2/forma/limite_colas.md
2026-12-13 21:34:40 -0300  144225f6a4723edf7619a14a86f16d6901a28bd7527dacb4a3d2417dffa21312  avances/objetivo_2/forma/conectores.md
2026-12-13 21:35:25 -0300  7b5e62a65e7d22d60dff61b10090cb2f044010bd18132c456eb951b4440e53fa  avances/objetivo_2/forma/concavidad.md
2026-12-13 23:32:23 -0300  5697935a1af390f6f1c743df3ba3d192eeb210bea1dea5839da3b4764f8c3dc2  avances/objetivo_2/forma/puntual.md
2026-12-13 23:32:23 -0300  5b4ea9568f0d47e1dd983e34cca24bf006bf59061d89b96efe2a0cc8660e5db1  avances/objetivo_2/forma/modulo_v.md
2026-12-13 21:46:53 -0300  4bc97e36d6e365bb1bf5bb04a7de0496d63acd34a09d672db325e6b142075ed9  avances/objetivo_2/forma/encaje.md
2026-12-13 23:32:23 -0300  c76e56dadf7d37a9e39c9eae3b11387aaf0b74b2736cb87399f1cd41da3a569c  avances/objetivo_2/forma/subcuadratica.md
2026-12-13 21:51:06 -0300  ecdaedf2562a14000b33e0d1a9a1253470ae46a12dee2161b6487cfbec7e9124  avances/objetivo_2/forma/densidad.md
2026-12-13 23:31:07 -0300  9b14d01745efaf160e316900a519a95332824ce62c3bc7beb650952fcd9577d5  avances/objetivo_2/forma/dos_bloques.md
2026-12-13 21:54:55 -0300  46f7ff1057945e11358374ffac50ad7a95f81d25eb0c95d8092dfac4ca2bfe0f  avances/objetivo_2/forma/adelantar.md
2026-12-13 22:03:04 -0300  9231750ee7d73043ff62938988832ed5a3cca5387b94d1c0a1b041457dff0339  avances/objetivo_2/forma/acoplar.md
2026-12-13 22:01:27 -0300  2c96e1099ba387f0c46b1798f8830d39836314a72f6396530c3970c7e9bb1d37  avances/objetivo_2/forma/momentos_tiempo.md
2026-12-13 22:05:04 -0300  89e70757d0cc8e8782227839ff48aa1d5aaa52ec8a852a83df297ef84572e9bb  avances/objetivo_2/forma/momentos_espacio.md
2026-12-13 22:26:07 -0300  acd0cdc4acf2cd1b6eeaf4fd78b6b690fe0bc5b8cf3af665db770a96591a1ebf  avances/objetivo_2/forma/umbral.md
2026-12-12 18:36:08 -0300  0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197  notas/A/OSBD_integrabilidad_bulk.md
2026-12-12 18:36:08 -0300  8501c429bd373fb15e8be83ab1eff72e40ed65a7c8da1a88e08dc73d6e581c9b  notas/B/OSBD_presion_cubica.md
2026-12-12 18:36:08 -0300  980be04acc11db79b873b09a0f80d79cddef8b4aab91db2c67f026eabeec851a  notas/C/OSBD_covarianzas_KPZ.md
2026-12-12 18:36:08 -0300  32fc65cfb5f974f84819db9939c1e4a0045d770eaff62bf6606663b95c120090  notas/D/OSBD_obstruccion_CPo.md
2026-12-12 18:36:08 -0300  4ca3ab3cba04105914b4d2846bbec112d28b2ccf34dc0d623fdaabf14187848e  notas/E/OSBD_limite_singular.md
2026-12-12 18:36:08 -0300  f9f0033dcfd40ca4e2480600b81e59afe80a9ef5c6e2cd7884f4a2cb77160ecb  notas/F/OSBD_Bernstein_apertura.md
2026-12-12 18:36:08 -0300  4c3522746b7ad563c730bf0e3bb303b169d20a1a81d6444fb2e99cd5bd708079  notas/G/OSBD_RepQ_mejora_polinomica.md
2026-12-12 18:36:08 -0300  a3e05cbfc389a1afa216a193c80f5245cd2c3f35e46b25b72550b5b55c55caa2  notas/H/OSBD_dos_futuros.md
2026-12-12 18:36:08 -0300  24dc17c62c30bcaa47017d0d31f9ed21138b93e5e0d47743a8d171ed42de4b70  notas/I/OSBD_varias_lineas.md
```
