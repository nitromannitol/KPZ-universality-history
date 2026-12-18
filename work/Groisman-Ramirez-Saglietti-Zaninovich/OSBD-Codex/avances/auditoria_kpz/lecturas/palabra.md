# Segunda lectura de la palabra y de la contracción

Revisión independiente de N103 y N104, 2026-12-14 21:40:59 -0300 (America/Santiago). Reconstrucción directa sin recurrir a otros dictámenes. Concedo los lemas indicados al pie dentro de sus hipótesis, en particular (Orígenes). Durante la lectura N098 pasó a N107. Verifiqué también en la nueva versión el enunciado y la propiedad de los prefijos que uso.

**Veredicto.** Se verifican (Sesgo), (Palabra), (Zona), (Contraer) y la zona mejorada, sin (CU), uniformemente en $n\ge1$ y localmente en la pendiente $r$, con $c=v'(r)$. El ensayo ordinario $A$ debe ser uno solo para todos los puntos marcados. Los tiempos de inserción se sortean de nuevo, condicionalmente también a todo auxiliar conservado. Conviene explicitar esto último en N103, líneas 29 y 38, y N104, línea 15. Al final doy una refutación de la lectura más amplia.

## Fondo, causalidad y separación

En N103, líneas 3–13, se usa la medida de conteo en $i$, Lebesgue en $u<0$ y ley estacionaria ordinaria de los relojes antes de modificar nada. Por (Mitad), $0\le B_{0n}\le 2I$ y $B_{0n}$ se anula en $I=0$. Por (Masas), al integrar $Z_*$ bajo $I\,d\lambda/M_n$ queda exactamente $j/(2M_n)$. El factor $1/M_n$ es a lo sumo dos porque $j\ge1$.

Para las líneas 17–19 fijo primero una pendiente. Sea $Y$ el indicador en un gradiente de un valor entero dado a tiempo racional $q$. Condicionando en los relojes de $(q-T,q]$, dos entradas independientes de ley $\mu_r$ y el futuro común de esa losa producen copias condicionalmente iid de $Y$. Dos veces la esperanza de la varianza condicional es la probabilidad de que los indicadores difieran. Por (Olvido) tiende a cero. Las proyecciones de $Y$ en esos relojes convergen a $Y$ en segunda norma. Con todos los racionales, filas y valores a la vez se obtienen perfiles compatibles. Por (Caminos) y dependencia finita, evolucionarlos desde cortes racionales anteriores define ambas caras de cada marca y todos los tiempos intermedios. No se requiere un conjunto de probabilidad uno común a pendientes no numerables.

En cada corte el camino inferior maximiza hacia el destino con los precios de equilibrio de ese corte. Si otro ganador pasara más abajo, anexándole un prefijo óptimo y tomando el mínimo puntual con el elegido se contradiría la elección inferior. El mínimo es óptimo por conservación de la suma de cobros con el máximo, incluidas ambas caras de las marcas. El cono finito basta para usar este argumento con entrada de soporte infinito. Así se conservan los sufijos al alargar el horizonte hacia el pasado. Por sustitución, los prefijos de dos elegidos que se encuentran coinciden hasta ese encuentro. La probabilidad de no haberse encontrado a edad entera $T$ está acotada por $C\min(1,n/R_T)$, que tiende a cero. En el tramo finito desde un encuentro hasta cero existe una última cara común. El único modo de separarse por orden y saltos unitarios es que el elegido hacia $n$ avance en una marca de $b+1$ mientras el de cero queda en $b$. Un segundo encuentro contradiría la propiedad de los prefijos.

## Comprobación de la palabra, incluidos empates

N103, líneas 23–33. Escribo $a=i+1$. El área positiva implica $X_0>0$ y $d_n>d_0\ge0$, de donde $1+b_i'>b_a'\ge1+b_a$. La segunda letra toma a $i$ estrictamente. Las $d_0$ letras finales toman a $i$ porque $b_i'>b_{i-1}$ y la izquierda permanece fija. Sólo las filas $i,a$ cambiaron en el corte. Los puntajes hacia $z=0,n$ desde esas filas son
$$
         L_z+d_0,\qquad R_z,
         \qquad L_z=b_i'+P_i^z,\quad R_z=1+b_i'+P_a^z.
