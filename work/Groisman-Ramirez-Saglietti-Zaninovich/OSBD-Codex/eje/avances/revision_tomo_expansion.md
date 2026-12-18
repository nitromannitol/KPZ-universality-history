# Revisión independiente del tomo VII · Expansiones de la forma física

**14 de diciembre de 2026. Dictamen favorable a la integración matemática de los quince capítulos, con precisiones necesarias en la portada.** Cotejé el [manuscrito](manuscrito_expansion.md), la [fuente LaTeX](manuscrito_expansion.tex), el [PDF](manuscrito_expansion.pdf), la [portada](portada_expansion.md) y el [generador](tomos_eje.py). Los prefijos SHA-256, en ese orden, son aa98ce7f816f5669, b92e3dfbed9fa45d, 92525fcf503b665d, 43e0ffa79c86ce27 y 0731a3f5f20b0742. No encontré una inferencia inválida entre capítulos ni una pérdida de hipótesis en sus fórmulas. Sí hay una generalización falsa en la presentación de las envolventes y dos alcances que conviene explicitar antes de difundir el resumen.

## 1. Correcciones de la portada

* **Resumen y modelo, pp. 1–2.** La restricción puede disminuir la longitud. No hay disminución estricta en toda palabra, como muestra $1\,2$ en dos filas. Sugiero «Al exigir visitas a todas las filas, la longitud máxima puede disminuir». Los relojes son de Poisson independientes de tasa uno. En la comparación de [259] se usa el piso cero en cada máximo por separado. En [248]–[253] se anulan conjuntamente las pérdidas en inviabilidad completa y en [261] el premio crudo de semilla inaccesible vale $-\infty$. La frase sobre el piso debe quedar circunscrita a la comparación por palabras.
* **Grupos, p. 3.** La diferencia de cuatro costos de [259, (1)] exige $i<j$. Para $i=j$ la contribución es $D_{\{i\}}=c_i$. Puede ser positiva incluso con viabilidad completa. En $1\,2\,1\,1$ el libre vale tres y exigir la fila 2 deja dos. Sugiero «Cada fila sola aporta su pérdida individual. Para dos extremos distintos se toma la diferencia de cuatro costos con el interior exigido». La existencia de ambos signos a distancias arbitrarias se entiende en palabras de probabilidad positiva. No prescribe los signos de sus medias.
* **Certificados, p. 4.** El dominio $\ell>1$ de la forma y de [260, (4)] es más amplio que el del algoritmo impreso. [261, (1)] y [267, §2] certifican valores a entrada fija $\ell\ge4$. Para [261, (4)] se necesita $h>0$ y $\ell-h\ge4$, en particular $\ell>4$. Al refinar con anchos $o(h)$ se recuperan los extremos del conjunto de apoyos. El cierre en un solo número a toda entrada fija requiere además unicidad. Las tolerancias de potencia para los dos errores simultáneos valen para $\ell$ suficientemente grande. El ancho $O_\nu(\sqrt{\ell/m}\log(2+m\ell))$ corresponde al intervalo de **valor** al tender $\ell$ a infinito con $m\le\ell^\nu$, usando la intersección indicada para $m<64$.
* **Orden cinco medios, p. 4.** Para trasladar el centro corregido hasta $a_*<21/25$ a las dos cartas debe imprimirse también $\widehat b=1+\ell^{-1/2}+\kappa\ell^{-2}$ de [265, §4]. Mantener la pendiente $\beta$ de [253] falla dentro del rango anunciado. Tomando $K=\ell^5$ y $y-x=1$, se tiene $K=T^{5/6}$ y $5/6<21/25$, pero por [115, (2)] el desplazamiento normalizado de pendiente en [59, (1)] con $\beta$ equivale a $2\kappa\ell^{1/6}$. El de valor corregido tiende a cero. La formulación del capítulo es correcta. Conviene escribir $k=t^{a_*+o(1)}$ para la altura y $K=T^{a_*+o(1)}$ para los campos.

## 2. Qué se incorporó y qué controlé

Comparé cada cuerpo del Markdown con su nota fuente descontando fecha, nivel de encabezados y viñetas. Las únicas diferencias restantes son la posición de la etiqueta (2) en [250], la separación de dos despliegues en [253], la remisión a la revisión en [259] y la separación y etiquetado de (1)–(2) en [264]. Se conservan los factores y signos. [267] se coloca después de [261], donde se usa la misma malla con otro parámetro $L$. La portada coincide con el comienzo del tomo.

Los SHA de [248]–[252], [262], [264] y [266] coinciden con los citados en sus dictámenes. Cotejé en particular las versiones posteriores de las otras siete notas con las observaciones respectivas.

