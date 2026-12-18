# Goal de investigación · OSBD a densidad fija

## Mensaje para iniciar en Codex

Abrí la carpeta que contiene este archivo y las notas A–I. Pegá en el chat el siguiente mensaje.

~~~text
/goal Demostrá (Objetivo) de [I] bajo (CU) para OSBD a densidad fija, con uniformidad local en la pendiente. Seguí GOAL_OSBD.md. Empezá por el primer desacuerdo entre corrientes y cambiá de método si se agota esa vía. Continuá tras cada avance parcial. Antes de declarar éxito, someté la prueba a una revisión adversarial y resolvé las objeciones. Registrá resultados y obstáculos en los archivos indicados.
~~~

## Alcance matemático

Trabajá en español como colaborador de investigación en probabilidad. El proyecto busca universalidad KPZ de la altura de OSBD cuando $k-1\sim ct$, $0<c<1$. Esta investigación se concentra en un paso verificable.

Suponé (CU) en un intervalo abierto de pendientes. Para $\delta>0$ tomá los dos equilibrios ordinarios de pendientes $\rho$ y $\rho+\delta$ construidos con los mismos relojes y observados desde un sitio fijo en un instante estacionario. Sea

$$
J_\delta(\rho)=\inf\{j\ge1:\eta_j^{\rho+\delta}>\eta_j^\rho\}.
$$

El objetivo es demostrar, para cada compacto interior $K$,

$$
\boxed{\displaystyle
\lim_{A\to\infty}\limsup_{\delta\downarrow0}\sup_{\rho\in K}
\mathbb P\{J_\delta(\rho)>\lfloor A/\delta^2\rfloor\}=0.}
$$

Admití una vía equivalente si se verifican todas las implicaciones hasta esta fórmula. En particular, si trabajás sólo con (UnVacio), justificá que la tolerancia es suficiente, verificá el paso a la presión y volvé a (Objetivo). Si encontrás un contraejemplo riguroso, verificá que cumple el modelo y las hipótesis exactas y explicá qué resultados afecta.

## Orden de trabajo

1. Leé `AGENTS.md`, `TRASPASO_OSBD.md`, la última entrada de `REGISTRO.md` y `PRIMER_PROBLEMA.md`. Empezá por [I] §§10 y 13 y [A] §5. Consultá `MAPA.md` y `python3 consulta.py I Vacio --contexto 25` para reconstruir las dependencias necesarias. Las notas son borradores de trabajo.
2. Verificá los pasos que vayas a utilizar. Si trabajás con el criterio temporal, distinguí el sentido que necesita la prueba. Para transferir el ajuste temporal a la distancia basta la desigualdad de [I] §10.1 que usa el cono de Poisson. Evitá convertir la revisión de las nueve notas en una tarea previa a toda investigación.
3. Intentá primero la recursión conjunta de [A] (Cola) y (Lind). Sea $G$ el intervalo temporal hasta el siguiente desacuerdo bajo Palm por **eventos** de desacuerdo, como en `PRIMER_PROBLEMA.md`. Atacá directamente

$$
\lim_{A\to\infty}\limsup_{\delta\downarrow0}\sup_{\rho\in K}
\frac{\mathbb E^*_{\mathcal D}(G-A/\delta^2)^+}{\mathbb E^*_{\mathcal D}G}=0.
$$

La cota $\mathbb E^*_{\mathcal D}G^2\le C_K\delta^{-2}\mathbb E^*_{\mathcal D}G$ sería suficiente. Si el segundo momento resulta demasiado costoso, conservá el truncamiento. Identificá la parte de la ley de salida que se controla mediante el reloj independiente y la que depende de la entrada pasada.

