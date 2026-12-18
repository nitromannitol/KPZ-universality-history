# Revisión independiente de [355] · Actividad integrada y transporte puntual

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [355, §§1–4](355_actividad_integrada_y_transporte_puntual_en_todas_las_escalas.md), SHA-256 1f1f389a1cc91c12964cfa72ad358c384bc6fcdbe8b7a7baca2b5d09d33f4ef0. El único cambio respecto de la primera versión que leí, c0994aa9262522dc, explicita la filtración y el ancla en §2. Lo comprobé también por reconstrucción de la huella. Considero demostradas (1) y (2) con los insumos previos, sin objeción pendiente.

La ley es la ordinaria bilateral. Las constantes se aplican a cada elección determinista del precio en el compacto, intervalo finito de filas, duración, lista y test. Pueden variar esas elecciones con $M,n$ sin relación de crecimiento. La lista puede tener posiciones arbitrarias y repeticiones. No se estima el supremo sobre datos elegidos con el ambiente. El supremo dentro de (6) sí se toma antes de la norma.

## 1. Alcance de las dependencias

Las versiones siguientes se identifican por prefijos SHA-256. Cotejé los enunciados e hipótesis necesarios y rehice las comparaciones que cambian al usar dos épocas de llegada.

* [59, §§1–2](59_transferencia_osbd.md) ee11e302642973a4 y [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) 87629ecc0263d104 dan la dinámica, la concatenación y la construcción estacionaria con futuro independiente. De [59] sólo se usa la regla de caminos.
* [208, (3)–(5)](208_forma_dual_y_curvatura_media.md) e6d08132f68154dd, [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md) b426b9325e78f91f y [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md) c7842253db8d9aeb dan la parametrización. Para todo precio reducido $z$ en una ampliación compacta negativa, $C_M(z)=M^2v'(Mz)=z^{-2}+O(M^{-3})$ y $0\le v(Mz)-1\le C/M$. El precio físico es $r(v'(Mz))=Mz$.
* [269, (2)](269_momentos_temporales_con_perdida_logaritmica_uniforme.md) cbc8c04d04311e8d, [278, (1)](278_corriente_browniana_en_toda_duracion_divergente.md) 5fa9c61ca189ef26 y [279, (1)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md) 4f5f067faf61517a se aplican con parámetro $M_z=M/\sqrt{C_M(z)}\asymp M$. Sus entradas aquí son las normas de $f_i$, la de cada corriente centrada en una fila a cualquier duración física y la de diferencias espaciales. Se emplean [304, §§1–2](304_transporte_de_ventanas_a_precios_reducidos.md) 570a3d53be911229 para las medias, el método de comparación y la actividad instantánea de (2) de esa nota.
* [282, (1)–(4)](282_transitos_en_unidades_del_eje_y_escala_local.md) 3d1fa026e6cc9e0e, [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) 4357eff51d482a00 y [286, §2](286_cotas_simultaneas_de_tramos_con_reloj_variable.md) e6572efdd3fd8256 cubren los radios, precios vecinos y tránsitos puntuales. La variación relativa de [285, (5)] vale para todas las escalas. No se usa la ventana de [285, (2)] ni la hipótesis de [285, (9)].

Consulté en sólo lectura [N219, §6.1](../../avances/auditoria_kpz/lecturas/potencia.md) b6560cef93dbce3f y [N235, §1](../../avances/auditoria_kpz/lecturas/transporte_puntual.md) a8d33bae0861f05e. La segunda lectura es favorable al transporte interior. Las dos versiones coinciden con las citadas en [355]. La identidad de transporte pasa literalmente para las diferencias de alturas, pues el término fijo $ri$ de N235 cae en $Z_i$. Para un test de alturas físicas se utiliza en esa notación el test con $ri$ sustraído en cada coordenada. La cota directa del cambio del test costaría aquí $M n^{\Theta+1/2+\epsilon}\sum_i\Lambda_i$. La nueva cota depende de (1) y del refinamiento de §4. No requiere una tasa de comparación de masas, la identificación de $\chi$ ni una cota absoluta de $v''$.

## 2. Dos horizontes y dos precios auxiliares

