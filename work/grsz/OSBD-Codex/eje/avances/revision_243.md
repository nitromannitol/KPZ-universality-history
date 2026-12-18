# Revisión adversarial de [243] · Dos perfiles geométricos en el libre

**14 de diciembre de 2026. Dictamen favorable a (1)–(5), a la invariancia conjunta y a la renovación marcada bilateral.** Revisé [243](243_dos_perfiles_geometricos_en_el_libre.md), prefijo SHA-256 e6903a705e51ee3d. No encontré una implicación inválida. En §§2 y 4 de este dictamen preciso la independencia requerida y la ley condicional del marcado. El resultado es exacto para $0<a<b<\infty$ y cada duración determinista finita en el modelo libre.

## 1. El mapa local, la ley estacionaria y las filas completas

Con $F=T_C\bar A$ se tiene $F_i=C_i+\max(\bar A_i,F_{i-1})$. La columna inicial está incluida. Restando $F_{i-1}$ y $\bar A_i$ se obtienen ambas identidades (4). Para $(x,y,u)=(A_i,C_i,I_{i-1})$ la salida $(d,r,v)$ satisface
$$
 d-v=x-u,\quad r+v=y+u,\quad \min(d,v)=y,\quad r=\min(x,u).
$$
Así $x=r+(d-v)^+$, $u=r+(v-d)^+$ y el mapa se invierte aplicando la misma regla. La probabilidad de la terna de entrada es proporcional a $z_a^{x-u}z_c^{y+u}$, con la misma constante que para la salida. Esto prueba la invariancia del producto, incluyendo ceros y empates. La razón de la tercera geométrica es estrictamente menor que uno por $c<a$.

Para el arranque independiente $U_L$ en $-L-1$ la solución es el máximo de
$$
 U_L+\sum_{h=-L}^i(C_h-A_h),\qquad
 \max_{-L\le k\le i}\{C[k,i]-A[k+1,i]\}.
$$
La primera expresión tiende a $-\infty$ en probabilidad por la ley fuerte y el ajuste de $U_L$. La segunda crece hacia $I_i$, finito por la misma diferencia de medias. Queda identificada su ley. La representación elimina toda posible dependencia del ancla de la primitiva respecto de sitios futuros, incluso a la izquierda de cero. En un segmento se comienza con ese estado, independiente de las parejas de entrada del segmento. Tras cada paso, las salidas acumuladas, el nuevo estado y las entradas todavía no usadas son independientes. Por inducción y por cilindros las **dos listas completas** $D,R$ son independientes y cada una es producto con la razón respectiva $z_a,z_c$.

## 2. Orden de las filas y conservación de la pareja

Fijados $i\le j$, el máximo al aplicar primero $A$ y después $C$ es
$$
 K_{A,C}(i,j)=\max_{i\le k\le j}\{A[i,k]+C[k,j]\}.
$$
La columna del cambio contribuye en ambas filas. Por (4), $D_h+R_h=A_h+C_h$. Para conservar el máximo basta entonces conservar el mínimo de los términos omitidos. Con el $m_j$ de [243, §2] se tiene
$$
 L_j=C[i,j]-m_j=\max_{i\le k\le j}\{C[k,j]-A[k+1,j]\}\le I_j .
$$
El $L_j$ truncado satisface desde $L_i=C_i$ la misma recurrencia que $I_j$. Si $D_h>C_h$ para algún $h\in[i,j]$, entonces $A_h>I_{h-1}$ y $C_h\le L_h\le I_h=C_h$. Los estados coinciden desde allí. En ausencia de tal índice $D[i,j]=C[i,j]$. En los dos casos $\min(m_j+I_j,D[i,j])=C[i,j]$. Por tanto el paso del mínimo del par $R,D$ es
$$
 \min(m_j+A_{j+1},m_j+I_j,D[i,j])=\min(m_j+A_{j+1},C[i,j]).
$$
La base $m_i=0$ es común. Queda $K_{A,C}=K_{R,D}$ simultáneamente en todos los intervalos, luego (5) por supremo en el origen. El cálculo funciona incluso con estado inicial arbitrario no negativo antes del intervalo. Como control del orden, en dos columnas $A=(0,1)$, $C=(1,0)$, $I_0=0$ se obtiene $D=(1,0)$, $R=(0,1)$. Usar $D$ primero y $R$ después daría dos cobros donde el máximo correcto es uno.

