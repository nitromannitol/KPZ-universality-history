# Mapa lógico de la cota superior

Auditoría del 15 de diciembre de 2026. Los números entre corchetes son las notas del directorio [avances](../avances/). Los números entre paréntesis en la primera parte corresponden a esas notas y en la segunda al [artículo autónomo](Prueba_varianza_sublineal.md). Se comprueba una cota de varianza en ley ordinaria a tiempo real determinista para el plano, con centro exacto. Todas las inclusiones de dependencias son en sentido de suficiencia, sin afirmación de necesidad lógica.

## 1. La cadena original de (41)

| Fuente | Insumos | Aporte a la prueba |
|---|---|---|
| [001 v2](../avances/001_insercion.md) §§1–4 y 6 | Regla, independencia de columnas e incrementos, fórmulas de Poisson | Construcción, (1), masa (3), contracción y actividad (4)–(5), borrado. Se verifica (2) pero no se usa como cota superior. |
| [002 v2](../avances/002_afin.md) §§1–4 | [001] §§1 y 4 | Dualidad de $v,g$, concentración y sesgo (8)–(9), conexión entre dos puntos (10) mediante (11)–(12). |
| [003 v1](../avances/003_coronas.md) §§1–6 | [002] §§1–4 | Restricción (13) a la concentración de la medida de pendientes, sin suponer no constancia. La prueba contiene la desigualdad de ocurrencia disjunta que emplea. |
| [004 v1](../avances/004_gradientes.md) §§1–4 | [001] §§1 y 4, [002] §§1–3, [003] (13) y forma no constante en el interior | Construcción de precios separados (21)–(22), comparación (23) y testigos en (24)–(25). |
| [005 v2](../avances/005_influencias.md) §§1–3 | [001] y [004] (24)–(25) | Caminos arbitrarios (26), bits y traslaciones (28)–(30), cubo y (31). La ganancia de borrar se controla antes de promediar. (27) es una consecuencia paralela. |
| [006 v2](../avances/006_constante.md) §§1–4 | [001], [002] y forma constante en todo el interior | Tiras y frente de acceso (32)–(35). La potencia de (36) bajo la hipótesis implica la cota logarítmica de esa rama. |
| [008 v1](../avances/008_disyuncion.md) §1 | [005] (31) o [006] (36) según la forma | La función $g$ es determinista. Las ramas agotan los casos, cada una con constante finita para el modelo. Así se obtiene (41). |

Los informes nuevos de [geometría](revision_geometria.md), [influencias](revision_influencias.md) y [disyunción](revision_disyuncion.md) reconstruyen las pruebas con solapamientos. Las verificaciones independientes incluyen [002] §4 y [003] §§4–5, aunque la versión autónoma los reemplaza.

### Resultados adyacentes y circularidad

* [003b v2](../avances/003b_diferenciabilidad.md) §§1–2 refuerza [003]. De (13) solo no se deduce ausencia de átomos por la misma iteración. Para (41) el árbol de [004] usa la cota más débil.
* [007 v2](../avances/007_equilibrio.md) §§1–4 usa [003b] §2 para construir y ordenar equilibrios minimizantes y deducir el límite del flujo. [008] §§2–4 desarrolla atracción, localización de masa y el piso (45). Ninguna de esas conclusiones interviene en (41). Su alcance se examina en [la revisión de la disyunción, §6](revision_disyuncion.md).
* [009 v2](../avances/009_frente.md) §§1–5 usa [002] y piezas de [006] §§2–3 para llegar a contradicción suponiendo forma constante. No usa (41) ni (36). Se puede entonces encadenar [009] con [003]–[005]. Esto agrega las estimaciones de ventanas y el cambio de ley de (48)–(52) sin evitar la entropía de las tiras. Suprimir la rama hipotética por esta vía aumentaría la extensión del artículo.
* Las notas nuevas de centrado [072]–[074] dependen de pasos posteriores al resultado original. Quedan fuera de ambas pruebas. Tampoco se invoca (168) ni una forma parabólica. Los resultados sobre un solo sentido de salto y las cinco notas preliminares son antecedentes de métodos, sin transferencia de hipótesis.

## 2. Prueba reconstruida

Las dos flechas desde la ley de Poisson se desarrollan explícitamente. Se presuponen probabilidad y análisis básicos, en particular convergencia dominada, independencia, condicionamiento, desigualdades de momentos, convexidad elemental y aproximación en espacios de producto.

| Paso del artículo | Usa | Salida |
|---|---|---|
| §1.1 | Ley y cronología | (2)–(4), origen y longitud finitos, momentos a horizonte acotado, alcance de cada lado. |
| §1.2 | §1.1, orden en un par | Contracción (5), promedio en la edad del perfil y control uniforme (6) de la actividad. |
| §2 | §1 | Inserción (7), dos identidades (8). La primera se usa en §7.3 y la segunda permite leer (1) como una cota de solapamiento de dos futuros. |
| §3.1 | §1, superaditividad y composición de caminos | (9)–(11). Cambio de tiempo de la exploración inversa, sin usar §2 ni estimaciones de gradientes de segundo orden. |
| §3.2 | §1.1 y §3.1 | (12). Conector de error $t^{4/5}$ por losas independientes hacia atrás. Reemplaza la inducción a error menor de [002]. |
| §4 | §§1.1, 3 y constancia interior | (13)–(15). Conserva la codificación de [006] y una comparación exponencial de tipo [009]. Esta rama termina aquí. |
| §5.1 | §§1.1, 3 y convexidad | De la negación de (17) a (18)–(19). Réplicas independientes, primera exitosa y una conexión en un intervalo fresco. |
| §§5.2–5.4 | §5.1, (3), (11) y (12) | (20)–(23), dos paradas y conteo temporal. Contradicción que prueba (17) y por iteración (16). El módulo coincide en tipo con [051] (302) pero se demuestra aquí sin invocarlo. |
| §6 | §§1, 3.1, 5 y no constancia | (16) da (25) directamente, sin árbol. (26) y conos implican (24). |
| §§7.1–7.2 | §§1.1, 6 | (27) por extracción a lo largo de listas y suma de esperanzas. Consecuencias separadas (28) y (29). |
| §7.3 | (6), primera identidad de (8), (24) y (29) | Comparación por el número de puntos en una celda. (30) y error cuadrático $O(L^2)$ del promedio espacial. |
| §8 | (29)–(30), error de §7.3 | (31)–(32) probadas en el propio texto. Se obtiene (1) en la rama no constante. Se une con §4 y se cubren tiempos acotados por (3). |

**Comprobación de la dirección lógica.** Las dos rutas comparten sólo la construcción, la actividad y las cotas del §3. Ninguna evaluación de una media temporal de actividad usa (1). La primera respuesta de (8) no requiere sumabilidad uniforme a tiempo creciente de sus cuadrados. El cambio de tiempo sólo usa una cota de primera media y la ecuación de una lista finita. El uso de la concentración de escala $\sqrt{T}$ en las ramas procede de ese cambio de tiempo.
