## Recorrido de la prueba

**1. Identificar el campo a partir de la transición estacionaria.** En los capítulos 27 a 31 se consideran tanto un límite subsecuencial de OSBD como el paisaje de referencia. Un perfil browniano bilateral de varianza 2 con deriva $2u$ conserva sus incrementos y su altura media adicional en tiempo uno es $u^2$. La independencia de los relojes entre regiones separadas permite comparar las corrientes en varios cambios de deriva. Se determinan todos los momentos necesarios y se obtiene un control en variación total al dejar dos huecos gaussianos.

Para recuperar la transición desde datos deterministas se observan alternativamente tramos de entrada y de salida. La lectura puede fallar cuando dos barreras casi se tocan con el perfil en posiciones próximas. Tras promediar sobre traslaciones se obtiene un error $O(\delta^{6/5})$ en una losa de tiempo $\delta$. Esto hace posible la interpolación entre las dos leyes en una partición del tiempo. El paso final usa la [caracterización de Dauvergne y Zhang](https://arxiv.org/pdf/2412.13032v3). El capítulo 32 aplica el resultado a los perfiles iniciales y los caminos óptimos.

**2. Del horizonte a los desacuerdos discretos.** Los capítulos 33 y 34 recuperan la probabilidad de coincidencia exacta en el límite y transportan los desacuerdos a lo largo de la característica. En los capítulos 35 a 40 se prueban las estimaciones para bloques incluso mucho más cortos que $\delta^{-2}$, se distingue la ley de Palm y se obtiene equilibrio local exacto. El último paso localiza intersecciones de caminos casi óptimos en una sucesión de escalas.

**3. Control simultáneo de las pendientes.** En los capítulos 41 a 45 se acota la probabilidad de ver dos cambios de gradiente en un intervalo pequeño de pendientes. Se obtiene el límite del proceso indexado por la pendiente y se clasifican las familias de geodésicas que llegan desde el pasado. Los capítulos 46 a 48 tratan la factorización de los premios, los sitios visitados en un corte intermedio y la separación de distintas direcciones.

**4. Cambiar las condiciones iniciales.** Los capítulos 49 a 52 cuantifican la ventaja de dar altura inicial cero a todas las filas de la semirrecta. Se trabaja con la inversión de la última marca y los récords del equilibrio reflejado.

Los [dictámenes de la identificación](paisaje/revision.md) y los [de las estimaciones a escala finita](revision.md) detallan las objeciones y sus resoluciones.
