# KPZ Universality · OSBD

Este directorio contiene una copia de trabajo de la línea a densidad fija. El objetivo es investigar $k-1\sim ct$ con $0<c<1$. La conversación previa no es necesaria para empezar.

- Para retomar, leé `TRASPASO_OSBD.md`, la entrada más reciente de `REGISTRO.md` y `PRIMER_PROBLEMA.md`. El usuario puede cambiar el objetivo en cualquier momento.
- Las letras A–I y los rótulos identifican las fuentes en `notas/`. Empezá por I §§10 y 13 y A §5. En `MAPA.md` figura el recorrido por las pruebas. Usá `python3 consulta.py I Vacio` o `python3 consulta.py I --seccion 10` para leer selectivamente.
- Trabajá en español como colaborador de investigación. Mantené las convenciones sobre $H^+$, la pendiente y la dirección. Especificá la ley de muestreo y si el control es puntual o localmente uniforme.
- Las notas son borradores. Verificá las implicaciones que uses, rastreá dependencias y evitá emplear como hipótesis un criterio equivalente al objetivo. Separá resultados incondicionales, implicaciones bajo hipótesis, intentos fallidos y preguntas abiertas.
- Conservá las copias de referencia para comparar versiones. Para avances nuevos se sugiere `avances/`. Cuando cierres una sesión de investigación, dejá en `REGISTRO.md` un resumen corto del último paso firme, los archivos creados y la pregunta que sigue.
- Las pruebas computacionales de `codigo/` detectan errores finitos. Una simulación, un límite a ancho fijo o una comprobación de palabras cortas requieren un argumento adicional para dar una cota uniforme asintótica.

## Recuperación y edición permanente a densidad fija

- En cada reinicio o reanudación leé primero `ESTADO_ACTUAL.md` en la raíz. Contrastalo con la última entrada de `REGISTRO.md`, las fechas y contenidos de los avances posteriores y los dictámenes recibidos. Recuperá pruebas e intentos sin registrar. Continuá desde el problema preciso allí identificado respetando los cambios del usuario.
- Actualizá `REGISTRO.md` después de cada avance sustancial. Actualizá también `ESTADO_ACTUAL.md` al cambiar de estrategia, identificar un obstáculo, recibir una revisión importante o modificar el estado de edición. Incluí objetivo activo, último resultado demostrado, enunciado preciso en curso, estrategia, estimaciones y obstáculos pendientes, archivos relevantes, próximo paso concreto, estado de ambos PDF y fecha local de actualización. Indicá las revisiones en curso, faltantes o interrumpidas.
- Guardá los desarrollos del Objetivo 2 en `avances/objetivo_2/`. Solicitá revisión adversarial independiente para las nuevas demostraciones. Separá las candidatas de las pruebas revisadas y resolvé las objeciones sustantivas antes de elevarlas a resultados. Conservá intactas las notas de referencia, el cierre del Objetivo 1 y los originales. Para este trabajo `eje/` es exclusivamente de consulta.
- Mantené al día la monografía y el resumen ejecutivo en `CONSOLIDADO_DENSIDAD_FIJA/`. Incorporá los resultados revisados y sus demostraciones, actualizá índice, mapa, informe de revisión y fuentes, y ejecutá la compilación y los controles reproducibles descritos en su README. Anotá en el estado cualquier desfase o fallo de verificación. La terminación de los PDF no cierra la investigación. Continuá con la siguiente cuestión científica pertinente.

## Sólo para el chat de densidad fija

Rige [GOAL_AUDITORIA_KPZ.md](GOAL_AUDITORIA_KPZ.md). Retomá primero desde ESTADO_ACTUAL.md y auditá la prueba del paisaje y sus dependencias en avances/auditoria_kpz/. La línea de tiempos locales está en pausa. Restringí las tareas, los barridos y la reanudación a densidad fija. Quedan excluidos eje/, bd/ y KPZ_3_Misiones/, de sólo lectura. Estas instrucciones de auditoría y reanudación no se aplican a los chats de esas carpetas.
