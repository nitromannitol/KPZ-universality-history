# Revisión independiente de [149] · Signo del tercer coeficiente

**Dictamen favorable.** Revisé la [versión 4a99ea384d3399f8](149_signo_del_tercer_coeficiente_fisico.md), tomando como entradas [146, (1)–(4)](146_funcion_armonica_de_cuatro_letras.md) y [147, §§1–2 y (2)](147_coeficiente_de_interaccion_entre_vecinas.md). La cota $J_*^+<0.310$ y la conclusión $c_{\rm fis}>0.425$ están justificadas. No advierto fallas que obliguen a modificar la prueba. Se entienden $b,l,r$ enteros en las recurrencias y sumas de colas.

## 1. Parte positiva y marcas interiores

Con $x\ge y$, si $z<y$ el lado izquierdo de (2) es $(-x)_+-(y-z)$. Si $z\ge y$ se obtiene $(-\max(x,z))_+$. Se intercambian $x,y$ en el otro orden. El primer término $U_b$ domina la parte positiva después del indicador $G\le b$, incluso si faltan clases de palabras. La desigualdad puede ser estricta. Por ejemplo con pasado vacío, futuro $P,N_2,N_1$ y $b=2$, ambos órdenes privados valen y los máximos truncados son $(-1,-1,-2)$. Resulta $U_b=1$ y $F_b^+=0$. El uso de una desigualdad en (5) es importante.

Para una palabra unilateral con primera y última marca interiores a distancias $w\le u$ en la lectura desde el centro, [147, (3)] da $Q(w)+k-P(u)-\delta$, donde $\delta=0$ en el pasado y $\delta=1$ en el futuro. Como $Q(w)+k\le T_2(u)$, se obtiene la cota superior $-m(t)-\delta$. Para el otro sentido, al saltar $N_2$ se puede añadir la propia marca al máximo anterior. En un salto de $N_1$ se tiene
$$
 T_1(u)=T_1(u-)+1,\qquad T_2(u)=\max(T_1(u),T_2(u-)).
$$
Si domina el primer candidato, incluido empate, se usa $N_1$ en $u$. Si domina estrictamente el segundo, $T_2(u-)>T_1(u)>Q(u)$. El óptimo anterior contiene una letra interior y su última marca interior está en $v<u$. Leer hasta $v$ recoge ese mismo peso y resta $P(v)\le P(u)$. Así se consigue al menos $-J(u)-\delta$ aunque no se use el salto examinado. Si el conjunto de saltos interiores es vacío el máximo unilateral es $-\infty$.

Al separar una palabra transversal se añaden $Q^-(w^-)+Q^+(w^+)\ge0$ y queda una sola penalización futura. Si cada ganancia unilateral es $\le-r$, la transversal es $\le-2r$. Para $1\le r\le b$ el piso $-b$ conserva el test y se sigue (3), incluido el umbral cero de la mitad futura para $r=1$.

## 2. Desplazamientos y paso al límite

En una letra $Q$ sólo se incrementa $T_2$ si previamente $Q=T_1=T_2$, y entonces siguen iguales. Así $\mathcal O(t)\cap\{m(t)\ge0\}=E_0(t)$. Para cualquier umbral no negativo puede reemplazarse $\mathcal O$ por $E_0$ en la intersección con el test de mínimo. El cambio de $H_1(\mathbf d+l\mathbf1)$ a $H_1(\mathbf d)$ cuesta allí a lo sumo $3l(1+l+P-Q)^2$ por las tres caras. Aplicando [146, (4)] a desplazamiento cero, el error integrado es $O_l(t^{-1/2})$. Esto prueba (4) y da $1/H_1[r]$ para la permanencia a partir de la diagonal de altura $r$.

La suma de colas de $U_b$ con los dos órdenes factoriza por independencia. Se deja $b$ fijo hasta pasar al límite en $t$ por acotación y estabilización de [147, §2]. Los desplazamientos $b,b+1$ se cancelan con sus respectivos pesos en (4). La falta de uniformidad de $O_l$ al crecer $l$ no afecta a (5).

## 3. Primeras vueltas y última subida

Por [146, (3)] con $\mu=1,l=0,d=r-1$, casi seguramente hay un tiempo finito tras el cual $J\ge r$. El reloj superpuesto no explota. En $\{m(\infty)\ge r\}$, por debajo de $r$ están prohibidas ambas letras interiores, aun un $N_1$ que deje $J$ inmóvil. Partiendo de la diagonal, $P,Q$ la conservan. Una primera vuelta a $r-1$ desde arriba debe ser por $Q$ con arrastre completo y por tanto desde $(r,r,r)$. Mientras se permanezca arriba de la barrera, incluidos los pasos con $J=r$ antes y después, se admiten todas las letras. Al trasladar las tres coordenadas en $-r$, la primera salida admisible tiene probabilidad libre exactamente $G_4$.

La ecuación $4f(k)=f(k-1)+f(k+1)$ da $1/V_{r+1}$ en la subida inicial y $V_r/V_{r+1}$ al volver a subir. Se suman prefijos finitos con una subida designada y se exige permanencia después. Así se evita tratar la última subida como tiempo de parada. Desde cero, el factor de cambio de ley del prefijo es $H_1[r]$ y se cancela con la probabilidad de la continuación. Los casos son disjuntos y la razón geométrica es menor que uno por $G_4\le1/2$. Esto da (6). La identidad $V_r^2-V_{r-1}V_{r+1}=1$ verifica la telescópica, con $D_0=1$, y $V_{b+1}/V_b\to2+\sqrt3$.

## 4. Aritmética y signo

Comprobé por fracciones los intervalos impresos, usando [114, §1](114_segundo_termino_de_la_forma_y_centrados.md) y [143, §1](143_tercer_termino_del_costo_individual.md). Para Machin, la suma hasta grado once de cada arcotangente es la cota inferior y al agregar el término de grado trece se obtiene la superior. Al combinar se invierten los extremos del término restado. Los intervalos de $\sqrt3,\sqrt5$ se verifican por cuadrados. La minorante decimal impresa para $c_{\rm ind}$ vale exactamente $9193049393676873529/12500000000000000000>0.735$. Además $1/(3/2+\sqrt3)<20000/64641<0.310$. Con [148, (1) y §3](148_tercer_coeficiente_fisico_y_campo.md) se sigue el desplazamiento estrictamente negativo para $r>0$ finito y, en el campo, $s<t$. Este argumento deja abierto el signo de $J_*$.

**Control finito complementario.** Enumeré 167481 pares de palabras de longitud total hasta siete, incluyendo palabras vacías. Comparé las ganancias por selección directa de subsecuencias con los mínimos de $J$ y con (2)–(3) para $1\le b\le4$. También comparé por conteo de estados el número de prefijos legales que terminan en una subida con la descomposición por vueltas para longitudes hasta 21 y $1\le r\le5$. Sin discrepancias. Estos ensayos sólo controlan casos finitos.
