## Recorrido de la prueba

**1. Una identidad con signo.** Escribimos $V_n=\operatorname{Var}S_n$. El capítulo 1 verifica que al comparar el orden de dos marcas aparece una suma discreta no negativa $D_m$. Con la masa $M_m=v/2+D_m$ queda
$$
            c\,\frac{V_n}{n}=\frac2n\sum_{m=1}^n M_m+o(1).
$$
Los capítulos 2 a 5 usan la cota de presión del Objetivo 1 y obtienen un control de máximos y premios altos sin usar el límite gaussiano. En el capítulo 3 se define la ley ponderada por el contacto. Una parte de la masa tiene integral conocida, lo que normalizará la comparación.

**2. Separar los caminos.** Los capítulos 6 a 11 limitan la probabilidad de que dos competidores disjuntos tengan premios casi iguales y acotan la cantidad de orígenes. Para utilizar esas estimaciones en un punto aleatorio de separación se pasa de los caminos ordinarios a la integral ponderada por una palabra de marcas de costo controlado.

**3. Repetir la comparación entre dos exteriores.** Los capítulos 12 a 18 son el paso central de la identificación. Después de la bifurcación se cuantifica la pérdida por seguir una de las ramas y dirigirse al otro destino. En dos cajas con distintos datos exteriores se fuerza una región interior común donde coinciden las respuestas a las inserciones. La exploración sucesiva conserva las leyes ponderadas. Se obtienen a la vez
$$
 \sup_{n\le m\le2n}|M_n-M_m|=O_{K,p}\big((\log n)^{-p}\big)
$$
para todo $p>0$ y una factorización contra tests Lipschitz del perfil.

**4. Determinar la ley y la constante.** El capítulo 19 suma las diferencias de masas, obtiene $\chi=2M_\infty/c$ e identifica el núcleo de una ecuación para las funciones características. El 20 abre los intervalos de uno en uno mediante convoluciones gaussianas, con control del error. El 21 prueba la desigualdad estricta en el piso de varianza. El 22 compara diferencias segundas a dos pasos en una misma ventana. El 23 aplica [E, §10](../../notas/E/OSBD_limite_singular.md) y la dualidad para la presión puntual.

**Controles.** Los [dictámenes de revisión](revision.md) y los [ensayos preliminares](programa_contacto.md) se conservan aparte. La identificación del paisaje del segundo tomo no interviene en ninguna de estas inferencias.
