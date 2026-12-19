# Perfiles y contactos de OSBD cerca del eje

**Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes**

**Manuscrito de investigación · Tomo VIII · 14 de diciembre de 2026**

## Resumen

El teorema del tomo I centra la altura con la forma exacta y obtiene el directed landscape en compactos cuando el número de filas crece a lo sumo como una potencia fija del tiempo por fila. Estudiamos dos pasos para retirar la restricción de grado.

Primero controlamos la diferencia entre la regla de visitas, la semilla y el plano en todas las ventanas de baja densidad suficientemente largas. La comparación vale para cualquier ritmo de crecimiento. Deja por probar la ley central de un solo campo en el rango que falta.

Luego medimos la contribución de los contactos de dos trayectorias al coeficiente de varianza espacial. Se obtiene una cota decreciente para el exceso integrado sobre edades que pueden crecer exponencialmente en una potencia del tiempo por fila. La cola de edades sigue abierta.

Se emplean insumos interiores puntuales según [247, §2], [254, §1], [255, §3] y [257, §2]. Sigue en curso la auditoría integral de la línea de densidad fija.

## Modelo y dos escalas

Trabajamos con relojes independientes de tasa uno y actualización $h_i\gets1+\max(h_i,h_{i-1})$. Para la altura tomamos $k$ columnas en tiempo $t=k\ell$ con $k,\ell\to\infty$, centro $kg(\ell)$ de [56] y escala $\sqrt\ell\,k^{1/3}$. Para el campo usamos $K,\ell\to\infty$ y las unidades
$$
        T=K\ell,\qquad w_K=2\ell K^{2/3},\qquad
                   s_K=\sqrt\ell\,K^{1/3}.
$$
Entre tiempos $u,v$ y columnas $i,j$ el centro para los avances es
$$
          b_\ell(v-u)+(g(\ell)-\ell b_\ell)(j-i),\qquad
                          b_\ell\in\partial^+g(\ell).
$$
Al contar las columnas de la banda cerrada se agrega una unidad de $g(\ell)-\ell b_\ell=O(\sqrt\ell)$. En el cambio de cartas de [247, §5] se controla este costo antes de pasar al límite.

## Qué implica el traslado

Fijamos el mismo apoyo $b_\ell$ en las tres cartas. Si uno de los campos crudos de visitas de [58], semilla de [59] o semilla en tiempos físicos de [209] converge al paisaje en un acoplamiento, con el supremo en probabilidad en cada compacto de $s<t$, los tres convergen de ese modo en el mismo acoplamiento. La última carta lleva reflexión espacial. Para OSBD se admite cualquier perfil entre semilla y plano, incluso elegido con el ambiente, y se conserva el límite en ley para las interpolaciones de [58].

## Un equilibrio para todas las ventanas

En [247] usamos el cruce de los óptimos en el ambiente invertido y un equilibrio de pendiente negativa fija. En ventanas de radio $t_*$, para intervalos de longitud mayor que $C_A\log t_*$ con razón de columnas por tiempo suficientemente chica, la pérdida al cambiar de perfil está acotada por $C_A\log t_*$. El suceso simultáneo tiene probabilidad de fallo $O_A(t_*^{-A})$. En un compacto del campo se toma $t_*$ proporcional a $T$. El precio es despreciable frente a $s_K$, sin una comparación polinómica entre $K$ y $\ell$.

## La varianza espacial

Para el equilibrio ordinario se escribe $\eta_i=h_{i-1}-h_i$, $\rho=\mathbb E\eta_i<0$, $v(\rho)=1+\mathbb E\eta_i^+$ y $c=v'(\rho)$. El coeficiente $\chi(\rho)$ es el límite de la varianza de la suma de $n$ gradientes dividida por $n$. Bajo las identidades interiores precisadas en [254, §1], para los destinos en $0,n$ al tiempo cero,
$$
        c\chi(\rho)=v(\rho)+2\lim_{n\to\infty}\int D\,d\lambda,
                     \qquad \int(B-E)\,d\lambda=v(\rho)-1.
$$
Aquí $D$ y $B-E$ son los pesos no negativos de [254]. La integral suma sobre aristas, integra el tiempo pasado y promedia en la ley ordinaria. Para $\rho=r(c)$ y $M=c^{-1/2}\to\infty$, se tiene $v-1\sim1/M$. El equivalente buscado en estas convenciones es $\chi\sim1/c$.

## Control del exceso

En [254] se fuerza una palabra de marcas ordinarias para que en otro instante de ensayo se tenga $B=1$ y $E=0$. Esto excluye la separación elegida en ese ensayo. Al restringir $1+\eta_i^+$ y la cantidad de marcas del cono reciente a valores $\le L$, el costo de transferir el peso $D$ es a lo sumo $(CL)^{CL}$. En [255] se prueba la rareza de gradientes positivos grandes bajo las medidas de candidatos. En [256] se agregan marcas sobre un solo óptimo en tiempos en que el predecesor no supera a la fila ocupada. La selección depende de los relojes. En [257] se acota la masa de los fallos bajo la medida de candidatos cuando escasean los tiempos admisibles.

## Límite del control por edades

Escribamos $d\lambda_N$ para la restricción al intervalo $(-N,0)$. Con $b,\kappa>0$ suficientemente pequeños y $M$ grande, [258] prueba
$$
 \sup_{n\ge1,\ 0<N\le\exp(M^\kappa)}
    \int D\,d\lambda_N
        \le C\exp\left(-\frac{b\log M}{\log\log M}\right).
$$
El horizonte puede crecer con $M$. Sin embargo, a $M$ fijo toda edad finita contribuye cero en el límite de separación $n\to\infty$ de la identidad de varianza. La estimación faltante para la cola es [258, (4)]. Incluso un control completo de la varianza requeriría pasos adicionales para concluir la ley de semilla.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[DFE]** OSBD a densidad fija, tomo I. Equilibrio, versión 2e10e3e000ea06df. Dictamen de la edición edcb723099e1a333. Las dependencias puntuales se enumeran en [254].

* **[DFF]** OSBD a densidad fija, tomo III. Forma y curvatura, versión 1c082de9ff1a19bb. Dictamen de la edición ccadfc8c44ba228a. En [247] se usan las cotas del capítulo 88 a una sola pendiente.

* **[DFP]** OSBD a densidad fija. Prueba reunida, versión 7aee037f6303ef62, §§79–81 y parte VI. Consultada para [254]–[256].

* **[F]** Línea de densidad fija. *OSBD a densidad fija. Bernstein en equilibrio y apertura de la interfaz*. Versión f9f0033dcfd40ca4. En [255] se precisa el uso del testigo de gradiente a una pendiente fija.
