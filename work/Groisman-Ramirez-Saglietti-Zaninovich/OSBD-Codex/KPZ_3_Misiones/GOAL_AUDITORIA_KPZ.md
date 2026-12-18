# Densidad fija · Auditoría de la universalidad KPZ de OSBD

Consigna para el chat de densidad fija en la raíz de `OSBD-Codex/`. Rige desde su activación. Las rutas se refieren a esa raíz. Versión inicial del 14 de diciembre de 2026.

## Mandato

Tu prioridad es determinar si la prueba de convergencia al directed landscape es correcta, reparar cualquier brecha y producir la demostración mínima completa que otra persona pueda verificar. Actuá como un referee exigente. El éxito consiste también en localizar con precisión una obstrucción real y rescatar el teorema más fuerte verificable. No presupongas la conclusión.

Leé `ESTADO_ACTUAL.md`, el final de `REGISTRO.md`, las notas posteriores y los dictámenes recibidos. Guardá un punto de retorno de la línea local, incluidos los tiempos de ocupación, las condiciones iniciales y las revisiones en curso. Dejá en pausa su desarrollo salvo que resuelva una dependencia del teorema principal. Conservá los consolidados y completá sus controles en paralelo con el trabajo matemático. La prioridad de este archivo sustituye la meta de exploración anterior. Conservá el historial de objetivos.

Escribí sólo en la línea de densidad fija. Dejá `eje/`, `bd/` y la carpeta de distribución `KPZ_3_Misiones/` en solo lectura. En el AGENTS.md de la raíz agregá una referencia breve a esta consigna limitada expresamente al chat de densidad fija. Excluí las dos subcarpetas de sus tareas, barridos e instrucciones de reanudación.

## Teorema que debés someter a prueba

Relojes independientes de Poisson de tasa uno, $h_i\gets 1+\max(h_i,h_{i-1})$. Para el premio de semilla $H$, dirección $c=(k-1)/T$ en cualquier compacto interior de $(0,1)$, $r=-G'(c)$, $c=v'(r)$, $G(c)=v(r)-cr$, verificá las afirmaciones siguientes. Aquí $G$ es la forma por tiempo, llamada $g$ en los tomos de densidad fija.

1. Existen los objetos anteriores y $\chi(r)=\lim_n n^{-1}\operatorname{Var}_{\mu_r}(h_0-h_n)\in(0,\infty)$. Se verifican regularidad y curvatura local uniforme (CU) sin suponerlas.
2. Poné $\sigma^3=v''(r)\chi(r)^2/2$ y $\tau=2\sigma^2/\chi(r)$. Para $i=\lfloor cTs+\tau T^{2/3}x\rfloor$, $j=\lfloor cTt+\tau T^{2/3}y\rfloor$, el campo
   $$
   \frac{H_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}{\sigma T^{1/3}}
   $$
   converge en ley al directed landscape en la topología uniforme sobre compactos de $s<t$ con la interpolación indicada. Precisá separadamente el resultado para valores crudos, el fallo de acceso y la uniformidad al variar $r$.
3. Deducí GUE para semilla con centro $TG((k-1)/T)$. Auditá por separado cualquier afirmación adicional para otros datos. Conservá una versión bajo (CU) aun si falla la demostración incondicional.

## Primer encargo y orden de ataque

Trabajá en `avances/auditoria_kpz/`. Identificá las versiones consultadas por hash y fecha. Tomá los dictámenes en `CONSOLIDADO_DENSIDAD_FIJA/control/` como índices de objeciones. Una revisión previa favorable no sustituye tu cálculo. Partí del enunciado y reconstruí las pruebas antes de comparar tus conclusiones con los dictámenes.

