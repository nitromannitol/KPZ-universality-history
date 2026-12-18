# Revisión independiente de N204 · Antigüedad del contacto

15 de diciembre de 2026, Santiago. Segunda lectura matemática interna por el agente adversario de antigüedad. Los números de línea se refieren a las versiones del §10.

**Dictamen.** Verifiqué las implicaciones de [N204](../alternativas/antiguedad.md) L5–185 a partir de los lemas anteriores indicados en §§1–4. El conteo es correcto, incluso con empates y accesos incompletos. Se puede reemplazar por la cota más corta $N_b\le 2(b+1)P_b$ del §1. El argumento ponderado conserva una sola constante de absorción para toda la suma. No encuentro una brecha matemática en las conclusiones de N204.

Dos precisiones de redacción. En L21 conviene decir «el máximo de la respuesta». La **suma espacial** de la respuesta de una inserción tiene media exactamente $j$, como se comprueba en §5. En L185 el criterio por una integral corresponde a cada $n$ y precio fijos. Para uniformidad previa a (CU) debe tomarse el supremo de las integrales normalizadas de §4.

**Alcance.** Verifiqué la aplicación de las herramientas de 07, 13, 16, 22, 24 y 33, con la reconstrucción de los cambios de medida de 14 y 15 utilizados aquí. No rehice en esta lectura toda la construcción de equilibrio ni toda la prueba de esos insumos. La simplificación (2), la mejora de exponente de §2 y las extensiones de §§5–9 son demostraciones **candidatas** de esta lectura que requieren otra revisión. Sólo el final del §8 usa la estimación de etiqueta de 50 o, para la mejora de tasa, la propuesta de N201. Los razonamientos restantes llegan como máximo a 37. Ningún resultado de paisaje, (IB) ni (CU) interviene, salvo cuando explícitamente se especializa la escala.

Usaré $r$ determinista en un compacto interior, $c=v'(r)$, $j=v(r)$, $T\ge1$, $B=B_T$, $R=R_T=B_T^2$ de 22 L31–45 y $x_n(T)=1\wedge(n/R)$. Constantes locales en ese compacto, sin simultaneidad aleatoria en $r$. La ley ordinaria es el equilibrio bilateral de gradientes enteros, con relojes futuros independientes. En $\lambda$ se agrega conteo de la fila $i$ y Lebesgue en $u<0$, con fondo sin insertar. Usamos $\nu_n=I_{0n}\lambda/M_n$ y $\beta_n=B_{0n}\lambda/j$ de 17 L3–18, 100–106 y 34 L3–13. La edad es $\rho=-u$. La norma de variación total será el supremo sobre tests de módulo $\le1$, hasta dos para probabilidades.

## 1. Saltos de déficit, N204 L29–83

En un corte común escribo $U(k,z)$, $V_z$, $d_k(z)$ y $r_z$ como en L31–36 de N204. El premio es $H$, con $-\infty$ sin acceso. Cada columna tiene soporte no vacío finito por 01 L7–22. Para $k<l$, $z<w$, cuando existen $k\to w,l\to z$, hay encuentro en alguna cara y el intercambio produce

$$
 U(k,z)+U(l,w)\ge U(k,w)+U(l,z)
$$

con ambas diagonales finitas. Si faltaba uno de los accesos de la derecha esa desigualdad es automática en el orden extendido. En particular dos ganadores mínimos invertidos se intercambiarían en otros dos ganadores, contradiciendo el mínimo en la primera salida. Así $r_z$ no decrece. Si $k\le r_z$, entonces $d_k(z)\le d_k(z+1)$, usando el cruce con $r_z\to z$ cuando $k\to z+1$ existe, y trivialmente si falta. La igualdad de filas se trata por $d_{r_z}(z)=0$. La comparación se itera hacia la derecha. Se tiene el enunciado inverso si $l\ge r_{z+1}$.

En un bloque de ganador fijo la comparación estricta de dos diagonales equivale a que la suma de déficits cruzados supere la original, finita. Por la monotonía anterior un aumento en la primera fila sólo puede ocurrir a la izquierda del ganador y la disminución en la segunda sólo a la derecha. Si un acceso cruzado falta, ese déficit infinito es testigo de la comparación. Para $k'<k$ con $d_{k'}(z+1)$ finito y $d_k(z)$ finito se obtienen por cruce los otros dos accesos y

$$
 d_{k'}(z+1)-d_{k'}(z)\ge d_k(z+1)-d_k(z).
 \tag{1}
$$

Nunca se resta infinito de infinito. Esto justifica (Heredar-salto), también cuando el salto de $k$ sería infinito pues en ese caso la premisa de la fila menor es imposible. Para una subsucesión no creciente de testigos izquierdos su última fila alcanza todas las salidas previas necesarias y hereda un aumento de al menos uno por índice previo. La longitud es a lo sumo $b+1$. En la partición creciente de L73, dos miembros de la misma clase modular tienen al menos $b+1$ saltos heredables contando la pareja anterior y excluyendo la posterior. Esto verifica la partición y el conteo de N204.

**Simplificación.** Se pueden tratar todos los bloques a la vez y evitar una de las dos particiones. Admitir como testigo izquierdo cualquier $k\le r_z$ con $d_k(z)\le b$ y $d_k(z+1)>d_k(z)$, y como derecho cualquier $l\ge r_{z+1}$ con las comparaciones inversas. En cada frontera $r_z<r_{z+1}$ sirve $k=r_z$ por la minimalidad del nuevo ganador. Cada pareja activa se asigna a un lado que tenga testigo, resolviendo las dobles opciones en orden fijo.

En las parejas asignadas a la izquierda elegir el **menor de todos** los testigos izquierdos. La lista de filas elegida es no decreciente. En efecto, si $z<z'$ tuvieran filas $k>k'$, la fila $k'\le r_z$ tendría déficit $\le b$ hasta $z'$ por monotonía hacia la derecha. Por (1) sería también testigo en $z$, contradicción. Dividir esta única lista en clases de posición módulo $b+1$. Para miembros $(k,z),(k',z')$ de una clase con $z<z'$, si $d_k(z')$ es finito se obtiene

