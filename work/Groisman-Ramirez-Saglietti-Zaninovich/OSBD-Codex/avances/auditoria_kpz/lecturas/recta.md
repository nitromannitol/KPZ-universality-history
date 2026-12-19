# Segunda lectura de la concentración desde la recta y sus aplicaciones

14 de diciembre de 2026, Santiago. Revisión interna independiente de las cinco demostraciones identificadas en la tabla. En este informe 04 designa exclusivamente `04_caras.md`. Reconstruí los argumentos antes de contrastar [C] §§2–3. No usé dictámenes anteriores. La metodología de 02 se verifica sobre sus propias desigualdades, sin invocar como teorema el modelo de referencia.

**Dictamen.** Verificados el control del flujo sin equilibrio, la cuerda constante para ambos signos, el sesgo, el paso abreviado por Fatou, los conteos y las aplicaciones de concentración en la exclusión de caras y la erosión. No encuentro una brecha matemática en estas versiones. La erosión depende sólo de 01. Para la ruta mínima también se puede obtener de 01 directamente la cola estricta que usa 04. Las precisiones de notación y los dos argumentos opcionales de abajo no cambian las conclusiones. Este dictamen no certifica los pasos posteriores hacia (CU) o la identificación del paisaje.

## Versiones examinadas

Las líneas corresponden a los archivos Markdown en estas versiones. Horas locales de modificación en UTC−03. Los números de capítulo remiten a `avances/auditoria_kpz/prueba/`.

| Archivo | Fecha y hora | SHA-256 |
|---|---|---|
| 01_modelo.md | 2026-12-14 18:43:33 | 93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9 |
| 02_apoyo.md | 2026-12-14 18:35:39 | 17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914 |
| 03_equilibrio.md | 2026-12-14 18:43:54 | cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03 |
| 04_caras.md | 2026-12-14 18:43:54 | 7416358187f62448f4a8082bf45cd72c5e6349969970d68748cfa85c671bebeb |
| 05_semilla.md | 2026-12-14 18:47:41 | 97d1f8a88caf421aafc15850ac41c9ca46c32a2cab6ce8fa75eec44d342df11c |
| notas/C/OSBD_covarianzas_KPZ.md | 2026-12-12 18:36:08 | 980be04acc11db79b873b09a0f80d79cddef8b4aab91db2c67f026eabeec851a |

## 01. Flujo, exponencial y sesgo

**Líneas 5–51 y 103–109.** Con destino fijo, cada palabra de decisiones hacia atrás revela esperas exponenciales independientes, aun al permanecer en una fila, por independencia del pasado sin revelar. El camino que retrocede siempre cobra $D_t$ marcas y alcanza $D_t$ filas, de donde $v_t(r)\ge1+r$ para $r\ge0$. Quedarse da $v_t\ge1$. Para el paso a $L^1$ basta que la parte negativa de $W_t/t-v$ tienda a cero en probabilidad y esté acotada por $v$, pues la media de la diferencia es no positiva. La aleatorización entre dos avances óptimos fija simultáneamente la media de avances y de marcas por la identidad entre premio afín y premio ordinario. El defecto en la última losa queda estrictamente dentro de su cono típico. Al cubrir un compacto con entornos de direcciones se obtiene el error exponencial uniforme de (Forma). A precio negativo grande, toda palabra ganadora en $M_t\le Dt$ usa a lo sumo $Dt/|r|$ avances, también en sus primeras $l$ marcas. El conteo de esas palabras tiene tasa arbitrariamente pequeña. Junto con la alternativa de dos filas prueba $v(-\infty)=1<v(r)$ para todo precio finito y la positividad de las subderivadas.

