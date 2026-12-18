# BD bilateral · Prioridades científicas vigentes

Versión 2 del 15 de diciembre de 2026, Santiago de Chile. Se conserva la [versión inicial](historial/2026-12-15_0010/GOAL_BD.md) con el programa fundacional, las cinco notas previas, los dos futuros y los criterios de transferencia. La reorganización sigue la instrucción del usuario del 15 de diciembre y mantiene el objetivo general de demostrar la universalidad KPZ.

## 0. Modelo y trabajos en pausa

En $\mathbb Z$ cada columna tiene un proceso de Poisson independiente de tasa uno. Cada vez que suena $i$ se actualiza sólo
$$
                   h_i\gets\max\{h_{i-1},h_i+1,h_{i+1}\}.
$$
El modelo principal es de adhesión lateral clásica y perfil inicial nulo. Una permanencia en la marca propia cobra uno, un salto a una marca vecina cobra cero y se pueden omitir marcas. Al volver a una columna se usa el mismo reloj. Se denota $B_T=h_0(T)$, con $T$ real determinista. Mantener separadas la adhesión de esquina, la semilla con inaccesibilidad $-\infty$ y su lectura $H^+=\max(0,H)$, los equilibrios y las entradas afines. Para el gradiente $\eta_i=h_{i-1}-h_i$ la recta de pendiente $r$ es $-ri$. Las direcciones son desplazamientos con signo divididos por la duración.

Recuperar [071]–[076] y trabajos posteriores, terminar sus dictámenes y conservar [el punto de retorno](RETORNO_DESVIACIONES.md) para grandes desviaciones, presiones negativas, tiempos de llegada y ventanas críticas. Quedan en pausa las extensiones salvo herramientas directamente útiles a las prioridades de abajo.

## 1. Auditoría de la varianza sublineal

Rehacer desde primeros principios la cota
$$
                \operatorname{Var}(B_T)\le CT/\log(2+T).
$$
Examinar [001]–[008] y sus dependencias reales buscando contraejemplos a cada implicación. Independizarse de los dictámenes existentes. 
Verificar Clark–Ocone para Poisson con el pasado temporal y dos futuros, predictibilidad, volumen finito e infinito, integrabilidad de influencias, control de gradientes en caminos adaptativos, hipercontractividad, promedios espaciales, tiempos aleatorios y dependencias entre sucesos. Comprobar las dos ramas según la forma y excluir toda circularidad. Evaluar si [009] simplifica la prueba. Contrastar la novedad con bibliografía matemática actualizada y fuentes primarias. Reparar brechas en cuanto aparezcan y cambiar de prueba si fuese necesario.

En [auditoria_varianza/](auditoria_varianza/) mantener Prueba_varianza_sublineal.md, .tex y .pdf, DEPENDENCIAS.md, OBJECIONES.md y DICTAMEN.md. El artículo ha de ser matemáticamente autocontenido, con demostraciones completas, dirigido a investigadores externos y limitado a la cota. Elegir la prueba más corta y robusta que se haya podido verificar.

## 2. Fluctuaciones verticales

Frente principal de investigación nueva. Buscar primero $\operatorname{Var}(B_T)\le CT^{1-\epsilon}$ para algún $\epsilon>0$, luego $CT^{2/3}\log^A(2+T)$ con $A$ finito y después $CT^{2/3}$. Trabajar también en cotas inferiores.

### 2.1. Equilibrio en pendiente cero

Para los gradientes de equilibrio de media $r$ sea $S_k^r=\sum_{i=1}^k(\eta_i-r)$. Intentar (168) de [030] **uniformemente** en un entorno de cero, para cada $1\le p<\infty$,
$$
            \|\max_{0\le k\le n}|S_k^r|\|_p
                       \le C_p\sqrt n\log^{3/2}(2+n).
$$
Después eliminar logaritmos. Revisar [022]–[025], [030]–[033], [051]–[056] y las herramientas de centrado de [072]–[074]. Obtener y ensayar por separado versiones debilitadas que basten para mejorar una potencia de tiempo, sin esperar la estimación óptima.

