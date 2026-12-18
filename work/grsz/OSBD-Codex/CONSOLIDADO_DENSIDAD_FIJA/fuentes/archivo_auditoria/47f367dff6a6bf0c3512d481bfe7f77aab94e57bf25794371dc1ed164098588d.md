# El adjunto a partir de la comparación local

15 de diciembre de 2026, Santiago de Chile. Segunda lectura matemática adversarial interna de N202 §7 y N203 §§7–11. Las líneas de la tabla se cuentan desde el título, incluidas las vacías. Las horas son locales, UTC−03. Revisé las implicaciones abstractas y la dirección de sus usos. Esta revisión no verifica de nuevo los teoremas externos ni la obtención de las hipótesis microscópicas en OSBD.

## 1. Dictamen y corte de las fuentes

**Verificado en esta lectura.** Se puede quitar (Adj) de las hipótesis de 70 y obtenerla para **cada** campo con el nivel absoluto. También se puede quitar la media con deriva de (Est) si se mantiene (Par) uniforme sobre todas las duraciones. Los tubos aproximados de N203 §10 bastan para ambas conclusiones y para comparar las transiciones. El argumento de contacto con una sola barrera trasladada y la extensión a datos semicontinuos superiores funcionan. No encontré una implicación rota en las propuestas examinadas.

| Fuente | Líneas | Modificación | SHA-256 |
|---|---|---|---|
| [N202 · integral_referencia](integral_referencia.md) | 128–154, 199–373 | 2026-12-15 00:21:43 | 5810898aa59e30c4cbf907dbff0ddaf9bf3f214a045c2ad86d04d74fda5350de |
| [N203 · integral_barreras](integral_barreras.md) | 24–170, 172–455 | 2026-12-15 00:22:18 | 2e207c55049839ef19ff6551f77e1bff78d628298ce5d7df368b9d639d6006e4 |
| [70 · interfaces](../prueba/70_interfaces.md) | 5–132 | 2026-12-14 18:03:43 | 1cf4752eab6f1febbb5319c3c21ec7ed2a28599b86b6a87c3f293bd83838843b |
| [71 · barreras](../prueba/71_barreras.md) | 3–112 | 2026-12-14 18:06:35 | 34052a0a5bb94c282a69f42c080734bd3288ea45bb23774e04c2dc1e7c9f200a |
| [72 · transición](../prueba/72_transicion.md) | 3–87 | 2026-12-14 18:11:30 | facb095b5bc658a279856730dfd699876f64a15104b50397d5b04df805c2aa2c |
| [73 · referencia](../prueba/73_referencia.md) | 5–52 | 2026-12-14 18:21:05 | f04608ef9a2e3e78118dbc4f881decff82bde52577fcacca983db6c2160b723a |
| [74 · OSBD](../prueba/74_osbd.md) | 22–26, 43–75 | 2026-12-14 22:45:07 | a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22 |
| [75 · tubos](../prueba/75_tubos.md) | 3–18, 60–72 | 2026-12-14 18:24:02 | b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863 |
| [76 · conclusión](../prueba/76_conclusion.md) | 3–9 | 2026-12-14 18:24:09 | 831245e42aff766849e8485fa7cd3badda2027913a94c359cdd4d9510b59ca0f |

**Relación entre las dos pruebas.** Matemáticamente N202 §§7.1–7.5 y N203 §§9.1–9.4 son una misma prueba. N202 empieza con dos orientaciones de un campo y observa al final que un salto común sirve para distintos campos. N203 elige desde el inicio el salto de la segunda ley y compara una pareja con la imagen de la otra. Ambas requieren la misma factorización en tres probabilidades, el mismo tratamiento del primer tramo invertido y la misma inversión después de integrar el nivel completo. Un error en cualquiera de esos tres lugares afectaría a las dos. La ruta microscópica de 73 L7–43 es lógicamente distinta.

**Variantes nuevas para otra lectura.** En §9 doy una prueba con inclinaciones reales a una sola longitud que evita el límite formal de 70 L62–84. En §8 doy un paso directo de la igualdad de medidas a todos los datos. En §10 propongo una extensión a una cota de covarianza entre grupos de observaciones. Las conclusiones ya verificadas no dependen de estas variantes.

## 2. Hipótesis, ley y respuesta con deriva

Conservo la geometría de 70 L5–13 y (Par) de L15–21. A tiempos $0<t\le1$ supongo la ley conjunta browniana de los incrementos de $B\beta$ y (Tubos) de L27–32, o su variante aproximada de §6. Aquí $B(x;y)=t^{-1/3}P_t(t^{2/3}x;t^{2/3}y)$, $\beta$ es bilateral anclado de varianza 2, independiente del núcleo y del acoplamiento de auxiliares. La medida de pares es
$$
 \nu_{P,t}(\Psi)=\int_{\mathbb R}dz\,
       \mathbb E\Psi(z+\beta,z+P_t\beta),\qquad
 \theta(h,k)=(-k,-h).
$$
La ley del browniano es la ordinaria. Las cotas son uniformes en las constantes de las hipótesis y en la duración individual indicada. No hay un supremo aleatorio sobre las duraciones. Uso «rápido en $D$» para una cota $C_jD^{-j}$ para todo $j>0$.

**Recorte.** En unidades de $B$, la suma en cajas de 70 L46–55 cuesta $C_p\sum_{n\ge0}(n+1)^{1-p/4}$, finita para $p>8$. El máximo browniano diádico da crecimiento de orden $(1+|x|)^{3/4}$ con control de todos los momentos. En un destino determinista trasladado a cero, al restar el nivel inicial, una deriva de constante de Lipschitz $c_0$ deja la mayorante
$$
 -x^2+c_0|x|+Z(1+|x|)^{3/4}
$$
y el competidor $-Z$ como cota inferior. El valor absoluto de la corriente y el radio de **todos** los óptimos tienen momentos de todo orden uniformes para $c_0$ acotado. Se puede limitar el origen a radio $D$ y truncar el valor a $[-D,D]$ con excepción rápida. Este recorte depende todavía del núcleo real de la losa. Para $t\le T$ en unidades originales la cota global tiene un control $C_T Z$ por el cambio de escala. Los incrementos de salida y el momento en cero dan (Salida) de 70 L55–60 sin independencia entre ambos.

**Deriva.** Rehice el argumento de N203 L236–289. Para $t\le1$ fijo en unidades originales, $Y=P_t\beta$ y $\lambda\in\mathbb R$, inclino la ley conjunta por dos densidades
$$
 R_L=\exp\{\lambda\Delta_{-L,L}\beta-2L\lambda^2\},\qquad
 S_L=\exp\{\lambda\Delta_{-L,L}Y-2L\lambda^2\}.
$$
Ambas integran uno por las respectivas leyes de incrementos. Escribo $\nu,\nu'$ para las probabilidades inclinadas, dependientes de $L$. Bajo $\nu$, el campo sigue independiente y la entrada tiene deriva $2\lambda$ en $[-L,L]$ y derivada cero fuera, con empalme continuo. Para $X_t=Y-\beta$, los dos $X_t(\pm L)$ son ajustados bajo $\nu$ por el recorte con deriva acotada. El cociente $S_L/R_L=\exp\{\lambda(X_t(L)-X_t(-L))\}$ implica
$$
 \nu(E)\le e^{|\lambda|K}\nu'(E)+
    \nu\{|X_t(L)|+|X_t(-L)|>K\}.
$$
Basta esta dirección. Para bloques deterministas disjuntos de largo $b$ en $[-L/2,L/2]$, el promedio de un test acotado de una misma lista de incrementos desde el extremo izquierdo converge en probabilidad bajo $\nu'$ a su media browniana con deriva $2\lambda$. Son independientes porque se inclinó precisamente el proceso de incrementos de salida. La desigualdad transfiere la convergencia a $\nu$, tomando primero $L\to\infty$ y después $K\to\infty$. La acotación transfiere las medias.

Para cada bloque se acoplan bajo $\nu$ la entrada inclinada y $\beta^\lambda(x)=\beta(x)+2\lambda x$ con el mismo ruido. Coinciden en $[-L,L]$. Para cada destino de la lista la distancia al borde es al menos $L/2$ y el recorte sirve bajo ambas derivas. Por tanto la diferencia de esperanzas tiende a cero uniformemente en el bloque. Para la deriva global la expectativa es la misma en todos los bloques por estacionariedad espacial. Tomar el extremo izquierdo en el menor punto de la lista y restar luego el nivel de cualquier otro incluye ambas ramas del browniano. Resulta
$$
 P_t\beta^\lambda-(P_t\beta^\lambda)(0)
          \ \stackrel{\rm ley}=\ \beta^\lambda.