**Líneas 55–63.** En la ley ordinaria partiendo de la recta, dos configuraciones con relojes futuros comunes y ley conjunta invariante por traslación satisfacen, con $d_i=X_i-\widetilde X_i$ y $l_i=f_a(X_i)-f_a(\widetilde X_i)$,
$$
\mathbb E|d_0(s)|-\mathbb E|d_0(0)|
=-\int_0^s\mathbb E(|l_0|+|d_1|-|d_1+l_0|)\,du .
$$
Se usa $|d_0-l_0|=|d_0|-|l_0|$ y compensación. En un horizonte acotado las dos trayectorias desde rectas tienen integrabilidad por (Palabras) en las dos filas respectivas. Tomar en el instante inicial del acoplamiento el perfil de gradientes de edad $t-s$ y la constante $\lambda$ es legítimo por independencia del futuro. La triangular al final da $D(t)\le D(t-s)+D(s)$. Integrando,
$$
tD(t)\le2\int_0^t D(s)\,ds\le4m(t)+4t|\lambda|,
\qquad
m'(t)\le a+\lambda^++D(t)\le1+D(t).
$$
Esto controla el flujo a cada tiempo, incluso cuando $|r|$ crece. La continuidad en tiempo determinista se obtiene dominando cada altura por sus valores inicial y final en un intervalo fijo.

**Líneas 65–83.** La actualización adjunta mueve sólo las entradas $i,i-1$ y es inactiva si $A_i=-\infty$. El incremento del máximo directo al tocar $i$ está entre cero y $f_a(X_i)$, dando tanto la cota individual como la identidad de compensación para la suma. Para $\theta<0$ la pendiente de la cuerda es negativa, pero la exponencial queda por debajo de ella. La deriva dividida por el valor previo es
$$
\sum_i(e^{\theta p_i}-1)-\theta b_\theta\partial_s V_s\le0,
\qquad s=b_\theta(t-u).
$$
No se divide una desigualdad por $\theta$. Hasta $k$ marcas activas la lista tiene soporte en $[-k,0]$ y alturas finitas acotadas por $ak$, lo que justifica la detención. El cono finito permite Fatou. Queda $\theta[m(b_\theta t)-m(t)]\le C\theta^2t$ para $|\theta|\le1$. La constante es absoluta y el precio es determinista. La versión simultánea exige el paso adicional de 05.

**Líneas 85–99.** El corte de $S(s+t)$ se hace antes de tomar esperanza y se suma sobre los dos desplazamientos no negativos. Las losas son independientes para cada par fijado. De $S(t)^k\ge S(kt)\ge\exp(\theta m(kt))$ se deduce la cota inferior. En la cola con destino común, $n\le M_t$ y $aH+\lambda n\le M_t$. Usando $l!\ge(l/\mathrm e)^l$, basta sumar $(1+l)(2\mathrm e e^{\theta_0}/D)^l$ para $l>Dt$ y tomar $D$ grande. Los términos inaccesibles pesan cero. Así
$$
0\le\theta(atv-m(t))\le C\theta^2t+\log(2+Dt).
$$
La elección de $\theta$ de 01 da el sesgo. Si $z\le2C\sqrt{t\log(\mathrm e+t)}$, al reducir la constante en el exponente el lado derecho de (Afín) cubre uno. Para los demás $z$ alcanza Chernoff con umbral $z/2$.

**Alcance y complemento opcional.** [C] 85–91 enuncia además $\operatorname{Var}(aW_t)\le m(t)m'(t)$. La cuerda constante por sí sola sólo da al segundo orden una cota $C_0 t m'(t)$. Se recupera la cota fina sin cambio variable de reloj. En la filtración revelada desde el destino, $V_{t-u}(A_u)$ es la esperanza condicional del pago terminal, una martingala de cuadrado integrable. Por semigrupo, $\mathbb E V_s(A_u)=m(s+u)$. Se puede derivar en $s$ porque $\partial_s V_s(A_u)\le C_0|\operatorname{supp} A_u|$ y el soporte es integrable. Por isometría de los saltos compensados,
$$
\operatorname{Var}(aW_t)
=\int_0^t\mathbb E\sum_i p_i(t-u,A_u)^2\,du
\le\int_0^t m'(t-u)m'(t)\,du=m(t)m'(t).
$$
Este complemento no es necesario para 02–05.

## 02. Hipótesis de los conteos

