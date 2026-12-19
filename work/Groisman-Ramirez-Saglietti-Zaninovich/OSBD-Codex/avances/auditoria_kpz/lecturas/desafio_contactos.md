# Desafío a la comparación de contactos y a su paso al equilibrio ordinario

**Segunda reconstrucción adversarial, 15 de diciembre de 2026, Santiago.** Realizada por el agente de IA «impugnar_contactos». El objeto de revisión son los originales 44–55 de la prueba de KPZ a densidad fija. Las remisiones de la forma 49.74–79 indican el prefijo de archivo y el intervalo de líneas del Markdown, contando la primera línea como uno. Los cortes consultados se identifican al final.

## 1. Veredicto y alcance

**Veredicto interno favorable en las hipótesis de los capítulos anteriores.** En mi reconstrucción se conservan simultáneamente las dos leyes marginales de la exploración marcada, el factor dos de la dominación al borrar la separación, el exponente de gran escala y la independencia requerida en cada sorteo. Llegan a probarse la comparación (49.3–12), la identificación de la varianza, el principio de invariancia espacial y la deducción de (CU) (52–55). No encontré una objeción sustantiva pendiente en esos pasos.

Hice la cuenta a partir de los enunciados previos de la prueba, antes de confrontar otras lecturas. Explicito cada restricción de esos insumos que considero esencial. No se repite una auditoría completa de las demostraciones anteriores a 44 ni se emite un dictamen sobre la identificación del paisaje. Este informe es una verificación interna por bloques y no cuenta como arbitraje externo.

Fijo un compacto interior $K$ de pendientes, con ampliaciones compactas dentro del dominio de precios $I$, y un precio determinista $r\in K$, común a los dos experimentos que se comparan. Uso $j_{\rm flu}=v(r)$ para la corriente y $c=v'(r)$ para la dirección. Por (Inversas), 06.198–204, $c$ está separado de cero y de uno, y $v'$ es estrictamente creciente y continua en $I$. Los índices de caja se llaman $j$. Las constantes son uniformes en $K$, también para sucesiones deterministas de precios en él. Ninguna estimación simultánea sobre todo el continuo de precios es necesaria.

Los relojes ordinarios son independientes y de tasa uno en la recta entera. Cada vez que suena una fila, se suma uno al máximo entre su altura y la del vecino izquierdo. Los caminos sólo avanzan al sonar la fila de llegada, cobran también en la permanencia y cuentan las marcas de $(s,t]$ (01.5–22). En todos los cálculos de máximos y de accesibilidad se mantiene $H=-\infty$ cuando falta acceso. En (Puentes) se parte de $H^+$ y se paga aparte la falta de acceso. Las alturas iniciales de equilibrio tienen gradientes $\eta_i=h_{i-1}-h_i$ de ley estacionaria ordinaria $\mu_r$ con media $r$. Las alturas se anclan **antes** de las intervenciones, en el mismo sitio y época para todas las versiones de cada comparación. A un premio bruto de desplazamiento $m$ en duración $t$ se le agrega $rm-v(r)t$. Este centrado es aditivo, incluso al trasladar en tiempo y filas los dos extremos de un tramo.

El olvido de dos entradas independientes a igual pendiente (10.68–76) permite usar una realización causal. En efecto, dados los relojes de una losa anterior a un instante racional fijo, dos entradas independientes con ley de equilibrio producen dos indicadores condicionalmente independientes de igual ley de un mismo valor observado de un gradiente a la salida. La probabilidad de que difieran es el doble de la media de la varianza condicional, tendente a cero. El indicador es el límite en segunda norma de sus medias condicionales en los relojes ya revelados. Se usa la intersección numerable en filas, valores y tiempos racionales, y evolución por los conos finitos para los cortes restantes, como en 34.17. En particular el reanclaje antes de la caja se lee en el exterior aunque la altura absoluta se hubiera especificado con otra referencia. Toda intervención local se estudia primero con el ancla anterior a un horizonte fijo. Las comparaciones integradas pasan por agotamiento de horizontes, usando el mismo perfil anterior en las realizaciones que se modifican.

La conclusión cuantitativa que busco impugnar puede formularse así. Para $n\le n'\le2n$, $N=\log_2 n$, $n$ grande, y un test $\Phi$ de norma y constante de Lipschitz acotadas de un número fijo de diferencias centradas de altura entre filas de radio $O(n)$, normalizadas por $\sqrt n$,
$$
 |M_n-M_{n'}|+
 \left|\int I_{0n}\Phi\,d\lambda-M_n\mathbb E\Phi\right|
                  \le C e^{-d N^{1/5}} .
 \tag{C}
$$
El valor $\mathbb E\Phi$ es el de una observación ordinaria a tiempo determinista. Se definen los pesos y las leyes en el apartado siguiente.

## 2. Qué se paga por una separación y por un contacto

### La ley y la cuenta local exacta

Escribo $a<b$ para destinos a tiempo cero. Para una arista $i,\ell=i+1$ y un instante $u<0$ en un fondo ordinario, $F_e^\omega$ es la altura en el destino $e$ tras agregar en el corte $u$ la palabra $\omega$ de marcas en el orden escrito. Los dos órdenes con la misma época sólo son pruebas algebraicas sobre el fondo. Según (Datos-arista), (Área) y (Mitad), en 09.19–33, 09.51–64 y 17.3–18,
$$
\begin{aligned}
 X_e&=F_e^{\ell i}-F_e^\ell,
 & d_e&=F_e^{i\ell}-F_e^{\ell i},&
 \Delta&=(d_b-d_a)^+,\\
 I_{ab}&=\int_0^\Delta\min(X_a,X_b+s)\,ds,
 & B_{ab}&=\min(\Delta,(X_a-X_b)^+),&
 D_{ab}&= I_{ab}-B_{ab}/2.
\end{aligned}
$$
Todas las entradas del mínimo salvo $s$ son enteras no negativas. En cada intervalo unitario la función es afín y su incremento total es $B_{ab}$. Así $D_{ab}=\sum_{j'=0}^{\Delta-1}\min(X_a,X_b+j')\ge0$. El área positiva equivale a $X_a>0,d_b>d_a$. La medida $\lambda$ es el producto de la ley ordinaria del fondo, el conteo de la arista y Lebesgue en $u<0$. Las restricciones que uso de 15.173–186, 17.73–105 y 34.3–13 son
$$
\begin{gathered}
 m_i=f_i+f_\ell,\qquad f_i=1+(\eta_i(u-))^+,\qquad
 \int\mathbf1_{\{I_{ab}>0\}} e^{d(m_i+K_i)}\,d\lambda\le C,\\
 I_{ab}\le m_i^2,\qquad
 M_{b-a}=\int I_{ab}\,d\lambda,\qquad
 \int B_{ab}\,d\lambda=j_{\rm flu},\qquad
 j_{\rm flu}/2\le M_{b-a}\le C.
\end{gathered}
$$
Aquí $K_i$ cuenta las antecesoras en la unidad previa por cadenas de tiempo creciente con pasos de fila de módulo a lo sumo uno. La cota de (Contacto) usa un exponente positivo fijo. Los factores polinómicos en $m_i+K_i$ se pagan disminuyendo ese exponente.

Tras trasladar $a$ a cero y escribir $n=b-a$, se tiene
$$
 d\nu_n=I_{0n}\,d\lambda/M_n,\qquad
 Z_*=\frac{B_{0n}}{2I_{0n}}\ \ (I_{0n}>0),\qquad
 \mathbb E_{\nu_n}Z_*=\frac{j_{\rm flu}}{2M_n}.
$$
En el conjunto de área nula uso $Z_*=0$. Se tiene $0\le Z_*\le1$. La ley $\nu_n$ es de un ambiente y un punto marcado. En la ley ordinaria hay en cambio dos ganadores inferiores hacia los destinos. Por consistencia del desempate y (Orígenes), 33.68–79 y 34.19, comparten todo el pasado hasta su única separación, que describo por la fila **inferior** $i$ y el tiempo $u$ de la marca real en $\ell$.

Sea $S(i,u)$ la condición sobre el fondo de que insertar en $\ell$ produzca precisamente allí la separación. En el corte previo escribo $b_j$ para la altura en $j$, $P_j,Q_j$ para los premios brutos posteriores hacia $a,b$. En $S$ se cumple
$$
 b_i\ge b_\ell,\quad
 F_a^\ell=b_i+P_i,\quad F_b^\ell=1+b_i+Q_\ell,\quad
 P_i\ge1+P_\ell,\quad Q_i<1+Q_\ell .
 \tag{S}
$$
En efecto, el predecesor elegido de $\ell$ es $i$ y el primer elegido se queda en $i$. En el último cotejo, si hubiera igualdad, la elección inferior del segundo camino elegiría la fila menor $i$ en el corte posterior. Se permiten $P_\ell=-\infty$ y $Q_i=-\infty$. Sustituyendo en las cuatro alturas de prueba se obtiene
$$
 X_a=f_i,\quad X_b=(f_i+Q_i-1-Q_\ell)^+\le f_i-1,\quad
 d_a=0,\quad d_b=f_i-X_b .
$$
Por tanto $B_{ab}=f_i-X_b\ge1$ e $I_{ab}=(f_i^2-X_b^2)/2$. La cuenta de 37.3–24 da puntualmente
$$
 \mathbf1_S\le B_{ab}\le2I_{ab}.
 \tag{Borrado}
$$
Integrar por Mecke con la ley de la marca real (01.111–119) da $\int\mathbf1_S\,d\lambda=1$. La misma operación con tests positivos de una región de aristas da 37.26–37, también dado el exterior de un recinto determinista que contenga las marcas a retirar. La formulación condicional se obtiene dentro de ese recinto dejando fijo todo lo demás, con ancla y entrada previas.

### Tres tentativas de identificar indebidamente las leyes

Probé los siguientes fondos finitos en filas $-1,0,1,2$, con arista $0,1$, destinos $1,2$, sin más relojes en esas filas hasta los destinos. En la columna «futuro» se leen cronológicamente los números de fila posteriores al corte. Los pares de valores terminales se calculan aplicando la regla de actualización primero a la palabra de prueba y después al futuro.

| Alturas previas | Futuro | $F^\ell$ | $F^{\ell i}$ | $F^{i\ell}$ | $I_{12}$ | $B_{12}$ | $S$ |
|---|---|---|---|---|---|---|---|
| $(0,1,0,0)$ | $0,2,1$ | $(3,3)$ | $(4,3)$ | $(4,4)$ | $1/2$ | $1$ | sí |
| $(1,0,0,0)$ | $2,1$ | $(2,2)$ | $(3,2)$ | $(4,4)$ | $1/2$ | $1$ | no |
| $(1,0,0,0)$ | $0,2,2,1,2$ | $(3,4)$ | $(4,5)$ | $(4,6)$ | $1$ | $0$ | no |

En la primera fila la constante dos es exacta. La segunda refuta la recíproca $B_{ab}>0\Rightarrow S$. En la tercera, $Z_*=0$ en un contacto de área positiva. Las alturas previas se admiten hasta una traslación común y son realizables con probabilidad positiva desde cualquier perfil entero finito en las filas $-2,\ldots,2$. Se congela $-2$, se fija una traslación aditiva que deje todos los niveles deseados por encima de los valores iniciales en esas cinco filas y se llevan las filas $2,1,0,-1$ en ese orden a sus objetivos mediante repeticiones de su reloj. En cada paso el vecino izquierdo aún conserva el valor del comienzo. Esta realización requiere sólo un número finito de marcas para cada entrada y permite en particular la entrada de equilibrio. Estos ensayos detectan las inferencias falsas. La comparación de 50 sólo requiere (Borrado).

### Prueba independiente de que persiste la diferencia de leyes

Como esfuerzo adicional de refutación, comprobé que la diferencia con la ley marcada de peso $B_{0n}$ se mantiene incluso cuando $n\to\infty$. Aporto una variante corta de la construcción en [la revisión del capítulo de factorización, §9](integral_factorizar.md), que consulté después de obtener los ejemplos y las palabras. El [análisis del soporte](../alternativas/soporte.md) considera la familia completa de átomos. Aquí basta probar, **antes de (CU)**, que para cierta $\rho_K>0$ y todo $n\ge1$
$$
 \nu_n\{I=1,B_{0n}=0\}\wedge
 \nu_n\{I=1/2,B_{0n}=1\}\ge\rho_K .
 \tag{Átomos}
$$
En esta fórmula $I$ denota el área $I_{0n}$.

En $S(i,u)$, las desigualdades (S) implican $P_i+Q_\ell>P_\ell+Q_i$ y, para los valores terminales $F_a,F_b$ del fondo,
$$
 \max(F_a-P_i,F_b-Q_\ell)-b_i\le1 .
$$
En efecto la inserción en $\ell$ es creciente. Se aplican (Consulta), (Sitio) y (Aristas), 14.7–29 y 15.3–19, a déficit uno. Es posible reservar en $S$ masa de $\lambda$ al menos $1/2$ con $b_i-b_{i-1}\le L$ y sin marcas en filas $i-2,\ldots,i+2$ durante $(u-\delta,u)$, para $L$ entero grande y $\delta>0$ fijo chico. El primer descarte cuesta $C e^{-dL}$. El fallo de vacío tiene probabilidad $\le5\delta$ dados el futuro posterior a $u$ y la historia hasta $u-1$, luego el segundo cuesta $C\sqrt\delta$. Son cotas a horizonte finito independientes del horizonte. Se retira por monotonía.

Escribo $z=b_{i-1}$, $b_*=b_i$, $k=L+2$. En el vacío reservado, **sin** la marca virtual de $\ell$ que definía $S$, pongo $k$ marcas en $i-1$ en el primer cuarto, $k$ en $\ell$ en el penúltimo octavo y $k$ en $i$ en el último octavo. Ensayo la arista $i,\ell$ al tiempo $t=u-\delta/2$. La altura de $i-1$ tras el primer cuarto es $C_*=k+\max(z,b_{i-2})\ge b_*+2$. Después de las respectivas pruebas, las alturas en $u$ son
$$
 \begin{array}{c|cc}
    \text{palabra en }t & i & \ell\\ \hline
    \ell & C_*+k & b_*+1+k\\
    \ell i & C_*+k+1 & C_*+k+1\\
    i\ell & C_*+k+1 & C_*+k+2 .
 \end{array}
$$
Las filas de guarda evitan toda transmisión a las demás. Se tiene $P_{i-1}\le L+P_i$ y $Q_{i-1}\le 1+L+Q_\ell$ por (S). La fila $i-1$ no mejora, pues $k=L+2$, y las opciones no tocadas quedan bajo las cotas de (S). En las tres pruebas el primer máximo se lee con la columna $i$ y $P_i$. Para el segundo, en las últimas dos filas de la tabla basta $\ell$ con $Q_\ell$, y en la primera prueba el valor es a lo sumo $C_*+k+Q_\ell$ por $Q_i\le Q_\ell$. Resultan $X_a=1,X_b\ge1,d_a=0,d_b=1$. En particular $I=1$ y $B_{0n}=0$, sin agregar un sufijo a la palabra.

Dado el exterior de esas cinco filas durante el intervalo, la razón entre la probabilidad de los conteos solicitados y la del vacío, exigiendo cero en el resto del recinto, es
$$
 \gamma=\frac{(\delta/4)^k(\delta/8)^{2k}}{(k!)^3}>0.
$$
Para cada $i,u$ se integran los exteriores que cumplían las condiciones en vacío. El traslado $u\mapsto t$ preserva Lebesgue y no hay suma de preimágenes. La masa de $\lambda$ de la primera etiqueta es por lo tanto $\ge\gamma/2$. Para la segunda basta reemplazar el vacío por una sola marca en $i$ y mantener el ensayo en $u$. Entonces $b_i$ ha aumentado, $f_i=1$ y las comparaciones de (S) entre las opciones por $i,\ell$ quedan iguales. Las demás opciones no mejoraron. Los máximos tras insertar $\ell$ se realizan por $i$ y $\ell$ respectivamente, dando $X_a=1,X_b=0,d_a=0,d_b=1$. La masa de $\lambda$ es al menos $\delta/2$. Aplicar los pesos $I/M_n$ prueba (Átomos).

Esto impide reemplazar $Z_*$ por una constante en primera norma bajo $\nu_n$, aun si la constante cambia con $n$. También se recupera $M_n\ge (j_{\rm flu}+\gamma)/2$ por $I-B_{0n}/2\ge0$. En el límite, $c\chi\ge j_{\rm flu}+\gamma$. La comparación que sigue utiliza las **esperanzas condicionales** de la etiqueta, y sólo el piso $j_{\rm flu}/2$ de la masa.

### Control adicional por palabras finitas

Enumeré todas las alturas de seis filas $-2,\ldots,3$ en $\{-1,0,1\}$, todas las palabras de longitud de cero a cuatro sobre $0,1,2,3$ en el futuro del ensayo en $0,1$ y las seis parejas de destinos distintos ordenados de esas cuatro filas. Para cada palabra virtual se actualizan las alturas por la regla del máximo y se conserva en cada fila la etiqueta de su fila de procedencia **después** de la prueba. En cada marca del futuro se copia la etiqueta del vecino izquierdo si su altura previa es mayor o igual a la propia. En otro caso se conserva la etiqueta de la fila. En la prueba simple en $1$ se identifica $S$ por altura previa en $0$ al menos la de $1$ y etiquetas terminales $0,1$, respectivamente.

Resultaron 1 491 534 combinaciones, 351 225 con área positiva y 191 556 con $S$. En todas comprobé la identidad de área por trapecios, el signo $d_a>d_b\Rightarrow X_b=0$ y la caracterización de área positiva. En todas las de $S$ comprobé además (Borrado) con la fórmula exacta y las dos sustituciones de (Átomos) tomando $L=2$, $k=4$. Esta enumeración sólo puede detectar fallos finitos. La garantía uniforme proviene del argumento de masas y de las transformaciones de los relojes.

## 3. Escalas, ventanas y frecuencia exterior

### Una única geometría para los dos problemas

Uso de 22.5–45 la comparación de radios y su consecuencia para el reloj
$$
 w_h(r)=v'(r+h)-v'(r-h),\qquad
 t_r(B)=B^2/w_{1/B}(r),\quad B_t=t_r^{-1}(t),\quad R_t=B_t^2 ,
$$
con la extensión a tiempos pequeños estipulada allí. Para $1\le s\le t$,
$$
 d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta,
 \qquad 0<\theta<1/3<\Theta<1/2.
$$
No reemplazo estos exponentes por $1/3$. Para $N/4\le j\le N/2$ entero, $S=2^j/c$, $B=B_S$, $R=R_S$, $d_j=2^{\lfloor\log_2 R\rfloor}$, tomo las particiones de 44.3–18. Los tiempos y la posición $i-ct$ se dividen en intervalos semiabiertos de longitudes $S,d_j$, respectivamente. En torno al centro se traslada el tiempo y la posición transversal y se divide por $S,R$. La celda madre tiene anchuras $1,w=d_j/R$ con $1/2<w\le1$ y el recinto $U_C$ radios $2,W$ en esas unidades.

Hay dos propiedades distintas de la geometría que conviene separar.

1. La traslación entre celdas de igual índice mueve el tiempo en un múltiplo de $S$ y la fila en un múltiplo entero de $cS=2^j$ más un múltiplo de $d_j$. Así respeta las **filas exactas** y todas las subdivisiones a índices menores. Los centros con $s=0,\pm2$ y $x=0$ son sitios físicos para $n$ grande, pues $d_j,2^j$ son pares. Las fronteras espaciales inclinadas no llevan marcas casi seguramente porque $c>0$. La intersección se toma sobre una familia numerable al fijar precio y tamaños.
2. Se necesita un salto de escala alejado de uno incluso al pasar de una generación a la siguiente. Si $B_{2t}/B_t=1+e$ con $0<e<1$ y $h=1/B_{2t}$, las dos bandas de ancho $eh$ agregadas al intervalo de radio $h$ tienen masa a lo sumo $C e^\alpha w_h(r)$ por (Radios) con centro desplazado a distancia $\le2h$. De la identidad del reloj resulta $2\le (1+e)^2(1+C e^\alpha)$, que impide $e\downarrow0$. Así $R_{2t}/R_t\ge1+d_0$ con $d_0>0$ local uniforme. El centro de la hija inmediata se mueve a lo sumo $1/2$ en transversal de la madre. Basta $1/2+W/(1+d_0)\le W$ para la inclusión espacial de recintos. En tiempo basta $1/2+2/2<2$. Para $k$ generaciones y $q=2^{-k}$ hay a lo sumo $C q^{-1-2\Theta}$ hijas por madre, pues la cantidad exacta es $2^k d_j/d_{j-k}$. Admito repeticiones de la anchura espacial diádica y solapamiento entre recintos de hermanas.

### Datos que no cambian al abrir el recinto

En el exterior $\mathcal O_C$ leo las alturas centradas iniciales $f$ de la caja, en el corte $s=-2$, y los dos vectores de premios centrados $P,Q$ desde $s=2$ a los destinos, ahora divididos por $B$. A cada vector se le resta su valor en $x=0$ de su corte. Se exige $s=2$ anterior al presente y que ambos precios en el ancla sean finitos. Un precio sin acceso en otros sitios se deja en $-\infty$. Estas operaciones sólo leen el exterior. Al probar una cota sobre caminos exteriores se debe exigir evitación por ambas caras en cada salto.

Reconstruyo la frecuencia de 44.43–83. El presupuesto total de excepciones es $\eta N$ índices, con $\eta>0$ arbitrario fijo. En la ley ordinaria, (Volumen) y (Cambio-destino), 42.7–45 y 43.84–111, permiten trabajar fuera de una excepción $O(n^{-\kappa})$ con $\kappa>0$. Para la separación $(i,u)$ de 34.19 se tiene
$$
 T_n n^{-\epsilon/2}\le |u|\le T_n n^\epsilon,\quad
 |i-cu|\le n^{1+\epsilon},\quad
 T_n=t_r(\sqrt n),\quad
 d n^{1/(2\Theta)}\le T_n\le C n^{1/(2\theta)} .
$$
Además, en el rango requerido y salvo la cuota de excepciones asignada, el déficit de llegar al primer destino por la posición de la segunda rama a tiempo $u+2^j$ es $\ge\delta B_{2^j}$. Se usa $a=1/4,b=1/2$ en 42.20–29, admisibles ya que $1/(2\Theta)>1$.

El centro entero $(i,\lfloor u\rfloor)$ pertenece a una lista determinista de tamaño polinómico. En cada centro entero y cada índice pruebo todas las celdas que puedan contener su fila en las dos unidades posteriores a la época de ese centro. Hay una cantidad absoluta para $n$ grande porque las longitudes $S,d_j$ divergen. Así también quedan cubiertas todas las épocas entre $u$ y $u+1$. El corte $s=2$ está al menos $3S/2-1\ge2^j$ después de la separación y $s=3$ aún está antes del presente. Al poder seguir óptimamente la segunda rama hasta un corte posterior, el coste de pasar por ella para llegar al primer destino es no decreciente. Por (Reloj), en $s=2$ hay pérdida al menos $d_*B$ con $d_*>0$.

Utilizo (Entorno), (Camino-caja) y los ensayos laterales de 41.3–20, 41.79–110 en una caja centrada en el punto entero de índice $J=j+k_0$. Basta $k_0$ fijo grande por la cota inferior de $c$ y el desplazamiento de los centros. Las razones de unidades son acotadas arriba y abajo por constantes. La altura centrada dividida por $B$, con una misma ancla en toda esa caja, se acota en módulo por $C(1+|x|)^{3/4}$ en los tres cortes $-2,2,3$. Las ramas entre la separación y el corte $3$ tienen déficit cero y quedan en un compacto en las unidades de la caja. Conservando el sufijo de cada una desde $3$, el acceso y la cota entre posiciones compactas de los cortes $2,3$ proporcionados por (Cuatro), 26.3–27, dan un déficit acotado por $C'B$ para ambas consultas desde todos los sitios de ese compacto en $2$. Se hace el ensayo en una ventana situada a un solo lado del centro, con distancias entre múltiplos positivos fijos de $2^J$.

Escribo $h_2$ en unidades de la caja, $P^0$ antes de restar su ancla y $F^0$ para el valor total del primer destino. Se tiene
$$
 h_2(x)+P^0(x)\le F^0,\qquad |F^0-P^0(0)|\le C'',\qquad
 P(x)\le C''-h_2(x).
$$
La segunda desigualdad usa el déficit acotado en el ancla. La cota análoga para $Q$ da el techo global. Para todo camino de la caja la suma de $f$, su premio y $P$ está acotada superiormente por $F^0-P^0(0)-h_{-2}(0)$. Se retiene esta propiedad sólo para los caminos exteriores. Se obtiene así la constante $D$ de (Datos-exteriores), incluyendo $|f|$.

En el corte $2$ sean $X<Y$ las filas de las ramas en coordenadas de caja. La diferencia $(P-Q)(X)-(P-Q)(Y)$ es la suma de los dos déficits cruzados divididos por $B$, luego al menos $d_*$. Cada óptimo hacia un destino desde los sitios considerados en $2$ tiene en el subtramo hasta $3$ un déficit acotado. Por (Camino-caja) se puede maximizar sobre el mismo compacto ampliado de filas en $3$ al variar el origen en $2$. El módulo de los puentes entre $2$ y $3$ pasa a los dos precios. Una oscilación $\le d_*/8$ en cierto radio obliga a una distancia positiva entre $X,Y$. Se escoge $d>0$ menor que la mitad de esa distancia mínima y que $d_*/2$. Se fija también $D$ dejando margen. Dado luego $\lambda_0>0$ pequeño, se exige oscilación $\le\min(\lambda_0,d_*/8)$ para ambos precios en un radio menor. Escoger una malla y un radio $\zeta$ suficientemente pequeños dentro de ese radio da dos puertos $p<q'$ con
$$
 q'-p\ge d,\qquad (P-Q)(p)-(P-Q)(q')\ge d ,
