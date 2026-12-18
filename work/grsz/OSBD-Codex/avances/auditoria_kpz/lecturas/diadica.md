# Segunda lectura independiente de la comparación en dos épocas

14 de diciembre de 2026, America/Santiago. Revisión matemática interna por el agente de segunda lectura diádica. Reconstrucción directa sin consultar otros dictámenes.

**Dictamen favorable en las versiones indicadas.** Concedidos 01–07 por la vía de 04_listas y 06_velocidad, verifico 08–10 hasta (Lejana), incluida la comparación con la actividad en $2t$. No encuentro una implicación rota. Añado abajo las cuentas que más conviene explicitar al editar, en especial la desigualdad después de la segunda inserción. Esta lectura no avala por separado los capítulos concedidos ni requiere la cita histórica de 09.3.

Se usa la ley ordinaria estacionaria $\mu_r$ de gradientes enteros, con entrada independiente de los relojes posteriores a cada corte determinista. Las constantes pueden elegirse uniformemente en compactos de $r\in I$, equivalentes a compactos interiores de $c=v'(r)$ por 06.198–204. Los límites para anular el resto diádico sólo son puntuales. No se usa (CU), una equivalencia browniana, ni información sobre los segundos momentos espaciales de bloques más allá de las cotas crudas por suma de normas.

## Versiones

Fuentes en `avances/auditoria_kpz/prueba/`. Horas locales de modificación del 14 de diciembre de 2026. Las líneas se cuentan desde uno, incluidos blancos.

| Archivo | Hora | SHA-256 |
|---|---|---|
| 01_modelo.md | 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| 02_apoyo.md | 18:35:39 | `17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914` |
| 03_equilibrio.md | 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| 04_listas.md | 18:50:29 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| 05_semilla.md | 18:47:41 | `97d1f8a88caf421aafc15850ac41c9ca46c32a2cab6ce8fa75eec44d342df11c` |
| 06_velocidad.md | 18:54:04 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| 07_encaje.md | 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| 08_umbral.md | 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| 09_intercambio.md | 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| 10_ruido.md | 19:05:08 | `b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba` |

## 08. Umbral, extinción y tiempos distintos

**08.5–44.** El desempate local da la etiqueta extrema para cualquier corte anterior porque las etiquetas se mantienen ordenadas. Si se encuentran los dos recorridos, el pasado elegido coincide en adelante en la exploración inversa. Así $\lambda_m$ decrece. La suma por traslación de los indicadores de que $x$ es el antepasado de $y$ y dejó de serlo en $y+1$ da exactamente la identidad de supervivencia de 08.9. Cada origen tiene alcance finito por 01.9 y la diferencia media de etiquetas vale $m$ por integrabilidad del alcance inverso.

La proyección de 08.20 es una martingala para los relojes posteriores al corte, revelados hacia atrás. A tiempo fijo se obtiene promediando sólo la entrada. El ancla se cancela en la diferencia de alturas. En una ventana finita la tasa integrada esperada de marcas relevantes es finita por los dos alcances, y los saltos son acotados. Descontar la integral de los saltos contra los relojes compensados deja una martingala continua de variación finita. Esto verifica la isometría de 08.22–26 incluso sin identificar el límite de la proyección.

A lista fija, si $d_i>l$, una opción nueva que gane en el segundo destino da diferencia estrictamente mayor que $l$. Para $d_i\le l$ se invierte el argumento. La fila que enciende o apaga el indicador en 08.31–32 pertenece a los $R$ sitios indicados por la separación de etiquetas, aun si hay filas inviables entre ambos lados de la lista. La probabilidad condicional del cambio en cada sitio es $|g_{il}|$ por el signo fijo. Aplicar Cauchy–Schwarz primero en esa lista y después en ambiente y edad da el factor $\sqrt{2R/t}$. En $m=1$ la suma sobre $l$ converge uniformemente por 07.88–92. Con $R=\lceil t^{1/3}\rceil$ sale (Vecinos) para ambas reglas.