**Líneas 11–34.** Se fija $c$ interior. En la frontera exterior del conjunto alcanzado, conectada por recorrido de la cara no acotada aun con vértices repetidos, cada lado de normal positiva da un vecino cerrado y un vecino explica a lo sumo dos lados. Hay al menos $m/4$ vecinos distintos. El contorno encierra el origen, de modo que hay $O(m^2)$ elecciones del comienzo y a lo sumo $4^m$ recorridos por comienzo. Las copias de cruce son disjuntas en espacio y tiempo porque se separan sus secciones a tiempo común. Un corrimiento entero al inicio conserva exactamente la ley tras centrar la transversal. Los conectores tienen signo $e$ del desplazamiento transversal por $A=4mD$ y $D>2R+4$. Usan la derivada lateral correcta. En cada capa las regiones para conectores de igual color son disjuntas al tomar $B$ grande fijo y usan tiempos distintos de los cruces. Para una partición en $u$ fallos del primer tipo y $v$ del segundo, la cota conjunta es $(q/2)^u(q/2)^{B\lceil v/B\rceil}\le(q/2)^{u+v}$. La unión final sobre destinos es lineal en el número de capas con $s,n$ ya fijos.

**Líneas 38–77.** El costo de añadir intensidad en $n=\lceil s^3\rceil$ tiene segundo momento acotado porque $\gamma^2 sn=O_K(1)$. Sobre el testigo elegido antes de añadir marcas se gana una Poisson de media $\gamma n$. En los récords, $l_j/N(s_j)<2C2^{-j}$ y $2^{j_*}=O(s^{21/50})$, así $s_j\gtrsim s^{29/50}$. Hay $O(2^{5j})$ intervalos y $O(1+s/s_j+s/l_j)=O(2^{5j})$ centros. La prueba central usa una duración entera positiva menor que $N(s_j)$, con centros enteros al inicio local y tubos disjuntos. Sólo se paga una vez su fallo por centro e intervalo. Las parejas de extremos adicionales se pagan por la unión polinómica de fallos de acceso. En el caso corto la desviación de velocidad es $\le4\zeta$ y en los bordes largos es $\le\zeta$. Cada empalme de mallas cuesta a lo sumo 31 pasos, pues la razón es 32. El primer enlace a tiempos enteros cuesta $O(l_{j_*})=o(s)$. El orden de límites, primero $s$ con $J$ fijo y luego $J\to\infty$, elimina tanto la unión sobre $O(2^{10J})$ parejas como la excepción $O(e^{-J})$.

**Líneas 81–99 y 01, 121–134.** La celda inicial es fija y el salto entre celdas permite tres incrementos temporales y cinco espaciales. El resto está incluido en las $15^M$ listas. Cada etapa cabe en la caja por $2s+2\le3s$ y por duración $\le2n$. Si sale a tiempo, incluye todo el intervalo medio. Si sale transversalmente, la mejora al elegir el extremo del apoyo es al menos $\kappa s=4h_0$. Al reiniciar, cada pago cerrado vale a lo sumo $h_0+1+|r_0|\le2h_0$. Los certificados de ocurrencias repetidas se toman de subtramos disjuntos en la convención $(a,b]$. Su validez depende sólo de marcas cobradas, incluidos los saltos. Los ensayos son crecientes, medibles en región finita a lista fija, y la prueba de (BK) por retención también cubre ensayos iguales. Repartir $d$ certificados en $M+1$ partes cuesta $\binom{M+d}{d}\le2^{M+d}$. Se obtiene una serie geométrica con razón $30(4q_0)^{1/10}<1$. La prueba no afirma uniformidad de estos cruces en $c$.

## 03. Tándem y Fatou

**Líneas 12–28 y 32–69.** Fijados $r=r(c)$ y $z<r$, el reloj auxiliar de cero usado en $W_m^{(n)}(z)$ es independiente de la entrada de tasa $j$. En la banda $m-1\le u<m$, el valor al salir de la entrada es a lo sumo $h_0(1-m)$ y prolongar por permanencia agrega premio no negativo. El coeficiente de $m$ en la serie exponencial tiene derivada $v(z)-j<0$ en cero. Con $z$ fijo, Jensen y división por $n$ dan el límite superior $-z$. Sólo después se toma $z\uparrow r$.