$$
ambas listas de precios acotadas en módulo por $D$ y de oscilación $\le\lambda_0$ en los dos vecindarios. La notación para la tolerancia evita confundirla con la medida $\lambda$. Se usa el sitio más próximo en cada corte y desempate a izquierda, dejando margen para un error de $1/(2R)$. Los parámetros se han elegido sin fijar $W$.

### Dos exigencias de probabilidad sobre el exterior

Para (Fondo-exterior), 44.88–111, hay que pasar de una frecuencia ordinaria a una frecuencia de probabilidades condicionales. La aplicación de Markov al número total de índices fallidos sólo daría una probabilidad fija de excepción si se partiera de un presupuesto fijo de índices. Uso en su lugar las variables $W_k$ de 41.24–49, asociadas a coronas temporales **disjuntas** del centro entero, incluyendo en $k=0$ el intervalo central. Son independientes entre $k$, se construyen a partir sólo de los relojes de cada corona y tienen todos los momentos uniformes. Para un índice candidato $j$, $J=j+k_0$, y $0\le k\le J+1$, escribo $l=J+2-k\ge1$. Pido
$$
 \mathbb P\{W_k>L_0 2^{l\theta/16}\mid\mathcal O_C\}
                                  \le p_0 2^{-l}.
$$
Para cada prueba la probabilidad de que esta exigencia falle es $\le C_m p_0^{-1}L_0^{-m}2^{-l(m\theta/16-1)}$. La probabilidad condicional es función de la parte de la corona $k$ exterior a $U_C$ porque la integración usa el Poisson ordinario de la parte complementaria. El conjunto de celdas candidatas del centro entero está fijado con anterioridad.

Sea $A_k$ el mayor $l$ de un fallo para esa corona entre todas las pruebas candidatas, o cero. Para cada $l$ fijo y $k$ fijo hay un único $j$ y una cantidad acotada de candidatas. Por suma en $l$, para cualquier parámetro $\rho>0$ prefijado, $\mathbb E e^{\rho A_k}\to1$ uniformemente al elevar $L_0$, tomando $m$ de modo que $(m\theta/16-1)\log 2>\rho$. La suma de los $A_k$ domina el número de índices malos. Al haber $O(N)$ coronas, Chernoff con $\rho$ suficientemente grande y después $L_0$ grande basta para unir aun sobre el volumen polinómico de centros enteros con cualquier potencia inversa prefijada de fallo. En cada índice bueno la suma de los costos condicionales es $\le p_0$. Por (Fondo-caja), transfiriendo el desplazamiento y las unidades de los centros, con esa excepción condicional se dispone de
$$
 U\le L(\Delta+1/S)^{\theta/2}(1+|x|)^\xi
                  -k_1(\Delta+1/S)^{-\theta}D'
 \tag{F}
$$
para todo camino entre cortes de la madre, con duración relativa $\Delta$, premio centrado en unidades $B$ denotado por $U$, oscilación transversal $D'$ en unidades de $R$, y cualquiera de las dos puntas $x$. Para cada extremo prescrito existe una conexión que verifica (F) con $-U$ y ese extremo. Se toma $0<\xi<\theta/8$. El orden de las constantes es importante. $L$ se elige independientemente de $W$ y la probabilidad se pide para el $W$ fijo que se usará. No se requiere la intersección sobre todos los radios.

Para (Premio-exterior), 44.113–119, tomo del lema de premios 39.26–47 y 39.118 dos eventos por pedido. $E$ sólo usa radios interiores prefijados. $G$ puede leer el resto de la losa breve y satisface $\mathbb P(G^c\mid E)\le\pi$. Las versiones de $\mathbb P(G^c\mid E,\mathcal O_C)$ se calculan por Poisson ordinario en $U_C$. Dado que $E$ es independiente de $\mathcal O_C$, la media de esta variable es $\le\pi$. Su probabilidad de superar $\sqrt\pi$ es $\le\sqrt\pi$. Este fallo se decide sólo con la parte de la losa breve exterior a $U_C$.

Para cada celda candidata se fijan tres opciones cuyos intervalos de distintas opciones distan al menos $\sigma_0 S>0$. A lo sumo una opción tiene alguna losa a distancia menor que $\sigma_0 S/3$ del centro entero. Para las restantes se pueden reunir en un grupo las pruebas situadas a un mismo lado de ese centro. Sus ventanas se ubican a distancias entre múltiplos positivos fijos de $2^j$. Dividir $j$ en clases módulo una constante $h$ da ventanas disjuntas dentro de cada clase. Para $m'$ índices fijados la cota de fallo simultáneo es $(C_{\rm lista}\sqrt\pi)^{m'}$ en esa clase, por independencia temporal. Los subconjuntos posibles cuestan a lo sumo $2^{O(N)}$. Se reduce $\pi$ con $C_{\rm lista}$ y $\sigma_0$ ya fijos para pagar la unión sobre clases, grupos y centros y el presupuesto de excepciones. Para cada exterior bueno quedan al menos dos opciones. Dos exteriores buenos siempre tienen una opción común.

En esta cuenta se inscriben **todos** los encargos de premios que pudieran resultar de los sorteos posteriores. Tomar un candidato después de observar el interior y estimar su costo exterior como el de una prueba prefijada carecería de justificación. En §5 compruebo que la lista es efectivamente finita antes de elegir $\pi$.

### Qué se traslada a la ley con punto

En 44.121, bajo el corte de amplitud y el vacío de (Palabra), si fallan las condiciones de frecuencia en el punto $(i,u)$ de la ley $\nu_n$, la palabra de 34.23–34, toda en las filas $i,i+1$ y dentro de una unidad anterior a $u$, produce una separación de fila inferior $i$ en una época $s\in(u-1,u)$. Las letras agregadas pertenecen a cada $U_C$ de las celdas que contienen el punto. Por ello **las condiciones exteriores** permanecen iguales. No se afirma que se conserven las ramas o las alturas del interior. La configuración de llegada presenta el fallo de frecuencia ordinario en algún instante de $[s,s+1]$. Éste es un único suceso ordinario $A$ para todos los puntos posibles y ya se acotó por $O(n^{-\kappa})$.

En (Palabra) de 34.38–51 tomo $l=\lceil a\sqrt{\log n}\rceil$ con $a>0$ chico y $\tau=e^{-l}$. El fallo de vacío allí cuesta a lo sumo
$$
 \exp\{C(\log(2+l))^{100}-l/2\}\le C'e^{-l/4}
$$
para $n$ suficientemente grande. El logaritmo del multiplicador de $\mathbb P(A)$ es $l^2+O(l\log(2+l))$. Basta $a^2<\kappa/2$. Junto al descarte exponencial del peso se conserva $C e^{-d\sqrt N}$ como costo total bajo la marca, más fuerte que cualquier potencia inversa de $N$. Se han hecho todos los argumentos de independencia antes de este cambio de ley.

## 4. Reemplazar una hija sin cambiar las decisiones macroscópicas

Este apartado reconstruye 45.26–98. La geometría eficaz exige tres restricciones que tengo por separadas. Se localiza primero una separación ordinaria con margen $\beta$ de las caras de la losa media y transversal $|x|<1/8$. Sólo entonces se escoge una descendiente que la contiene. Las pruebas de la hija se exigen en el fondo **nuevo** antes de agregar las marcas de ensayo. Ninguna de las pruebas de la hija se impone como condición para decidir si se acepta el primer relleno.

