# KPZ Universality · OSBD cerca del eje

Este directorio `eje/` contiene una investigación independiente de la de la carpeta superior. La **consigna vigente** desde el 14 de diciembre de 2026 es [GOAL_EJE_FORMA_Y_UNIFORMIDAD.md](GOAL_EJE_FORMA_Y_UNIFORMIDAD.md), copiada de la misión elegida por el usuario. [GOAL_EJE.md](GOAL_EJE.md) se conserva como antecedente. La densidad fija y BD bilateral tienen sus propias líneas.

## Prioridad de los dos objetivos

- **A.** Construí aproximaciones certificadas de la forma física $g(\ell)$ para cada orden fijado, con control independiente de las pendientes, consecuencias para altura y campo y análisis de grupos de omisiones. Partí del balance de [157], [160], [161]. Mantené [el mapa de errores](avances/mapa_errores_forma.md).
- **B.** Demostrá TW GUE y la convergencia uniforme sobre compactos al directed landscape con centro exacto para toda sucesión determinista $k,\ell=t/k\to\infty$, sin imponer $k\le\ell^\nu$. Distinguí semilla, perfiles, campo de visitas y cortes de tiempo físico. Inventariá la cadena de [55]–[60], [75], [87], [209] y probá la vía directa y el empalme con el interior. Mantené [el mapa de uniformidad](avances/mapa_uniformidad.md).
- Avanzá en ambos desde el inicio, registrando para cada uno el paso concreto siguiente. Ninguna de las dos metas sustituye a la otra. Conservá el [punto de retorno del equilibrio](avances/retorno_equilibrio_246.md) y dejá en pausa las extensiones de Palm y discrepancias salvo dependencia concreta de A o B. Cada prueba nueva requiere revisión adversarial independiente. Mantené los tomos consolidados con los resultados revisados.

- Al iniciar o reanudar, seguí primero el protocolo de recuperación que figura abajo. Leé también `GOAL_EJE_FORMA_Y_UNIFORMIDAD.md`, los dos mapas y los documentos pertinentes del estado y del registro. Los objetivos y traspasos anteriores sirven para rastrear las pruebas previas. Las rutas son relativas a este directorio.
- Trabajá en español como colaborador de investigación. El estado de la prueba propia se establece con las instrucciones más recientes del usuario, `REGISTRO_EJE.md` y los avances de esta línea. Las claves de [MAPA_EJE.md](MAPA_EJE.md) son locales. Cuando cites otra nota, indicá también la sección o la fórmula y su alcance.
- Escribí las notas y programas nuevos en `avances/` y mantené en la raíz de `eje/` los dos archivos de seguimiento `REGISTRO_EJE.md` y `ESTADO_ACTUAL.md`. Conservá intactos los originales en `notas/`, `tex/`, `pdf/`, `apoyo/` y `codigo/`. No edites archivos fuera de este subdirectorio, incluidos los del otro objetivo. Evitá operaciones globales de Git que puedan afectar el trabajo concurrente.
- Separá lo que se demuestra ahora de los lemas previos auditados, las citas aún sin comprobar, los resultados condicionales y las heurísticas. Si encontrás un error, identificá la primera implicación inválida, sus consecuencias y la mejor reparación posible.
- Llevá por separado la ley puntual, cada signo y el campo uniforme. Indicá centro, escala, perfiles, acoplamiento, secuencias admitidas y pérdidas de potencia. Revisá el paso de cajas deterministas a cajas escogidas con los relojes.
- Tras cada avance o descarte relevante, dejá el archivo matemático y agregá una entrada al registro. Retomá el siguiente paso que pueda resolverse sin esperar nuevas instrucciones. Las metas parciales orientan la búsqueda y pueden sustituirse por un argumento más fuerte.

## Recuperación y continuidad permanente

Por instrucción del usuario del 14 de diciembre de 2026, ante un reinicio, interrupción, agotamiento de créditos o pérdida de contexto, procedé en este orden.

