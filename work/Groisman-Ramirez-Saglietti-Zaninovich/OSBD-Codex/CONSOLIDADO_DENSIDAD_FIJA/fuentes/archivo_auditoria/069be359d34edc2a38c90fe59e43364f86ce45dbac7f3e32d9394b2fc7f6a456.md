# OSBD a densidad fija · Cinco comprobaciones para una revisión humana

**Pregunta.** ¿Se obtiene el campo de paisaje dirigido para todo compacto de $c=(k-1)/T$ en $(0,1)$? El [enunciado](prueba/00_introduccion.md) fija el signo del gradiente, las unidades y la topología. El [manuscrito](Prueba_KPZ.pdf) contiene las pruebas en orden. Las cifras de dos dígitos de esta guía identifican **archivos fuente**, enlazados en el texto. Los nombres entre paréntesis se pueden buscar en el índice de fórmulas. Las comprobaciones internas son de IA. Estas son las preguntas que proponemos a un lector independiente.

## 1. ¿Se conoce la escala antes de conocer la curvatura?

En [06](prueba/06_velocidad.md) se necesita que $v'$ exista y sea estrictamente creciente en el intervalo interior. Examinar la comparación de tiempos de residencia en una posible cara. En [19](prueba/19_replicas.md), [20](prueba/20_inmovilidad.md), [21](prueba/21_duplicacion.md) y [22](prueba/22_escalas.md) se debe llegar desde $w_h=v'(r+h)-v'(r-h)$ a $w_{2h}\le Cw_h$ y al reloj con
$$
       d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta,
       \qquad 0<\theta<1/3<\Theta<1/2 .
$$
Intentar hacer fallar el confinamiento cuando toda la variación de velocidad se acumula de un solo lado. Hasta [55](prueba/55_cocientes.md) no se permite reemplazar $w_h$ por $h$ en la vía incondicional. [El inventario de usos del tomo I](lecturas/inventario_tomo_i.md) localiza el control de esa dependencia. Si falla la duplicación, comprobar aparte la [ruta AC2](RUTAS.md) con las secantes de (CU) como premisa.

## 2. ¿Sigue siendo válido el acoplamiento al conocer los datos del exterior?

Seguir la exposición en [44](prueba/44_datos.md) a [48](prueba/48_empalme.md), en particular qué parte del candidato se puede leer antes de abrir la celda. En [49](prueba/49_masas.md) la ley $\nu_n$ pesa por área de contacto. Hay que recuperar para la unión de fallos el costo $M_n\nu_n(E)\le C l^3\mathbb P(A)+Ce^{-dl}$. La contracción de niveles permite aplicarlo con $l$ del orden de $k=\lceil N^{1/5}\rceil$ y $N$ del orden de $\log n$. El costo antiguo de la palabra, exponencial en $N^{1/4}$, no sirve en este paso. En [50](prueba/50_acoplar.md) verificar por separado las leyes marginales **antes** de seleccionar el primer éxito, las esperanzas condicionadas en la historia conjunta y la suma de las excepciones. Atacar el caso de muchas hijas de masa pequeña.

## 3. ¿Desaparece el sesgo con la precisión que exige el segundo orden?

En [51](prueba/51_factorizar.md) y [52](prueba/52_abrir.md) controlar el retorno al equilibrio ordinario, condicionado sólo en datos permitidos. Seguir los dos órdenes de inserción y el signo del perfil. El test lineal de (Identidad-normal) en [53](prueba/53_browniano.md) debe dar $\chi=2M_\infty/c\ge v/c>0$ y el costo de suavizar $P$ puntos es $O(P^4 e^{-d L_n})$. En [54](prueba/54_curvatura.md) y [55](prueba/55_cocientes.md) ensayar una función cuyo segundo cociente tienda a cero. La comparación necesaria es **relativa**. Verificar (Piso-relativo), que el error de los logaritmos sea sumable al pasar de $h$ a cualquier $s\in[h/2,h]$ y la identificación de su límite con $\log v''$. Ni un argumento de convexidad puntual ni una cota superior del cociente bastan.

## 4. ¿El error de las barreras sobrevive a un número creciente de losas?

Recalcular [70](prueba/70_interfaces.md), [71](prueba/71_barreras.md) y [72](prueba/72_transicion.md) para soportes puntuales y barreras que dependen una de otra. El corte vertical se hace sobre el primer perfil presentado, también en la orientación inversa. Los itinerarios de lectura se fijan antes de usar independencia. Se comparan medidas restringidas sin dividir por la probabilidad del itinerario. Verificar el margen con $\ell=d^{2/3}$,
$$
        6(0.99)(0.49)-1-0.02-0.019604=1.870996>9/5 .
$$
Hay cuatro traslaciones independientes, de intervalos fijos. Comprobar que no se acortan esos intervalos al telescopar. Se paga a lo sumo $C T d^{1/5}$, se toma el límite y recién entonces se recuperan los niveles deterministas. Revisar la derivación de (Adj) con la altura absoluta y la vuelta a entradas con soporte finito.

## 5. ¿Se identifica el mismo campo completo en toda subsucesión?

En [24](prueba/24_tramos.md), [26](prueba/26_cuatro.md) y [61](prueba/61_conversion.md) exigir composición simultánea, acceso en compactos y restauración de la independencia en tiempos que se tocan. En [73](prueba/73_referencia.md) a [76](prueba/76_conclusion.md) rehacer el recorte (Cinco) y el acoplamiento por tubos para una lista completa. La estimación (Par) se usa a toda duración. La media de (Est) incluye la deriva $u^2t$. Controlar los factores $\chi\tau/\sigma^2=2$ y $\tau^2=2\sigma v''$. 

Después de (Transición), revisar [la prueba directa de unicidad](prueba/72_unicidad.md). En (Columna) fijar el centro de la curva parabólica de Airy y los extremos de las cuerdas. La prueba de contacto es decreciente y la restricción de Gibbs es creciente. El módulo se paga por separado en la ley original antes de pasar a los puentes libres. En (Separación) un registro de la diferencia y un contacto para el índice menor bastan para obtener cuatro potencias del umbral por celda. Comprobar que el exterior incompatible no depende de la losa y que al condicionar se anula el término lineal para cada componente. En (Rampas) verificar el orden de las porciones de pendiente positiva aun con posiciones repetidas. [O91](OBJECIONES.md) explica por qué se rehízo esta parte de la identificación de [Dauvergne y Zhang v3](https://arxiv.org/html/2412.13032v3). La prueba de la semilla GUE con dirección exacta ya se sigue de la transición de una espiga. No se requiere identificar antes la presión ni decidir el signo de $r_*$.


**Contraste independiente de la última implicación.** [O98](OBJECIONES.md) separa el caso de operadores del argumento por rectángulos inferiores del lema 3.2 externo. En [N395 §§3–7](alternativas/identificar_espigas.md) intentar impugnar (Contraste) sin presuponer conservación de máximos, el uso de un solo origen para $Z'$ y la suma con margen $0.0543$ antes de prefactores. Se paga el contacto sólo para el origen menor en [N383](alternativas/dos_huecos_inversos.md). Para revisar el horizonte usado en el manuscrito sin tomar su invariancia como dato externo, [N387](alternativas/colas_horizonte.md) prueba la versión para cualquier lista finita. Estas alternativas son controles de la identificación que no añaden premisas a la ruta principal.

