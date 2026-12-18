# Objetivo 2 · Perfil browniano de equilibrio y coeficiente de la presión

**OSBD a densidad fija · 13 de diciembre de 2026**

## Mensaje para el chat que terminó el Objetivo 1

~~~text
Continuá la línea de OSBD a densidad fija en modo persistente. El Objetivo 1 quedó cerrado bajo (CU). Leé la última entrada de REGISTRO.md y seguí GOAL_OSBD_2.md. Primero auditá OSBD_2_varianza.md. Después demostrá el principio de invariancia espacial (IB) con varianza positiva y única bajo (CU), y deducí el coeficiente cúbico de la presión donde exista v''(ρ). Continuá después de cada avance parcial y registrá las pruebas y las objeciones en avances/objetivo_2/. Conservá intacto el Objetivo 1. Podés consultar libremente eje/ en modo de sólo lectura cuando te resulte útil. Empezá por eje/REGISTRO_EJE.md y eje/avances/manuscrito_eje.md. Si adaptás un argumento, verificá qué sigue siendo válido a densidad fija y registrá la referencia y las hipótesis en avances/objetivo_2/. No modifiques ningún archivo de eje/.
~~~

## Resultado que se busca

Tomar (CU) en un intervalo abierto $I$ como hipótesis. Se trabaja a densidad fija en la recta, con la ley ordinaria $\mu_\rho$ de [A], a tiempo estacionario y desde un sitio fijo. Para cada pendiente interior $\rho$ probar la existencia de una constante determinista $\chi(\rho)\in(0,\infty)$ tal que, con interpolación lineal,

$$
\boxed{\displaystyle
B_n(y)=\frac{h_{\lfloor ny\rfloor}(0)-h_0(0)+\rho\lfloor ny\rfloor}{\sqrt n}
\ \Longrightarrow\ \sqrt{\chi(\rho)}\,B(y)
\quad\text{en }C_{\rm loc}(\mathbb R).}
\tag{IB}
$$

La fórmula define los valores en la malla. $B$ es movimiento browniano bilateral estándar anclado en cero. Con $S_n=\sum_{i=1}^n\eta_i$ y $\eta_i=h_{i-1}-h_i$, exigir

$$
\chi(\rho)=\lim_{n\to\infty}\frac{\operatorname{Var}_{\mu_\rho} S_n}{n}.
$$

En los puntos con desarrollo cuadrático de $v$, deducir bajo las hipótesis comprobadas de [E] §10

