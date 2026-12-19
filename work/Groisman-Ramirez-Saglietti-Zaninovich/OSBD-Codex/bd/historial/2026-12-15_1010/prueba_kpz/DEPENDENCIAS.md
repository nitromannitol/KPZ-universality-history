# Dependencias de la reconstrucción

Las rutas abreviadas a notas [NNN] se resuelven en ../avances/ y en la copia congelada ../historial/edicion_2.5/avances/. Para los controles rigen los nombres análogos bajo ../revisiones/. La auditoría de varianza se cita en la edición autónoma de 16 páginas del 15 de diciembre. Este mapa documenta la procedencia. Los capítulos contienen las pruebas y usan sólo los precedentes expresos de la reconstrucción y las fuentes externas allí indicadas.

## Capítulo 01 · Relojes

* §§1–3. [001] v2 §§1, 4 y 6 y [002] v2 §1. La regla del cruce se escribe desde los saltos permitidos. Compensación en la coordenada local para gradientes iniciales de primer momento, sin estacionariedad temporal. Se explicitan la asociación y el orden en los dos destinos.
* §4. [002] v2 §§2–3. (1.6) acota las respuestas de la exploración inversa. (1.8) fija el centro sin premisa de curvatura.
* §5. [002] v2 §4. Necesitamos la tolerancia propia de (10), más fina que la elegida para la auditoría de varianza. Se conservan la proporción de tiempos y el control uniforme en todos los precios del argumento original. (1.11) incluye fallo de acceso.

## Capítulo 02 · Diferenciabilidad