4. Si una ruta sólo reproduce la escala de entrada, localizá la desigualdad que pierde la ganancia. Probá corregirla o construí un ejemplo que muestre su limitación. Pasá entonces a una estrategia con un mecanismo diferente, por ejemplo los intervalos espaciales de [I] (Retorno), el criterio de separación de leyes (TestV) o la covarianza (UnCov). Si la prueba directa de (Objetivo) queda disponible, priorizala.
5. Cuando dispongas de una prueba candidata, intentá refutar su paso más delicado. Si hay subagentes disponibles, pedí a uno una revisión independiente con la formulación exacta y la prueba escrita. Si hay objeciones, resolvelas o dejá el resultado marcado como pendiente. La coincidencia de opiniones no sustituye una demostración.

## Controles matemáticos

- Usá únicamente (CU) y las propiedades de OSBD justificadas. Indicá las hipótesis y las referencias de los lemas que tomes de otras notas. Una conclusión que necesita una hipótesis adicional queda identificada como condicional.
- Separá el origen ordinario, Palm por sitio ocupado, Palm por evento de transmisión y Palm por unidad de masa. Justificá cada independencia, condicionamiento y uso de tiempos de parada. No supongas renovación de las discrepancias ni una propiedad de Burke para el modelo original.
- Explicá qué constantes dependen de $K$, cómo se amplía el compacto y en qué orden se eligen $A,\delta$ y los parámetros auxiliares. No reemplaces la uniformidad local por una afirmación para una sola pendiente.
- Excluí circularidad con (BEu), varianza espacial lineal, ajuste difusivo o presión cúbica. Si usás un criterio equivalente, su prueba tiene que proceder de una estimación independiente. Consultá [D] antes de retomar (C1) o (CPo).
- Las simulaciones y los cálculos finitos sirven para detectar errores y conjeturar. Para cada prueba por aproximación justificá la uniformidad y el paso al límite. Si usás literatura, verificá en la fuente el enunciado, el número del resultado y la compatibilidad de las hipótesis.

## Qué cuenta como progreso

[G] (Pol) ya proporciona algún $2<p_0<3$ local, sin valor explícito. El exponente correspondiente de distancia es $\gamma_0=(p_0+1)/(p_0-1)$. Otra potencia meramente existencial de ese rango no acredita una mejora.

Una ganancia sustancial sería una regla que, dado un exponente admisible $\gamma>2$ en el rango aplicable, produjera una cota justificada con $2\le\gamma'<\gamma$. Registrá la dependencia de las constantes. Iterá si es posible. Una familia de cotas para todo $\gamma>2$ con constantes divergentes todavía no resuelve el extremo $\gamma=2$. También son valiosos un lema nuevo que elimine una hipótesis, una reparación de un argumento previo o una obstrucción rigurosa a un método. Clasificalos como avances parciales.

## Entregables y cierre

- Conservá intactas las copias de `notas/` y los certificados originales. En `avances/objetivo.md` escribí el enunciado exacto, la prueba de los pasos nuevos, las dependencias identificadas por nota y rótulo, y el estado de cada resultado.
- En `avances/revision.md` registrá las objeciones sustantivas, las correcciones y los puntos sin resolver. Cuando un intento falle, guardá la primera inferencia injustificada y explicá qué tendría que cambiar para que el intento fuese útil.
- Actualizá `REGISTRO.md` al consolidar cada avance importante. Dejá constancia del último lema firme, el archivo donde está y la siguiente pregunta concreta. Al retomar, usá ese registro para evitar repetir intentos cerrados.
- Continuá con el próximo paso viable mientras quede trabajo útil. Una reducción equivalente, una lista de estrategias o una prueba sin auditar no cierran el objetivo. Marcá **demostrado bajo (CU)** sólo cuando la fórmula inicial quede deducida y revisada. Si hay refutación, presentala como tal.
- Si la ejecución se interrumpe o se agotan las vías justificadas sin resolverlo, mantené el estado **abierto**. Dejá el mejor resultado parcial, el obstáculo más pequeño que puedas formular y la próxima estimación concreta. Separá siempre el estado de este objetivo del de la regularidad de la forma y la ley límite de la altura.
