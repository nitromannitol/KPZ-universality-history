# BD bilateral · Fluctuaciones del modelo clásico en dimensión uno

Versión inicial del 14 de diciembre de 2026. Consigna de investigación para un tercer chat en `OSBD-Codex/bd/`. Todas las rutas parten de esa carpeta.

## Qué queremos demostrar

En $\mathbb Z$ con relojes de Poisson independientes de tasa uno, en cada marca del sitio $i$ actualizá sólo su altura mediante
$$
h_i\gets \max\{h_{i-1},h_i+1,h_{i+1}\},\qquad h_i(0)=0.
$$
Éste es el modelo principal, de adhesión lateral clásica, con perfil plano. Denotá $B_T=h_0(T)$. Mantené como modelo auxiliar separado la adherencia de esquina $h_i\gets1+\max\{h_{i-1},h_i,h_{i+1}\}$. Una visita en la columna actual paga uno. Un salto en la marca de llegada paga cero en lateral y uno en esquina. El desplazamiento de una trayectoria bilateral no determina su número de saltos. Para semilla, especificá el tratamiento de los extremos inaccesibles.

**Primer objetivo principal.** Obtener $\operatorname{Var}(B_T)=o(T)$, idealmente $O(T/\log^\alpha T)$ o $O(T^{1-\epsilon})$, con alguna mejora explícita. Si la literatura ya cubre una de estas metas para esta regla exacta, incorporá la prueba y atacá la mejora siguiente. Documentá todo resultado intermedio novedoso sobre el bilateral sin restricciones.

**Horizonte.** Acercarse a $\operatorname{Var}(B_T)=T^{2/3+o(1)}$, determinar el centro y las amplitudes, estudiar GOE para plano y GUE para semilla en dirección vertical, y finalmente la convergencia del núcleo al directed landscape. Son preguntas abiertas del programa. Comprobá momentos y uniformidad necesarios para pasar de leyes a varianzas. Un resultado sobre un modelo de bloques, un itinerario o una variante sólo cumple la meta principal si se demuestra el paso al BD clásico.

## Empezá por lo que ya tenemos

En `antecedentes/tex/` están las fuentes de cinco notas de trabajo, con sus PDF en `antecedentes/pdf/`. Leé primero la última y sus dos archivos incluidos. Verificá los resultados que uses. Las referencias a rangos de OSBD en noviembre pueden estar desactualizadas.

| Nota, identificada por el comienzo del nombre | Pregunta que aporta |
|---|---|
| BD_flat_ganancia_por_cambios_de_sentido | Comparación de velocidades, densidad de giros, varianza de la diferencia y modificaciones locales. Incluye concentracion.tex y varianza_inferior.tex. |
| BD_dos_vecinos_y_bloques | Frente común, identidad de retrocesos y aproximación por bloques que sólo permiten avances entre ellos. |
| BD_apertura_de_fronteras_alternas | Comparación de anchos $b$ y $2b$, fluctuaciones de la ganancia y cautelas al variar el ancho. |
| BD_vertical_y_diagonal_OSBD | Itinerarios, reutilización de relojes y retornos. |
| BD_flat_y_diagonal_OSBD | Extremo libre, inversión temporal y comparación con las dos orientaciones. |

