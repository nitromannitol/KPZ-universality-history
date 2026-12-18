# Cambios para quien lee la versión estable 1

[BD_KPZ.pdf](estable_20261215/BD_KPZ.pdf) · [CRITICAL_REVIEW.pdf](estable_20261215/CRITICAL_REVIEW.pdf) · [Huellas de la copia](estable_20261215/SHA256.txt)

Se congelaron el 15 de diciembre de 2026 a las 17:44 en Santiago de Chile. Se citan siempre los **folios impresos de la versión estable**, también al describir desarrollos. El folio 1 del artículo es la hoja 10 del PDF. Los dos PDF y sus fuentes originales se conservan sin modificaciones.

**Actualización en una sola página.** La [hoja de precisiones para la primera lectura](desarrollo/Precisiones_v1.pdf) reúne los dos puntos matemáticos. Sus once enlaces van a la copia estable. Corresponde al folio nuevo 33 del [informe de desarrollo](desarrollo/CRITICAL_REVIEW.pdf). Podés seguir anotando sobre los dos PDF originales.

## Qué volver a mirar

**No se identificó una laguna abierta que afecte los teoremas A–E en la ruta del artículo.** Este juicio se refiere a la revisión interna. La demostración usa §§47–48 en lugar de [116] §5. El control específico de §§32–36 detectó una afirmación que corregir en el **folio 18 del informe**, sin efecto en la demostración del artículo.

| Folio estable | Pasaje | Relevancia para tu lectura |
| --- | --- | --- |
| 86 | Proposición 23.1 y (23.1) | **Releer el cuantificador.** Las fracciones son deterministas y hay un margen común $a>0$ para $\beta'$, $\beta-\beta'$ y $1-\beta$. Se puede elegir la consulta mirando los relojes. El supremo en fracciones y listas se toma fuera de la probabilidad. |
| 91, 102–103 | §§24.5 y 27.4 | Verificar que los intervalos de los ensayos se fijan de antemano por centro candidato. En la aplicación los cuatro cortes dejan tres separaciones de al menos $0.1S$, en ambos sentidos de lectura. |
| 130, 133 | §§34.4 y 35.4 | La prueba cubre los estados con $p_D=0$ sin presuponer una relación con $m_D$. En este modelo la proyección satisface además $p_D=0\Rightarrow m_D=0$. El acoplamiento y los presupuestos cuantitativos no cambian. |
| 150–151, 154–155 | (42.2) y lema 44.1 | Precisiones de medibilidad y de la información disponible en cada lectura. Se conservan las estimaciones. |
| 162, 164 | Teorema 47.1 y (47.6) | Contexto bibliográfico del criterio y de la comparación de Monge. No cambia la prueba. |
| 13–14 de la revisión | §5.1 | Ver §12.1 de la hoja nueva para los contraejemplos sin margen final o intermedio en (23.1). |
| 18–19 y 32 de la revisión | §§6.3–6.4 y 11 | **Corregir el encabezado «Puede haber $p_C=0<m_C$».** Se refiere a una posibilidad permitida por el argumento abstracto. En las medidas concretas de BD sólo puede ocurrir la discrepancia de soporte **antes** de proyectar. Ver la prueba más abajo. |

## Registro de desarrollo

### 15 de diciembre de 2026 · Primera separación de versiones

- Se recuperaron las 78 fuentes exactas de los dos PDF a partir de sus huellas de compilación. La carpeta [estable_20261215](estable_20261215/) tiene 99 archivos verificados por su [manifiesto](estable_20261215/SHA256.txt). Las copias de los dos PDF en la carpeta superior son idénticas a las conservadas allí. Todo trabajo posterior usa [desarrollo](desarrollo/).
- En el folio 86 se reemplaza «fractions with gaps bounded away from zero» por la condición explícita sobre los tres márgenes. Si $\beta=1-T^{-3}$, $r=0$ y las dos listas son planas, la última rebanada de tiempo físico $T^{-2}$ no contiene marcas en toda la ventana con probabilidad tendiente a uno. Entonces $p_z=z$. Dos sitios muy alejados pueden tener distintos antecedentes a tiempo $T/2$ y por ello hay dos vecinos con antecedentes diferentes. Esto refuta la versión sin el último margen. El [informe](controles/referee/contraste_intrinseco.md) da los detalles y el ejemplo sin margen intermedio. La aplicación de los folios 102–103 respeta los tres. El alcance de los teoremas principales se conserva.
- El [control de barreras](controles/referee/contraste_barreras.md) motivó precisar la medición de la salida de la franja por un supremo sobre compactos y la determinación de los datos de la regla de lectura. El [control de picos](controles/referee/teorema_picos.md) motivó la indicación más explícita del alcance de dos antecedentes externos.

### 15 de diciembre de 2026 · Soporte de los pesos de respuesta y separación

- En el fondo completo puede ocurrir $\Pi_k(u)=0<\mathcal H_k^\sharp(u)$. La respuesta local puede ser positiva aunque al insertar una marca haya un empate que impida la separación. El [dictamen de la comparación](controles/referee/contraste_comparacion.md) detalla un ejemplo de probabilidad positiva.
- Tras observar sólo la celda $C$ y su exterior el enunciado correcto es $p_C=0\Rightarrow m_C=0$ casi seguramente. Para casi toda pareja de la celda se puede realizar el cambio de cuatro columnas en un intervalo muy corto que conserve la arista dentro de $C$. Con una cantidad finita de marcas elegida según el fondo se fuerza la separación en la misma celda con probabilidad estrictamente positiva. Sin imponer el éxito, la renovación preserva la ley dado el exterior. Ver la [prueba detallada](desarrollo/controles/verificaciones.md) y §§6.3 y 12.2 del informe en desarrollo.
- No se obtiene una cota uniforme del cociente. Para ello el artículo usa una duración fija $L$ que permite salir de la celda y una estimación por proyección y recorte. El argumento de los folios 129–134 sigue siendo válido incluso si no se utiliza la implicación cualitativa. En desarrollo se corrige la afirmación en español, se incluyen las dos pruebas y se precisa el alcance de las frases de los folios 130 y 133 del inglés.

### 15 de diciembre de 2026 · Correspondencia después de las verificaciones

- Los [controles pendientes](desarrollo/controles/verificaciones.md) se completaron. Se conserva la prueba de §§47–48. Sigue la reserva sobre la vía alternativa, que no se emplea en la identificación. La distinción entre las dos tasas de §37 y el argumento de diferencias segundas en §38 no requieren cambios.
- El [cotejo de numeración, imágenes y fuentes](desarrollo/controles/diferencias.md) comprueba la integridad de los archivos congelados. Los 724 rótulos del [artículo de desarrollo](desarrollo/BD_KPZ.pdf) y los 47 títulos de sección o subsección ya existentes en el informe conservan número, folio inicial y destino. Se agrega sólo el §12 en el folio 33 del informe de desarrollo.
- Hay cambios visuales de composición en los folios 134, 165 y 166 del artículo y 20 del informe, sin nuevas obligaciones de prueba. El anclaje del lema 47.3 permanece en el folio 166. La portada del informe de desarrollo registra la nueva huella del inglés y su índice incluye el complemento. La [comparación literal de las fuentes](desarrollo/controles/fuentes.diff) permite localizar cada cambio.

**Política de cambios.** Cada entrada posterior debe indicar los folios de esta versión, si cambia una hipótesis, el paso de la prueba afectado y si altera la conclusión de algún teorema. Si hubiera que retirar una conclusión, se destacará también al comienzo del registro. Los controles sin cambio matemático se distinguen de las correcciones.
