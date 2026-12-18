# Cerca del eje · Expansión de la forma y convergencia sin restricción polinómica

Consigna para el chat de `OSBD-Codex/eje/`. Todas las rutas son relativas a `eje/`. Versión inicial del 14 de diciembre de 2026.

## Cambio de prioridad

Al activar este objetivo, leé el estado, las últimas entradas de `REGISTRO_EJE.md`, los archivos posteriores y las revisiones. Guardá un punto de retorno del trabajo sobre los equilibrios, las brechas de Palm y las discrepancias microscópicas. Conservá esos resultados como herramientas y pausá su extensión salvo dependencia concreta de los dos objetivos siguientes. Dejá registrada esta prioridad en `AGENTS.md` local y en `ESTADO_ACTUAL.md`. Escribí sólo en `eje/`, con notas nuevas en `avances/`. Mantené intactos los originales y el historial.

Los objetivos A y B son independientes. Desarrollá ambos desde la primera etapa. Si uno se atasca, dejá escrita la estimación faltante y avanzá en el otro. Un desarrollo de orden fijo no basta para resolver B. Una prueba de B con centro exacto tampoco resuelve A.

## Punto de partida que hay que verificar

Relojes de tasa uno y regla de esquina unilateral $h_i\gets1+\max(h_i,h_{i-1})$. Usá $\ell=t/k$, la forma por columna $g$ de [56] y $b_\ell\in\partial^+g(\ell)$. En la notación de [208], la forma por unidad de tiempo es $G(c)=c g(1/c)$. Revisá el paso entre $k$ columnas y $k-1$ avances al cambiar de geometría.

- Tomo I, [55]–[60], [75], [87], [209]. TW GUE y convergencia uniforme en compactos con forma exacta para $k,\ell\to\infty$, $k\le\ell^\nu$ con grado fijo. Comprobá la ley de perfiles, los extremos y el alcance de cada estimación.
- Tomo II, [114]–[116], [137], [143]–[163]. Se dispone del desarrollo candidato
  $$
  g_3(\ell)=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}-c_{\rm fis}/\ell^2,
  \qquad g-g_3=O_\epsilon(\ell^{-21/10+\epsilon}).
  $$
  Recalculá la reducción al término de interacción, incluido el signo. [161] da $a<39/49$ con tres correcciones. El acoplamiento con Poisson LPP en los mismos relojes hasta $a<6/7$ es una cuestión distinta.

## A. Desarrollo asintótico de la forma física

**Meta.** Para cada orden fijado $q$, construir una aproximación reproducible $g_{[q]}$ con resto $O_\epsilon(\ell^{-q+\epsilon})$ o mejor, y estimar independientemente las pendientes necesarias para el campo. Buscá coeficientes explícitos, representaciones probabilísticas o algoritmos con error certificado. No presupongas analiticidad, semipotencias puras ni convergencia de una serie infinita.

**Primera sesión.** Abrí [157], [160] y [161]. Reconstruí el balance que produce $21/10$. En una tabla por término indicá longitud de bloque, recorte, pérdida por unión, exponente, dependencia y mejora requerida. Separá los errores individuales, los de pareja y los de tres o más visitas. Resolvé la optimización de parámetros con desigualdades exactas y verificá qué impide llegar a $5/2$. Intentá mejorar al menos una cota activa y escribí la prueba o el obstáculo preciso.

1. Buscá primero cualquier mejora estricta sobre $21/10$, con meta intermedia $q=5/2$. Revisá si el término siguiente nace de la corrección de pareja, de visitas más lejanas o de interacciones múltiples. Para identificar un coeficiente de orden $5/2$ necesitás un resto menor o un límite renormalizado. Una cota de ese orden por sí sola no lo determina.
2. Investigá una expansión por grupos de omisiones. Definí el costo conjunto de imponer visitas en un conjunto finito. Aplicá diferencias por inclusión y exclusión en volumen finito. Determiná qué términos se anulan por separación y cuáles sólo se hacen pequeños. Controlá la suma sobre posiciones, distancias, tamaños y frontera antes de intercambiar límites. Verificá la dependencia por la geodésica que selecciona las omisiones. Si el esquema falla, intentá una ecuación de renovación con restos uniformes o aislá la primera contribución no regular.
3. Para cada mejora calculá el centrado de la altura y del campo. A escala $\sqrt\ell k^{1/3}$, el costo puntual es $k^{2/3}|g-g_{[q]}|/\sqrt\ell$. Para $k=t^{a+o(1)}$, el criterio suficiente es $a<(6q+3)/(6q+7)$. A $q=5/2$ resulta $a<9/11$. Para el campo controlá además $\sqrt\ell K^{1/3}|b_\ell-\widehat b_\ell|$ en las coordenadas del tomo I. No derives el resto formalmente. Para las ventanas críticas, distinguí umbral garantizado de umbral óptimo y calculá signo y corrimiento cuando proceda.

