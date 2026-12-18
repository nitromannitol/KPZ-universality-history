# Extinción en la tasa del alcance y divergencia del déficit

Condición para el precio extremo y resultado incondicional en todo precio interior. Continuación de [el pulso](pulso.md). Usamos sólo la geometría del capítulo 01, las propiedades del equilibrio de 03, el argumento de masa de [04](../prueba/04_listas.md) y, para identificar el precio extremo, [el frente accesible](critica_colas.md) §§1–5.

## 1. Enunciado

Sea $\xi$ una ley de gradientes de OSBD en la recta, invariante por traslación y por la evolución ordinaria, de primer momento absoluto finito y densidad determinista $r$. Escribimos $j=\mathbb E f(\xi_0)$ y $b=j-r$. Puede tomarse cualquier $\mu_r$ interior y, **si $r_*$ es finito**, el estado superior $U$. Usamos $f(x)=1+x^+$ y $d(x)=1+x^-$. Sea $K^1$ la evolución de [pulso](pulso.md) con transferencia y descarte $J$ a tasa uno, iniciada en la restricción de la muestra de $\xi$ al semieje positivo en un corte ordinario.

- Toda cantidad finita positiva agregada a la coordenada uno se borra por completo en tiempo finito casi seguramente. Vale simultáneamente para todos los tamaños, en particular para $P=f(\xi_0)$.
- Sean $Z_t$ la altura de la pared con esta entrada, $h_0(0)=0$, y $Z_t^\circ$ la altura con semilla sólo en cero, en el mismo ambiente. Entonces
$$
           D_t=Z_t-Z_t^\circ\ \uparrow\ +\infty
                  \quad\text{casi seguramente}.
 \tag{Fuga}
$$
En esta nota la letra $D$ designa el déficit, no el alcance. A tasa uno $Z_t^\circ$ tiene la ley del máximo premio $F_t$ desde el origen más lejano en la exploración hacia atrás. Por tanto si $r_*<\infty$,
$$
                 \int_0^\infty(q-q_u)\,du=\infty ,
 \qquad q=\mathbb E U_0^-,\quad q_u=\mathbb E(U_0^u)^- .
 \tag{No-integrable}
$$
No se afirma en (Fuga) una velocidad de divergencia. La ley de ambiente usada allí es la de la pared común a todas las duraciones. En la recta con destino fijo sólo se transportará una identidad en distribución a cada duración.

## 2. De la masa superviviente a una respuesta de altura

Escribimos $C_t$ para el número de descartes. A tiempo $t$, el valor $Z_t$ en $C_t$ es el máximo con los valores iniciales de $0$ a $C_t$. Es el mismo acoplamiento físico de la pared que en [pulso](pulso.md) §2. Subir en $P$ la altura inicial en cero y dejar fijas las restantes agrega $P$ al primer gradiente. La respuesta final en altura es
$$
        \max(Z_t,Z_t^\circ+P)-Z_t=(P-D_t)^+ .
$$
Por la suma de las variaciones $d$ en los descartes es también $P-E_t^1$, la masa superviviente. Por orden y $d$ decreciente, $D_t$ es no decreciente, y también se ve directamente restando las dos sumas en la pared. En particular $0\le D_t<\infty$ a tiempo finito.

Sea $a\in\mathbb Z$ un destino y $A^a(u)$ su lista retrógrada de premios a edad $u$ en relojes ordinarios de la recta hasta el corte cero. La fila mínima con premio finito es $B^a(u)=a-C^a(u)$, donde $C^a$ es el número de avances de la exploración que avanza siempre. El soporte es todo el intervalo entero entre $B^a(u)$ y $a$. Para una lista $A$ ponemos
$$
 V(A)=\mathbb E_\xi\max_i(h_i+A_i),\qquad
 p_i(A)=V(R_iA)-V(A),
$$
donde $h_0=0$, $h_{i-1}-h_i=\xi_i$ y $R_i$ incorpora una marca inversa en $i$. Se promedia sólo la entrada de ley $\xi$. El valor $p_i$ es la respuesta media a subir únicamente $h_i$ en $f(\xi_i)$. Si $A_i=-\infty$, vale cero.


El ambiente de la pared a tasa uno en sentido inverso es el ambiente ordinario hasta la fila mínima. Para verlo directamente, la búsqueda desde $a$ usa en cada fila una primera espera exponencial de tasa uno hasta el salto. Cada tramo consultable en esa fila a mayor edad que la espera es independiente de la búsqueda, pues se trata de incrementos anteriores al salto y la punta no vuelve. En el último tramo, incluido el caso sin salto, se registra la ausencia de marcas hasta el corte. Al volver al sentido directo y al trasladar en $-B^a(t)$ los instantes de avance son un reloj de tasa uno en $[0,t]$ y el interior usa relojes ordinarios independientes. Para la respuesta se puede cambiar el ancla de alturas a la fila mínima. La entrada trasladada sigue siendo independiente y de la misma ley por estacionariedad espacial. Por tanto
$$
 \mathbb E p_{B^a(t)}(A^a(t))=\mathbb E (P-D_t)^+,
 \qquad P=f(\xi_0).
 \tag{Punta}
$$
La relación usa la **misma** entrada para el pulso y el perfil. No vale en general si se independiza $P$.

## 3. Energía en una franja de ancho difusivo

De hecho, para cualquier $L\ge0$ fijo,
$$
       \frac1t\int_0^t
       \mathbb E\sum_{B^a(u)\le i\le B^a(u)+L\sqrt t}
                       p_i(A^a(u))^2\,du \ \longrightarrow\ 0.
 \tag{Franja-punta}
$$
Por traslación basta $a=0$. Para justificarlo consideramos la martingala de 04
$$
       M^a(u)=V(A^a(u))+ra-ju