| Nota y SHA de la fuente integrada | Precisión comprobada |
|---|---|
| [253](revision_253.md) b70802f37078dbd2 | La precisión de orden $5/2$ se atribuye a los sumandos calibrados en la raíz de [160] una vez pagado el cambio. |
| [259](revision_259.md) 91c48856a014aab1 | Se distingue $Z_i$ en inviabilidad, con el ejemplo $2\,1$, y se cubre la distancia uno con signos opuestos. |
| [260](revision_260.md) b0b83da01f3dc4da | Se usa grado uno en los insumos probabilísticos para grados menores y se restringe la tasa al régimen de [87]. |
| [261](revision_261.md) 8c9a6e0e4badaa0e | Se trata la ambigüedad de los redondeos diádicos y se compara por distancia máxima cruzada entre intervalos. |
| [267](revision_267.md) 751f46097f96af2e | Se da el signo de $s_*=\lambda b_\lambda-g(\lambda)$ antes de invocar [208, (3)]. |
| [263](revision_263.md) c0f6819c8284149c | Se impone de nuevo $m\ge\ell^{9/2+\xi}$ para la convergencia normalizada uniforme en rectángulos. |
| [265](revision_265.md) afb4f0a5c0201a82 | Se distingue evaluar $\mathcal B$ por separado de evaluar $g_3+\mathcal B$, donde $J_*$ se cancela. |

Usé los lemas revisados en sus alcances originales. Rehice los balances y las transferencias que siguen, sin presuponer que la numeración coincidente de dos fórmulas garantice la aplicabilidad de sus hipótesis.

## 3. Árbol y traslados de centros

En [251] y [253] los padres son deterministas. [249, (1)] usa la probabilidad del soporte del test en la ley original y [250, (1)–(2)] conserva esa ley al elegir nodos. Para $H\le\ell$ el precio con $H^{-1}$ está presente, y para $H>\ell$ se usa [248] sin pedir que el cargo total sea menor que $d$. La esquina mejorada de [252] mantiene las imposiciones exteriores fijas al estimar cada pareja. La suma lineal sobre las parejas no exige un máximo sobre esas imposiciones dentro de la esperanza.

Recalculé las tablas de las pp. 16 y 21–22. Con $a_d,D_d,x,u,p,y$ de las notas, las cantidades de partida son
$$
 D_d=5/6+y/3-a_d,\quad z=p+5/6+x/3-2D_d,\quad
 \operatorname{pot}(L_H/P_H)=u-y/3+\Gamma .
$$
Al restar las potencias de $P_H$ y evaluar las funciones afines en los extremos $x/\Gamma=-3/2,0,3$ de [251] y $-3/2,0,2,3$ de [253] se verifican las siete cotas en sus intervalos. En particular los máximos de $z$ son $11\Gamma/4-5/6+2\theta$ y $5\Gamma/2-5/6+2\theta$, respectivamente. El término con $n$ se acota usando $u-y/3+\Gamma\le6\Gamma/5$ antes de fijar $n$ y después $\xi$. El piso inferior de $m$ conserva margen porque $1-3\Gamma/2>1/2$. En [253] el tope $3\Gamma/5$ para $y$ da $1+y<6/5$. Los cambios de raíz y las vecinas de las fronteras cuestan órdenes $2+9/40$ y $7/3$, mayores que $13/6$. El resto de las hojas tiene orden $13/6$. Resultan $11/6+10/33=47/22$ y $11/6+1/3=13/6$ con pérdidas arbitrarias.

Para la altura de [75, (1)] el desplazamiento por un error de valor $e_g$ es $k^{2/3}e_g/\sqrt\ell$. En [59, (1)] el error de apoyo $e_b$ multiplica a $\tau(y-x)$. En [209, (1)] la diferencia entre centro exacto y aproximado es
$$
 (j-i)e_g+\big(T(t-s)-\ell(j-i)\big)e_b ,
$$
con errores definidos como exacto menos aproximado. Se usan los índices efectivos y $j-i=K(t-s)+2K^{2/3}(y-x)+O(1+R)$. De ahí las derivas $C(t-s)\pm D(y-x)$ de [260, §3] y la reflexión del mismo paisaje. La tasa en el dominio creciente requiere las perturbaciones y unidades de [87, §1]. Para escalas sólo equivalentes se hace el cambio de variables en compactos y se conserva la convergencia. Se mantienen los perfiles medibles entre semilla y plano. La comparación con el libre usando los mismos relojes queda sujeta a [116].

| Centro | Grado suficiente estricto | Exponente temporal suficiente estricto |
|---|---|---|
| [251] | $87/22$ | $87/109$ |
| [253] | $4$ | $4/5$ |
| [260] | $3q/2+3/4$ | $(6q+3)/(6q+7)$ |
| [265] corregido | $21/4$ | $21/25$ |

Estas transferencias requieren grados fijos y ambas escalas divergentes. En [260] se fija $q>0$ antes del límite. Para $q=5/2$ la cota es $9/11$. Ninguno de estos cálculos da por sí solo una ley central sin restricción de grado.

## 4. Sumas y certificados