**08.49–61.** Cada supernivel positivo sólo puede perder su extremo izquierdo o ganar el sitio siguiente a su extremo derecho. La suma de variaciones de los indicadores vale $2M$, por descomposición entera del módulo. Para la norma de la suma de amplitudes en una unidad, Cauchy–Schwarz en 08.51 deja los factores $(\mathbb E N^{2q-1})^{1/(2q)}$ y $(\mathbb E\sum f^{2q})^{1/(2q)}$, ambos $O(q)$ por Poisson y 01.113–119 con el estado previo. No se condiciona la ley de los saltos al conteo.

Una inserción en $[-1,0]$ leída en $t-1$ tiene edad entre $t-1$ y $t$. La monotonía de $M$ da una cota superior de $\mathbb E M(t)$ por la integral de esas medias. Mecke convierte ésta en la esperanza ordinaria de la suma de pérdidas por retirada. Una pérdida positiva obliga al camino óptimo elegido desde el destino hasta $-1$ a cobrar esa marca. Su fila a tiempo cero pertenece al cono desde $(0,-1)$ y es también la etiqueta elegida a tiempo cero. El alcance de una unidad por encima de $\lceil\log t\rceil$ tiene cola menor que toda potencia inversa. La unión sobre las filas restantes cuesta $C(1+\log t)t^{-1/3}$ por 08.9. Multiplicar por la suma de amplitudes usando la norma décima da $O((1+\log t)^{9/10}t^{-3/10})$, suficiente para (Extinción). La unión se evalúa en el ambiente ordinario con todas sus marcas, antes de efectuar cualquiera de las retiradas.

**08.64–77.** Para la misma época $v$, sumar en $i$ las diferencias de respuestas a destinos vecinos equivale en media a sumar en el destino la variación de una sola inserción de edad $T+v$. Para una fila fija, cada salto cambia su respuesta en módulo a lo sumo en la discrepancia previa con su vecino izquierdo. Son respuestas virtuales adaptadas al futuro del corte. Por compensación y Tonelli se paga a lo sumo $\int_{u\wedge v}^{u\vee v}2\mathbb E M(T+w)\,dw$. Así se obtiene (Respuesta) también para épocas distintas. La media condicional de $L_a$ es (Masa) de 04_listas.13–18. Para la cota cruda basta sumar las normas de $f_i$ dada la lista futura y tomar después la norma del alcance más uno.

## 09. Los dos órdenes y el conteo de niveles

**09.7–48.** Para el cruce de una marca real de $i$ por la virtual de $l=i+1$, al borrar la real por Mecke el fondo efectivo del potencial era $h^i$ y la respuesta pasa de $U$ a $U+d$. Para una real de $l$ el fondo era $h^l$ y la respuesta pasa de $X+d$ a $X$. Esto da exactamente los cuatro signos de 09.43–44. El orden $li$ impide cobrar ambas marcas. El orden $il$ agrega la opción $1+b_i'+P_l^a$. De ahí $U_a>0\Rightarrow d_a=D$ y $d_a\le D\le f_i$. Al separar el recorrido de $U+d$ en $w>D$ y $w<D$ quedan respectivamente $U$ y $d$, también con el indicador de 09.12. Las coordenadas ya leídas tienen respuesta cero en ambos órdenes.

En una fila fija hay sólo finitos cruces en una ventana acotada. El supremo de las amplitudes en cada unidad queda acotado por uno más el módulo del gradiente inicial más la corriente de la fila anterior durante esa unidad. Las alturas relativas y los incrementos simples o dobles tienen todos los momentos necesarios, uniformes en la fila de prueba a horizonte fijo. Para afectar un destino a distancia $n\ge2$ se necesitan al menos $n-2$ avances ordinarios ordenados, con a lo sumo $C(1+n)^2$ elecciones de los omitidos. La serie de las raíces de las cotas factoriales de 09.48 converge. Aplicando Cauchy–Schwarz después de Mecke se justifica sumar saltos y tomar los límites laterales. No se extrapola esta dominación en el horizonte.

**09.53–72.** Para $\delta=d_k-d_a\ge0$ las recorridas sólo difieren en $z<0$ y la integral de $A_k-C_k$ vale $\int_0^\delta\min(X_a,X_k+s)\,ds$. Si $\theta=d_a-d_k>0$, las partes en $z<0$ y $z>0$ de la integral de $C_k-A_k$ dan juntas
$$
 \int_0^\theta\!\big[\min(X_a,(X_k-s)^+)+\min(X_k,s)\big]\,ds
 =\int_0^\theta\!\min(X_k,X_a+s)\,ds .