Para cualquier desplazamiento fijo $k$ del origen uniforme, los costos no negativos de las filas positivas quedan dominados en suma por los de $1,\dots,n+|k|$, y las filas de relleno aportan $O_k(1)$. La media tiene por tanto límite superior $\le G(c)$ en cada coordenada. Esto da ajuste por coercividad. Todo límite es estacionario por truncación del cono y por traslación de la ventana. Fatou y (Costo) dan
$$
G(c)\le\mathbb E_\mu\mathcal C_c
\le\liminf\mathbb E_n\mathcal C_c\le\limsup\mathbb E_n\mathcal C_c\le G(c).
$$
Al desintegrar por densidad espacial conservada, la igualdad fuerza que cada densidad pertenezca al apoyo único. El acoplamiento estacionario excluye signos contrarios por la lista finita de envíos. A igual densidad la discrepancia de signo constante tiene media espacial absoluta cero. Así el límite es único. La convergencia de las medias del costo positivo junto con la convergencia en ley implica integrabilidad uniforme de los gradientes, y el telescopado da $\mathbb E h_n(0)/n\to-r$. Para corrientes de filas positivas se repite este paso con media $jt$, identificada en el límite por Birkhoff a densidad determinista. No se supuso convergencia de primeros momentos antes de Fatou.

**Líneas 74–144.** El intercambio usa $p\le q$. Si $d_F>0$ y $X_G>0$, por cruce $P_l^F+P_i^G\le P_i^F+P_l^G$ y $X_G>0$ implica $H_G=L_G$. Resulta $d_F\le d_G$. Para $d_G\ge d_F$, las alturas de la segunda coordenada antes de cada unidad cumplen $C(z)\le A(z)$. En el caso opuesto $X_G=0$ y coinciden. La inserción remota de la entrada agota la masa usando el test de pendiente uno, pues los dos caminos óptimos abandonan la entrada a tiempos finitos. Los tests convexos Lipschitz pasan por las integrabilidades anteriores. Para la contradicción de 04 sólo se requiere $p=q$, $m=s=0$ en el orden convexo, bajo la ley ordinaria.

## 04. Exclusión de caras

**Líneas 7–31, 47–64 y 90.** El argumento estacionario de masa total $j$ es válido. Se puede omitir en esta etapa si sólo se requiere la segunda desigualdad de (Techo) a precio fijo. De (Recta), para $\lambda>0$ pequeño,
$$
\log\mathbb E e^{\lambda(W_L(r)-jL)}\le C_r\lambda^2 L.
$$
Tomar $\lambda=\varepsilon_r\min(x/\sqrt L,1)$ da una probabilidad $\le\exp[-d_r\min(x^2,x)]<1$ para todo $x>0$, sin prefactor. Las constantes son uniformes con $r$ en compacto. Si se quiere uniformidad sólo por $j$ o la primera desigualdad exacta de (Techo), conservar el argumento estacionario. La cota (Afín) con prefactor sola no bastaría para amplificar tiras. En 47–52 conviene decir expresamente que $I$ es un intervalo o tiene diámetro $\le RL$, como en todos los usos. El conteo por intervalos requeriría esa precisión si $|I|$ se leyera como cardinal de un conjunto disperso.

**Líneas 35–64 y 76–102.** El costo de cada nivel del abanico en norma cuarta es $O(2^{-k/4}D(T)\sqrt L)$. Los tramos finales tienen duración entre $L^{1/4}$ y $2L^{1/4}$ y todas las razones quedan en $K$. No hay que invertir la ley de los saltos. Para las tiras, la probabilidad de la extensión independiente puede superar $(1+q)/2$ tomando $\alpha$ pequeño antes de $\eta$. La desigualdad de 62 da $p\le M^{-1}\log((1+q)/(1-q))$. En 90 la tasa por tiempo de las listas monótonas y los precios es $O((M/L)\log(2+L/M))$ con $M$ fijo. La suma de partes positivas de la desviación orientada queda acotada por $3\mu NL/32$ y la suma de módulos por $(6/32+1/8)\mu NL$. Los centros cambian después de variación $\ge w/2$ y su variación acumulada en unidades de $w$ es $\le3\mu N/\eta$. Las listas se fijan antes de aplicar independencia por losas. La tasa del conteo tiende a cero con $\mu/\eta$ y permite absorber ambos errores exponenciales en $N$. Para $b=1$ se usan velocidades interiores fijas en el camino largo.

