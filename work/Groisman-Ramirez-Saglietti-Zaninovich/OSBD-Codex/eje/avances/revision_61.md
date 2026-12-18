# Revisión independiente del costo logarítmico de los bordes

**13 de diciembre de 2026. Dictamen favorable a [61, (1)–(2)] y a su aplicación.** Rehice la prueba de [61](61_bordes_logaritmicos.md) con atención a las desigualdades (3)–(6), las dos orientaciones y el carácter simultáneo. La cota obtenida es $O_A(\log(2+\ell))$ en las unidades crudas, con fallo $O_A(\ell^{-A})$ en la ventana polinómica fijada. El argumento funciona para todo óptimo, incluso si los extremos, el sufijo o la cadena se eligen con los relojes. No encontré una pérdida de potencia ni una dependencia circular de la inducción de [55].

Hay una ambigüedad en la frase de [61, §3] sobre la «primera marca de las últimas $p$ columnas al leer hacia atrás». Si se toma la primera encontrada durante la lectura inversa, (5) es falsa. Se necesita la primera **en el orden cronológico original**, que es la última de ese prefijo en la cadena invertida. La demostración y la aplicación de §5 funcionan con esta segunda lectura. En §3 de este dictamen doy las fórmulas precisas y un contraejemplo a la primera lectura.

## 1. Alcance de los cuantificadores y del encierro

Fijé $c,C,B,P,A$ como en [61, §1]. Las bandas y los intervalos, incluidos los de [61, §5], se toman en la ventana polinómica indicada, ampliada en un margen fijo o logarítmico para las mallas. La traslación por un origen determinista conserva la probabilidad del enunciado. Una intersección sobre **todas** las traslaciones de la ventana en la recta no tendría esa propiedad, pues ya un reloj presenta huecos arbitrariamente grandes. La comparación de dos alturas en [61, §1] es para la misma banda y para intervalos comprendidos entre un mismo $(u',v')$ y $[u,v]$. Puede hacerse a la vez para todas esas elecciones. Ni la banda ni el par de intervalos que se use al final deben fijarse antes de muestrear el ambiente.

En la ley de procesos de Poisson independientes de tasa uno, casi seguramente no hay coincidencias de tiempos entre marcas y hay finitud local. Para cada caja y convención de las puntas, la inducción sobre sus marcas de [59, §2](59_transferencia_osbd.md) da el máximo de altura inicial más número de marcas tomadas. La opción de ignorar la marca de una columna está dominada por tomarla desde esa columna. Todo avance recoge una marca de la columna de llegada. Por tanto las columnas **con marcas tomadas** de una cadena no vacía que acaba en la última columna forman un sufijo sin huecos. El número $h$ se cuenta hasta la primera columna con marca tomada, aunque la cadena haya comenzado en la columna anterior. La cadena vacía sólo da una altura inicial, a lo sumo cero.

En el plano todo sufijo viable se realiza comenzando con valor cero en su primera columna y tomando allí su primera marca. El vacío también está permitido. Por eso el plano en $[u,v]$ da exactamente $U$. En la semilla se realiza cualquier cadena de visitas completas en $(u',v')$. Monotonía en el perfil e inclusión de los intervalos dan el encierro aun si una punta es una marca. La comparación es gráfica.

## 2. Ganancia de precisión en (3)–(4)

Para $1\le d\le m_b=\lfloor\ell^{1/20}\rfloor$ y un par fijo de extremos enteros con $0\le V\le4C'd\ell+2$, la construcción de [44, §§3 y 4.1](44_base_de_la_induccion.md) se usa en longitud $O(\ell^{21/20})$, también para $d<m_0$. El error del libre acoplado con la referencia de deriva uno es $\le C d\ell^{31/100}$ salvo fallo de potencia arbitraria. A duración $V$ la referencia tiene ley $V+\sqrt V L_d^B(0,1)$. Para $V=0$ el libre en un punto entero fijo es cero casi seguramente. La cola bilateral a nivel $a$ para $d^{1/6}|L_d^B(0,1)-2\sqrt d|$ es $\le C \exp(-c a^{3/2})$ por el teorema 2.5 de DOV en la identificación de la primera línea verificada en la [auditoría de geometría, §1](auditoria_integral_geometria.md). Así se puede fijar $a=D_A\Lambda^{2/3}$, $\Lambda=\log(2+\ell)$, con $D_A$ grande según la potencia y el grado de la unión.