$$
Se usó $\theta\le d_a$. Al controlar el peso por la derivada de la potencia se obtiene (Peso-áreas). La estimación con ambos órdenes es válida sin orientar espacialmente los destinos ni hacer coincidir sus épocas.

**09.77–93.** El máximo estricto es monótono hasta la primera lectura. Si un origen califica, se sigue una continuación óptima a $a$ hasta un segundo corte. Perder allí la desigualdad estricta permitiría prolongar el mismo prefijo hacia $k$ y violarla en el primer corte. El puntaje no baja porque la altura del segundo corte domina el valor transmitido por el prefijo.

En el ambiente de las dos inserciones ordenadas $il$, cuando $I_{ak}>0$ se tiene $X_a>0$ y $d_k>d_a$. Antes de la marca de $l$, desde $i$ se realizan ambos valores terminales nuevos, por lo que $i$ queda excluida. Desde $l$ la comparación tampoco es estricta, incluso si falta acceso a $a$. Las demás filas tienen sus puntajes originales y el máximo previo es $\le h_a$. Después de la marca, desde $i$ el puntaje hacia $k$ es $\le h'_k-d_k$ mientras el de $a$ vale $h'_a-d_a$. La fila califica y el máximo atravesó los enteros desde $h'_a-d_a-X_a+1$ hasta $h'_a-d_a$, pues $h'_a-d_a-X_a=h_a^l\ge h_a$. Esto cubre también un máximo previo vacío.

**09.98–122.** La cola para $K_i$ sale contando palabras de $m=\lfloor b/10\rfloor$ anillos por Mecke factorial, también si se repiten filas. Sin una cadena tan larga basta el conteo de $2m+1$ filas. Para $b\ge1$ entera la exploración de los primeros $b+1$ antecesores decide el corte dentro de las $2b+3$ filas. La contracción respeta los órdenes de filas iguales y vecinas porque toda marca anterior vecina de una desplazada dentro de la unidad también se desplaza. Ese orden determina la misma lista de antecesoras después de contraer. La inversa reconstruye sus tiempos, y la cota de densidad por $(1+1/b)^b\le e$ se aplica una sola vez, sin multiplicar por el número de órdenes. En el hueco de las tres filas la nueva marca de $i$ conmuta con todas las intermedias. Esto preserva el estado justo antes de la segunda.

Para dejar explícita la multiplicidad, fijar un ancla común anterior a $\inf J-1$. En la realización de llegada sea $B_b(u)$ el número de enteros de $[h_a-2b,h_a]$ en $(\mathcal M(u-),\mathcal M(u)]$, con las alturas de esa realización. Después de mayorar $I_{ak}\le b X_a$, contraer e integrar la primera marca a densidad $b+1$, Mecke doble acota el lado izquierdo de (Niveles) por
$$
 e b(b+1)\,\mathbb E
 \sum_{\substack{(l,u)\in N\\u\in J}}
 B_b(u)
 \sum_{\substack{(l-1,s)\in N\\u-\varepsilon<s<u}}
 \mathbf1_{\{N_{l-1}((s,u))=0\}} .
$$
El indicador puede conservarse porque el hueco estaba vacío antes de insertar. La suma interior vale a lo sumo uno. La exterior cobra como máximo $2b+1$ niveles en total por monotonía y ausencia de simultaneidades entre filas. Elegir un ancla común hace visible que se usa la misma ventana de niveles para todos los pares. El argumento ponderado conserva un único peso de llegada $(|Y|+4b)^{p-2}$ cuando ambas lecturas del peso son posteriores y $m_i\le b$. En $p=2$ la contracción puede atravesar una tercera lectura anterior sin costo. Los dos destinos del área sí deben ser posteriores.

## 10. Actividad, varianza y olvido

**10.5–22.** La compensación y la polarización de incrementos estacionarios dan, diferenciando en $s>t$ antes de poner $s=2t$,
$$
 2\mathbb E[(f_0(t)-f_0(2t))Y_t]
   =2V'(t)-V'(2t)-M .
$$
El factor de la derivada en $2t$ es uno. Los supremos de las amplitudes y las corrientes en compactos temporales tienen segundos momentos por la dominación usada en 09.48. De ahí continuidad en los tiempos deterministas, incluida $V(0)=0$.

