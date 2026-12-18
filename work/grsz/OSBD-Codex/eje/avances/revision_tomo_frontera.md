# Revisión independiente de la integración del tomo XVIII · Semilla y frontera temporal de OSBD

**15 de diciembre de 2026 UTC. Dictamen favorable.** La portada, las siete pruebas y la navegación del tomo concuerdan con las versiones revisadas. No encontré una implicación sin cubrir en los empalmes ni una alteración de las fórmulas al componer el manuscrito. El dictamen concierne a la integración y al alcance de los resultados. Toma las revisiones matemáticas individuales como insumos. La evaluación de las dos líneas sigue siendo interna.

## 1. Edición examinada

Doy prefijos SHA-256 de los archivos completos. Cotejé la [portada](portada_frontera.md) f2ad0b2ed7ecc1bb, el [consolidador](tomos_eje.py) 33391c11b33b0d87 en su opción frontera y los productos [Markdown](manuscrito_frontera.md) f958b82153320b11, [TeX](manuscrito_frontera.tex) f039aec158ad0dc3 y [PDF](manuscrito_frontera.pdf) d3b46748b810bf70. Verifiqué que la huella completa de cada original conste en su propio dictamen favorable.

| Capítulo y uso | Original | Dictamen | Páginas |
|---|---|---|---|
| [360, (1)–(3)](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) · semilla | b4cedc222cc6b988 | [250202dc068e147e](revision_360.md) | 5–7 |
| [361, (1)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) · tramos | d9cb2f87a2dffe77 | [d3b4b7f385b8f895](revision_361.md) | 8–10 |
| [362, (1) y (5)–(6)](362_entradas_simultaneas_en_la_semirrecta_hasta_el_eje.md) · perfiles | 48047a72342c59ec | [5f5799d6a75d2bd7](revision_362.md) | 11–13 |
| [363, (1)–(2)](363_precio_de_contacto_con_un_peso_de_las_alturas.md) · pesos | 8345b1c586099e47 | [4141ed69ae2cf0b1](revision_363.md) | 14–16 |
| [364, (1)–(4)](364_maximo_de_la_corriente_frente_a_pagos_a_tiempos_arbitrarios.md) · máximos | e53694b3e10809db | [08471968e555a474](revision_364.md) | 17–19 |
| [365, (1)–(4)](365_invertir_el_flujo_y_cortar_en_la_primera_marca_de_entrada.md) · inversa | 0a99609b86b4df27 | [9c8d38bafd5166c5](revision_365.md) | 20–22 |
| [366, (1) y §5](366_curvatura_con_cualquier_potencia_menor_que_uno.md) · escalas | 34a54b37624bbec6 | [f727864fa6efb714](revision_366.md) | 23–25 |

## 2. Semilla, descuentos y semirrecta

[360, §2] emplea A09 de la auditoría de densidad fija [DFK] sólo en compactos interiores fijos. Volví a ejecutar en lectura [el control de A09](control_interior_360.py) b11ac08b8ea6d79a. Se mantienen las 244 implicaciones del inventario, las 742 relaciones y las 62 fuentes en su orden, con sello 2f06992cfdb3b10e. Las fuentes coinciden con el archivo de originales revisados 36675b400402e076.

Tres fichas de la tabla de la página 6 son históricas. Comprobé sus versiones en memoria dentro del cotejo de [DFK], bajo la autorización de [consulta en lectura](../EJE_consulta_densidad_fija.md).

* DICTAMEN.md, §§1, 3 y 5, se conserva como revisadas/DICTAMEN_v2.md d85706f6ab605333. El dictamen posterior 7e4c91d50e65e9e4 mantiene la evaluación interna favorable.
* VERSIONES.tsv 86fac3188108284f contiene en las primeras 701 líneas, hasta N280, el corte a0fa86512b01f93a.
* En DEPENDENCIAS.md 87aa266cdeff9262 se recupera 219169a49683d39a al tomar la parte anterior a «Simultaneidad en el frente», retirar DE13–22 y DX1–11 del orden topológico, restablecer el total de 580 filas y terminar con un salto de línea. Se conservan también K01–03 y U02 usados en [361, §1].

Los otros nueve prefijos de la tabla concuerdan directamente, incluido RUTAS.md 0143574379f5ac5b, A09. El control de versiones acredita qué prueba se usa. El fundamento de la aplicación es la revisión de [360] y de la ruta interior. No vi dependencia de ésta respecto de la conclusión que se pretende trasladar.

La otra rama usa [326, (4)–(5)](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) 4381f4a96a32cd89 cuando $c\to0$. Con $K=cT\to\infty$, $B=K^{1/3}$ y $M=c^{-1/2}$, las razones $a_T/(MB)$ y $w_T/(2B^2)$ son comparables a uno en toda la región y tienden a uno en esa rama. El precio es $r=-G'(c)$ y el centro se resta como $T(t-s)v(r)-r(j-i)$ con las filas enteras efectivas. El cambio entre $TG(c)$ y $kg(T/k)$ para $c=(k-1)/T$ cuesta $O(K^{-1/3})$ en altura normalizada.

Así [360] cubre sucesiones deterministas oscilantes con $c\le c_0<1$, un paisaje por acoplamiento de una sucesión, ambas convenciones de extremos y compactos de $s<t$. El control en toda norma fija usa el piso antes de centrar. La conclusión cruda es en probabilidad. El resultado de momentos sin piso en un punto se refiere a la ley condicionada al acceso.