$$
en la filtración de los relojes ordinarios revelados hacia el pasado. Recordamos la justificación bajo primer momento. A lista fija la media del máximo en evolución directa aumenta en $ju$ por la estacionariedad de las diferencias y el flujo medio $j$. Por compensación su tasa de aumento es $\sum_i p_i(A)$, ya que intervienen sólo las filas del soporte y los incrementos están acotados por los envíos por fila. Así $p_i\ge0$ y $\sum_i p_i=j$ para cada lista. La compensación al leer en sentido inverso da la martingala indicada, con
$$
 \begin{aligned}
  \mathbb E(M^a(t)-M^{a'}(t))^2
      &=\int_0^t\mathbb E\sum_i
                   (p_i(A^a(u))-p_i(A^{a'}(u)))^2\,du,\\
 \mathbb E e^{\theta M^a(t)}
      &\le \exp\{t(e^{\theta j}-1-\theta j)\}\quad(\theta\in\mathbb R).
 \end{aligned}
$$
La primera identidad usa los mismos relojes para ambas listas. Se aplica la isometría de integrales compensadas pues la suma de cuadrados es a lo sumo $4j^2$. La segunda usa la cuerda sobre $[0,j]$ como en 04. Los conos hacen finitas las operaciones y basta localizar al contar marcas. En particular $\sup_{t\ge1,a}\|M^a(t)/\sqrt t\|_4<\infty$.


Fijamos $R>L+1$ y $a'=\lceil R\sqrt t\rceil$. La diferencia de las dos martingalas en $t$ es una esperanza condicional, dados los relojes, de la suma centrada de los gradientes finales de 1 a $a'$ desde la entrada común. De aquí
$$
 \mathbb E |M^0(t)-M^{a'}(t)|\le
          \mathbb E\left|\sum_{i=1}^{a'}(\xi_i-r)\right|
          =o(\sqrt t)
$$
por densidad determinista y ley ergódica en primera norma. Se aplicó la invariancia a un horizonte determinista. Por la cota de cuarta norma la diferencia dividida por $\sqrt t$ tiende a cero también en segunda norma.

Para $0\le u\le t$, $C^0(u),C^{a'}(u)$ tienen marginales de Poisson de media $u$. No se exige independencia. Por Chebyshev,
$$
  \mathbb P(B^{a'}(u)\le B^0(u)+L\sqrt t)
     \le \frac{8}{(R-L)^2}.
$$
Fuera del evento el segundo perfil de respuestas es cero en toda la franja de (Franja-punta). Dentro, la suma de cuadrados del primero vale a lo sumo $j^2$. Por la isometría, el límite superior del promedio es a lo sumo $8j^2/(R-L)^2$. Enviamos $R$ a infinito. Esto demuestra (Franja-punta).

Con $L=0$, por (Punta) y Jensen, el promedio temporal de $(\mathbb E (P-D_u)^+)^2$ tiende a cero. Es una función no creciente del tiempo, de modo que el pulso real $P$ se extingue en media y casi seguramente. Al ser entero debe extinguirse en tiempo finito. Se puede tomar el supremo sobre compactos interiores de precios en esta afirmación de convergencia en media. En efecto $j$ queda acotado y el paso ergódico es uniforme por una red finita y la comparación monótona de 03, que acota la diferencia de los promedios centrados en primera norma por el doble de la separación de precios. Vale lo mismo hasta el extremo superior si éste es finito al incluir la ley $U$.


## 4. De una inserción a toda cantidad fija

El déficit $D_\infty$ sólo depende de los gradientes iniciales de índices positivos y de los relojes nuevos. Para usar el resultado sobre $P$ hace falta que $f(\xi_0)$ tenga soporte no acotado hacia arriba incluso frente a observaciones de ese semieje.

Construimos el corte de ley $\xi$ iniciando una unidad antes con la ley invariante y relojes frescos. Si $\mathbb P(D_\infty\le m)>0$ para cierto entero $m\ge0$, hay un entero $l$ fijo con probabilidad positiva para la intersección con
$$
       \{\xi_0\ge-l,\quad\text{ninguna marca de cero ni de menos uno en }(-1/l,0]\}.
$$
Aquí $\xi_0$ es el gradiente del corte final de esa unidad. Basta tomar $l$ creciente. Agregamos $l+m+1$ marcas uniformes independientes a la fila $-1$ en ese intervalo. La ley así producida es absolutamente continua respecto de la anterior, pues se aumenta el conteo de Poisson en una cantidad fija y, dado el nuevo conteo, las ubicaciones sin etiquetas son uniformes. Cada marca agregada envía al menos una unidad a la fila cero. No hay marcas antiguas de $-1$ cuyos envíos pudieran disminuir. El incremento neto en cero es al menos $l+m+1$ y permanecen invariantes todas las filas positivas a causa de la ausencia de marcas en cero. Así $D_\infty$ queda intacto y $P>D_\infty$ con probabilidad positiva bajo la nueva ley, lo que contradice §3 por continuidad absoluta.

Se obtiene (Fuga). Al superar todos los enteros $D_t$ supera cualquier tamaño finito que pudiera elegirse, de modo que la afirmación simultánea de extinción sigue de la respuesta de altura de §2. Sobre un compacto de precios la menor diferencia $D_t$ en el acoplamiento ordenado se obtiene al mayor precio, por la comparación de las sumas de la pared con la misma semilla. Finalmente $K^1$ conserva la restricción del equilibrio por [pulso](pulso.md) §3. Así $\mathbb E Z_t=bt$. Si se usa $U$ con primer momento, $b=\beta$ y $\mathbb E Z_t^\circ=\int_0^t(1+q_u)\,du$. La convergencia monótona en (Fuga) da (No-integrable).