La información $\mathcal F$ de la versión revisada contiene los gradientes y relojes hasta $-M^2T$. Anclar en ese corte deja todo el futuro independiente por la construcción bilateral. Con alturas absolutas fijadas desde una época posterior la independencia podría fallar. En particular, conocer la altura inicial anclada mediante $h_0(0)=0$ revelaría la corriente hasta cero en la fila cero. La modificación de §2 evita ese problema. Se pueden tomar las entradas auxiliares conjuntamente independientes del pasado y del futuro. Sólo se necesitan sus leyes marginales y los mismos relojes de evolución.

Pongo $u=\tau/M^2\in[0,D]$. Los centros al corte inicial hacia $(i,e)$ son
$$
 b_z(e)=i-C_M(z)(T+e/M^2),\qquad e=0,\tau .
$$
Por monotonía y [286, (2)], para cualesquiera $e,e'$ de ese par,
$$
 b_p(e)-b_{z_+}(e'),\quad b_{z_-}(e')-b_p(e)
              \ \ge\ d_0a^{1-\eta}B^2-C D .
$$
Aquí y abajo $B=d^{1/2-\gamma}$, $a=B^\gamma$, $\eta=1/12$. Se cumple $1\le a\le\epsilon_0B$ para $d$ grande, donde $\epsilon_0$ es fijo para la ampliación de precios. La duración $T=t_p(B)$ entra uniformemente en la rama exacta de los tres relojes, pues crece al menos como una constante por $B^2$ y los umbrales iniciales están acotados.

Para $s=T,T+u$ y **cada $z$ por separado** se usa [282, (4)] centrado en $z$ con paso $h=1/(2B_z(s))$. Entonces
$$
 s\,w_h(z)\le s\,w_{1/B_z(s)}(z)=4B_z(s)^2=h^{-2}.
$$
Usar el mismo centro $p$ para todos podría dejar los precios auxiliares fuera del dominio permitido. Por [285, (5)] y [286, (2)], $B_z(s)^2\le C_D a^{2\eta}B^2$, y para $z=p$ basta $C_D B^2$. La razón entre la separación y la unidad del radio es al menos una constante por $a^{1-3\eta}$. Uniendo seis eventos de [282, (4)] el fallo cuesta
$$
 C_q a^{-q(1-3\eta)}
     = C_q d^{-q(1/2-\gamma)\gamma(1-3\eta)} .
$$
Esto controla todos los empates. El orden $q$ se fija según $\gamma,H$ antes de exigir $M$ grande. La comparación entre horizontes sólo cuesta la constante $D$, aun al comparar un origen de la primera época con uno de la segunda.

En el acierto, la trayectoria de $z_+$ hacia $(i,0)$ empieza a la izquierda de la real hacia $(i,\tau)$. En cero esta última está en fila $\le i$. Las trayectorias avanzan de una en una y sólo a una marca de llegada, de modo que coinciden en una fila antes de cero o en cero. En el primer contacto se pueden retener los prefijos con todos sus cobros hasta el contacto inclusive y permutar los sufijos. Si los dos cobran la misma marca en sus respectivos caminos, cada uno la retiene una sola vez. En el encuentro final se admite el sufijo vacío. La suma intercambiada es admisible para los otros dos máximos. La misma cuenta con la real hacia cero y $z_-$ hacia $\tau$ da
$$
 h_i^{z_+}(0)+h_i(\tau)\le h_i(0)+h_i^{z_+}(\tau),\qquad
 h_i(0)+h_i^{z_-}(\tau)\le h_i^{z_-}(0)+h_i(\tau).
$$
Los cortes deterministas en la losa no contienen marcas casi seguramente. La comparación usa premios sin piso y conserva la entrada propia de cada prefijo.

Escribo $D^\pm$ para las corrientes auxiliares centradas por sus respectivas medias y $b_\pm=\tau(v(Mz_\pm)-j)$. Son nulas las medias condicionales de $D^\pm$ dadas $\mathcal F$. Además
$$
 |b_\pm|\le \frac{\tau}M\left|\int_p^{z_\pm} C_M(s)\,ds\right|
             \le C_D\sqrt\tau\,a/B .