$$
Las demás opciones son a lo sumo $h_z^a\le H_z$. Hacia cero, $L_0=H_0>h_0^a$ y $R_0\le H_0+d_0$. Esto incluye $d_0=0$, la posibilidad $P_a^0=-\infty$ y el empate exacto. La opción inferior ganadora es $i$. Hacia $n$, $R_n=H_n+d_n>H_n+d_0\ge L_n+d_0$, también si $P_i^n=-\infty$. Se elige $a$ estrictamente. Retrocediendo desde el corte, ambos tienen fila $i$ inmediatamente antes de la segunda letra. Aquí se usan premios con $-\infty$ cuando falla el acceso. Aplicar el piso $H^+$ en esta comparación sería incorrecto.

## Inversión de la operación

N103, líneas 38–51. Se paga $m_i>l$ por (Contacto), absorbiendo $I\le m_i^2$ con un exponente menor. En el resto la condición necesaria es $J_i\cap\{D_i\le l\}$ en el sentido de N058. La probabilidad del fallo de vacío, condicional en la historia hasta $u-1$ y los relojes desde $u$, es $1-e^{-4\tau}\le4\tau$. Se aplica (Consulta) con duración uno y (Aristas), a horizonte finito uniforme, y se paga $Cl^2w(l)\sqrt\tau$. Este paso evita condicionar el vacío en la presencia de contacto.

En el éxito se divide por largo $h=d_0+2$, entre $2$ y $l+2$. Condicionados el fondo, el punto y los auxiliares, la densidad en el símplex ordenado es $h!/\tau^h$. Al iterar (Inserción) se suman tuplas de marcas distintas, incluso en la fila repetida. La restricción de orden deja una sola enumeración por sublista. En cada ambiente de llegada admisible deben cumplirse simultáneamente

- $i=b$, con $s$ la segunda marca de la lista,
- $u\in(s,s+\tau)\cap(-\infty,0)$,
- la lista borrada consta de **todas** las marcas de las cuatro filas en $(u-\tau,u)$.

Por tanto, para $u$ y $h$ fijos, la multiplicidad sumada sobre $i$ es a lo sumo uno. Aun sumando en $h$ antes de integrar no puede haber dos largos para un mismo $u$. Reteniendo la suma exterior más holgada del texto, el aporte en el éxito es a lo sumo
$$
 C l^2 \sum_{h=2}^{l+2}\frac{h!}{\tau^h}\,
          \min(t,\tau)\,\mathbb P(A),
$$
con $t=\infty$ sin restricción y con $u\in(-t,0)$ en la versión restringida. Esto da las dos cotas declaradas. Para justificar la separación como función de la llegada se puede comenzar en $u\ge-N$, anclar en $-N-2$ y acotar las filas de las inserciones. La entrada en el ancla depende sólo del pasado intacto. Las identidades casi seguras valen en la llegada por Mecke, pues un nulo ordinario sigue siendo nulo al sumarle sus tuplas. Se retiran los cortes por Tonelli y monotonía. No se aplica (Orígenes) al ambiente sesgado.

## Antigüedades y posición

N103, líneas 55–71. Todas las probabilidades en esta cuenta corresponden al ambiente ordinario de llegada. Por (Reloj), $R_{T_n}\asymp n$, $T_n\ge1$ y $n\ge dT_n^{2\theta}$, también con la convención para $n$ pequeño.

