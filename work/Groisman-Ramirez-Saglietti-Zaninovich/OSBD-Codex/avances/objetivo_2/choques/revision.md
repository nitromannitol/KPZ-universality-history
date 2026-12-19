# Revisión de las pruebas sobre choques

## 1. Semiejes, acoplamiento y seguimiento

Dictamen independiente de **auditar_ramas_choque** sobre [exterior](exterior.md), [acoplar](acoplar.md) y [seguir](seguir.md). Favorable con una corrección incorporada. La escala auxiliar $\sqrt{t/\delta}$ podía quedar debajo de una fila para $1\le t<\delta$. En los umbrales, las coronas y las interpolaciones se usa su máximo con uno. Se verifica comparabilidad con la escala declarada con las constantes del compacto. El dictamen verificó el orden de límites de las listas exteriores, la ganancia del telescopio con el mismo exterior, la extracción por proyecciones sucesivas y la aproximación por los dos valores de entrada bajo el sesgo.

## 2. Dos regímenes para la pareja de posición y altura

Dictamen independiente de **auditar_doble_choque** favorable para la reparación de [seguir §§3–4](seguir.md), [corto](corto.md), [doble](doble.md) y [crítico](critico.md). Se verificaron las potencias en la estimación por coronas, el paso de valores a tiempos fijos al acoplamiento de toda la trayectoria, las dos normalizaciones gaussianas y el recobro del precio desde el encuentro aleatorio. El acoplamiento de (ChoqueFuerte) conserva los mismos brownianos para un intervalo de pendientes fijo en todos los tamaños. En (ChoqueCritico) se acopla para cada tamaño y par de pendientes, con parámetros uniformes.

## 3. Segundo orden

Dictamen independiente de **auditar_segundo_choque** favorable sobre [ventanas](ventanas.md), [tubos](tubos.md) y [resto](resto.md). El control de mezcla de los bloques cuesta $O(R^{-5/48})$, el transporte desde el corte final cuesta $O(R^{-1/36})$ en norma y los pesos iniciales conservan segunda norma acotada. Las independencias se verificaron antes de usar los sucesos favorables de cada marginal y luego al completar condicionalmente las copias. Se fijó explícitamente un ancla inicial determinista en ellas. La comparación del proceso es válida para las lecturas crudas y para los momentos mixtos indicados.

## 4. Deriva grande en el paisaje

**auditar_paisaje_choque** verificó [continuo](continuo.md) y [transferir](transferir.md). El dictamen es favorable en los dos alcances declarados. El control directo en toda la trayectoria tiene las dos potencias gaussianas $u^2t^{1/3}$ y $u^4t^{-1/3}$ en sus rangos respectivos. Para la transferencia del segundo orden se toma primero una separación fija en las unidades características. Se comprobó el signo entre lado y pendiente, el cambio de escala temporal, las normalizaciones de las dos gaussianas y el uso de la uniformidad de (SegundoChoque). Se precisó la completación de los brownianos de entrada, que no implica independencia exacta respecto del resto en la ley original.

## 5. Integración de los capítulos 229–239

Revisión favorable de **auditar_tomo_xi** con una precisión en la introducción que se incorporó. El descuento del segundo orden usa la altura $Y$ con corrección por la posición aleatoria y las leyes individuales de Baik–Rains corresponden a las dos combinaciones $Y\pm V/2$ con su propio origen y su propia escala. Se verificaron la coincidencia de los capítulos con las notas, el sesgo por unidad, las tasas y las independencias, y en la transferencia el uso de (ChoqueCritico) primero a $l$ fijo.
