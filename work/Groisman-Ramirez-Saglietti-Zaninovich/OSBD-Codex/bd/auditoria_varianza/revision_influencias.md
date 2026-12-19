# Auditoría adversarial de la representación y las influencias

**Dictamen interno favorable.** Verifiqué desde cero (1)–(7) y (26)–(31). La aplicación a (41) es válida con los insumos especificados abajo. No encontré una objeción que invalide la representación, el argumento de influencias ni el paso por casos. En particular, la selección de marcas por la ruta se paga antes de tomar esperanzas, la inversión de bits no requiere un número determinista de coordenadas y los dos futuros de (2) conservan exactamente el mismo pasado. Propongo dos reducciones de prueba en §§4 y 6. En §8 indico qué hipótesis geométrica basta.

15 de diciembre de 2026, Santiago de Chile (UTC−03), inicio de la auditoría a las 00:12. Revisión matemática interna independiente de los dictámenes anteriores. Los nombres y numeraciones se refieren a la carpeta *avances/* de la investigación bilateral.

| Archivo | Versión y alcance | SHA-256 |
|---|---|---|
| 001_insercion.md | v2, §§1–6 completos | 94519088611d4be071db68831ace75e4dcee6bbf6580f2d515ffd710ce63a622 |
| 004_gradientes.md | v1, §§1–4 desde los insumos (9), (13) y dualidad | 28b4934d435970daa11b35868ddb63c1b8ebd41a141e75d2453bf0225e14219c |
| 005_influencias.md | v2, §§1–3 completos | 21fab073cf512329462839354c75f52e45ee64866a21c5b0bee5d8e3412ba78d |
| 008_disyuncion.md | v1, §1, deducción y consecuencias de (41) | e547635b0b683c89a092e73efb161f0c6630c3542641fa8a0623c4a04c072b35 |

El dictamen sobre la rama no constante toma de *002_afin.md* v2 §§1–3 la dualidad y la concentración (9), y de *003_coronas.md* v1 §1 la implicación cuantitativa (13). La rama constante toma de *006_constante.md* v2 §4 el enunciado (36). Esas tres demostraciones no se certifican aquí. La verificación del enlace por casos no necesita *003b_diferenciabilidad.md* v2, *007_equilibrio.md* v2 ni *009_frente.md* v2. Tampoco usa resultados externos de los otros programas.

## 1. Modelo, finitud e inserción

En $\mathbb Z$ los relojes son Poisson independientes de tasa uno. La altura inicial es cero en todos los sitios. En cada marca de $i$ sólo se cambia $h_i$ por $\max(h_{i-1},h_i+1,h_{i+1})$. La lectura $B_T=h_0(T)$ está bajo la ley ordinaria a tiempo real determinista y se centra por $\mathbb E B_T$. La cota de varianza es uniforme en $T\ge2$ y en el destino determinista. Para las identidades de inserción basta $T>0$. Las pendientes auxiliares de §3 corresponden a la entrada $-ri$ y la dirección es desplazamiento dividido por duración.

Un camino elige una lista de marcas estrictamente creciente en tiempo. Permanece en el sitio de la marca y gana uno, o llega a él desde una vecina con pago cero. Puede omitir marcas y repetir columnas. En $(a,b]$ una marca de un corte interior se asigna al intervalo anterior. En una caja finita la recursión de máximos es exactamente la concatenación de listas, por inducción sobre las marcas. En el núcleo de un solo origen el valor sin acceso es $-\infty$, también al sumar un precio finito.

**Retornos y control del cono.** Para usar $n$ marcas y terminar en cero, las últimas $n$ tienen columna final cero y a lo sumo $3^{n-1}$ palabras de columnas. Para la cota superior no se necesita contar además el sitio anterior a la primera marca. En una palabra fija de multiplicidades $m_j$, el producto de los momentos factoriales de las cuentas de columna es $\prod_j T^{m_j}=T^n$. Los tiempos de una elección etiquetada de puntos distintos son uniformes independientes y ordenarlos según la palabra cuesta $1/n!$. En particular reutilizar la columna no cambia el resultado. Así $\mathbb P(L_T\ge n)\le 3^{n-1}T^n/n!$. Para el cono directo desde cero se cuenta también la primera elección entre tres sitios, con factor adicional tres. De $n!\ge(n/\mathrm e)^n$ se obtiene decaimiento geométrico desde $n\ge6\mathrm e(1+T)$ y $\|1+L_T\|_p\le C_p(1+T)$ a cada orden finito.

Toda lista y su punto inicial quedan en el radio de su longitud. Si $L_T\le R$, no afecta omitir los vecinos exteriores de $[-R,R]$. En general $0\le B_T-B_T^R\le L_T\mathbf1_{L_T>R}$ y la cota de segunda norma de 001 §1 se deduce por Cauchy usando el cuarto momento. Envolviendo los tiempos reales por horizontes enteros mediante espera al final y trasladando el sitio se obtiene un evento común de estabilización para toda coordenada en intervalos compactos. Esto evita ordenar globalmente las infinitas marcas de la recta. A tiempo acotado todos los máximos relevantes y las elecciones de listas se pueden realizar mediblemente por estabilización o por enumeración con prioridad fija.

Desde un origen, los sitios accesibles forman un intervalo. Para extenderlo a la derecha se espera la primera marca del sitio nuevo. En sentido inverso se espera la marca del extremo derecho actual, al principio el destino. Con los incrementos frescos en cada etapa, cada alcance marginal es Poisson del parámetro duración. La primera espera inversa sirve a ambos lados, por lo que multiplicar probabilidades de ambos alcances sería injustificado. Para el conjunto $A_i(s)=\{H_{s,T}(i,0)>-\infty\}$ sólo hace falta
$$
          \sum_i\mathbb P(A_i(s))=1+2(T-s).
$$

**Respuesta exacta.** En el corte determinista $s$, casi seguramente sin anillo, sea $h=h(s-)$, $K_i=H_{s,T}(i,0)$ y $M=\max_j(h_j+K_j)$. Insertar en $i$ cambia un único término en ese máximo por su aumento $a_i=\max(1,h_{i-1}-h_i,h_{i+1}-h_i)$. El máximo nuevo es $\max(M,h_i+K_i+a_i)$. De aquí (1), incluidos empates e inaccesibilidad. Fallaría identificar el aporte con el indicador de paso de un ganador previo. Con cuatro marcas en $-2$, después dos en cero y ninguna otra en $[-3,3]$, el valor previo al insertar entre los dos grupos es dos al horizonte, mientras que insertar en $-1$ produce cinco. En el corte, la contribución previa de $-1$ valía sólo uno.

## 2. Isometría en la filtración temporal y masa

**Caja finita.** Sea $P_t$ la transición, $f(h)=h_0$ y $\mathcal Lg=\sum_i(g\circ U_i-g)$ en la caja. Condicionando en la cuenta total, tras $n$ actualizaciones el módulo de $f$ es a lo sumo $\|h\|_\infty+n$. La serie exponencial se deriva en compactos y da $\partial_t P_tf=\mathcal L P_tf=P_t\mathcal L f$. En la filtración completada de todos los relojes, $P_{T-s} f(h^R(s))$ tiene entre marcas deriva $-\mathcal L P_{T-s}f(h^R(s))$ y en una marca de $i$ salto
$$
 q_i^R(s)=P_{T-s} f(U_i h^R(s-))-P_{T-s}f(h^R(s-)).
$$
Se usa cero fuera de la caja. Los límites por la izquierda y la continuidad del semigrupo en la duración dan predictibilidad, con valor inicial determinista. La cuenta de la caja en $[0,T]$ domina los momentos requeridos. Se obtiene la representación compensada por suma de saltos e integración de la deriva. Condicionalmente al pasado, el salto es la esperanza de la respuesta de inserción calculada promediando los relojes del futuro en la caja.

En escalones predecibles de soporte espacial finito, los productos cruzados se anulan usando los incrementos independientes sobre una partición común. En la diagonal se usa la varianza de Poisson igual a la longitud del intervalo. Esto prueba la isometría para la norma $L^2(d\mathbb P\,ds\,\#)$ y permite completar en el espacio predecible. En particular la isometría de la diferencia entre cajas usa los mismos relojes y la misma filtración.

**Recta.** Para $s,i$ deterministas, un camino con la inserción que la usa sólo añade antes del corte los conos hasta $i-1,i,i+1$. Las lecturas con y sin marca se estabilizan por tanto a la vez. Con alturas planas de la recta, la respuesta de cualquier caja y la de la recta se acotan por
$$
 H_i(s)=(1+h_{i-1}(s-)+h_{i+1}(s-))\,\mathbf1_{A_i(s)}.
$$
Se usó no negatividad en la caja y la dominación por la recta en cada vecino. Para este control la falta de acceso en caja puede sólo disminuir el indicador. La parte de alturas y la de acceso usan intervalos disjuntos. Así
$$
 \int_0^T\sum_i\mathbb E H_i(s)^2\,ds
       \le C(1+T)^2\int_0^T(1+2(T-s))\,ds<\infty.
$$
Hay también integrabilidad de primer orden para la suma a cada $s$ fijo. La convergencia dominada vale en la medida producto completa, y Jensen condicional permite pasar de las respuestas brutas a $q_i(s)$. La versión predecible se obtiene como límite de los $q^R$ en esa norma, identificada casi en todo punto con el promedio sobre futuro fresco. Para una versión definida en cada corte determinista se integra (1) contra relojes independientes en $(s,T]$. En los perfiles efectivos puede tomarse el límite puntual de las cajas, usando que el pasado se estabiliza en cada sitio y que, para el futuro integrado, la cota con las alturas fijadas es finita. Se puede asignar cero donde ese límite predecible no exista. Los extremos $s=0,T$ se interpretan con el perfil inicial y con futuro vacío respectivamente.

Queda la identidad en segunda media de las integrales compensadas y su varianza es la primera integral de (2). En un espacio ampliado, fijado $s$, se usa una única historia hasta $s-$ y dos campos completos de futuro independientes entre sí y del pasado. Las respuestas son condicionalmente independientes con media $q_i(s)$, lo que da el segundo miembro de (2). Para la medibilidad simultánea en $s$ se pueden concatenar el pasado y cada uno de dos campos completos independientes restringidos a $(s,T]$, con funciones medibles por límite de cajas. Reutilizar el mismo campo futuro en las dos respuestas daría la segunda potencia bruta, en general mayor.

**Identidad de masa y uniformidad.** La suma de medias de los saltos en la caja vale $P_s\mathcal L P_{T-s}f(0)=P_T\mathcal L f(0)$. La dominación anterior permite pasar a la recta a cada $s$. Por compensación en cero, $b(t)=\int_0^t\mathbb E a_0(h(u))\,du$. La media del integrando es continua por el cono en compactos y la ausencia de anillos a un tiempo fijo en las tres columnas de la actividad. Así se obtiene (3) con $j_t=b'(t)$, sin intercambiar una derivada con un límite de cajas.

Sobre el par de gradientes $(u,v)$ la transformación es
$$
    (\min(u-1,0,u+v),\ \max(v+1,u+v,0)).
$$
Es isótona y conserva la suma. Las imágenes de dos pares quedan entre las imágenes de su mínimo y máximo coordenados. Sumar las distancias da la contracción en norma uno. Para dos procesos en acoplamiento espacialmente invariante con relojes comunes, la compensación de los anillos $0,-1$ que tocan $\eta_0$ suma en esperanza el cambio de distancia del par completo de un anillo, por traslación. Integrar el cambio no positivo da (4). En las aplicaciones los momentos en compactos se controlan por el cono. Con gradientes iniciales invariantes integrables y relojes futuros frescos basta anclar el perfil y sumar los módulos iniciales en el cono independiente.

Para el plano, $a_0\ge\eta_0^+$ y $\mathbb E|\eta_0|=2\mathbb E\eta_0^+$ por traslación y media cero. La integral de $\mathbb E|\eta_0|$ hasta $t$ es a lo sumo $2b(t)\le C(1+t)$. Acoplar a tiempo cero el plano con una entrada de ley plana a edad $u$ y usar relojes comunes frescos durante $t$ da
$$
  \mathbb E|\eta_0(t)|\le
      \mathbb E|\eta_0(u)|+\mathbb E|\eta_0(t+u)|.
$$
Promediar $0\le u\le 1+t$ da una cota absoluta. Por $a_0\le1+|\eta_0|+|\eta_1|$ se obtiene (5). El mismo acoplamiento desde $-ri$ cuesta $|r|$ adicional en (4), que da el control de actividad afín requerido por 002. Esta parte no utiliza hipótesis de forma.

**Consecuencias de la representación.** Para (6) se usa $0\le q_i\le a_i$. En el conjunto $q_i\le\lambda$ se acota el cuadrado por $\lambda q_i$. En los dos extremos temporales con amplitud a lo sumo $A$ se usa $Aq_i$. La parte de conteo interior queda entre $\lambda^2$ y $A^2$ veces el conteo medio normalizado. La medida de densidad $q_i/(Tj_T)$ es una probabilidad por (3), y su restricción sin renormalizar da el mismo criterio para ese término a $\lambda,A$ fijos. En (7), por independencia la masa fuera de radio $(1+\epsilon)u$, $u=T-s$, se acota por $C_\epsilon e^{-d_\epsilon u}$ usando la cola integrada de las dos Poisson y (5). Jensen y Cauchy en el interior dan el denominador $1+2(1+\epsilon)u$. La cota inferior $j_T\ge1$ permite dividir antes de integrar, con error acotado dependiente de $\epsilon$. Hacer primero $T\to\infty$ y después $\epsilon\downarrow0$ da (7).


## 3. Qué geometría se usa y por qué da testigos locales

Verifiqué el paso de 004 §§1–4 a partir de (9), (13) y la dualidad, sin suponer que $g$ sea diferenciable. Éste es el único uso geométrico en el bloque de influencias.

**Árbol.** Por concavidad, paridad y variación interior de $g$, la medida de Stieltjes de $R=-g'_+$ tiene masa positiva en algún compacto de $(0,1)$ a menos que toda la variación de pendientes se concentre en cero. Esa excepción implicaría un átomo positivo aislado, imposible por (13) aplicado en cero a radios pequeños. En un compacto interior ampliado $K\subset(0,1)$ se puede arrancar (21) tomando $\rho_0$ pequeño. La constante de (13) se toma uniforme en $K$.

En un nodo y con la notación de 004, una mediana de $\mu$ restringida a $I^{-}$ deja masas $\ge2\rho^{1/10000}$ a cada lado contando el punto. Si una cola desde distancia $h/2=\rho^{1000}/2$ tiene masa $\ge4\rho$, se la enfrenta a la mitad opuesta. Si ninguna la tiene, la masa en radio $h/2$ es al menos $4\rho^{1/10000}-8\rho\ge\rho^{1/10000}$. Por (13) uno de los lados de la corona contiene masa $\ge\rho^{1/4}/2\ge4\rho$. Tomar núcleos cerrados, o sus clausuras, sólo mejora las masas y deja separación $\ge h/2$ y margen $\ge\rho$ al borde del padre. Ampliar por $2\rho^{10000}$ deja separación $\ge h/4$ y satisface (21) a la escala siguiente. El uso de masas en intervalos cerrados y de pendientes interiores permite átomos en los extremos.

**Cadena.** Para $[a,b]$ del árbol, los precios del interior de $[R(a-),R(b)]$ tienen todas sus direcciones de apoyo en $[a,b]$ por el orden de los pares duales. La longitud de precios es al menos $4\rho_k^{1/10000}$. Los precios medios de la lista de hermanos derechos y sus descendientes son positivos, acotados y estrictamente decrecientes. La profundidad máxima $l$ de dos términos consecutivos es $O(\sqrt{j+1})$ por la suma de los tamaños de los grupos. La separación de sus intervalos de direcciones es al menos $\rho_l/4$ por la escala del ancestro de bifurcación. Al integrar en $0\le z\le\rho_l^{1/10000}/2$ la diferencia de derivadas $v'(r_j-z)-v'(r_{j+1}+z)$ es al menos esa separación casi en todas partes. El resto hasta la semidiferencia de los precios tiene signo no negativo. Esto da (22) por continuidad absoluta de $v$ y $\log(1/\rho_l)=10000^l\log(1/\rho_0)$. En particular $\log^+(1/a_j)/(3/2)^j$ está acotado. Elegir un solo hermano por profundidad sin sus descendientes no daría esta conclusión con las cotas escritas.

**Comparación de los dos horizontes.** Para $S\ge s$, $p=r_j>q=r_{j+1}$ y $e=sa_j/10$, (9) se aplica en los respectivos destinos y al precio intermedio. Para el precio $q$ se necesita la cota superior en $S-s$ en el punto elegido del corte. Se la impone simultáneamente en la caja de radio $4S+3$ y se paga el exceso del alcance de Poisson. No se condiciona en el óptimo. Los tiempos menores que uno tienen el control de lista de 001, también si $S-s=0$. Como $e\le C s\le C S$ y $e\ge1$, el coste total admite el exponente $-d s^2a_j^2/S$ con prefactor polinómico. Restar al premio de horizonte $S$ la cota de su prefijo da $w_q+qk_q\ge sv(q)-2e$. A precio $p$ se pierde sólo $e$. Restando las dos cotas superiores a precio intermedio resulta
$$
                 (p-q)(k_p-k_q)/2\ge sa_j-5e .
$$
Así $k_p-k_q>1$ si $sa_j$ es grande. El origen del último tramo de la ruta $p$ es $i-k_p<i-1-k_q$, mientras su destino es $i>i-1$. Las rutas se encuentran en una columna por saltos unitarios y ausencia de simultaneidades. Conservar la marca del encuentro en el prefijo e intercambiar sufijos da $h^q_{i-1}+h^p_i\le h^q_i+h^p_{i-1}$ a las respectivas duraciones. El signo es el de (23). Los premios del primer tramo de la ruta larga quedan asociados a la misma entrada después del intercambio.

El fallo se certifica en radio $5S+5$ comparando en caja y agregando la llegada al borde de cualquiera de los conos necesarios. Si se llega al borde ya se declara fallo, que se puede detectar sin mirar afuera. Si no se llega, lo calculado en caja coincide con la recta. Es esencial que las entradas de estas pruebas sean rectas deterministas al inicio de cada horizonte. Usar directamente el gradiente plano de edad arbitraria dentro del testigo perdería la localidad.

**Edades y muestreo de marcas.** Con $b_j=(3/2)^j$, $s_j=nA^{b_j}$, se elige $A$ común para que $a_j\ge A^{-b_j/16}$ y $s_j a_j$ sea grande. En $s_j\le S\le s_{j+1}$ el exponente positivo del coste es al menos $nA^{(2-1/8-3/2)b_j}=nA^{3b_j/8}$. Absorber el polinomio deja la cota de 004 §4 con $b_j/3$. En el último horizonte se usa la edad efectiva $u$ y se domina el plano por orden de los gradientes, pues la recta de precio positivo parte por encima en gradientes. Las comparaciones descendentes acaban en horizonte $s_0=An$, donde el cono factorial da el límite $C_0 n$ con fallo $Ce^{-dn}$. En $u<s_0$ se hace sólo la última prueba con el plano. Para la cota inferior basta reflejar y trasladar la arista. Sumar los costes da (24) a edad determinista.

Para una celda $z=(i,k)$ de duración uno interesa el máximo $U_z$ de los módulos de los dos gradientes adyacentes inmediatamente antes de sus marcas. El fallo de escala $j$ se carga al menor diádico $R\ge s_{j+1}$. Se tiene
$$
             nA^{b_j/3}=n^{7/9}s_{j+1}^{2/9}\ge(R/2)^{2/9}.
$$
El inicial se carga al menor diádico $R\ge s_0$, con $n\ge R/(2A)$. Para $n$ diádico hay a lo sumo $C(1+\log(2+R))^2$ pares de índices en una clase. En cada tiempo de prueba las comparaciones consultan sólo el pasado estricto de la marca. Por la fórmula de adición, la probabilidad de que alguna marca real de la celda falle es a lo sumo la integral del coste determinista, con los dos gradientes incluidos. La fórmula se obtiene en una región finita condicionando en la cuenta y separando un punto de los uniformes. La presencia del propio punto al insertarlo no cambia la prueba anterior al tiempo. Los cortes a distancias fijas que coincidan con otros anillos son nulos también en esta fórmula. Se absorben los factores polinómicos en $Ce^{-dR^{1/5}}$. Cada prueba consulta sólo una caja de radio $CR$ espacio-temporal desde la celda, incluso si el tiempo cae cerca del comienzo del proceso. Para $U_z>C_0$ tomar el mayor diádico $n$ con $C_0 n<U_z$ fuerza un fallo de clase $R\ge n$ y $U_z\le2C_0R$. Esto verifica precisamente (25), con la ley ordinaria en posiciones deterministas.

## 4. Caminos elegidos tras observar el ambiente

Los pesos de 005 son $B_z=1+U_z+N_z+V_z$ con $N_z$ la cuenta de la celda completa y $V_z$ local de todos los momentos en la celda y las dos vecinas de banda. La localidad se entiende para todas las variables independientes que generan las celdas. En particular, un código auxiliar de la celda puede no ser recuperable de su proceso puntual. Definiendo $E_R$ como la unión del testigo de (25) y $\{N_z+V_z>R\}$, se tiene
$$
  \sup_z\mathbb P(E_R(z))\le q_R\le C_l R^{-l}\quad(l>0),
  \qquad B_z^p\le C_p\left(1+\sum_{R\ {\rm diádico}}R^p\mathbf1_{E_R(z)}\right).
$$
En el segundo término basta el diádico estrictamente menor más próximo cuando el valor que se mayoriza supera uno. Al aumentar $C$ una unidad si hace falta, las variables de un testigo están en las celdas de distancia supremo $\le CR$ en los dos índices enteros. Para centros separados por más de $2CR$ hay independencia conjunta de los testigos. Esto vale a índices fijados antes de mirar los relojes.

En $\{L_T\le DT\}$ léase cada camino desde el destino, con punto inicial de los índices $(0,\lfloor T\rfloor)$. La variación espacial total es a lo sumo $DT$ y la temporal a lo sumo $T+1$. Pasar a las primeras ocurrencias de celdas distintas y extraer cualquier sublista conserva las cotas por la desigualdad triangular, aun con regresos y con ambos signos espaciales. El número de sublistas posibles de longitud $m$ es a lo sumo
$$
  4^m\binom{m+\lfloor DT\rfloor}{m}
             \binom{m+\lceil T+1\rceil}{m}
      \le [C_D(1+T/m)^2]^m .
$$
Se distribuyen los módulos de los incrementos y se eligen sus signos. No hace falta probar que una lista contada pueda realizarse.

Si se visitan más de $C'R^2m$ celdas malas distintas, se pueden extraer $m$ con separación $>2CR$ retirando cuadrados al elegir centros. Para cada sublista fija se descarta el requisito de que exista el camino antes de multiplicar probabilidades de los testigos. Esto cubre la selección adaptativa por una unión sobre sublistas deterministas. En particular sería inválido condicionar primero en el recorrido ganador y seguir suponiendo independencia. El conteo usado en 005 evita ese error.

**Verificación del corte de escalas de la nota.** Con $P>p+3$ y $m=\lceil T/R^P\rceil$, el corchete de la unión es $\le C_D(1+R^P)^2q_R$. Más allá de una escala fija es menor que $1/2$ y después decrece más rápido que cualquier potencia. Hasta $T^{1/(2P)}$ se eleva al menos a $\sqrt T$, luego hasta $T^{1/P}$ basta el decaimiento del corchete. Para escalas mayores se suma sobre las $O(T^2)$ celdas del recinto, con cola rápida también tras sumar todos los diádicos. El redondeo de $m$ se absorbe por $m\le2T/R^P$ en su rango. Las escalas acotadas cuestan $O(T)$ y queda la serie de $R^{p+2-P}$. Para integrar el error, la suma de pesos sobre el recinto de semiancho $b$ tiene segunda y cuarta normas a lo sumo $C_p(1+b)(1+T)$ por Minkowski y (25). Cauchy absorbe el fallo de probabilidad superpolinómica. Sobre $lDT<L_T\le(l+1)DT$ se usa el recinto de semiancho $(l+1)DT$ y la cola exponencial en $lT$, sumando sobre $l\ge1$. El resultado de (26) es uniforme en $T\ge2$ por traslación del destino.

**Acortamiento probado para (26).** Sea $M_R$ el máximo de celdas malas separadas que visita una ruta y hágase cero fuera de $L_T\le DT$. Para $1\le m\le DT$ la misma unión da
$$
   \mathbb P(M_R\ge m)\le\min\{1,(x/m)^{2m}\},\qquad
                    x=C_D T\sqrt{q_R},
$$
porque $1+T/m\le(D+1)T/m$. La cola es cero para $m>DT$. Si $x<1/2$ la suma se acota por $\sum_{m\ge1}x^{2m}\le Cx$. Si $x\ge1/2$, sumar uno hasta $2x$ y luego $4^{-m}$ da también $Cx$. Se restituye el factor $C'R^2$ de la extracción. La esperanza de la suma de pesos en el buen cono queda así acotada por
$$
       C_p T\left(1+\sum_{R\ {\rm diádico}} R^{p+2}\sqrt{q_R}\right).
$$
Para el cono largo se conservan las cajas crecientes del párrafo anterior, usando sólo la segunda norma. Este argumento evita el corte según $P$ y las excepciones superpolinómicas. Está destinado a (26) con un único terminal fijo. La estimación simultánea para muchos terminales de notas posteriores puede requerir la versión original.


## 5. Borrado de marcas y codificación en bits

**Amplitud del borrado.** Sean $F=h_y(T)$ y $\omega$ el campo real. Si borrar una marca $x$ baja $F$, todo óptimo de $\omega$ debe usarla, ya que una lista que la omita sigue disponible. La pérdida no excede la amplitud $a_i(h(t-))$ original en $x=(i,t)$. Para omitir varias marcas, si antes de un paso el perfil modificado domina al original menos $d$, una actualización común mantiene esa desigualdad por orden y covarianza ante traslación vertical. Omitir una actualización la mantiene con $d$ aumentado en su amplitud original. Esto se prueba en cada caja finita y se pasa a la recta por estabilización, o se trabaja en el cono finito del destino. No hay que ordenar todas las marcas de la recta ni volver a evaluar los gradientes en un ambiente alterado.

Por la identidad de adición para una función no negativa, a todo $p\ge1$,
$$
 \int_0^T\sum_i \mathbb E D_{i,s}^p\,ds
      =\mathbb E\sum_{x\in\omega,\ t_x\le T}
          \big(F(\omega)-F(\omega\setminus\{x\})\big)^p .
$$
Se puede probar condicionando en el exterior de cada celda por separado, usando el desarrollo en la cuenta de la celda y sumando por Tonelli. Conservar el indicador de amplitud previa es válido porque el punto añadido no forma parte del pasado estricto. La derecha se acota a lo largo de un óptimo de la realización real por $\sum_{z\in\mathcal C(\pi)}N_z(1+U_z)^p$. Aplicar (26) a $p+1$ da la primera cota de (27). Para la segunda se usa primero $q_i^2\le\mathbb E[D_{i,s}^2\mid\mathcal F_{s-}]$ y el indicador medible del pasado. En la suma de borrados queda $a^2\mathbf1_{a>A}\le A^{2-p}a^p$, lo que prueba la cota a $p>2$. No bastaría usar $D^2\mathbf1_{a>A}\le A^{2-p}D^p$, desigualdad en general falsa cuando el déficit previo casi cancela $a$.

**Construcción del cubo.** Cada celda completa $z=(i,k)$ recibe una uniforme de cuenta y uniformes independientes $U_{z,1}^{\rm pos},U_{z,2}^{\rm pos},\ldots$ para posiciones, todas en bits justos independientes. Se usa la función cuantil creciente de Poisson de media uno y las primeras $N_z$ posiciones desplazadas en $k$. Esto da los procesos de Poisson independientes, incluidos los anillos posteriores a $T$ que completan la última banda. No hay ambigüedad en las expansiones diádicas, igualdad con un umbral de cuenta, empate de tiempos o marca en un corte determinista salvo en un conjunto nulo. Se puede excluir dicho conjunto tanto en el campo dado como en todas las imágenes por una inversión de bit porque la familia es numerable y cada inversión preserva la ley.

Condicionada en $N_z=n$, la uniforme de cuenta está en un intervalo de longitud $\mathrm e^{-1}/n!$. Su distancia al extremo más próximo es esa longitud por una variable cuya cola inferior es $2x$ para $0\le x\le1/2$. Un bit de peso $2^{-j}$ menor que la distancia no cambia la cuenta. El número de candidatos es entonces $\le C+C\log(1+n!)+W$, con $W$ de cola exponencial uniforme. Promediando en la Poisson se obtienen momentos de todo orden. El argumento permite que un bit de cuenta añada de golpe muchas marcas cuyas posiciones antes no se usaban.

Dados los tres conteos de la celda y sus dos vecinas de banda, sea $M$ su suma. Consideremos las distancias de los tiempos de la celda a las otras posiciones relevantes y al corte $T$ si está en la banda. Se usa distancia uno en la familia vacía y se trunca a uno. La probabilidad condicional de distancia mínima $<2^{-j}$ es $\le C(1+M)^2 2^{-j}$ por unión. La profundidad necesaria para cada uniforme usada tiene por tanto momento condicional de orden $p$ a lo sumo $C_p(1+\log(2+M))^p$, sumando desde $2\log_2(2+M)+C$. Multiplicar la profundidad por $N_z$ acota todos los bits candidatos de posición. Se obtiene un $K_z$ medible con los datos locales y de momentos uniformes de todo orden, también si el corte cambia de posición dentro de la banda.

Una inversión que mueve un tiempo dentro de su celda sin cambiar su lado respecto del corte ni su orden respecto de los tiempos de esa columna y sus dos vecinas no afecta a $F$. En una caja, se desplaza su actualización por intercambios con operadores a distancia al menos dos. Aunque dos actualizaciones a distancia dos consulten un vecino común, ninguna modifica ese vecino ni la coordenada que cambia la otra. Los operadores conmutan. La comparación en cada caja pasa al límite de los dos ambientes. No se presupone un número finito de intercambios en toda la recta.

**Disminuciones e incrementos.** Para un bit de $z$ el ambiente modificado y el original contienen ambos al campo sin la celda, aunque los dos primeros no sean comparables. De ahí
$$
    (\Delta_e F)^+\le F-F^{[z]}\le N_z(1+U_z).
$$
Si el primer miembro es positivo, el óptimo seleccionado en el campo original usa una marca de $z$. Para $\ell=1,2$ queda en una misma realización
$$
 \sum_e ((\Delta_e F)^+)^\ell
       \le\sup_{\pi\to y}\sum_{z\in\mathcal C(\pi)}
                       K_z N_z^\ell(1+U_z)^\ell .
$$
Este control no afirma que un óptimo original detecte toda mejora posible por un bit. Por ejemplo, una celda vacía puede crecer al invertir un bit de cuenta y crear un nuevo ganador. La corrección es tomar esperanza y usar bit por bit la simetría $\Delta_e F(\omega^e)=-\Delta_e F(\omega)$, con Tonelli para la suma. Aplicar (26) con $V_z=K_z$ y exponente $2\ell+1$ prueba (28).

## 6. Borrar una celda en media y promediar destinos

**Interpolación original.** Al variar la tasa $u\in[0,1]$ de una celda de volumen uno, condicionando en el exterior, para $F_M=F\wedge M$ la derivada se obtiene de la serie en la cuenta con convergencia uniforme de serie y derivada. Si $a_j^{(M)}$ es su media dados $j$ puntos uniformes de la celda, la derivada es
$$
  \sum_{j\ge0}e^{-u}\frac{u^j}{j!}(a_{j+1}^{(M)}-a_j^{(M)}).
$$
Es la integral en la celda de la media de la respuesta a una marca adicional. Las inserciones posteriores a $T$ aportan cero. Para $x\ge y$ no negativos, $(x\wedge M)-(y\wedge M)$ crece a $x-y$, por lo que al integrar en $u$ la convergencia monótona aplica a ambas diferencias. La densidad respecto de la tasa uno es $\mathrm e^{1-u}u^{N_z}\le\mathrm e$, con $0^0=1$. La comparación usa la respuesta no negativa. Al sumar sobre los sitios de una banda $J$, (3) bajo la ley original da (29) con el factor $|J\cap[0,T]|$, incluso en la última banda parcial. Este argumento no afirma que las respuestas decrezcan al aumentar la intensidad.

**Acortamiento probado para (29).** Sea $a_j$ la media no truncada de $F$ dados $j$ puntos uniformes en la celda completa, promediando también lo exterior. Es finita para cada $j$ pues $F$ es integrable y cada cuenta tiene probabilidad positiva. Acoplar por adición de un punto uniforme da $a_{j+1}\ge a_j$. Con $N$ de ley Poisson de media uno,
$$
 \frac{\mathbb P(N\ge j+1)}{\mathbb P(N=j)}
   =\sum_{k\ge1}\frac{j!}{(j+k)!}\le\sum_{k\ge1}\frac1{k!}=\mathrm e-1 .
$$
Por telescopía y Tonelli, para $z=(i,k)$,
$$
 \begin{aligned}
 \mathbb E(F-F^{[z]})
  &=\sum_{j\ge0}\mathbb P(N\ge j+1)(a_{j+1}-a_j)\\
  &\le(\mathrm e-1)\sum_{j\ge0}\mathbb P(N=j)(a_{j+1}-a_j)
    =(\mathrm e-1)\int_{J\cap[0,T]}\mathbb E D_{i,s}F\,ds .
 \end{aligned}
$$
La igualdad final es la adición uniforme a una celda ordinaria. Esto da (29) con una constante algo menor y sin cambiar intensidades.

**Promedio en el mismo campo.** Tomar $L=\lfloor T^{1/4}\rfloor\ge1$ y $\bar F=L^{-1}\sum_{y=0}^{L-1}h_y(T)$. Telescopando y aplicando Minkowski y (24), $\|\bar F-B_T\|_2\le C L$. Las dos lecturas tienen la misma media por traslación. Por convexidad, (28) pasa al promedio. Para un bit fijo de $z=(i,k)$,
$$
 \mathbb E|\Delta_e\bar F|
    \le \frac2L\sum_{y=0}^{L-1}\mathbb E
       [B_T-B_T^{[(i-y,k)]}]\le C/L .
$$
Se usó primero la simetría de la inversión para cada lectura y el borrado, después la traslación de cada término por separado. Los índices $i-y$ son distintos. No se muestrean campos distintos para los destinos. Multiplicar el supremo por la suma de los primeros momentos de (28) da la segunda parte de (30).

## 7. Hipercontractividad y serie infinita

Para un signo justo $\omega$, $1<p<2$, $M(t)=\mathbb E|a+t b\omega|^p$ y $\varphi=M^{2/p}$, la segunda derivada, donde no hay ceros, es
$$
 \frac2p\left(\frac2p-1\right)M^{2/p-2}(M')^2
   +2(p-1)b^2 M^{2/p-1}\mathbb E|a+t b\omega|^{p-2}.
$$
El primer sumando es no negativo. Aplicar Jensen a la potencia negativa $(p-2)/p$ de $|a+t b\omega|^p$ da para el segundo un piso $2(p-1)b^2$. En ceros aislados si $a\ne0$, la primera derivada es continua porque $p>1$ y $M>0$, y se puede integrar por tramos. Si $a=0$ o $b=0$ se calcula directamente. Por paridad queda $\varphi(1)\ge a^2+(p-1)b^2$. El ruido que conserva el signo con probabilidad $z$ y lo remuestrea en otro caso transforma $a+b\omega$ en $a+zb\omega$. Tomar $p=1+z^2$ prueba la estimación de un signo. Los extremos son esperanza y la identidad.

En el producto finito se aplica la desigualdad en la variable $x$ con $y$ fijo después del ruido en $y$, se conmuta el orden de normas por $\|g\|_{L_y^2 L_x^p}\le\|g\|_{L_x^p L_y^2}$, que es Minkowski a exponente $2/p\ge1$, y se aplica la estimación en $y$. La dimensión no entra en la constante. Los bits son numerables. Las funciones cilíndricas son densas en $L^2$ por aproximación de eventos en la sigmaálgebra generada, y por tanto también aproximan cualquier $F\in L^2$ en $L^p$, $p\le2$. El operador de ruido es una contracción de $L^2$ por Jensen y conservación de la ley, de modo que la cota pasa al producto numerable.

Los productos de signos de subconjuntos finitos son una base ortonormal completa por la misma densidad. La semidiferencia $\partial_e$ suprime el signo de $e$ si pertenece al producto y anula el resto. Es continua en segunda norma. Para $F$ de cuadrado integrable,
$$
   \sum_e\|P_{\sqrt r}\partial_e F\|_2^2
     =\sum_{A\ne\varnothing}|A|r^{|A|-1}\widehat F(A)^2.
$$
No hay términos cruzados al fijar $e$ porque $A\mapsto A\setminus\{e\}$ es inyectiva entre conjuntos que contienen $e$. Por Tonelli, integrar $r$ de cero a uno da exactamente $\operatorname{Var}F$. El factor de inversión es $2|\partial_e F|=|\Delta_e F|$, pues el signo cambia de sección. Estas igualdades no necesitan estabilización de $F$ después de mirar una cantidad determinista de bits.

Sea $\gamma=(1-r)/(1+r)$, de modo que $1/(1+r)=\gamma+(1-\gamma)/2$. Para $F=\bar F$, por hipercontractividad, interpolación y Hölder en la suma de índices,
$$
 \sum_e\|P_{\sqrt r}\partial_e F\|_2^2
 \le\left(\sum_e\|\partial_e F\|_1^2\right)^\gamma
      \left(\sum_e\|\partial_e F\|_2^2\right)^{1-\gamma}
 \le C T L^{-\gamma}.
$$
En los extremos se usa directamente la norma correspondiente. Por $\gamma\ge(1-r)/2$ la integral es $\le CT\min(1,2/\log L)$ si $L>1$ y $\le CT$ si $L=1$. En todo el rango se acota por $CT/\log(1+L)$. Como $\log(1+L)\ge c\log(2+T)$ y $L^2\le\sqrt T\le C T/\log(2+T)$ para $T\ge2$, la desigualdad cuadrática entre $\bar F$ y $B_T$ cierra (31).

## 8. Dependencias mínimas de (41) y alcance del veredicto

Para la rama no constante basta (25) en el siguiente sentido. En la prueba corta de §4 sólo se necesita (26) con exponente cinco para ambas energías de §5. Se puede usar ese mismo exponente en el cono largo con los momentos de orden diez, por la segunda norma. En particular basta una familia de testigos con localidad $CR$ y $\sup_z\mathbb P(E_R(z))\le C R^{-14-\epsilon}$ a escalas diádicas, $\epsilon>0$, y la dominación de $U_z$ por una constante por el mayor tamaño testigo, tomando uno si no hay testigos. En efecto $R^{5+2}\sqrt{q_R}$ es sumable y la décima potencia está controlada por la serie de $R^{10}q_R$. El peso local de los bits y las cuentas tiene todos los momentos. El decaimiento de 004 supera este requerimiento.

Incluso la segunda norma determinista de (24) para el promedio se deduce de (25). Dado el pasado hasta $T$, la primera marca de $i-1,i$ en $(T,T+1]$ existe y es en $i$ con probabilidad $(1-e^{-2})/2$. En ese evento la arista $\eta_i(T)$ se conserva hasta justo antes de esa marca. Su módulo queda dominado por el máximo de los dos $U_z$ de columna $i$ en las bandas $\lfloor T\rfloor$ y $\lfloor T\rfloor+1$. Por independencia del evento de primera marca respecto del pasado se obtiene la cota de segundo momento. En la dirección opuesta, una cota marginal de gradientes a tiempo fijo sin localidad no autoriza la extracción de una sublista independiente en §4.

La rama no constante usa 001 para la construcción, la masa y la actividad, 002 y 003 para los insumos geométricos declarados, 004 para los testigos y 005 para las influencias. (27) y el piso (7) son resultados adicionales. La desigualdad de cubo para la varianza no necesita identificar las influencias de bits con los integrandos predecibles de (2). En la rama constante se usa (36) de 006 directamente, y la función $T^{-1/5000}\log(2+T)$ es acotada en $[2,\infty)$. La alternativa sobre $g$ es determinista y exhaustiva. La existencia de una constante finita en la rama realizada basta sin uniformidad sobre un conjunto de formas. No hay una dependencia de retorno desde (41) a (3), (5), (25) o (31) en esta cadena.

Si se acepta por separado la no constancia de 009 §5, se podría suprimir el uso final de (36), pero 009 utiliza todavía los argumentos de 006 §§2–3 y añade una recursión y una contradicción. Para un artículo restringido a (41) elegiría la disyunción de 008 §1 y los dos acortamientos de §§4 y 6 de este dictamen.

Finalmente por (2)–(3) la esperanza bajo la densidad $q_i(s)/(Tj_T)$ de la propia variable $q_i(s)$ es $\operatorname{Var}B_T/(Tj_T)$. Se obtiene el coste $C/\log(2+T)$ por (41) y $j_T\ge1$. El conteo de $q_i>\lambda$ se acota por la suma de cuadrados dividida por $\lambda^2$, incluso al retirar la restricción de amplitud. La última contribución de (6) se acota por la energía predecible total dividida por $T$. Estas consecuencias son integradas en tiempo y espacio. No equivalen a una cota puntual de la dispersión condicional a cada edad ni a una cota de la energía bruta sin usar la rama de 005.

