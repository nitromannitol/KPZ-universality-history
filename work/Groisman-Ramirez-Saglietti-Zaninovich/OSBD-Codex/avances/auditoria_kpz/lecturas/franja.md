# Segunda lectura de la franja y las réplicas

**Dictamen del 14 de diciembre de 2026.** Verifico las implicaciones de N062 y N063 desde los resultados previos indicados abajo. En particular la contracción en primera norma es válida sin extraer subsucesiones. La estimación local exacta y la escala propia no requieren (CU), (IB), presión ni una comparación de $w_h$ con $h$. La última deducción de (Momentos-E) en N063 es condicional a que $v'$ sea localmente Lipschitz. Aquí no se verifica esa regularidad.

## Versiones y alcance

Cotejé los SHA-256 con [VERSIONES.tsv](../VERSIONES.tsv). Las fechas de modificación son locales de Santiago. Los números de línea corresponden a estas versiones.

| Texto | Fecha y hora | SHA-256 |
|---|---|---|
| [N062](../prueba/18_franja.md) | 2026-12-14 20:38:10 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| [N063](../prueba/19_replicas.md) | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| [V171](../../objetivo_2/forma/franja.md), 3–56 | 2026-12-13 22:39:32 | `6fa9b74269415414efc0118a44d5b53937cad982ddca3f582312f97d89df32ee` |
| [V189](../../objetivo_2/forma/replicas.md), 3–81 | 2026-12-13 22:41:07 | `65cd418ae477337b412155dfa4acbc915cbba5fe1d3026b0cc6947c3472d8b88` |
| [V172](../../objetivo_2/forma/inmovilidad.md), 10–29 | 2026-12-13 22:51:55 | `d9eb4e8520842e303bfc252b1388734eafbe1e9fe75d877deb9e0e3e0d0aee14` |

Uso como enunciados previos los siguientes textos en sus versiones registradas. [N017](../prueba/01_modelo.md), 5–31, fija el sentido de la marcha, el cobro en $(a,b]$, el cono finito, (Caminos) y el máximo libre $W_t$. [N019](../prueba/03_equilibrio.md), 5–18 y 67, da estacionariedad, $\mathbb E\eta_i=z$, $\mathbb E J_i(s)=sv(z)$ y existencia de $\mu_z$. [N030](../prueba/06_velocidad.md), 3–9 y 198–204, asegura $c_z\in(0,1)$ y crecimiento estricto de $v'$ en el intervalo interior. De [N029](../prueba/04_listas.md), 5–25 y 65, se usan (Masa), (Martingala) y la inversión de los cobros, sin las restricciones de escala de (Oscilación). [N031](../prueba/07_encaje.md), 88–92, controla redondeos. [N055](../prueba/16_difusivo.md), 3–9, da (Difusivo) para todo orden fijo. La cota espacial sobre cualquier intervalo de $n$ filas se obtiene por traslación desde su extremo y, para diferencias entre filas variables, multiplicando el máximo por dos.

Los precios varían en un compacto interior, ampliado a su envolvente intervalar cuando haga falta. En todas las estimaciones de equilibrio se muestrea la ley ordinaria en el corte inicial determinista, independiente de los relojes posteriores. La uniformidad es de constantes para datos deterministas. Los supremos sobre caminos y cortes en una franja determinista sí son simultáneos. En particular, $\sup_{t\le T}\|X_z(t)\|_p$ no estima la norma del supremo temporal.

## N062, líneas 12–54. Reinicio desde una lista recortada

Con $L=U_z(T)+\sqrt R$ se tiene $L\ge1$ y $U_z(T)\le C\sqrt{1+T}$ aplicando (Difusivo) a la corriente y al incremento espacial de longitud $\lfloor c_zt\rfloor$. A duración fija $s$, la comparación entre los máximos con entrada evolucionada y trasladada usa la misma entrada en ambos. La segunda media es $V_z(A)+zm$ porque al reanclar en $-m$ queda una copia del perfil y $\mathbb E h_{-m}=zm$. En la resta aparece $+zm-j_zs$, con el signo correcto. En una fila determinista del soporte queda $X_z(s)$ en ley y las dos oscilaciones cuestan en conjunto $C\sqrt R$. Esto vale para **todo** valor de los premios de la lista. La cota en primera norma de la martingala libre es por tanto $CL$, incluso si hay huecos.

En el recinto de radio $R+2$ hay un número finito de filas y marcas a horizonte fijo. Los tiempos de cambios de sección son deterministas y se pueden incluir junto a los lados de las marcas al describir los supremos. El margen permite la sección continua por derecha en lectura inversa. Una eliminación sólo baja $V_z$ y una entrada vacía lo deja igual. Una marca sube $Y$ a lo sumo $j_z$ por (Masa). En un corte por el lado que excluye la marca, la actualización inversa que la incluye tampoco pierde la opción de quedarse. Si el soporte queda vacío ya no puede reaparecer. El valor inicial es $\le C\sqrt R$ al restar en la esperanza una altura corregida de media cero en la sección final.