Sea $q=2^{-k}$ la razón temporal, con $q$ suficientemente chico y $qS$ suficientemente grande. El recinto de la hija que contiene la separación tiene duración $4q$, margen temporal $\beta/2$ dentro de la losa media y queda en $|x|\le1/2$ en unidades de la madre. El centro se desplaza a lo sumo $q/2$ en tiempo y $R_{qS}/(2R)$ en transversal. Se usa
$$
 W R_{qS}/R\le C W q^{2\theta}.
$$
Se deja una holgura mayor que el costo de dos filas, incluso en el peor borde diádico de la celda.

En la losa de la hija se piden los dos ensayos de 45.30–42.

* En cada subintervalo, para todos los caminos contenidos en $|x|\le2$, $U\le q^{\theta/4}-k_2 q^{-\theta}D'$.
* Hacia cada salida de la losa con $|x|\le1/2$ existe un camino en $|x|\le2$ de $U\ge-q^{\theta/4}$ y $D'\le q^{\theta/2}$.

Para una hija fija en ley ordinaria, (Todos-tramos) y (Conexión), 24.3–19, en un intervalo de duración comparable a $S$ dan ambas pruebas salvo $C_p q^p$ para todo $p>0$ fijo. Basta la variable de control $\le q^{-\theta/4}$, que cuesta el error indicado por los momentos arbitrarios. Con el redondeo $1/S\le q$, los términos positivos en compacto son $\le C q^{\theta/2}$. En la conexión se suman las dos cotas de signos opuestos, ambas con referencia en el extremo prescrito. Así $D'\le C q^{3\theta/2}$. Este razonamiento da también la versión reforzada de 49.62 para todos los subintervalos, admitiendo ambas caras de las marcas y dividiendo por diez los umbrales positivos. Su uso posterior no necesita independencia entre las hijas.

Supongo ahora (F) en la losa media **original** y las dos pruebas en la hija nueva. Para un camino en la losa de la hija posterior al cambio, incluso si sale del recinto, compruebo
$$
 U\le C_L q^{\theta/4}(1+|x|)^\xi-k_3 q^{-\theta}D'.
 \tag{H}
$$
Sin marcas de ensayo se parte en tramos interiores y exteriores usando umbrales $1$ y $3/2$ del módulo transversal. Al iniciar en $|x|\le1$ se toma tipo interior y en otro caso tipo exterior. Se cambia a exterior al llegar a $3/2$ y a interior al volver a $1$. El salto de cruce se cobra en el tramo que termina. Por $1/R=o(1)$ cada tramo interior queda en $|x|\le2$ y los exteriores evitan la modificación de $|x|\le1/2$. Se aplica la primera prueba o (F), respectivamente. Cada tramo que no sea inicial o final tiene oscilación al menos $1/3$. Reservando la mitad del menor descuento de orden $q^{-\theta}$ se absorben todos sus términos positivos. Los de borde se pagan en las posiciones de cambio, o en el extremo prescrito si todo es exterior. La suma de oscilaciones domina la oscilación total.

Una o dos marcas de ensayo se aíslan por cortes adicionales. Las nuevas puntas de cada corte correspondiente a un cobro son acotadas en posición. Cada cobro nuevo cuesta en premio y descuento a lo sumo
$$
 C_K\left(B^{-1}+q^{-\theta}/R\right)\le C'_K q^\theta
$$
por $qS\ge1$, $B\ge d S^\theta$, $R=B^2$. Esto incluye dos marcas a la misma época, ordenadas como en la palabra virtual. El número de tramos de borde adicionales es acotado. Resulta (H).

Sean $[s_0-a_0,s_0+a_0]$ los cortes de la losa media, con $0<a_0<1/20$. Aquí $a_0$ designa su semiduración. En las porciones anteriores y posteriores a la losa cambiada se usa (F) y en ésta (H). Como $q^{\theta/4}\le a_0^{\theta/2}$ al reducir $q$, para cualquier camino de toda la losa media se obtiene
$$
 U\le C_L a_0^{\theta/2}(1+|x|)^\xi-k_4 a_0^{-\theta}D'.
 \tag{M}
$$
Las puntas intermedias tienen módulo $\le|x|+D'$. El crecimiento $(D')^\xi$ con $0<\xi<1$ se absorbe en la mitad de la penalización y una constante por el término positivo. También vale en la muestra anterior.

Fijo $e=d_2 a_0^{2\Theta}\le R_{2a_0S}/R$ con $d_2>0$ fijo chico. Para $a_0$ pequeño, cualquier camino entre dos extremos en $[-2e,2e]$ con $U\ge-1$ queda en $|x|<1/8$ por (M). La comparación requiere de la muestra original los premios entre esos extremos $\ge0$ y un ambiente auxiliar con esos mismos máximos, que coincide en los relojes de $|x|\le W$. Requiere también para el auxiliar los módulos de prefijos de duración $\ge\beta/2$ en $[-1,1]$, con tolerancia $\varepsilon_0<1/10$ en radio fijo $\rho_0$, y realización de todos esos máximos en $|x|<W$. En §5 se paga el conjunto de esos requisitos antes de reemplazar.

Parto de un óptimo original de valor $\ge0$. Los dos complementos de la losa de la hija tienen premio acotado superiormente por una constante por (F) y el confinamiento. El subtramo de la hija tiene premio acotado inferiormente, luego oscilación $\le C_L q^\theta$ y premio $\le C_L q^{\theta/2}$ aplicando (F) en ese subtramo. Mantengo su extremo final y llego a él por la conexión de la hija nueva. El extremo inicial ha variado en $\le C_L q^\theta+q^{\theta/2}<\rho_0$ y sigue en $[-1,1]$. Puedo acercarme a él por el prefijo correspondiente del auxiliar, perdiendo a lo sumo $\varepsilon_0$ frente al prefijo original, pues éste se realizaba en los relojes compartidos y todavía no se tocó esa porción. Mantengo el sufijo. Las palabras adicionales en la hija permiten seguir cobrando por permanencia y no disminuyen el premio. La pérdida total es $\le\varepsilon_0+q^{\theta/4}+C_L q^{\theta/2}$.

Esto da piso $-1$ al máximo nuevo. Por (M) todo nuevo ganador se confina también. En la dirección inversa (H) da oscilación $\le C_L' q^\theta$ en la losa de la hija y techo $C_L' q^{\theta/4}$. Hacia la misma salida se usa la conexión original de (F), cuya pérdida es $\le C_L q^{\theta/2}$ y cuya oscilación es $\le C_L q^{3\theta/2}$ sumando los dos signos. El mismo argumento de prefijos y sufijo da la cota inversa. Por tanto
$$
 \sup_{|x|,|y|\le2e}
 |U^*_{\rm nuevo}(x,y)-U^*_{\rm original}(x,y)|\le3\varepsilon_0
$$
para todas las versiones de prueba, si $q$ es suficientemente pequeño. Fijar **ambos** extremos del tramo muy corto sin permitir variar el de entrada habría exigido una hipótesis de acceso que no está disponible.

## 5. Cómo realizar las dos cajas

### Qué se importa de los premios prescritos

Revisé la dependencia de las constantes que en 39.26–118 permite utilizar pedidos elegidos entre una lista finita después de sortear una referencia. Por 32.3–20 y 38.7–16, para una fracción de tiempo $\sigma$ chica y un nivel $l>0$ fijo en unidades de la madre, el parámetro de costo $N_l$ de la losa breve crece entre potencias de $1/\sigma$ pero queda acotado uniformemente en $S$ grande **a fracción fija**. Esto usa la tasa propia $x/b$ con $x=t w_{1/b}(r)/b$ para $t=\sigma S$, $x=l B_S$. La comparación posterior a (CU) de 32.77 queda fuera de este argumento. En 38.39–57, $p_l$ mide un camino contenido en el núcleo y $q_l$ uno con ambas puntas en una banda mayor. Al nivel geométrico escogido $J$, el costo $q_J^2+q_{C_3\lambda_*}$ es $o(1)p_{\gamma J}$, $\gamma=1.2$, $J\in[\lambda_*,C_2\lambda_*]$. El primer cuadrado se usa a través de BK para excluir dos listas de cobros disjuntas. La elección procede de que iterar la desigualdad opuesta duplicaría $-\log p_J$ a cada paso, con un error de fracción fija pequeña de $N_{\lambda_*}$, mientras su techo sólo crece por $C\gamma^{(2-\omega)m}$ tras $m$ pasos. En particular $\gamma^2<2$ deja un número fijo de niveles.

En 39.52–71 se distinguen componentes de fracción $\delta$ dentro de la losa breve de fracción $\sigma$ y conectores internos. Para estos párrafos $m_{\rm int}$ denota el número de componentes, distinto como parámetro del número de losas breves externas de más abajo. Se elige una vez fijadas la tolerancia y las cotas de los premios externos. Un primer componente a $\lambda_*=20$ deja margen $\gamma J-J\ge4$. En los demás se usa $\lambda_*=\varepsilon/(100 C_3)$ para obtener incrementos positivos de representantes de tamaño a lo sumo $\varepsilon/100$. Aquí $\varepsilon$ es la tolerancia del pedido. Se fija $m_{\rm int}$ grande según el mayor pedido y después una precisión $\lambda$ con $(2m_{\rm int}-1)\lambda\le\varepsilon/100$. Al partir el rango acotado de premios en intervalos de precisión $\lambda$, uno de ellos cuesta al menos una fracción fija positiva de $p_{\gamma J}$ incluso imponiendo la exclusión de cobros disjuntos. Se elige por su probabilidad, antes de observar el relleno. La cantidad de componentes pequeños necesaria para alcanzar la altura se decide por esos representantes, sin muestreo adaptativo. Los omitidos y los conectores internos exigen puentes de probabilidad al menos $1/2$ por centro en sus respectivos intervalos. Se toma primero $\sigma$ chica, luego una banda $b$ mucho menor que el radio de actividad, también $b\le(\sigma/(2m_{\rm int}))^{2\Theta}$, después $\delta$ pequeña y por último $S$ grande. El ancho $b$ cabe entonces en unidades propias de los conectores. Las pérdidas de los puentes y errores de los representantes se suman sobre un número fijo de trozos. La probabilidad de la intersección $E$ de esos requisitos locales está acotada inferiormente para las fracciones ya fijas, por disjunción de los centros y de los trozos temporales.