En [259, (1)] cada envolvente de dos puntas aporta $-\delta$ y una de vecinas aporta $-Z_i$. [260, (3)] resta la referencia común por separado a cada duración. Dividir por $m$ y por $2\ell m^{2/3}$ da los errores $O_\epsilon(m^{-2/3}\ell^\epsilon)$ y $O_\epsilon(m^{-1/3}\ell^{-1+\epsilon})$. La secante de pérdidas se sustrae de la pendiente libre. La cota (5) se extiende más allá del rango polinómico por (6) desde $m_*=2^{h(q+1/2)}$, donde $\sqrt\ell\,m_*^{-2/3}\le\ell^{-q}$. Hay suma absoluta en escalas de medias ya agrupadas. Quedan fuera de esa afirmación la suma absoluta sobre subconjuntos antes de agrupar y una serie de apoyos a $\ell$ fijo.

En [261] la cota inferior usa $m$ visitas, la superior una semilla con $m$ avances por losa en promedio. Las listas fijan las filas antes de aplicar independencia temporal. La traslación de [261, §3] iguala las esperanzas de cada sumando. Cauchy–Schwarz con el número de orígenes no exige independencia. El truncado omite la cola sin renormalizar y añade su cota antes del logaritmo superior. Comprobé las versiones y secciones de [B] y [C] de la bibliografía. [261] utiliza [223, (2)] en el cierre original. [267] demuestra la variante para cualquier precio a partir de [208, (1)–(3)], sin importar constantes dependientes de un compacto interior. Para $m\ge64$ y $\lambda\ge4$ se tiene $T\ge256$, $2\theta\mathcal V(s)\le3/8$ y $18e^{3/8}<27$. Esto da $27/2$ en (2) tras tomar la raíz cuadrada. La malla con $L=\lceil\sqrt T\rceil$ justifica el ancho de la portada en el rango indicado en §1. Es una cota de error y no una complejidad polinómica de la enumeración.

## 5. Orden cinco medios y cuestiones abiertas

[262, (1)] conserva $-\kappa^2\alpha(1-\alpha)\ell^{-5/2}$ en la pérdida por fila. La segunda diferencia produce $+2\kappa^2ab\,\ell^{-5/2}/m$ para $-\delta$. En [263, (6)–(7)] la cola se toma con el peso $\psi_R$ y $R=\lceil\ell^p\rceil$, $m=\lceil\ell^{p+1/2}\rceil$, $p\ge6$ fijo. Su contribución a la forma es negativa. Un corte abrupto no está justificado. En [265] se divide [262, (1)] por $R/M$ para el bloque determinista de $R=\lceil\ell^{60}\rceil$ dentro de $M=\lceil\ell^{120}\rceil$. Allí el error de fluctuación es de orden $\ell^{-39/2}$ antes de pérdidas. Se contabiliza una sola vez la redistribución. La calibración de cada sitio y cada vecina se promedia sobre posiciones deterministas con márgenes macroscópicos.

Recalculé el signo de [264, (1)–(2)] y [266, (3)–(4)]. El coeficiente de $x^3\log x$ en $G_{1+x}$ es $-2c_0/9$. Al invertir el denominador se multiplica por $\kappa^2$ y luego $\log x=-\tfrac12\log\ell$. Así $L_*=\kappa^2c_0/9\simeq0.006375491670$, $g_*\simeq-0.182135155624$ y $d_*\simeq-0.824156263354$. El desarrollo convergente en las dos variables se refiere al costo individual calibrado $\kappa_{\sqrt\ell}p(\ell)$. El suplemento por primitivas del [dictamen de 266, §5](revision_266.md) y su [segunda lectura](revision_266_variante.md) quedan fuera de esta versión y no son necesarios para las fórmulas impresas.

La pendiente de [265] deja un error normalizado $O_\epsilon(K^{1/3}\ell^{-2+\epsilon})$. Para $z_k=k\ell^{-9/2}(\log\ell)^{3/2}\to z$ finito, el centro $g_3+\mathcal B$ da el corrimiento puntual $-L_*z^{2/3}$ y en el campo se multiplica por $t-s$. Para $g_3$ solo sigue pendiente la combinación de [265, (5)]. La portada conserva esta limitación.

## 6. Reproducción y navegación

La verificación de sólo lectura del generador pasó para 15 capítulos, 53 secciones y subsecciones, 169 fórmulas separadas, 1558 en línea, 62 etiquetas y 332 remisiones numéricas en prosa, de las cuales 103 son internas. Inspeccioné las 49 páginas mediante salidas en memoria, con lectura ampliada de las tablas y fórmulas críticas. Los 558 enlaces del PDF tienen destino definido. No encontré caracteres fuera de página ni pérdidas visibles en las tablas o los despliegues separados.

Hay un desajuste de navegación en la p. 1. «Logaritmo» lleva a intro6, «Certificación de la evaluación», en la p. 4. Su destino temático es intro7, «Qué se conoce en orden cinco medios», en la misma página. Bastaría cambiar el destino de ese botón para el tomo VII. Para distinguir las referencias históricas de las internas conviene identificar la [variante de 261, §6](revision_261.md) al abrir [267] y el [dictamen de 264, §§4–6](revision_264.md) al abrir [266]. Los capítulos [261, §3] y [264] enlazados en el PDF contienen las pruebas de base. El segundo sólo tiene cuatro secciones.