$$
Si $E$ denota el fallo, la cota superior de $D_i$ es $D^++b_+$ más $\mathbf1_E(|D_i|+|D^+|+|b_+|)$, y la inferior es análoga con resta. Por [278, (1)], para $\tau\ge1$ las tres cuartas normas son $O(\sqrt\tau)$. Jensen condicional y Hölder ordinario valúan cada error en segunda norma a lo sumo en $C_D\sqrt\tau\,\Pr(E)^{1/4}$. No se condiciona en el orden de los orígenes. Como $a/B=d^{-1/2+3\gamma/2-\gamma^2}$, resulta (4), por ejemplo con $H=4$.

## 3. Reposición y suma de covarianzas

Los tubos físicos centrados en $i+ct$ e $i+d+ct$ tienen separación transversal $d/2$ entre sus bordes. Son disjuntos como conjuntos de fila y tiempo, aun cuando una fila pueda pertenecer a ambos en tiempos distintos. En la losa posterior al corte inicial se usan esas dos restricciones disjuntas de los relojes y copias privadas para sus complementos. Las dos colecciones son independientes dadas $\mathcal F$ y cada una tiene la ley condicional real. El perfil de entrada común es medible respecto de $\mathcal F$.

La línea hacia época $e$ está en $i+c(t-e)$, a distancia $\le CD$ del centro del tubo. En [282, (4)] basta exigir desvío $\le d/8$, con $d$ grande para que $CD+1\le d/8$. El cociente $d/B^2=d^{2\gamma}$ permite fallo $O(d^{-H})$ por cada una de las dos épocas, dos filas y dos versiones. El control abarca toda la trayectoria y ambos lados de cada salto. Un óptimo contenido sigue siendo admisible tras la reposición con los mismos cobros y ancla. Ensayar también el óptimo repuesto en el original da la igualdad de las dos alturas en cada época.

Para las réplicas $\widehat D_i,\widehat D_{i+d}$, las cuartas normas marginales y Hölder dan
$$
 \left|\mathbb E[D_iD_{i+d}]-\mathbb E[\widehat D_i\widehat D_{i+d}]\right|
       \le C\tau d^{-H/2}.
$$
La segunda esperanza es la del producto de las medias condicionales de los originales. Se acota por $C\tau d^{-1+3\gamma}$ mediante (4). Basta $H=4$ también aquí. Para $d$ acotado sirve (3). Sumando con $l=|A|\ge1$ resulta
$$
 \mathbb E\left|\sum_{i\in A}D_i\right|^2
      \le C_\gamma\tau l\left(1+\sum_{d=1}^{l-1}d^{-1+3\gamma}\right)
      \le C'_\gamma\tau l^{1+3\gamma}.
$$
Se elige $0<\gamma<1/8$ con $3\gamma<2\epsilon$. La compensación de $\sum_{i\in A}\int f_i(t-)\,dN_i(t)$ da diferencia respecto de la integral de $X$ tras centrar, con segundo momento $\tau l\,\mathbb E f_0^2$ por ortogonalidad. La suma de las dos normas de (1) queda cubierta. El caso vacío es trivial.

## 4. Traslaciones y bordes de la característica

Sea $s=t/M^2$ y $Y_p$ el de [286, (3)]. La identidad exacta es
$$
 M^{-1}Z_i(t)=Y_p(i+\lfloor C_M(p)s\rfloor,s)-Y_p(i,0).
$$
El error espacial en (3) de esa nota es menor que uno. Como $s\le n/C_M(p)\le Cn$, por [285, (5)] con $\eta=1/12$ y el tramo inicial acotado, $B_p(s)\le C n^{12/35}\le C n^\Theta$. Esto controla la segunda norma a cada tiempo determinista. La invariancia del test y [279, (1)] dan integrabilidad cuadrática al restar cualquier altura de referencia de la lista. La ley de la función del perfil y la actividad trasladados es la misma que en cero por estacionariedad conjunta de las diferencias.

Para $A=(a,b]\cap\mathbb Z$ se tiene $Y(A,t)=h_a(t)-h_b(t)-r(b-a)$. De ahí la diferencia de extremos $Z_a-Z_b$. El salto por traslado es $r-\eta_{i+k}$, que al sumar da $-Y(A+k,t_k)$. La traslación número $n$ pertenece a $T_0$ y queda incluida en (5). La martingala de los tramos tiene segundo momento $T_0|A|\mathbb E f_0^2$ y se multiplica por el test inicial medible en cero. Al pasar los $Y$ al otro lado y dividir por $T_0$ resulta el coeficiente $n/T_0=c$ con signo negativo en $X-cY$. El costo de la suma de $Z$ y de los $2n$ extremos está acotado por
$$
 C\frac{(|A|+2n)M n^\Theta}{T_0}\|\Phi_0\|_2
          \le C_D M^{-1}n^\Theta\|\Phi_0\|_2 .