Para cada caja determinista se transfiere primero la probabilidad a la ley de los relojes. Hay a lo sumo un polinomio en $\ell$ de bandas y pares enteros. Se suman los fallos sin exigir un acoplamiento browniano común. El error resultante respecto de $V+2\sqrt{dV}$ es
$$
  \le C_A\Lambda^{2/3}\sqrt V\,d^{-1/6}+C d\ell^{31/100}
  \le C'_A\Lambda^{2/3}\sqrt\ell\,d^{1/3}+C d\ell^{31/100}.
$$
En particular el exponente $2/3$ del logaritmo se fija mediante la cola puntual. Un polilogaritmo sin controlar su exponente en las alturas de orden $\Lambda$ sería insuficiente.

Para el signo superior se cubre el intervalo por el cerrado con extremos enteros exteriores. Para el inferior se usa un cerrado estrictamente interior, por ejemplo con extremos $\lfloor w\rfloor+1$ y $\lceil w+V\rceil-1$. En este último caso $V/d\in[c'\ell,C'\ell]$ permite aplicar [44, (4a)] con comparabilidad inferior $c'/2$ tras el redondeo. La variación de la forma es $O(1+\sqrt d)$ aun cerca de cero. Las tres pérdidas adicionales divididas por $\sqrt\ell\,d^{1/3}$ son a lo sumo
$$
 C(\ell^{-1/2}+\ell^{-1/2+1/120}),\qquad
 C_A \ell^{-1/2+1/12}\Lambda,\qquad
 C\ell^{-19/100+1/30},
$$
por redondeo, visitas y acoplamiento respectivamente. Todas son $o(1)$. En la duración original vale exactamente
$$
 V+2\sqrt{dV}-\mathcal T_{d,\theta}(V)
 =-d\sqrt\theta\left(\sqrt{V/(d\theta)}-1\right)^2.
$$
Esto prueba los dos signos hasta $m_b$ para todo $\theta$ permitido, que puede elegirse después de las uniones.

Para $d>m_b$ se toman las partes equilibradas $d_i$ de [61, §2]. Cualquier cadena libre induce cortes no decrecientes, con duraciones $V_i$ que suman $V$, incluso si alguna parte no recibe marcas. Las duraciones parciales pueden superar $4d_i\theta$. El uso de [44, (6a)] para **toda** duración resuelve este punto. Las tangentes se suman y por convexidad de $x+1-2\sqrt x$ en $[0,\infty)$, con pesos $d_i/d$, se conserva como mínimo la pérdida global. Para el signo inferior las partes se toman en intervalos abiertos consecutivos con $V_i=d_iV/d$. Se concatenan estrictamente y sus formas se suman con igualdad. En ambas estimaciones el error relativo a $d\sqrt\ell$ queda acotado por
$$
 C_A\Lambda^{C_A}m_b^{-2/3}=o(\ell^{-1/200}).
$$
Estas son cotas simultáneas en las puntas reales y las bandas. Para leer hacia atrás se aplica el mismo evento a los relojes reflejados por $(i,t)\mapsto(-i,-t)$, con la ventana también reflejada. Se suman dos fallos. No se requiere independencia entre las dos orientaciones.

## 3. Cortes de un óptimo y sentido de la reversión

Sea $\pi$ la cadena óptima en $[a,b]$ con las convenciones de extremos que correspondan. Numeremos sus columnas $1,\ldots,d$ en orden de recorrido. Para $p<d$ las dos duraciones de [61, (5)] son
$$
 r_{\rm izq}=\max\{t:(i,t)\in\pi,\ i\le p\}-a,\qquad
 r_{\rm der}=b-\min\{t:(i,t)\in\pi,\ i>d-p\}.
$$
Ambos conjuntos incluyen sólo marcas elegidas en $\pi$. Si $p=d$ se usa $b-a$ en las dos direcciones. Las cantidades $d,h,p$ son enteras. En particular el redondeo hacia abajo de una altura $\ge2h$ todavía es $\ge h$ al dividirla por dos. Éste es el uso de $h$ como número de columnas, o como $R$ entero en §5.