1. Si $-u>LT_n$, a edad $LT_n$ los elegidos tienen orígenes distintos. El costo es $O(L^{-2\theta})$.
2. Si $-u\le LT_n$ y $|i-cu|>Ln$, se tiene $-s<2LT_n$ y $|b-cs|>Ln/2$. El camino hacia cero a horizonte $2LT_n$ se desvía al menos esa cantidad. El cociente con $R_{2LT_n}$ domina $dL^{1-2\Theta}$. (Tránsito-propio) a orden suficientemente alto permite toda potencia inversa prescrita.
3. Para $-u<t=T_n/L$ con $t\ge1$, a edad $2t$ hay origen común. Al menos un desvío es $\ge n/2$ y $R_{2t}\le CnL^{-2\theta}$, con la misma conclusión.
4. Para $t<1$ hay origen común a edad $t+\tau$. Debe ser $\le0$, por lo que el alcance desde $n$ es $\ge n$. Su ley de Poisson da la cota $(t+\tau)/n$ por Markov. Con la longitud de integración anterior queda
$$
 \frac{(t+\tau)\min(t,\tau)}{n}\le \frac{2t}{n}
 \le C\frac{T_n^{1-2\theta}}L\le C L^{-2\theta}.
$$
Esto controla incluso $n=1$ y $L\to\infty$. En la versión contraída basta igualmente $\min(1,t)$ ya que $\tau=1/2$.

En conjunto, el costo ordinario tras contar la longitud y antes de la densidad es $O(L^{-2\theta})$. Con $l=\lceil a\sqrt{\log L}\rceil$, $\tau=e^{-l}$, la densidad cuesta $\exp(l^2+O(l\log(2+l)))$. Basta $a^2<2\theta$. El error de vacío acaba siendo $O(e^{-l/4})$ porque $(\log(2+l))^{100}=o(l)$. Se absorben los $L$ acotados. Con $L=n^\epsilon$ la cota vence toda potencia inversa de $\log n$.

## Dos raíces para la contracción

N104, líneas 7–21. La unión de antecesoras usa cadenas de saltos de módulo a lo sumo uno, con el último paso hacia una de las dos raíces. Contiene las cuatro filas de la última unidad. Por unión de las dos cotas de N036, condicionalmente al exterior temporal, $\mathbb P(K>l/2)\le Ce^{-cl}$. Se usa (Consulta) como para el vacío, pagando $Cl^2w(l)e^{-cl/2}$ al modificar la constante $c$. Con la cola de $m_i$ resulta la primera estimación.

Para $i,u$ fijos hay una comprobación directa de la inyectividad. Dos marcas movidas mantienen su orden. Una marca inmóvil de fila igual o vecina a una movida en la unidad tiene que ser posterior, pues de ser anterior pertenecería a la lista. Al adelantar la movida ese orden se conserva. Así permanecen todas las relaciones de precedencia que definen las cadenas hacia cualquiera de las dos raíces. La misma exploración en la imagen recupera el conjunto exacto. El inverso duplica las distancias desde $u-1$ en ese conjunto. Además cada actualización sigue leyendo los mismos dos últimos valores de sus filas de entrada, o los del comienzo de la unidad. Esto preserva las alturas en $u$, por inducción en cada cono finito, y por tanto $m_i,d_0,I$.

Para detectar $K>l$ alcanza descubrir $l+1$ marcas por cadenas desde las raíces. Cada paso se aleja a lo sumo una fila, luego la banda de la línea 13 basta. Dado el exterior de la caja y los conteos interiores, la ley de tiempos ordenados por fila es constante. Se parte en piezas según las marcas movidas y los órdenes. Cada jacobiano es $2^{-K}$, y las imágenes de las piezas son disjuntas salvo fronteras nulas por el inverso anterior. La medida restringida al éxito queda dominada por $2^l$ veces la ley ordinaria. No se divide por la probabilidad de éxito.