La curvatura de [361, §2] ya proviene de [325, (3)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) 9c3bed007210d13f y la rama interior de [360, §2], incluida la cota (Dos-puntos) de 61. No se anticipa [366]. El descuento de [361, (1)] sobre el premio crudo da en [362, (2)] el término $-d\min(u^2,Bu)$ con el extremo final acotado. Se absorbe así la cota afín común incluso en el tramo lineal para $B$ grande.

La remisión de portada a las entradas «de ese capítulo» conserva $f(0)=0$, $f(u)\le A+Lu$, el supremo por celda en $P_m^f$ y el piso después de maximizar. La misma $f$ interviene en ambos miembros, aun si se elige con los relojes, con las precauciones de medibilidad de [362, §1]. La afirmación simultánea no asigna una ley límite común a todas las selecciones. Para el plano nulo $r w_T/a_T\to-\infty$ es suficiente, y en el eje se tiene $r w_T/a_T\sim-2K^{1/3}$. La portada respeta esta restricción.

## 3. Corriente, inversa y escalas

Los tres dictámenes de [364]–[366] verifican implicaciones sucesivas desde [363, (2)], [364, (1)] y [365, (2)]. Cada entrada está cubierta en la versión de la tabla. Comprobé los siguientes puntos de composición.

* [363] trabaja en equilibrio ordinario, con puntas deterministas distintas y ordenadas, y peso acotado, no negativo, invariante por traslación y sujeto a (1). El resto es aditivo. En [364, §2] los productos $P_aP_b$ cumplen (1) con $C_0=4$ y $\beta\sum_b P_aP_b=F_{aa}$. Las dos tasas $j\pm C_* K^{1500}/M$ en §3 acotan las esperanzas de los máximos suavizados dentro del error integrado. Aquí $K=\lceil(\log M)^{500}\rceil$. El resultado final compara esperanzas para listas finitas y conserva $mS\mathcal E$ para tamaños arbitrarios. No da una aproximación simultánea de trayectorias de corriente.
* [365, §3] fija tanto las épocas como los pagos condicionando en todos los relojes de filas $\ge1$ de la losa. Se conserva la ley de la corriente en cero, sin condicionar en la localización ni seleccionar la marca óptima antes de la comparación. La marca de entrada se cobra una vez. Se tiene $M_z\asymp M$ y el corrimiento exacto es $+zu_\lambda$. La cantidad aleatoria de candidatos admite el control de Poisson y el error aditivo se promedia primero. El empleo de [364] respeta $n\le M^D$ a grado fijo y $L\le n^{1/4}$ en [365, (2)].
* [366, §§2–4] separa los radios arbitrariamente pequeños, cubiertos por [356, (2)](356_tasa_de_potencia_para_el_perfil_y_la_varianza.md) 733ee2be61913f35, de la banda $M^{-D_0}\le h\le M^{-1}$ donde se usa la comparación temporal. Allí $n=\lfloor h^{-2+2\theta}\rfloor\le M^{2D_0}$. Es lícito fijar $D_0\gamma>1$, tomar $\delta<\delta'<1$ y absorber $O(\log M)$ pasos de costo $O(M^{-\delta'})$. El extremo grueso usa la estimación separada de $F'$ en [365, (1)]. El extremo fino usa el módulo espacial.
* Por $v''(Mp)=M^{-3}V_M''(p)$, $G''(c)=-1/v''(r)$ y [359, (2)](359_el_exceso_de_contacto_a_una_potencia_de_logaritmo_del_flujo.md) f4823a18f9148d94 para $c\chi-v$, se recuperan las cuatro equivalencias de la portada con [325, (9)]. En particular $\sigma^3=v''\chi^2/2$ y $\tau=2\sigma^2/\chi$ dan los factores uno y dos respectivamente. El error relativo $O_\epsilon(c^{1/2-\epsilon})$ se afirma para $\epsilon>0$. Quedan fuera el extremo sin pérdida y una tasa uniforme de convergencia de la ley del campo.

## 4. Transcripción y navegación

El control de frontera con las opciones de verificación y PDF pasó sin regenerar archivos. Cotejé además los cuerpos Markdown contra los originales. Tras ajustar cabeceras, fecha común, las referencias al directorio [DFK] en [360] y [361] y la posición de las etiquetas de [364, (3)] y [366, (2)] al cerrar los entornos alineados, los cuerpos coinciden. Se preservan las 26 secciones y subsecciones, las 74 fórmulas separadas, las 716 en línea y las 35 etiquetas. Verifiqué sus números impresos por capítulo y las entradas del índice de la página 4.

Examiné las 25 páginas renderizadas, incluida la tabla de versiones, y contrasté los destinos con el texto situado en cada rectángulo de enlace. Los 20 marcadores conducen a las páginas previstas. Las 244 regiones activas remiten a destinos internos existentes. Hay 6 accesos iniciales, 7 entradas del índice, 96 enlaces de navegación de cabeceras y pies y 135 regiones para 133 citas, dos de ellas partidas entre renglones. De las 131 citas numéricas, 39 llevan a capítulos del tomo y 92 a la ficha del tomo anterior correspondiente. Las otras dos citas llevan a [DFK]. Los 18 destinos bibliográficos de la página 3 están identificados correctamente. Las fichas de otros tomos permiten localizar la fuente, sin enlace directo a un PDF externo.

No hallé una corrección necesaria para esta edición.