## B. Eliminar $k\le\ell^\nu$ con centrado exacto

**Meta.** Para toda sucesión determinista $k\to\infty$ y $\ell=t/k\to\infty$, probar
$$
\frac{h(t,k)-kg(\ell)}{\sqrt\ell\,k^{1/3}}
\Rightarrow \mathrm{TW}_{\rm GUE}.
$$
Establecé además el límite conjunto al directed landscape uniforme sobre compactos de $s<t$ en la notación del teorema B del tomo I, con centro y pendiente exactos. Especificá perfiles, topología y acoplamiento. Verificá por separado la formulación en tiempos físicos [209]. Empezá por semilla si la uniformidad en los perfiles requiere otro argumento.

**Primera sesión.** En [55]–[60], [75], [87] y [209] inventariá cada uso del grado fijo, desde sus lemas de entrada. Distinguí límites cualitativos, tasas, constantes y umbrales ocultos. Probá en papel las familias $k=\lfloor t/\log t\rfloor$ y $k=\lfloor t/\log\log t\rfloor$. Identificá el primer fallo efectivo, aunque sea anterior al paso que menciona $\nu$.

- **Vía directa.** Procurá una cota que tienda a cero uniformemente cuando $\min(k,\ell)\to\infty$. Localizá en cajas relevantes, usá composición y escalas intermedias. Revisá las uniones sobre sucesos raros y las cajas elegidas con los relojes. No sustituyas $\nu$ por una función divergente sin controlar su efecto.
- **Vía de empalme.** Consultá en solo lectura los tomos I–IV y VII de `../avances/objetivo_2/` y los dictámenes recientes de `../CONSOLIDADO_DENSIDAD_FIJA/control/`. Estimá cómo degeneran constantes y umbrales al tender $c$ a cero. Buscá un régimen $k\ge\ell^M$ para un $M$ fijo que se solape con el régimen del eje. Una tasa $C(c)T^{-\alpha(c)}$ sólo sirve si controlás los dos factores y el umbral de validez. Si no hay solapamiento, ensanchá explícitamente uno de los rangos.
- **Escalas.** Estudiá $G''(c)\sim-1/(2c^{3/2})$, $\chi(r(c))\sim1/(2c)$, $\sigma(c)\sim c^{-1/6}$ y $\tau(c)\sim2c^{2/3}$ como metas a probar o corregir. Contrastá [208]–[210] y la convención de la línea interior. Las estimaciones de curvatura media no dan automáticamente el equivalente puntual. Compará centros en coordenadas exactas antes de despreciar redondeos.

Si B se resuelve y la prueba interior es válida, deducí el teorema unificado para semilla con $k\to\infty$ y $\limsup(k-1)/T<1$ usando la forma y escalas dependientes de la dirección. Etiquetá toda conclusión que dependa de la otra auditoría. No extrapoles la hipótesis sobre perfiles del eje al interior.

## Continuidad y entregables

Conservá en `avances/` un mapa de errores de A y un mapa de uniformidad de B, más notas numeradas, objeciones y reparaciones. Actualizá `REGISTRO_EJE.md` y `ESTADO_ACTUAL.md` en cada avance con un próximo paso concreto para cada frente. Ante un reinicio comprobá revisiones y versiones posteriores. Mantené los tomos en PDF y las fuentes al día con las pruebas revisadas. Consultá la raíz y `../bd/` sólo en lectura, indicando archivo, sección, versión e hipótesis de cada traslado. Si hay un bloqueo, preservá el mejor rango demostrado y formulá el lema suficiente más débil que lo mejora. Continuá con la investigación más allá de la planificación inicial.