$$
Composición e independencia extienden esto a cada $t>0$ y dan aditividad de $m_t(\lambda)=\mathbb E(P_t\beta^\lambda)(0)$. Sólo se separa el nivel mediante equivariancia por constantes. Condicionar en él y seguir usando la ley browniana de la salida reanclada sería injustificado.

En $x=\lambda t+t^{2/3}w$, completar el cuadrado deja
$$
 (P_t\beta^\lambda)(0)=t\lambda^2+\beta(\lambda t)+t^{1/3}
  \sup_w\{\widetilde\beta(w)+D_t(\lambda t^{1/3}+w)-w^2\},
 \quad D_t(v)=B(v;0)+v^2 .
$$
Aquí $\widetilde\beta$ es el browniano en incrementos desde $\lambda t$ reescalado y puede depender de $\beta(\lambda t)$. En las cajas trasladadas por $\lambda t^{1/3}$, (Par) y la suma ponderada unidimensional dan una primera norma uniforme para el supremo. El competidor cero controla la parte negativa. Por tanto $|m_t(\lambda)-t\lambda^2|\le Ct^{1/3}$. Aplicar a $nt$ y dividir por $n$ prueba $m_t(\lambda)=t\lambda^2$. Con $\lambda=u t^{-1/3}$ resulta la segunda mitad de (Est). En particular basta el dato $u=0$ de incrementos en 74 L45–75. El signo es consistente con $r'=r-2u\sigma/(\tau S^{1/3})$, pues al sumar $ri$ a la entrada de pendiente $r'$ aparece $+(r-r')i$ y por tanto $+2u x_i$. En 73 se debe seguir justificando al menos esa marginal antes de utilizar esta ruta.

La uniformidad en todas las duraciones importa. Añadir $a(t-s)$ al campo desplaza la media en $at$, conserva composición, la marginal de incrementos y (Par) a tiempos cortos. El error normalizado $at^{2/3}$ impide (Par) uniforme en las duraciones grandes para $a\ne0$. El argumento anterior usa esa uniformidad al dividir por $n$.

## 3. Los tres factores de una excursión

Comparé N202 L208–243 y N203 L295–323 contra 70 L62–132. En unidades de la losa fijo $Q\ge64$, $l=\sqrt Q$, $D=l/8$, $a\le b$ y una lista $\mathcal Y\subset[a,b]$ que incluye los dos extremos. Con $Y=B\beta$, pongo
$$
 U_r=Y(a)-\beta(a-r),\quad
 W=(Y(y)-Y(a))_{y\in\mathcal Y},\quad
 V_r=\beta(b+r)-Y(b).
$$
El sombrero sustituye cada $Y(y)$ por $\beta(y)+\widehat X(y)$, usando una sola lista de auxiliares que puede ser mayor. $W_0$ es el vector correspondiente de $\beta$. Sea $Z$ de ley $Y(0)-\beta(-l)$ en un experimento independiente de una de las dos leyes, fijo para toda la comparación a esta duración. Escribo $\rho=\operatorname{Ley}(Z)*N(0,2(Q-l))$ y $\check\rho$ para su reflejo.

**Control de signos y de coeficientes.** En 70 L64–73 la inclinación normalizada de dos intervalos de largo $L$ es $T_L(p,q)$. Hasta grado fijo sus coeficientes tienen normas de crecimiento polinómico en $L$. Al comparar longitudes $L\le L'\le2L$ con recorte común de radio $L$, las partes gaussianas exteriores se integran a uno. La probabilidad de que el recorte falle es rápida. Cauchy–Schwarz y suma diádica dan el límite formal $H$. Para la derivada respecto del parámetro de la inclinación diagonal real, el factor que queda tras extraer la densidad es polinómico en $L$ y $\Delta_{-L,L}\beta-4Lu$, este último centrado **bajo** la inclinación. La comparación con el mismo recorte vale para ambas derivas detenidas. De aquí la convergencia de las derivadas y $\partial_z H(u,u;0)=u^2$ como serie. No se necesita una cota exponencial de la corriente.

En el vértice entre inclinaciones $p$ a la izquierda y $q$ a la derecha el coeficiente de $X$ en la salida es $p-q$. El ciclo con uno y dos intervalos, tras localizar todos los vértices en una lista, da para $F(p,q)=H(p,q;p-q)$
$$
 F(0,p)F(p,0)=1,\qquad F(0,p)F(p,q)F(q,0)=1.
$$
Por tanto $F(p,q)=J(p)/J(q)$ con $J(p)=F(p,0)$. Derivar en $p$ y luego poner $p=q=u$ da $J'(u)/J(u)=u^2$ porque $H(p,q;0)=1$. Resulta $J(u)=e^{u^3/3}$. La corriente real se repone antes de usar estacionariedad, que no se exige de los auxiliares.

Para los huecos de salida $[a-l,a]$ y $[b,b+l]$ el factor de corrección de la inclinación de entrada es
$$
 e^{-uX(a-l)+wX(b+l)}e^{uX(a)-wX(b)}.
$$
Los incrementos de salida en esos huecos son independientes de $W$. Con la lista aumentada, los dos factores exteriores se separan del centro por (Tubos). Los incrementos de entrada ajenos a los tres grupos tienen factores normalizados de media uno. En el centro se pueden completar los dos huecos por la misma razón. Al restituir las variables verdaderas, los extremos dan $F(0,u)F(w,0)=e^{(-u^3+w^3)/3}$. Despejar deja
$$
 \mathbb E[e^{uU_l+wV_l}\phi(W)]
 =e^{l(u^2+w^2)+(u^3-w^3)/3}\mathbb E\phi(W_0)
 +O_{m,j}((1+|\mathcal Y|)l^{-j})
 \tag{1}
$$
coeficiente a coeficiente hasta grado $m$, para $|\phi|\le1$. El segmento de longitud arbitraria $b-a$ sólo figura dentro del test. Cada cambio de lista de localización cuesta una potencia fija de $l$ por la raíz de la probabilidad de excepción de la lista. Esto permite usar la lista original de la malla en el lado izquierdo con sombreros, aunque difiera de la empleada para demostrar (1). El caso $a=b$, $u=w$ hace desaparecer la corriente, como exige el incremento de longitud $2l$.

Por (1) con lista unitaria y $w=0$, $\mathbb E e^{uZ}=e^{lu^2+u^3/3}+O_{m,j}(l^{-j})$ formalmente. Con $Z'$ independiente de la misma ley, $(Z,-Z')$ contra $W_0$ independiente reproduce el lado derecho de (1) al orden requerido. Al multiplicar se aumenta primero el orden de error para absorber los coeficientes de crecimiento polinómico. El signo de $-Z'$ es esencial. Los verdaderos escalares de una excursión de largo central cero comparten la corriente, así que su independencia exacta a longitud $l$ no se desprende de las marginales.