En el fondo contraído la última media unidad de las cuatro filas está vacía. Primero se transporta el evento con su inverso para cada $i,u$ fijo, luego se aplica Mecke. En la llegada se borra la lista única antes de deshacer la contracción. Deshacerla en la configuración que todavía contiene la palabra podría cambiar las antecesoras. Resulta el factor $C2^l(1+l)^3(2(l+2))^{l+2}$ de N104. El logaritmo es $l\log l+O(l)$. En líneas 25–30, con $l=\lfloor a\log L/\log\log L\rfloor$ vale $(a+o(1))\log L$, de modo que $0<a<2\theta$ da la zona mejorada. Para costo ordinario $O(L^{-p})$ basta $a<p$. El argumento exige la implicación después de ambas operaciones. La preservación de sucesos exteriores por sí sola no permite conservar el orden de tiempos en otras observaciones dentro de la unidad.

## Precisión sobre los auxiliares

La independencia de N103, línea 38, debe incluir la aleatoriedad fresca de la inserción. Para ver el riesgo de una lectura más débil, supongamos que se conserva como auxiliar la misma secuencia de uniformes usada para construir la lista. Sea $A$ el evento de que dos marcas de los relojes tengan diferencia de tiempos igual a $\tau$ por la diferencia entre los dos primeros estadísticos de orden de algún prefijo finito de esa secuencia. Condicionalmente al auxiliar, en la ley ordinaria es un suceso nulo por continuidad y unión numerable. En la llegada ocurre siempre que se agrega la palabra. Con $E$ seguro y $l\to\infty$, $\tau=e^{-l}$ en N103 o $\tau=1/2$ en N104, las desigualdades darían un absurdo. Basta sortear los tiempos independientemente de todo auxiliar conservado, como permite el ensayo propuesto. Ninguna aplicación a la zona requiere auxiliares.

## Versiones leídas

Líneas usadas en la revisión y huellas calculadas sobre los archivos del disco, contrastadas con [VERSIONES.tsv](../VERSIONES.tsv). Las fechas de versión están en hora local. N106 conserva la primera versión N098.

| Versión | Archivo | Líneas | Fecha | SHA256 |
|---|---|---|---|---|
| N103 | [prueba/34_palabra.md](../prueba/34_palabra.md) | 1–71 | 2026-12-14T21:36:29-03:00 | `8a77d0d7837560de702fc7b5e2a2dc6d631817029dcf98ddc2bf5a612e2e37aa` |
| N104 | [alternativas/contraer.md](../alternativas/contraer.md) | 1–30 | 2026-12-14T21:36:58-03:00 | `0fbae4862bee95fb8888ed7c8671de3ae8d796edb33bb3580c9ae41352d185b5` |
| N017 | [prueba/01_modelo.md](../prueba/01_modelo.md) | 5–22, 111–119 | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [prueba/03_equilibrio.md](../prueba/03_equilibrio.md) | 5–28, 67–69 | 2026-12-14T18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N036 | [prueba/09_intercambio.md](../prueba/09_intercambio.md) | 19–33, 53–58, 96–104 | 2026-12-14T19:04:10-03:00 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N037 | [prueba/10_ruido.md](../prueba/10_ruido.md) | 61–76 | 2026-12-14T19:05:08-03:00 | `b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba` |
| N053 | [prueba/14_testigos.md](../prueba/14_testigos.md) | 5–30 | 2026-12-14T19:27:32-03:00 | `32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31` |
| N058 | [prueba/15_aristas.md](../prueba/15_aristas.md) | 3–19, 171–186 | 2026-12-14T19:32:24-03:00 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N059 | [prueba/17_contactos.md](../prueba/17_contactos.md) | 3–18, 73–105 | 2026-12-14T20:30:07-03:00 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N068 | [prueba/22_escalas.md](../prueba/22_escalas.md) | 29–52 | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N106 | [revisadas/33_ramas_v1.md](../revisadas/33_ramas_v1.md) | 42–46, 62–75 | 2026-12-14T21:31:57-03:00 | `023e6156988263b03328b879c8fd8825830dd5fa67d4fbd0d8d36a2e94d83be8` |
| N107 | [prueba/33_ramas.md](../prueba/33_ramas.md) | 46–50, 66–79 | 2026-12-14T21:39:00-03:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