* §§1–4 usan (1.2), (1.8), (1.10), (1.11). Se combinan [003] v1 §§1–3, [003b] v2 §1 y [051] v1 §§1–3 con las dos paradas de la auditoría §5.3. Se cambian los exponentes a 12, 60 y 200. La salida es (2.1) con átomos admitidos al comenzar. La masa exterior mínima de (13) aislada tendería a cero, por eso se necesita una comparación relativa.
* §§5–6. [003] v1 §§5–6. El producto para sublistas con marcas disjuntas se demuestra aquí para usarlo en otros capítulos. Los intervalos prolongados de (2.8) no entran en esos certificados. Antecedente metodológico de las franjas en el problema de crecimiento dirigido de Janjigian, Rassoul-Agha y Seppäläinen, [§§4–7](https://arxiv.org/pdf/2611.33433), y adaptación unilateral de OSBD en ../../avances/objetivo_2/forma/. Ningún teorema de esos modelos es una premisa.

## Capítulo 03 · Equilibrio

* §§1–3. [007] v2 §§1–3 y [008] v1 §2. Usa (1.2), (1.3), (1.7), (1.8), la diferenciabilidad de la proposición 3 y la conservación. No se impone unicidad de equilibrio por la sola prescripción de la media.
* §§4–5. [016] v1 §2 y [128] v1 §2. Las tasas (3.4) y la martingala (3.5) sólo usan estacionariedad y primera media. Se formula (3.7) para desplazamientos de prueba cualesquiera con margen frente al borde.

## Seguimiento editorial

Capítulo 01 v1 con control favorable en controles/01.md. Se incorporan en v2 la independencia conjunta de las entradas respecto del futuro común, el alcance a tiempos prefijados y el requisito de lectura finita para hablar de origen óptimo. Original conservado en historial/v1/.

Capítulos 02 v1 y 03 v1 con controles favorables en controles/02.md y 03.md. En 03 v2 se indica expresamente el carácter determinista de la escala y el tratamiento de una marca en el extremo temporal revelado al retroceder. Versión inicial en historial/v1/.

## Capítulo 04 · Franjas

* §§1–3. [132] v1 §§1–4 y su antecedente [128] v1 §§4–5. Insumos internos en la construcción compacta, lema 5 y el acceso del capítulo 01. No se usan las cotas de gradientes en precios interiores para el caso de precio terminal.
* §§4–5. [132] v1 §§5–6. Nuevo argumento de volumen polinómico desde (1.10)–(1.12) con dos precios por sentido, las fronteras de §1.1 y el cambio de densidad de §2.3. El caso interior casi afín se aplica con una reserva más estrecha en el capítulo correspondiente. El dictamen de 132 se refiere a la nota, no a esta edición.

## Capítulo 05 · Gradientes

* §1. (2.1) y (4.10) permiten usar una sucesión explícita de precios en las comparaciones de [004] v1 §§2–4 y [013] v2 §1, como en la auditoría de varianza, §6. Se conservan (5.2) y su tolerancia para reusarlas con otras fechas en la activación. No se presupone un piso de potencia de la curvatura.
* §2. [010] v2 §§1–2. Sólo se requiere (5.4) en la punta de llegada para el argumento de energía.
* §3. [016] v1 §1, [083] v2 §§2–3 y final de §5. Basta la tasa anterior al cierre de la recurrencia. Esta ruta prescinde de [028], [077] y de toda tasa de aproximación al equilibrio.


## Capítulo 06 · Separación exterior

* §§1–3. [081] v1 §§2–4 para la identidad de suma de cambios y la monotonía de clase. [085] v1 §§1–2 para el cálculo a distancia creciente con una columna omitida y los cuatro cambios con una marca. Sólo usan (1.1)–(1.5) y el primer momento para (6.2).
* §4. [134] v1 §§1–2, con (5.1). Se truncan por separado la altura de la prueba convexa y los gradientes ordinarios al cerrar por separado en las dos orientaciones. Se necesita fallo arbitrariamente pequeño de potencia para el control previo de precios vecinos.


Capítulo 04 v1 favorable en controles/04.md. En v2, $\omega\ge0$ explícito como tolerancia y lectura retrospectiva del desplazamiento desde la llegada en el sentido espacial opuesto. Se conserva el original en historial/v1/.


## Capítulo 07 · Pares y marca de cambio

* §§1–2. [046] v1 §1 y [082] v1 §§2–3 con [087] v1 §1. El precio terminal es ya el necesario para el piso de la varianza. El cono y la ocurrencia disjunta se aplican a las dos reglas.
* §§3–4. [082] v1 §§4–5 y [087] v1 §§2–3. Usamos una única compresión en las dos pruebas, orientada hacia el futuro y moviendo la propia marca de cambio, lo que permite incluir edades de partida pequeñas. La pérdida logarítmica inicial exige sólo los conos, el conteo a edad corta y la unicidad de la marca. El control posterior de $N_\rho^+$ pagará la misma ganancia sin pérdida.
* §5. [082] v1 §§2 y 7, [087] v1 §4. Aplicamos directamente la tasa del capítulo 05 antes del cierre de [083]. El piso con pérdida logarítmica en edad es incondicional en este punto. Antecedente de la mejora al separar dos orígenes en [planar.tex, líneas 1177–1667](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), sin intercambiar los conectores o hipótesis del caso no dirigido.


Capítulo 05 v1 favorable en controles/05.md, con autorrevisión parcial del uso de los niveles. Se indica en v2 la separación del precio auxiliar en (5.3). Original en historial/v1/.


Capítulos 06 y 07 v1 favorables en controles/06.md y controles/07.md. En 06 consta la autorrevisión parcial de la operación local. En 07 v2 se especifican el prefactor constante, la validez del silencio en la imagen aun cuando la edad original es corta y la constante del lema 12. Para la lectura con penalización, el paso a $\tau$ fijo sigue requiriendo la activación con un margen de gradientes acorde. El original está en historial/v1/.


## Capítulo 08 · De las diferencias espaciales a los orígenes y la altura

* §§1–4. [135] v1 §§1–5. La única hipótesis adicional es (8.1). Usa §2.5 para dos certificados de óptimos con orígenes disjuntos y §1.4 para finitud. No usa [030], [032] ni el control de contactos de [086]. Se localizan los orígenes o un corte prefijado.
* §5. [134] v1 y [135] v1 §6 con la mejora de la adenda en revisiones/135.md. Usamos (6.6) y la integración sobre tiempos deterministas en (1.5). La prueba del piso logarítmico en (8.11) sustituye [032] §3. Tras el paso espacial sin pérdidas se reutilizarán (8.3) y (8.9) con otro $A$.


## Capítulo 09 · Geometría en el interior

* §§1–3. [132], [133] v1 con la adenda de edad finita en revisiones/133.md y el parámetro de nivel tangente de la adenda en controles/activacion.md. El umbral en (9.1) usa el caso $|I_q(e^{-L})|\ge e^{-o(\sqrt L)}$ y una sola prueba de piso (7.9). Las dependencias necesarias son §1.5, (4.10), la proposición 6 y el capítulo 07. La segunda pasada por el argumento de competencia no presupone continuidad de $v'$.
* §4. [135] v1 sin activación. Para el programa de la demostración basta (9.2), aplicable aun con desplazamientos logarítmicos pequeños. [136] v1 da una mejora no utilizada de (9.7), con más trabajo de comparación de precios.


Capítulos 08 y 09 v1 favorables en controles/08.md y controles/09.md. La última frase de 09 describe el plan del artículo.

## Capítulo 10 · Travesía alta y dos listas disjuntas

* §§1–5. [086] v1 y fuentes/activacion.md v1 §3, revisada en controles/activacion.md §§2–3. Para (10.3) usamos directamente (9.2), la tolerancia sublineal de (1.11) y §7.1 para la regla de pares. Cada regla tiene un umbral propio. El programa de mezcla es finito. No se presupone una tasa de grandes desviaciones. El recurso a una travesía rara en una región reemplazada tiene antecedente en [planar.tex, líneas 480–714](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex).


## Capítulo 11 · Retirar un intervalo

* §§1–6. [086] v1, fuentes/activacion.md §§4–5 y controles/activacion.md §4. En la reconstrucción usamos sólo datos iniciales de banda determinista a edades finitas y $|j-i|=1$. El insumo de separación de precios en (11.6) se deduce de (8.11) y se usa con (5.2). La proposición 19 se completa en 12. En este punto (11.3) vale con el factor $\mathcal A$ finito que aún hay que acotar uniformemente.


## Capítulo 12 · Activación

* §§1–6. [086] v1, fuentes/activacion.md §§6–7 y controles/activacion.md §§5–7. En (12.6) basta la existencia de la travesía dentro de la región sustituida y una prueba condicional de ausencia de dos listas con puntas en un tubo mayor, sin condiciones intermedias. La selección usa la unión sobre secuencias prefijadas en el §3 y la eliminación de la elección mediante suma en el §6.
* §7. fuentes/activacion.md §8, sólo la transmisión a edades finitas. El cierre de la proposición 19 no usa atracción ni equilibrio.


Control 10 favorable en controles/10.md.

## Capítulo 13 · Control sin logaritmos

* §1. [085] v1 §6, con (11.3) a todo peso de logaritmo de módulo raíz y el coste puntual de la activación para $D'_k$. Variación respecto del truncamiento original. Se elige $\theta$ según el nivel y se consigue la norma $C(\sqrt{np}+p^2)$ antes de conocer las escalas. Es más débil que Bernstein de [129], que en su demostración original depende de la curvatura. 
* §2. [087] v1 §§2–4 y fuentes/activacion.md §9. Invertir después de retirar por (1.5), intercambiar grupos según el sitio de referencia y usar el futuro estricto de (11.1) en esa orientación. No se usa tasa de convergencia al equilibrio.
* §3. [090] v1 §2 con el movimiento de la marca propia del lema 12. En esta versión la separación espacial mínima de las familias sólo ha de ser positiva.


Controles 11, 12 y 13 v1 favorables. En 12 v2 se deja una columna más al prolongar por espera los fragmentos de la prohibición de largo. En 13 v2 el último nivel puede aportar un prefijo interno adicional y se indica el abierto al pasar al equilibrio. Originales en historial/v1/. La extensión del peso a un módulo mayor de [137] no se usa en (13.1).


## Capítulo 14 · Un cruce

* §§1–4. Nueva prueba de fuentes/cruce.md v1 §§1–2 (C1)–(C6) para [088] v1 §6. Usa (13.2) a un solo precio y (8.3) con la pendiente de comparación sin cambiar en la ventana. La oposición de signos se deduce de Jensen e independencia. No se utiliza la estimación (610), ni el control de un equilibrio a precio móvil, ni [137].
* §§5–6. (C7)–(C9) de la fuente, [088] v1 (620), [089] v1 (624) y [135] v1. El test de varianza condicional sólo pide un corte fijo antes de la integración. Las escalas son deterministas. La potencia del corolario 23 incluye la vertical con todas las constantes uniformes en torno a ella.


## Capítulo 15 · Semilla

* §§1–5. fuentes/cruce.md v1 §4, (C10)–(C14). Sustituimos la entrada de [089] v1 §§1–3 por la comparación de orígenes a paso común en la regla de pares en ambas orientaciones y volvemos al núcleo clásico con (7.1), (5.1), (5.3). El traslado de un sitio se controla con normas de todo orden.
* §6. Mismo archivo §5, (C15)–(C16), omitiendo el cambio de precio al ampliar en uno la ventana inicial en (15.1). El flujo de equilibrio es exacto para el precio original con cualquier destino fijo. Dictamen favorable de la fuente y su adenda en controles/cruce.md.


## Capítulo 16 · Proyecciones libres

* §§1–2. [090] v1 §1 con el sesgo (15.6) como único piso. No se necesita (C19) de fuentes/cruce.md ni la varianza de la semilla para probar que la media límite es estrictamente negativa.
* §§3–4. Variante de [090] v1 §§2–4 con segunda punta libre y desplazamiento de una fracción de la primera ventana en lugar de un múltiplo del premio, desarrollada en fuentes/ganancia.md. Se usan (13.4) con penalización nula, el producto de §2.5 y el techo de (15.5). Basta la estimación de impacto de dos intervalos y se obtiene el orden lineal por separación con un hueco. La idea de proyectar los conjuntos de ceros tiene como antecedente [planar.tex, líneas 1758–1902](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex).
* §5. [090] v1 §4, con (8.9) aplicado sólo en un número fijo de cortes deterministas.


## Capítulo 17 · Ganancia y no degeneración

* §§1–2. Variante de [090] v1 §§5–6 por una cantidad de repeticiones dada por el cociente de anchos espaciales de las dos escalas. Se evita una segunda inclinación para corregir el desplazamiento. (17.3) usa la cota ya obtenida en (17.1) con centro entero en cada corte.
* §3. Adenda de fuentes/cruce.md v1 tras (640), controlada en controles/cruce.md. El caso de semilla usa la misma prueba. Se omiten las vías por fijación de [089] y por reordenación de las sumas en (C17)–(C19) de la fuente, independientes y de interés si se quiere el piso antes de (17.1).
* §4. [092] v1 §1, (661). El sesgo de la recta se deduce tras la ganancia, el de la semilla se demostró antes y se usó en (16.2).

* La versión 2 de 17 precisa que en (17.5) se permite un umbral dependiente de $\gamma$. Ver controles/17.md §3 para una versión con umbral común. El archivo auditado sin esa frase queda en historial/v1/.

