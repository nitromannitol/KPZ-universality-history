# De las rectas a las dos bandas · Lectura adversarial integral

14 de diciembre de 2026, Santiago de Chile, UTC−03. Revisión matemática interna e independiente de los capítulos 07–13. Las referencias de línea cuentan los blancos. Reconstruí las implicaciones desde los enunciados concedidos de 01–06 y sólo después cotejé las lecturas previas. El inventario al final fija las versiones.

**Dictamen favorable para M16–M44 en los alcances siguientes.** En la ley ordinaria de equilibrio, con constantes locales en la pendiente, se obtienen los momentos de (Orden), el flujo de pares, la separación con logaritmos, el ahorro en la característica y el piso de varianza. No encontré un paso que requiera presuponer (CU), (IB), un límite de varianza, una cota de presión o la identificación del paisaje. Este dictamen cubre las implicaciones a partir de los insumos concedidos. La versión de 12 con $L=1$ sigue condicionada a la cuarta norma espacial sin pérdida. El §8 contiene un refinamiento candidato del crecimiento con el orden, ajeno al dictamen sobre los capítulos.

## Insumos y alcance

Uso $r\in K\Subset I$, $c=v'(r)$, $r=R(c)=-G'(c)$ y $j=v(r)$. Hago las ampliaciones fijas necesarias dentro del interior. La uniformidad se refiere a cotas comunes para elecciones deterministas. Los eventos para todos los caminos o todos los cortes se especifican por separado. Trabajo a tiempo determinista, con el perfil entero $\mu_r$ construido en los relojes pasados e independiente de los posteriores. Para varias pendientes tomo los mismos relojes en ambos sentidos. La entrada de una recta a tiempo finito sí puede ser real. Para el acceso y las comparaciones empleo $H=-\infty$ si falta conexión. En los momentos de semilla uso $H^+=0$ en ese caso.

- De 01, líneas 5–39, 93–99 y 111–119, uso alcance, cruces, ley de grandes números de la recta, (Afín), (Inserción) y la densidad de cambio de intensidad. De 02, línea 101, uso la unicidad del apoyo.
- De 03, líneas 5–28, 67, 94–127 y 133–144, uso el equilibrio y su realización conjunta, el razonamiento de cancelación, la cuenta finita de marcas virtuales y el orden convexo de la corriente. De 04_listas, líneas 5–18, uso (Masa). La vía de 04_caras es prescindible para esta lectura.
- De 05, líneas 3–10, uso la probabilidad de error de la semilla en compactos interiores, con ambas convenciones según el uso. De 06, líneas 3–9 y 198–204, sólo la continuidad cuantitativa de $v'$ y las inversas. El cambio de N030 a N173, líneas 94 y 196, deja intactos esos enunciados.

## 1. Encaje y orígenes · 07, líneas 3–126

**La recta en los relojes del equilibrio, líneas 3–20.** Acoplo el gradiente $X$ desde la constante $r$ y el estacionario $\xi$. Los conos de lectura son finitos e independientes de los datos, y cada actualización es continua. Esto da Feller también en el producto real. La media de $X_i$ permanece en $r$ por conservación y traslación. Para la ley conjunta promediada en $[0,T]$ el costo de la primera coordenada es
$$
  T^{-1}\mathbb E W_T(r)-cr\ \longrightarrow\ G(c).
$$
La coercividad da ajuste en el producto numerable. Por Feller y traslación de la ventana, cada límite es estacionario. Su costo es $\le G(c)$ por Fatou y $\ge G(c)$ por el máximo con entrada media, válido en los reales. Convergen tanto las medias del costo como sus truncaciones continuas. Como el costo domina $1+\min(c,1-c)|X_i|$, esto da integrabilidad uniforme en cada subsucesión convergente. Al desintegrar por la densidad espacial preservada, cada componente vuelve a tener costo mínimo. Por la unicidad del apoyo su densidad es casi seguramente $r$.

Para forzar una cancelación con signos opuestos en $i<j$, restringir ambas muestras a módulo $\le B$ en $[i,j]$ mantiene masa positiva para algún entero $B$. Prescribo grupos de $B+1$ anillos en $i-1,i,\ldots,j-1$, en ese orden, excluyendo otros de la banda ampliada de $i-2$ a $j$. Cada fila aún sin enviar sólo recibió masa. Antes de su primer envío ambas componentes son positivas. A falta de cancelación previa, la discrepancia de $i$ conserva su signo hasta que el primer envío de $j-1$ fuerza cancelación en $j$. Esto contradice la pérdida media nula en equilibrio. El orden global y la densidad común dan diagonalidad por Birkhoff, incluso si la orientación fuera aleatoria. La media temporal de $\mathbb E|X_0-\xi_0|$ tiende a cero y la función es no creciente por cancelación, luego tiende a cero sin promediar. Trasladar el origen temporal identifica la ley conjunta buscada con el estado construido en el pasado. El error en primera norma para $n$ fijo es $2n$-Lipschitz en $r$ por orden y medias. Esto admite precios móviles y red finita, sin pedir una tasa de relajación para $n$ creciente.

**Comparar dos horizontes, líneas 25–78.** La inversión de (Velocidad) da $R(u+l)-R(u)\ge\exp[-C\log^2(C/l)]$. En la losa final de duración $s$ un óptimo largo hacia $y$, con $m$ avances allí, tiene recompensa afín en ese tramo igual a $W_S^y(z)-W_{S-s}^{y-m}(z)$, con el segundo máximo en la losa previa. El cono limita $m\le3s$ salvo costo exponencial. Ensayo todas esas filas antes de elegir el óptimo. Para $S-s<1$ basta (Palabras) a duración uno. Para los otros ensayos (Afín) a tolerancia $\epsilon s$ paga en el exponente al menos $d\epsilon^2s^2/S$, con prefactor total $O((1+S)^2)$.

Si $z'=R(v'(z_1)+l/4)$, al cambiar el precio en el tramo común se obtiene
$$
 m/s\le v'(z_1)+l/4+3\epsilon/(z'-z_1).