**10.24–34.** Los dos potenciales en $-T$ tienen el mismo integrando para cada marca virtual. En el evento truncado se paga $C(1+t)b^2t(1+T)^{-1/4}$ usando la media ordinaria de la diferencia de respuestas. El costo de la excepción sale de la unión sobre $O(T)$ sitios del corte, las colas de los alcances, Chernoff para el conteo y Mecke sobre las amplitudes previas de las marcas reales en $[0,t]$. Con $T=(2+t)^{64}$ y $b=\lceil C_0\log T\rceil$ se logra probabilidad $O(T^{-20})$. Fuera del truncamiento conviene conservar las respuestas efectivas. El mayorante $L_*(|Y_t|+2L_*)$ tiene norma dos $O(T^2)$ por las normas cuartas, así que el costo excepcional es $O(T^{-8})$. No hace falta independizar el peso del pasado.

En $t-$ pagar $F$ da $f_0(t)Y_t+f_0(t)^2/2$. En $2t-$ pagar $R$ da $f_0(2t)Y_t$. Al suprimir la respuesta en $G$ el cambio es positivo y al suprimir la de $F$ en el potencial de $R$ es negativo. Sus módulos son a lo sumo $\int_0^{f_0}(f_0-w)\,dw$. En $(0,t)$ sólo puede quedar el par $F,R$ en el potencial de $R$, y en $(t,2t)$ no queda ningún par. Antes de cero se incluyen ambos órdenes de cada par necesario. El peso constante permite todo uso de (Niveles), incluso en $0<u<1$. El recorte fallido en $[-4T,0]$ cuesta $O(T^2e^{-db})$ por Cauchy–Schwarz con $I_{ak}\le f_i^2$. Para $i<-4T$ es necesario el acceso ordinario desde $i$ por $X_a>0$ y basta la cola del alcance de duración $\le T+2t$. Se obtiene (Doble-tiempo).

**10.38–58.** Por 03.18 y la norma cuarta de 08.51–55, $Y_s/s\to0$ en segunda media a cada pendiente. Así $2^{-m}V'(2^m t)\to0$ para cada $t>0$. La serie restante está dominada por $C\sum_{k\ge0}2^{-k-1}(\log(2+t)+k)^3$, con constantes uniformes. Integrar da (Var-tiempo). Con $t=n/c$, $tG(c)=jt-rn$ y el camino desde cero da exactamente la desigualdad de 10.51 en el acceso. Allí $H=H^+$ y se aplica 05.3–10. En el fallo sólo se estima la suma espacial por Cauchy–Schwarz con la cola de Poisson. El centrado da (Primera-espacial).

**10.63–83.** En el éxito de las dos copias, el cruce de caminos obliga a que las diferencias de perfiles sean monótonas en la ventana, incluso con orígenes distintos. La suma de módulos de las discrepancias vale entonces $|S_m^1-S_m^2|$. Para entradas independientes el par es estacionario en espacio. Dividir por $m$ y cobrar el fallo por Hölder da $O(s^{-1/12}\log^{3/2}(2+s)+s^{-1/8})$. La extensión a un acoplamiento que podría carecer de invariancia espacial requiere la tercera entrada independiente de 10.76. Para (Lejana), el campo izquierdo del primer sistema usa su entrada y sólo sus relojes no positivos después del corte. La copia con relojes comunes exclusivamente en filas positivas es independiente de todo ese campo. Interponer la copia con todos los relojes comunes deja como segundo costo la probabilidad de que el alcance desde $D-1$ o $D$ en duración $\le D/5$ llegue al semieje izquierdo, exponencial en $D$ grande. Para $D<10$ basta la cota trivial ajustando la constante. La unión para un bloque de $m$ gradientes usa una sola copia independiente del semieje, lo que da efectivamente la cota en variación total.

**Alcance de la conclusión.** Verifico $V(t)\le Ct\log^3(2+t)$, $\mathbb E|S_n-rn|\le C\sqrt n\log^{3/2}(2+n)$ y (Olvido)–(Lejana) con exponente $1/16$. Esta cuenta no da por sí sola una cota lineal de la varianza espacial ni una tasa de mezcla de dos semiejes completos.