$$
\boxed{\displaystyle
\lim_{b\downarrow0}\frac{\Delta_b(\rho)}{b^3}
=\lim_{b\downarrow0}\frac{L_c(b)-b g(c)}{b^3}
=\frac{\chi(\rho)^2 v''(\rho)}{24},\qquad c=v'(\rho).}
\tag{CLP}
$$

Aquí $\Delta_b(r)=P(b,r)-bv(r)$ y $L_c$ es la presión puntual de la semilla. La pendiente es $\rho$ y la dirección macroscópica es $c$. Bajo (CU), $v'$ es localmente Lipschitz y su derivada existe y es positiva casi en todas partes. No exigir diferenciabilidad de segundo orden en todo $I$ para obtener el resultado casi en todas partes. Si (IB) sólo se logra en un conjunto de pendientes, precisar ese conjunto y avanzar hacia el resto.

## 1. Punto de partida y orden de lectura

- Leer la entrada de cierre del 13 de diciembre en `REGISTRO.md`, `avances/prueba_objetivo.md` §§80.1, 82 y 84 y el final de `avances/revision.md`. El enunciado de `GOAL_OSBD.md` corresponde al objetivo anterior. Las preguntas abiertas de `TRASPASO_OSBD.md` y `PRIMER_PROBLEMA.md` reflejan la situación inicial.
- Bajo (CU), la prueba reunida ya obtiene (PresionFinal), $\Delta_b(r)=O_K(b^3)$, y (ColaFinal). Por [F] §5 (EspP) se dispone de (BEu) y momentos de cada orden fijo $q$ de las sumas centradas en norma $L^q$ de orden $O_K(\sqrt n)$. El ajuste del perfil interpolado se obtiene con momentos de orden superior a dos. La identificación de los límites es el paso pendiente.
- Para explotar la integralidad, revisar `avances/prediccion_bit.md` §§8–9 y **§12** (DeslizarEntero), `avances/borde_actividad.md` §§2–3 y la nota `OSBD_2_varianza.md`. El §12 no forma parte de la selección reproducida en la prueba reunida.
- En [G] `notas/G/OSBD_RepQ_mejora_polinomica.md` leer §§12.3, 13.4–13.5 y 14.7–14.9. En [E] `notas/E/OSBD_limite_singular.md` leer §10. Usar `MAPA.md` para localizar [A]–[I].

### Consulta opcional de la línea cerca del eje

Podés leer cualquier nota, prueba, revisión o código de `eje/` para buscar ideas que ayuden con el Objetivo 2. Otro chat trabaja allí en paralelo. Conservá esa carpeta en **sólo lectura**, incluido su registro. Desarrollá las adaptaciones y cualquier prueba computacional en `avances/objetivo_2/`. La consulta es opcional y podés repetirla si aparecen avances relevantes.

La ruta `eje/` es relativa a la raíz de `OSBD-Codex`. Para ubicar el estado actual consultá primero `eje/REGISTRO_EJE.md` y el índice de `eje/avances/manuscrito_eje.md`. Las siguientes referencias son sugerencias de lectura.

- **Para (T) o (TB).** En [eje, 48] y [eje, 52] revisá cómo se localizan los cortes y cómo se separan los efectos de una sustitución entre dos franjas. Explorá si se puede aislar la influencia de los relojes que determinan $T_0$ sobre el test de bloques distantes. Conservá el signo de la diferencia cuando el control absoluto pierda la ganancia buscada.
- **Para la ley del perfil.** En [eje, 28–30] y [eje, 47] buscá argumentos de suavizado, comparación entre perfiles, cancelación y control de oscilaciones. Distinguí las entradas brownianas del modelo de referencia de la ley de equilibrio $\mu_\rho$ de OSBD. La gaussianidad de esta última a escala difusiva es precisamente lo que se quiere demostrar.
- **Para la forma y las escalas.** [eje, 55] explicita el alcance de la comparación en ley. [eje, 59–60] trata el paso a OSBD. La nota `eje/avances/64_curvatura_de_la_forma.md` estudia la variación de las pendientes de apoyo a separaciones polinómicas. Comprobá la versión y el estado de revisión vigentes.

En la línea del eje, $\ell=t/k\to\infty$ y las constantes pueden depender de una potencia fija $\nu$ en $k\le\ell^\nu$. Aquí $k-1\sim ct$ con $0<c<1$ fijo, de modo que $\ell\to1/c$. Antes de trasladar una estimación, identificá dónde se utiliza $\ell\to\infty$ y demostrá el sustituto necesario a densidad fija. Revisá las convenciones de forma, centrado, perfiles y condicionamiento. Evitá deducir (CU) de estimaciones asintóticas cerca del eje o presuponer (IB) en un paso que pretenda demostrarlo.

Si un insumo resulta útil, anotá su archivo, fecha o versión y rótulo, distinguiendo la parte demostrada allí de la adaptación que verificaste aquí. Si la adaptación falla, registrá el obstáculo preciso y seguí por otra vía.

## 2. Primer hito · No degeneración

Auditar la nota adjunta de principio a fin. Su conclusión propuesta es, localmente en la pendiente,

$$
\liminf_{n\to\infty}\frac{\operatorname{Var}_{\mu_\rho}S_n}{n}
\ge \frac{v(\rho)}{v'(\rho)}>0.
$$

Si es correcta, incorporar la prueba a `avances/objetivo_2/varianza.md` y verificar las consecuencias de (AleL), (VentL) y (RuF) en [G]. Si falla, identificar la primera línea problemática y reparar al menos la conclusión estrictamente positiva. No esperar a que termine ese intento para explorar los dos pasos independientes que siguen.

## 3. Segundo hito · Existencia del coeficiente

Por (1) de la nota adjunta basta la convergencia de las medias de Cesàro de las integrales discretas $D_m$. Buscar una comparación entre dos escalas que sea sumable sobre las escalas diádicas, o una identificación directa del límite de estas medias.

Otra opción es trabajar con las sumas centradas $Y_n=S_n-n\rho$ y $V_n=\mathbb E Y_n^2$. La identidad exacta

$$
\frac{V_{2m}}{2m}-\frac{V_m}{m}
=\frac{\operatorname{Cov}(Y_m,Y_{2m}-Y_m)}m
$$

muestra que basta la sumabilidad absoluta del lado derecho en $m=2^j$ para tener un límite diádico. Justificar el paso a todos los tamaños. Cuando ya se sabe que cada límite subsecuencial es browniano, ese paso es corto. En efecto, para $2^j\le n<2^{j+1}$ extraer $n/2^j\to u\in[1,2]$ y un límite del perfil escalado a $2^j$. Su varianza en uno es el límite diádico por integrabilidad uniforme. En $u$ es $u$ veces esa varianza. La convergencia en compactos y la integrabilidad uniforme a longitudes comparables dan el mismo límite para $V_n/n$.

## 4. Tercer hito · Identificación browniana

Usar [G] §12.3 (MartM). Bajo (CU) y (PresionFinal) se verifican (Q) y (PotE) con $p=3$. Es suficiente el siguiente control débil de la predicción. Sea $T_i=\eta_i-\rho$ y $Y(I)=\sum_{i\in I}T_i$. Para cada $h$ y $A>1$ fijos, intentar

$$
\sup_{\substack{I_j\subset[-AR,-R]\text{ intervalos enteros}\\ |u_j|\le A}}
\left|\mathbb E_{\mu_\rho}\left[T_0\exp\left(
  i\sum_{j=1}^h u_j\,Y(I_j)/\sqrt R
\right)\right]\right|=o(R^{-1/2}).
\tag{T}
$$

[G] (Mix) sólo da el orden crítico. En (T) se pide una ganancia, por pequeña que sea, ensayando contra un número fijo de sumas largas. Cuidar que se trata del equilibrio ordinario. Una ganancia obtenida sólo para un test lineal no prueba una martingala límite. Revisar además en [G] el control de la variación cuadrática y de la independencia de las dos semirrectas.

**Una ruta más débil para la parte gaussiana.** Al pasar a incrementos macroscópicos basta que, para intervalos fijos $J_1,\ldots,J_h$ a la izquierda de $J$ y separados de éste por una distancia positiva, se tenga

$$
\mathbb E\left[
\frac{Y(nJ)}{\sqrt n}\exp\left(i\sum_{j=1}^h u_j
                   \frac{Y(nJ_j)}{\sqrt n}\right)\right]\longrightarrow0.
\tag{TB}
$$

Los intervalos se discretizan con una convención común. Esto permite aprovechar cancelaciones dentro de $J$. Por ajuste e integrabilidad uniforme, (TB) implica ortogonalidad de cada incremento límite contra los tests del pasado. Quitar el margen por continuidad en segunda media y seguir [G] §12.3 para identificar la variación cuadrática. La independencia del límite requiere ese último paso.

### Una condición suficiente para obtener ambos hitos con una sola estimación

Si se logra (T) y en el caso $h=1$, $A=2$, se mejora el lado derecho a $O(R^{-1/2-\epsilon})$ con algún $\epsilon>0$, la misma estimación da convergencia diádica. Esta es una ruta suficiente que conviene revisar, sin condicionar el trabajo a obtener una tasa de potencia.

Para $I\subset[-2R,-R]$ considerar $F_I(u)=\mathbb E[T_0 e^{iuY(I)/\sqrt R}]$. Por (BEu) y Hölder las derivadas de todo orden fijo están uniformemente acotadas en el eje real. Para cada entero $q\ge2$, aproximar $F_I'(0)$ con una fórmula de diferencias finitas exacta sobre polinomios de grado $q-1$, en los puntos $0,d,\ldots,(q-1)d$. Por Taylor,

$$
|F_I'(0)|\le C_q\left(R^{-1/2-\epsilon}/d+d^{q-1}\right).
$$

Tomar $d=R^{-(1/2+\epsilon)/q}$ y $q$ tan grande que $(1/2+\epsilon)(1-1/q)>1/2$. Resulta $|\mathbb E[T_0Y(I)]|\le C R^{-\beta}$ para algún $0<\beta<1$. Para el sitio $m+i$ del segundo bloque, las distancias al primero están en $[i,m+i-1]$. Partirlas en tramos con distancias en $[2^ji,2^{j+1}i)$ y sumar la progresión geométrica. El costo es $O(i^{-\beta})$. Al sumar sobre $1\le i\le m$ y dividir por $m$ se obtiene $O(m^{-\beta})$, sumable en escalas diádicas. Esto vincula el criterio de martingala con la unicidad de la varianza.

## 5. Cierre y registro

- Comprobar (BE), (CS), (UC) y (IB) antes de aplicar [E] §10. Verificar (Prom), el desarrollo (CLP) y la minimización para $L_c$. Si no hay desarrollo de segundo orden en una pendiente, precisar la conclusión que conserva (Prom).
- Registrar por separado el minorante de varianza, la existencia de $\chi$, la identificación de cada límite subsecuencial, la unicidad, el coeficiente de presión y las hipótesis pendientes. Una ley de equilibrio no identifica la ley de la semilla.
- Probar rutas independientes cuando se agote una estimación. Si usás `avances/compresion_innovaciones.md` §11, reconstruí la aproximación a escala $\sqrt n$. (BrownianoEnFallo) se formuló en una sucesión de fallo con otra normalización.
- Pedir una revisión independiente de cada prueba candidata, con especial atención a los límites sucesivos y la ausencia de circularidad. Guardar la prueba, las objeciones y los intentos descartados en `avances/objetivo_2/`. Agregar entradas a `REGISTRO.md` sin alterar las anteriores. Conservar las notas de referencia, el cierre del primer objetivo y el directorio `eje/`.
- Mantener (CU) como hipótesis durante esta tarea. Su demostración puede estudiarse en paralelo por la vía de `avances/etiquetas_anillo.md` §1 (Vuelta) y `avances/multilineas.md` §1, cuidando que la tasa (Anillo) ya depende de (CU).