En una etapa de $l\ge2h$ columnas, sea $i=\lfloor l/2\rfloor$, $j=l-i$ y sea $r$ la duración hasta la última marca tomada en las primeras $i$ columnas de la etapa. La parte inicial es óptima para visitas completas con la misma punta izquierda y punta derecha cerrada. Una mejor cadena en ese intervalo se concatenaría estrictamente con la siguiente marca ya elegida de la etapa. Este argumento sigue siendo válido en todas las divisiones, aunque el instante de corte sea una marca. La parte restante sólo requiere una cota superior por el libre cerrado.

Supongamos $\theta_l\in[c\ell/2,4C\ell]$ para la duración por columna de la etapa. Se tiene $i,j\ge l/3$. Las dos duraciones parciales están entre cero y tres veces la nominal de cada una. Por (4) en el interior abierto de la etapa y (3) en las dos partes cerradas, restando las tangentes y descartando la segunda pérdida, resulta
$$
 c_2 i\sqrt{\theta_l}
       \left(\sqrt{\frac r{i\theta_l}}-1\right)^2
       \le D_A\sqrt\ell\,(lE_l+iE_i+jE_j).
$$
Como $kE_k=\Lambda^{2/3}k^{1/3}+k\ell^{-1/200}$ es creciente, el paréntesis es $\le3lE_l$. Dividir y extraer raíz da (6) con constante uniforme en la etapa y el óptimo.

Escribamos $l_0=d,\ l_{k+1}=\lfloor l_k/2\rfloor$ hasta $l_J=p<2h$ por primera vez. Si $J>0$ entonces $p\ge h$ y $l_k\ge 2^{J-k}p$. Hay a lo sumo $C_P\Lambda$ etapas por la cota polinómica de la altura. Cada suma parcial de las cotas de (6) está dominada por
$$
 D'_A\left((\Lambda/h)^{1/3}+\Lambda\ell^{-1/400}\right)
$$
por la serie geométrica. Primero se fija $C_4$ en $R=\lceil C_4\Lambda\rceil$, luego $\ell$ para que esto sea $<1/10$ si $h\ge R$. La pendiente siguiente es $\theta_i=r/i=\theta_l(1+x_l)^2$ con $|x_l|$ acotado por (6). Por tanto el logaritmo del cociente acumulado tiene módulo $\le4\sum|x_l|<0.4<\log 2$. Esta cuenta se aplica a toda lista inicial de pasos ya justificados. Desde $\theta_d\in[c\ell,2C\ell]$ garantiza la admisibilidad de la siguiente etapa y cierra la inducción. El caso $p=d$ es inmediato.

La cadena invertida con columnas y tiempos reflejados es óptima en el intervalo reflejado con ambas convenciones intercambiadas. Su prefijo de $p$ columnas termina en el tiempo opuesto al **mínimo** de los tiempos seleccionados en las últimas $p$ columnas originales. Así se obtiene $r_{\rm der}$ tal como está escrito arriba.

Si en cambio se midiera hasta la primera marca encontrada al recorrer la cadena hacia atrás, se mediría hasta su última marca cronológica. Por ejemplo, con $P=2$, $d=2R$, $h=R$ y $b-a=cd\ell$, se tiene $p=R$. En el intervalo cerrado, toda óptima viable toma la última marca disponible en la columna final, pues de otro modo podría agregarla. Con probabilidad tendiente a uno hay una marca de esa columna en los últimos $\sqrt\ell$ de tiempo y hay viabilidad. La duración mal interpretada sería $\le\sqrt\ell$, incompatible con la cota inferior de (5). Es suficiente escribir explícitamente $r_{\rm der}$ en §3. La cadena usada en [61, §5] requiere justamente esa duración.

## 4. Déficit de los sufijos

En [61, §4] cuando $h>M/2$ el sufijo está contenido en las últimas $d'=\lceil M/2\rceil$ columnas y su cadena es admisible para el libre en ellas, también para $h=M$ por la opción vacía. Con $\theta=(v-u)/M$, la razón de duración en esas $d'$ columnas es $M/d'\le2$. Restando (3) de (4) y descartando la pérdida no negativa queda
$$
 K[M]([u,v])-K[M-h]([u,v])
 \ge (M-d')\sqrt\theta-D_A M\sqrt\ell E_M .
$$
Usé $d'E_{d'}\le M E_M$. Para $M\ge R$ grande, $M-d'\ge M/3$ y $E_M\le C_4^{-2/3}+\ell^{-1/200}$. Se puede asegurar un déficit de al menos $(\sqrt c/6)h\sqrt\ell$.