**Líneas 107–140.** Los cuatro empalmes cuestan $O_{\mathbb P}(\sqrt\alpha D(t)\sqrt t)$ y la pérdida normalizada converge uniformemente en probabilidad. Para $k$ fijo la partición en losas con $t_i=tm_i/m$ preserva la razón. En la cuarta potencia la independencia elimina en el límite todos los términos mixtos por convergencia en momentos de orden menor y el resto cuesta $\sum_i(t_i/t)^2\to1/k$. El fracaso de acceso cuesta $O_k(t^2e^{-d_k t})$. Tomando $k$ grande se excluyen casi máximos divergentes de $D$. Las dos razones interiores dan por resta la cota espacial de primer momento y luego el absurdo con (Ruido). En este último paso el fallo de acceso depende sólo de los relojes futuros y el sumando inicial es independiente. No se exigió un segundo momento del equilibrio.

## 05. Erosión simultánea

**Líneas 3–29.** Para evitar una lectura del máximo sobre toda la recta, se puede insertar $0\le i\le j\le\lceil T\rceil$ en la fórmula de (Puntual), como ya dice la frase previa. El parámetro $\lambda$ recorre $(-1,1)$ y $J(r)/(1+|r|)\ge1/2$. En la malla basta tolerancia escalada $e/4$. La interpolación cuesta $O(\tau/T^2)$ bajo $M_\tau\le C\tau$. Hay $O(T^3\log T)$ pruebas, además del prefactor $O(1+T)$ de (Afín). Como $\tau>(100/3)C_0^2L^2$, primero se fija $K_0$ grande y luego $C_0$ suficientemente grande para absorber tanto las colas de la malla como las de $M_\tau$ y de la base. Al final $(200/3)C_0^2L^2<t\le100C_0^2L^2$, de modo que $1/10\le C_0\delta_t/t<\sqrt{3/200}$. La reducción del intervalo de direcciones a $[1/20,19/20]$ y la tolerancia $t/10$ en (Forma) son válidas incluso en los dos extremos. El costo de la unión sobre $O(T^2)$ pares también es $O(e^{-u})$.

**Líneas 34–60.** El peor caso con $C_0\ge20 K_0$ da $A/t\le1/3+1/(200\sqrt3)$ y $B/t\ge2/3-\sqrt{2/3}/10$, luego $A\le B\le2A$. Además $20(1-\sqrt{2/3})>5/\sqrt3$. El margen da $e/2\le q_*\le\tau-e/2$ aun cuando la erosión cae exactamente en un extremo. Al enviar $r\to+\infty$, $(\tau-e)v(r)+re/2\le W(r)$ fuerza alcance $\ge\tau-e/2$. Si $q_*$ coincide con el mayor desplazamiento viable, la última recta del máximo finito realiza un mínimo a precio finito. Si hay empate, la elección del más próximo y $A/B\le1$ mantienen $y$ entre ambos. La cota superior simultánea es esencial para obtener $\mathcal G(A,y+e/2)\ge W(r)-ry$ por concavidad. Esto asegura que el corte entero está entre ambas puntas. Para verificar la penúltima línea de la inducción basta sustituir
$$
q+(B/A)y=n-C_0\delta_h/2-(B/A)e/2,
\qquad
(1+B/A)(\tau-e)=t-C_0\delta_h-(1+2B/A)e .
$$
La pérdida exacta multiplica $J(r)$ y el margen la absorbe. No se necesita una estimación condicionada al precio seleccionado.

**Línea 62.** Para $K$ compacto interior basta reducir $b_0$ hasta que el cociente erosionado quede en un compacto interior ampliado. Si el error es $\le C_K\sqrt{T(\log(\mathrm e+T)+u)}$, tomar $d\le\min(b_0,C_K^{-2})$ permite sustituir $u=dz^2/T-\log(\mathrm e+T)$ para $z\le T$ cuando sea no negativo. Los horizontes acotados se cubren con el prefactor. Al pasar a $H^+$ el error disminuye o queda igual, pues $G\ge1$. El corte $T<z\le CT$ y la cola de (Palabras) completan todos los momentos finitos indicados. Esta parte utiliza únicamente la dualidad, (Forma), (Afín) y (Palabras) de 01, sin derivadas ni ley de equilibrio.
