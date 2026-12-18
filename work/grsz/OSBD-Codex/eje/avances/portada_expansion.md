# Expansiones de la forma física de OSBD

**Grupos de visitas, intervalos certificados y el logaritmo del costo individual**

**Manuscrito de investigación · Tomo VII · 14 de diciembre de 2026**

## Resumen

Al exigir que el óptimo de Poisson visite todas las filas, puede disminuir la longitud que recoge. Estudiamos la pérdida media por fila y su efecto sobre los centros de la altura y del campo cerca del eje.

Obtenemos tres resultados. Mejoramos el resto de las tres correcciones del tomo II hasta orden $13/6$ con pérdidas arbitrariamente pequeñas. Construimos luego una aproximación para cada orden prefijado por sumas sobre palabras finitas. Los cálculos dan también aproximaciones de las pendientes y admiten certificados de error a entrada fija.

Por último aislamos dos contribuciones de orden cinco medios. La redistribución del tiempo da un término cuadrático en la primera constante de la pérdida. El costo individual incluye un logaritmo que calculamos explícitamente. Queda por determinar su posible cancelación con las interacciones.

## Modelo y centro de la altura

Cada reloj de tasa uno reemplaza la altura $h_i$ por $1+\max(h_i,h_{i-1})$. Para $\ell>1$ usamos la forma física por fila $g(\ell)$ de [56] y cualquier pendiente de apoyo $b_\ell\in\partial^+g(\ell)$. El modelo libre tiene forma $a(\ell)=\ell+2\sqrt\ell$. En la comparación por palabras de [259] se leen las filas de las marcas por orden temporal. Una subsucesión admisible es débilmente creciente y debe visitar cada fila exigida. El máximo vacío por inviabilidad recibe valor cero.

Tomamos $k$ columnas en tiempo $t=k\ell$. En el régimen $k,\ell\to\infty$ con $k\le\ell^\nu$ a grado fijo, [75] da la ley Tracy–Widom GUE de la altura centrada por $kg(\ell)$ en unidades $\sqrt\ell\,k^{1/3}$. Se admiten perfiles entre semilla y plano en el sentido de ese capítulo. Sobre el campo, [59] y [209] dan las dos cartas con la misma corrección lineal expresada en sus propias coordenadas.

## Tres correcciones explícitas

Con las constantes de [161] y $\epsilon>0$ arbitrario, [253] prueba
$$
 \begin{aligned}
   g_3(\ell)&=a(\ell)-\kappa/\ell+b_P/\ell^{3/2}-c_{\rm fis}/\ell^2,\\
   g(\ell)&=g_3(\ell)+O_\epsilon(\ell^{-13/6+\epsilon}).
 \end{aligned}
$$
Se puede centrar la altura con $g_3$ y usar el apoyo aproximado de [253] para el campo cuando $k=t^{a_*+o(1)}$ con $0<a_*<4/5$. Es un intervalo suficiente. El precio de la comparación en los mismos relojes con el modelo libre es el problema separado de [116].

## Precios según la longitud

El punto de partida de [248]–[251] es el árbol de [157]. Para los nodos grandes se centra el costo antes de hacer el desplazamiento final. En los chicos se usa la probabilidad de que el soporte de la prueba sea alcanzado. El cálculo conjunto lleva el resto de orden $21/10$ a orden $47/22$ con pérdidas. En [252] se amplifica el casi empate con todas las visitas exteriores ya fijadas. La mejora da el exponente de [253].

## Grupos y control de la pendiente

En [259] se suman con sus signos los conjuntos de visitas que tienen la misma primera y última fila. Si las puntas son distintas, el grupo es una diferencia de cuatro costos con el interior exigido. Una sola fila aporta su costo individual $c_i$. Hay interacciones de ambos signos a distancias arbitrarias.

Sea $\mathcal D_m(V)$ la pérdida media por exigir las $m$ filas al óptimo libre durante $V$ unidades de tiempo. Dados $q>0$ y $\ell>1$, en [260] se toma $m$ igual a la primera potencia de dos mayor o igual que $\ell^{3q/2}$ y $w=2\ell m^{2/3}$. Se usan
$$
 \begin{aligned}
     g_{[q]}&=a(\ell)-\mathcal D_m(m\ell)/m,\\
     \widehat b_{[q]}&=1+\ell^{-1/2}
             -(\mathcal D_m(m\ell+w)-\mathcal D_m(m\ell))/w .
 \end{aligned}
$$
Los errores son de órdenes $q$ y $1+q/2$ en potencias inversas de $\ell$, respectivamente, con pérdidas arbitrarias. La serie de [260, (4)] converge absolutamente después de sumar dentro de cada escala. Los centros de altura y campo funcionan para $a_*<(6q+3)/(6q+7)$, en particular $a_*<9/11$ al tomar $q=5/2$.

## Certificación de la evaluación

Los capítulos [261] y [267] construyen intervalos a entrada fija para los valores con $\ell\ge4$ y los apoyos con $\ell>4$. Por la martingala inversa se reduce el ancho certificado para la forma a $O_\nu(\sqrt{\ell/m}\log(2+m\ell))$ en el rango de grado fijo. Este control de la evaluación y el error asintótico de [260] tienen pruebas distintas. La enumeración de palabras puede ser muy costosa.

## Qué se conoce en orden cinco medios

En [262] y [263] se mide el cambio frente al costo proporcional al pedir visitas en tramos puros. Aparece $-\kappa^2\ell^{-5/2}$ en la forma para el peso de distancias de [263]. En [264] y [266] se prueba que el costo individual es $x^2$ por una función analítica de $x=\ell^{-1/2}$ y $x^3\log x$ cerca del origen.

Con $L_*=\kappa^2\sqrt3/(18\pi)$ y $d_*$ de [266, (4)], el capítulo [265] da una separación en una única raíz. Para el grupo interior $\mathcal B$ de [265, (1)] se obtiene
$$
 g=g_3+\mathcal B-\ell^{-5/2}(L_*\log\ell+d_*+\kappa^2)
                                    +O_\epsilon(\ell^{-3+\epsilon}).
$$
Este centro corregido llega a $a_*<21/25$ en altura y campo. Para el campo se usa $\widehat b=1+\ell^{-1/2}+\kappa\ell^{-2}$. Para el centro $g_3+\mathcal B$ hay un corrimiento negativo si $k\ell^{-9/2}(\log\ell)^{3/2}$ converge a una constante positiva finita. La determinación del próximo coeficiente de $g-g_3$ requiere todavía estimar la combinación de [265, (5)].

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[B]** Línea de densidad fija. *OSBD y la expansión cúbica de la presión a densidad fija*. Nota de trabajo, §§2–2.1, versión 8501c429bd373fb1. El capítulo [267] desarrolla la adaptación.

* **[C]** Línea de densidad fija. *OSBD a densidad fija. De los cumulantes a las covarianzas de intervalos*. Nota de trabajo, §2, versión 980be04acc11db79. La cota del máximo afín se emplea en [223] y [261].
