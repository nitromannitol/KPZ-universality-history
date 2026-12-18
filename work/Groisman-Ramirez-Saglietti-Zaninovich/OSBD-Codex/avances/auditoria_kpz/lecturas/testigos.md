# Segunda lectura de las dos bandas y del cambio de medida

14 de diciembre de 2026, Santiago de Chile. Lectura independiente por el agente de revisión de testigos, sin consultar otros dictámenes. El alcance es la deducción desde los enunciados de 01–12, cuya prueba interna no se evalúa aquí.

**Dictamen.** Verificados (Ahorro), (Delgada), (Viaje), (Piso), (Consulta), (Sitio), (Intervalo) y la transferencia final, con la convención de 14, líneas 24–30 y 97 sobre quién elige las consultas. Las cotas son localmente uniformes en la pendiente para sucesiones deterministas. Para listas elegidas por el futuro doy abajo un argumento con duraciones envolventes que evita sacar un peso aleatorio de la integral. No hay uso de (CU), de una tasa en (Desde-recta), ni de la varianza asintótica.

## Versiones

Rutas relativas a `avances/auditoria_kpz/prueba/`. Fecha de todos los archivos 2026-12-14, hora local UTC−03. Las dos versiones examinadas son N048 y N049. Los demás archivos son las premisas usadas.

| Archivo | Hora | SHA-256 |
| --- | --- | --- |
| 13_bandas.md N048 | 19:23:27 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |
| 14_testigos.md N049 | 19:23:27 | `b68a13020370b448b6e17fbd00dc01a16e8e11cdccdee8d57739c0a7196d46a1` |
| 01_modelo.md | 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| 03_equilibrio.md | 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| 05_semilla.md | 18:47:41 | `97d1f8a88caf421aafc15850ac41c9ca46c32a2cab6ce8fa75eec44d342df11c` |
| 06_velocidad.md | 18:54:04 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| 07_encaje.md | 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| 08_umbral.md | 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| 11_momentos.md | 19:09:52 | `0f729054bc455110c8613ef7893c4c0394b6c72ec5e51ad4f34eb17ac961e081` |
| 12_secantes.md | 19:12:29 | `e412e98c7777514d430e1542f05a4691df061e0d2649c51cc628879414a65566` |

## N048. Independencia, ajuste del centro y perturbación

**Líneas 3–38.** Sea $K$ un compacto interior de pendientes y ampliémoslo una vez. Por 06, líneas 3–9 y 198–204, la velocidad queda apartada de cero y uno. A cada $u$ de la lista, incluyendo $s$ aunque sea real, se consultan los desplazamientos $0\le l\le 3u$ del cono de 01, líneas 7–22. El evento de exceso del alcance tiene cola exponencial. Para $m_u=\lfloor cu\rfloor$, el costo de sustituir $uG(m_u/u)$ por $uj-rm_u$ es $O_K(1)$ por 01, líneas 33–39. La semilla de 05, líneas 3–10, con error $u^{2/3}$, excluye también el fallo de acceso. El control de las dos rectas en 01, líneas 93–99, tiene el mismo orden de probabilidad $O_K((1+u)e^{-d u^{1/3}})$. Los incrementos de entrada se toman para toda la lista determinista de $O(s^2)$ pares antes de seleccionar un óptimo. En 11, líneas 100–106, $\sqrt{1+3u}(\log s)^C=o(u^{2/3})$ uniformemente para $u\ge\sqrt s$.

