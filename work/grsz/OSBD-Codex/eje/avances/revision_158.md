# Revisión adversarial de [158] · Dos llegadas con exterior arbitrario

**Dictamen favorable a (1).** Revisé [158](158_dos_llegadas_en_cuatro_relojes.md), versión 8d29aac4a1c11f5f, contra [141, §§3–4](141_interaccion_de_filas_no_consecutivas.md), versión 3278f133bd31a67e, y la fuente de [141, (3)]. No encontré una brecha. La cota es uniforme en cualquier configuración exterior finita admisible y en los extremos y sus lados fijados con esa información. El insumo es la ley de cuatro relojes independientes dentro de $I_1$ antes del orden o de la transformación armónica.

## 1. Cambio de tasas y pares de marcas

Tomo $\lambda$ grande, $\eta>0$ fijo, $1\le h\le\lambda^{1/2-\eta}$ y $d=h^2$. El caso $h=1$ admite todas las distancias indicadas por la cota trivial. Para $h>1$ fijo el exterior de $I_1$. Basta trabajar en este intervalo de longitud $a\le(C_0+2)d$ con los demás datos fijados, incluso si éstos ya determinan $I$. Denoto por $B$ el suceso de [158, §1].

Sea $S$ la suma de cuentas de $E,F$ en $I_1$. La densidad de la ley local a tasa exterior $\mu$ respecto de la ley de cuatro tasas uno tiene logaritmo
$$
 (S-2\mu a)\log\mu+2a(\mu\log\mu-\mu+1).
$$
Por Chernoff bajo la primera ley, $|S-2\mu a|\le K h$ salvo un error de potencia arbitraria, también para $h$ acotado tomando $K$ polilogarítmico. El logaritmo se acota por $C(Kh/\sqrt\lambda+h^2/\lambda)=o(1)$. Así $\Pr_\mu(B)\le2\Pr_1(B)+O_A(\lambda^{-A})$. La excepción se retira antes de aplicar Mecke o de reservar una cuenta. Basta $A>5/2$ para absorberla. No entra el número de puntos exteriores.

A tasas uno, el indicador del suceso se acota por la cuenta de pares admisibles de marcas de $j$ y $F$. Por Mecke doble se integra en los dos tiempos $u,v$ de $I_0$, con $d\le|u-v|\le4d$, sobre área $\le C_0^2d^2$. A tiempos fijos la palabra para los máximos tiene las dos marcas agregadas. Se exige existencia de óptimos con las llegadas prescritas. No se condiciona a que la pareja de marcas sea elegida por los óptimos ni se suma sobre todas las posibles cadenas testigo.

## 2. Gradientes necesarios y uniformidad frente al exterior

En $u$, $Y$ no puede haber tomado ninguna marca de las filas $i,j,F$ antes de su primera de $j$. Se usa $E$ incluso si el prefijo es vacío. En $v$, $X$ ya tomó $i$ porque debe usarla y no podría volver a ella tras $F$. En cada llegada $l\to r$ sea $p$ el peso anterior a la marca y $q$ el posterior. Se tiene
$$
 p\le A_l(t-),\qquad q\le C_r(t),\qquad
 A_r(t-)+1+q\le L,\qquad p+C_l(t)\le L
                         \le p+1+q+K_0 .
$$
Las dos cadenas de comparación se construyen para el libre, que no impone las omisiones de las clases. Resultan exactamente los dos umbrales de [158, §2]. La unidad del segundo puede ser necesaria. Por ejemplo, en la palabra $j,i,i,F$ con $K_0=1$ se tiene $L=3$, $X$ de peso tres y $Y$ de peso dos. Justo después de la primera letra, $C_E-C_j=3-1=2$. El prefijo de $Y$ está vacío.

En lectura directa los gradientes son las diferencias de libres sucesivos desde la primera fila y en la inversa se usan tiempo y filas en orden inverso. Cada vector inicial de gradientes que proviene de la palabra exterior es no negativo. Un reloj en la fila $a$ aumenta la coordenada $a$ y extrae una unidad de la primera coordenada positiva posterior, si existe. La operación preserva el orden coordenado, pues de extraer antes en el vector mayor se hace en una coordenada nula del menor. Reiniciar a cero a distancia $V=d/8$ en el sentido de lectura sólo reduce los gradientes finales. Esto permite olvidar incluso la otra marca insertada si estaba en el pasado de la lectura antes del reinicio.

Con los índices $1,2,3,4$ de cada orientación, los dos pares exigidos en $u$ son $(2,3)$ en la directa y $(3,4)$ en la inversa. En $v$ son $(3,4)$ y $(2,3)$ respectivamente. Cada gradiente se acota por la suma correspondiente, de umbral a lo sumo $K_0+1$. Las cuatro ventanas abiertas de largo $V$ son interiores a $I_1$, disjuntas y libres de ambas marcas de Mecke. Los ensayos reiniciados son por tanto independientes a tiempos fijos, aunque las aristas se repitan entre lecturas.

## 3. Alcance exacto de [141, (3)]

En cada lectura se añaden filas independientes **al final de su propio alfabeto** hasta $N=\lceil\log^{12}(2+\lambda)\rceil+4$. Los libres y gradientes de las cuatro primeras filas no cambian. Es importante hacer esto también en la orientación inversa. Las filas artificiales sirven para estimar la ley de un ensayo individual.

