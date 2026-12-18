# Objetivo persistente · OSBD cerca del eje

## Si abriste el proyecto original en OSBD-Codex

En un chat local nuevo, activá `/persistent` si aparece en el menú. También podés usar `/goal` según la versión y el modelo. Pegá como consigna lo siguiente.

~~~text
Este chat se dedica a OSBD cerca del eje. Leé eje/AGENTS.md, eje/GOAL_EJE.md y eje/REGISTRO_EJE.md. Trabajá y escribí únicamente dentro de eje/. Aunque el AGENTS.md de la raíz trate densidad fija, en este chat seguí el objetivo de eje/. Buscá extender desde a < 13/17 la ley Tracy–Widom GUE y la convergencia uniforme en compactos al directed landscape hasta todo 0 < a < 1 fijo. Verificá primero el signo disponible y atacá el ahorro colectivo para llegar a 27/35. Continuá después de cada mejora, auditá las pruebas y dejá un registro que permita retomarlas.
~~~

## Si abriste directamente la subcarpeta eje

~~~text
Leé AGENTS.md, GOAL_EJE.md, REGISTRO_EJE.md y TRASPASO_EJE.md de este directorio. Ejecutá el programa de investigación cerca del eje hasta todo 0 < a < 1 fijo. Empezá por PRIMER_PROBLEMA_EJE.md. Escribí sólo en este directorio y sus subcarpetas. Tras cada avance, verificá las pruebas, actualizá el registro y seguí con la siguiente obstrucción.
~~~

## Objetivo matemático

Para $k=t^{a+o(1)}$ y cada $0<a<1$ fijo, demostrar, con centrado y escalas justificados, la ley puntual Tracy–Widom GUE de OSBD y la convergencia del campo reiniciado al directed landscape en la topología uniforme sobre compactos de $\{s<t\}$. Precisar la uniformidad en los perfiles iniciales entre semilla y plano. Si el alcance es distinto para los dos resultados, establecer y justificar el mejor intervalo de cada uno.

La última propuesta bilateral llega a $a<13/17$, bajo los insumos de [E15]. El título de esa nota alude a una meta. Verificar las dependencias relevantes de las secciones 11–15 antes de incorporar la extensión a un teorema. Ante una falla previa, repararla o formular explícitamente qué parte del nuevo argumento depende de ella. Mantener activa la exploración de mejoras independientes.

## Hitos de trabajo

1. **Ganar un intervalo estricto.** En $13/17\le a<27/35$, controlar $(S_k-E_k)_+/\sigma$ en probabilidad, o demostrar la comparación faltante por otra vía. La otra parte se trata en (UnP). Como primera prueba de método estudiar el ensayo $\xi=67/100$ de [PRIMER_PROBLEMA_EJE.md](PRIMER_PROBLEMA_EJE.md). Una mejora pequeña debe quedar escrita y revisada antes de iterar.
2. **Llegar a $27/35$ como extremo abierto.** Explotar la asimetría de los signos. Ensayar el control de la media física y la identificación de marginales en malla. Si una ruta falla, documentar el cálculo o contraejemplo y cambiar de argumento.
3. **Llegar a $15/19$ como extremo abierto.** A partir de $27/35$ revisar también el exceso de costo. Intentar (Meta) de [E15] §16 o una condición más débil suficiente. Rehacer la transferencia al campo en cada rango conseguido.
4. **Extender a exponentes arbitrariamente cercanos a uno.** Investigar el siguiente término de la forma física, la variación del centro con la pendiente y las fluctuaciones que sobreviven en el acoplamiento. Buscar control con la forma exacta o una familia de estimaciones iterables para cada $a$ fijo. Si la comparación con los mismos relojes deja de servir, investigar otras comparaciones de leyes. Reservar la densidad fija al otro chat.

## Cuándo considerar que hubo progreso

Un teorema debe indicar cuantificadores, rango estricto, centrado y factor de escala. Acompañarlo de una prueba localizable con sus dependencias y una segunda lectura crítica. Para el campo incluir los dos redondeos, las colas necesarias y la uniformidad en rectángulos y perfiles. Una cota unilateral, la identificación de un coeficiente y la concentración de $S_k$ son resultados independientes y se registran por separado.

Una demostración parcial, una mejora de un lema, una obstrucción cuantitativa o un contraejemplo también son avances. Tras registrarlos, seguir mientras quede una vía concreta. El objetivo completo exige cubrir cada $a<1$ fijo o determinar con prueba cómo debe corregirse la conjetura. Si la sesión se interrumpe, dejar el último paso firme, las cuestiones abiertas y la primera estimación que conviene atacar. No declarar cerrado el problema por agotamiento de un método.

## Entregables en esta carpeta

- Una nota en `avances/` por resultado sustancial, con fecha, enunciados, prueba, dependencias y objeciones resueltas o pendientes.
- Las verificaciones reproducibles que aporten información. La aritmética de exponentes por sí sola no establece las estimaciones probabilísticas.
- Una entrada en `REGISTRO_EJE.md` después de cada hito y antes de concluir. Cuando haya un nuevo rango verificado, consolidarlo en un manuscrito dentro de `avances/` con tabla de alcances y bibliografía.