Contrastá primero la bibliografía de las notas con los trabajos pertinentes sobre el modelo clásico. Puntos de partida para verificar y actualizar son [Sudijono, A Linear Variance Bound for Ballistic Deposition](https://arxiv.org/abs/2609.24056), [Chatterjee, Existence of stationary ballistic deposition on the infinite lattice](https://doi.org/10.1002/rsa.21116), Penrose y [Seppäläinen](https://arxiv.org/abs/math/9906193). Anotá dimensión, variante y dato inicial de cada teorema. La existencia de una medida invariante por sí sola no da una familia parametrizada de equilibrios ni sus momentos.

## Primer problema concreto · Sensibilidad a una marca

En la primera sesión hacé trabajo matemático además del relevamiento. Desarrollá la reducción siguiente en una caja finita y justificá el límite al sistema infinito. Elegí condiciones de borde explícitas y un cono con error controlado en $L^2$. Trabajá con $T$ fijo antes de intercambiar límites.

Sea $D_{i,s} B_T$ el incremento al añadir una marca en $(i,s)$ sin alterar las demás y sea $\mathcal F_{s-}$ el pasado de todos los relojes. Con $h=h(s-)$, definí
$$
a_i=\max\{1,h_{i-1}-h_i,h_{i+1}-h_i\}.
$$
Si $K_i$ es el premio futuro de semilla desde $(i,s)$ a $(0,T)$ usando las marcas estrictamente posteriores a $s$, el precio original es $M=\max_j(h_j+K_j)$. Verificá por composición que
$$
D_{i,s} B_T = (h_i+K_i+a_i-M)_+.
$$
En particular una marca puede tener efecto mayor que uno y un sitio que antes perdía puede pasar a ganar. Explicitá cómo se manejan los empates e inaccesibilidad.

Verificá a continuación la representación de Clark–Ocone para Poisson con la filtración temporal indicada y la isometría
$$
\operatorname{Var}(B_T)=\int_0^T \sum_i \mathbb E[q_i(s)^2] \,ds,
\qquad q_i(s)=\mathbb E[D_{i,s}B_T\mid\mathcal F_{s-}].
$$
Contrastá las hipótesis del teorema que cites, la predictibilidad y las condiciones de integrabilidad. Si usás dos futuros condicionalmente independientes conservando todo el pasado, el integrando se expresa como suma de productos de dos respuestas. Deducí un **lema cuantitativo de dispersión** con hipótesis mínimas que implique $o(T)$ y atacá una de esas hipótesis para BD. Cuidá la diferencia entre este segundo momento de una media condicional y la media del cuadrado de la influencia.

Una división concreta para investigar es tomar $A>1$, $q_i^{\le A}=q_i\mathbf1_{a_i\le A}$ y estudiar por separado el costo de los $a_i>A$. El término truncado satisface
$$
\sum_i(q_i^{\le A})^2\le \big(\sup_i q_i^{\le A}\big)\sum_i q_i^{\le A}.
$$
Buscá control integrado de la masa, del máximo y de la cola, o cotas directas de los productos de dos futuros. Hacé explícito el orden de elección de $T$, $A$ y de las ventanas próximas a los extremos temporales. No asumas que la localización en un tubo implica dispersión en ese tubo. Una media incondicional pequeña no controla por sí sola el máximo condicionado.

## Cómo aprovechar ambos programas OSBD

1. **Densidad fija.** Leé `../ESTADO_ACTUAL.md`, `../avances/objetivo_2/README.md`, `../avances/prueba_objetivo.md` y las auditorías en `../CONSOLIDADO_DENSIDAD_FIJA/control/`. Buscá primero los argumentos de inserción y predicción, comparación de dos destinos, contactos, anticoncentración y coalescencia de los tomos I–III. Identificá el lema más débil que daría el control anterior. Aislá lo que depende de la orientación única y de una pendiente característica interior.
2. **Eje.** Leé `../eje/ESTADO_ACTUAL.md`, los tomos de `../eje/avances/` y seleccioná los pasos sobre ventanas elegidas por el ambiente, reparación colectiva, dos ramas, reponderación y errores relativos en eventos raros. Ensayá esas técnicas para los futuros competidores o para bloques con retornos. Si las columnas se visitan nuevamente, conservá sus relojes. Una copia independiente necesita una comparación demostrada.
3. **Resultado propio.** Para cada proyecto identificá al menos una estimación que se pueda reformular para BD y hacé el intento de prueba. Registrá hipótesis, cambios, primer paso inválido y posible reemplazo en `avances/transferencia.md`. Priorizá un argumento autónomo sobre BD con insumos elementales. Toda dependencia de un manuscrito pendiente de auditoría debe quedar explícita en el enunciado.

## Rutas alternativas si falla la dispersión directa

- **Gradientes.** Para $\eta_i=h_{i-1}-h_i$, una marca transforma $(u,v)=(\eta_i,\eta_{i+1})$ en $(u-a,v+a)$ con $a=\max(1,u,-v)$. Verificá conservación, orden para el acoplamiento común y propagación de una discrepancia unitaria. Estudiá el perfil visto por esa discrepancia y su relación exacta con $D_{i,s}B_T$. Probá cómo se descompone una inserción de amplitud aleatoria en perturbaciones unitarias y qué cancelaciones introduce. Una pendiente vertical simétrica puede corresponder a velocidad característica cero.
- **Promedio espacial.** Para $\bar h_m=(2m+1)^{-1}\sum_{|j|\le m}h_j(T)$ usá $\operatorname{Var}(B_T)\le2\operatorname{Var}(\bar h_m)+2\mathbb E(B_T-\bar h_m)^2$. Buscá una elección $m(T)$ que dé dos términos sublineales mediante gradientes y una desigualdad de influencias. Comprobá la versión exacta para variables de Poisson y el costo de marcas con saltos grandes.
- **Partición en bloques.** Acotá la ganancia al reabrir fronteras en los mismos relojes con dependencia cuantitativa en el ancho. Si sólo obtenés resultados para ancho fijo, precisá el error de aproximación al bilateral. Al estudiar $D_T=B_T-\max(U_+,U_-)$, verificá la diferencia de velocidades y conservá la covarianza. La comparación previa sugiere una ganancia lineal y muchos cambios de sentido. Un giro o un camino de pocos retrocesos no representa por sí solo al óptimo típico.
- **Controles computacionales.** Enumerá palabras cortas para refutar identidades de intercambio, monotonicidad o independencia. En simulaciones de dos futuros registrá semillas, tamaños, bordes e intervalos de error. Ninguna extrapolación constituye una prueba.

## Entrega y persistencia

En el primer ciclo dejá `avances/001_insercion.md` con la reducción, el paso al infinito o su brecha, y la primera estimación nueva intentada. Incluí una agenda precisa para el caso de que sólo se recupere el orden lineal. Continuá con la primera cota capaz de ahorrar un factor divergente. Actualizá estado y registro al cambiar de vía. Consolidá pruebas auditadas en `manuscritos/BD_bilateral.pdf` con fuentes y resumen. Cuando se alcance la primera meta, intentá mejorar la tasa y buscar una cota inferior compatible. Si aparece una obstrucción, entregá la versión más fuerte probada y seguí con las rutas independientes.