Revisé [D, §9, (Par1)](../notas/OSBD_despues_de_3_4.md) y [M, Lemas 5.1–5.2 y Corolario 5.3(b)](../notas/osbd_revised.md). Para $V\ge256N$ se toma $\theta=16\sqrt{N/V}\le1$ y se agrega una fila cero con fuente de tasa $1+\theta$. Con $N$ gradientes geométricos independientes de media $1/\theta$ se tiene ley estacionaria producto. Si $U$ es la suma inicial, $L_N(V)$ el libre sin fuente de las $N$ filas y $P(V)$ la cuenta de la fuente, con excepción $\le Ce^{-cN}$ se cumplen
$$
 U\le\sqrt{NV},\qquad L_N(V)\le V+8\sqrt{NV},
 \qquad P(V)\ge V+12\sqrt{NV}.
$$
En efecto $\mathbb E U=\sqrt{NV}/16$ y $\theta^2V=256N$ permite aplicar el corolario con parámetro $\theta$. La tercera cota es Chernoff. Las contribuciones desde el borde inicial sin fuente valen a lo sumo $U+L_N(V)<P(V)$ en todos los niveles. Así coinciden al final los sistemas estacionario y de inicio cero con la misma fuente. Este último tiene gradientes a lo sumo los de inicio cero sin fuente, pues la fuente sólo extrae. Para dos índices distintos y umbral $K_0+1$ se obtiene por la ley producto sin condicionar
$$
 \Pr(\text{ensayo})\le
 \min(1,16(K_0+2)\sqrt{N/V})^2+Ce^{-cN}
 \le C(K_0+2)^2 N/d .
$$
La última absorción usa $d\le\lambda$ y el tamaño de $N$. Si $V<256N$, la misma cota con constante mayor domina a uno. Esto verifica el uso local de [141, (3)] sin imponer condiciones de altura o pendiente al problema de cuatro filas. La probabilidad de los cuatro ensayos es $\le C(K_0+2)^8 N^4 d^{-4}$.

## 4. Anticoncentración de una cuenta sin condicionar por los óptimos

Con $r=\min(u,v)$ la ventana $(r+d/4,r+d/2)$ queda fuera de las cuatro lecturas y estrictamente entre las dos llegadas. En $u<v$ la primera cadena es $Y$ y sólo puede estar en $j,F$, mientras $X$ sólo puede recoger $E,i$ antes de $v$. En $v<u$ la primera es $X$, ya en $F$, e $Y$ puede recoger sólo $E$ antes de $u$. La posición de la primera cadena según la última marca recogida ya está definida en la ventana y puede cambiar a lo sumo tres veces. Por tanto en uno de los ocho intervalos abiertos de longitud $d/32$ permanece en una sola fila $e$. Toda marca allí de esa fila se puede agregar a su cadena sin violar su clase, por lo que ya la recoge. La otra cadena no recoge ninguna de esas marcas.

Para un par candidato de intervalo y fila fijé el complemento del rectángulo, incluidas las dos marcas insertadas. Se toma la unión entre a lo sumo 32 elecciones, descartando las filas prohibidas a la primera cadena. Para $Z\ge1$ puntos en el rectángulo, el mejor peso en la primera clase con tránsito en esa fila durante el intervalo vale $P_0+Z$. Se optimiza el prefijo en filas $\le e$ y el sufijo en filas $\ge e$, respetando la prohibición y exigiendo la visita obligatoria entre esas partes cuando no sea $e$. Si es $e$, la satisface el propio tránsito. Concatenar con todas las marcas del rectángulo prueba la igualdad en ambos sentidos, sin dependencia de las posiciones internas. El máximo de la segunda clase que evita el rectángulo es fijo, $P'_0$.

No hace falta fijar la primera llegada de ninguno de esos dos máximos restringidos. Cuando los testigos reales tienen el tránsito y la evitación, alcanzan los máximos de sus clases y pertenecen a las respectivas restricciones. Esto fuerza la igualdad de valores con los máximos restringidos. En particular, si alguno es inviable no hay caso para $Z\ge1$. En el resto ambos pesos pertenecen a $[L-K_0,L]$, de donde $|P_0+Z-P'_0|\le K_0$ aunque $L$ dependa de $Z$. Incluyendo cero quedan a lo sumo $2K_0+3$ valores posibles. La ley de la cuenta antes de exigir las condiciones necesarias sigue siendo Poisson de media $d/32$ y el átomo máximo es $\le C/\sqrt d$. Los cuatro ensayos de gradientes son medibles en el complemento fijado. Así se gana $C(K_0+2)d^{-1/2}$ en cada elección sin suponer independencia entre ambos máximos.

Juntando el área, los ensayos y la cota condicional se obtiene
$$
 \Pr_\mu(B)\le C(C_0)(K_0+2)^9 N^4 d^2d^{-4}d^{-1/2}
                  +O_A(\lambda^{-A})\le K h^{-5}.
$$
El exterior sólo intervino en las comparaciones deterministas. La misma prueba funciona condicionando por datos que fijan $I$ y dejan intacta la ley local indicada en §1. Para usar el resultado en [145, §2] se debe distinguir la ley local libre de la ley de orden o de la transformada y tener en cuenta la caída privada si cae dentro de $I_1$. La uniformidad exterior de (1) por sí sola no cubre restricciones sobre los puntos interiores.