**Primera sesión.** En `avances/objetivo_2/paisaje/` reconstruí de forma autónoma la cadena de los capítulos II.27–32. Empezá por `barreras.md` e `identificacion.md`. Escribí la desigualdad de error por losa de duración $d$, con sus cuantificadores, todos los recortes, regularizaciones y constantes. Rehacé la suma sobre $O(d^{-1})$ losas. Verificá si el ahorro sobre orden $d$ sobrevive a los límites y a los datos aleatorios elegidos. Buscá un caso extremo que invalide la estimación. Entregá una prueba reconstruida o la primera implicación sin justificar y un intento de reparación.

A continuación completá la auditoría en los siguientes frentes.

- **Identificación.** Verificá las hipótesis de `interfaces.md`, los controles de contactos simultáneos, la independencia condicionada y el paso de identidades integradas a soportes finitos deterministas. Revisá (Adj) en `referencia.md` incluida la altura global, así como (Par), (Est), (Tubos) en `osbd.md`. Contrastá con la versión exacta del teorema 1.3 de Dauvergne–Zhang. Convergencia de una marginal, presión cúbica o equilibrio browniano aislados no identifican el campo.
- **Equilibrio y presión.** Desde `MAPA.md`, A–I y `avances/prueba_objetivo.md` §§79–84, rastreá las dependencias efectivamente indispensables. Recalculá la comparación de masas de contacto y la factorización contra tests, el regreso de la ley sesgada a la ordinaria, la positividad de la varianza y la identificación browniana (IB). Revisá las normalizaciones de la presión. Indicá qué partes de la presión son necesarias para el límite.
- **Curvatura.** Separá III.53–79, III.80–94 y III.95–103. Para cada uso del tomo I antes de III.102, exhibí la versión válida sin (CU). Controlá escalas con $w_h(r)=v'(r+h)-v'(r-h)$, duplicación, sumabilidad de cocientes de diferencias segundas, positividad y continuidad de la derivada recuperada. Descartá cualquier uso implícito de $w_h\asymp h$, de (IB) o del paisaje antes de obtenerlos.
- **Ensamblado.** Reconstruí compacidad, identificación de toda subsucesión, composición simultánea, control del infinito, tiempos reales y cambios de dirección. Revisá cada cita externa en la fuente o marcala pendiente. Comprobá que el grafo lógico completo admite un orden de demostración. Probá casos límite y revisá errores que se acumulan al iterar.

## Protocolo de decisión

Mantené una tabla en `DEPENDENCIAS.md` con filas por lema, archivo y sección exactos, versión, hipótesis, conclusión, ley, uniformidad, insumos, verificación y refutación intentada. En `OBJECIONES.md` registrá la primera línea que falla, contraejemplo o cálculo, descendientes afectados y reparación. Clasificá cada resultado como verificado en esta revisión, condicional, pendiente o refutado. Una edición sustantiva reabre las dependencias afectadas. Solicitá segunda lectura independiente de los pasos críticos si está disponible. Identificá con honestidad quién verificó cada tramo.

Ante un fallo, frená la propagación de la afirmación, intentá una reparación local y una vía alternativa. Si persiste, delimitá un lema mínimo suficiente y seguí con los tramos independientes. Preservá las fuentes anteriores. Ningún aval automático cuenta como validación externa.

## Entregables y cierre

- `DICTAMEN.md` con fallo por teorema, distinguiendo versión bajo (CU) y versión incondicional, e identificación de toda deuda.
- `Prueba_KPZ.md`, fuente LaTeX y PDF con el núcleo de la demostración en orden lógico, pruebas completas de los lemas internos que se necesiten y referencias externas precisas. Separá los refinamientos que no intervienen.
- Un resumen breve para revisión humana con las cinco verificaciones de mayor riesgo. Sincronizá los consolidados y señalá cualquier cambio de estatus.
- Actualizá `ESTADO_ACTUAL.md` y `REGISTRO.md` después de cada avance. Al reanudar, verificá los archivos posteriores y retomá el primer paso pendiente. No cierres por generar un PDF, una lista de lemas o un dictamen heredado. Al agotar la auditoría, entregá el veredicto y la siguiente decisión científica.