Para comprobar el paso de ley se puede realizar $C$ independiente de **la pareja completa** $(A,B)$, pues el dato de interés es la ley de los gradientes de (1) y de una fila fresca independiente. Así $B$ es independiente de $(D,R)$ y $D$ es independiente de $(R,B)$. El cálculo de una fila aplicado a $(B,A)$ y a $(B,R)$ da las dos leyes producto de media $b$ correspondientes. Con $B'=\nabla T_R\bar B$, las salidas son, salvo constantes aditivas por perfil, $\bar D,T_D\overline{B'}$. Esto usa que $T_D$ conmuta con sumar una constante. Se ha recuperado el par de entradas independientes $D,B'$ de medias $a,b$. La invariancia se itera porque la siguiente fila es independiente de toda la historia. La independencia por separado de una fila con cada entrada sería insuficiente. La construcción del §3 permite la independencia conjunta.

Cotejé la referencia a [Fan y Seppäläinen, §5.4, ecuación (5.8), p. 23](https://arxiv.org/pdf/1808.09069#page=23). Es el antecedente de entrelazamiento indicado. La ley geométrica y la orientación de (5) quedan probadas directamente.

## 3. Paso a los Poisson en toda la recta

Para $p=t/m<z_a$ la media geométrica es $p/(1-p)<a$. El paso discreto usa $m$ filas **comunes** a los dos perfiles. En un rectángulo con $w$ columnas fijas, la suma de las probabilidades de desacuerdo por celda es $O(wmp^2)$. La probabilidad de algún intervalo con al menos dos marcas entre esas columnas es $\le m(wp)^2/2$. Ambas tienden a cero. El acoplamiento puede hacerse independientemente de las entradas, colocando los tiempos uniformes condicionales en cada celda de Poisson. Con un máximo de una marca por intervalo, toda lista creciente admisible se proyecta a las filas y toda lista de cobros en las filas se realiza en tiempo continuo. Los desplazamientos de columna gratuitos permiten completar los extremos. Se obtiene igualdad de todos los premios del rectángulo en el acierto.

Para un destino $j$ y $d\ge1$ las dos cotas de deriva del §3 se deducen de las leyes producto marginales. Si valen, un origen en $j-d$ que empate o mejore la opción de quedarse en $j$ exige al menos $k=\lceil ad/2\rceil$ marcas. Para listas fijas de columnas y filas no decrecientes, con multiplicidad $q$ en una celda, se exige que su peso sea al menos $q$. El producto de las colas es $p^k$, también cuando hay repeticiones. Las dos listas se cuentan por combinaciones con repetición en $d+1$ y $m$ posiciones, respectivamente. La cota escrita es correcta. En efecto, con $C_a=e^2(1+2/a)$ se puede exigir $C_a t/m\le1/4$ y, para todo $d$ suficientemente grande, $C_a t/k\le1/4$. Queda $2^{-k}$, sumable en $d$ uniformemente para esos $m$. El paso al límite a $d$ fijo da la misma cota de cola para la probabilidad de cobrar $k$ marcas en el rectángulo de Poisson.

Así se excluyen, incluso para empates, todos los orígenes suficientemente lejanos con probabilidad que tiende a uno al aumentar el recorte. Para una lista finita de gradientes se incluyen ambos destinos $j-1,j$ de cada lectura y los dos perfiles. Primero se fija el recorte con costo arbitrariamente pequeño, después se envía $m$ a infinito en ese rectángulo. La igualdad límite de leyes en cilindros prueba la afirmación sobre $\mathbb Z$. No se necesita un acoplamiento exitoso de todas las columnas a la vez. Los máximos son finitos y alcanzados casi seguramente. Los gradientes a tiempo determinista dependen sólo de los datos iniciales y de los relojes hasta ese instante. La pareja es por tanto independiente de los relojes futuros, y la concatenación por un corte determinista conserva los premios, pues casi seguramente no hay marca allí en ninguna columna. No se afirma independencia entre cortes. El argumento de recorte toma $a,t$ fijos en el límite auxiliar, lo que basta para la identidad exacta.

## 4. Éxitos, masas y muestreo

Para $Q_i=T_A\bar B(i)-\bar B(i)$ la fórmula de una fila da
$$
 \nabla f_i^-=A_i+(B_i-Q_{i-1})^+,\qquad
 Q_i=A_i+(Q_{i-1}-B_i)^+.
$$
El signo de la diferencia es correcto y el perfil de menor aumento tiene mayor pendiente con la convención de OSBD. Dada la historia de las filas hasta $i-1$ con $Q_{i-1}=q$, el éxito exige $B_i>q$ y
$$
 \Pr(B_i-q=k\mid B_i>q,\text{historia})=(1-z_b)z_b^{k-1},\qquad k\ge1 .
$$
Luego $\mathbb E \xi_i=p_*(1+b)=b-a$. Como segunda comprobación, $Q_{i-1}$ tiene razón $z_a/z_b$, independiente de $B_i$, y $\mathbb E z_b^{Q_{i-1}+1}=(z_b-z_a)/(1-z_a)=(b-a)/(1+b)$.

El éxito usa el pasado y $B_i$, dejando $A_i$ y las parejas estrictamente posteriores independientes y con sus leyes originales. El estado se reinicia en $A_i$. Si el éxito fue en cero y no hubo otro hasta $j-1$, entonces $Q_{j-1}=\sum_{h=0}^{j-1}A_h-\sum_{h=1}^{j-1}B_h$. La desigualdad **estricta** $B_j>Q_{j-1}$ da (3), con el desplazamiento $A_{h-1}$ correcto. La deriva $b-a>0$ asegura finitud. Al fijar el índice del siguiente éxito, las restricciones previas sólo involucran el pasado y la última exige superar un umbral de ese pasado. La fórmula condicional da la misma ley de exceso para cualquier índice y cualquier umbral. Al reiniciar se conserva la independencia de la fila $A$ en el índice del éxito y de las entradas posteriores. Esto factoriza por inducción las distancias y las masas hacia delante, incluida la masa inicial bajo el condicionamiento.

La sucesión marcada es un factor equivariante de las dos filas independientes, de modo que hay infinitos éxitos a ambos lados casi seguramente. La identidad de traslado de [243, §4] se verifica para cada $k$ cambiando el origen del primer éxito al segundo y conservando la ausencia de éxitos intermedios. Las sumas son absolutamente integrables para pruebas acotadas, pues sólo hay un vecino en cada lado. Tras dividir por $p_*$ la ley de Palm por **sitio ocupado** es invariante al paso al siguiente sitio. Cualquier bloque finito de índices, incluidas sus masas y brechas, se puede trasladar a índices no negativos. Esto da la independencia bilateral.

Finalmente, con $G_0$ la siguiente distancia bajo esa ley y $\theta_j$ la traslación del origen a $j$, para una prueba acotada del proceso marcado se obtiene
$$
 \mathbb E\varphi(\xi)=p_* \sum_{j\ge0}
       \mathbb E^\circ[\mathbf1_{\{G_0>j\}}\varphi(\theta_j\xi)] .
$$
La partición corresponde al último sitio ocupado en $-j$. Para $\varphi=1$ verifica $p_*\mathbb E^\circ G_0=1$. La restricción y la traslación sólo seleccionan posiciones a partir del soporte. Por eso, en ley ordinaria, dado todo el soporte, las masas sobre él tienen **ley producto con marginal $1+\mathcal G(b)$**. Esta es la lectura precisa de la última frase de [243, §1]. No hay una afirmación análoga de independencia de los huecos vistos desde el origen ordinario, ni una transferencia a las discrepancias de OSBD.

## 5. Controles finitos

Como búsqueda adicional de contraejemplos verifiqué en memoria la involución y las dos conservaciones para las 1331 ternas de enteros de 0 a 10. Calculé los dos núcleos por maximización directa en todos los subintervalos de dos filas de longitud cuatro con pesos en $\{0,1,2\}$ y estado inicial de 0 a 5. En cada caso reconstruí $D,R$ por la recursión de las alturas. Los 393660 cotejos de intervalos coincidieron. Las variantes que invierten las dos filas de salida o usan $I_i$ en lugar de $I_{i-1}$ para $R_i$ fallan ya en esos tamaños. La justificación de las identidades para cualquier longitud está en §§1–2.
