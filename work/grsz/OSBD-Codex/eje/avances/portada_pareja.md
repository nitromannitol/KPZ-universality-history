# El logaritmo de dos visitas vecinas

**Cálculo de la forma de OSBD cerca del eje**

**Manuscrito de investigación · Tomo XI · 14 de diciembre de 2026**

## Resumen

Calculamos el término de orden cinco medios de la interacción entre dos filas consecutivas en la expansión de la forma física. El ahorro positivo admite una primera variación regular. El negativo tiene una corrección logarítmica que proviene de una transición entre dos estados de vaciado. La suma de todas las vueltas modifica su coeficiente por un factor explícito.

El logaritmo de la pareja y el del costo individual tienen signos opuestos en la altura. El primero domina en valor absoluto. Al final se explicita la contribución que todavía falta estudiar para decidir si sobrevive el logaritmo en la forma completa.

## Modelo y convenciones

En la deposición balística unilateral se actualiza $h_i\gets1+\max(h_i,h_{i-1})$ en las marcas de cada fila, con relojes de Poisson independientes de tasa uno. Sea $g(\ell)$ la forma por columna para tiempo por columna $\ell$. El desarrollo del tomo II, con la mejora del tomo VII, es
$$
 \begin{aligned}
  g_3(\ell)&=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
                                        -c_{\rm fis}/\ell^2,\\
      g-g_3&=O_\epsilon(\ell^{-13/6+\epsilon}).
 \end{aligned}
$$
El libre de Poisson permite omitir visitas. La pérdida $D_I$ mide el costo de exigir las filas de $I$ en la misma palabra de relojes. Para dos vecinas, $Z_i=D_{\{i\}}+D_{\{i+1\}}-D_{\{i,i+1\}}$ entra con signo positivo en la altura. Se usa la caja de [160] con pareja central. Los límites se toman para $\ell\to\infty$.

## Alcances de la primera variación

Escribimos $x=\ell^{-1/2}$ y $j(\ell)=\ell^2\mathbb E Z_i$. En [303] se obtiene
$$
 j(\ell)=J_*+\frac{1024\kappa^2}{81\sqrt3\pi}\,x\log\ell
                           + B x + O(x^{1+1/1000}).
$$
El coeficiente $B$ se define por integrales y series convergentes. La cifra $1/1000$ procede del control de mallas en los perfiles de puente. No se afirma optimalidad de ese resto. El resultado distingue las medias de las partes positiva y negativa tomadas antes de promediar.

## Cálculo certificado

El primer bloque complementa los métodos generales del tomo VII. En [280] se computan los aproximantes para cada orden fijo y se estiman las pendientes por secantes. Para certificar el error a una entrada dada se verifican además los anchos de los intervalos resultantes. La complejidad de la malla completa puede ser prohibitiva. En [281] se calculan a todo orden dos familias de coeficientes del costo individual. Los programas y controles se distribuyen junto a las fuentes. Las verificaciones finitas sirven de contraste con las demostraciones.

## Puentes entre las caras

En [293]–[294] se mueve el origen al último máximo de las salidas libres y se desintegra la ley por dos colas. La parte positiva sólo ocurre en el vértice. El argumento de última visita de [295]–[296] controla ese vértice también para la parte negativa. En [297] la correspondencia de Robinson–Schensted–Knuth cuenta las trayectorias entre los dos ejes de estados.

En [298] la masa integrada de una dirección tiene una primera variación singular. En la otra dirección la integral completa es $1/(1+x)$. Estas dos fórmulas incluyen los pesos armónicos de los extremos. Aún hay que evaluar su contribución cuando los dos extremos se conectan con el resto de una trayectoria admisible.

## Pareja completa

En [299] se separa el primer apartamiento de la regla de una sola visita. La expansión en norma de [300] requiere una estimación de retornos desde colas de longitud arbitraria. En [301]–[302] se extraen los límites de los dos factores del puente y se prueba la integrabilidad de la primera variación del resto. Al sumar en el umbral de costo, la constante se expresa por la derivada de una serie telescópica del tomo II.

## El grupo de distancias mayores

Con $T$ definido por [265, (1)] para el intervalo determinista de esa nota, [303] da
$$
 g(\ell)=g_3(\ell)-T(\ell,U)
     + \ell^{-5/2}\left(\frac{2021\kappa^2}{162\sqrt3\pi}\log\ell+
                     C_{\rm par}\right)
     + O(\ell^{-5/2-1/2000}).
$$
Para el centro $g_3-T$ el corrimiento es positivo si el parámetro límite de la ventana de [303, §3] es finito y estrictamente positivo. La aproximación que conserva además los dos términos de cinco medios se aplica a la altura y al campo con las pendientes de [303, §3]. El desarrollo independiente de $T$, que incluye las visitas obligatorias entre los extremos a distancia al menos dos, queda abierto.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[Corr]** *Corrientes y perfiles de OSBD cerca del eje. Contacto a todas las edades y movimiento browniano sin restricción de grado*. Tomo IX de la investigación cerca del eje, diciembre de 2026.

* **[Escala]** *Paisaje de OSBD y curvatura local. Semilla y perfiles en un régimen superpolinómico*. Tomo X de la investigación cerca del eje, diciembre de 2026.
