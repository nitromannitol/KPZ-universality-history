# BD bilateral · Objetivo persistente

Versión 3 del 15 de diciembre de 2026, Santiago de Chile. La nueva prioridad del usuario es **KPZ Universality for Ballistic Deposition and Convergence to the Directed Landscape**. La [versión 2](historial/2026-12-15_1010/GOAL_BD.md) y la [primera](historial/2026-12-15_0010/GOAL_BD.md) quedan para consulta. Los otros programas quedan en segundo plano.

## Problema

Completar la reconstrucción matemática y adversarial desde primeros principios del modelo en $\mathbb Z$, con relojes independientes de Poisson de tasa uno y única actualización
$$
               h_i\leftarrow\max\{h_{i-1},h_i+1,h_{i+1}\}.
$$
Se usa el mismo reloj en los retornos. Demostrar o delimitar rigurosamente las leyes Tracy–Widom GOE para plano y GUE para semilla, el límite de cuatro coordenadas al directed landscape localmente uniforme en el dominio temporal abierto, constantes, exponentes de altura y transversales, varianza asintótica donde esté justificada, y cuando corresponda Baik–Rains y convergencia de geodésicas. Cubrir la vertical y el mayor rango de direcciones demostrado, comprobando [128] antes de extender a compactos de $(-1,1)$.

## Investigación y revisión

Continuar desde prueba_kpz/ y el consolidado. Preservar las versiones originales de las notas, capítulos, cambios y controles. La prueba necesaria para cada resultado de BD debe figurar íntegra en el artículo. Puede usarse una idea de OSBD o del eje sólo con demostración bilateral independiente. No presuponer los resultados inéditos ni el cierre editorial de esos proyectos. No usar [116] §5 como premisa. Comprobar expresamente [117]–[118] y todas las correcciones posteriores. Verificar hipótesis de los resultados externos, versión y fuente primaria.


Organizar lecturas independientes y adversariales sin transmitir a los revisores los dictámenes anteriores. Auditar especialmente la existencia y uso del equilibrio, diferenciabilidad, curvatura y ausencia de facetas, compresibilidad y límite browniano, [108]–[109], ajuste e identificación [112]–[118], [119]–[121], [128], reutilización de relojes y ausencia de circularidad. Una brecha prevalece sobre el trabajo editorial. Intentar repararla y volver a revisar. Si subsiste, indicar con precisión la hipótesis, el eslabón y el alcance en el artículo y en REVIEW.md. No presentar implicaciones condicionales como teoremas incondicionales.

## Entrega

En prueba_kpz/ mantener BD_KPZ.tex, BD_KPZ.pdf, references.bib, sections/, appendices/, README.md, REVIEW.md, DEPENDENCIAS.md, controles/ y CRITICAL_REVIEW.pdf con fuente. Artículo en inglés en LaTeX para especialistas, identificado como *Working draft for discussion*. Incluir presentación del problema, bibliografía, contribución, resultados, guía del argumento, todas las pruebas esenciales, aplicaciones y apéndices necesarios. Sin límite artificial de páginas, sin gestión interna, hipótesis descartadas, autores inventados, prioridades atribuidas ni circulación externa. Revisión final integral, cotejo de fuentes, compilación limpia, bibliografía, numeración, referencias cruzadas y legibilidad. La crítica separada debe destacar objeciones, soluciones, reservas y los puntos que requieren lectura personal. Mantener los registros, fuentes y versiones recuperables. El consolidado histórico y los capítulos parciales no bastan como entrega.