En una parada viable $\sigma$, el diámetro del soporte es $\le 2R+4$. Condicionalmente a lo revelado, se fijan la lista y el tiempo restante $T-\sigma$. El incremento de $Y$ hasta $\sigma+u$ está dominado, para todos los $u$ restantes, por $M_u$ desde esa lista bajo los relojes frescos. Por Doob para $M^+$, alcanzar $2CL$ tiene probabilidad a lo sumo $1/2$. Antes de completar $k$ subidas el máximo es $\le Y_0+k(2CL+j_z)$ y la probabilidad de completarlas es $\le2^{-k}$. Esto da la cola exponencial, ya que $j_z$ es acotado. Jensen domina el premio con el precio de los avances, sin usar una altura media en una fila elegida por el ganador.

## N062, línea 56. Inversión y borde abierto

Para un camino desde $i$ en $0$ hasta $y$ en $t\le T$, sean $p_1,\ldots,p_n$ las filas de todos sus cobros. Si $n>0$, $p_n=y$, $p_1=i+\delta$ con $\delta\in\{0,1\}$ y los pasos son cero o uno. En $(u,x)\mapsto(T-u,-x)$ se empieza en $-y$, se toma la lista $-p_n,\ldots,-p_1$ y se termina en $-p_1$. Las permanencias adicionales sólo aumentan el premio. El avance es $y-i-\delta$, de modo que la pérdida de precio es $z\delta\le |z|$. El caso de una sola marca que hace avanzar al inicio muestra por qué no se puede exigir la llegada en $-i$ sin costo.

Entre dos cobros, al corregir el signo, la fila nueva es la del cobro siguiente y la anterior la del precedente. La diferencia es a lo sumo uno, también entre el inicio y el primer cobro y después del último. Para $n=0$ la vertical reflejada sirve. La recta reflejada tiene ordenada $-b-c'T$ y velocidad $c'$. Si $t$ es la última marca cobrada, la primera marca reflejada queda en el borde abierto $T-t$. Se empieza en $T-t-\rho$ por una vertical, con $0<\rho<\min(t,1)$, y se manda $\rho$ a cero. El costo de centrado es $j_z\rho$ y el desplazamiento de la recta en esa extensión no supera $\rho$. A $t=0$ no hay cobro. Las marcas en los extremos deterministas forman un nulo. En consecuencia, simultáneamente sobre esos caminos,
$$
 P_z^{\rm inicio}(R)\le P_z^{\rm final,reflejada}(R+2)+|z|.
$$
Como $\sqrt{R+2}\le\sqrt{3R}$, se conserva la cola con constantes uniformes, ajustando el prefactor para umbrales pequeños. Esto explicita el margen de V171, línea 56, y [V179](../../objetivo_2/forma/oscilacion.md), línea 57.

## N063, líneas 3–63. Cortes y déficit

Con $R=U/h$, $hU\ge1$ y $hw_hT\le U$, se tiene $\sqrt R\le U$. En el corte $-u$ el desvío firmado del sufijo es $e=y-i(-u)-cu$. Usando $z=r+h\,\operatorname{sgn}(e)$ en ese sufijo,
$$
 Z_r^{\rm suf}=Z_z^{\rm suf}-h|e|+u[v(z)-v(r)-(z-r)c].
$$
El corchete está entre cero y $hw_h$. Si el máximo de $|e|$ se da sólo en un límite izquierdo, se toman cortes que se aproximan por izquierda dentro del mismo tramo. El sufijo contiene la marca y el prefijo la excluye. En el corte por derecha la contiene el prefijo. Los dos supremos de franja mayoran las cantidades antes de pasar al límite. Esto conserva la pérdida exacta $sU$ en el anillo $[sR,2sR]$, sin contar dos veces la marca. El corte inicial permite prefijo vacío. La estimación no aplica Markov en el instante de máximo desvío, que podría depender del futuro.

Por (Franja), cada máximo positivo excede $sU/8$ con probabilidad $\le Ce^{-d\sqrt s}$. La oscilación inicial, incluido el redondeo en $y-m$, cuesta $\le C_p\sqrt{sR}$ en norma $p$, de modo que a ese umbral la probabilidad es $\le C_p s^{-p/2}$. Si $s\ge8a$ y los tres aportes están bajo el umbral, su suma menos $sU$ más $U$ es menor que $-aU$. La suma diádica da (Salida-franja), añadiendo para la cola superior la franja central al umbral $aU$. Sin entrada queda la cola exponencial en $\sqrt a$.