$$
El precio $R(v'(z_2)-l/4)$ da el límite inferior opuesto para el segundo camino. Con $\epsilon=\exp[-C_1\log^2(C_1/l)]$ ambos errores finales son $\le l/12$. La fila inicial del tramo hacia cero queda a la derecha de la del tramo hacia $n$ por al menos $sl/3-n>0$. Intercambiar sufijos da ambas desigualdades de 07.35, con cualquiera de las dos asignaciones de horizontes.

Pongo $q_k=(3/2)^k$, $l_k=2^{-k-1}\delta$. Para $P\ge4$ se tiene $P^{q_k-1}\ge2^k$ y $T_k l_k/4\ge T\delta/8$. La elección de $C_0$ vale para todos los $k$ porque $\sup_k (1+k)^2/q_k<\infty$. La cuenta sin eliminar el factor de $T/P$ es
$$
 \frac{T_k^2}{T_{k+1}}P^{-q_k/12}
 =TP^{5q_k/12-1}=(T/P)^{7/12}T_k^{5/12}.
$$
Como $T_{k+1}/T_k^{3/2}=(P/T)^{1/2}$ se absorben los factores polinómicos. Detener la exploración al alcanzar el borde izquierdo del recinto da un ensayo interior medible que declara también el fallo de alcance. Las cadenas monótonas de ambos signos se comparan con $S_n$ pasando a una subsucesión común casi segura, con $(T,\delta,n,r)$ fijados. El conjunto nulo puede depender de esos datos.

**Costos locales, líneas 82–98.** Para $\delta$ fijo el costo acumulado es $O_\delta(e^{-d_\delta T})$ por la primera desigualdad de (Local). En las dos puntas de cada recta a $T=C_\delta(1+n+x)$ se paga el exponente $d_\delta\min(x^2/n,x)$, y si $x>n$ se absorbe el prefactor adicional en $x$. Esto prueba (Laterales) y el momento exponencial para un gradiente. Para $n=1$ y $x\ge1$, la duración del testigo es $R=T_{k+1}$ con $R/x\asymp_\delta(T_k/T)^{3/2}$. Basta $5/12\ge(3/2)(2/9)$ para (Testigo). Las duraciones crecen al menos geométricamente. Agrupando por $R/x$ diádico la suma admite cualquier peso polinómico fijo de $R$ a cambio de disminuir el exponente en $x$. Al consultar antes de una marca real se excluye esa marca del testigo y se integran los nulos deterministas por (Inserción).

**Competidor y banda, líneas 103–126.** Para ambos signos escribo $a=c\pm\delta$, $b=c\pm3\delta/2$, $z=R(a)$ y $z'=R(b)$. En la cola superior uso $m_0=\lfloor au\rfloor$, en la inferior $m_0=\lceil au\rceil$. La unión en $m\le3u$ de (Encaje) a horizonte $40u/\delta$ da
$$
 h_{-m}(-u)-h_{-m_0}(-u)\le z(m-m_0)+u^{3/4}.
$$
En la cola inferior se usa la parte inferior para el incremento opuesto. Los exponentes $\delta\sqrt u$ y $u^{5/12}$ absorben prefactores y filas, conservando $d u^{1/3}$ al aumentar $C_2$. El premio relativo a la entrada en $-m_0$ queda acotado por
$$
 uG(a)+(z'-z)(bu-m)+O(u^{3/4}).
$$
El producto es $\le-\delta u|z'-z|/2\le-u^{7/8}$ por (Separar). El competidor a velocidad $a$ obtiene $uG(a)-O(u^{3/4})$ por (Puntual), incluido el acceso. Usar la velocidad central $c$ habría dejado un resto convexo sin control relativo. Para (Banda) basta $C_2d_0^2<1/2$ con margen. El costo de un sufijo con la entrada de su corte está dominado por la pérdida total. Para $u\ge\delta T\ge\sqrt T$ alcanza la tolerancia $u^{3/4}\ge T^{3/8}$. Los cortes enteros y $T$ cubren todos los caminos por monotonía de fila. El tramo final cuesta $O(\delta T)$ y $T\exp[-d(\delta T)^{1/3}]\le C e^{-d'T^{1/4}}$.

## 2. Proyección, extinción y masa · 08, líneas 5–77

**Extremos y umbrales, líneas 5–44.** Actualizar una etiqueta de origen sólo copia su valor o el de la izquierda. Se conserva la lista ordenada y el desempate local da el origen extremo en cada corte. El pasado elegido es común tras un encuentro. Por traslación y alcance finito, $\mathbb E(I_m-I_0)=m$. Cada origen con descendientes tiene un último destino, de modo que
$$
 \mathbb P(\exists y:I_y=0)=\sum_y\mathbb P(I_y=0<I_{y+1})
 =\mathbb P(I_0<I_1).
$$

En la exploración inversa la lista antes del salto usa $(-s,0]$ y el valor posterior incluye la marca revelada al corte. El promedio sobre la entrada ordinaria de $\mathbf1_{\{Z>l\}}$ da la martingala de proyección. La tasa media de filas activas es $\le2(1+s)$ por los dos conos. En cada horizonte finito la proyección es escalonada. Restar la integral de los saltos previsibles $g_{il}$ contra los relojes compensados deja una martingala continua de variación finita, luego constante. La isometría en $[u,T]$ paga a lo sumo la varianza residual en $u$, suficiente al hacer $T\uparrow\infty$.

En las filas con algún acceso, el cruce ordena $d_i=P_i-Q_i$ incluso si una opción vale $-\infty$. A lista fija la actualización sólo puede encender el indicador si $d_i>l$ y sólo apagarlo si $d_i\le l$. Para $k=I_0<I_m=b$ con $b-k\le R$ se tiene en el mínimo $d_k>Z=l\ge d_b$, y en el máximo $d_k\ge Z>l=Z-1\ge d_b$. Se cobra la actualización de $k$ en el primer caso y de $b$ en el segundo. El umbral entero es esencial para el máximo. La fila está en los $R$ enteros junto al cambio de signo de $d_i-l$, aun con huecos de acceso. La lista la fijan los relojes y $l$ antes de integrar la entrada. El signo fijo da probabilidad de cambio $|g_{il}|$. Dos aplicaciones de Cauchy–Schwarz y el promedio de edades en $[t/2,t]$, con $\lambda_m$ no creciente, dan
$$
 \lambda_m(t)\le m/R+\sqrt{2R/t}\sum_l\sqrt{R_l(t/2)} .
$$
Para $m=1$ las dos colas exponenciales controlan la serie. Con $R=\lceil t^{1/3}\rceil$ se obtiene (Vecinos).

**Inserción fija, líneas 49–77.** Cada supernivel positivo de la respuesta sólo puede perder su extremo izquierdo o ganar el sitio a la derecha. La suma de variaciones de los indicadores de nivel da la variación total espacial $2M$, con $M$ no creciente. Si $A$ suma las amplitudes durante una unidad en una fila y $N$ cuenta sus marcas, la desigualdad de 08.51 da
$$
 \|A\|_q\le(\mathbb E N^{2q-1})^{1/(2q)}
       \big(\mathbb E\sum_{\text{marcas}}f^{2q}\big)^{1/(2q)}
 \le C q^2 .
$$
Se aplica Mecke a los valores previos. Condicionar primero en $N$ no preservaría su ley ordinaria.

Al insertar en $[-1,0]$ y leer en $t-1$ se obtiene una cota superior para $\mathbb E M(t)$ porque la edad es $\le t$. Mecke transforma esa media en la suma esperada de máximas pérdidas al retirar marcas reales. Si una pérdida es positiva, todos los óptimos ordinarios de algún destino cobran la marca. El camino de desempate mínimo prolongado hasta $-1$ tiene a tiempo cero una fila entre $0$ y el alcance desde $(0,-1)$. La cola sobre $\lceil\log t\rceil$ cuesta menos que cualquier potencia inversa. Para las demás filas basta la unión de los eventos de supervivencia, de costo $C(1+\log t)t^{-1/3}$. Cobrar la suma de pérdidas por $A$ y usar su norma décima da $C(1+\log t)^{9/10}t^{-3/10}\le C't^{-1/4}$, sin independencia.

Sumar sobre filas de inserción la diferencia absoluta a dos destinos vecinos equivale en media a la variación total de una inserción fija por traslación. Para tiempos distintos en una fila, compensar los cambios de la respuesta usa el módulo de la diferencia previa con la izquierda. Su costo es $\le2\int_{u\wedge v}^{u\vee v}\mathbb E M(T+s)\,ds$. Esto da (Respuesta). Para (Masa-cruda) la media condicional es $j$ por 04_listas. Cada respuesta es $\le f_i$ y sólo importan $1+\operatorname{Pois}(T+u)$ filas, fijadas por los relojes posteriores e independientes de la entrada. La triangular condicional da $C q(1+T+u+q)$ en norma $q$.

## 3. Dos inserciones y el cobro global · 09, líneas 3–122

La referencia de 09.3 es pertinente como antecedente. Cotejé [Gu, Quastel y Xian, arXiv:2611.33444v1, §2.3, p. 7, teorema 2.3](https://arxiv.org/pdf/2611.33444#page=7). Allí se trata una integración por partes para el punto fijo KPZ y funcionales cilíndricos, con $h_0\in C_c^1$ en el enunciado. La demostración de OSBD que sigue se obtiene por Mecke y el orden de dos marcas.

**Variación de los potenciales, líneas 7–48.** Anclo antes de la primera época afectada, con una unidad de margen. Al cruzar la virtual de $l=i+1$ una real de $i$, el fondo tras Mecke es $h^i$ y la respuesta pasa de $U$ a $U+d$. Para la virtual de $i$ al cruzar la real de $l$ el fondo es $h^l$ y la respuesta pasa de $X+d$ a $X$. El orden $li$ impide transmitir la actualización de $i$ a $l$, por lo que $H=h^{li}=h^i\vee h^l$. En el orden $il$ se agrega la opción $1+b_i'+P_l^a$. Se deduce por coordenadas
$$
 0\le X_a\le f_i,\qquad 0\le d_a\le D=(1+b_i'-b_l')^+\le f_i,
 \qquad U_a>0\ \Rightarrow\ d_a=D.
$$
La última implicación permite dividir el recorrido de $U+d$ en $w>D$ y $w<D$ para recuperar primero $U$ y luego $d$. En el cobro de $b$ mientras $a$ está quieta, para $w<D$ la restricción $w\ge U_a+d_a$ equivale a $w\ge d_a$ porque $U_a>0$ impone $d_a=D$. Para $w>D$ equivale a $w-D\ge U_a$. Resulta en ambos potenciales la variación
$$
 \mathcal P(H-X,X)+\mathcal P(H,d)-\mathcal P(H-X,X+d).
$$
Al cruzar una lectura se pierde por separado su respuesta. Sobre cada unidad el supremo de $f_i$ se domina por $1+|\eta_i|$ al comienzo más la corriente del vecino izquierdo. Hay todos los momentos a horizonte fijo. Para distancia $m\ge2$ se requieren al menos $m-2$ avances ordinarios ordenados. La cota factorial de 09.48, incluso después de tomar raíz, es sumable en las filas. Justifica sumar los cruces y tomar límites laterales. Para horizontes crecientes se emplean los recortes de 10 y 11.

**Ambas orientaciones de área, líneas 53–72.** A nivel pagado $H_a+z$ la otra coordenada, descontando $H_k$, lee $\max(-X_k,z)$ si $z<0$ y $(d_k-d_a+z)^+$ si $z>0$ en la ruta separada. En la conjunta lee $\max(-X_k,d_k-d_a+z)$. Para $d_k\ge d_a$ sólo contribuye el tramo $z<0$, de módulo integrado $I_{ak}$. Si $\theta=d_a-d_k>0$, hay que conservar las dos partes. Su suma es
$$
 \int_0^\theta \{\min(X_a,(X_k-s)^+)+\min(X_k,s)\}\,ds
   =\int_0^\theta\min(X_k,X_a+s)\,ds=I_{ka}.
$$
Aquí se usa $\theta\le d_a$. Por el teorema del valor medio la potencia del test cuesta como máximo $(p-1)(|Y|+2m_i)^{p-2}$ por la suma de ambas áreas para cada coordenada distinta de la pagadora. En un par simultáneo con $a$ a la izquierda, (Orden-X) excluye $I_{ka}>0$. El argumento absoluto a épocas distintas conserva ambas orientaciones.

**Qué salta en la segunda marca, líneas 77–93.** Fijo los dos terminales en la misma realización. Si $x$ califica para $\mathcal M(v)$, sigo una continuación óptima a $a$ hasta otro corte, anterior a ambos terminales. De fallar allí la desigualdad estricta, su prefijo concatenado con la continuación a $k$ destruiría la desigualdad original. El puntaje hacia $a$ sólo puede crecer porque la nueva altura domina la transmitida por el prefijo. Esto prueba monotonía temporal con el conjunto inicialmente vacío permitido.

Si $I_{ak}>0$, se tiene $X_a>0$ y $d_k>d_a$. Tras insertar $il$, los terminales son $h'_a=b_i'+P_i^a+d_a$ y $h'_k=1+b_i'+P_l^k$. Justo antes de $l$ la opción de $i$ alcanza ambos, quedando excluida por igualdad. La de $l$ tampoco califica, pues $1+b_i'+P_l^a\le h'_a$ y al retroceder la marca ambos premios desde $l$ suman uno cuando son finitos. Las otras filas tienen los puntajes originales hacia $a$, a lo sumo $h_a$. Justo después, la fila $i$ califica porque su puntaje hacia $k$ es $\le h'_k-d_k$ y hacia $a$ es $h'_a-d_a$. En particular
$$
 \mathcal M(u-)\le h_a\le h_a^l=h'_a-d_a-X_a,\qquad
 \mathcal M(u)\ge h'_a-d_a .
$$
Para $f_i\le b$ salta sobre los $X_a$ enteros de $h'_a-d_a-X_a+1$ a $h'_a-d_a$, todos dentro de $[h'_a-2b,h'_a]$. Además $I_{ak}\le b X_a$. La cuenta admite accesos parciales y un máximo previo $-\infty$.

**Traslado a la ley ordinaria, líneas 98–122.** Para $m=\lfloor b/10\rfloor$ la probabilidad de una cadena de $m$ antecesoras es $\le3^m/m!$ por las palabras y Mecke factorial, admitiendo repeticiones de fila. Sin cadena tan larga basta una Poisson de media $2m+1$ como mayorante en la banda. Así $K_i>b$ cuesta $Ce^{-db}$. Para decidir el éxito al nivel entero $b\ge1$ alcanza explorar hasta $b+1$ marcas en las $2b+3$ filas centrales. Una cadena que salga de ellas ya hubiera dado fallo.

La contracción desde $u-1$ por $1-\varepsilon=b/(b+1)$ preserva el orden por filas iguales o vecinas. Una marca vecina anterior a la movida, en la unidad, era también antecesora. El orden preservado recupera el mismo conjunto de antecesoras, de donde resulta la inyectividad. Condicionando en el exterior y los conteos por fila, los tiempos ordenados tienen densidad constante. El jacobiano en cada pieza es $(1-\varepsilon)^{K_i}$ y la multiplicidad de preimágenes es a lo sumo uno. El costo total de densidad es $\le(1+1/b)^b\le\mathrm e$. La primera marca se puede colocar en cualquier $s\in(u-\varepsilon,u)$ porque en las filas $i-1,i,l$ se abrió ese hueco y las operaciones intermedias conmutan con ella.

Para controlar todos los pares a la vez, fijo el ancla antes de $\inf J-1$. En el ambiente de llegada denoto por $B_b(u)$ el número de enteros del intervalo $[h_a-2b,h_a]$ que pertenecen a $(\mathcal M(u-),\mathcal M(u)]$. El terminal y el máximo se recalculan en ese ambiente. Integrando la primera marca a densidad $b+1$ y aplicando Mecke a ambas, el lado izquierdo de (Niveles) queda acotado por
$$
 \mathrm e\, b(b+1)\,\mathbb E
 \sum_{\substack{(l,u)\in N\\u\in J}}B_b(u)
 \sum_{\substack{(l-1,s)\in N\\u-\varepsilon<s<u}}
 \mathbf1_{\{N_{l-1}((s,u))=0\}} .
$$
Hay que retener el indicador de última marca, que está garantizado por el hueco. Sin él habría multiplicidad arbitraria aun en una sola unidad. La suma interior es $\le1$ y la exterior cobra a lo sumo $2b+1$ niveles en total por monotonía y ausencia de marcas simultáneas. El argumento vale para $J$ finito y se extiende por monotonía. Cuando las dos observaciones de $Y$ son posteriores a la operación y $m_i\le b$, la contracción conserva esas alturas y las inserciones cambian el test lineal en módulo $\le2b$. Se conserva un único peso de llegada $(|Y|+4b)^{p-2}$ en la suma anterior, con ley ordinaria. Para $p=2$ el peso es constante aunque exista una tercera lectura anterior dentro de la unidad desplazada. Esta distinción es necesaria al pasar de 10 a 11.

## 4. Comparación temporal, varianza y olvido · 10, líneas 5–83

**La derivada correcta, líneas 5–20.** Con $M=\mathbb E f_0^2$ y $Y_t=J_0(t)-jt$, compensar da $V'(t)=2\mathbb E[(f_0(t)-j)Y_t]+M$. Diferencio $\mathbb E[Y_tY_s]$ en $s>t$ manteniendo $t$ fijo por incrementos estacionarios y compensación. Sólo después pongo $s=2t$. Resulta
$$
 2\mathbb E[(f_0(t)-f_0(2t))Y_t]=2V'(t)-V'(2t)-M .
$$
Las dominaciones en intervalos compactos de 09.48 dan continuidad en tiempos deterministas.

**Pasado y bordes, líneas 22–34.** Los potenciales que pagan $F=t$ y $R=2t$ tienen el mismo integrando en $-T$ para cada fila, con $T=(2+t)^{64}$. El sobrante sólo integra sobre $|A_i^F-A_i^R|$. Con $b=\lceil C_0\log T\rceil$, la salida de los conos de $[-4T,0]$, el exceso de $f_i$ en el corte, las amplitudes previas en las marcas reales de cero y el exceso del conteo por encima de $C(1+t)b$ cuestan juntos $O(T^{-20})$ por (Gradiente), Mecke y las colas de Poisson. En el éxito se paga $C(1+t)b^2t(1+T)^{-1/4}=O(1)$ por (Respuesta). En la excepción se conserva la masa efectiva $L_*$ de los tres destinos. La norma dos de $L_*(|Y_t|+2L_*)$ es $O(T^2)$ por (Cruda) y (Masa-cruda), de modo que basta Cauchy–Schwarz.

En la terminal de $F$ se cobra $f_0(t)Y_t+f_0(t)^2/2$ en media y en la de $R$ se cobra $f_0(2t)Y_t$. Al cruzar cero en ambos y $t$ en el de $R$ sólo la inserción en la fila cero puede suprimir una respuesta. Cada borde cuesta a lo sumo $M$. En $(0,t)$ el par que puede contribuir es $R,F$ en el potencial de $R$. En $(t,2t)$ queda sólo el pagador. El peso de área es uno, de modo que atravesar la lectura de cero al contraer es admisible. Los pares necesarios cuestan $O(b^3)$ por (Niveles). En el recinto, el resto cuesta $CT^2e^{-db}$ por $I_{ak}\le f_i^2$ y las colas de $K_i,f_i$. A la izquierda de $-4T$ se requiere acceso ordinario desde $i$ por $X_a>0$. Las raíces de las probabilidades de alcance en duración $\le T+2t$ suman $Ce^{-dT}$ allí. A la derecha de cero es imposible. Se obtiene (Doble-tiempo).

**Cierre, líneas 38–58.** Para cada precio $Y_s/s\to0$ en probabilidad y en segunda media por la cuarta norma cruda. Luego $V'(s)/s\to0$. La iteración hacia tiempos mayores deja el resto $2^{-k}V'(2^kt)$, nulo puntualmente. Los errores se suman con
$$
 C\sum_{k\ge0}2^{-k-1}(\log(2+t)+k)^3\le C'\log^3(2+t).
$$
La cota final es localmente uniforme. Integrar desde $V(0)=0$ da $V(t)\le Ct\log^3(2+t)$. Para $t=n/c$ la semilla con acceso da
$$
 S_n-rn\le h_0(0)-h_0(-t)-jt+tG(c)-H_{-t,0}(0,n).
$$
En el fallo se paga la suma espacial por Cauchy–Schwarz y la cola del cono. En el éxito vale $H=H^+$ y se aplica (Puntual). Como $\mathbb E(S_n-rn)=0$, el control de la parte positiva basta para (Primera-espacial).

**Dos copias, líneas 63–83.** Para entradas independientes y futuro común la ley conjunta es invariante en espacio. En una ventana de $m+1$ destinos, cada perfil proviene de un único origen mínimo salvo costo $C m(1+s)^{-1/3}$. En el éxito los orígenes de las dos copias pueden ser distintos. El cruce ordena la diferencia de los premios en el destino y la suma de módulos de las discrepancias se reduce a $|S_m^1-S_m^2|$. Divido por $m$, pago el fallo por la cuarta norma de un gradiente y tomo $m=\lceil s^{1/6}\rceil$. El resultado es $O(s^{-1/12}\log^{3/2}(2+s)+s^{-1/8})$, suficiente para $s^{-1/16}$. Para un acoplamiento inicial sin invariancia conjunta interpongo una tercera entrada independiente de las dos.

En (Lejana) la réplica usa entrada independiente en $-D/10$ y relojes compartidos sólo en filas positivas. El campo relativo original en filas no positivas usa la entrada original y los relojes no positivos. La independencia es exacta. Se compara mediante la réplica con todos los relojes comunes y se paga el cono desde $D,D-1$ durante a lo sumo $D/5$. Para $D<10$ basta la cota trivial ajustada. A tiempo cero se emplea una sola réplica para todo el bloque y la unión cuesta $C mD^{-1/16}$. Esto da variación total frente al semieje para un bloque finito.

## 5. Momentos uniformes en el orden · 11, líneas 3–106

**Por qué se paga la actividad en el pasado, líneas 16–48.** Fijo $p\ge2$ par, $x=2+t+p$, $D=\lceil x^{1000(p+1)}\rceil$, $T=D^{100}$ y $b=\lceil C_*p\log T\rceil\le C p^2\log x$. Para $-D\le z<0$ el tercer destino es ahora $R=z$ y el peso depende de $F=t,G=0$. En $-T$ se cancelan las partes comunes de los dos potenciales. Tras trasladar la referencia temporal a $z$, la suma de las longitudes sobrantes tiene media $\le C(t+D)(1+T-D)^{-1/4}$. Con el mismo tipo de truncamiento de 10, el costo en el éxito es
$$
 [C(1+t)b^2]^{p-1} C D(1+T-D)^{-1/4}
 \le C(Cx^7)^{p-1}x^{-24000(p+1)}.
$$
Es uniforme incluso con $p^2$ adicional porque $x\ge p+2$. En la excepción se paga probabilidad $CT^{-50p}$ al fijar $C_*$ grande. Las normas de orden $2p$ de las tres masas y del test lineal dan
$$
 \|L_*(|Y_t|+2L_*)^{p-1}\|_2\le(Cp^2T)^p .
$$
Multiplicar por $CT^{-25p}$ es suficiente. Estos cálculos cubren también $p\gg t$ y $z$ arbitrariamente próximo a cero.

En la terminal $z$ la inserción en la fila cero puede variar **ambas** coordenadas del peso. En $t$ sólo varía $F$. El potencial que paga $F$ al cruzar cero pierde la respuesta de $G$, y al cruzar $z$ no pierde ninguna del test. Cada borde cuesta a lo sumo $Cp\,\mathbb E[f^2(|Y_t|+2f)^{p-2}]$ con la actividad de ese borde. Las áreas del potencial de $F$ sólo aportan para $u<0$, las del de $R$ sólo para $u<z$. En ambos casos las lecturas del peso son posteriores a la operación. Por (Niveles-peso) con $m_i,K_i\le b$ se obtiene el costo
$$
 Cp b^3\,\mathbb E(|Y_t|+4b)^{p-2},
$$
incluidos los bordes truncados. Hay un número absoluto de pares. Para la parte descartada pongo $H_p=[Cp^2(1+t)]^p$. La norma dos de $m_i^2(|Y_t|+2m_i)^{p-2}$ es $\le H_p$ por Hölder y las normas de orden $2p$ de (Cruda) y (Gradiente). Lo mismo vale con $f$. En el recinto y bordes queda $CpT^2 H_p e^{-db}$ y en la cola espacial basta sustituir la última exponencial por $e^{-dT}$ por el acceso necesario. Como $H_p\le(Cx^3)^p$ y $T\ge x^{100000(p+1)}$, los errores admiten el factor adicional $p^2$. Esto demuestra (Pasado).

**Promedio y cierre de la inducción, líneas 52–69.** El promedio de $f-j$ en $[-D,0]$ es la diferencia entre la corriente centrada y la martingala compensada, dividida por $D$. Por (Var-tiempo) y la isometría su norma dos es $\le CD^{-1/2}\log^{3/2}(2+D)$. Su producto con $Y_t^{p-1}$ se paga por Cauchy–Schwarz con el factor $[Cp^2(1+t)]^{p-1}$, de costo uniforme por la elección de $D$. No se usó independencia temporal del promedio.

Al compensar $m_p(t)=\mathbb E Y_t^p$ el término adicional a $p\mathbb E[(f-j)Y_t^{p-1}]$ es
$$
 p(p-1)\mathbb E\!\left[f^2\int_0^1(1-v)(Y_t+vf)^{p-2}\,dv\right].
$$
El truncamiento de borde lo controla. Dividir en $|Y_t|\ge4pb$ y su complemento da
$$
 (|Y_t|+4b)^{p-2}\le \mathrm e |Y_t|^{p-2}+(8pb)^{p-2}.
$$
Extraer un factor $2^{p-2}$ de la suma de potencias habría hecho crecer la constante en cada paso de inducción. Queda en forma integrada
$$
 m'_p\le Cp^2 b^3\{m_{p-2}+(8pb)^{p-2}\}.
$$
Vale también para $p=2$ con $m_0=1$. Como $p^2 b^3\le Cp^8\log^3x$, basta $R=C_0p^4\log^{3/2}x$ con $R\ge8pb$ y $R^2\ge2Cp^2b^3$. Las mismas mayorantes sirven hasta $t$ en todos los órdenes pares menores. Integrando desde cero se obtiene $m_p(t)\le R^p(2+t)^{p/2}$. Redondear $q$ al siguiente par cuesta un factor absoluto.

**Dos signos y máximos, líneas 73–106.** Para $S_n-rn$ uso la comparación de 10 con la semilla, pagando aparte el fallo de acceso. Para $rn-S_n$ por (Origen) a $\delta$ fijo y $D_0(c-2\delta)>1$ el óptimo hacia $(n,0)$ inicia a la izquierda de cero en $-D_0n$ salvo probabilidad $Ce^{-dn^{1/4}}$. La norma $q$ del error espacial en las excepciones es
$$
 Cqn e^{-dn^{1/4}/q}\le C'q^3\sqrt n .
$$
En el éxito, para la transición de cero a uno en $-u$, el prefijo se acota por $h_0(-\lfloor u\rfloor)$. Desde el corte $-m=-\lfloor u\rfloor-1$ se puede esperar en cero y cobrar la marca de transición, lo que acota el resto por $W_m^{(n)}(r)-rn$. Los centrados dejan exactamente $j$ de recargo. Se ensayan todos los cortes enteros, incluso si el ganador selecciona uno de ellos.

La unión de máximos afines usa (Afín) con prefactor polinómico. Una cola $C(2+n)^A e^{-d\min(y^2/n,y)}$ da norma positiva $O_A(\sqrt{n(q+\log(2+n))}+q+\log(2+n))$ por comparación con una exponencial. La malla diádica para la corriente hacia atrás y después para las sumas espaciales tiene, a nivel $k$, el factor $2^{-k(1/2-1/q)}$ por los $2^k$ incrementos de longitud $O(n 2^{-k})$. Es sumable uniformemente para $q\ge4$ y en los órdenes menores basta $4$. No requiere independencia entre incrementos. Finalmente $q=\lceil(\log N)^{B+2}\rceil$ paga por Markov cualquier lista de tamaño y longitudes polinómicos. La lista es determinista o independiente del ambiente examinado. No se ha obtenido una cota condicional después de seleccionar una observación por el mismo campo.

## 6. Adelantamientos y secantes · 12, líneas 3–86

**Flujo exacto, líneas 3–30.** El orden en la terna da $0\le A_i\le a_i$, $0\le B_i\le b_i$ y $(b_i-B_i)A_i=0$. En la compensación estacionaria de $b_0a_k$ aparece $-B_0A_0$ para $k=1$ porque la salida de $b_0$ coincide con la entrada a $a_1$. Sumando en $k$ y trasladando se obtiene
$$
 0=\mathbb E[B_0(a_{N+1}-a_1)+b_0(A_0-A_N)-B_0A_0].
$$
Se cancela el término en $A_0$. A cada terna fija las proyecciones en bandas finitas de relojes convergen en segunda norma por (Gradiente) y la realización en el pasado. A distancia suficiente las proyecciones son independientes y los errores de producto se acotan uniformemente en la separación por Cauchy–Schwarz. Resulta
$$
 \mathbb E B_0a_1=\alpha\,\mathbb E B_0-\beta\,\mathbb E A_0
  =\alpha\beta(u_b-u_a).
$$
La identidad exacta permite variar luego las pendientes sin una tasa uniforme en el paso al infinito.

**Transporte, líneas 34–51.** Las etiquetas mayores de clase $a$ salen primero del intervalo $(K^a_{i-1},K^a_i]$ porque $K_i^a$ baja en $A_i$. Llegan detrás de las que ya estaban en su clase en $i+1$. Igual para $b$. Por densidad positiva en los dos cortes extremos y monotonía temporal, cada etiqueta se sigue en una banda finita a lo largo de la losa. Dentro de una fila las $b$ preceden a las $a$. Incluso en una salida simultánea, si pasa una $a$ pasan todas las $b$ de su fila. Una $a$ que alcanza a una $b$ queda detrás. Los únicos cambios de orden son por tanto las $B_i a_{i+1}$ parejas en una marca de $i$, con los dos factores previos.

Si $z$ es origen común bajo la pendiente intermedia, comparar esos mismos caminos en las otras entradas da $K_0^a(0)\ge K_z^a(-T)$ y $K_{2n}^b(0)\le K_z^b(-T)$. Por el extremo izquierdo abierto, las $a$ finales de $(0,n]$ proceden de filas $>z$ y las $b$ finales de $(n,2n]$ de filas $\le z$. Cada pareja cambió de orden. Se transportan **todos** los adelantamientos desde la fila del salto a la fila final de su $a$, antes de restringir al evento de origen común. La traslación sólo renumera etiquetas. Por Tonelli la intensidad recibida en cada fila es la enviada en cero, $T\mathbb E B_0a_1$ por compensación. Se compensa el conteo sin destinos prescritos, que usa variables previas al salto.

**Uniformidad cuando las dos separaciones son dispares, líneas 55–86.** Con la cuarta norma $\le C\sqrt m L(m)$ se usa Markov sobre el indicador o su complemento según el lado del centro $rm$. Así $\sum_l\sqrt{R_l(u)}\le C\sqrt m L(m)$. Para $t\ge m^2L(m)^2$ el radio $(mt/L(m)^2)^{1/3}\ge m$ admite redondeo y ambos términos de (Balance-umbral) dan $C(m^2 L(m)^2/t)^{1/3}$. Para los otros tiempos se usa la cota uno.

Con $h=\min(\alpha,\beta)\le1$ y $n=\lceil C_0 h^{-2}L(1/h)^2\rceil$, el fallo en cualquiera de los cuatro bloques cuesta en total
$$
 C\frac{L(n)^4}{h^4 n^2}\le C C_0^{-2}(1+\log C_0)^6.
$$
Fijo $C_0$ para pagar $\le1/4$ y luego $C_1$ para que a $T=C_1 n^2 L(n)^2$ el fallo del origen común del bloque de longitud **$2n$** cueste $\le1/4$. En la intersección el producto de masas es $\ge\alpha\beta n^2/4$. Así
$$
 \alpha\beta n^2/8\le nT\alpha\beta(u_b-u_a),\qquad
 u_b-u_a\ge d h^2 L(1/h)^{-4}.
$$
Con el punto medio y convexidad se deduce $v'(r+\Delta)-v'(r)\ge d\Delta^2/\log^6(2+1/\Delta)\ge d'\Delta^3$ para $0<\Delta\le1$. Se ha usado $L(m)=\log^{3/2}(2+m)$. La sustitución $L=1$ requiere el refuerzo en cuarta norma. La separación cúbica no da la comparación lineal de (CU).

## 7. Bandas independientes y piso de varianza · 13, líneas 3–75

**Qué se localiza, líneas 3–40.** Uso $L_s=e^{\kappa\sqrt{\log s}}$, $R_s=s/L_s^8$ y $a_s=\sqrt s/L_s^3$. Una excepción pequeña a escala $s$ admite el costo $C_B e^{-(\log s)^B}$ para cada $B$ fijo. Para pagar una unión de $e^{(\log s)^{B_0}}$ términos o una raíz fija de la probabilidad se aplica primero la cota con un exponente superior a $\max(B,B_0)$.

Para $u=s$ y los enteros de $[\sqrt s,s]$, los desplazamientos viables $l$ son $\le3u$ salvo costo exponencial en $u$. El candidato $\lfloor cu\rfloor$ tiene premio afín $\ge uj-2u^{2/3}$ por (Puntual) y la regularidad de primer orden de $G$. Por (Lista) aplicada a todas las filas de esos conos, con listas deterministas de tamaño $O(s^2)$, el error de la entrada relativo al candidato anterior es $\le u^{2/3}$. Todo sufijo óptimo de equilibrio tiene por tanto $H+rl\ge uj-3u^{2/3}$. Con $z=r\pm u^{-1/8}$ según el signo de $l-cu$, (Afín) y (Velocidad) dan
$$
 |l-cu|\le 4u^{19/24}+C u e^{-d\sqrt{\log s}} .
$$
Aquí $\log(2+u^{1/8})\ge(\log s)/16$. Con $8\kappa<d$ hay margen para interpolar por monotonía incluso en las antigüedades menores de $\sqrt s$. Se obtiene la banda para todo óptimo de equilibrio. Para un ganador libre de $W_y$ se usa la misma cuenta a $u=s$ sin la entrada. Sólo se requiere su origen en la banda inicial.

Los incrementos espaciales de referencia tienen longitud $\le10R_s$ en ambos cortes. El error de (Lista) es $o(a_s)$ para cada potencia logarítmica fija porque $\sqrt{R_s}=a_s/L_s$. Además (Lista) da $|X_y|\le s^{2/3}$ fuera de excepción pequeña. El óptimo de equilibrio contenido en la banda aporta al máximo restringido al menos $X_y+js-a_s>0$, y cualquier opción con origen en la banda aporta a lo sumo $X_y+js+a_s$. En particular
$$
 X_y+js-a_s\le V_y\le W_y\le X_y+js+a_s .
$$
El piso de $V_y$ ya no interviene. El mismo intervalo encierra el premio afín de cada óptimo de equilibrio.

**Independencia sin condicionar en un éxito, línea 42.** Tomo $y'=y+\lceil4R_s\rceil$ y el mismo equilibrio. A cada extremo temporal las dos filas de referencia distan $\le10R_s$. Sus medias espaciales se cancelan, lo que da $|X_y-X_{y'}|\le2a_s$ y por ello $|V_y-V_{y'}|\le4a_s$ con el mismo tipo de fallo. Sólo los máximos $V_y,V_{y'}$ se declaran independientes. Se miden en regiones deterministas disjuntas de espacio y tiempo, incluso si a distintas épocas tocan una misma fila. Se usa su ley incondicional. Para una mediana $d_s$,
$$
 \mathbb P(|V_y-d_s|>4a_s)\le 2\mathbb P(|V_y-V_{y'}|>4a_s)
$$
cruzando cada cola con el semieje opuesto de la copia independiente. Las segundas normas de $V_y,X_y$ son $O(s)$ por (Palabras), (Cruda) y (Gradiente), de donde también $|d_s|=O(s)$. Como $\mathbb E X_y=0$, Cauchy–Schwarz en los fallos da $|d_s-js|\le5a_s+o(1)$. Se sigue (Ahorro) con constantes fijas, y en particular su conclusión marginal para $W_y$ bajo los relojes de la losa.

**Región prescrita, líneas 47–53.** La región y la lista de destinos se fijan antes de leer los relojes. El camino de origen libre de duración $s$ se elige en el ambiente ordinario antes de añadir marcas. La exploración de los conos finitos y un orden determinista de candidatos dan una elección medible, ya que el tiempo de ocupación de una región medible se obtiene integrando sobre las permanencias. A intensidad extra $\lambda=1/(\sqrt s L_s)$ la cuenta de nuevas marcas en el camino elegido es condicionalmente Poisson de media al menos $\epsilon\sqrt s/L_s$ en el éxito. Todas pueden cobrarse permaneciendo en la fila. Con probabilidad al menos $1/2$ la ganancia supera $\epsilon\sqrt s/(2L_s)$, que cubre el déficit $\sqrt s/L_s^2$ y cualquier múltiplo fijo de $a_s$ a $s$ grande. Si $E$ es el ensayo de (Delgada) y $A$ la infracción de la cota de $W_y$ en algún destino, resulta
$$
 \tfrac12\mathbb P(E)\le\mathbb P_{\rm aumentada}(A)
 \le \exp(C_0/(2L_s))\mathbb P(A)^{1/2}
$$
por (Inserción) y volumen $\le C_0sL_s$. La unión sobre $C_0s^2$ destinos ordinarios y la raíz conservan el tipo de excepción. La región de cambio de intensidad no se seleccionó con el camino.

**Piso antes del límite, líneas 57–75.** A $t=n/c$ y $Q=h_{-n}(0)-h_0(0)-rn$ se cumple $Y_t-Q=h_0(t)-h_{-n}(0)+rn-jt$, exactamente $X_0$ tras traslación temporal. Las normas crudas de orden $2p$ son $O_p(n)$ y las excepciones son menores que cualquier potencia inversa. Por (Ahorro) el error en norma $p$ fija es $\le C_p\sqrt n\exp[-d\sqrt{\log(2+n)}]$. Por traslación espacial $Q$ tiene la ley de $S_n-rn$. Aplico (Poisson-cx) sólo a la corriente, con ambas lecturas en la misma fila. El cuadrado centrado prolongado por las tangentes en $\pm M$ de la variable centrada aumenta al cuadrado al crecer $M$. Por convergencia monótona $\|Y_t\|_2\ge\sqrt{jt}$. Para la primera norma, con $N$ Poisson de media $\lambda=jt$ se tiene $\mathbb E|N-\lambda|=2\lambda\mathbb P(N=\lfloor\lambda\rfloor)$ por desplazamiento de la suma de la parte positiva. Stirling a distancia acotada de la media da error relativo $O(1/\lambda)$, uniforme porque $\lambda\asymp n$. La triangular inversa da
$$
 \frac{\operatorname{Var}S_n}{n}\ge\frac jc-Ce^{-d\sqrt{\log(2+n)}},\qquad
 \frac{\mathbb E|S_n-rn|}{\sqrt n}\ge
 \sqrt{\frac{2j}{\pi c}}-Ce^{-d\sqrt{\log(2+n)}}.
$$
El piso es cuantitativo aun sin conocer la existencia del límite de la varianza normalizada.

## 8. Margen de la prueba de momentos · Variante candidata, pendiente de otra lectura

Al intentar hacer fallar 11 para $p\gg t$ encontré una forma de reducir de $q^4$ a $q^2$ el factor de orden en ambas líneas de (Orden), dejando iguales los factores logarítmicos. Esta variante queda separada del dictamen. Ninguna conclusión anterior la usa.

**Reducir el corte.** Mantengo $x,D,T$ de 11.16–19 y pongo $b=\lceil C_*\log T\rceil\le Cp\log x$. La estimación con $L_*^{p}$ en 11.33 pierde demasiadas potencias de $T$ para este nuevo corte. En el inicio de los potenciales uso que, a cada fila $i$, ambas respuestas están en $[0,f_i(-T)]$. El sobrante de las dos integrales se domina por
$$
 |A_i^F-A_i^R|\,(|Y_t|+2f_i(-T))^{p-1},
 \qquad |A_i^F-A_i^R|\le f_i(-T).
$$
Su norma dos es $\le H_p=[Cp^2(1+t)]^p$ por (Cruda) y (Gradiente), **sin potencia de $T$ dentro de $H_p$**. En $[-4T,0]$ uso para cada sumando la excepción $f_i(-T)>b$ o $|Y_t|>C(1+t)b^2$. Su probabilidad es $\le C(1+t)e^{-db}$ por el conteo y Mecke en las marcas de cero. Por Cauchy–Schwarz y suma, el costo es $\le C(1+T) H_p(1+t)^{1/2}e^{-d'b}$. Para $i<-4T$, si hay sobrante hay acceso a $F$ o a $R$ y las raíces de las probabilidades suman $Ce^{-dT}$. A la derecha de cero no hay acceso. Las partes buenas se suman por (Respuesta) exactamente como en 11.29–32, ahora con $b$ menor.

Las otras excepciones de 11.44–48 y de Taylor conservan el costo $CpT^2 H_p(e^{-db}+e^{-dT})$ tras ajustar constantes. Se tiene $p^3(1+t)^{1/2}H_p\le C_K T$ porque $H_p\le(C_K x^3)^p$, $p\le x$ y $T\ge x^{100000(p+1)}$. Por tanto fijar $C_*$ grande en función del compacto basta para mantener los errores acotados, incluidos los factores de la derivada. El promedio en $[-D,0]$ es el mismo. Queda la desigualdad de 11.67 con este nuevo $b$.

**Integrar conservando el exponente temporal.** Para $s\le t$ y todos los órdenes pares hasta $p$, elijo $R=C_0 p^2\log^{3/2} x$. Vale $R\ge8pb$ y $R^2\ge4Cp b^3$ puesto que $b\le Cp\log x$. En la inducción conservo $(2+s)^{(p-2)/2}$ dentro de la integral. Desde $m_0=1$,
$$
 m_p(t)\le 2Cp^2 b^3 R^{p-2}\int_0^t(2+s)^{(p-2)/2}\,ds
 \le 4Cp b^3R^{p-2}(2+t)^{p/2}
 \le R^p(2+t)^{p/2}.
$$
Se usa la mayorante común $b=b(p,t)$ después de establecer la desigualdad puntual de derivada. Para $q$ real se redondea como antes.

**Conservar el mismo orden en espacio.** En las excepciones de 11.85–89 uso (Laterales) con $\delta$ fijo y la integración de colas de 11.73–79. Los centros laterales se separan del centro verdadero en $O(n)$, de donde
$$
 \|S_n-rn\|_{2q}\le C\big(n+\sqrt{n(q+\log(2+n))}+q+\log(2+n)\big)
 \le C'(n+q).
$$
Así cada fallo cuesta $C(n+q)e^{-dn^{1/4}/q}\le C' q^2\sqrt n$ por la acotación de $z^2 e^{-dz}$. En el éxito, los máximos afines y el error de semilla ya caben en ese orden, y los dos encadenamientos de 11 preservan el factor $q^2$ por la misma serie geométrica. La variante no elimina la pérdida logarítmica a $q=4$ ni activa por sí misma $L=1$ en 12.

## Contraste posterior e inventario

Tras la reconstrucción cotejé las objeciones O28–O33 y las lecturas N038, N041, N044, además de los pasajes sobre bandas y piso de N028 y N045. Coinciden las precauciones sobre la velocidad del competidor, la elección del umbral, la última marca de la pareja, el cruce de épocas del peso, la dependencia en $p$ y el producto simultáneo de transferencias. La variante de §8 queda pendiente de revisión independiente. Este informe no dictamina sobre la transición posterior a momentos espaciales sin logaritmos, la curvatura de segundo orden ni el paisaje.

Las versiones son del 14 de diciembre de 2026, hora de Santiago. Los códigos remiten a [VERSIONES.tsv](../VERSIONES.tsv). N030 se conserva en [la copia anterior de 06](../revisadas/06_velocidad_v1.md). Las demás fuentes de la primera tabla están en [prueba](../prueba/).

| Versión | Archivo | Hora local | SHA-256 |
|---|---|---|---|
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N018 | [02_apoyo.md](../prueba/02_apoyo.md) | 18:35:39 | `17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914` |
| N019 | [03_equilibrio.md](../prueba/03_equilibrio.md) | 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N020 | [04_caras.md](../prueba/04_caras.md) | 18:43:54 | `7416358187f62448f4a8082bf45cd72c5e6349969970d68748cfa85c671bebeb` |
| N029 | [04_listas.md](../prueba/04_listas.md) | 18:50:29 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| N025 | [05_semilla.md](../prueba/05_semilla.md) | 18:47:41 | `97d1f8a88caf421aafc15850ac41c9ca46c32a2cab6ce8fa75eec44d342df11c` |
| N030 | [06_velocidad_v1.md](../revisadas/06_velocidad_v1.md) | 18:54:04 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| N173 | [06_velocidad.md](../prueba/06_velocidad.md) | 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N031 | [07_encaje.md](../prueba/07_encaje.md) | 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N033 | [08_umbral.md](../prueba/08_umbral.md) | 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N036 | [09_intercambio.md](../prueba/09_intercambio.md) | 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N037 | [10_ruido.md](../prueba/10_ruido.md) | 19:05:08 | `b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba` |
| N039 | [11_momentos.md](../prueba/11_momentos.md) | 19:09:52 | `0f729054bc455110c8613ef7893c4c0394b6c72ec5e51ad4f34eb17ac961e081` |
| N042 | [12_secantes.md](../prueba/12_secantes.md) | 19:12:29 | `e412e98c7777514d430e1542f05a4691df061e0d2649c51cc628879414a65566` |
| N048 | [13_bandas.md](../prueba/13_bandas.md) | 19:23:27 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |

Lecturas previas consultadas para el contraste.

| Versión | Archivo | Hora local | SHA-256 |
|---|---|---|---|
| N038 | [encaje.md](../lecturas/encaje.md) | 19:01:58 | `c8c9a1f144bbe9ea71c515c3a881892ae06cb427aa0e8f58b3d745537497ca40` |
| N041 | [diadica.md](../lecturas/diadica.md) | 19:09:19 | `7e6344a04a5c7e4ee015267a3837843c9e07627844d419ecaf99f83afa1a3a6a` |
| N044 | [secantes.md](../lecturas/secantes.md) | 19:16:57 | `c8ccf52a4b2cf049894383366e2837f9001a2a2d5e74ffe45748edd79d54de6b` |
| N028 | [aristas.md](../lecturas/aristas.md) | 18:48:03 | `30d3204cad4aee73d1f4096bbfd78f264ef1da82c0cb8737c219abfadd338efb` |
| N045 | [varianza.md](../lecturas/varianza.md) | 19:16:51 | `9ca12e0d3cc0bb83cbdbb5df990ea17274a2bca9afa70b8afd560b7a15662b7f` |