Si $R\le h\le M/2$, en un sufijo viable $d=M-h\ge h$ y la pendiente inicial está en $[c\ell,2C\ell]$. Para $p,r$ del apartado anterior se tiene
$$
 h\le p<2h,\qquad
 c\ell/2\le r/p\le4C\ell,\qquad
 c\ell/4\le r/(p+h)\le4C\ell.
$$
Se incluye $p=d$ tomando toda la duración. Se usa (3) en las primeras $p$ columnas del sufijo con $\theta=r/p$ y (4) en las primeras $p+h$ de la banda. La nueva cadena queda en $(u,u+r)$, estrictamente antes del resto conservado, que comienza en la columna siguiente a las reemplazadas. Si $p=d$ no queda resto. Como $E_d$ decrece en $d$, el error de las dos pruebas es $\le5D_A h\sqrt\ell E_h$. La ganancia principal se acota por abajo mediante
$$
 \frac{2\sqrt r\,h}{\sqrt{p+h}+\sqrt p}
       \ge \frac{\sqrt{2c}}{\sqrt2+1} h\sqrt\ell .
$$
Aumentando $C_4$ y luego $\ell$ se retiene al menos la mitad. Esto demuestra (7) y (2) para todo entero $h\ge R$ con un único $c_1>0$. Para un sufijo inviable la desigualdad es inmediata. La comparación no ha condicionado los relojes al resultado de ninguna optimización.

## 5. Costo de borrar e insertar

En [61, §5] sea $D$ un exponente fijo tal que las bandas y orígenes enteros a ensayar en la ventana ampliada sean $O(\ell^D)$. Para cada banda de $q\le3R$ columnas y cada origen entero determinista, tomar la primera marca posterior sucesivamente en cada columna tarda una suma de $q$ exponenciales independientes, pues en cada paso se revela un reloj nuevo. En $(w,w+L)$, con $L=C_5\Lambda$, cabe el cerrado de origen $\lfloor w\rfloor+1$ y longitud $L-2$. La cota de demora por Markov exponencial es
$$
 2^{3R} e^{-(L-2)/2}.
$$
Basta $C_5/2>3C_4\log 2+A+D+2$. Se exige el cumplimiento simultáneo en todos los ensayos antes de seleccionar un intervalo con los relojes.

Para la cuenta del libre revisé [56, (3)](56_forma_de_visitas.md). Tras trasladar un origen entero a cero, para $N=\lfloor V\rfloor$ hay $\le2^{N+q}$ sucesiones de cortes enteros no decrecientes desde cero hasta $N$. Con redondeo inferior se encierra la porción de la fila $i$ en $[n_{i-1},n_i+1]$. Para cada sucesión fija la cuenta total en esos intervalos es de Poisson de media $N+q$, por independencia de filas. Con parámetro exponencial uno, el costo de superar $C(N+q)+z$ tras la unión es a lo sumo
$$
 \exp\big(-z-(C-(e-1)-\log 2)(N+q)\big).
$$
Se toma $C$ suficientemente grande y se suma sobre $N$. Redondeando hacia abajo el origen de cualquier intervalo original basta cubrir duraciones $\le L+B\Lambda+2$. Elegir $z=(A+D+2)\Lambda$ da, con la unión, el tope $C_6\Lambda$ pues $q\le3R$. Aquí se gana una potencia de $\Lambda$ frente a sumar los totales de todas las filas sin orden.

En el acierto común tomemos una cadena que alcanza $U$. Las visitas completas son viables por (4), así $U\ge M>0$ y la cadena no es vacía. El déficit de §4 obliga a $h<R$. En particular es óptima en su sufijo. Para $\ell$ grande se tiene $c\ell>2(L+B\Lambda)$, de modo que el intervalo conservado $[u'+L,v'-L]$ tiene longitud positiva incluso para $M=1$.

Si $d=M-h\ge2R$, entonces $M/d<3/2$. En §3, con parámetro $R$ en lugar de $h$, se obtiene $R\le p<2R$ y $2p\le d$. Llamemos $a_1$ al último tiempo elegido de las primeras $p$ columnas y $a_2$ al primero en orden cronológico de las últimas $p$. Se tiene
$$
 u'+L<a_1<a_2<v'-L.