La entrada en $y-l$ relativa a $y-m_u$ tiene término lineal $r(l-m_u)$. La optimalidad del tramo final da $H+rl\ge uj-3u^{2/3}$. Por convexidad y (Velocidad), el resto de la tangente en $z=r\pm u^{-1/8}$ es a lo sumo $|z-r|C e^{-d'\sqrt{\log s}}$ con $d'>0$ local uniforme. Dividir por $|z-r|$ explica $2/3+1/8=19/24$. Tomando $8\kappa<d'$ se obtiene $o(R_s)$ en los cortes, margen que absorbe un paso entre cortes sucesivos y $O(\sqrt s)$ junto al destino por monotonía. La misma cuenta en $s$ localiza el origen de $W_y$.

**Líneas 40–42.** Con $e_l=h_{y-l}(-s)-h_{y-m}(-s)-r(l-m)$, la identidad exacta es
$$
 X_y+js=\max_\pi\{H(\pi)+r\Delta i+e_{\Delta i}\}.
$$
Se tiene $|e_l|\le a_s$ en la banda inicial, ya que $\sqrt{R_s}(\log s)^C=o(a_s)$. El camino de equilibrio suministra la cota inferior para ambos máximos de relojes, y sus ganadores suministran la superior. El piso cero queda inactivo por $j\ge1$ y $|X_y|\le s^{2/3}$. Para $y'=y+\lceil4R_s\rceil$ las diferencias entre los dos $X$ sólo involucran dos incrementos espaciales centrados en las caras. El suceso $|V_y-V_{y'}|>4a_s$ tiene así probabilidad pequeña.