El paso de 39.74–87 cobra el fondo en la ley condicionada en $E$. Para caminos que evitan los núcleos designados de un componente, se pueden reponer éstos con Poisson fresco. En el numerador de la esperanza contra un test positivo del fondo repuesto, se mantienen sólo los éxitos de dichos núcleos de probabilidad producto de los $p_{\gamma J}$. El fondo repuesto es independiente de estos éxitos. El denominador se acota inferiormente por ese mismo producto multiplicado por las fracciones de selección y los pisos de las conexiones omitidas. Así se paga una constante independiente de las dos fracciones temporales, de la anchura $b$ y del tamaño $S$. Para un conector interno la constante es a lo sumo cuatro por los dos centros. Las trayectorias que tocan un núcleo con oscilación al menos $b/2$ y violan el techo de fondo se pagan de otro modo. Su costo ordinario por 38.20–34 es $o_\delta(1)e^{-M N_l}$ para cualquier $M$ fijo, con $b$ ya elegido. Es suficiente contra el costo de condicionar $\le C e^{C'N_l}$ en ese componente, incluso con dos centros. Así se puede imponer $\mathbb P(G^c\mid E)\le\pi$ a $\pi$ prefijado sin exigir que $p$ tenga una cota al dejar que las fracciones temporales tiendan a cero.

En 39.89–116, un camino activo con premio al menos el pedido menos uno necesita el primer cobro localizado a nivel $\ge J$, por el margen cuatro de ese componente. La exclusión de certificados disjuntos allí es una condición **interior a la banda local**. Se aplica aun si los dos caminos proceden de ambientes distintos con los mismos relojes y elecciones en ese radio. Para los inactivos que han cobrado localmente pero han salido del radio, la suma de sus oscilaciones en los demás trozos paga al menos tres cuartos de la oscilación total por la restricción $m_{\rm int}b\le r_0/10$. El descuento se fija antes de las fracciones para absorber la suma de premios localizados. De aquí la penalización que se usará fuera de los tramos activos. En la reunión de 39.12–24 se usa la misma exclusión para los dos óptimos extremos. Por orden y la regla de mínimo y máximo, en la cara posterior de su cobro común coinciden todos los óptimos intermedios. Se obtiene de ese modo el punto de reunión para todas las parejas, una afirmación más fuerte que el encuentro de cada par de caminos en algún punto dependiente de la pareja.

### Orden de los parámetros y primer sorteo

Rehago 46.4–70 y 47.4–27 a **dos exteriores fijos** que pasan las condiciones correspondientes. Cada dato tiene su propia lista $f,P,Q$ y sus puertos $T^-=p,T^+=q'$. Tomo $0<d<1$ y $0<\lambda_0<d/1000$. Al precio e índice comunes identifico las celdas por las traslaciones enteras de §3. Se harán dos sorteos. En la referencia, los relojes interiores de las dos cajas se toman comunes desde el comienzo de la primera losa breve hasta el fin de la segunda, e independientes entre cajas fuera de ese intervalo. Se conservarán los intervalos que quedan entre losas breves o en los bordes, denominados conectores. Para probar propiedades de los conectores se completan los relojes interiores de cada uno con relojes auxiliares ordinarios fuera del radio $W$, compartiendo una misma completación en la losa media. En cada completación, dados los dos exteriores, todavía hay Poisson ordinario en todo el espacio.

1. Para la losa media auxiliar aplico la reunión en el tercio medio, 39.12–24, con radio dos y altura uno en unidades propias. Para todas las parejas de extremos de radio $2e$ en la madre hay un punto común a todos los óptimos y premios positivos con probabilidad $\ge p_c>0$. Se fija $p_c$ antes de $a_0$, porque $e\le R_{2a_0 S}/R$, y $2a_0 S$ tenderá a infinito.
2. Tomo $p_0<p_c/100$ y $L$ de la prueba (F) en ambos ambientes. Se aumenta $L$ para cubrir también un fallo $\le p_c/100$ en el auxiliar medio. Para éste basta 24.7–19 sobre un horizonte de orden $S$ que contenga la losa y se puede usar un mismo descuento menor. Fijo de antemano $a_0<1/20$ con las restricciones de §4. En el evento de reunión y los tres fondos, los óptimos auxiliares de las parejas pertinentes quedan en $|x|<1/8$ y se realizan en ambos campos. Todo competidor efectivo que los alcance también queda allí por (M). Coinciden por tanto los máximos y todas las opciones óptimas de esas parejas.
3. La primera losa breve tiene un centro único en cero y termina en $s_-=s_0-a_0$. La segunda empieza en $s_+=s_0+a_0$ y sus centros son $z_0^\pm=\pm e$. La semiduración y $|s_0|<1/8$ mantienen estos cortes en el interior temporal de la celda. Tomo un límite superior $r_0<e/10$ al radio de actividad que se reducirá luego. Dos trayectorias óptimas con salidas en radios de signos distintos en el corte $s_+$ distan allí más de $e$ contando el redondeo. En las últimas $2\beta$ unidades cada una tiene oscilación $\le C_L(2\beta+1/S)^\theta$ por (F), descontando el techo del resto de su trayecto de valor no negativo. Así $\beta\in(0,a_0/10)$ se puede elegir para separarlas en todo el tramo final, incluyendo las dos caras.
4. En el conector inicial llamo $V$ al máximo desde $f$ al sitio más cercano a cero en la salida. Para todas las salidas de $[-1,1]$ se tiene un piso uniforme por la conexión en (F), que al sumar los dos signos empieza en un compacto. Un mismo compacto de entradas basta por el techo de (F) y el crecimiento $|f(x)|\le D(1+|x|)^{3/4}$. Así $|V|\le A_0$ para una constante fija. Los máximos medios entre los centros correspondientes se denotan $M^\nu$, $\nu\in\{-,+\}$, y $0\le M^\nu\le A_0$ aumentando esa constante. Las duraciones del conector inicial están en un compacto positivo para todas las opciones permitidas y las losas breves suficientemente cortas.
5. En el conector final, sea $b_0'$ la distancia del comienzo de la última losa breve al corte $2$, y $\sigma$ la duración de cada losa breve en unidades de la madre. Se puede fijar un intervalo compacto de $b_0'>0$ suficientemente chicos y exigir $\sigma<b_0'/2$ y $r_0<\zeta/4$ para que, en cada radio de puerto y con $P_e=P$ o $Q$,
$$
 \left|\max_y\{U^*_{\rm final}(z,y)+P_e(y)\}
                  -P_e(T^\nu)\right|\le3\lambda_0
       \qquad (|z-T^\nu|\le r_0).
$$
En efecto el descuento $(b_0')^{-\theta}|z-y|$ por una constante domina el precio de crecimiento sublineal si $|z-y|>\zeta/2$, pues $|z|\le D+1$. Para los demás sitios el precio oscila $\le\lambda_0$ y el premio tiene techo $\le\lambda_0$ por el otro término de (F). La conexión desde $z$ de (F) da una pérdida $\le\lambda_0$ y oscilación $\le C_{D,L}(b_0')^{3\theta/2}$, que se toma $\le\zeta/2$. Se deja margen para el redondeo.
6. Desde los centros $z_0^\nu$ hasta los puertos se pone una hilera de $m$ losas breves adicionales en cada signo. Los centros y las fechas de comienzo interpolan linealmente entre $(s_+,z_0^\nu)$ y $(2-b_0',T^\nu)$. La distancia entre signos de un mismo nivel es $\ge d_1=\min(2e,d)$ y cada corrimiento es $O_D(1/m)$. Se toma $r_0<d_1/20$. Para $m$ grande y $\sigma$ suficientemente pequeña las duraciones de los conectores son comparables a $1/m$. Usar el signo opuesto cuesta un desplazamiento $\ge d_1/2$ y da premio $\le-10-2A_0$ por (F). A signo fijo el corrimiento entre centros en unidades propias es $O_D((1/m+1/R)m^{2\Theta})$, acotado al aumentar $m$ y luego $S$ por $2\Theta<1$. Por (Puentes), 23.53–60, y (Reloj), el costo de fallo de acceso o de que el máximo entre esos centros exceda uno en módulo en las unidades de la madre es $\le C_{D,h}m^{-h\theta}$ a orden $h$ fijo en el auxiliar, para $S$ suficientemente grande. Se fija $h\theta>2$ y después $m$ para que la suma de costos sobre ambos ambientes, signos y niveles sea menor que $p_c/100$. Denoto por $U_l^\nu$ el máximo entre los centros de signo $\nu$ en el conector hacia el nivel $l$.
7. Con $m$ ya fijo doy tres opciones de fechas. Para $\sigma=0$ los tiempos de losas breves son funciones afines no constantes del par $(s_0,b_0')$. Al elegir la opción siguiente basta excluir una lista finita de rectas de coincidencias con las anteriores. Hay separación positiva entre distintas opciones y se conserva al menos la mitad al reducir $\sigma$.
8. Tomo $\varepsilon_0<\lambda_0/[100(m+3)]$. Los conectores excepto el final admiten el módulo con tolerancia $\varepsilon_0$ en radios $r_0$ suficientemente chicos. Se incluye en los prefijos de la losa media el radio $\rho_0$ utilizado en §4. Se exigen también acceso y un piso uniforme para las parejas necesarias, usando (Cuatro) sobre compactos que separan las duraciones de cero al variar $\sigma$. Para el conector inicial se maximiza con $f$ en el mismo compacto de entradas para cada salida. El módulo sólo se pide a los premios entre puntas. Con estos pisos y (Todos-tramos), todas las trayectorias auxiliares óptimas pertinentes quedan en un compacto fijo salvo costo total, junto a los ensayos de módulo y piso, $\le p_c/10$.
9. Escojo $W$ mayor que ese compacto, que $D+4$, que cuatro y que el mínimo de inclusión de los recintos. Se puede aumentar para que los óptimos efectivos no mejoren ni empaten saliendo de $|x|<W$, pues el piso auxiliar ya es realizable y (F) penaliza las excursiones. Aquí es imprescindible que $L$ no hubiera requerido fijar $W$. Se conservan los módulos y valores necesitados.

En el orden de elección anterior las opciones de fechas se especifican como parámetros, antes de seleccionar cuál se usa para una pareja dada de exteriores. Ningún reloj de la referencia se mira para hacer la selección. Para la opción que se seleccione la probabilidad condicional de referencia es al menos
$$
 p_c-4p_c/100-p_c/10\ge p_c/2 .
$$
Se restan los tres costos de fondo, el de los premios entre centros y los ensayos auxiliares adicionales. Estos fallos se estiman dado el par de exteriores y sin condicionar en la reunión.

### Segundo sorteo con eventos prescritos

En cada exterior pongo
$$
 Z^+=0,\qquad Z^-=\frac{P(q')+Q(q')-P(p)-Q(p)}{2}.
$$
Al comparar $Z^\nu+P_e(T^\nu)$ la ventaja del signo menos para $P$, y del signo más para $Q$, es la mitad de la brecha de los puertos y por tanto al menos $d/2$. Sea $H_{\rm req}$ una altura grande. Se pedirá el nivel $H_{\rm req}$ en los centros de las dos primeras losas breves y, para el nivel $l=1,\ldots,m$ de las siguientes, en cada signo,
$$
 H_{\rm req}-U_l^\nu-\mathbf1_{\{l=1\}}M^\nu
                    +\mathbf1_{\{l=m\}}Z^\nu
 \tag{Pedidos}
$$
redondeado con error $\le\varepsilon_0$ a una malla fija. Estas alturas difieren de $H_{\rm req}$ en a lo sumo $C_0=A_0+2D+3$. Se fija $H_{\rm req}$ por las cotas del apartado siguiente, antes de fijar $\pi$ y $\sigma$, también con $H_{\rm req}\ge H_0+C_0$ para el umbral de 39.28–39. La cantidad total de alternativas de (Pedidos) es acotada al considerar las mallas finitas de puertos y alturas. En las dos primeras losas se transportan las mismas decisiones locales desde una celda canónica. Se aplica la condición de premios de §3 a todas esas pruebas simultáneamente, escogiendo $\pi$ pequeño además con $2(m+2)\sqrt\pi<1/2$ y por último $\sigma$ suficientemente pequeño. Se selecciona la primera opción de fechas buena para ambos exteriores.

Se vuelve a sortear Poisson ordinario dentro de los recintos en las losas breves, compartido en las dos primeras y privado en las demás. Esto se hace incluso si fallaron los ensayos en la referencia. Dado todo lo anterior, se usan eventos $E$ de probabilidad $\ge p>0$ en $2m+2$ regiones independientes, pues los dos primeros pedidos son idénticos y compartidos. La cota $p$ de 39.33–39 puede depender de todos los parámetros ya fijados y de $\sigma$, pero es uniforme a $S$ grande. Condicionados en todos los $E$, en una losa privada se paga un costo $\sqrt\pi$ para $G^c$. En una compartida se pagan los dos costos frente al mismo $E$. En cada caso las condiciones $E$ restantes usan sorteos independientes. El presupuesto es $2(m+2)\sqrt\pi$. La probabilidad del éxito total dado el par de exteriores es al menos
$$
 p_*=(p_c/2)p^{2m+2}(1-2(m+2)\sqrt\pi)>0.
$$
Es una condición sobre el resultado de un sorteo nuevo. Cada marginal, al incluir el fallo, conserva la ley ordinaria, pues las horas cambiadas se fijaron antes del primer sorteo y siempre se vuelven a llenar.

### Todos los ganadores y todos los signos

Compruebo 47.29–77. Las cotas siguientes se aplican al relleno exitoso y también a cualquier reemplazo e inserción admitidos en §4. Para cada signo se concatenan los activos de los centros cuyas alturas cumplen los pedidos con pérdida $\le\varepsilon_0$, enlazando sus extremos por los óptimos de los conectores. La entrada da $V$ con error $\le\varepsilon_0$, la losa media $M^\nu$ con error $\le4\varepsilon_0$ incluso después del reemplazo, los otros conectores $U_l^\nu$ con error $\le\varepsilon_0$ cada uno y la salida $P_e(T^\nu)$ con error $\le3\lambda_0$. Los términos $M^\nu$ y $U_l^\nu$ se cancelan por (Pedidos). Defino
$$
 A_\nu=V+(m+2)H_{\rm req}+Z^\nu+P_e(T^\nu),
 \qquad E_0=3\lambda_0+10(m+3)\varepsilon_0<d/100 .
$$
Cada signo logra al menos $A_\nu-E_0$. El costo aparte de la salida es $\le[1+4+m+(m+2)+m]\varepsilon_0$, donde se contaron $m$ redondeos.

Si se evita todo el recinto, el valor es $\le D$ por los datos exteriores. Si se lo visita, escribo $Z_{\max}$ para el máximo del módulo de la posición transversal y $b_{\rm act}$ para la cantidad de losas breves activas del camino. El valor se acota por
$$
 \begin{aligned}
 b_{\rm act}(H_{\rm req}+C_0+1)
  &+2D(1+Z_{\max})^{3/4}+C'(1+Z_{\max})^\xi\\
  &-k'[Z_{\max}-W-2(m+2)]^+ .
 \end{aligned}
$$
Los dos datos de borde dan la potencia $3/4$. Por (F), (M) e (Inactivo), 39.39–47, fuera de tramos activos queda una penalización al menos lineal en la oscilación. Los activos consumen a lo sumo $2r_0$ cada uno y la suma de las oscilaciones es al menos $Z_{\max}-W$. El supremo de los tres términos tras $b_{\rm act}(H_{\rm req}+C_0+1)$ es un número finito $C''$ independiente de $H_{\rm req},\pi,\sigma$ y del $q$ chico. Basta fijar $H_{\rm req}$ con
$$
 (m+2)H_{\rm req}-A_0-3D-E_0
   >\max(D,(m+1)(H_{\rm req}+C_0+1)+C'')
$$
para excluir toda omisión. La cota de (Inactivo) usa penalización solicitada uno en la formulación del lema de premios, independiente de las alturas pedidas.

En una sucesión completa de signos $\nu_0,\ldots,\nu_m$ sea $J$ el número de cruces y $\Lambda$ la suma de las diferencias entre el pedido más $\varepsilon_0$ y el premio efectivamente cobrado en cada losa breve, incluyendo la primera. Es no negativa por (Premios). El máximo permitido para tal camino es a lo sumo
$$
 A_{\nu_m}+E_0-\Lambda-9J
         +M^{\nu_0}-M^{\nu_1}-2A_0\mathbf1_{\{\nu_0\ne\nu_1\}} .
$$
Se resta en cada conector el valor de referencia de la hilera de **llegada**. Ante un cruce se cobra a lo sumo $-10-2A_0$ en vez de al menos $-1$, y la parte de $2A_0$ sólo se necesita si el primer paso cruzó. El costo de la losa media se compensa con el término del nivel uno, no con el del último nivel. Comparando con el candidato de igual signo terminal se tiene $J=0$ y $\Lambda\le2E_0$ para todo ganador. La brecha $d/2$ obliga a elegir un único signo en cada destino. Todo ganador cobra más que el pedido menos uno en cada losa breve. Este último control permite emplear el encuentro de activos de 39.41–42 en dos ambientes distintos que comparten sus relojes y las elecciones del centro pertinente.

## 6. Intercambiar trayectorias de dos ambientes

Distingo tres usos de la optimalidad en 48.4–19.

**Dentro de cada realización original.** Las entradas y salidas de la losa media de los dos ganadores inferiores pertenecen a los radios de $2e$ porque las losas breves adyacentes fueron activas. Sus segmentos son óptimos entre esas puntas. Entran en el punto de reunión del tercio medio y están separados durante las últimas $2\beta$ unidades. Dos elegidos inferiores que se encuentran comparten todo el pasado. En efecto, en un corte común han de usar el mismo prefijo inferior, pues toda mejora o desempate inferior se podría insertar manteniendo el sufijo. Para el desempate se puede tomar el mínimo puntual de todos los óptimos. A marcas simples se verifica que el mínimo y el máximo de dos caminos son admisibles y conservan en conjunto la suma de los cobros, incluidas las permanencias. Con extremos comunes o con una misma lista de precios de entrada y un mismo destino, si ambos eran óptimos, ambos extremos obtenidos también lo son. El cono es finito. Así la separación en cada ambiente ocurre en la losa media, con margen al menos $\beta$, y la posición de su fila inferior tiene módulo $<1/8$ por (M).

**Entre los dos ambientes, antes del reemplazo.** Para un mismo destino relativo, los dos elegidos inferiores cobran una misma marca en la primera losa breve y otra en la segunda, porque comparten el centro y superan el umbral del premio menos uno. En la cara posterior de cada una están en el mismo sitio tras la traslación. Los segmentos entre esas caras quedan en la región compartida, por actividad y confinamiento. Ambos se pueden copiar en el otro ambiente, luego tienen igual premio por optimalidad. En particular en cada ambiente el segmento del otro es también una opción óptima. El segmento elegido tiene que ser inferior entre esas puntas en su propio ambiente. Si hubiera una opción menor se podría reemplazar sólo el segmento y contradecir el desempate global. Las dos desigualdades en sentidos opuestos dan igualdad de trayectorias. Para el otro destino se hace la misma comparación con su propio par de cobros. Coinciden así las separaciones, incluyendo la fila inferior. Se hallan en el interior de ambas celdas, pues $|s_0|+a_0<1/2$ y $1/8<w/2$.

**Entre las palabras después del reemplazo.** La conclusión que se necesita es la igualdad de incrementos de valor para todas las palabras admisibles. No es necesario que las trayectorias de palabras distintas coincidan. Conservando las dos realizaciones completas del éxito inicial, tomo una hija que contiene la separación y reemplazo su recinto de la misma forma en ambas realizaciones. Supongo que ese reemplazo pasa las pruebas de §4. En cada destino relativo escribo $F_1(\omega)$ y $F_2(\omega)$ para los valores de los dos ambientes tras una palabra en la hija. $\varnothing$ es el reemplazo sin la palabra. Las metas de los premios breves se fijaron con la referencia original. La variación de los máximos medios en $3\varepsilon_0$ ya está incluida en $E_0$. Por tanto las conclusiones para todos los ganadores de §5 siguen vigentes en todas las versiones de palabra.

Tomo un ganador de $F_1(\varnothing)$ y otro de $F_2(\omega)$. Tienen dos cobros comunes alrededor de la losa media, uno en cada losa breve contigua, como antes. Intercambio sus segmentos entre las **caras posteriores** de esos dos cobros. La trayectoria transferida del segundo ambiente al primero usa la palabra $\omega$ que se inserta en el primero, y la transferida del primero al segundo queda en el segundo sin esa palabra. Los segmentos usan únicamente los relojes compartidos y las correspondientes marcas virtuales. La cara elegida evita contar dos veces un cobro o tener que coincidir antes de un salto a la fila común. Cada segmento de borde se conserva en su ambiente, y el centrado es aditivo. En consecuencia
$$
 F_1(\varnothing)+F_2(\omega)\le F_1(\omega)+F_2(\varnothing).
$$
Empezando por los otros dos ganadores se obtiene la opuesta. Los incrementos coinciden en unidades físicas, pues en cada ambiente se resta el mismo valor base y la unidad $B$ es común. Usando $\omega=\ell,\ell i,i\ell$ se identifican $X$ y $d$ en cada destino, y por tanto $I$ y $B_{ab}$. La prueba es simultánea en los sitios de ensayo de la celda hija y los tiempos admisibles. Los tiempos de marcas del fondo se excluyen de la integral de Lebesgue. Por ahora el resultado es una afirmación determinista para los reemplazos que cumplen las pruebas. La ley que se les dará al integrar se trata en §8.

Dos errores que ensayé aquí fueron exigir que tras el cambio siguiera habiendo una separación en la misma hija y reemplazar la marca común por mera proximidad a un mismo centro. La primera condición sesgaría el nuevo relleno. La segunda no bastaría para pegar los segmentos sin modificar sus premios en la red discreta. El argumento usa la separación sólo para elegir la hija antes de cambiarla y dos cobros comunes **exactos** para las identidades posteriores.

## 7. Costos de masa y de hija en la ley con punto

### Integrar antes de normalizar

Para $C$ a nivel $j$ integro sobre el punto $(i,u)$ de la celda con $u<0$, por conteo y Lebesgue, y sobre los relojes ordinarios del recinto $U_C$, dejando fijo el exterior. Llamo $m_C$ al resultado para $I_{0n}$. Sea $G_j=(C_j,\mathcal O_{C_j})$ el dato de la celda del punto y su exterior en la ley $\nu_n$. Por Tonelli
$$
 \sum_C\mathbb E m_C=M_n,\qquad
 d\mathcal L_{\nu_n}(G_j)\big|_{C}
     =\frac{m_C}{M_n}\,d\mathbb P_{\mathcal O_C}.
$$
Dado $G_j$, el relleno ordinario de $U_C$ con conteo y Lebesgue en la parte de la celda a tiempos negativos debe ponderarse por $I_{0n}/m_C$. Las masas nulas o infinitas se omiten en esta ley. Se usan núcleos de Poisson en conjuntos deterministas y productos numerables de listas finitas de marcas por fila y rango unitario. El dato de la hija determina por restricción el de la madre.

Si $D$ recorre las hijas de un nivel fijado, al desintegrar **por separado** en $U_C\setminus U_D$ y $U_D$ para cada término,
$$
 m_C=\sum_D\int m_D\,d\mathbb P_{U_C\setminus U_D},
 \qquad
 \Pi_C(D,d\omega)=\frac{m_D}{m_C}\,d\mathbb P_{U_C\setminus U_D}(\omega).
 \tag{T}
$$
En el segundo miembro de cada fórmula $m_D$ se evalúa en el exterior ampliado. Los $U_D$ pueden solaparse. La partición se hace sobre los puntos físicos de la madre. Sería incorrecto imponer $\sum_D m_D=m_C$ para un mismo relleno realizado. Por ejemplo, si dos hijas vieran una moneda justa exterior a ambas pero interior a la madre y cada una tuviera peso uno sólo en cara, la suma realizada sería cero o dos y su integral materna uno. Las integrales de (T) no requieren independencia entre los dos pesos.

### Masa excesiva

Para $A_C=\{m_C>t\}$, 49.35–51 utiliza de forma esencial la misma ley ordinaria para todas las celdas. Se tiene
$$
 \mathbb P\left(\bigcup_C A_C\right)
   \le t^{-1}\sum_C\mathbb E[m_C\mathbf1_{A_C}]
   =t^{-1} M_n\nu_n(A_{C_j}).
$$
Con $l=\lfloor\alpha t^{1/3}\rfloor$ y $t$ hasta cualquier potencia prefijada de $N$, para $n$ grande el recinto contiene las filas de distancia $\le l+2$ de cualquier ensayo durante la unidad anterior, incluso en el borde. Se usa $S\ge n^{1/4}$ y $R\ge d n^{\theta/2}$. Por (Exterior-directo), 17.124–133,
$$
 M_n\nu_n(A_{C_j})
   \le C l^3 t^{-1} M_n\nu_n(A_{C_j})+C e^{-d l}.
$$
Se elige $\alpha$ fijo para que $C\alpha^3\le1/2$. Con $M_n\ge1/2$ y aumentando constantes para $t$ acotado se obtiene $\nu_n\{m_{C_j}>t\}\le C e^{-d' t^{1/3}}$. La realimentación con el mismo término de la izquierda explica por qué una simple cola de Markov es insuficiente aquí.

### Cuánto cuesta una operación en la unidad anterior

Necesito la variante de 49.74–79 con un evento que pueda leer relojes **dentro** de la región que cambia. Compruebo el factor $l^3$ de forma explícita. En la unidad anterior al ensayo $(i,u)$ se contraen los tiempos de las $K_i$ antecesoras hacia $u-1$ por el factor $1-1/(l+1)$. En $m_i+K_i\le l$ esto tiene las siguientes propiedades de 09.98–111.

1. Si una marca anterior de fila igual o vecina pudiera ser sobrepasada por una movida, también pertenecería a la lista de antecesoras, cuyo orden interno se conserva. Por tanto todos los órdenes entre filas iguales o adyacentes se mantienen. El conjunto de antecesoras es recuperable en la imagen, el cambio es inyectivo y en los símplices de los tiempos ordenados la densidad de la imagen restringida se acota por $(1-1/(l+1))^{-l}\le\mathrm e$. Los relojes de filas no vecinas que se reordenan corresponden a operadores que conmutan. Se conserva todo el estado al tiempo $u$.
2. Queda un intervalo sin marcas al final de la unidad en $i-1,i,\ell$ de duración $1/(l+1)$. Se agrega una marca de $i$ uniforme en ese intervalo, a costo de densidad $l+1$, y otra en $\ell$ en $u$. En el evento $I_{ab}>0$ se produce un salto del máximo estricto de 09.77–93 en la segunda.

Para el segundo punto, en el ambiente final llamo $H_a',H_b'$ a las dos alturas terminales y considero al mover un corte el máximo de la puntuación hacia $a$ entre las filas $x$ con premio $P_x$ finito y $Q_x<P_x+H_b'-H_a'$. El máximo no decrece hacia el presente. Seguir una continuación óptima hacia $a$ no reduce la puntuación y, de perderse la desigualdad estricta, se podría usar el mismo prefijo hacia $b$, contradiciéndola en el primer corte. Sea $b_i'=b_i+f_i$. Se tiene
$$
 H_a'=b_i'+P_i+d_a,\qquad H_b'=1+b_i'+Q_\ell .
$$
Después de la segunda marca, la fila $i$ califica estrictamente por $b_i'+Q_i\le H_b'-d_b<H_b'-d_a$. Antes de esa marca la fila $i$ tenía las dos continuaciones que daban los valores terminales, luego no calificaba. La fila $\ell$ tampoco califica porque $1+b_i'+P_\ell\le H_a'$ y en el corte anterior ambos premios desde $\ell$ aumentan en uno si son finitos. Las otras opciones hacia $a$ justo antes de esa marca dan como máximo el antiguo valor terminal sin inserciones. El máximo salta por lo menos $X_a$ niveles enteros de la ventana $[H_a'-2l,H_a']$, usando $d_a,X_a\le l$.

Sea $E$ un evento del ensayo cuya realización con área positiva en el corte $m_i+K_i\le l$ implica un mismo suceso ordinario $A$ en la llegada después de esa operación. Antes de abandonar las restricciones de partida se impone en la llegada que la primera marca sea la última de $i$ antes de la segunda y se paga $I_{ab}\le l X_a$. Al aplicar Mecke a pares, cada segunda marca real admite a lo sumo una primera posible. Todos los niveles de todas las filas se cuentan en **una misma realización de llegada** con una misma ventana de $2l+1$ niveles, porque se ancló antes de todas las operaciones en el horizonte finito. Se puede acotar cada contribución por la indicadora de ese mismo $A$. El corte descartado cuesta $Ce^{-d l}$ por (Contacto). Por tanto
$$
 M_n\nu_n(E)
 \le\mathrm e\,l(l+1)(2l+1)\mathbb P(A)+C e^{-d l}.
 \tag{N}
$$
Se retira el horizonte por integrales crecientes. Ni la inyectividad del cambio de tiempos ni la unicidad de la primera marca por segunda preimagen constituyen la unicidad del ensayo entero. Esa posible multiplicidad se paga con el número de niveles.

### Fallo de las pruebas de una hija

Defino $F_j$ en la ley con punto como el fallo de alguna de las dos pruebas de §4 en la hija a nivel $j-k$ del punto, mirando el fondo original sin marcas virtuales. Quiero
$$
 \nu_n\{m_{C_j}\ge b_0,F_j\}\le C_{p,b_0} q^p
 \qquad (b_0>0,\ p>0,\ q=2^{-k}).
 \tag{Fallo}
$$
Se exige $j,j-k$ en el rango común. Para cada pareja madre-hija determinista refuerzo el techo a $|x|\le3$ con término positivo dividido por diez y mantengo $k_2$ suficientemente chico. Refuerzo la conexión hacia $|x|\le1$ en todos los subintervalos, con ambos umbrales divididos por diez y contención en $|x|\le2$. El costo ordinario del fallo es $\le C_h q^h$ para todo $h$ por §4. El evento de fallo reforzado se decide sólo dentro de $U_C$ porque las trayectorias ensayadas se restringen allí. Es independiente del evento $\{m_C\ge b_0\}$ para esa madre, aun si se acotó su probabilidad mediante un campo auxiliar extendido. Para $A$ la unión ordinaria de todos esos fallos en hijas de madres con $m_C\ge b_0$,
$$
 \mathbb P(A)
   \le C_h q^{h-1-2\Theta}\sum_C\mathbb P\{m_C\ge b_0\}
   \le C_h q^{h-1-2\Theta}M_n/b_0.
$$

Compruebo la implicación exigida en (N). Tomo $l=\lceil C'_p k\rceil$. Sólo se cambia el interior de la madre y la unidad $[u-1,u]$ está en el intervalo temporal de la hija, por $k=O(N)$ y $qS\ge n^{1/4}$. De modo que $m_C$ queda fijo. Supóngase que en la llegada la misma hija pasa las pruebas reforzadas.

* En la prueba superior de partida tomo un camino de cualquier subintervalo contenido en $|x|\le2$. Traslado sus cobros a los nuevos tiempos de las marcas. El orden de cobros sucesivos se conserva porque están en filas iguales o contiguas. Uso sus mismos saltos, mantengo el extremo final y extiendo, si hace falta, hasta una unidad hacia atrás el punto temporal inicial sin cruzar el borde de la losa. Todos los cobros pueden realizarse en el orden nuevo. Eventuales marcas adicionales por permanencia favorecen el premio. La posición transversal en extremos y en ambas caras de cada salto cambia a lo sumo $c/R$. Entre ellos la posición es afín. El camino trasladado queda en $|x|\le3$, su oscilación es al menos $D'-2c/R$ y su premio centrado al menos el anterior menos $v(r)/B$ por la extensión. Del techo reforzado se deduce entonces en la partida
$$
 U\le q^{\theta/4}/10-k_2q^{-\theta}D'
                     +v(r)/B+2k_2c q^{-\theta}/R .
$$
Los dos términos finales son $O(q^\theta)$, absorbibles con el margen reservado.
* En la prueba inferior conservo el enlace de la porción posterior a la unidad afectada. Hacia atrás permanezco en la fila durante la unidad y pido un enlace en la porción anterior hacia el sitio así obtenido. Está en $|x|\le1/2+q^{\theta/2}/10+c/R<1$. Las porciones exteriores usan los mismos relojes. Se corta justo antes y después de la unidad afectada con la cara necesaria en cada extremo. La pérdida total es $\le q^{\theta/4}/5+v(r)/B$ y la oscilación $\le q^{\theta/2}/5+c/R$. Dan las dos tolerancias y la contención pedidas.

La contraposición da la implicación a $A$. Usar sólo que la contracción preserva las alturas a tiempo $u$ no habría controlado el techo de los subintervalos. De (N) resulta un costo $\le C_{b_0,h,p} k^3 q^{h-1-2\Theta}+C e^{-d C'_p k}$. Elijo $h>p+1+2\Theta$ y $d C'_p>p\log 2$. Esto da (Fallo), que en particular permite la forma $C_{b_0}e^{-d k}$ de 49.55–59.

## 8. Intentos dependientes y el error de condicionar en el fallo

### Comparación de un paso

Éste es el punto en que más intenté quebrar el paso de 50.4–33. Dos datos maternos $g,g'$ están fijados al mismo índice, con sus respectivos tamaños y masas $m_1,m_2$. Pasan las pruebas exteriores. Sea $\Gamma$ la ley de los dos **datos hijos** elegidos a partir de la separación ordinaria durante el sorteo de §5, restringida al éxito inicial y sin normalizar. Tiene masa $|\Gamma|\ge p_*$. Para un test no negativo $\psi$ de uno de los hijos se tiene
$$
 \begin{aligned}
 \int \psi\,d\Gamma_i
 &\le\mathbb E_{\rm ord}\left[
   \sum_{\substack{\text{separaciones en la celda }C}}
      \psi(D,\mathcal O_D)\,\middle|\,\mathcal O_C\right]\\
 &\le 2\sum_{D\subset C}\int \psi(D,\mathcal O_D)m_D
                       \,d\mathbb P_{U_C\setminus U_D}\\
 &=2m_i\int \psi\,d\Pi_i .
 \end{aligned}
 \tag{Sub}
$$
Aquí $i=1,2$ sólo es el índice de ambiente. En la primera desigualdad se quitó la condición de éxito, que al integrar el par de sorteos deja en esa marginal la ley ordinaria dado **el par** de exteriores. La suma ordinaria no usa datos del otro lado. Para la segunda se ha aplicado (Borrado) a cada hija $D$ de la generación consultada. La separación se asigna por su fila inferior, pero la marca real a borrar está una fila más arriba. Aun en el borde su distancia al centro de $D$, en las unidades de la hija, es $\le1/2+1/R_{qS}<W$. El borrado conserva $\psi(D,\mathcal O_D)$. Esto justifica exactamente usar $m_D$ y no un peso de una condición de éxito o de una separación posterior al nuevo relleno.

En particular $m_i\ge p_*/2$ al tomar $\psi=1$. La medida
$$
 \widehat\Gamma=\frac{\Gamma}{2\max(m_1,m_2)}
$$
tiene sus dos marginales dominadas por las transiciones verdaderas y masa $s\ge p_*/(2\max(m_1,m_2))$. Es importante usar un divisor común. Se completa a una ley conjunta agregando, si $s<1$,
$$
 \frac{(\Pi_1-\widehat\Gamma_1)\otimes
              (\Pi_2-\widehat\Gamma_2)}{1-s} .
$$
Se registra con un indicador la parte elegida. En el caso $s=1$ las dos marginales ya son exactas. Las elecciones y restricciones se construyen mediante sorteos de Poisson en regiones deterministas para cada par de datos, listas enumerables y selecciones prefijadas. Se obtienen núcleos de transición medibles. Esto no exige que la ley de los dos datos de partida tenga densidad respecto del producto de sus marginales.

Sea $g_j^{(i)}(G_j^{(i)})=\mathbb E_{\nu^{(i)}}[Z_*^{(i)}\mid G_j^{(i)}]$. Para probar proximidad en el éxito de $\widehat\Gamma$, tomo la realización completa que lo atestigua. Integro en ambas hijas **un relleno nuevo común ordinario**, independiente de lo anterior. La parte de la losa de la hija que ya era exterior a ésta y se usa en $|x|\le2$ de la madre también es común. El fallo $F_j$ es el mismo para ambas. En el éxito del nuevo relleno, §6 da para los dos pesos $I$ e $IZ_*=B_{ab}/2$ sendas igualdades al trasladar por celdas. Se respeta el dominio de integración $u<0$, pues las dos madres estaban antes de la época terminal y las dos hijas quedan dentro. El traslado preserva conteo y Lebesgue. Se integran los puntos de ensayo en la celda y los rellenos nuevos. La igualdad se obtiene para cada realización del éxito inicial, y las integrales resultantes son funciones de los datos hijos. No se necesitó que los datos hijos determinaran las decisiones auxiliares de la referencia ni que el relleno fuera compatible con la separación original.

Denoto por $a_*$ y $b_*$ las dos integrales buenas, comunes y sin normalizar. Si $a_*>0$, $z_*=b_*/a_*\in[0,1]$. Con
$$
 r_i=\nu^{(i)}(F_j\mid G_{j-k}^{(i)})
       =1-a_*/m_{D_i}
$$
se tiene $g_{j-k}^{(i)}=(1-r_i)z_*+e_i$, $0\le e_i\le r_i$. Si $a_*=0$ ambos $r_i$ valen uno. Así, sobre la parte de éxito de la transición,
$$
 |g_{j-k}^{(1)}-g_{j-k}^{(2)}|\le r_1+r_2 .
 \tag{P}
$$
Se usa aquí la probabilidad con densidad de contacto. Una probabilidad pequeña de fallo para el relleno ordinario no implicaría por sí sola una cota para $r_i$.

### Prueba independiente por completación hasta el índice inferior

Pongo
$$
 j_0=\lfloor 2N/5\rfloor,\quad j_1=\lceil (N+1)/4\rceil,
 \quad k=\lceil N^{1/5}\rceil,\quad t_*=N^{3/5}.
$$
Para $n\le n'\le2n$ el intervalo $[j_1,j_0]$ está en ambas bandas de índices cuando $n$ es grande, pues $N\le\log_2 n'\le N+1$. Se toman al comienzo dos datos **independientes** de las respectivas leyes con punto proyectadas a $j_0$. Si quedan al menos $k$ niveles y ambos datos son buenos en las pruebas exteriores y tienen masa $\le t_*$ se intenta la transición anterior, bajando $k$ niveles. Se termina la comparación ante el primer indicador de éxito. Si algún dato no es admisible se baja un solo nivel usando las transiciones verdaderas independientes. También se termina si quedan menos de $k$ niveles. Sea $J$ el nivel de parada.

Para refutar que los datos tras un fracaso tengan automáticamente la ley marginal verdadera basta un núcleo de transición equiprobable en dos puntos $0,1$ para cada lado, con parte de éxito $\tfrac12\delta_{(0,0)}$. En la parte de resto ambos hijos son $1$. Si tras observar el fallo se volviera a sortear un hijo con la ley marginal equiprobable, al recombinar los dos sucesos la probabilidad de cero sería $3/4$. El argumento de 50.45–52 debe mantener el hijo **tal como se obtuvo** y reiniciar la transición siguiente desde él. Ésta es la interpretación que se desprende de 50.48.

Para verificar la ley de las listas sin suponer nada sobre el sesgo de los datos visitados, completo la construcción, después de parar, hasta $j_1$ con las transiciones verdaderas. Denoto por $T_{j,l}$ el núcleo de transición de una marginal que integra en (T) hasta el nivel $l\le j$. La identidad
$$
                  T_{j,l}T_{l,h}=T_{j,h}\qquad(h\le l\le j)
$$
sale directamente de Tonelli. En cada rama las razones $m_D/m_C$ y $m_E/m_D$ se cancelan y se integran relojes en dos conjuntos disjuntos $U_C\setminus U_D$ y $U_D\setminus U_E$ para $E\subset D\subset C$. Los datos de masa cero intermedia no contribuyen por (T), y aquellos de masa infinita tienen probabilidad nula. Se pueden elegir simultáneamente las versiones en una familia de plena medida para cada índice retirando las excepciones de los núcleos de transición y, iterativamente, los datos desde los que alguna transición cargue las excepciones ya retiradas a índices inferiores. Hay un número finito de índices para cada tamaño y las condiciones se comprueban en una clase numerable generadora de los datos de configuración. La pérdida de medida es nula. En cualquier paso del acoplamiento las leyes marginales obtenidas al integrar el nuevo indicador son las verdaderas. Por tanto se permanece en esos conjuntos de plena medida, aun en visitas adaptativas. La elección se hace sobre datos de una marginal, de modo que una posible singularidad de la ley conjunta de exteriores tampoco constituye un obstáculo.

Fijo una función acotada $\psi$ de un dato a nivel $j_1$. Por inducción hacia índices mayores, dado cualquier historial de la construcción en un nivel visitado $j$, la esperanza de $\psi$ del dato **final completado** de esa marginal es $T_{j,j_1}\psi(G_j)$. En efecto la afirmación es cierta en $j_1$. Dada la historia anterior a una transición, el nivel siguiente $l$ se determina antes del sorteo. Tras la transición, el indicador se incorpora al historial y se aplica la hipótesis de inducción en $l$, incluso cuando se pasó a completar una comparación ya detenida. Integrando ahora el indicador y los dos datos nuevos se obtiene
$$
 \int T_{l,j_1}\psi(G_l)\,T_{j,l}(G_j,dG_l)
    =T_{j,j_1}\psi(G_j).
$$
De aquí el dato final de cada marginal tiene exactamente la ley con punto proyectada a $j_1$. Ese dato determina por restricción todos los demás, incluso los niveles saltados. En particular la lista completa de cada marginal tiene su ley original y coincide con lo observado en las transiciones realizadas. Esto demuestra la conservación de leyes sin atribuir un marginal inmune al sesgo de un fallo.

Por la misma composición, las esperanzas condicionales $g_j^{(i)}$ observadas en los niveles visitados son martingalas en la historia conjunta. Se puede usar $\psi=g_{j_1}^{(i)}$ y la torre en (T). La parada es acotada por $j_0-j_1+1$ pasos contando la comprobación final. No hace falta un teorema de parada para tiempos no acotados.

### Sumar los costos de los intentos

Por §3 y la masa excesiva de §7, salvo una probabilidad $\le C e^{-d N^{1/5}}$ por lista completada, hay a lo sumo $2\eta N$ índices no admisibles por lado con $\eta<1/1000$. En efecto, para el límite superior de masa se pueden sumar $O(N)$ costos $C e^{-d t_*^{1/3}}$, con $t_*^{1/3}=N^{1/5}$. Las frecuencias exteriores se ajustan inicialmente para los tamaños de logaritmos en $[N,N+1]$. Si ambas listas cumplen su frecuencia y se llegó sin éxito, hubo a lo sumo $4\eta N$ descensos unitarios sin intento y se hicieron por lo menos
$$
 (j_0-j_1-k-4\eta N)/k\ge d_0N^{4/5}
$$
intentos. Al comenzar cada intento existente su probabilidad de éxito es $\ge p_*/(2t_*)$. El evento de realizar y fallar los primeros $m$ intentos tiene probabilidad a lo sumo $(1-p_*/(2t_*))^m$ por la torre al comienzo de cada uno, acotando por uno la probabilidad de que llegue a existir el siguiente. En esta cuenta no se condiciona en el evento de buenas frecuencias futuras. Tomar $m=\lfloor d_0N^{4/5}\rfloor$ y sumar el costo de las listas excepcionales da una probabilidad total de llegar sin éxito $\le C e^{-d N^{1/5}}$.

En el éxito, (Sub) impone $m_i\ge p_*/2$ para las madres. Acoto (P) sumando en todos los posibles niveles iniciales de intento, descartando las demás restricciones y usando las dos listas completadas. El costo es
$$
 \begin{aligned}
 &\sum_{i=1}^2\sum_{j=j_1+k}^{j_0}
  \mathbb E_{\nu^{(i)}}\!\left[
       \mathbf1_{\{m_{C_j}\ge p_*/2\}}
          \nu^{(i)}(F_j\mid G_{j-k})\right]\\
 &\qquad= \sum_{i=1}^2\sum_{j=j_1+k}^{j_0}
       \nu^{(i)}\{m_{C_j}\ge p_*/2,F_j\}
       \le C N e^{-d k}\le C'e^{-d' N^{1/5}} .
 \end{aligned}
$$
La igualdad usa que el exterior hijo contiene el de la madre y que la posición de la madre es recuperable de la hija. El costo de §7 es así suficiente pese a que la selección del intento aceptado puede sesgar fuertemente los datos **condicionados** a esa aceptación.

La parada y Jensen condicional en los dos datos iniciales dan
$$
 \mathbb E|g_{j_0}^{(1)}-g_{j_0}^{(2)}|
 \le\mathbb E|g_J^{(1)}-g_J^{(2)}|
 \le C e^{-d N^{1/5}}.
$$
Se usó la cota uno en el fallo global. Al tomar medias, la diferencia de $j_{\rm flu}/(2M_n)$ y $j_{\rm flu}/(2M_{n'})$ satisface esa misma cota. Se obtiene la primera parte de (C) por $j_{\rm flu}\ge1$ y la cota superior de $M_n,M_{n'}$. Para $n'=n$ la independencia **inicial** y una segunda aplicación de Jensen condicional en el dato de uno de los dos lados dan
$$
 \mathbb E_{\nu_n}\left|
 g_{j_0}-j_{\rm flu}/(2M_n)\right|
                     \le C e^{-d N^{1/5}}.
 \tag{Promedio}
$$
La dependencia de los intentos y de sus resultados posteriores está permitida en este paso.

## 9. Volver a la ley ordinaria

### Las dos identidades que se necesitan

En este paso revisé también los signos y las normalizaciones de 17.44–105. Para una función $F$ invariante por sumar una constante a una lista de alturas terminales y con costos Lipschitz por coordenada $L_b$, (Unidad) dice
$$
 \left|\int B_{ab}F\,d\lambda-j_{\rm flu}\mathbb E F\right|
                    \le C\sum_b L_b .
 \tag{U}
$$
Para una función de esa clase, dos veces continuamente diferenciable con primeras y segundas derivadas acotadas, (Flujo) dice
$$
 \begin{aligned}
 \mathbb E\int_0^{f_a}F(h+w e_a)\,dw-j_{\rm flu}\mathbb E F(h)
 &=\sum_{b\ne a}\operatorname{sgn}(a-b)
              \int I_{ab}^\circ\,\partial_b F(h)\,d\lambda+\mathcal R,\\
 |\mathcal R|&\le C\sum_{b\ne a}\sum_l\|\partial_{bl}F\|_\infty .
 \end{aligned}
 \tag{Fl}
$$
$I_{ab}^\circ$ usa la pareja ordenada de menor a mayor. En el primer miembro la variable $f_a$ es la actividad local del destino a tiempo ordinario. Ninguna de las constantes debe multiplicarse por el tamaño de la lista fuera de las sumas escritas.

Verifiqué estas identidades moviendo una inserción de prueba desde el pasado hacia el presente como en 09.7–48. En cada cruce con una marca de fila adyacente, al integrar por Mecke la inserción simple se reemplaza por la diferencia entre el camino de variación en alturas en dos partes, primero $X$ y después $d$, y el camino único $X+d$ con la misma base $h^\ell$. Escribo $b_i',b_\ell'$ para las alturas de las filas correspondientes tras las respectivas inserciones simples. La razón del primer fraccionamiento es la igualdad $d_e=(1+b_i'-b_\ell')^+$ en cada coordenada que aumenta al pasar de $h^i$ a $h^{\ell i}$. Se recorren los aumentos por capas de nivel decreciente. Las capas por encima de esa cantidad sólo recorren $h^{\ell i}-h^i$, y las restantes recorren $d$ desde $h^{\ell i}$. Las contribuciones de la primera parte se cancelan al cruzar la arista (03.94–114, 09.36–46).

Para la coordenada de cobro $a$ se parametriza por su altura $h_a^{\ell i}+z$, $-X_a<z<d_a$. En la coordenada $b$ después de restar $h_b^{\ell i}$ los valores comparados son
$$
 C_b(z)=
 \begin{cases}
 \max(-X_b,z),&z<0,\\
 (d_b-d_a+z)^+,&z>0,
 \end{cases}\qquad
 A_b(z)=\max(-X_b,d_b-d_a+z).
$$
Si $d_b\ge d_a$, sólo difieren para $z<0$, con $A_b-C_b\ge0$ e integral $I_{ab}$. Para $d_b<d_a$ la contribución de $C_b-A_b$ es $I_{ba}$, integrando primero sobre $0<s<d_a-d_b$ las longitudes en $z<0$ y en $z>0$, cuya suma es $\min(X_b,X_a+s)$. Para $a<b$, $d_a>d_b$ implica $X_b=0$ por orden de premios (17.60–64). Por tanto la integral de la diferencia **partido menos único** tiene el signo $\operatorname{sgn}(a-b)$ y módulo $I_{ab}^\circ$. Reemplazar el gradiente del test en el segmento entre los valores por el gradiente en el fondo cuesta por la arista
$$
 m_i\sum_{b\ne a} I_{ab}^\circ
                 \sum_l\|\partial_{bl}F\|_\infty .
$$
Se integra con (Contacto), par por par. Para una función Lipschitz basta la cota de diferencias sin expandir y el costo $\sum_{b\ne a}L_b I_{ab}^\circ$.

El valor de salida del potencial que cobra la coordenada $a$ es la integral de (Fl) porque en el límite de inserción al tiempo terminal sólo influye la propia fila. En el pasado se usa (Retirada), 17.20–42. Su argumento primero reemplaza el test de capas por el test del fondo por (Respuesta) y (Masa-cruda), 08.64–76, con la lista fija. El costo de discrepancias se paga con amplitudes truncadas en $C_0\log(2+T)$ y suma media de diferencias de respuestas $O(T^{-1/4})$. Se retira la cola por los momentos del alcance y (Gradiente). Para el peso de respuesta total $L_a$, la igualdad $\mathbb E(L_a\mid \text{relojes posteriores al corte})=j_{\rm flu}$ se obtiene de la lista de precios de llegada de 04_listas.9–18. Hay que desvincular además el test del perfil de la entrada original. Se usan comparadores independientes de ella a $r\pm\epsilon$ fijos, ordenados entre sí y propagados por los mismos relojes. Por (Inversas), (Origen) y cruce de caminos, salvo $C_\epsilon e^{-d_\epsilon T^{1/3}}$ todas las filas de la lista de gradientes necesaria quedan entre las de los comparadores, como en 17.36–40. El costo con peso de la discrepancia de éstos es exactamente $j_{\rm flu}$ veces el costo ordinario porque, dadas sus entradas y los relojes posteriores al corte, la media de $L_a$ sigue siendo $j_{\rm flu}$. El costo ordinario es $O(\epsilon)$ a lista fija por integralidad y orden. Con $T\to\infty$ y después $\epsilon\downarrow0$ se obtiene el término $j_{\rm flu}\mathbb E F$ de (Fl). El costo de la retirada desaparece para cada lista finita y por tanto no deja constante dependiente de su tamaño.

Para (U) se mueve el potencial que cobra $b$ sólo mientras $a$ queda en su altura de partida, con $a<b$. En el cruce, escribiendo $z$ ahora para el exceso sobre $h_b^{\ell i}$, la condición en el recorrido partido es $X_a\le-z$ para $z<0$ y $d_a\le d_b-z$ para $z>0$. En el recorrido único es $X_a+d_a\le d_b-z$. El saldo integrado de los indicadores es
$$
 (X_b-X_a)^++(d_b-d_a)^+-(X_b-X_a+d_b-d_a)^+=B_{ab}.
$$
Si $d_b<d_a$, se usó $X_b=0$. Verifiqué por casos que la discrepancia de indicadores sólo ocurre en $I_{ab}>0$ y dura a lo sumo $2m_i$. En el solapamiento se paga el mismo costo de diferencias que para (Fl). En la discrepancia reemplazar el test por su valor del fondo cuesta $\le 2m_i^2\mathbf1_{\{I_{ab}>0\}}\sum_l L_l$. El valor remoto de este potencial se anula por (Respuesta) para $a,b$ fijos. El valor terminal es la integral de (Fl) con $b$ en lugar de $a$, pues al insertar al final en $b$ la coordenada $a$ queda quieta. La cota Lipschitz ya verificada da (U). Con $F=1$ resulta la identidad de masa usada en §2. Los tests Lipschitz no acotados se obtienen por truncamiento, aplicando primero la cota a $|F|\wedge M$. En (Fl) se trunca suavemente, con el costo adicional de segundas derivadas $O(\|\partial_b F\|_\infty\|\partial_l F\|_\infty/M)$, y se retira el truncamiento a lista fija.

### Un test formulado sólo en el exterior

Para la celda inicial $C_{j_0}$, (Zona) de 34.55–71 y (Reloj) dan, fuera de probabilidad $\le C e^{-d\sqrt N}$ bajo $\nu_n$,
$$
 n\le-u\le n^{A'},\qquad |i-cu|\le n^{3/2},
$$
eligiendo $A'>1+1/(2\theta)$ y aplicando (Zona) con $L=n^{\epsilon'}$ para $0<\epsilon'<\min(1/2,1/(2\Theta)-1)$. Por los tamaños de la celda, los dos cortes $t_-<t_+$ de cada una de las candidatas correspondientes son previos al presente y $t_+-t_-=4S=O(n^{2/5})$. Hay una lista determinista polinómica de celdas candidatas.

Sea $F$ un test acotado de una lista de alturas en radio $n^2$ del primer destino, invariante por traslación común y con costos $L_z$ por coordenada. Tomo $\widehat F$ usando el mismo test sobre la entrada reanclada en $t_-$ y, tras **omitir todos los relojes entre los dos cortes en todas las filas**, la evolución desde $t_+$ hasta el presente. Fuera de la lista pongo $\widehat F=0$. Este test sólo lee $G_{j_0}$. El costo de reemplazo se paga con dos ensayos ordinarios sobre todas las celdas y filas pertinentes.

1. Los conos retrocediendo de las filas consultadas al corte superior caben en radio $\le n^{A'+2}$ por el alcance Poisson en duración $O(n^{A'})$.
2. En ese radio los aumentos **sin centrar** de todas las alturas entre los cortes son $\le n^{9/20}$. Sus normas de orden $h$ son $\le C_h n^{2/5}$ por (Cruda), 08.51–55, y estacionariedad. La diferencia $9/20-2/5=1/20$ permite pagar cualquier potencia inversa prefijada tras la unión polinómica con $h$ suficiente.

Para transferir el fallo de esos ensayos **en la celda del punto** uso (N) con $l=\lceil N\rceil$. Las operaciones en $[u-1,u]$ pertenecen al interior temporal de los dos cortes de la celda. No cambian los conos posteriores a $t_+$ ni las alturas en $t_-$. La contracción conserva el estado al tiempo $u$ y las inserciones sólo pueden aumentar las alturas en $t_+$. Por tanto cualquiera de los fallos en la celda del punto implica un fallo en la unión ordinaria de todas las celdas tras la operación. Se paga $C e^{-dN}$ bajo la marca. La celda ya no tiene que ser recuperable desde el ambiente de llegada.

En el éxito, con una misma ancla de entrada, cambiar los datos en $t_+$ por los de $t_-$ altera cada altura final consultada en a lo sumo $n^{9/20}$ por (Caminos). Así
$$
 \mathbb E_{\nu_n}|F-\widehat F|
   \le C e^{-d\sqrt N}\|F\|_\infty+n^{9/20}\sum_z L_z .
 \tag{Ex}
$$
Las cotas son independientes del número de coordenadas, ya que se impusieron los ensayos para todas las filas del radio a la vez. Esto comprueba tanto 51.4–27 como su extensión requerida en 52.23–37.

### Quitar el sesgo

De (Promedio), (Ex) y $0\le Z_*\le1$,
$$
 |\operatorname{Cov}_{\nu_n}(Z_*,F)|
 \le C e^{-dN^{1/5}}\|F\|_\infty+n^{9/20}\sum_z L_z.
$$
Se condiciona sólo el término con $\widehat F$. En (U) el lado ponderado es $2M_n \mathbb E_{\nu_n}(Z_*F)$. Restando la covarianza y usando $2M_n\mathbb E_{\nu_n} Z_*=j_{\rm flu}\ge1$,
$$
 |\mathbb E_{\nu_n}F-\mathbb E F|
 \le C\left(e^{-dN^{1/5}}\|F\|_\infty+
                     (1+n^{9/20})\sum_z L_z\right).
$$
En los tests de (C) se tiene $\sum_z L_z=O(n^{-1/2})$. Multiplicando por $M_n$ se obtiene la segunda parte de (C).

En adelante uso $L_n=(\log(2+n))^{1/5}$ como parámetro de tasa, reservando $L_z$ en una suma de costos para los de una lista. La suma de las diferencias de $M_n$ desde un tamaño diádico $2^m$ es a lo sumo $C e^{-d m^{1/5}/2}$ al reservar medio exponente para sumar sobre los índices. La comparación con el diádico anterior controla cada tamaño. Así existe $M_\infty(r)$ con
$$
 |M_n-M_\infty(r)|\le C e^{-d' L_n},\qquad
 \chi(r)=2M_\infty(r)/c,\qquad j_{\rm flu}/c\le\chi(r)\le C_K .
$$
Hasta aquí $\chi$ es un candidato para la tasa de varianza.

Para $D=b-a$ entre $n^{4/5}$ y $C_A n$ y un test en radio $C_A n$ de $a$, todas sus filas caen en radio $D^2$ para $n$ grande. Haciendo la prueba anterior a escala $D$ y usando $D^{9/20}/\sqrt n\le C'_A n^{-1/20}$, resulta
$$
 \left|\int I_{ab}F\,d\lambda-M_\infty(r)\mathbb E F\right|
 \le C_A e^{-d_A L_n}\left(\|F\|_\infty+\sqrt n\sum_z L_z\right).
 \tag{L}
$$
Para los tamaños acotados basta aumentar la constante por la cota superior de la masa. Se ha mantenido sólo el sesgo de área y al final la ley ordinaria. La identidad (L) no es una equivalencia entre las leyes completas del ambiente con punto.

## 10. Probar el límite browniano antes de obtener la curvatura

### El transporte que se usa

Para un intervalo $A=(a,b]\cap\mathbb Z$ de longitud $\ell$, pongo $Y(A)=\sum_{i\in A}(\eta_i-r)$ y $X(A)=\sum_{i\in A}(f_i-j_{\rm flu})$. De 29.3–35 se precisa
$$
 |\mathbb E[(X(A)-cY(A))F]|
 \le C_\epsilon\left(\ell^\Theta\|F\|_2+
                     \ell^{\Theta+1/2+\epsilon}\sum_z L_z\right).
 \tag{Tr}
$$
Se admite cualquier lista finita con test Lipschitz invariante por constantes. Rehice el argumento temporal con $q(t)=\lfloor ct\rfloor$, $T=\ell/c$ y
$$
 Z_i(t)=h_{i+q(t)}(t)+r(i+q(t))-j_{\rm flu}t-h_i(0)-ri .
$$
Se tiene $\|Z_i(t)\|_2\le C\ell^\Theta$ a cada $0\le t\le T$ por (Tránsito-propio), (Reloj) y (Cruda). Al sumar $Z_i(T)$ sobre $i\in A$, la contribución de los relojes es una martingala compensada más la integral de $X(A+q(t),t)$. Cada traslado a tiempo $t_k=k/c$ resta $Y(A+k,t_k)$, incluido el último traslado. No suena ningún reloj en esos tiempos deterministas casi seguramente. La martingala integrada contra el test inicial tiene media cero. La diferencia $Y(A+k,t_k)-Y(A,0)$ es $Z_a(t_k)-Z_b(t_k)$. Al dividir por $T$ el costo de la suma de los $Z_i$ y de esas diferencias es por tanto $\le C\ell^\Theta\|F\|_2$ y el término restante tiene coeficiente $\ell/T=c$. Reemplazar en la integral el test inicial por el del perfil móvil cuesta $\le C\ell^\Theta\sum L_z$ en segunda norma, y el factor $X(A+q(t),t)$ tiene segunda norma $\le C_\epsilon\ell^{1/2+\epsilon}$ por (Actividad-intervalo), 28.62–81. Con el test móvil la esperanza del producto es estacionaria por la invariancia ante constantes. Esto da (Tr).

En 28.67–81 se usa la estimación de las **dos** medias condicionales en sitios a distancia $d$. En unidades $B=d^{1/2-\gamma}$, $a_*=B^\gamma$ con $\gamma$ chico, los comparadores de precios $r\pm a_*/B$ y (Encierro) dan $\|\mathbb E(f_i-j_{\rm flu}\mid\mathcal F_{-t_r(B)})\|_2\le C_\gamma a_*/B$. Para las actividades se usa que son crecientes en los gradientes, con error residual por Hölder y (Gradiente). Reponer con muestras privadas los relojes fuera de los dos tubos disjuntos de radios $d/4$ deja independencia condicional dada la historia hasta $-t_r(B)$ y cuesta cualquier potencia inversa de $d$ por confinamiento en ambos ambientes. El producto de las cotas de medias da $d^{-1+3\gamma-2\gamma^2}$. Su suma con multiplicidades en un intervalo prueba la potencia de (Actividad-intervalo) al reducir $\gamma$. La escala del reloj y la pequeña separación de los precios vienen de (Reloj) y (Radio-inclinado). No se necesita (IB) para (Tr).

### Signo y término del ancla

Considero una lista de sitios $|x_k|\le An$ admitiendo repeticiones y
$$
 W_k=\frac{h_{x_k}-h_0+r x_k}{\sqrt n},\qquad
 \Sigma_{ik}=\frac{\chi(r)}{2n}
                     \left(|x_i|+|x_k|-|x_i-x_k|\right).
$$
Escribo $C_j(\phi)$ para la suma sobre tuplas ordenadas de longitud $j$ de las normas supremo de las derivadas de ese orden. Para $\phi\in C^2$ con derivadas primeras y segundas acotadas, compruebo 52.41–82,
$$
 \left|\mathbb E[W_i\phi(W)]-\sum_k\Sigma_{ik}\mathbb E\partial_k\phi(W)\right|
 \le C_A e^{-d_A L_n}
               \left(\|\phi(W)\|_2+C_1(\phi)+C_2(\phi)\right).
 \tag{G}
$$
Si $x_i=0$ se anulan ambos términos. De otro modo, $s_i=\operatorname{sgn}(x_i)$ y $A_i=(\min(0,x_i),\max(0,x_i)]\cap\mathbb Z$ dan $W_i=-s_iY(A_i)/\sqrt n$. El costo de cambiar a $-s_iX(A_i)/(c\sqrt n)$ en la esperanza es por (Tr) y $\sum L_z\le 2 C_1(\phi)/\sqrt n$
$$
 C_A n^{\Theta+\epsilon-1/2}
                         (\|\phi(W)\|_2+C_1(\phi)).
$$
Se fija $\epsilon<1/2-\Theta$, estrictamente positivo.

Para cada $a\in A_i$ aplico (Fl) al test $F(h)=\phi(W)$, añadiendo $a$ a la lista si no figuraba. La diferencia entre la integral de salida y $f_a F(h)$ tiene costo medio $\le L_a\mathbb E f_a^2/2$. Al sumar en $a$ y dividir por $c\sqrt n$ se obtiene $C C_1(\phi)/n$. La suma de costos de segundas derivadas de $F$ en las alturas es $\le4 C_2(\phi)/n$. Todos los restos de (Fl) cuestan entonces $\le C_A C_2(\phi)/\sqrt n$. Para la primera derivada en la altura $h_b$ se tiene exactamente
$$
 n^{-1/2}\sum_k(\mathbf1_{\{x_k=b\}}-\mathbf1_{\{0=b\}})
                     \partial_k\phi(W) .
$$
Con $J_{ab}(\psi)=\operatorname{sgn}(a-b)\int I_{ab}^\circ\psi\,d\lambda$ para $a\ne b$ y $J_{aa}=0$, el término principal es
$$
 -\frac{s_i}{cn}\sum_k\sum_{a\in A_i}
    \left[J_{a,x_k}(\partial_k\phi(W))-J_{a,0}(\partial_k\phi(W))\right] .
$$
Para $|a-b|<n^{4/5}$ el costo de sustituir la integral por $M_\infty\mathbb E\partial_k\phi(W)$ es $\le C\|\partial_k\phi\|_\infty$. Hay a lo sumo $2n^{4/5}+1$ filas por $b$, costo total $O(n^{-1/5}C_1(\phi))$. Para las demás filas se aplica (L) con la pareja reordenada y $b$ el destino o el ancla. Las coordenadas quedan en radio $C_A n$ del menor de los dos sitios. La suma de costos Lipschitz de la derivada es $\le 2n^{-1/2}\sum_l\|\partial_{kl}\phi\|_\infty$. El costo global cabe en (G), pues toda potencia inversa fija se absorbe en $C_A e^{-d_A L_n}$.

Para enteros $z$, $\operatorname{sgn}(z)=|z|-|z-1|+\mathbf1_{\{z=0\}}$. Telescopar, también para $x_i<0$, da
$$
 \begin{aligned}
 -s_i\sum_{a\in A_i}
    [\operatorname{sgn}(a-x_k)-\operatorname{sgn}(a)]
 &=|x_i|+|x_k|-|x_i-x_k|\\
 &\quad-s_i(\mathbf1_{\{x_k\in A_i\}}-\mathbf1_{\{0\in A_i\}}).
 \end{aligned}
$$
El primer término multiplicado por $M_\infty/(cn)$ da $\Sigma_{ik}$. El segundo cuesta $\le C C_1(\phi)/n$. Por ejemplo para $x_i=-1,x_k=1$ el término principal espacial es cero y la suma exacta es $-1$. El término del ancla no es idénticamente cero en tamaño finito. Se obtiene (G) sin dependencia del tamaño de lista fuera de los costos expuestos.

### Del test lineal al proceso

Con $x_1=n$ y $\phi(w)=w$ en (G), la segunda norma del test es uniforme por (Difusivo), 16.3–9. Su aplicación está permitida por la extensión no acotada de (Fl), y (L) se usó sólo en la derivada constante. Por tanto para $S_n=h_0-h_n$,
$$
 \left|n^{-1}\operatorname{Var}_{\mu_r}S_n-\chi(r)\right|\le C e^{-dL_n}.
$$
Se identifica en particular la positividad de la varianza asintótica bajo la ley ordinaria. En el acoplamiento ordenado de precios $r,s$, $\|S_n(r)-S_n(s)\|_1=n|r-s|$. Tras centrar y dividir por $\sqrt n$ la cota es $2\sqrt n|r-s|$. La cuarta norma es acotada por (Difusivo). Interpolando, la diferencia en segunda norma es $\le C(\sqrt n|r-s|)^{1/3}$. Usando $n=\lceil |r-s|^{-1}\rceil$ para separaciones pequeñas y Cauchy–Schwarz en las segundas potencias se obtiene
$$
 |\chi(r)-\chi(s)|\le C e^{-d(\log(2+1/|r-s|))^{1/5}}\qquad(r\ne s).
$$

Sea $Z$ el gaussiano de covarianza $\Sigma$ independiente de $W$, obtenido de un browniano bilateral independiente a cada lado de cero. Describo el paso de (G) a 52.86–97 y 53.4–19. Para $V_t=\sqrt t W+\sqrt{1-t}Z$ derivo $\mathbb E G(V_t)$, $G\in C_b^3$. La parte gaussiana por integración por partes da $-\frac12\sum_{ik}\Sigma_{ik}\mathbb E\partial_{ik}G(V_t)$. La fórmula se aplica a matrices singulares representando $Z$ como imagen lineal de normales independientes. Con $Z$ fijo aplico (G) a $\phi_i(w)=\partial_iG(\sqrt t w+\sqrt{1-t}Z)$ en la contribución de $W$. La parte principal se cancela. Tras sumar en $i$, quedan los costos $C_1(G),C_2(G),C_3(G)$ multiplicados por $1/(2\sqrt t),1/2,\sqrt t/2$ respectivamente y por $C_A e^{-d_A L_n}$. Todos los factores temporales son integrables. Así
$$
 |\mathbb E G(W)-\mathbb E G(Z)|
                    \le C_A e^{-d_A L_n}\sum_{i=1}^3 C_i(G).
$$

Para el perfil linealmente interpolado $B_n^r(x_k/n)=W_k$ uso una malla de $O_A(P)$ nodos apropiados de paso $\le2/P$ en el compacto ampliado, $P=\lceil e^{\omega L_n}\rceil$. Abarco $[-A,A]$ por fuera e incluyo el cero. El costo de interpolación esperado es $O_A(P^{-1/4})$ en ambas leyes por el encadenamiento diádico de 16.63–68 y la cota análoga gaussiana. Los tests acotados por uno con constante Lipschitz uno para la norma supremo conservan esta propiedad al componer con la interpolación. La convolución con el producto de densidades suaves de soporte $[-P^{-1/2},P^{-1/2}]$ cuesta $P^{-1/2}$ en norma uniforme y acota cada derivada de orden $j\le3$ por $C_j P^{(j-1)/2}$. Se deja una derivada como cociente incremental y se derivan $j-1$ veces las densidades, con las mismas potencias si se repiten coordenadas. Al sumar las tuplas, el costo máximo tiene orden $P^4$. Se elige $4\omega<d_A/2$. Resulta
$$
 d_{\rm BL}\left(\mathcal L(B_n^r),
                  \mathcal L(\sqrt{\chi(r)}\,\mathcal B)\right)
                 \le C_A e^{-d_A' L_n}
$$
en $[-A,A]$, donde $\mathcal B$ es un browniano bilateral estándar anclado en cero. Esto da (IB) para cada sucesión interior $r_n\to r$ por el módulo de $\chi$, el ajuste en compactos y la unicidad de las restricciones límite. Pasan los momentos de los funcionales continuos de crecimiento polinómico en cualquier compacto fijo por (Difusivo).

## 11. El paso de la varianza a la segunda derivada de la forma

### Elegir bien el tiempo, el sitio y la escala del precio

En 54.7–35 tomo $B=\sqrt n$, $H=1/B$, $t=n/w_H(r)$, $m=\lfloor ct\rfloor$, $r_z=r+Hz$ para $|z|\le1$. El tiempo y el sitio se fijan con $r$ y **se mantienen al variar $z$**. Pongo
$$
 A_i=\frac{H_{0,t}(i,m)+r(m-i)-t v(r)}{B},\qquad
 Q(z)=\frac{v(r_z)-v(r)-cHz}{H w_H(r)} .
$$
Con entrada de equilibrio de precio $r_z$ anclada en cero e independiente de los relojes de la losa,
$$
 X(z)=\max_i \{A_i+B_n^{r_z}(i/n)-zi/n\}
      =\frac{h_m^{r_z}(t)+rm-tv(r)}B .
$$
Como $\mathbb E h_m^{r_z}(t)=t v(r_z)-r_z m$, se obtiene
$$
 Q(z)=\mathbb E X(z)+z(m-ct)/n .
$$
Por monotonía de $v'$ y el tamaño de $w_H$, $0\le Q(z)\le1$, $|m-tv'(r_z)|\le n+1$. Por comparación de centros en (Reloj), $B_t(r_z)\asymp B$. El tránsito hacia $m$ con precio $r_z$ y la diferencia inicial centrada hasta $m-\lfloor v'(r_z)t\rfloor$ se controlan por 22.47–52 y 16.3–9. Así $\sup_{|z|\le1}\|X(z)\|_p\le C_p$ para cada orden. Por el confinamiento de 22.52 la probabilidad de algún maximizador en $|i|>nL$ es $\le C_p L^{-p}$ para $L$ grande, uniformemente en cada $z$. No se toma un supremo aleatorio que requiera acoplar toda la familia de entradas.

### Una mezcla sin cota inferior previa

Escribo $L=\lceil e^{\alpha_0 L_n}\rceil$ con $\alpha_0>0$ pequeño. Defino
$$
 F(Z)=\max\left(-L,\max_{|i|\le nL}\{A_i+Z(i/n)\}\right),
 \qquad f(z)=\mathbb E F(\sqrt{\chi(r)}\,\mathcal B-z\,\cdot).
$$
El recorte inferior conserva un valor real aun si todos los caminos de la ventana fueran inviables. Con la entrada original, la pérdida media de este recorte y de la restricción espacial es a lo sumo $C_p L^{-p}$ a todo orden por el cálculo precedente y Cauchy–Schwarz, elevando el orden de partida. La parte positiva del máximo libre de los $A_i$ tiene momentos por (Exceso-total), 25.3–9, con la celda de salida prescrita.

Condiciono en los relojes de la semilla y uso el test en el compacto fijo $[-1,1]$
$$
 U\longmapsto F(\sqrt L\,U(\cdot/L)-z\,\cdot)-F(-z\,\cdot).
$$
Su constante de Lipschitz es $\le\sqrt L$ y su módulo $\le\sqrt L\|U\|_\infty$. Por $L$ entero, $B_n^{r_z}(y)=\sqrt L B_{nL}^{r_z}(y/L)$ como perfiles interpolados en la misma entrada. El browniano tiene la misma relación en ley. Truncar el test entre $\pm L^2$ y retirarlo cuesta $C_p L^{-p}$ por los momentos en el compacto fijo. El costo de comparar el test truncado es $\le C L^2e^{-d_1 L_{nL}}$ por §10. La resta de $F(-z\,\cdot)$ permite un costo independiente de la semilla. El cambio de $\sqrt{\chi(r_z)}$ a $\sqrt{\chi(r)}$ con el mismo browniano cuesta $\le C\sqrt L e^{-d_2 L_n}$ por el piso y el módulo de $\chi$. Sumando el redondeo de $m$,
$$
 \sup_{|z|\le1}|Q(z)-f(z)|
 \le C_pL^{-p}+C L^2e^{-d_1 L_n}
             +C'\sqrt L e^{-d_2L_n}+1/n
 \le C_{\alpha_0}e^{-d_*L_n}.
$$
Primero se fija $0<d_*<\min(d_1,d_2)/2$, después $0<\alpha_0<d_*/4$ y finalmente $p>d_*/\alpha_0$. En particular $d_*$ se mantiene al reducir $\alpha_0$ en 55.

Con $Z=\sqrt{\chi(r)}\,\mathcal B$, defino $N_0=(Z(L)-Z(-L))/(2L)$ y $V=2L/\chi(r)$. Por las dos ramas independientes $\operatorname{Var}N_0=1/V$, $\operatorname{Cov}(Z(y),N_0)=y/V$ para ambos signos de $y$. Por tanto $Z_0(y)=Z(y)-yN_0$ es independiente de $N_0$ como perfil continuo. La función $\phi(z)=\mathbb E F(Z_0-z\,\cdot)$ es convexa y $L$-Lipschitz en toda la recta, pues se promedian máximos de funciones afines con pendientes en $[-L,L]$. Su segunda derivada en distribuciones es una medida positiva $\mu$ de masa $\le2L$. El promedio sobre $N_0$ da
$$
 f''(z)=\int G_V(z-u)\,\mu(du),\qquad
 G_V(x)=\sqrt{V/(2\pi)}\,e^{-V x^2/2}.
$$
Para $0<z_0\le L^{-2}$, $|z|\le z_0$, $|u|\le L$, el logaritmo del cociente de los núcleos con centro $z$ y cero se acota en módulo por $C L^2z_0$ porque $V\asymp L$. La parte $|u|>L$ cuesta a lo sumo $C L^{3/2}e^{-d L^3}$. Al integrar con la medida positiva queda
$$
 \sup_{|z|\le z_0}|f''(z)-f''(0)|
            \le C L^2 z_0 f''(0)+C'e^{-d'L^3}.
$$
Ésta es la estimación relativa de 54.76–108. Una cota uniforme puramente absoluta de la oscilación de $f''$ podría seguir excediendo la señal que se intenta medir.

### Qué impide perder la positividad al tomar logaritmos

Denoto $D_s^2 v(r)=(v(r+s)+v(r-s)-2v(r))/s^2$. Para $0<z\le1$, por 22.5–11 y la integral de $w_u(r)$ desde cero a $Hz$,
$$
 A_z=D_z^2Q(0)=\frac{H}{w_H(r)}D_{Hz}^2v(r)
    \asymp\frac{w_{Hz}(r)}{z w_H(r)}
    \ge d z^{\beta_{\rm rad}-1}.
$$
Aquí $\beta_{\rm rad}>1$ es el exponente superior de (Radios). La comparación inferior de la integral sólo utiliza el intervalo $[Hz/2,Hz]$. No se ha identificado $w_H(r)$ con $H$.

Para $h\downarrow0$ defino $R^*=(\log(1/h))^{1/5}$ y
$$
 0<b_*< \frac{d_*}{2(\beta_{\rm rad}+1)},\qquad
 n=\lfloor h^{-2}e^{-2b_*R^*}\rfloor,\qquad z_0=h\sqrt n.
$$
Así $R^*\le L_n\le2R^*$ para $h$ suficientemente pequeño y $z_0\asymp e^{-b_*R^*}$. Elijo $\alpha_0<\min(d_*/4,b_*/8)$, de modo que $L^2z_0\le C e^{-b_*R^*/2}$ y $z_0\le L^{-2}$. Uso la misma $f$ para todos los $z$ en $[z_0/2,z_0]$. Por la fórmula de la segunda diferencia como promedio triangular de la derivada segunda y los errores anteriores, con $D_*=f''(0)\ge0$,
$$
 |A_z-D_*|\le4 C_{\alpha_0}z^{-2}e^{-d_*L_n}
                   +C'e^{-d'L^3}+C L^2 z_0 D_* .
$$
Dividir los dos primeros términos por **$A_z$** da para el primero el costo $C e^{[-d_*+(\beta_{\rm rad}+1)b_*]R^*}$ y para el segundo otro menor. Por consiguiente $|A_z-D_*|\le\eta_h(A_z+D_*)$, con $\eta_h\le C e^{-dR^*}$. Como $A_z>0$, para $\eta_h<1/2$ se sigue que $D_*>0$ y
$$
 \frac{1-\eta_h}{1+\eta_h}\le A_z/D_*
                         \le\frac{1+\eta_h}{1-\eta_h}.
$$
Al comparar con $z_0$ el factor $H/w_H(r)$ es exactamente común, y $H z_0=h$. Queda
$$
 \sup_{r\in K,\ h/2\le s\le h}
       |\log D_s^2v(r)-\log D_h^2v(r)|
              \le C e^{-d(\log(1/h))^{1/5}}.
$$

Por estricta convexidad de $v$ el logaritmo en un paso fijo pequeño es continuo y acotado en el compacto. La suma de los errores diádicos desde $h$ es $\le C'e^{-(d/2)R^*}$ separando medio exponente para la serie. Se interpola entre dos pasos diádicos por la misma estimación. Se obtienen cocientes uniformemente convergentes a una función continua $\lambda_*(r)$ estrictamente positiva y acotada superior e inferiormente en cada compacto interior. Para $x<y$ interiores, $s=(y-x)/m$,
$$
 s\sum_{i=1}^{m-1}D_s^2v(x+is)
 =\frac{v(y)-v(y-s)}s-\frac{v(x+s)-v(x)}s.
$$
La convergencia uniforme y las derivadas primeras ya existentes dan $\int_x^y\lambda_*=v'(y)-v'(x)$. Así $v\in C^2(I)$ con $v''=\lambda_*>0$. Por las funciones inversas $G''(v'(r))=-1/v''(r)$. Al tomar el intervalo compacto que envuelve $K$, la integración da las dos cotas de secantes de (CU), como en 55.43–71. Sólo después de este punto uso (CU) para comparar $D_h^2v(r)$ y $D_h^2v(s)$ a costo $2C_K|r-s|/h$. Con $h=\sqrt{|r-s|}$ y los errores de convergencia de los cocientes queda el módulo de Dini enunciado en 55.74–83. La misma conclusión para $G''$ sigue del piso de $v''$ y de las dos cotas locales de Lipschitz para $v'$ y su inversa.

## 12. Balance para una comprobación humana

Los controles que más fácilmente cambiarían de sentido en otra redacción son los siguientes.

| Tramo revisado | Inferencia que fallaría | Razón por la que funciona la versión revisada |
|---|---|---|
| 44.88–121 | Multiplicar probabilidades de éxito bajo el sesgo de área | Se prueban frecuencias en coronas ordinarias, se distribuye el costo condicional según la profundidad de la corona y se traslada sólo lo que no cambia con la palabra. |
| 45.47–98 y 48.4–17 | Confiar en proximidad de ganadores o en continuidad de los premios con extremos fijados en una losa de duración ínfima | Se deja libre una punta en el tramo corto, se usa módulo en un prefijo largo y se intercambia por cobros exactos de las losas que lo rodean. |
| 46.59–70 y 47.10–27 | Estimar a posteriori un evento elegido mirando el mismo sorteo | Se enumeran todos los pedidos antes de las pruebas exteriores y se renuevan las losas breves incluso en el fallo de la referencia. |
| 49.55–94 | Usar un costo de Poisson ordinario para la hija marcada | Se refuerza la prueba en la llegada, se transportan las listas de cobros y se cuentan los niveles con un solo evento de llegada. |
| 50.19–33 | Identificar el dato de una separación con un dato muestreado por área | La submedida sin normalizar está dominada por cada marginal después de dividir por $2\max(m_1,m_2)$. |
| 50.45–79 | Condicionar en el fracaso o en las buenas frecuencias futuras y conservar las leyes marginales originales | Se integra el indicador de cada paso, se demuestra la ley de la lista completada y se descartan las restricciones al acotar el costo del error después de completar la ley. |
| 51.12–52 y 52.23–82 | Quitar directamente el sesgo o tratar la etiqueta como constante punto por punto | Se usa (Promedio) contra el test exterior, se aplica (Unidad) y se conserva el término del ancla en la identidad gaussiana. |
| 54.38–108 y 55.4–38 | Dividir un error absoluto por una curvatura posiblemente arbitrariamente pequeña | Se usa el piso de los cocientes en la escala propia y la positividad de la mezcla antes de tomar logaritmos. |

La cadena lógica que comprobé parte de las estimaciones previas de escala propia, las identidades del área y la frecuencia de cambio de destino. Pasa por el empalme, la conservación de los marginales con punto, las identidades contra tests de la ley ordinaria y la integración por partes cuantitativa. Sólo después de identificar la varianza y el perfil browniano se regulariza la segunda diferencia de la forma. No utilicé la presión cúbica, la identificación del paisaje ni secantes de (CU) en este recorrido.

## 13. Fuentes y corte de verificación

Los originales 44–55 se revisaron por completo. Los anteriores se leen en el alcance necesario para los pasos indicados. En particular 32, 35–36, 38 y 40 delimitan los insumos de preparación de 39 y 41–43. La variante 04_caras no interviene. Las dos últimas filas corresponden al contraste de los átomos con resultados previos después del cálculo independiente. La hora indicada es la última modificación del archivo en Santiago, UTC−03. Se recalculó SHA-256 sobre los bytes, con comprobación de concordancia frente al catálogo de versiones.

| Fuente | Versión | Última modificación | SHA-256 |
|---|---|---|---|
| [44_datos.md](../prueba/44_datos.md) | N129 | 2026-12-14 22:08:29 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| [45_sustitucion.md](../prueba/45_sustitucion.md) | N131 | 2026-12-14 22:12:13 | `e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d` |
| [46_conectores.md](../prueba/46_conectores.md) | N133 | 2026-12-14 22:15:16 | `56a738f6d3dae2844efdcfa7eef9c36cdabf96e7ffd69320cfa3256d75d3c5f2` |
| [47_hileras.md](../prueba/47_hileras.md) | N134 | 2026-12-14 22:16:16 | `fb2469c572d3d46228a27c75de17a7ad7f8e6ccf04efb7ca584673eebc56973b` |
| [48_empalme.md](../prueba/48_empalme.md) | N135 | 2026-12-14 22:16:43 | `e671d5d1fe6297008f62c0a82cf97a4945c1433e7e96a033718e65d6b46cdcb7` |
| [49_masas.md](../prueba/49_masas.md) | N199 | 2026-12-15 00:08:28 | `cdde76311dd53ed211c062c50a3ca3278118e1f70a868d8f5d4877a747e8aa16` |
| [50_acoplar.md](../prueba/50_acoplar.md) | N148 | 2026-12-14 22:32:02 | `c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7` |
| [51_factorizar.md](../prueba/51_factorizar.md) | N143 | 2026-12-14 22:26:10 | `f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b` |
| [52_abrir.md](../prueba/52_abrir.md) | N240 | 2026-12-15 01:01:04 | `b3626567b95cd8b04b28c4ac01cbd20ce83b3ebe32358d824353cc35b495ba9e` |
| [53_browniano.md](../prueba/53_browniano.md) | N241 | 2026-12-15 01:09:01 | `e844e540da3eb6b29d5d7192086c9dc87d614e892a2d669f0001f89542b13726` |
| [54_curvatura.md](../prueba/54_curvatura.md) | N149 | 2026-12-14 22:34:49 | `0b4bcebb8463b280fb5f0c2c672e8ba449d8e81abb858033cfffd61bc5e3a5e7` |
| [55_cocientes.md](../prueba/55_cocientes.md) | N151 | 2026-12-14 22:39:09 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| [01_modelo.md](../prueba/01_modelo.md) | N017 | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [03_equilibrio.md](../prueba/03_equilibrio.md) | N019 | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [04_listas.md](../prueba/04_listas.md) | N029 | 2026-12-14 18:50:29 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| [06_velocidad.md](../prueba/06_velocidad.md) | N173 | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [07_encaje.md](../prueba/07_encaje.md) | N031 | 2026-12-14 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| [08_umbral.md](../prueba/08_umbral.md) | N033 | 2026-12-14 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| [09_intercambio.md](../prueba/09_intercambio.md) | N036 | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| [10_ruido.md](../prueba/10_ruido.md) | N037 | 2026-12-14 19:05:08 | `b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba` |
| [14_testigos.md](../prueba/14_testigos.md) | N053 | 2026-12-14 19:27:32 | `32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31` |
| [15_aristas.md](../prueba/15_aristas.md) | N058 | 2026-12-14 19:32:24 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| [16_difusivo.md](../prueba/16_difusivo.md) | N055 | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| [17_contactos.md](../prueba/17_contactos.md) | N059 | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| [22_escalas.md](../prueba/22_escalas.md) | N068 | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| [23_puentes.md](../prueba/23_puentes.md) | N076 | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| [24_tramos.md](../prueba/24_tramos.md) | N071 | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| [25_excesos.md](../prueba/25_excesos.md) | N078 | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| [26_cuatro.md](../prueba/26_cuatro.md) | N181 | 2026-12-14 23:35:59 | `e0820c710d43634e6716f08f8dbe462d9742ec22f23a66d3beee89ce21dda3e8` |
| [28_mezcla.md](../prueba/28_mezcla.md) | N082 | 2026-12-14 21:00:53 | `820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7` |
| [29_ventanas.md](../prueba/29_ventanas.md) | N239 | 2026-12-15 01:01:03 | `586c2bdbb31fa5e784896e4821c69d3d7139b1257d5dffab0931f703c05807a6` |
| [32_derecha.md](../prueba/32_derecha.md) | N092 | 2026-12-14 21:18:07 | `cebbca950e542dcb7bff46ada2d2c78e7fc7d38ab105af7a4bbcf4b228744bb9` |
| [33_ramas.md](../prueba/33_ramas.md) | N107 | 2026-12-14 21:39:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| [34_palabra.md](../prueba/34_palabra.md) | N111 | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| [35_franja.md](../prueba/35_franja.md) | N185 | 2026-12-14 23:41:47 | `3440e048b03e43c3b53b6c2ad1daa90753aa36f189655133bb22ca829961047d` |
| [36_estabilidad.md](../prueba/36_estabilidad.md) | N187 | 2026-12-14 23:41:47 | `ffd3e066dd1d3169f2bc90c279617d28d1ec97c1d732ccc62f90dd41b26decd6` |
| [37_borrar.md](../prueba/37_borrar.md) | N116 | 2026-12-14 21:46:18 | `f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b` |
| [38_relleno.md](../prueba/38_relleno.md) | N119 | 2026-12-14 21:52:10 | `6e75dfbf408a2af266dc81706338544a992492363928588d3bb0f439a7f325dc` |
| [39_premios.md](../prueba/39_premios.md) | N125 | 2026-12-14 21:58:39 | `9fd6dc7502382f2aef056436c35d594eb9e71b94fb06e3d3294b36aac0695862` |
| [40_pasado.md](../prueba/40_pasado.md) | N121 | 2026-12-14 21:56:09 | `c514ad9164977e020ecea2a1f685bc4d6a2e3ae7edbc3d6922003e5e20583c19` |
| [41_coronas.md](../prueba/41_coronas.md) | N122 | 2026-12-14 21:57:42 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| [42_cambio.md](../prueba/42_cambio.md) | N126 | 2026-12-14 22:00:49 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| [43_recuperar.md](../prueba/43_recuperar.md) | N128 | 2026-12-14 22:04:55 | `7c0974aa6037936780e10124a2ed88c67db18ee6dfd209f14cc50216302b6384` |
| [integral_factorizar.md](../lecturas/integral_factorizar.md) | N195 | 2026-12-15 00:02:59 | `0868097f2fb702d4b7ba3d719c50dd310e7715c40f90496c58a693d6d640ce6c` |
| [soporte.md](../alternativas/soporte.md) | N249 | 2026-12-15 01:29:02 | `6f049e30f8296d14602b4550fd8f9fd11289797c80b469769d4ab9a6e28a14da` |