Para distinguir los dos máximos escribo $W^{\rm fr}_l$ para el restringido de N063, línea 47, y $W_t(r)$ para el libre de N017. El primero puede ser $-\infty$. Si $X_l\ge-aU/4$, no ocurre la salida y la oscilación $O_l$ de $|S_l|$ es $\le aU/4$, sigue $W^{\rm fr}_l\ge-aU/2$. La primera excepción cuesta $\le4/a$. En $k>q$ franjas trasladadas, los $W^{\rm fr}_l$ son iid por disjunción de los conjuntos de espacio y tiempo, aunque una misma fila visite dos franjas en tiempos distintos. Se evalúan todos los $X_l$ en la misma evolución. Los incrementos centrados en los dos cortes dan $\|X_l-X_1\|_p+\|O_l\|_p\le C_{p,k}\sqrt{aR}$. Con costo $\le C_q a^{-q}$ se acotan ambas cantidades aleatorias por $aU/8$ para todas las copias. Entonces
$$
 X_1<-aU\quad\Longrightarrow\quad
 W^{\rm fr}_l\le X_l+O_l<-3aU/4\qquad(1\le l\le k).
$$
Se usa la probabilidad **incondicional** de esa intersección de déficits, $\le(C/a)^k$, sin condicionar por el control de las entradas. Con la nueva cola de $X_l$ se repite el primer paso, ahora con costo $\le C_q a^{-q}$, absorbiendo $1\le a<4$ en la constante. El máximo libre centrado domina al restringido y tiene la cola superior ya calculada. Integrando con $q>p$ resulta (Momento-franja). No se toma ningún momento de un máximo que pueda ser infinito negativo.

## N063, líneas 66–111. Primera norma e iteración

Sea $T_a$ el recorte a $[-aU,aU]$, con $T_a(-\infty)=-aU$, y $V_l=T_a(W^{\rm fr}_l)$. En el evento de localización del óptimo se tiene $|T_a(X_l)-V_l|\le O_l$. Fuera se paga $2aU$ con probabilidad $\le C_{q+1}a^{-q-1}$. Para el otro error,
$$
 \mathbb E|X_l-T_a(X_l)|\le
 \frac{\mathbb E|X_l|^{q+1}}{(aU)^q}\le C_q a^{-q}U.
$$
Así $D=\mathbb E|X_l-V_l|\le C\sqrt{aR}+C_q a^{-q}U$. El centrado de $X_1$ da $|\mathbb EV_1|\le D$. Jensen condicional a $V_1$ y la independencia de $V_2$ dan
$$
 \mathbb E|X_1|\le 2D+\mathbb E|V_1-V_2|
               \le 4D+\mathbb E|X_1-X_2|.
$$
Esta cuenta no requiere independencia de los tránsitos, ni independencia entre un máximo restringido y la entrada del otro. Primero se fija $q$, luego $a$ grande según $\epsilon_0$, y se usa $C\sqrt{aU/h}\le \epsilon_0 U/2+C^2a/(2\epsilon_0h)$. Al sumar el uno de $U_r$ y tomar el supremo de las medias, $U_r\le C_{\epsilon_0}/h+\epsilon_0 U$. Con $M=\max(U_{r-h},U_{r+h})$, $U\le b+U_r+M$ y $\epsilon_0/(1-\epsilon_0)\le\epsilon$ resulta (Retroacción). Es una prueba directa que sustituye válidamente a V189, líneas 74–81.

En el paso $k$ de la rama elegida, el semipaso hasta el borde más cercano es al menos $2^{-k-2}h$ y todos los precios quedan dentro del intervalo original. La variación usada es $\le w_h(r)$ por monotonía. El costo se suma con pesos $4^{-k}$ y el resto a profundidad $n$ es $\le C4^{-n}\sqrt{1+T}$, que desaparece a parámetros fijos. Esto reproduce V172, líneas 12–18. Para $|z-r|\le h/4$ y paso $h/4$, los tres precios están en la ventana $h/2$. Con $Tw_h\le B^2$, las unidades provisionales son $\le C B$ y $\le C B^2$. En la cola de salida se reduce $a$ por la constante de comparación de radios, incluido $C_0$, y se usa la cota uno para $a$ pequeño. El argumento vale para cada duración determinista hasta el horizonte y para todos los óptimos a ese destino. El caso $t=0$ es inmediato.

Finalmente, si $v'$ es Lipschitz con constante $L$ en una ampliación compacta, $w_{1/B}\le2L/B$. Se elige $C_1^3\ge2L$ y $C_1$ tan grande que $1/C_1$ quepa en el margen interior. Con $B=C_1(1+t)^{1/3}$, (Escala-propia) y (Difusivo) producen las dos desigualdades de [N001](../prueba/60_compacidad.md), 5–14, por traslación y estacionariedad. Ninguna de estas cuentas aporta por sí sola la hipótesis Lipschitz.