$$
Las dos desigualdades exteriores usan $c\ell p/2>B\Lambda+L$, y la de en medio usa la separación de las dos bandas y el orden temporal estricto. Por tanto toda marca borrada a izquierda pertenece a las primeras $p$ columnas del sufijo y toda borrada a derecha a las últimas $p$. Cada parte borrada es una cadena libre en duración $\le L+B\Lambda$ y altura $<2R$. Se pierden a lo sumo $2C_6\Lambda$ marcas. El segmento conservado recorre columnas consecutivas, pues la cadena original visitaba cada columna del sufijo en orden. Faltan a lo sumo $h+p$ columnas a izquierda y $p$ a derecha, ambas cantidades $\le3R$.

Si $d<2R$ se tiene $M<3R$, y las dos cotas del libre se aplican en la banda entera. Si el segmento queda vacío se puede visitar toda la banda en el primer intervalo de inserción. En los demás casos se insertan las visitas faltantes en $(u',u'+L)$ y $(v'-L,v')$. Esto conserva el orden estricto aun si existen marcas seleccionadas exactamente en las puntas del segmento conservado. No se necesita que los relojes de las inserciones sean independientes de la cadena inicial.

Con las constantes auxiliares de (3)–(6) fijadas antes de $C_4$, se eligen $C_4,C_5,C_6$ en ese orden y al final $C_A\ge\max(C_4+1,2C_6)$ en (1)–(2). El signo $U\ge K[M]((u',v'))$ se sigue de la opción $h=0$ y la inclusión. La cadena construida prueba la desigualdad restante. Para cualquier perfil admitido, una cadena con $h\ge C_A\Lambda$ omisiones tiene contribución a lo sumo $K[M-h]([u,v])$ por el signo de la altura inicial. El óptimo del perfil es al menos $U-C_A\Lambda$. El déficit es por tanto $\ge c_1h\sqrt\ell-C_A\Lambda\ge c_1h\sqrt\ell/2$, incluida la cadena vacía cuando entra en el rango.

## 6. Campo y momentos

En las coordenadas de [59, (1)](59_transferencia_osbd.md) en un compacto de $s<t$ se tiene $M=K(t-s)+O(1)\asymp K$ y $v-u=K\ell(t-s)+O_{\mathcal C}(\ell K^{2/3})$. Se puede tomar un grado $P>\nu+1$. Para cubrir las perturbaciones y ambos redondeos se usan los tiempos exteriores $u-H,v+H$ y los interiores $u+H,v-H$, con $H=B_0\Lambda+2$. Satisfacen [61, §1] con $B=2B_0+4$ para $\ell$ grande, ampliando el intervalo de pendientes por constantes fijas. El valor nominal de visitas cerradas y todos los valores de OSBD perturbados quedan en el mismo encierro. El error dividido por $\sqrt\ell K^{1/3}$ tiende a cero aun si $K$ crece lentamente.

Para usar [58, (2)](58_campo_de_visitas.md) se toman las filas $(i-1,j]$, con $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$, como en [59, (6)] con $h=0$. Los argumentos modificados distan del original en $O_{\mathcal C}(|\tau/w_K-1|+K^{-2/3}+K^{-1})$. El centro de [58, (1)] menos el de [59, (1)] en los tiempos nominales es $c_\ell(M-K(t-s))=O(\sqrt\ell)$ por [57, (2)], despreciable tras dividir. Esto verifica la ruta propuesta sin [59, (7)]. Las estimaciones gráficas de bordes son independientes de [55]. La identificación del límite usa [57]–[58].

Con piso cero en ambos pesos el supremo de la diferencia en el fallo es a lo sumo la cuenta total $N$ en la ventana ampliada, con $\|N\|_{2q}=O_q(\ell^{2P})$. Por Hölder el costo en norma $L^q$ es $O_q(\ell^{2P-A/(2q)})$, que se absorbe tomando $A>4Pq$. El supremo sobre perfiles se reduce a los extremos por monotonía incluso con ese piso. Para los tiempos, la enumeración de marcas en la ventana da evaluaciones conjuntamente medibles y se puede usar la compleción como en [58, §5]. Así queda la cota $O_q(\Lambda)$ en las unidades crudas con piso. En ausencia de piso la inviabilidad de la semilla o de las visitas tiene probabilidad positiva en una caja finita, de modo que esta conclusión de momentos no estaría justificada.

La versión de [61] revisada tiene prefijo SHA-256 85436a2c9057b63f. Para [44], [56], [58] y [59] los prefijos respectivos son 6534cdb4, 86a13225, f7c333c2 y ee11e302.