$$
 d_k(z')\ge d_k(z)+b+1 .
$$

La fila $k$ está a la izquierda de los ganadores sucesivos y hereda por (1) los saltos de las filas intermedias mayores o iguales. Con déficit infinito la cota sigue valiendo. Como $d_{k'}(z')\le b$ y $d_{k'}(z)\ge0$, las filas son distintas y la suma diagonal de premios es estrictamente mayor que la cruzada. **Cualquier** elección de caminos óptimos para esas diagonales es disjunta en posiciones, pues un encuentro permitiría el intercambio. También en la cara posterior de un salto compartido hay encuentro. Se tienen a lo sumo $P_b$ por clase. Para los testigos derechos se toma el mayor y se invierten ambos órdenes. Esa parte sólo usa que el ganador elegido es monótono. Concluimos

$$
                 N_b\le 2(b+1)P_b .
 \tag{2}
$$

No se reflejaron los relojes físicos. Se invirtieron únicamente los órdenes del arreglo de premios.

## 2. Momento uniforme, N204 L86–113

Para una ventana de $\lfloor R\rfloor+1$ filas y su eje característico, restar al perfil de entrada $h_k(-T)+rk$ su valor en el sitio central y dividir por $B$. La envolvente $W(1+|x|)^{3/4}$ se obtiene aplicando 16 L3–10, 49 a cada radio $2^mR+2$ en ambas direcciones. La serie en la norma de $W$ es $O_p(\sum_m 2^{-m/4})$. La salida de referencia se fija antes de mirar los relojes.

Por 24 L3–19, empleando la versión con peso en la **salida** en las dos desigualdades, cada destino tiene una opción con $Z_r/B\ge-CV$ y oscilación $D\le CV$. Cualquier otra tiene $Z_r/B\le CV-kD$. A la primera se le resta a lo sumo $CW(1+V)^{3/4}$ por el dato, y a la segunda se le agrega a lo sumo $CW(1+D)^{3/4}$. Young con exponente cuatro en $W$ da para todo camino de pérdida física $\le b$ hacia esa ventana

$$
 D+|Z_r|/B\le C(1+V+W^4+b/B).
 \tag{3}
$$

El tubo relativo a la misma recta admite el mismo radio aumentando $C$. Esta desigualdad vale para todas las trayectorias pertinentes, no requiere independencia entre $W$ y $V$ y se aplica también a la configuración ordinaria de llegada de un cambio de variables.

La disjunción en posiciones implica orden y disjunción de cobros. En 33 L30–44 el evento (Grupo) para parámetros **deterministas** $A,D\le C_2 k^{1/4}$ y $m=\lceil\sqrt{k}\rceil$ cuesta $\exp(-d k^{3/2})$. En efecto la entropía por paso se acota por $O(k^{1/4+\Theta}\log k)=o(k)$ y $A B/B_{T/m}=O(k^{1/4+\Theta/2})=o(m)$. Aquí $k\le1+R$ por disjunción en la salida y $T/m\ge s_0$ para $k$ grande. Se descarta primero el fallo del radio o del piso de (3) por Markov y después se aplica (Grupo) sin condicionar en ese éxito. Esto da las dos colas de L109–112. Al sumar desde $(1+b)^4$ con $q>4p$ queda $\|P_b\|_p\le C_p(1+b)^4$. Junto con 33 L68–79 y Hölder se verifica (Activas). También basta (2) sin contar ganadores.

Se puede retener $b/B$ en (3). Para $k\ge C(1+b)^{4/3}$ que aún satisfaga $k\le1+B^2$ vale $b/B\le C' k^{1/4}$. A partir de ahí la cola es $\le\exp(-d k^{3/2})+C_q k^{-q/4}$. Así (2) permite incluso $\|N_b\|_p\le C_p(1+b)^{7/3}$. El exponente seis de N204 da margen suficiente.

## 3. Transferencia y suma conjunta, N204 L115–150

Fijar $N>T$ y $0\le Y\le H_0$ medible respecto de $\mathscr F_T$, los relojes de $(-T,0]$. Para $u\in(-N,-T)$ usar la medida de N204 L124–131, sobre $(u,i,z)$ con pareja $z,z+1$, evento $J_i^z$ y lista de 15 L3–13. Tiene masa finita por los conos y la cota provisional de $Y$. Todas las listas están determinadas por el futuro de $u$. El supremo $\Lambda$ de L128 y su auxiliar $\Lambda_*$ de 14 L35–40 son sobre **integrales de la suma**, con una selección de fila admisible por índice en el segundo.

### Consulta

Para ver por qué no se paga la cardinalidad, en una clase de 14 L47–57 con $a$ cobros como techo, la altura de la fila $i$ aumenta a lo sumo $a(1+U)$ donde $U$ es el máximo de los $a$ gradientes previos indicados. El máximo corregido con la misma lista no disminuye. Por ello basta imponer el déficit ampliado al inicio de la consulta. Dados el futuro después de $u$ y el pasado hasta $u-L$, se multiplica por $\delta$ en la primera clase o $C\sqrt\delta e^{-da}$ en las restantes. Integrar la condición ampliada con el mismo futuro equivale, por independencia y estacionariedad marginal, a evaluar la condición a tiempo $u$ con la entrada de ley ordinaria. En esta operación $J_i^z,Y$ permanecen fijos. Para $2^{l-1}<U\le2^l$ se paga en toda la suma a lo sumo

$$
 a\Lambda_* w(y+a(1+2^l))/\Phi(2^{l-1}),
 \qquad \Phi(t)=\exp[(\log(2+t))^{200}].
$$

El factor $a$ es la unión en los gradientes de esa clase. La desigualdad de 14 L40–45, seguida de las dos sumas, da (Consulta) con $\Lambda_*$. Los ensayos de 07 L88–98 son de relojes en duraciones prefijadas y sus costos $Ce^{-d x(L/x)^{2/9}}$ absorben los logaritmos de orden cien tras tomar la raíz. Se obtiene (Sitio) con $\Lambda_*$. Como $(\log(2+x))^{200}=o(x)$, integrando desde un umbral fijo grande contra $\Phi'$ se obtiene $\Lambda_*\le C\Lambda+\Lambda_*/2$ **una vez**. Su finitud previa se sigue de la independencia de la fila elegida por el futuro respecto de la entrada y de (Gradiente).

En 14 L68–107 las comparaciones en el segundo encaje son para probabilidades ordinarias de eventos de relojes solos. Se transfieren con la consulta ya obtenida, igual que los fallos del primer encaje. Los horizontes son deterministas o se amplían a un horizonte determinista común. Para (Ahorro) de 13 L22–42 la entrada se controla por (Intervalo) en cada consulta de la malla, con tolerancias $\sqrt v(\log s)^C=o(v^{2/3})$ para $v\in[\sqrt s,s]$. En longitudes $O(s/L_s^8)$ la tolerancia es $o(\sqrt s/L_s^3)$. Se conservan las uniones de listas por índice, con un número de pruebas acotado por las mismas potencias de las duraciones que en 15. No se une de nuevo sobre las parejas de salida.

### Los dos aumentos y el rival

Uso aquí $h,P,W,Z,L,a,S$ de 15 L43–54. El radio de las bandas de 13–15 es $s/L_s^8$, diferente del radio intrínseco de 22. Sobre $D_i^z\le y$ o $D_i^z\le Z$ los fallos indicados en 15 L54 cuestan $C_b\Lambda\exp[-(\log h)^b]$ para cada $b$ fijo. En efecto el costo de $w(Z)$ y de los horizontes en el logaritmo es una potencia fija de $\log h$.

1. En 15 L56–74 añadir tasa $12h/P$ en la banda anterior al ensayo conserva el futuro y $Y$. El óptimo elegido antes del aumento recibe media $12h$ de cobros adicionales. El logaritmo de densidad tiene media $O(h^2/L_P^8)$ en la ley aumentada y su exceso sobre $\log 2$ se descuenta por (Consulta) con auxiliares sobre el déficit **original**. El fallo de alcance se paga por dominación de tasa dos. Con los gradientes anteriores acotados por $P$ la modificación de alturas en el radio $W$ es $O(P^2)$ y fuera es nula en el éxito, frente a $Z=W^4$. Se obtiene (Aumentar) para la medida conjunta.
2. En 15 L78–113 se fija la entrada, el futuro y una lista insertada. Con la lista obligatoria, preferir otro certificado es creciente por adición y las restricciones restantes de $E_\pi$ son cotas superiores, pues el puntaje de la lista es fijo. La elección única permite reintegrar exactamente $\mu(E)$, incluso si distintos sumandos usan el mismo certificado. El segundo aumento en $\mathcal R_\pi$ destruye $E_\pi$ cuando el rival lejano cobra más de $3Z$ adicionales. El resto cuesta $Ce^{-dZ}\mu(E)$. En la cota inferior de la densidad, los conteos se controlan en todas las cajas **antes** de elegir la lista, y se restan $O(S/L)$ cajas. El costo logarítmico es $O(Z^2/L_S^8+Z(\log S)^{B_2}(L_S^{-4}+L_L^{-4}))=o(1)$. Se usa $\mu(E)\le\Lambda w(Z)$.
3. En 15 L115–131 el rival que no cobra la lista sigue siendo admisible en el fondo al borrarla. El evento aumentado en el fondo es creciente y se compara por asociación con $E_\pi$ decreciente, manteniendo fijos entrada, futuro y lista. Para listas regulares el ancho $C L/L_L^8\le L_a$ permite (Delgada), 13 L45–53. La asociación se aplica antes de agregar las restricciones aleatorias de regularidad en el fondo. En los tres pasos $Y$ se conserva, sin estimar ningún costo mediante $\|Y\|_\infty$ salvo para garantizar inicialmente la finitud.

### Máximos y cuenta

Para un nivel entero $l$, clasificar las filas viables según $Q_k\le P_k+l$ o su complemento. La primera clase precede a la segunda por cruce para salidas simultáneas ordenadas. Dos accesos presentes en orientación invertida darían las diagonales y la comparación de diferencias que impide la inversión, aun si se admitían infinitos. Hay a lo sumo una arista adyacente de la primera a la segunda por corte. El máximo de cada lado en su propio premio es no decreciente hacia el futuro, pues una continuación óptima conserva la clase por concatenación y la altura sólo se mejora.

Tras los descartes se tienen los controles de 15 L135–147. El entero permitido más cercano a $Q_{i+1}-P_i$ está a distancia $\le Z+1$, también con un extremo infinito del intervalo permitido. Se cumple $|l-(G-F)|\le5Z$. Los máximos tienen déficit a lo sumo $2Z$ y sus ganadores a tiempo $u$ están en radio $W$ y con altura ordinaria al menos $h_i(u)-2Z$. Si no subieron en $[u-S,u]$, sus continuaciones alcanzan alturas ordinarias a lo largo de dicha losa. Los dos órdenes de empalme por el camino elegido $\chi$ implicarían a la vez $M_l^G\le M_l^F+l$ y $M_l^G>M_l^F+l$. Así en una mitad uno de los dos caminos evita $\chi$ en ambas caras. La ausencia del rival lejano fuerza al menos $S/4=a/2$ de ocupación de las cajas retiradas en esa mitad, con premio suficiente, contradiciendo la exclusión del rival cercano.

Con un ancla antes de $-N-S$, $G-F$ es el mismo para cada par durante todo el conteo. Hay $\le10Z+1$ niveles de clasificación y a lo sumo $2Z+1$ últimos aumentos relevantes por máximo a nivel fijo, contando el que sale de $-\infty$. Cada aumento paga a lo sumo $S$ en la integral, también si fue anterior a $-N$. No se prolonga el intervalo de **ensayos** después de $-T$.

Para pagar conjuntamente, en cada punto superviviente tomar continuaciones que realizan $P_i,Q_{i+1}$ sin inserciones. La desigualdad estricta de $J_i^z$ excluye encuentros. En $-T$ las filas son $k<l'$ y los déficits respecto del perfil ordinario en ese corte son a lo sumo $Z,Z+h$ respectivamente. Se usaron $D_i^z\le Z$ y $h_{i+1}(u)\ge h_i(u)-h$. Los sufijos son óptimos para sus extremos. Si la suma cruzada de sufijos alcanzara la diagonal, las dos continuaciones cruzadas con los mismos prefijos contradirían $J_i^z$. Si falta un cruce ya se tiene la desigualdad estricta. Las alturas de entrada en el corte se cancelan. Queda la activación con $b=2Z$ en la **misma realización** para todos los puntos.

Por consiguiente para $p>1$, con $p'$ conjugado,

$$
 \mu(D_i^z\le y)\le CSZ^2\|N_{2Z}\|_{p'}\|Y\|_p+C'\Lambda/h
 \le C_p SZ^8\|Y\|_p+C'\Lambda/h.
$$

Fijar $r_0$ grande para absorber, luego dividir por $w(y)$ y tomar el supremo, usando $\log(SZ^8)=O_{r_0}((1+\log(2+y))^{64})$. Resulta $\Lambda\le C_p\|Y\|_p$. Finalmente $I>0$ equivale a $X_F>0,d_G>d_F$ y 15 L179–186 da $J_i^z,D_i^z\le f_i$. En $\ell=m_i+K_i$ grande se tiene un gradiente en módulo o el conteo de antecesoras al menos $\ell/4$. Las consultas de duración uno y (Sitio) dan $C\Lambda w(\ell)e^{-d'\ell}$. Se puede sumar con exponente $d<d'$ independiente de $p$. Retirar los dos cortes por monotonía prueba (Suma-antigua). Por dualidad la proyección de esa suma en $\mathscr F_T$ tiene todas las normas finitas uniformes. No se ha deducido una cota esencial para la ventana.

## 4. Conclusiones de N204, L152–185

La invariancia por traslación en la suma con $Y=1$ da $C/R$ por arista, con exponencial en $m_i+K_i$. Los tiempos acotados se cubren con 15 L171–186. En particular $\mathcal I_1(T)\le C/R$. Revisé el triángulo de N061 L49–59. Si $s<t<v$ e $I_{sv}>0$, un ganador de $h_t^{i+1}$ a izquierda de la arista, incluida $i$, da $X_t\ge X_s$ al cruzarlo con $i\to s$. Un ganador a derecha, incluida $i+1$, da $X_t+d_t\ge X_v+d_v$ al cruzarlo con $i+1\to v$. En la primera alternativa la lista $tv$ cubre el comienzo común y $st$ paga $X_s$ en su longitud. En la segunda, con $p=d_v-d_s$, $q=d_t-d_s$, se tiene $X_t\ge X_v+p-q$. Si $0\le q\le p$, $tv$ cubre $[0,p-q]$ y $st$ cubre el resto por traslación. Si $q<0$ basta $tv$ y si $q>p$ basta el tramo $[q-p,q]$ de $st$. Es válido con integrales y con empates. De ahí $\mathcal I_n\le n\mathcal I_1$ y se trunca con $M_n\le C$.

La separación elegida existe y es única por prefijos comunes y la cota de 33 L68–79 al enviar el horizonte a infinito. El cambio de origen al corte $-T$ equivale a separación **anterior** al corte. Al borrar la marca de separación, 37 L10–24 da $X_a=f_i$, $X_b\le f_i-1$, $d_a=0$, $d_b=f_i-X_b$ incluso en empate de alturas de las dos predecesoras. Por Mecke, $\mathcal B_n(T)$ domina la probabilidad de cambio de origen. Se deduce $d x_n(T)\le\mathcal B_n(T)\le2\mathcal I_n(T)\le C x_n(T)$ y la cota de $\nu_n$, pues $j/2\le M_n\le C$ y $j\ge1$. La identidad para el máximo de una inserción resulta de (Distancia) por traslación y 08 L47–49. El §5 da otra derivación.

Para la capa de N179 L7–19, (Rutas) de 09 L36–48 compara dos recorridos de igual longitud $X_a+d_a\le2m_i$. Si todas las áreas con el ancla son cero, la diferencia de cada otra coordenada tiene signo constante y módulo de integral cero por 09 L58–65. El recorrido coincide casi en todas partes simultáneamente en la lista finita. Si algún área es positiva, por 17 L60–64 sólo se requiere la orientación ordenada y el triángulo detecta una arista vecina positiva. Esto da el costo $4m_i\sum_z\mathbf1_{\{I_{z,z+1}>0\}}$ de N204 L167. Retirar el extremo izquierdo por 17 L20–42 se hace a lista **fija**, antes de aplicar la cota uniforme. La regularidad de las dos medidas de diferencias en dimensión finita permite pasar de tests continuos a borelianos. El test periódico de N204 L173–177 tiene el factor $1/2$ correcto. El §5 identifica exactamente su parte singular respecto de la retícula.

Con $T_n$ de 34 L55, la parte de la integral de cola sobre $L\ge1$ para el momento de $(\rho/T_n)^p$ es comparable a

$$
 p\,\frac n{T_n^p}\int_{T_n}^\infty \frac{t^{p-1}}{R_t}\,dt.
$$

Para la uniformidad se toma el supremo sobre $n,r$ del producto completo. Bajo (CU) se obtiene $L^{-2/3}$ para la cola, integrabilidad exactamente cuando $0<p<2/3$ y crecimiento logarítmico en la frontera. Sin (CU) la integral se conserva tal cual.

## 5. Candidata · Proyección exacta en los relojes recientes y niveles de una marca

Sea $A_i^x$ la respuesta en $(x,0)$ al insertar en $(i,-T)$. Defino $b_{vw}$ por la proyección de la masa con peso $B_{vw}$ y $\rho>T$ sobre $\mathscr F_T$, como densidad respecto de la ley ordinaria de esos relojes. Para $v<w$,

$$
 \begin{aligned}
 b_{vw}&=\mathbb E\left[\sum_i(A_i^w-A_i^v)^+\mid\mathscr F_T\right]
        =\mathbb E\left[\sum_i(A_i^v-A_i^w)^+\mid\mathscr F_T\right]\\
       &=j-\mathbb E\left[\sum_i\min(A_i^v,A_i^w)\mid\mathscr F_T\right]
           \in[0,j].
 \end{aligned}\tag{4}
$$

En efecto en (Rutas) sobre $(-N,-T)$ el test uno del segundo potencial de 09 L9–17 produce $B_{vw}$ por la diferencia de longitudes de 17 L83–96. Se puede multiplicar por cualquier función acotada de los relojes posteriores a $-T$, inalterados al integrar las inserciones anteriores. El término en $-N$ tiende a cero en primera norma por 08 L64–70. Para ambas sumas de respuestas se tiene media condicional $j$ por 04 L9–18, aplicada con cada lista futura fija. Esto da (4) y evita cualquier intercambio de un máximo con una media condicional.

Sean $J$ una lista de diámetro $n$ con extremos $v,w$ y ancla $a\in J$, y $\widehat\Pi_T^a$ la ley conjunta de la capa de N179 L13–19 y los relojes de $\mathscr F_T$, bajo la misma ponderación. Su marginal de relojes es ordinaria por (Masa). Sea $E_J$ el evento de que alguna diferencia entre coordenadas de $J$ no sea entera. Para Lebesgue casi todo nivel $s\in[0,A_i^a)$ la coordenada del ancla está activa con parte fraccionaria no nula relativa a la altura original. Las coordenadas activas tienen esa misma parte fraccionaria. La lista completa está activa si y sólo si lo están sus extremos, por el intervalo de 08 L49. En particular $\min(A_i^v,A_i^w)\le A_i^a$. Se obtiene

$$
 \widehat\Pi_T^a(E_J\mid\mathscr F_T)=b_{vw}/j,\qquad
 \|\Pi_T^a-\mu_r\|_{\mathrm{TV},J}\ge 2\mathcal B_n(T)/j .
 \tag{5}
$$

El test es $2\mathbf1_{E_J}-1$. Al trasladar los destinos, la ley de los relojes recientes bajo $\beta_n$ dado $\rho>T$ coincide exactamente con la de esos relojes bajo $\widehat\Pi_T^a$ dado $E_J$.

La cota superior de §4 vale también para la **ley conjunta** de relojes y alturas reancladas, comparada con la conjunta ordinaria. En (Rutas) se puede introducir un multiplicador acotado de $\mathscr F_T$. En (Retirada), 17 L28–42, se conserva el multiplicador al sustituir por los comparadores. La esperanza ponderada del test del comparador inferior sigue siendo $j$ veces su esperanza ordinaria **con ese mismo multiplicador**, al fijar los relojes de la losa larga y las entradas auxiliares. El costo de sustitución se controla por el supremo del multiplicador. Para tests conjuntos de módulo uno empezar con una partición finita de los relojes y un test continuo de las alturas en cada átomo. La cota de §4 se aplica punto a punto con el átomo efectivamente presente, una sola vez. Estos tests bastan para la norma dual, por aproximación en primera norma de la suma de ambas probabilidades mediante el álgebra de rectángulos y regularidad en las alturas. Así la distancia conjunta es también comparable a $x_n(T)$. La comparación condicional implícita es con la **ley ordinaria dada $\mathscr F_T$**.

Para una inserción fija en cero sea $L_m(T)$ la cardinalidad del intervalo donde la respuesta es al menos $m\ge1$ y sea $M(T)$ su máximo. Por traslación, Tonelli, (Masa) y (4),

$$
 \mathbb E\sum_{m\ge1} L_m(T)=j,\qquad
 \mathcal B_n(T)=\mathbb E\sum_{m\ge1}\min(n,L_m(T)).
 \tag{6}
$$

En un intervalo de longitud $L$ hay exactamente $\min(n,L)$ posiciones dentro cuya traslación por $n$ cae fuera. En particular $\mathcal B_1(T)=\mathbb E M(T)$, y $\mathcal B_{n+1}(T)-\mathcal B_n(T)=\mathbb E\#\{m:L_m(T)>n\}$ con $\mathcal B_0=0$. Esto prueba además concavidad discreta en $n$.

## 6. Candidata · Contactos recientes y posición del ensayo

La operación de 09 L75–111 permite reemplazar una separación elegida por dos caminos casi óptimos que pasan por filas contiguas en una fecha. Esto da, para todo $p>0$,

$$
 \nu_n(\rho\le T)+\beta_n(\rho\le T)
                 \le C_p\min(1,(R_T/n)^p),\qquad T\ge1 .
 \tag{7}
$$

**Prueba.** Escribir $\Upsilon=m_i+K_i$ y recortar en $\Upsilon\le l$ entero, $l\ge2$. Al contraer las antecesoras y agregar las marcas en orden $i,i+1$, quedan después de la segunda las alturas $b_i',1+b_i'$ en esas filas. En efecto $d_n>d_0\ge0$ obliga a $1+b_i'>b_{i+1}'$. Por 09 L85–93 las opciones diagonales desde ese corte tienen pérdidas $d_0\le l$ y cero, respectivamente, frente a los nuevos terminales. El suceso $J_i$ sigue siendo cierto por 15 L179–186, pues los premios posteriores a la segunda marca no cambiaron. Si $\rho\le T$, completar hacia atrás esos dos tramos por prefijos óptimos de la realización de **llegada** desde $-T$ hasta esas filas justo después de la segunda marca. Son caminos completos con pérdidas $\le l$, a distancia uno en un corte. Esto vale aunque parte de la operación sea anterior a $-T$.

En la ley ordinaria aplicar (3) por separado hacia $0,n$ sobre la duración $T$. Si hay dos caminos de ese tipo, necesariamente

$$
 n\le 1+C R_T(U+l/B_T)
$$

con $U$ de todas las normas fijas uniformes. El evento de existencia es el mismo para todas las aristas y fechas, pues se permite cualquier corte en las dos caras. Es medible por los conos finitos. Para $q=n/R_T$ grande elegir $l=\lceil\sqrt q\rceil$. La existencia cuesta $C_h q^{-h}$ a todo orden fijo $h$ en la ley de llegada. La contracción cuesta a lo sumo $\mathrm e$, la primera marca cuesta $l+1$ en densidad, $I\le l X_0$ y cada segunda marca tiene una sola primera posible. Los $X_0$ niveles cobrados por salto en el máximo estricto son disjuntos en una ventana de $2l+1$ niveles. Se paga por ello $C l^3$ veces la probabilidad de existencia, más $C e^{-d l}$ de la cola de partida por (Contacto). Es el argumento de 09 o, equivalentemente, la forma de 49 L74–79. Se toma $h>p+2$. Para $\beta_n$ basta $B_{0n}\le2I$ y las normalizaciones. Esto prueba (7).

**En el extremo microscópico** para $0<t\le1$ se tiene

$$
 c_n\,\frac{t^n}{n!}\le \alpha_n(\rho\le t)
                   \le C\,\frac{t^n}{n!},\qquad \alpha_n\in\{\nu_n,\beta_n\},
 \tag{8}
$$

con $c_n>0$ uniforme en el compacto para **cada $n$ fijo**. En efecto $i\le0$ y el acceso de $i+1$ a $n$ exige alcance $n-1-i$. A edad $s$ es independiente de $m_i$ y la probabilidad es a lo sumo $s^{n-1-i}/(n-1-i)!$ por momentos factoriales. Sumar en $i$ e integrar demuestra el mayorante. Para minorar, tomar $i=0$ y en la entrada al ensayo exigir $h_0\ge\max_{1\le k\le n} h_k$. Esto tiene probabilidad positiva uniforme a $n$ fijo, pues una unidad antes basta acotar los $n$ gradientes por una constante grande según $n$, pedir suficientes marcas en cero y ninguna en $1,\ldots,n$ durante la unidad. Usar 07 L88–91 y la independencia del futuro. En las filas $0,\ldots,n$ desde el ensayo al presente exigir exactamente la palabra $2,\ldots,n$, vacía si $n=1$. Cuesta $e^{-(n+1)s}s^{n-1}/(n-1)!$. Ahora $X_0=f_0,\ X_n=0,\ d_0=0,\ d_n=f_0$, de modo que $I=f_0^2/2$, $B_{0n}=f_0$. Esto da (8).

De (7), (8) y (Reloj), para todo $p>0$ el momento de $(T_n/\rho)^p$ es finito exactamente si $n>p$, y entonces está acotado uniformemente en todos esos $n,r$. En efecto, para $L\ge1$ y $T_n/L\ge1$ se puede pedir una potencia arbitraria de $L^{-1}$ en (7). Si $T_n/L<1$ elegir $p<q<\lfloor p\rfloor+1$ y usar $(T_n/L)^n/n!\le L^{-q}T_n^q/n!$ con $T_n\le C n^{1/(2\theta)}$.

### Posición en una corona de edades

Para las dos leyes marcadas se cumple

$$
 \mathbb E_{\nu_n}\!\left[\mathbf1_{\{T<\rho\le2T\}}
              (1+|i-cu|/R_T)^p\right]\le C_p x_n(T),
 \qquad \nu_n(|i-cu|>Ln)\le C/L\quad(L\ge1).
 \tag{9}
$$

La misma afirmación para $\beta_n$ sigue por dominación. Doy los detalles de la primera estimación junto con la transferencia del §7. Para la segunda, hasta $T_n$ la primera diagonal del argumento de (7) con horizonte $T_n$ da, en $\Upsilon\le l$, $|i-cu|/n\le C(U+l)$ en la llegada. Por el conteo de niveles y la cola exponencial en partida se obtiene todo momento en esta parte. Concretamente en la clase $l-1<\Upsilon\le l$ se aplica Cauchy–Schwarz entre la masa $\le C e^{-d l}$ y el momento doble recortado $\le C_p l^3(1+l)^{2p}$. Desde $T_n$ usar $T=2^jT_n$ y $q_j=R_{2^jT_n}/n$. Cada término es a lo sumo $C_p q_j^{-1}\min(1,(q_j/L)^p)$. Si $p>1$ la suma es $O(L^{-1})$ por (Reloj), sumando hacia atrás y adelante desde el primer índice con $q_j\ge L$. Sólo se afirma un mayorante espacial.

## 7. Candidata · Perfil ordinario bajo el contacto antiguo

Para $t\in[-T,0]$ medir la posición por $x=(k-ct)/R_T$ y la hora por $s=(t+T)/T$. Escribir $F_T$ para la altura centrada $(h_k(t)+rk-jt)/B_T$, reanclada restando su valor en $(0,0)$ físico. Se interpola linealmente en $x$ en cada tiempo de la malla $s=m/\lceil T\rceil$ y luego en $s$ a $x$ fijo. Para $D$ fijo y $0<\gamma<1$ se usa la seminorma de Hölder de exponente $\gamma$ en $[-D,D]\times[0,1]$ con distancia

$$
 d((x,s),(x',s'))=|x-x'|^{1/2}+|s-s'|^\theta.
$$

Llamarla $H_D(F_T)$. Para cualquier $p$ fijo,

$$
 \mathbb E_{\nu_n}\!\left[H_D(F_T)^p\mid \rho>T\right]
       +\mathbb E_{\beta_n}\!\left[H_D(F_T)^p\mid \rho>T\right]
       \le C_{D,p,\gamma}.
 \tag{10}
$$

Se trata del perfil del **fondo antes de las inserciones**. Es un control de compacidad bajo el condicionamiento, incluso si $x_n(T)\to0$. No identifica la ley límite condicionada.

**Normas ordinarias y modificaciones.** Las normas de cada incremento del perfil ordinario se acotan por $C_p d$. En espacio vale por 16 L63–68 y en tiempo entre nodos por 18 L3–12 y 22 L47–52, (Reloj) y el costo espacial de a lo sumo dos filas por redondeo. En efecto $B_T^{-1}\lesssim T^{-\theta}$ y dos nodos distintos distan al menos $1/\lceil T\rceil$. Dentro de un intervalo de interpolación se gana el factor lineal de su fracción y entre intervalos basta separar los extremos. En mallas de pasos $2^{-2m},2^{-\lceil m/\theta\rceil}$ hay $O_D(2^{(2+1/\theta)m})$ aristas de tamaño $O(2^{-m})$ para $d$. La suma de los máximos de sus incrementos multiplicados por $2^{m\gamma}$ tiene norma $q$ acotada si $q(1-\gamma)>2+1/\theta$. Enlazar cada vértice al padre y comparar dos puntos en la primera malla de tamaño comparable a su distancia da la seminorma, porque los cocientes de refinamiento son acotados. Esto da todos los órdenes fijos.

Si se cambian las alturas en toda la losa en supremo a lo sumo $l$ antes de reanclar, la seminorma del cambio está acotada por

$$
 C l (1+R_T^{\gamma/2}+T^{\gamma\theta})/B_T\le C' l .
$$

Basta interpolar entre la amplitud y las dos cotas de pendiente $C l R_T/B_T$ y $C l\lceil T\rceil/B_T$. Cuando $\rho>T$ la contracción de 09 conserva el estado en $u$ antes de las inserciones. Las dos marcas agregadas modifican las alturas posteriores en a lo sumo $m_i$ por 09 L19–33 y la contracción en supremo de la evolución.

**Contar con un peso en la llegada.** Sea $\mathcal W$ una ventana como en N204. Sumar sobre sus aristas y limitarse a $\rho>T,\Upsilon\le l$. Tras la contracción y la doble inserción, las opciones desde justo después de la segunda marca tienen pérdidas $d_z\le l$ y cero, como en §6. Al cortarlas en $-T$, la pareja $z,z+1$ es activa con tolerancia $l$ en la **configuración de llegada**, por la comparación estricta de los sufijos de §3. Por tanto, si el peso no negativo de partida $Q(i,u,z)$ está acotado en esa transformación por una misma variable de llegada $Q'_l$ para todas las aristas y puntos considerados, vale

$$
 \int_{\rho>T,\,\Upsilon\le l}
     \sum_{z,z+1\in\mathcal W} I_{z,z+1} Q(i,u,z)\,d\lambda
        \le C l^3\,\mathbb E[N_l Q'_l].
 \tag{11}
$$

Se puede incluir un recorte ulterior de las edades en el peso. En cada sumando se conservan las restricciones de partida hasta imponer en la llegada tanto la actividad como el mayorante. Se cuentan los niveles de 09 L96–111 por pareja y después sólo las parejas activas. No se requiere que la actividad previa haya sobrevivido a la transformación. Si se considera una sola pareja arbitraria, sin suma, basta sustituir $N_l$ por uno.

Para (10), en $Q=H_D(F_T)^{2p}$ se puede tomar $Q'_l=(H_D(F_T)+Cl)^{2p}$ evaluado en la llegada. Para (9), restringir a $T<\rho\le2T$ y usar el peso doble $(1+|i-cu-z|/R_T)^{2p}$. Por (3) en duración $2T$, el primer camino completado hacia atrás de §6 y la comparabilidad de radios, se puede tomar $Q'_l=C_p(1+U+l)^{2p}$ común a toda la ventana, con $U$ de todas las normas ordinarias. En los dos casos el lado derecho de (11) crece a lo sumo como una potencia de $l$ por (Activas) y Hölder. En **partida**, la masa con peso $I$ de la suma en $\Upsilon>l-1$ es $\le C e^{-d' l}$ por (Suma-antigua) e $I\le m_i^2$. Cauchy–Schwarz en cada clase $l-1<\Upsilon\le l$ y suma dan un costo constante para la suma con peso de orden $p$. Para una pareja arbitraria se usa (Contacto) en vez de (Suma-antigua). Una ampliación fija de la ventana se cubre por una cantidad acotada de ventanas.

**Recuperar el factor raro.** Para $1\le n\le R_T$ trasladar la pareja $0,n$ por $a=0,\ldots,\lfloor R_T\rfloor-1$ y promediar las integrales correspondientes trasladando también el peso. Aplicar el triángulo de §4 en cada sumando. Cada arista del intervalo ampliado aparece a lo sumo $n$ veces. Los tests de (10) se dominan por la misma seminorma en radio $D+2$ porque las traslaciones equivalen a corrimientos de $x$ menores que uno y constantes aditivas. En (9) se cambia $|i-cu-a|/R_T$ a $|i-cu-z|/R_T$ pagando a lo sumo uno. Antes de dividir por el número de traslaciones el costo es $\le C_p n$. Para $n>R_T$ ya basta el argumento de una pareja. Esto prueba la primera cota de (9) y la versión sin normalizar de (10) con factor $x_n(T)$. Se divide por el minorante de N204 para ambas leyes.

## 8. Candidata · Regreso de los relojes recientes

De (4) la restricción de $\beta_n$ a $\rho>T$ proyectada sobre $\mathscr F_T$ es una subprobabilidad dominada por la ley ordinaria. La masa faltante es $\beta_n(\rho\le T)$. Por tanto, escribiendo $\omega_T$ para esos relojes y $P_T$ para su ley ordinaria,

$$
 \|\mathcal L_{\beta_n}(\omega_T)-P_T\|_{\rm TV}
   \le2\beta_n(\rho\le T)\le C_p\min(1,(R_T/n)^p).
 \tag{12}
$$

En particular se recupera **toda** la información de las filas en las últimas $T$ unidades si $R_T=o(n)$. Esta conclusión no requiere comparación de etiquetas.

**Implicación adicional bajo la comparación de etiquetas.** Si se dispone de 50 L69–80 con error $\varepsilon_n$, entonces

$$
 \|\mathcal L_{\nu_n}(\omega_T)-P_T\|_{\rm TV}
         \le C\varepsilon_n+C_p\min(1,(R_T/n)^p).
 \tag{13}
$$

La fórmula de 50 da $\varepsilon_n=e^{-d(\log n)^{1/5}}$ y la de N201 L12–21, 190–194 daría $n^{-\epsilon}$. Aquí sólo verifico la implicación. La densidad de $\beta_n$ respecto de $\nu_n$ es $Z_*/\mathbb E_{\nu_n}Z_*$, de denominador uniformemente positivo. Así la distancia de sus leyes en $G_{j_0}$ es $\le C\varepsilon_n$. Según 44 L3–14 y 49 L14–27, se puede leer $\omega_T$ de $G_{j_0}$ si el borde superior de $U_{C_{j_0}}$ queda antes de $-T$, y asignar una configuración fija en caso contrario. La excepción implica $\rho\le T+C n^{2/5}$. Por (7) cuesta en las dos leyes $O_p(\min(1,(R_T/n)^p))$ para cada $p$ fijo, elevando el orden de (7) si hace falta. En efecto para $T<n^{2/5}$ se usa $R_{C' n^{2/5}}\le C''n^{4\Theta/5}$, y si $T\ge n^{2/5}$ basta duplicación a factor fijo. La contracción de variación total y (12) prueban (13).

Bajo (Par-potencia) de N201 L174–181 la misma cota con error $n^{-\epsilon}$ vale para la distancia entre la ley conjunta de $((I,B_{0n}),\omega_T)$ bajo $\nu_n$ y $\mathcal L_{\nu_n}(I,B_{0n})\otimes P_T$. Tomar $n'=n$ y promediar la segunda ley condicional independiente. Se acota la esperanza de la distancia de la ley de etiquetas dada $G_{j_0}$ a su marginal. Aplicar al registro de relojes truncado recién construido y retirar el truncamiento por (7). El eventual cambio de convención de norma cuesta dos. No se deduce que la entrada en $-T$ sea independiente de esos relojes bajo la ley de área.

## 9. Candidata · Vida y tamaño de una inserción ordinaria

La marca extra se coloca en la fila cero y en un tiempo determinista, sin sesgo de masa. Sean $\tau$ la primera edad de respuesta idénticamente nula, $f_0$ el aumento inicial, $S(t)$ el soporte de la respuesta a edad $t$ y $Q(t)$ su suma espacial. Para $T\ge1$, algún $d>0$ y cada $p$ fijo positivo se obtienen

$$
 \begin{aligned}
 \mathbb P(\tau>T)&\asymp 1/R_T,\\
 \mathbb E\left[e^{d f_0}+
       \left(\sup_{z\in S(T)}\frac{|z-cT|}{R_T}\right)^p
          \,\middle|\,\tau>T\right]&\le C_p,\\
 \mathbb E[|S(T)|^p\mid\tau>T]&\asymp_p R_T^p,\qquad
 \mathbb E[Q(T)^p\mid\tau>T]\asymp_p R_T^p .
 \end{aligned}\tag{14}
$$

En particular $\mathbb E[M(T)^p]\asymp_p 1/R_T$. No se afirma una cota inferior de la anchura válida con probabilidad tendiente a uno.

**Vida.** Por 08 L49 la extinción es absorbente y $M(T)$ es entero, de modo que $\mathbb P(\tau>T)\le\mathbb E M(T)\le C/R_T$. Si el origen cero es elegido para al menos una salida en la losa de duración $T$, su altura al insertar aumenta en $f_0\ge1$ y ese mismo camino transmite íntegramente el aumento. La probabilidad de ese evento es $\mathbb P(I_0(T)\ne I_1(T))\asymp1/R_T$ por 33 L68–79. Esto da el minorante de supervivencia sin sesgo de amplitud.

### Filas casi ganadoras sin contarlas varias veces

Trasladar el ensayo a $-T$ y tomar una ventana $\mathcal W$ de $\lfloor R_T\rfloor+1$ destinos a tiempo cero. Para cada fila inicial $i$ con acceso a algún destino de la ventana, evento denotado $J_i$, escribir

$$
 D_i=\min_{z\in\mathcal W:\,P_i^z>-\infty}
 \left[\max_k(h_k(-T)+P_k^z-P_i^z)-h_i(-T)\right],
 \qquad P_k^z=H_{-T,0}(k,z).
$$

Con $\mu(X)=\mathbb E\sum_i\mathbf1_{J_i} X_i$, se tiene

$$
 A=\sup_{y\ge0}\mu(D_i\le y)/w(y)\le C,\qquad
 \mathbb E\sum_{i:S_i\cap\mathcal W\ne\varnothing} e^{d f_i}\le C ,
 \tag{15}
$$

donde $w$ es el peso de 15 y $S_i$ es el soporte al presente de la inserción de prueba en $i$. Cada inserción se ensaya por separado en el mismo fondo.

Para verificarlo hay dos modificaciones precisas en 14. La medida de tiempo es un átomo determinista en $-T$, y en lugar de un máximo corregido se usa un mínimo finito de máximos con listas fijadas por los relojes posteriores al corte. La masa inicial es finita por los conos de las salidas. La única comparación del déficit necesaria en 14 L47–57 sigue siendo cierta, pues el mínimo de esas funciones no decrece al aumentar el perfil y el sustraendo es la misma altura de $i$. Todos los términos son invariantes por suma de constantes. No se selecciona un destino a partir de la entrada para luego fijarlo en la consulta. Por el mismo cálculo de §3 se tienen (Consulta), (Sitio) y la transferencia de (Ahorro) con este $A$.

Tomar $h=r_0\lceil1+y\rceil$, $P=g_0(h)$ y $W=10P$ como en 15 L43–51. Aplicar **sólo el primer aumento** de 15 L69–74 en la banda hacia $(i,-T)$. Sobre $D_i\le y$ salvo costo $C_b A e^{-(\log h)^b}$ el éxito tiene los siguientes requisitos integrados. La altura de $i$ gana al menos $6h$ con probabilidad auxiliar $\ge3/4$ antes de descontar los fallos, el cociente de densidades en la llegada es $\le2$, fuera del radio $W$ las alturas no cambian y dentro cambian a lo sumo $C P^2$. Para estas últimas dos restricciones basta el alcance de tasa dos, el techo de $40P$ cobros y los gradientes en radio $60P$ al comienzo de esa banda acotados por $P$, tal como en 15. Se usan la misma entrada anterior y los mismos relojes posteriores a $-T$.

Para algún destino de la ventana $i$ estaba a distancia $\le y$ del máximo. En la llegada ningún origen fuera del radio $W$ puede ganarle hacia ese destino. Por ello $i$ queda a distancia $\le W$ de uno de los $K$ orígenes elegidos en la llegada. La cota de densidad permite sumar sobre $i$ en una sola ley ordinaria. En particular

$$
 (3/4)\mu(D_i\le y)\le 2(2W+1)\mathbb E K+C_b A e^{-(\log h)^b}.
$$

Usar 33 L68–79, fijar $r_0$ grande y absorber tras dividir por $w(y)$. Para la segunda parte de (15), una respuesta positiva exige $D_i<f_i$ por el máximo de caminos. En $f_i=l$ grande aplicar (Sitio) con tolerancia $l$ a $\eta_i(-T)$, cuyo módulo es entonces $l-1$. El costo $C w(l)e^{-d'l}$ se suma con $d<d'$. Para $l$ acotado basta la primera parte.

### Control de la posición en el suceso de supervivencia

En (3) para la ventana fijada tomar $U=1+V+W_{\rm ent}^4$, donde $W_{\rm ent}$ es la envolvente de la entrada de §2. La variable $V$ sólo usa relojes de $(-T,0]$ y $W_{\rm ent}$ puede tomarse como el supremo del perfil centrado dividido por el peso de §2. Afirmo que, para cada $p>0$,

$$
 \mathbb E\sum_{i:S_i\cap\mathcal W\ne\varnothing}
            (1+V+W_{\rm ent}+f_i)^p\le C_p.
 \tag{16}
$$

En efecto para un umbral $L$ grande tomar $y=\lceil\exp((\log L)^{1/8})\rceil$ en el aumento anterior. Los índices con $f_i>y$ cuestan $C e^{-d y}$ por (15). En los demás se requiere $D_i\le y$. Sobre el éxito del aumento la variación de $1+V+W_{\rm ent}$ es a lo sumo $C P^2$ por el cambio en supremo al tiempo $-T$, aun al restar la altura del sitio central. Aquí $P^2=\exp(O(\sqrt{\log L}))=o(L)$. Por ello el exceso sobre $L$ en la partida implica exceso sobre $L/2$ en la llegada. Repitiendo la desigualdad de (15) para este evento se obtiene como costo

$$
 C e^{-d y}+C(2W+1)\mathbb E[K\mathbf1_{\{1+V+W_{\rm ent}>L/2\}}]
                     +C_b A e^{-(\log h)^b}.
$$

El término central es menor que cualquier potencia inversa de $L$ por los momentos ordinarios y $W=L^{o(1)}$. En el último basta $b=16$. La integración de colas y (15) dan (16). Este paso evita aplicar directamente Hölder ordinario a un evento de probabilidad $O(1/R_T)$.

Para cada $z\in S_i\cap\mathcal W$ hay un camino desde $i$ con pérdida $<f_i$ hacia $z$, por lo que (3), (15) y (16) acotan uniformemente la esperanza de

$$
 \sum_{i:S_i\cap\mathcal W\ne\varnothing}
 \left[e^{d f_i}+
   \left(\sup_{z\in S_i\cap\mathcal W}|z-i-cT|/R_T\right)^p\right].
$$

Por traslación esta esperanza es al menos $|\mathcal W|$ veces la del mismo corchete para $i=0$ y todo $S(T)$, con el indicador de supervivencia. En efecto tras trasladar cada sumando a la fila de inserción cero, se está sumando sobre las ventanas $\mathcal W-i$. En cada realización con soporte no vacío, un sitio de máximo desvío pertenece a exactamente $|\mathcal W|$ de esas ventanas. Dividir por $|\mathcal W|\mathbb P(\tau>T)\gtrsim1$ prueba la segunda línea de (14).

Para los tamaños, $Q(T)\le f_0 |S(T)|$ y $|S(T)|$ está acotado por uno más el doble del desvío máximo sin escalar. Se obtienen todos los mayorantes de (14). Por (6), $\mathbb E[Q(T)\mid\tau>T]\asymp R_T$ y el segundo momento condicional es $O(R_T^2)$. Por Cauchy–Schwarz la probabilidad condicional de $Q(T)\ge c_0 R_T$ está uniformemente separada de cero. Descartando $f_0$ mayor que una constante grande se conserva una probabilidad positiva y se obtiene $|S(T)|\ge c_1 R_T$. Esto concluye (14).

### Segunda prueba de la escala de $\mathcal B_n$

El mayorante de supervivencia usado en (14) también se obtiene directamente de (15) por la suma de traslaciones anterior, sin emplear N204. El minorante sólo usa (Orígenes). Por lo tanto la prueba de (14) admite ese orden independiente. De (6) y (14) se deduce $\mathcal B_n(T)\le \min(j,n\mathbb E M(T))\le C x_n(T)$. Para el otro sentido,

$$
 \mathbb E\sum_m L_m(T)^2\le\mathbb E[|S(T)|Q(T)]\le C R_T,\qquad
 j^2\le \mathcal B_n(T)\left(j+\frac{C R_T}{n}\right).
$$

En la última desigualdad se aplica Cauchy–Schwarz en la suma y la esperanza, descomponiendo $L>0$ en los factores $\sqrt{\min(n,L)}$ y $L/\sqrt{\min(n,L)}$. Se recupera $\mathcal B_n(T)\ge d x_n(T)$ sin borrar una separación. Asimismo $j-\mathcal B_n(T)=\mathbb E\sum_m(L_m(T)-n)^+\le\mathbb E[Q(T)\mathbf1_{\{|S(T)|>n\}}]$, que da otra prueba de (7) para $\beta_n$ por (14).

### Volumen total

Sea $\mathcal V=\int_0^\infty Q(t)\,dt$ y $\mathcal V_1=\int_0^\infty |S(t)|\,dt$. Son finitos casi seguramente por extinción y los conos. Se tiene

$$
 \mathbb P(\mathcal V>T R_T)\asymp
 \mathbb P(\mathcal V_1>T R_T)\asymp R_T^{-1}.
 \tag{17}
$$

Para el mayorante basta $\mathbb P(\tau>T)+\mathbb E\int_0^T Q(t)\,dt/(T R_T)$ y (6). Para el menor, $X=\int_T^{2T}|S(t)|\,dt$ tiene media al menos $d T$ y segundo momento a lo sumo $C T^2R_T$ por (14), Cauchy–Schwarz y (Reloj). Sólo puede ser positivo en $\tau>T$. Por tanto $\mathbb E[X\mathbf1_{\{X\le a T R_T\}}]\le C a T$ y eligiendo $a$ pequeño se conserva al menos la mitad de la media en el complemento. Cauchy–Schwarz da probabilidad al menos $d'/R_T$ de superar $a T R_T$. Aplicar a $T/a$ y usar (Reloj) prueba (17). Bajo (CU) la vida tiene cola comparable a $T^{-2/3}$ y ambos volúmenes tienen cola comparable a $x^{-2/5}$. Sus umbrales de momentos positivos son respectivamente $2/3$ y $2/5$, con divergencia logarítmica de la integral de cola en las fronteras.

## 10. Fuentes y estado de revisión

Las referencias numéricas del texto designan los capítulos de la carpeta de prueba, salvo las versiones N indicadas. Fechas locales de modificación y SHA-256 completos de los archivos de trabajo. Los usos de 44, 49 y 50 se restringen a la comparación condicional de §8 y a la formulación alternativa de la cuenta de 09 en §6. N201 sólo interviene como hipótesis explícita de §8.

| Versión | Fuente | Modificación | SHA-256 |
|---|---|---|---|
| N204 | [alternativas/antiguedad.md](../alternativas/antiguedad.md) | 2026-12-15T00:28:04-03:00 | `8f5ad8b3015d90a406f44e08e8ce163f808a4246e9899353d42c657674c3037d` |
| N179 | [alternativas/retirada.md](../alternativas/retirada.md) | 2026-12-14T23:34:40-03:00 | `826d02e52bb4e113676356456f43ff8a1add3f8d75969c9a1f67f7dd1939a602` |
| N061 | [alternativas/objetivo_uno.md](../alternativas/objetivo_uno.md) | 2026-12-14T20:36:03-03:00 | `9237c76d96104500451cd64d5547e0a81fd39576ec8af5efa21ce89d761615a2` |
| N017 | [prueba/01_modelo.md](../prueba/01_modelo.md) | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N029 | [prueba/04_listas.md](../prueba/04_listas.md) | 2026-12-14T18:50:29-03:00 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| N031 | [prueba/07_encaje.md](../prueba/07_encaje.md) | 2026-12-14T18:56:41-03:00 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N033 | [prueba/08_umbral.md](../prueba/08_umbral.md) | 2026-12-14T19:01:49-03:00 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N036 | [prueba/09_intercambio.md](../prueba/09_intercambio.md) | 2026-12-14T19:04:10-03:00 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N048 | [prueba/13_bandas.md](../prueba/13_bandas.md) | 2026-12-14T19:23:27-03:00 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |
| N053 | [prueba/14_testigos.md](../prueba/14_testigos.md) | 2026-12-14T19:27:32-03:00 | `32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31` |
| N058 | [prueba/15_aristas.md](../prueba/15_aristas.md) | 2026-12-14T19:32:24-03:00 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N055 | [prueba/16_difusivo.md](../prueba/16_difusivo.md) | 2026-12-14T19:30:53-03:00 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N059 | [prueba/17_contactos.md](../prueba/17_contactos.md) | 2026-12-14T20:30:07-03:00 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N062 | [prueba/18_franja.md](../prueba/18_franja.md) | 2026-12-14T20:38:10-03:00 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| N068 | [prueba/22_escalas.md](../prueba/22_escalas.md) | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N071 | [prueba/24_tramos.md](../prueba/24_tramos.md) | 2026-12-14T20:50:43-03:00 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N107 | [prueba/33_ramas.md](../prueba/33_ramas.md) | 2026-12-14T21:39:00-03:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [prueba/34_palabra.md](../prueba/34_palabra.md) | 2026-12-14T21:41:55-03:00 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N116 | [prueba/37_borrar.md](../prueba/37_borrar.md) | 2026-12-14T21:46:18-03:00 | `f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b` |
| N129 | [prueba/44_datos.md](../prueba/44_datos.md) | 2026-12-14T22:08:29-03:00 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| N199 | [prueba/49_masas.md](../prueba/49_masas.md) | 2026-12-15T00:08:28-03:00 | `cdde76311dd53ed211c062c50a3ca3278118e1f70a868d8f5d4877a747e8aa16` |
| N148 | [prueba/50_acoplar.md](../prueba/50_acoplar.md) | 2026-12-14T22:32:02-03:00 | `c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7` |
| N201 | [alternativas/continuar.md](../alternativas/continuar.md) | 2026-12-15T00:19:14-03:00 | `607b10837aba39d60bf7f2ee356d5eeec47b9c3082759296db4bcc10953a80d5` |