1. Leé [ESTADO_ACTUAL.md](ESTADO_ACTUAL.md).
2. Consultá las últimas entradas de [REGISTRO_EJE.md](REGISTRO_EJE.md).
3. Detectá archivos posteriores a esos dos cortes en `avances/`, incluidas pruebas parciales, revisiones, cálculos y versiones consolidadas. Cotejá el contenido y las versiones además de las fechas.
4. Reconstruí el último estado matemático efectivo con esas fuentes y las últimas instrucciones del usuario. Conciliá diferencias sin dar por probado un borrador ni por revisada una modificación posterior al dictamen.
5. Retomá de inmediato el último problema activo. No vuelvas a una meta ya superada salvo ante una objeción concreta.

Después de cada avance significativo, auditoría importante, cambio de estrategia u obstáculo nuevo actualizá `ESTADO_ACTUAL.md`, con fecha, hora y zona. Incluí objetivos general y activo, resultados más fuertes, último paso probado y auditado, enunciado preciso en curso, estrategia, estimaciones y obstáculos, descartes razonados, referencias por archivo y sección, auditorías pendientes y próxima acción matemática. Distinguí lo demostrado y revisado, lo escrito en revisión, las implicaciones condicionales y las conjeturas. Mantené el historial cronológico completo en `REGISTRO_EJE.md`.

Incorporá periódicamente los resultados ya auditados a los manuscritos consolidados en PDF. Verificá cada integración y anotá en `ESTADO_ACTUAL.md` la cobertura de cada tomo y las notas todavía por incorporar. El mantenimiento es auxiliar y debe ir seguido por la continuación de la investigación.

## Consulta de la línea de densidad fija

La autorización de sólo lectura alcanza también a la investigación de BD bilateral, actualmente en `../KPZ_3_Misiones/bd/` (consultar también `../bd/` si se crea), y a `../CONSOLIDADO_DENSIDAD_FIJA/control/`. Para B se consultan en particular los tomos I–IV y VII de `../avances/objetivo_2/` y los dictámenes actuales. Conservá la misma trazabilidad de las fuentes, verificá la dependencia de constantes, tasas y umbrales y evitá circularidades en ambas líneas.

Por autorización expresa del usuario del 14 de diciembre de 2026, leé al reanudar [EJE_consulta_densidad_fija.md](EJE_consulta_densidad_fija.md) y aplicá sus instrucciones. Se permite consultar **en sólo lectura** todos los documentos, pruebas, avances, revisiones y experimentos de la carpeta superior `OSBD-Codex/`. Conservá la separación de objetivos. Todo archivo nuevo o modificado de esta investigación, incluidas las salidas de programas, debe quedar en `eje/`. No ejecutes procedimientos que escriban en la otra línea.

- Consultá las entradas pertinentes de [../REGISTRO.md](../REGISTRO.md) y el [índice de objetivo_2](../avances/objetivo_2/README.md). Podés volver a consultarlos ante dificultades y leer también [el estado de la línea superior](../ESTADO_ACTUAL.md) cuando exista. Para geodésicas, coalescencia, empates y cambios de extremos priorizá el tomo II. Para equilibrio, perfiles y acoplamientos usá I y VII. Para forma y curvatura usá III. Para discrepancias y contactos revisá [la prueba principal](../avances/prueba_objetivo.md) y VIII–X. Examiná también las aproximaciones fuertes y distinguí muestreo ordinario, por masa y por evento.
- Para cada traslado identificá archivo, sección, versión consultada, hipótesis y estado de revisión. Comprobá que no haya dependencia circular. En el paisaje límite verificá normalización y cuantificadores. En estimaciones discretas dependientes de compactos interiores calculá la dependencia de las constantes cuando $c=(k-1)/t$ tiende a cero. Escribí toda adaptación en `avances/`, sometela a revisión adversarial independiente y registrá también cada obstáculo preciso en `REGISTRO_EJE.md`.
