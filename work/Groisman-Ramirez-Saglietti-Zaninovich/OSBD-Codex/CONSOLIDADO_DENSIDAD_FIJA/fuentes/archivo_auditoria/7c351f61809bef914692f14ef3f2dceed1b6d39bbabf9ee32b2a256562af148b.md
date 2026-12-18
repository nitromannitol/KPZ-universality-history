# Criterio de curvatura por la semilla

Una observación del [lector de N096](../lecturas/presion_celdas.md) permite separar el costo de exigir (CU) del de exigir la ley marginal. Damos una versión sin saber la distribución ni usar la ganancia de III.91.

Sea $c=v'(r)$, $r$ en un intervalo abierto interior. Anotemos
$$
         F_m(r)=H^+_{0,T}(0,m)-T G(c),\qquad T=m/c,\qquad m\ge1 .
$$
Afirmamos, **sin (CU)** y localmente, a $m$ grande,
$$
    d B_T\le-\mathbb E F_m(r)\le \|F_m(r)\|_p\le C_p B_T,
              \qquad 1\le p<\infty .
 \tag{Sesgo-semilla}
$$
La cota superior es (Puentes) y el piso es la brecha de la media en la demostración de [Paso-negativo](../prueba/33_ramas.md) con las dos celdas de un sitio, antes de volver al valor crudo. En particular existen $a,b>0$ uniformes con $\mathbb P(F_m\le-a B_T)\ge b$, separando la esperanza en el umbral $-dB_T/2$ y usando Cauchy–Schwarz con orden dos.

Se deducen estas equivalencias locales en el intervalo, siempre uniformes en cada compacto para $m\to\infty$.

* La cota superior de (CU), $v'(r+h)-v'(r)\le Ch$ a $h>0$, equivale al ajuste de las partes negativas de $F_m/T^{1/3}$. Equivale también a la cota superior de $-\mathbb EF_m/T^{1/3}$.
* La cota inferior de (CU) equivale a la existencia de $a',b'>0$ tales que $\mathbb P(|F_m|\ge a' T^{1/3})\ge b'$. También equivale a la cota inferior positiva de $-\mathbb E F_m/T^{1/3}$.
* En particular basta la convergencia móvil de $F_m/T^{1/3}$ a una familia continua de leyes distintas de la masa en cero, por ejemplo (GUE-puntual) con escala positiva continua. Basta incluso que toda sucesión con $m\to\infty$ y precios en el compacto admita una subsucesión de convergencia en ley a alguna variable que no sea casi seguramente nula. Un error de acceso $Ce^{-dT}$ permite la misma prueba si se pide esta última propiedad para la ley condicionada al acceso.

En efecto, el primer inciso se reduce a $B_T\le C T^{1/3}$ por (Sesgo-semilla) y la cola inferior anexa. Para el segundo se obtiene $B_T\ge d T^{1/3}$ por la primera norma y, en el sentido recíproco, se usa la misma cola inferior. Las dos comparaciones con $T^{1/3}$ se extienden de la malla $m/c$ a todo tiempo grande intercalando sus dos vecinos, por monotonía de $B_T$ a precio fijo y porque $c$ queda alejada de cero. Poniendo $T=t_r(1/h)$ se tiene la igualdad
$$
                B_T^3/T=w_h(r)/h .
$$
Por [Cambiar-precio](../prueba/22_escalas.md) ambas cotas equivalen a las respectivas cotas de incrementos a radios pequeños y se suman sobre particiones para incrementos mayores en cada compacto intervalar. En el último inciso, la falta de ajuste a lo largo de precios móviles contradice el criterio de subsucesiones. Para el piso, su fallo produciría una sucesión convergente en probabilidad a cero.

Es un **criterio**, sin prueba aquí de la convergencia a escala $T^{1/3}$. En particular no se empleará la ley GUE para demostrar (CU) en el programa de identificación. El punto de este criterio es que en una aplicación posterior al resultado marginal ni siquiera habría que postular separadamente (CU) en [la prueba por celdas](semilla_a_presion.md).