### 2.2. Geometría en la vertical

Con $v(r)=\max_c(g(c)+rc)$ y $c_*=\sup\{c\in[0,1]:g(c)=g(0)\}$, determinar si $c_*=0$ o si hay una faceta horizontal. Investigar concavidad estricta de $g$, diferenciabilidad de $v$ en cero, cotas de $g(0)-g(c)$ y $v(r)-v(0)$, curvatura estricta y regularidad de segundo orden de ambas. Separar las consecuencias de cada escenario. Buscar una disyunción exhaustiva que dé la cota superior KPZ antes de resolver la alternativa.

### 2.3. Transferencia desde pendientes típicas

Cuantificar las constantes y los umbrales temporales en [056]–[061] según $r\to0$. Explorar $r=r(T)$, controlando error de la entrada, deriva de la característica, cambio de centrado y dependencia de las realizaciones acopladas. Ensayar regularización, comparación convexa, promedios en pendiente y la simetría de las dos orientaciones.

## 3. Cotas inferiores de orden KPZ

En Lebesgue casi toda pendiente interior no nula, partir de $c_rT^{1/3}\le\operatorname{Var}(F_T)\le C_rT^{2/3}$ para recta, semilla en dirección característica y tránsito estacionario. Buscar $T^{2/3-o(1)}$ y $c_r T^{2/3}$ desde abajo. Intentar que todo límite subsecuencial a escala $T^{1/3}$ sea no degenerado, verificando momentos. Usar la identidad de dos futuros y dispersión de influencias condicionales, coalescencia y geometría de óptimos, origen aleatorio, presión dinámica positiva a parámetros pequeños, identidades de covarianza en equilibrio, cambios locales de intensidad y perturbaciones de tamaño característico.

## 4. Programa de universalidad

Avanzar hacia principio de invariancia browniano espacial del equilibrio y compresibilidad estática, exponentes de altura $1/3$ y transversal $2/3$, Tracy–Widom GOE para plano y GUE para semilla, Baik–Rains en equilibrio, convergencia conjunta al directed landscape y convergencia de geodésicas. 
Investigar en paralelo las partes que den vías alternativas a las prioridades anteriores, en particular la identificación del paisaje en escalas adaptadas antes de conocer la curvatura exacta.

## 5. Coordinación

Consultar periódicamente en **sólo lectura** los dos ESTADO_ACTUAL.md externos y sus avances posteriores.

- A densidad fija, ../avances/auditoria_kpz/, ../avances/objetivo_2/ y ../CONSOLIDADO_DENSIDAD_FIJA/. Priorizar equilibrio browniano, contactos, curvatura sin hipótesis previas, comparación de franjas e identificación abstracta del paisaje.
- Cerca del eje, ../eje/avances/, tomos IX, X y XII y avances posteriores. Priorizar escalas por secantes de la velocidad, curvatura relativa, contactos uniformes, aproximación browniana e identificación del paisaje antes de conocer la curvatura exacta.

En cada transferencia detectar las hipótesis de orientación unilateral y probar su reemplazo bilateral. Todas las escrituras son en bd/.

## 6. Trabajo y recuperación

Mantener activos los frentes 1 y 2 a la vez, con revisiones adversariales independientes. Priorizar progreso hacia universalidad sobre líneas secundarias. Al estancarse una estrategia identificar la primera estimación fallida, la versión mínima suficiente, una alternativa y el registro de descartes. Continuar con el siguiente problema prioritario tras cada entrega documental o resultado intermedio.

Mantener al día ESTADO_ACTUAL.md por las cuatro prioridades, REGISTRO_BD.md, manuscritos/BD_bilateral.pdf con fuentes, mapa de dependencias y revisiones, y la auditoría especial. Preservar todos los trabajos anteriores, registrar las pruebas y su situación de revisión y actualizar la recuperación después de cada avance significativo.

El primer paso simultáneo es reconstruir [008], atacar (168) con el nuevo centrado y probar hasta dónde llega el cambio de escala de eje.