Intenté invalidar la independencia usando una fila que se visita en ambas bandas. Los recintos son disjuntos en espacio y tiempo, aun si coinciden las filas a tiempos diferentes. Cada camino restringido y sus cobros se leen con esas restricciones de Poisson, independientes por incrementos disjuntos. El cono completo que computa $W_y$ no es necesario. Para cualquier mediana $d_s$ se obtiene
$$
 \mathbb P(|V_y-d_s|>4a_s)\le 2\mathbb P(|V_y-V_{y'}|>4a_s)
$$
al cruzar cada cola con la mitad opuesta. Por 01, líneas 9–15, 07, líneas 88–92, y 08, líneas 51–55, las segundas normas crudas son $O(s)$, luego también $|d_s|=O(s)$. En el éxito $|X_y+js-d_s|\le5a_s$. En el fallo la contribución a la primera norma es $o(1)$ por Cauchy–Schwarz. La media de $X_y$ es cero por 03, líneas 12–18 y 67. Esto fija el centro, sin controlar covarianzas entre los perfiles de las dos bandas.

**Líneas 47–53.** Eligiendo el primer certificado en un orden medible de las palabras finitas, el tiempo ocupado determina, condicionalmente al ambiente original, una media de cobros extra al menos $\epsilon\sqrt s/L_s$. Las permanencias reciben esos cobros sin cambiar la trayectoria. La intensidad añadida es sobre una región prescrita de volumen $V\le C_0sL_s$, con segundo momento de la densidad $e^{\lambda^2 V}$. Si $F$ denota el evento de (Delgada) y $U$ la unión de los excesos superiores de $W_y$ de (Ahorro), entonces para $s$ grande
$$
 \tfrac12\mathbb P(F)\le\mathbb P_{\rm aumentada}(U)
 \le e^{C_0/(2L_s)}\mathbb P(U)^{1/2}.
$$
En efecto $\epsilon/(2L_s)-L_s^{-2}>C L_s^{-3}$. La unión y la raíz conservan la pequeñez de 13, línea 3. La hipótesis de región prescrita importa. Una región dibujada a lo largo del ganador después de ver los relojes no tiene esta justificación.

**Líneas 57–75.** Con $t=n/c$, $m=n$, se tiene $Y-Q=X_0$ al trasladar la losa. El costo del fallo en norma $p$ es $O_p(t)\mathbb P(\mathrm{fallo})^{1/(2p)}$, absorbible para cada $p$ fijo. En 03, líneas 133–144, las tangentes al cuadrado centrado dan por monotonía $\|Y\|_2\ge\sqrt{jt}$. En primera norma la cota es $2jt\,\mathbb P(\Pi_j(t)=\lfloor jt\rfloor)$, válida también si $jt$ es entero. Stirling con desplazamiento menor que uno da error relativo $O_K(n^{-1})$. La triangular inversa da ambos pisos, elevando al cuadrado la parte positiva en el primero. Se usa sólo la ley conjunta ordinaria de $Y,Q$.

## N049. Déficit y dependencia del futuro

**Líneas 7–57.** Para cada $u,i$ fijo, denoto por $\mathcal F^+_u$ los relojes posteriores y por $\mathcal F^-_{u-L}$ el pasado de relojes hasta el extremo anterior. El perfil de gradientes en ese extremo está en el pasado por 03, líneas 26–28. Sólo se usan diferencias de alturas, de modo que un ancla posterior no entra en el condicionamiento. Tomamos $0\le\delta\le1$ sin pérdida. Para cada clase de $P$ la condición necesaria de la línea 49 es medible en la reunión de esas dos informaciones. En efecto
$$
 h_i(u)-h_i(u-L)
 \le P+\max_{0\le m\le a}\sum_{l=0}^{m-1}\eta_{i-l}(u-L)
 \le a(1+Y).
$$
El máximo de alturas con los mismos precios $b$ sólo aumenta. En clases posteriores a la primera, (Palabras) con $q=a/2\ge16L$ da $(2\mathrm e L/q)^q\le e^{-d a}$ para la probabilidad condicional de la clase. La intersección con $E$ se estima por el mínimo de sus dos cotas, a lo sumo $\sqrt\delta e^{-d'a}$. No se requiere independencia entre ambos eventos.

Una vez retirada esa probabilidad, la pareja del perfil en $u-L$ y el futuro posterior a $u$ tiene la misma ley que la pareja del perfil en $u$ y dicho futuro. Esto permite usar $A$ y $A_*$ con los **mismos** $J_i,b_{i,k}$, sin comparar el proceso en dos épocas condicionando en $D_i$. Además
$$
 A_*\le \mu(1)\,\mathbb E_{\mu_r}\Phi(|\eta_0|)/w(0)<\infty
$$
por independencia y (Gradiente), incluso al elegir la fila por el futuro. Para $d=a(1+y)$ el incremento de $\log w$ en $[z,z+d]$ es acotado si $d\le\sqrt z$ por la derivada, y en otro caso $2+z+d\le C(2+a)^2(2+y)^2$. En las clases de $Y$ la serie se mayoriza, aparte del factor de $a$, por $\sum_{l\ge1}C\exp(C l^B-c l^{2B})<\infty$. El factor $a$ se absorbe en $\exp(C\log^B(2+a))$, y para $a>a_0$ la cola exponencial domina esta última pérdida. Se obtiene (Consulta) con $A_*$.

**Líneas 60–64.** Para $x$ grande se emplea 07, líneas 93–98, con parámetro $x-C$ para retirar la constante aditiva. Cada ensayo a edad $\ell$ se lee en las últimas $\ell+R$ unidades. La suma de costos después de separar la pérdida en $\ell$ se acota por
$$
 \sum_{l\ge0} C\exp\{C(1+\log x+l)^B-d x 2^{2l/9}\}\le C'e^{-d'x}.
$$
La absorción es uniforme porque $(1+l)^B2^{-2l/9}$ es acotado y $(1+\log x)^B=o(x)$. Con $\ell=0$, la cola integrada desde $x_0$ multiplica $A_*$ por $C\int_{x_0}^\infty e^{-d'x}\Phi'(x)\,dx$, menor que $1/2$ para $x_0$ fijo grande. La parte inferior cuesta $\Phi(x_0)A$. La finitud anterior legitima la absorción y prueba (Consulta) y (Sitio).

**Líneas 68–97.** Tomar una ampliación que contenga $c\pm3\delta$ y una sola constante $C_0$ de 07, líneas 46–65, válida para los tres centros. Para $\delta=s^{-4}$, $\log T\asymp\log^2 s$ y $C_1s\le\delta T/10$ eventualmente. Por 06, líneas 198–204, y 12, líneas 80–85, la diferencia de precios es primero menor que uno y luego $O_K(\delta^{1/3})$. Así $n|r_\pm-r|\le C_K C_1s^{-1/3}$ aun en el extremo superior del rango.

Las identidades $R(c+2\delta-\delta)=z_+$ y $R(c-2\delta+\delta)=z_-$ aseguran igualdad literal de las rectas de duración $T$ tras trasladar las filas y cancelar la constante de altura. En la ley ordinaria, fuera de los fallos de los dos encajes auxiliares,
$$
 S_n^{r_-}\le Y_T^{z_-}(n),\qquad Y_T^{z_+}(n)\le S_n^{r_+}.
$$
Para $U=\sqrt n(\log s)^{C_2}$ sea $F$ la unión de $Y_T^{z_-}(n)<rn-U$ y $Y_T^{z_+}(n)>rn+U$. Entonces $\mathbb P(F)$ se acota por las dos probabilidades de desviación de los equilibrios respecto de sus medias en más de $U/2$, más los costos auxiliares de (Local). Por (Lista) con $C_2$ suficientemente grande se obtiene el exponente $b_1$ pedido, incluso para $n=1$. Sólo $F$ se consulta dentro de la losa de duración $T+\ell$. Las desviaciones de los equilibrios auxiliares pueden depender del pasado remoto y quedan fuera del cambio de medida.

El encaje central cubre el fallo de (Intervalo) por $F$ y los ensayos $E_m$ de (Local). Condicionando en el futuro, los parámetros se fijan y el proceso anterior conserva la ley ordinaria. La inclusión salvo nulo persiste por Tonelli. Tras (Consulta) se paga, aparte de $C A w(z)\exp(C\log^B(2+\ell))$,
$$
 \exp\{C(\log s)^{2B}-\tfrac12(\log s)^{b_1}\}
 +\sum_{m\ge0}C\exp\{C\log^B(2+T_{m+1})-d T_m^{5/12}\}.
$$
Aquí $T_m=T^{(3/2)^m}$, de modo que la serie es $O(\exp(-d'T^{5/12}))$. Basta el $b_1$ de la línea 97. La convergencia cualitativa usada en 07, línea 78, sólo interviene para cada consulta fija en la inclusión salvo nulo.

### Precisión para listas y duraciones reales, líneas 97–104

Las cotas integradas con $A$ no implican una cota condicional con ese mismo $A$ para cada futuro. Para listas con parámetros determinados por el futuro, el siguiente detalle justifica la uniformidad. Sea $q=\log h$, $s_{\min}=\exp(q^{1/C})$, $M=\exp(q^C)$. Usar $z\le M$ y completar cada lista con eventos vacíos hasta $\lceil M\rceil$ pruebas. Para cada índice aplicar (Consulta) a duraciones **deterministas** que cubran todas las duraciones posibles de ese índice. Para $F$ basta $M+T(M)$ y para $E_m$ basta $M+T_{m+1}(M)$. Al condicionar, el futuro fija los datos y resta una losa independiente con la probabilidad ordinaria estimada uniformemente. Para $F$ la pérdida logarítmica es $O(q^{2BC})$ frente a la ganancia $q^{b_1/C}/2$. Para $E_m$ es
$$
 O\big((3/2)^{(m+1)B}q^{2BC}\big)
 \quad\text{frente a}\quad
 d\exp\{d'(3/2)^m q^{2/C}\}.
$$
Esto permite cualquier potencia final fija, también tras pagar $w(M)$ y un número polinómico en $M$ de comparaciones. Las listas con $s$ fijo usan directamente el cálculo anterior. Si se necesitan longitudes variables $n$ se toma el umbral correspondiente a cada $n$ dentro del evento de relojes, con la misma cota uniforme de su probabilidad. No se optimiza la fila usando la losa examinada.

En la línea 104 conviene explicitar **$v=s$ además de los enteros**, tal como en 13, línea 30. Si $s$ no es entero, la monotonía por sí sola no acota el tramo anterior a $-\lfloor s\rfloor$. Basta agregar esa consulta, ya permitida. A cada $v$ se cubren todos los $l\le3v$ y se omiten incrementos de longitud cero. Con escala $s$ en (Intervalo), $\sqrt v(\log s)^{C_2}=o(v^{2/3})$ y $\sqrt{2R_s+2}(\log s)^{C_2}=o(a_s)$. La comparación con $V_y$ funciona porque su estimación de relojes, ya transferida, implica $V_y>0$. Un ganador de $V_y$ da $X_y+js\ge V_y-a_s$, y cualquier óptimo de equilibrio da $X_y+js\le V_y+a_s$ por la localización. La cota de $W_y$ se transfiere directamente. Resulta incluso el margen $O(a_s)$, suficiente para la tolerancia indicada. Estas precisiones cierran la lectura sin una hipótesis cuantitativa adicional.