$$
No se paga la norma de un máximo sobre $n$ traslaciones.

## 5. Supremo del test y corte de la refinación

En una base se mantiene la misma fila por coordenada. Para la interpolación en $s,s+1,\dots,s+\lceil w\rceil$ se prolonga esa **fila fija** hasta la última unidad, aunque se haya rebasado la base. Un incremento centrado interpolado de longitud $v\ge1$ se paga en cuarta norma mediante el tramo entre nodos enteros y hasta dos fracciones unitarias, a costo $C\sqrt v$ por [278, (1)]. Si $v<1$, las dos fracciones cuestan juntas $Cv\le C\sqrt v$. En la malla con $2^l$ aristas la norma cuarta del máximo es a lo sumo $C2^{l/4}\sqrt{2^{-l}w}$. La suma en $l$ y la continuidad recuperan la oscilación de la interpolación desde el inicio. La altura bruta es monótona y la corrección afín se interpola exactamente. La separación respecto de la altura real cuesta como máximo el mayor incremento bruto de una unidad, de cuarta norma $\le C\lceil w\rceil^{1/4}\le C'\sqrt w$. Los supremos son medibles por la regularidad lateral y la finitud local en cada fila. Las normas se suman con los pesos Lipschitz, sin dependencia adicional de la longitud de la lista. Esto prueba (6).

Para tests sobre alturas reales basta evaluar en $U(t)$. Si se entiende admitido también un test sólo sobre alturas enteras, se evalúa en el vector de alturas físicas móviles sin corregir. Al comparar dos épocas se suma a uno de los vectores el entero más próximo a la diferencia de las correcciones comunes. La invariancia entera deja el test igual y el costo extra es a lo sumo $\Lambda/2$, absorbido tanto en (6) por $w\ge1$ como en la comparación con cero por $M n^\Theta\ge1$.

Se usa (1) con una constante de duración ampliada una vez para que $H_0=1/c\le D' M^2$. En cada intervalo el test constante se extrae de la integral con signo, aunque esté correlacionado con ella. Para pasar de cero al comienzo de cada base, Cauchy cuesta por unidad de tiempo a lo sumo
$$
 C_{\epsilon,D} n^{1/2+\epsilon}M n^\Theta H_0^{-1/2}\Lambda
       \le C'_{\epsilon,D} n^{\Theta+1/2+\epsilon}\Lambda .
$$
Para pasar de una madre a una hija de ancho $w$ intervienen $C\sqrt{2w}\Lambda$ y $C_{\epsilon,D}\sqrt w\,n^{1/2+\epsilon}$, y se divide por $w$. A cada profundidad el peso total de las longitudes dividido por $T_0$ es uno. El número de profundidades es $\le\log_2 n$, absorbible en $C n^\Theta$ aun para $n$ acotado.

El último ancho satisface
$$
  \max(1,H_0/n)\le w<2\max(1,H_0/n).
$$
Si $w\le2$, (6) y [304, (2)] permiten integrar los módulos con costo medio $C_{\epsilon,D} n^{1/2+\epsilon}\Lambda$. Si $w>2$, necesariamente $n<H_0$ y $w<2H_0/n$. La parte negativa de $X_t$ nunca supera $|A|(j-1)$, lo que da en cada intervalo final $I$
$$
 \left\|\int_I|X_t|\,dt\right\|_2
       \le C_{\epsilon,D}n^{1/2+\epsilon}\sqrt w+C_D n w/M .
$$
Se multiplica por (6) y se divide por $w$. El término restante es $C_D n\sqrt w\,\Lambda/M\le C_D'\sqrt n\,\Lambda$ porque $H_0\asymp M^2$. Esto incluye $n=1$ con profundidad cero. Para $n$ arbitrariamente mayor que $H_0$ se termina en $w<2$ y la profundidad continúa acotada por $\log_2 n$. Las elecciones de orden para los fallos, umbrales de $M$ y constantes de duración se hacen independientemente de $n$. Concluye (2).