**Convolución.** Para $v=(\widehat U_l,\widehat V_l)$ y $v^*=(Z,-Z')$, ambos momentos absolutos de orden $m$ son $\le C_m l^{m/2}$. Para el primer par se usa la cota de la corriente verdadera y $D^m C_h D^{-h}$ en la excepción, con $h>m$. Las extensiones de $l$ a $Q$ se hacen con incrementos de entrada independientes del centro localizado y entre sí, incluso cuando el segmento cruza cero. El núcleo y todos los auxiliares son independientes del browniano entero. Para $g$ la densidad de covarianza $2(Q-l)I_2$, desarrollar $g(z-v)$ hasta grado $m-1$ deja resto de norma integrada $\le C_m Q^{-m/2}|v|^m$. En cada término un test acotado de la terna, integrado contra $\partial^\nu g$, induce un test del centro de norma $\le C_\nu Q^{-|\nu|/2}$. Aplicar (1) a los momentos correspondientes cuesta en total
$$
 C_m Q^{-m/4}+C_{m,k}(1+|\mathcal Y|)Q^{-k/2}.
$$
Elegir $m\ge4j,\ k\ge2j$ prueba, para variación total contra tests de módulo a lo sumo uno,
$$
 \left\|\operatorname{Ley}(\widehat U_Q,\widehat W,\widehat V_Q)
 -\rho\otimes\operatorname{Ley}(W_0)\otimes\check\rho\right\|_{\rm TV}
 \le C_j(1+|\mathcal Y|)Q^{-j}.
 \tag{2}
$$
No se invierte una serie de momentos. Ambos productos comparados tras convolución son probabilidades. Proyectar permite descartar cualquiera de los dos escalares.

## 4. El nivel al invertir y el historial adaptativo

Revisé N202 L245–298 y N203 L325–346 contra 71 L3–13 y 59–78. En unidades originales sean
$$
 \ell=d^{2/3},\quad q=\ell^{0.99},\quad L=Q=q/\ell,\quad
 M=L^2,\quad \alpha=q^{0.49},\quad x_0=-q\lceil L/q\rceil .
$$
La malla tiene $N=O(\ell^{-1})$ celdas de largo $q$ y $H=O(\ell^{-10.01})$ vértices en total al subdividirlas con paso $\le\ell^{10}$. Escribo $Y=P_d\beta$. En la ley de pares y en su imagen por $\theta$, llamo $I,O$ a los perfiles presentados al lector. En cada caso impongo $|I(x_0)|\le M$ y normalizo por $2M$. A browniano, núcleo y auxiliares fijos, el cambio de variable $z\mapsto w=I(x_0)$ tiene jacobiano absoluto uno. Así $w$ es uniforme en $[-M,M]$ independiente de todos ellos y las parejas son exactamente
$$
\begin{array}{c|cc}
 & I(x)&O(x)\\ \hline
 +&w+\beta(x)-\beta(x_0)&w+Y(x)-\beta(x_0)\\
 -&w-Y(x)+Y(x_0)&w-\beta(x)+Y(x_0).
\end{array}
\tag{3}
$$
En la fila inversa $w=-z-Y(x_0)$. Ambas filas satisfacen $O-I=Y-\beta$. Al localizar se sustituye $Y$ también en $x_0$ en las dos columnas de la segunda fila y se mantiene fijo $w$. En particular no queda una dependencia oculta del desplazamiento absoluto en los tramos posteriores.

El lector ideal empieza en $I$ con valor $w$. Al leer sin cambio recibe incrementos brownianos en la malla de la celda. Al saltar de $I$ a $O$ recibe $\sqrt\ell$ por un incremento de ley $\rho$, y de $O$ a $I$ por uno de ley $\check\rho$. Los datos nuevos son independientes de lo anterior dada la instrucción. Basta definir la ley de las respuestas solicitadas.

Agrupo por visitas al perfil que contiene $Y$, aunque esté en la primera columna. En orientación directa una visita completa desde $a_0$ hasta $b_0$ recibe, en unidades $\sqrt\ell$, el trío de (2) con $a=a_0/\ell,\ b=b_0/\ell$. En orientación inversa recibe sus tres negativos. El primer salto físico ahora va de $O$ a $I$, el segundo de $I$ a $O$. Sus leyes ideales son precisamente $\check\rho$ y $\rho$. Los incrementos brownianos internos conservan su ley al negarlos. En el inicio inverso $a_0=x_0$ falta el primer salto. Se usa la marginal del centro y el retorno en (2), sin condicionar en el escalar descartado. Al parar en el perfil con $Y$ se descarta el retorno. Se cubren el cambio inmediato, el único vértice $a_0=b_0$ y una lectura completa en el perfil inicial inverso.

Para extremos deterministas de un tramo completo, el prefijo usa $w$, incrementos hasta $a_0-q$ y auxiliares en centros $\le a_0-2q$. El tramo usa incrementos internos a $[a_0-q,b_0+q]$ y auxiliares en $[a_0,b_0]$. Los incrementos posteriores empiezan en $b_0+q$ y sus centros son $\ge b_0+2q$. El prefijo inicial inverso se reduce a $w$. Hay independencia conjunta de los datos nuevos por interiores disjuntos de incrementos y separación de centros mayor que $2\ell D$. Se entiende (Tubos) para restricciones a sublistas separadas aunque queden centros de la lista completa sin consultar. Independencia de variables individuales dos a dos no justificaría este paso.

Para un prefijo numérico fijo y cada final posible, incluida la modalidad de terminación, restrinjo la ley del tramo al indicador de las decisiones que dan ese final. El retorno aún no se usó al decidirlo. La variación total de las imágenes de las medidas restringidas se acota por (2), sin dividir por la probabilidad del final. Para cada prefijo la suma da un núcleo de masa uno porque todas las proyecciones provienen de la misma lista localizada. En el ideal se pueden sortear de antemano datos independientes por celda e instrucción. Para cada itinerario determinista la ley física localizada es el producto de los tramos restringido por sus decisiones, por las separaciones anteriores. Al sumar se recupera la construcción por núcleos, sin afirmar independencia condicionada en un final aleatorio. El ideal es el mismo en ambas agrupaciones.

Hay a lo sumo $2(N+1)$ finales marcados por inicio y $N+2$ pasos completando con decisiones inertes. Contracción de variación total y telescopio dan por orientación un costo
$$
 C_j\{H D^{-j}+(N+2)^2(1+H)Q^{-j}\}.
 \tag{4}
$$
El primer sumando corresponde a localizar toda la malla. Para $j=4000$ los exponentes en $\ell$ son al menos $9.99$ y $27.99$. El costo es rápido en $\ell^{-1}$ eligiendo $j$ después del orden deseado.

## 5. Contactos, una sola traslación relativa y tasa

El argumento de N203 L172–234 permite mejorar N202 L300–335. Para $f,-g$ semicontinuas superiores con soportes activos no vacíos contenidos en $[-L/2,L/2]$, tomo $F(x)=f(x-a)+u$, $G=g$, con $a,u$ uniformes independientes en intervalos fijos acotados de longitud positiva. Las formas pueden depender de $d$ y ser aleatorias, independientes conjuntamente de la muestra de (3), de su localización y de los desplazamientos. Condiciono primero en las dos formas. Los extremos se toman en celdas cerradas, de modo que un pico aislado irracional o en una frontera cuenta. La medibilidad de los supremos resulta de la intersección del hipógrafo con un compacto para umbrales fijos y de la extracción de testigos convergentes para umbrales trasladados.

**Recuento sin pérdida de diámetro.** Para una forma $f$ de soporte compacto arbitrario y $Y_*=f-\beta$ defino $E_i(c)$ como la existencia en $[i,i+1]$ de un valor a distancia a lo sumo $c$ del máximo global. Sea $B_n$ el supremo de $\sum_{i\in J}\mathbb P(E_i(5))$ para todas esas formas y $|J|\le n$. Es finito antes de absorber, por $B_n\le n$. Los dos incrementos vecinos $b_-=\Delta_{i-1,i}\beta$, $b_+=\Delta_{i+1,i+2}\beta$ son normales independientes de varianza 2 independientes de los demás incrementos enteros y de los puentes. Al cambiarlos por $b_{-}-6,b_{+}+6$ y reconstruir desde el ancla, $Y_*$ aumenta en 6 en la celda salvo una constante global, con transición en las vecinas. En $E_i(5)$ todos los máximos nuevos quedan en $[i-1,i+2]$. Para $W_i=\max(|b_-|,|b_+|)\le K$ el cociente de densidades antigua sobre nueva es $e^{3(b_+-b_-)+18}\le e^{6K+18}$. El primer máximo sin modificar se cuenta en a lo sumo cuatro ternas, incluso en fronteras. Así la suma de esta parte es $\le4e^{6K+18}$.

Si $m\le W_i<m+1$, sustituir el par por cualquier elemento de $[-1,1]^2$ altera el browniano por una función de oscilación $\le2(m+2)$, aun en celdas vecinas del ancla. Dado el resto de los incrementos y los puentes, la sección de $E_i(5)$ en esa corona, si no es vacía, fuerza toda la caja pequeña en $E_i(c_m)$ con $c_m=5+2(m+2)$. Esto acota la probabilidad de la corona con el evento por
$$
 a_m\mathbb P(E_i(c_m)),\qquad
 a_m=\mathbb P(W_i\ge m)/\mathbb P(W_i\le1)\le C e^{-m^2/4}.
$$
También se obtiene integrando dos pares independientes, sin seleccionar un testigo. Agrupo en celdas de largo entero $r_m=\lceil(c_m/5)^2\rceil$. Cada celda grande recibe a lo sumo $r_m$ índices de $J$ y hay a lo sumo $n$ celdas consultadas. La escala browniana deja tolerancia $\le5$ y otra forma admisible. Por tanto
$$
 B_n\le4e^{6K+18}+B_n\sum_{m\ge K}a_m r_m .
$$
Elijo $K$ fijo para que la suma sea menor que $1/2$, absorbo y luego hago $n\to\infty$. Se obtiene una constante absoluta, también para celdas de largo $\alpha^2$ y tolerancia $5\alpha$ por escala. El supremo en las formas se tomó antes del límite, lo que cubre soportes crecientes.

**Lectura y rechazo.** En (3), salvo una excepción rápida, ambos perfiles oscilan conjuntamente a lo sumo $\alpha$ en cada par de celdas y cada uno a lo sumo $\ell^3$ en los subintervalos. En efecto se usan los incrementos brownianos de cada perfil y la diferencia puntual de norma $p$ acotada por $C_p\sqrt\ell$ en los vértices de celda. Los cocientes $\alpha/\sqrt q=q^{-0.01}$ y $\alpha/\sqrt\ell=\ell^{-0.0149}$ crecen como potencias. En la malla fina basta $\ell^3/\ell^5=\ell^{-2}$. Puede exigirse $\alpha/2$ en vez de $\alpha$. Estas probabilidades son anteriores a cualquier decisión.

En la regla de 71 L84–92, al entrar en cada celda la condición del otro perfil ya está certificada, al principio por el vacío. Si la del otro perfil en la siguiente es segura se lee el perfil actual en ésta. Si falta, se exige seguridad del actual en ambas antes de cambiar. Las certificaciones desde el valor conocido son válidas por la oscilación conjunta. Fuera de la excepción no hay aceptación falsa frente a la malla. Con valores fijados de todos los incrementos y desplazamientos, las pruebas de malla y las continuas determinan cada una un intervalo de $w$ que puede ser vacío, pues ambos perfiles se trasladan por $w$. Cada uno de sus dos umbrales cambia en $\le\ell^3$. Cortar por $[-M,M]$ no aumenta la medida de la diferencia simétrica, que es $\le2\ell^3$. No aparece el número de puntos ni un factor $M$ en este costo.

Si ambas pruebas son verdaderas y se rechaza, en $J_x=[x,x+2q]$ para algún $x=x_j$ faltó seguridad de los dos tipos. Con $S=\sup_{J_x}f(\cdot-a)$ y $B_0=\inf_{J_x}g$, ambos finitos, el nivel conocido $z_j$ satisface $B_0-2\alpha\le z_j\le S+u+2\alpha$ y $|z_j-I(x)|\le\alpha$. Evaluando en los puntos de los extremos de barrera resulta
$$
 \begin{split}
 I(x)-S-3\alpha&\le u\le I(x)-S+\alpha,\\
 I(x)-B_0-\alpha&\le 0\le I(x)-B_0+3\alpha.
 \end{split}
 \tag{5}
$$
Además $I\ge F$ e $I\le G+\alpha$ en los soportes respectivos. Se necesitan, en todos los puntos,
$$
 f(y-a)-S-4\alpha
 \le I(y)-I(x)\le g(y)-B_0+4\alpha .
 \tag{6}
$$
La primera desigualdad permite incluso $3\alpha$. La de la derecha requiere la diferencia entre los dos perfiles. Se eliminan las decisiones y el segundo perfil de las condiciones necesarias. Para $x,a$ deterministas, las dos condiciones son de monotonía opuesta en las ramas de incrementos orientadas desde $x$ hacia afuera. En cualquier lista finita, inducción en los incrementos independientes y comparación con copia independiente en una variable dan la cota por el producto de probabilidades. Para pasar a todos los puntos se eligen máximos de cada forma en celdas cerradas de mallas que refinan allí donde sean finitos. Hacia cada punto activo hay testigos que se aproximan con valor al menos el del punto. La continuidad de $I$ permite la intersección numerable. Este argumento usa la ley marginal de incrementos de $I$ sin condicionar en que el lector alcanzó $x$.

Para la primera condición promedio en $a$. En el marco de $f$, $z=x-a$ tiene densidad acotada y puede usarse un mismo browniano por estacionariedad de incrementos. Salvo probabilidad $Ce^{-c\alpha^2/q}$ por $z$, la oscilación desde $z$ en $[z,z+2q]$ es $\le\alpha$. Si ocurre la primera condición de (6), un maximizador de $f$ en ese intervalo queda a lo sumo a $5\alpha$ del máximo de $f-\beta$ al descontar el browniano. Cada celda del recuento anterior permite longitud de $z$ a lo sumo $\alpha^2+2q$. Esto da $C\alpha^2$ más la excepción. Para la segunda condición mantengo $g$ fija y sumo sobre $j$. Cada celda de casi máximo de $-g+\beta$ permite $\le C(1+\alpha^2/q)$ índices $j$. El producto anterior, promediado y sumado, cuesta $C\alpha^4/q$ más error rápido. No se necesita otro desplazamiento horizontal.

En la medida sin normalizar, la segunda ventana de (5) restringe $w$ a longitud $\le4\alpha$ y la primera, a $w$ fijo, restringe $u$ a longitud $\le4\alpha$. Los eventos (6) son independientes de estos dos niveles. Por tanto los factores verticales cuestan $C\alpha^2$ sin $M$. Para el error de lectura (4) y las excepciones se restituye $2M$. Si $K^{\pm}_{d,M}(P;F,G)$ es la masa de $I\ge F,\ O\le G,\ |I(x_0)|\le M$ en la orientación indicada, se obtiene
$$
 \mathbb E_{a,u}
 \left|K^+_{d,M}(A;F,G)-K^-_{d,M}(R;F,G)\right|
 \le C\{\ell^3+\alpha^6/q\}
 \le C\ell^{1.9206}=C d^{1.2804}.
 \tag{7}
$$
El mismo resultado vale con signos iguales. Al fijar $q=\ell^{1-\varepsilon}$, $\alpha=q^{1/2-\varepsilon}$, $L=Q=\ell^{-\varepsilon}$ y $M=L^2$, el exponente de $\ell$ es $2-8\varepsilon+6\varepsilon^2$. Esto da $O(d^\gamma)$ para cada $1<\gamma<4/3$ eligiendo $\varepsilon>0$ fijo suficientemente pequeño, con constantes que pueden depender de $\gamma$. El extremo $4/3$ no se obtiene por este cómputo.

Hay una comprobación más corta si sólo interesa eliminar (Adj). Conservar las cuatro traslaciones originales, el argumento de Hölder de 71 L45–55 y el costo de 71 L107–112 basta en ambas orientaciones, por (3) y (6). El exponente $2.9106-1-0.02-0.019604=1.870996>9/5$ da $O(d^{6/5})$ sin el recuento mejorado.

## 6. Tubos con error en altura

Verifiqué N203 L398–447 también cuando se combina con la orientación inversa y (7). Mantengo los cuantificadores de 70 L27–32, incluida la localidad, independencia respecto de todo $\beta$ e independencia conjunta entre grupos. En lugar de coincidencia fuera de una excepción supongo
$$
 \mathbb E\min(1,|\widehat X(y)-X(y)|)\le C_j D^{-j}
 \quad(j>0).
 \tag{8}
$$
Se trunca $\widehat X$ a $[-D,D]$ si hace falta, por la cola rápida del valor verdadero. Para $\delta=\widehat X-X$ en $|\delta|\le1$ se tiene $|\delta|^p\le|\delta|$ para $p\ge1$. En el complemento se usa la norma $2p$ a lo sumo $C_p(1+D)$ y la probabilidad rápida. Así $\|\delta\|_p$ es rápida para cada $p$. Se conservan el ciclo y todos los reemplazos polinómicos de §3 por Hölder. En particular, en la cota de momentos de $\widehat U_l,\widehat V_l$ se usa $\|\widehat X\|_m\le\|X\|_m+\|\delta\|_m$. Para los tests del centro en (1) hay que añadir el factor
$$
 \|\phi\|_\infty+\operatorname{Lip}_\infty(\phi),
$$
pues $\|\widehat W-W\|_\infty\le2\max_{y\in\mathcal Y}|\delta(y)|$. La suma de normas por centro conserva el factor $1+|\mathcal Y|$. Un redondeo arbitrariamente fino de una variable continua puede dar distancia en variación total máxima. No se puede usar (2) para observaciones crudas bajo (8).

Ordeno $a=y_1<\cdots<y_n=b$, admitiendo $n=1$. En el trío de (2) tomo los incrementos sucesivos del centro y los dos escalares exteriores. A cada incremento, incluidos los saltos, añado ruido uniforme independiente en $[-\eta,\eta]$ en unidades de la losa. También a las lecturas de la entrada física. Para un test de módulo uno de esos datos la media en los ruidos es Lipschitz en $W$ con constante $\le2n/\eta$ en norma máxima. Cada incremento cambia en a lo sumo dos veces la diferencia de vectores, y el costo en variación total de trasladar una uniforme en $r$ es $\le|r|/\eta$. Al integrar contra $\partial^\nu g$ de §3 el factor de norma y Lipschitz queda $\le C_\nu Q^{-|\nu|/2}(1+2n/\eta)$. El resto sólo usa la norma suprema. La versión de (2) regularizada cuesta
$$
 C_j(1+n)^2(1+\eta^{-1})Q^{-j}.
$$
Hay que usar un mismo arreglo de ruidos para las lecturas comunes a varios posibles finales. Se puede sortear de antemano por celda, tipo de decisión y entrega elemental. Los ruidos son simétricos, de modo que la ley ideal regularizada sigue siendo la misma en ambas orientaciones. El nivel inicial queda fijo. Por §4 la comparación de historiales **localizados y regularizados** con el ideal cuesta $C_j(N+2)^2(1+H)^2(1+\eta^{-1})Q^{-j}$. No se estima en variación total el cambio del historial físico exacto al perturbado.

Con $\eta=\ell^{20}$ y $j=5000$ el exponente es $50-2-20.02-20=7.98$. Por Markov y (8), salvo excepción de probabilidad $\le C_j H\ell^{-20}D^{-j}$, toda la malla tiene errores de corriente $\le\ell^{20}$ en unidades de la losa. Este último $j$ puede elegirse mayor. Cada incremento mostrado varía en $\le3\sqrt\ell\,\ell^{20}$ y la suma absoluta sobre cualquier trayecto es $O((1+H)\sqrt\ell\,\ell^{20})<\ell^3$. En la orientación inversa entra el error de la corriente en $x_0$ al restar las alturas. También queda cubierto por la cota por incremento.

Exijo buenas oscilaciones conjuntas verdaderas $\le\alpha/2$. El nivel mostrado permite entonces las mismas certificaciones y $|z_j-I(x_j)|\le\alpha$. Para cada uno de los dos umbrales **globales** de malla excluyo la franja de ancho $3\ell^3$ a cada lado. En (7) esto cuesta $O(\ell^3)$ integrando $w$ sin normalizar, pues ambos umbrales dependen del nivel con coeficiente de módulo uno. Fuera de las franjas, si las restricciones verdaderas valen pasan todas las pruebas leídas, y la aceptación fuerza las restricciones verdaderas por las certificaciones y los errores máximos. Sólo queda el rechazo por seguridad con (5)–(6). Se preserva (7), también para los parámetros variables al ajustar los órdenes de error. La coincidencia probada en 75 L60–72 es suficiente para el caso exacto anterior.

## 7. Telescopio y adjunto completo

Según N202 L337–373 y N203 L348–396, para listas activas finitas no vacías $f,-g$ de posiciones y alturas reales, tomo campos exteriores independientes y
$$
 J(s)=\mathbb E\mu\{k\ge R_s^\top f,\ k\le-A_{T-s}^\top(-g)\},
 \qquad F=R_s^\top f,\qquad G=-A_{T-s-d}^\top(-g).
$$
El núcleo a duración cero actúa como identidad. Escribo $K^\pm_d$ sin corte de nivel. Dos equivalencias de orden son
$$
 P_d h\le G\iff h\le-P_d^\top(-G),\qquad
 -P_d(-k)\ge F\iff k\ge P_d^\top F.
$$
En la segunda se exige $k(x)\ge F(y)+P_d(x;y)$ para cada $x,y$. Cambiar $k=-h$ conserva $\mu$. Así
$$
 K^-_d(P;F,G)=K^+_d(P;-G,-F)
       =\mathbb E\mu\{k\ge P_d^\top F,\ k\le G\}.
 \tag{9}
$$
Son identidades para la medida vertical completa. Como la traspuesta actúa primero por la losa final, extraer la losa inicial adyacente de duración $d$ en cada campo da
$$
 \begin{split}
 J(s)&=\mathbb E K^+_d(A;F,G),&
 J(s+d)&=\mathbb E K^-_d(R;F,G),\\
 J(0)&=K^+_T(A;f,g),&
 J(T)&=K^+_T(R;-g,-f).
 \end{split}
 \tag{10}
$$
Las dos formas son independientes de la entrada y de la losa extraída por independencia temporal y de los dos campos. Esto funciona con dos copias independientes de una misma ley. Se ha evitado usar la inversión de 72 L12–17 antes de demostrarla.

Para $f_*=f(\cdot-a)+u$ y $g$ fija, las formas correspondientes tienen, a parámetros fijos, la ley de $F(\cdot-a)+u,G$ por estacionariedad espacial y equivariancia vertical. Se integra en los parámetros después de muestrear las formas. Hay que cortar cada forma **antes** de trasladarla, a $[-L/2,L/2]$. Por (Global), ambas $F_*$ y $-G$ están mayoradas por
$$
 Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2
$$
y cada una tiene un punto conservado de su lista trasladada con valor $\ge-Z$. Para tiempos exteriores cero se usan las propias espigas. En la orientación directa los niveles son $z+\beta,z+P_d\beta$ y en la inversa $-z-P_d\beta,-z-\beta$. Los dos puntos y (Salida) fuerzan $|z|\le Z$ aun con las pruebas espaciales recortadas, aumentando el control independientemente de $z$. El mismo argumento sin la losa central da finitud de $J(s)$.

En $Z\le L^{1/2}$ la parábola domina los términos de orden $C L^{1/2}(1+|x|)^{3/4}$ para $|x|\ge L/2-C$. También $|I(x_0)|\le C L^{5/4}<M$ en ambas orientaciones. En el complemento el costo de cada término es a lo sumo
$$
 2\mathbb E[Z\mathbf1_{\{Z>L^{1/2}\}}]\le2\mathbb E Z^m L^{-(m-1)/2}.
$$
Es rápido para $L=\ell^{-\varepsilon}$, $\varepsilon>0$ fijo. Esto incluye el primer y el último paso y evita comparar directamente los dos intervalos de recorte vertical, que podrían perder orden $\sqrt\ell$.

Por Jensen sobre las formas exteriores, (7) y esos recortes,
$$
 \sup_{0\le s\le T-d}\mathbb E_{a,u}|J_*(s)-J_*(s+d)|
 \le C_{T,f,g,*} d^\gamma
$$
con $\gamma=1.2804$ en (7), o con cualquier $\gamma\in(1,4/3)$ fijado antes de elegir los parámetros. El supremo es exterior. Sumando $n=T/d$ pasos con los mismos desplazamientos se obtiene $CTd^{\gamma-1}\to0$. Los extremos no dependen de $n$. Integrando en $z$ el valor en cada extremo es la media de la parte positiva de la diferencia de los dos umbrales de nivel de las listas. Es continuo en $a,u$ por continuidad de los perfiles y dominación integrable en compactos. Con cero interior a los intervalos de promedio,
$$
 K_T^+(A;f,g)=K_T^+(R;-g,-f).
 \tag{11}
$$

Esta sola fórmula identifica **las medidas de pares**. En $B_n=\{h(0)\ge-n,\ k(0)\le n\}$ son finitas por la fórmula de longitud, y $B_n$ es invariante por $\theta$. Las intersecciones con $B_n$ de los rectángulos de (11) con posiciones y alturas racionales incluyen $B_n$, son estables por intersección y generan la traza boreliana del producto de perfiles continuos. Al crecer $n$ cubren el espacio. Por unicidad de medidas finitas,
$$
 \nu_{A,T}=\theta_\#\nu_{R,T}.
$$
Tomar también $A=R$ da $\theta_\#\nu_{R,T}=\nu_{R,T}$ y por tanto $\nu_{A,T}=\nu_{R,T}$. Para cualquier ley $P$ comparada consigo misma, al poner $k=-h$ en la imagen por $\theta$ queda exactamente
$$
 \int\mu(dh)\,\mathbb E\Psi(h,P_T h)
 =\int\mu(dk)\,\mathbb E\Psi(-P_T(-k),k)
$$
para todo test boreliano no negativo. El núcleo es independiente del perfil de integración en cada miembro. Esto demuestra (Adj) con altura completa, sin extraer de la marginal browniana una independencia condicional.

**Pruebas de falla.** Si en la fila inversa de (3) se hubiera cortado el primer perfil físico, el nivel inicial lógico quedaría en un intervalo trasladado por la corriente y dependiente de ella. Incluso $P h=h+c$, $0<c<M$, conserva la identidad completa y falla con un corte simétrico sobre el perfil de integración de ambos lados, tomando $\Psi(h,k)=\mathbf1_{\{h(0)>M-c/2\}}$. También falla inferir la inversión sólo de las dos marginales de incrementos. En el par $h=z+\beta,\ k=z+\beta(\cdot+b)$, $b>0$, la covarianza de $\Delta_{0,b}h$ con $\Delta_{-b,0}k$ es $2b$, mientras que en el par invertido es cero. Se pueden medir esos incrementos restringiendo el primer nivel a un intervalo de longitud uno. Son contraejemplos a dos atajos sobre pares, sin pretender que satisfagan las hipótesis completas de campos.

## 8. Datos deterministas, semigrupo y una simplificación

La extensión de N203 L449–455 funciona. Para $f$ semicontinua superior con algún valor finito, sin $+\infty$ y con $\limsup_{|x|\to\infty} f(x)/x^2\le0$, se tiene $f(x)\le C_\epsilon+\epsilon x^2$ para cada $\epsilon>0$. A tiempo $T>0$ la parábola y un competidor activo dejan un compacto común de ganadores en cualquier compacto de destinos. La salida es real continua. Absorbiendo el residuo en $C_{\epsilon,Z}+\epsilon x^2+C_Z(1+|y|)^{1/4}$, el máximo de $2\epsilon x^2-(x-y)^2/T$ es $2\epsilon y^2/(1-2\epsilon T)$ para $2\epsilon T<1$. La salida vuelve a pertenecer al dominio. Elegir máximos activos en cada celda cerrada de mallas diádicas y enumerarlos aproxima desde abajo la acción por listas finitas. Hacia cada punto activo hay testigos con valor al menos el suyo. La continuidad del núcleo prueba convergencia puntual y por monotonía y continuidad es uniforme en compactos. Los testigos pueden ser irracionales, por lo que se usa la conclusión de 72 L67–76 para listas reales.

**Variante directa propuesta.** Una vez identificada la medida del par se puede prescindir de elegir versiones de densidades condicionales y de pasar primero por las espigas. Uso el espacio
$$
 C_2=\{h\in C(\mathbb R):h(x)/(1+x^2)\to0\},\qquad
 \|h\|_2=\sup_x |h(x)|/(1+x^2).
$$
Dividir por el peso lo identifica con $C_0(\mathbb R)$, con borelianos generados por evaluaciones racionales. Cada bola abierta de radio finito tiene masa $\mu$ finita por la evaluación en cero y positiva por soporte browniano. Para esto último, dado el centro $h_*$ y radio $\eta>0$, tomar $D$ grande para que $|h_*(x)|\le\eta(1+x^2)/8$ fuera de $[-D,D]$. Aproximar en ese compacto a error $<\eta/8$ tiene masa positiva usando el nivel, una poligonal, incrementos gaussianos y puentes pequeños con ancla en la malla. Desde ambos bordes, los incrementos exteriores son independientes del interior y quedan por debajo de $\eta(1+x^2)/4$ en módulo con probabilidad tendiente a uno por el máximo diádico. Esto da la bola.

Para cada $h_*\in C_2$ se usa una bola de radio $<1/(4T)$ en la que las entradas quedan mayoradas por $C+x^2/(2T)$ y sus niveles en cero tienen una cota inferior común. La acción es continua en $h_*$ hacia $C_{\rm loc}$ para cada núcleo con (Global), por maximización en un compacto común. Para un test continuo acotado de salida, integrar en una bola alrededor de $h_*$ y dividir por su masa da la misma media para los dos campos por igualdad de pares. Al bajar el radio a cero, la continuidad y convergencia dominada dan la igualdad en el centro. Se obtiene así la transición para **cada** dato de $C_2$.

Ahora para $f$ del dominio semicontinuo tomo
$$
 h_n(x)=\max\{-n,\ \sup_z(f(z)-n(z-x)^2)\}.
$$
Cada $h_n$ es continua por coercividad uniforme para $x$ en un compacto y pertenece a $C_2$, pues tiene piso $-n$ y cota superior por el máximo de ese piso y $C_\epsilon+\epsilon n x^2/(n-\epsilon)$ para $0<\epsilon<n$. Se cumple $h_n\downarrow f$ incluso donde $f=-\infty$. Si en algún $x$ la sucesión quedara por encima de un nivel finito mayor que $f(x)$, los testigos de la parte de supremo quedarían en un compacto por el costo con $n=1$ y tenderían a $x$ por el costo con $n$ creciente. Eso contradice semicontinuidad superior. Para cada destino los ganadores de $P_T h_n$ quedan en un compacto por $h_1$ y un punto activo de $f$. Comparar una subsucesión de ganadores con cada $h_j$ fijo y luego hacer $j\to\infty$ da $P_T h_n\downarrow P_T f$, uniformemente en compactos por continuidad y monotonía. Se obtiene toda la conclusión en un solo esquema de aproximación.

**Uso sucesivo.** Para cada $y$ el máximo en $|x|\le m$ de $f(x)+B(x;y)$ es medible en el hipógrafo de $f$ y el núcleo continuo. La condición de alcanzar un nivel fijo es cerrada por extracción de testigos en el compacto y paso al límite en los puntos del hipógrafo al nivel requerido. Tomar el supremo en $m$ y evaluar en destinos racionales da la medibilidad de la salida continua en los núcleos admisibles. La restricción (Global) es medible usando controles enteros y pares racionales. Se puede por ello componer y condicionar sucesivamente en los perfiles intermedios, con losas posteriores independientes. Para un mismo dato determinista, o aleatorio de ley común independiente de todos los núcleos, coinciden las leyes a listas finitas de tiempos. No se identifica así el acoplamiento de varias entradas en un mismo ambiente. El uso de una caracterización del campo en 72 L78–87 sigue separado.

## 9. Variante nueva para revisar · Dos huecos a una sola longitud

La comparación de §3 puede obtenerse sin definir $H$, sin tomar un límite de series y sin derivar en la pendiente una aproximación a la media de la corriente. La observación es que se puede derivar la propia identidad de los dos huecos con centro de longitud cero. Se usan exponenciales reales sólo de incrementos de salida completos o de corrientes previamente truncadas.

En unidades naturales sean $l=8D=\sqrt Q$, $D\ge1$, y
$$
 C_y=\left[\max_{|x-y|\le D}\{\beta(x)-\beta(y)+B(x;y)\}\right]_{[-D,D]},
 \qquad Y^c(y)=\beta(y)+C_y .
$$
El corchete denota truncamiento. Se conserva el mismo núcleo $B$ en toda la lista. Escribo $U_l^c,V_l^c,W^c$ para los datos de §3 con $Y^c$. Para $|p|,|q|\le D^{-1}$ defino
$$
 \begin{split}
 A_D(p)&=\mathbb E e^{p(\Delta_{0,D}\beta-C_0)-Dp^2},\\
 J_D(q)&=\mathbb E e^{q(\Delta_{-D,0}\beta+C_0)-Dq^2},\\
 M_\phi(p,q)&=\mathbb E[e^{pU_l^c+qV_l^c-l(p^2+q^2)}\phi(W^c)] .
 \end{split}
$$
Ambos factores de borde pertenecen a $[e^{-1},e]$ por el truncamiento y la normalización gaussiana. Para $n=|\mathcal Y|$ y $\|\phi\|_\infty\le1$ vale
$$
 A_D(p)J_D(q)M_\phi(p,q)
 =\mathbb E\phi(W_0)+O_j((1+n)D^{-j}).
 \tag{12}
$$
Con (8) se multiplica la cota por $1+\operatorname{Lip}_\infty\phi$. Para $\phi=1$ valen también las dos derivadas parciales de primer orden, una en cada variable, con error rápido.

En efecto, la esperanza de
$$
 e^{p\Delta_{a-l,a}Y+q\Delta_{b,b+l}Y-l(p^2+q^2)}\phi(W)
$$
es exactamente $\mathbb E\phi(W_0)$ por la ley de incrementos de salida. Primero cambiar a $Y^c$ en toda la expresión. La probabilidad de discrepancia es rápida por punto y ambos pesos tienen segunda norma acotada. Para el verdadero se usa que los dos incrementos de salida son gaussianos independientes. Para el recortado se usan los de entrada y los cuatro sumandos acotados por $D$. Las derivadas de primer orden cuestan sólo un factor polinómico en $D$. Luego sustituir las $C$ por los auxiliares de (Tubos) en la lista aumentada por $a-l,b+l$. Con (8) se usa la diferencia en norma de cada corriente y $|e^r-e^s|\le |r-s|(e^r+e^s)$, además de la constante de Lipschitz del test. En cada uno de los tres grupos aparece el factor normalizado de los incrementos de entrada en su entorno. Las partes exteriores restantes se integran a uno. Tras separar los grupos se vuelve a las $C$ en cada esperanza y se completan los huecos del grupo central. Por estacionariedad los factores son precisamente los de (12). En la identidad de las derivadas se hacen los reemplazos con los factores lineales ya derivados, con las mismas cotas polinómicas. No se deriva una desigualdad de errores.

Ahora pongo $a=b=0$, $\phi=1$ y evalúo en $p=q=u$. En el factor central se cancelan las dos corrientes y $M_1(u,u)=1$. Derivando **antes** de evaluar en la diagonal, los incrementos gaussianos centrados se anulan al promediar y queda
$$
 \partial_p M_1(u,u)=-\partial_q M_1(u,u)
 =\mathbb E[e^{u\Delta_{-l,l}\beta-2lu^2}C_0]
 =u^2+O_j(D^{-j}).
$$
En la última igualdad sólo se usa la inclinación real en valores. Como $C_0$ usa incrementos en $[-D,D]$, bajo esa inclinación es exactamente la corriente recortada con deriva global $2u$. El recorte y (Est) de §2 dan la estimación. Las dos derivadas de (12) implican
$$
 (\log A_D)'(u)=-u^2+O_j(D^{-j}),\qquad
 (\log J_D)'(u)= u^2+O_j(D^{-j}).
$$
Integrar desde cero identifica los dos factores con $e^{-u^3/3}, e^{u^3/3}$ hasta error rápido en el intervalo real indicado. Elegir ahora una de las dos leyes como referencia auxiliar y tomar en ella $Z^c=\Delta_{-l,0}\beta+C_0$. Su transformada normalizada es exactamente su $J_D$, pues los incrementos exteriores se integran a uno. Para copias independientes $Z^c,\widetilde Z^c$, independientes de $W_0$, se deduce de (12)
$$
 \mathbb E[e^{pU_l^c+qV_l^c}\phi(W^c)]
 -\mathbb E[e^{pZ^c-q\widetilde Z^c}]\mathbb E\phi(W_0)
 =O_j((1+n)D^{-j})
 \tag{13}
$$
con la misma convención para (8). Quitar la normalización cuesta $e^{l(p^2+q^2)}\le e^{16/D}$. La elección de la ley auxiliar es común a las dos orientaciones.

Para extraer un momento de multiíndice $\nu$ de grado $r$, la diferencia de (13) tiene derivadas de orden $r+1$ acotadas por $C_r(1+D)^{r+1}$ en el rectángulo, por truncamiento y gaussianidad. La diferencia progresiva de pasos $h$ en las direcciones de $\nu$, dividida por $h^r$, aproxima la derivada en cero con error $\le C_r h(1+D)^{r+1}$, por la fórmula integral iterada. Tomo $h=D^{-j-r-3}/(1+r)$ para obtener error $O_r(D^{-j})$. El término de diferencias cuesta a lo sumo $2^r h^{-r}$ por el supremo de (13), todavía rápido al elegir el orden anterior. Así se obtiene la comparación de todos los momentos requerida en §3. La sustitución de $C$ por sombreros en una lista mayor se hace ahora para polinomios. Para la ley auxiliar se puede dejar $Z^c$ o volver a $Z$ por la probabilidad rápida de desacuerdo. La convolución de §3 y la regularización de §6 concluyen. Esta prueba sólo usa la localidad y la mezcla para el radio $D=\sqrt Q/8$ de la malla considerada.

## 10. Variante nueva para revisar · Basta una cota de covarianza entre grupos

La comparación de **historiales completos** en (4) es más fuerte que la necesaria para la aceptación de 71 L86–92. La regla desde un vértice sólo usa su índice, el modo, el nivel mostrado y las barreras fijas. Integrar el nivel absoluto permite separar un prefijo del tramo siguiente por covarianzas de funciones acotadas, sin una construcción simultánea de copias independientes.

### 10.1. Enunciado propuesto

Conservo la geometría, (Par) y los incrementos de equilibrio sin deriva de §2. En las unidades de $B$ uso las corrientes recortadas $C_y$ de §9. Sean dos intervalos deterministas ordenados de interiores disjuntos con dos listas de centros, una en cada intervalo. Cada intervalo contiene los entornos de radio $D$ de sus centros y la distancia entre listas es $>2D$. En cada intervalo se permiten sus incrementos de $\beta$ y el vector de las $C_y$ de su lista. Si $n$ es el tamaño total, pido para algún $k$ fijo y cada $j>0$,
$$
 |\operatorname{Cov}(F_1,F_2)|
 \le C_j(1+n)^k D^{-j}\|F_1\|_{\rm bL}\|F_2\|_{\rm bL}.
 \tag{14}
$$
Cada función es boreliana en los datos de su intervalo. La norma suma supremo y constante de Lipschitz en el vector de corrientes con norma máxima, uniforme en los incrementos brownianos. No se pide continuidad en esos incrementos. Listas vacías no causan problemas por independencia del browniano y el núcleo. El exponente $k$ no depende de $j$. Se permiten intervalos tan largos como se necesite y traslaciones arbitrarias, con las mismas constantes.

La hipótesis (8) implica (14) con $k=1$. Basta localizar las dos listas juntas, sustituir los dos vectores en los tests y aplicar independencia de los grupos y de los incrementos. El costo por variable es rápido por (8) y el recorte de §2. Basta la suma de errores truncados por la cota y la constante de Lipschitz. Otra condición suficiente es la cota de mezcla fuerte para los dos grupos de secciones $B(x;y)$ con $|x-y|\le D$, uniforme en los mismos parámetros y con el mismo crecimiento permitido en el tamaño. Dado el núcleo, los incrementos brownianos en ambos grupos son independientes. Integrarlos deja dos observables acotados de esas secciones. En esta segunda condición ni siquiera se necesita la constante de Lipschitz en (14). No afirmo una equivalencia con (Tubos).

### 10.2. Tramos fijos y ruido en vértices

La prueba de (12) se adapta directamente a (14) usando $Y^c$ sin auxiliares. Los tres grupos ocupan los intervalos de radio $D$ centrados en $a-l,b+l$ y el intervalo central $[a-D,b+D]$. Los incrementos de entrada restantes en la inclinación se integran a uno porque $C$ sólo usa los locales y el núcleo es independiente del browniano. En los factores de inclinación, aisladamente, se pueden truncar a $[-D,D]$ los incrementos gaussianos de largo $D$ que aparecen en el exponente. El error es rápido por cola $\le C e^{-cD}$ y Cauchy–Schwarz, también con los factores lineales de las primeras derivadas para $\phi=1$. No se truncan los incrementos internos de $W^c$. Los factores resultantes tienen norma de (14) a lo sumo polinómica en $D$ por $|p|,|q|\le1/D$, con la norma adicional del test central. Aplicar (14) dos veces, primero a un extremo y la envolvente de los otros dos grupos y luego a éstos. Se restituye el exponente gaussiano y se completan los huecos en la esperanza central. Queda (12) con $(1+n)^k$ y norma del test. Las derivadas con centro unitario siguen siendo rápidas. Así (13) y la comparación de momentos valen para las $C$.

Ahora uso ruido **por vértice y perfil**. Tomo variables $n_i$ independientes uniformes en $[-\eta,\eta]$ en los vértices físicos del perfil con $Y^c$. Los datos de un tramo de $m$ vértices, antes de aplicar el signo lógico y de sumar los ruidos en los vértices de entrada física, se convierten en
$$
 \big(U_Q^c+n_1,\ (W_i^c+n_i-n_1)_{i=1}^m,\ V_Q^c-n_m\big).
 \tag{15}
$$
Se hace lo mismo en el producto de (2). En el desarrollo gaussiano de §3, para un test de módulo uno se integra en los dos escalares contra $\partial^\nu g$ y en los $n_i$ contra su ley producto. El resultado tiene norma de test del centro acotada por
$$
 C_\nu Q^{-|\nu|/2}(1+m/\eta).
$$
En efecto, al pasar de $W$ a $W'$ ambos tienen primera coordenada cero. Cambiar $n_i$ por $n_i+W_i-W'_i$ para $i\ge2$ conserva las observaciones centrales y cuesta a lo sumo $m\|W-W'\|_\infty/\eta$ en variación del producto de uniformes. Para conservar el último escalar se traslada también la segunda variable de integración de $g$ por $W_m-W'_m$. El costo adicional es $\le C_\nu Q^{-(|\nu|+1)/2}\|W-W'\|_\infty$ por una derivada más. Para $m=1$ no hay variación central. El resto usa sólo el módulo del test. Por (13), las diferencias progresivas y la misma convolución, la distancia en variación total para (15) es
$$
 \le C_j(1+m)^{k+1}(1+\eta^{-1})Q^{-j}.
 \tag{16}
$$
Se admiten desplazamientos deterministas de los escalares de borde y las proyecciones inicial o final de §4.

### 10.3. La integración del estado en cada vértice

En las coordenadas de 71 pongo $\beta_\ell(v)=\beta(\ell v)/\sqrt\ell$ y uso $C$ para la corriente de $B$ desde $\beta_\ell$. Sorteo de antemano dos listas independientes de ruidos uniformes en $[-\eta,\eta]$, una por perfil, independientes de toda la muestra. Escribo en los vértices
$$
 D_0(x)=\beta(x)+\sqrt\ell\,n_0(x),\qquad
 D_1(x)=\beta(x)+\sqrt\ell\,[C_{x/\ell}+n_1(x)].
$$
En orientación $e=0,1$ y con $\sigma_e=(-1)^e$, el nivel mostrado del perfil físico $i$ en $x$ es
$$
 w_0+\sigma_e[D_i(x)-D_e(x_0)],\qquad |w_0|\le M.
 \tag{17}
$$
El primer perfil lógico es $i=e$. Integro $dw_0$ sin normalizar. En el ideal uso las reglas de §4 y añado a cada incremento la diferencia de los dos ruidos de vértice multiplicada por $\sigma_e\sqrt\ell$. Al visitar de nuevo un mismo extremo como origen del siguiente incremento se conserva su ruido. La ley ideal, después de integrar todos los ruidos, es común porque el intercambio de los perfiles y el cambio de signo preservan su ley producto. En ambos experimentos el nivel inicial mostrado es $w_0$.

Fijo las barreras y condiciono primero en todos los ruidos del perfil físico 0. Agrupo los tramos por visitas al perfil físico 1, como en §4. En cada índice $j$ comparo los dos experimentos que usan tramos físicos con inicio $<j$ y luego ideales, o bien físicos con inicio $\le j$ y luego ideales. En los dos se sigue desde el nivel alcanzado. Si un tramo anterior atravesó $x_j$ o ya se había terminado, no hay diferencia. Al inicio inverso se trata directamente la excursión inicial por la proyección de (16), pues $w_0$ es independiente y aún no se observó ningún ruido del perfil 1. Si el lector se detiene o lee una celda pura del perfil físico 0, la ley es ya la ideal. Los incrementos futuros de entrada son independientes del prefijo porque los datos de corriente del prefijo sólo consultan el browniano hasta ese vértice.

Queda un salto desde el perfil físico 0 en $x_j$ hacia el físico 1 en $x_{j+1}=a_0$, con eventual retorno desde $b_0\ge a_0$ a $b_0+q$. Antes de ese salto, el valor del estado observado en $x_j$ es
$$
 w=w_0+\sigma_e[D_0(x_j)-D_e(x_0)] .
 \tag{18}
$$
La diferencia es independiente del itinerario por el uso de ruido en vértices. Para cada realización cambio $w_0$ a $w$ con jacobiano uno, manteniendo el indicador del corte original. Este cambio se hace aun para decidir si el prefijo llegó a ese estado. El valor calculado por (18) está definido también en realizaciones que no llegaron.

A $w$ fijo, el indicador del corte, del prefijo llegado al perfil 0 en $x_j$ y de la decisión de saltar usa sólo los incrementos brownianos hasta $x_j$ y centros del perfil 1 hasta $x_j-q$. Para verificarlo, al simular el prefijo se puede devolver cero si en la última celda previa se elige una lectura que terminaría en el perfil 1. No se necesita observar ningún valor interno de esa lectura. En la fila inversa el término $D_1(x_0)$ de (18) usa sólo los datos iniciales disponibles en ese primer grupo. Para el tramo, fijados el final y su tipo, la decisión de que el tramo termine allí y su probabilidad de aceptación con continuación ideal sólo usan nuevos incrementos desde $x_j$ hasta $b_0+q$ y centros del perfil 1 desde $a_0$ hasta $b_0$. Si se detiene antes del retorno se descarta éste. La continuación ideal al volver al perfil 0 depende únicamente del índice y el nivel de retorno, las barreras y los ruidos de perfil 0 ya fijados. En particular no pide memoria del camino que llegó a $x_j$.

Promedio por separado los ruidos del perfil 1 del prefijo y del tramo, independientes entre sí. Obtengo funciones $F_w,G_w$ en los dos grupos, ambas de módulo $\le1$ y norma de (14) $\le C(1+H/\eta)$. En efecto todas las decisiones y la reconstrucción del nivel inicial en (18) usan las corrientes de perfil 1 **sólo** en las sumas $C+n_1$. Trasladar las uniformes cuesta la suma de las diferencias dividida por $\eta$, incluso para el indicador de un prefijo adaptativo. Para el inicio y final fijos no se suma sobre prefijos. Basta simular la regla a partir del $w_0$ de (18) y preguntar si llegó al estado requerido. La separación de grupos es $2q/\ell>2D$ en unidades naturales. Los intervalos de incrementos pueden compartir $x_j$ como extremo.

En $|w|\le 2M$ aplico (14) e integro. Sustituir $\mathbb E[F_wG_w]$ por $\mathbb E F_w\,\mathbb E G_w$ cuesta a lo sumo
$$
 C_j M(1+H)^k(1+H/\eta)^2 D^{-j}
$$
por inicio y final marcados. En $|w|>2M$ ambas integrales están dominadas por la masa del prefijo allí. De (18) y el corte se requiere $|\beta(x_j)-\beta(x_0)|>M-\sqrt\ell(D+2\eta)$. Su varianza es $O(L)$ y $M=L^2$, de modo que el costo es $\le C M e^{-cL^3}$. Para el producto de esperanzas, la diferencia entre $\mathbb E G_w$ y el tramo ideal restringido por esas mismas decisiones es a lo sumo (16), uniformemente en $w$ y en los ruidos del perfil 0. La masa $\int\mathbb E F_w\,dw$ es $\le2M$ por (18). En resumen, para este índice y final la diferencia en la masa de aceptación se escribe como la integral en $w$ de $\operatorname{Cov}(F_w,G_w)+\mathbb E F_w\,(\mathbb E G_w-G_w^{\rm ideal})$, con $G_w^{\rm ideal}$ calculado a ruidos del perfil 0 fijos. No se divide por la probabilidad de alcanzar el índice ni de elegir el final.

Sumar en $O((N+2)^2)$ inicios y finales marcados y quitar el condicionamiento en los ruidos del perfil 0 da un error rápido en $\ell^{-1}$ con $\eta=\ell^{20}$. Por el recorte de §2, salvo probabilidad rápida en la malla, (17) dista del nivel físico verdadero de (3) en a lo sumo $2\sqrt\ell\,\eta$ en cada vértice. El argumento de las dos franjas globales de §6 permite regresar a las barreras exactas. Se recuperan (7), (11), el adjunto y la comparación de transiciones. Este razonamiento sólo pretende comparar la **aceptación** de la regla de 71, sin una cota para cualquier función del historial bajo (14).

### 10.4. Cuantificadores que bastarían

La variante a una sola longitud permite requerir (14) sólo en la relación de escalas de la malla para duraciones pequeñas. Por ejemplo, con
$$
 q=\ell^{4/5},\quad \alpha=q^{49/100},\quad
 Q=L=\ell^{-1/5},\quad M=L^2,\quad D=\ell^{-1/10}/8
$$
se puede usar paso fino $\le\ell^{16/5}$ por subdivisión uniforme, exigiendo oscilación por subintervalo $\le\ell^{31/20}$. La razón entre este umbral y la raíz del paso es al menos $\ell^{-1/20}$ y la excepción es rápida. El número de vértices es $O(\ell^{-17/5})=O(D^{34})$, incluidos los dos centros adicionales de los huecos. Las franjas verticales se integran sin factor $M$ como en §5. El exponente de $\alpha^6/q$ es $1.552$, mayor que $31/20$. Se obtiene costo $O(\ell^{31/20})=O(d^{31/30})$. Así sólo se usarían listas de tamaño $\le C D^{34}$ a ese radio, con órdenes de error arbitrarios. Se conserva (Par) a todas las duraciones para §2. Esta reducción de cuantificadores y la vía por (14) requieren lectura independiente antes de usarse como reemplazo editorial.

## 11. Cierre de la revisión

Para una incorporación mínima conservaría 70 L46–110, tomaría (2) en lugar de la mera comparación entre tramos, usaría (3)–(4) en 71 y mantendría sus cuatro promedios y su tasa $d^{6/5}$. En 72 sustituiría la invocación al adjunto por (9)–(11) y la igualdad de medidas de pares. Con esto la inversión microscópica puede quedar como prueba independiente. Para prescindir también de la media con deriva se necesita §2 y una prueba autónoma de los incrementos brownianos sin deriva para ambas leyes. Ninguna de estas operaciones modifica las convenciones de pendiente, dirección o premio $H^+$ de 74–76.

Quedan separados el extremo de tasa $4/3$, la justificación de la geometría y los incrementos en cada modelo, y la identificación de la ley conjunta del campo por el teorema externo aplicable. La variante de §9, el paso por $C_2$ de §8 y la hipótesis de covarianza de §10 son propuestas de esta lectura. La revisión favorable de N202 §7 y N203 §§7–11 es independiente de ellas.
