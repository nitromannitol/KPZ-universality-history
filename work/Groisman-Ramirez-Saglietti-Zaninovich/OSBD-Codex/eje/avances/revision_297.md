# Revisión independiente de [297] · Núcleos entre los dos ejes

**15 de diciembre de 2026 UTC. Dictamen favorable a (1)–(4).** Revisé [297](297_puentes_entre_los_ejes_de_la_pareja.md), SHA-256 debf8022a71c7599447905383fd54c7779523a13dd7b57d0e218fde1cc01288b, y el [programa de comprobación](comprobar_puentes_pareja.py), a55a8d56cb00cbb8637dff5142b97f1744663db702ba574d724129212eb089b4. La versión corregida deja expresamente $T(t)=c$ como condición aparte en §2. Esa precisión resuelve la única objeción que encontré. Los cálculos y las multiplicidades de la versión inicial ya conservaban dicha condición.

## 1. Ley, inversión y marginal (2)

Los índices $m,n$ son enteros no negativos. Trabajo con la base de cuatro Poisson independientes de [294, §2](294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md), 86ac90d916ae0b6e, antes de la transformación por $H_q$. La coordenada $j$ se mata al bajar de la barrera. La traducción simultánea de §1 afecta a esa coordenada y a su barrera, dejando intactos los ceros de reflexión de $i,y$. La condición de supervivencia se incorpora en la masa del núcleo sin dividir por su probabilidad. Se admite $\mu=1$ en esta construcción.

Para cada salto vivo, invierto la palabra y sustituyo el estado $(i,j,y)$ por $(y,j,i)$. Obtuve la tabla siguiente.

| Salto directo | Salto inverso en el estado permutado | Tasa directa sobre inversa | Cambio de $i+y$ |
|---|---|---|---|
| $P$ con $y>0$ | $N$ | $\mu$ | $-1$ |
| $P$ con $y=0$ | $E$ con $i=0$ | $1$ | $0$ |
| $N$ | $P$ con $y>0$ | $1/\mu$ | $1$ |
| $E$ con $i=0$ | $P$ con $y=0$ | $1$ | $0$ |
| $E$ con $i>0$ | $N'$ | $\mu$ | $-1$ |
| $N'$ | $E$ con $i>0$ | $1/\mu$ | $1$ |

Esta inversión es biyectiva y conserva la lista de niveles de $j$ en orden inverso. El factor de espera completo es $e^{-(2\mu+2)t}$ en ambas direcciones, incluso en la barrera donde se deben excluir las letras que matarían. La inversión de tiempos conserva el volumen del símplex ordenado. El cociente total de tasas es $q^{n-m}$. El extremo inicial al invertir es $\bar V_n$ y el final $\bar U_m$, lo que confirma (1). El origen es el mismo estado en ambas caras.

Al sumar sobre $n$ en (2) se libera la tercera coordenada y se puede integrar el reloj $N'$ entero. La primera y la segunda comienzan en cero, sobreviven y vuelven a cero. En [03, §§1–2](03_puente_todas_las_escalas.md), b8acf0e67e56bfe0, se sustituye la letra $Q$ por $E$. Con $P(t)=E(t)=c$, $N(t)=w\le c$, su número de palabras es $F(c,c,w)$ y cada una tiene masa $e^{-(2\mu+1)t}t^{2c+w}\mu^{2c}/(2c+w)!$. El resultado es $p_t^\mu$ de esa fuente. La integración término a término por Tonelli da el sumando $F(c,c,w)\mu^{2c}/(2\mu+1)^{2c+w+1}$ de $G_\mu$.

La integral es finita incluso para todo $1\le\mu\le2$ sin usar derivadas de [03]. El factor $(c-w+1)(c-w+2)/((c+1)^2(c+2))$ es a lo sumo $1/(c+1)$. En $c\ge t/2$ y $t\ge1$ se toma el supremo de una de las dos masas $p_{\mu t}(c)$, de orden $t^{-1/2}$ por Stirling, y se suman las restantes. Se obtiene $Ct^{-3/2}$. El resto tiene cota exponencial por Chernoff.

## 2. Condiciones necesarias y suficientes para (3)

Escribo $L_{E,N}$ para la longitud máxima de una subsecuencia débilmente creciente de la subpalabra correspondiente. En cada corte se trabaja con todo el prefijo hasta ese corte, seguido del sufijo complementario. Se permiten bloques vacíos. Por reflexión desde $i(0)=0$, las oportunidades de $E$ no usadas hasta $s$ son $\sup_{r\le s}(E(r)-N(r))$, incluido $r=0$. Al añadir $N(s)$ se obtiene $T(s)=L_{E,N}(s)$, por lo cual $i=T-E$, $j=P-T$. Se pueden comprobar las identidades sobre la evolución extendida sin matar antes de imponer supervivencia.

Para $c=P(t)$,
$$
 L_{E,N,P}(t)=c+\max_{s\le t}\{T(s)-P(s)\}.
$$
El máximo es al menos cero por el prefijo vacío. La igualdad a $c$ equivale a supervivencia. En ese caso también $L_{E,N,P}(s)=P(s)$ en cada prefijo. Además
$$
 L_{E,N,P,N'}(t)
   = \max_{s\le t}\{L_{E,N,P}(s)+N'(t)-N'(s)\}.
$$
Su igualdad a $c$ fuerza la supervivencia al tomar el sufijo vacío, y bajo ella equivale a que ningún sufijo tenga más $N'$ que $P$. La reflexión de $y$ añade todavía la restricción $m+N'(t)\le c$ para vaciar el capital inicial. En total, manteniendo $c=P(t)$, las condiciones necesarias y suficientes del puente son
$$
 L_{E,N,P,N'}(t)=c,\qquad m+N'(t)\le c,\qquad
 T(t)=c,\qquad E(t)=c-n .
$$
Las dos últimas fijan $j(t)=0$ e $i(t)=n$.

En el corte inicial 6040e52d4f3d7fdb la frase sobre cuatro letras admitía una lectura que absorbía $T(t)=c$ en aquella igualdad. Por ejemplo, con $m=n=1$ y la sola palabra $P$ se cumplen la igualdad a cuatro letras y ambas restricciones de conteos, pero $T(t)=0$ y $j(t)=1$. El texto vigente mantiene $T(t)=c$ aparte, como exige la cadena de formas.

## 3. Multiplicidad en cuatro letras

Usé la biyección de inserción por filas y el determinante de [69, §2](69_bordes_colas_superiores.md), ebda35bf0b91e533. Sólo se usa la parte combinatoria de esa fuente. Los pesos aquí corresponden a las tasas desiguales de [297]. En el orden de alfabeto $E,N,P,N'$ las restricciones sucesivas del tableau de inserción dan
$$
 (c-n),\quad(c,w),\quad(c,c,w),\quad(c,c,z,l).
$$
El segundo nivel tiene primera fila $c$ y $w\le c-n$ por entrelazamiento. El tercero tiene primera fila $c$ por supervivencia. Las dos filas siguientes suman $c+w$ al añadir las $c$ letras $P$ y están acotadas individualmente por $c,w$. Deben saturar ambas cotas. En el cuarto nivel las dos primeras filas son iguales a $c$ y $c\ge z\ge w\ge l\ge0$. Las diferencias de tamaños dan los conteos reales
$$
      (E,N,P,N')=(c-n,w+n,c,z+l-w).
$$
La suma es $h=2c+z+l$. Cada cadena admisible fija un solo tableau de inserción. La condición sobre todos los prefijos ya se impone con las primeras longitudes finales por las equivalencias del §2. Por eso **todo** tableau estándar de registro de la última forma produce una palabra admisible.

Con $u=c-z,v=c-l,g=c-w$, se tiene $0\le u\le g\le v\le c$, $n\le g$ y $m\le u+v-g$. Recíprocamente estos datos dan exactamente las cadenas admisibles. Cada valor de $g$ aporta por separado todos los registros y no hay multiplicidad adicional por las posiciones de las letras. Distintos niveles tercero o cuarto corresponden a distintos tableaux de inserción, aun cuando coincidan totales de letras.

El vector de la forma con escalera es $(c+3,c+2,z+1,l)$. Sus seis diferencias son $1,u+2,v+3,u+1,v+2,v-u+1$. Al dividir la dimensión por $h!/(c!^2 z!l!)$ queda el denominador $(c+1)^2(c+2)^2(c+3)(z+1)$ bajo el producto de esas diferencias. Resulta $R(c,u,v)$. Este multinomial es el de las filas de la partición. La masa por palabra, en cambio, usa los conteos reales mediante $\mu^{E+P}=\mu^{2c-n}$. Al reagrupar se obtiene precisamente
$$
       q^n p_{\mu t}(c)^2 p_t(z)p_t(l)\,R(c,u,v)
$$
por cadena. Como control del signo de la potencia de $q$, la sustitución $g\mapsto u+v-g$ intercambia las restricciones de $m,n$ en la suma interior, dando (1) para este puente.

## 4. Marginal en tres letras

En (4), integrar $N'$ es válido porque se libera todo $y(t)$ y el par $(i,j)$ no usa ese reloj. Para $i(0)=m$, la cantidad de pérdidas en $j$ hasta $s$ es
$$
 N(s)+\max\left(0,\max_{r\le s}(E(r)-N(r)-m)\right)
                 =\max\{N(s),L_{E,N}(s)-m\}.
$$
Además $i+j=m+P-E$. La condición $E(t)=m+c$ es necesaria para el final nulo de ambas coordenadas y bajo supervivencia es suficiente, pues ambas son no negativas. Manteniendo este conteo, la supervivencia equivale a $N(s)\le P(s)$ y $L_{E,N}(s)\le P(s)+m$ en todos los prefijos. Descomponer según el bloque final de $P$ da $L_{N,P}(t)\le c$ y $L_{E,N,P}(t)\le c+m$. Ambas son igualdades por las subpalabras de una sola letra $P$ y $E$, respectivamente.

Al invertir tiempo y orden alfabético, las longitudes anteriores se conservan y se ven en los dos primeros niveles juntos y en el tercero del alfabeto $P,N,E$. Con $w=N(t)$, las formas son $(c),(c,w),(c+m,c,w)$. En efecto $w\le c$ y las dos filas inferiores del último nivel suman $c+w$ con cotas $c,w$. Hay un solo tableau de inserción por $m,c,w$ y todos los registros son admisibles. La forma con escalera $(c+m+2,c+1,w)$ da las diferencias $m+1,m+c-w+2,c-w+1$. El cociente de factoriales al dividir por el multinomial es $1/((c+m+1)(c+m+2)(c+1))$. Aquí el contenido coincide con las longitudes salvo orden. El producto de tasas en la palabra es $\mu^{2c+m}$, confirmando (4).

Los cocientes $R,S$ son probabilidades de conservar el orden en la trayectoria de adiciones a las filas para un orden uniforme de esas adiciones. Las fórmulas incluyen particiones con filas nulas. A $t=0$ se leen con $p_0(0)=1$. En (3) sólo es posible $m=n=0$ y en (4) sólo $m=0$, tal como exigen los extremos. En (2) se obtiene uno para cada $m$.

## 5. Programa y comprobación independiente

Ejecuté el programa con Python 3 y la opción -B. En la propagación se conservan $h,c=P(t),r=N(t)$ y el estado, que en $AB$ da $n=i$ al final. De ahí se recuperan $E=c-n$ y $N'=h-2c+n-r$. En $BA$ se omite $N'$ y queda $E=c+m$, con tercera coordenada auxiliar siempre cero. El índice de cada celda conserva los totales requeridos. Las transiciones descartadas son exactamente las que harían $j<0$. El tope $m\le16$ cubre todos los estados iniciales que pueden contribuir hasta esa longitud, pues $AB$ requiere al menos $m$ marcas $P$ y $BA$ al menos $m$ marcas $E$. En ambos casos $2c\le h$. En la enumeración por formas el uso de suma para $AB$ y de asignación para $BA$ es correcto por las multiplicidades ya examinadas.

Recalculé en memoria las dimensiones por recurrencia de eliminación de la última esquina, con valor uno en la forma vacía. Verifiqué con fracciones exactas que sus cocientes respecto de los multinomiales coinciden con $R,S$, y enumeré directamente los niveles intermedios $z,w,l$. Los enteros son los siguientes.

| Dirección | Letras | Largo máximo | Celdas con masa positiva | Palabras con multiplicidad de estado inicial |
|---|---|---|---|---|
| $AB$ | 4 | 16 | 1 649 | 55 348 289 |
| $BA$ marginal | 3 | 16 | 204 | 1 344 379 |

En un cotejo adicional por propagación de las cuatro letras hasta longitud 16 verifiqué la reversión por longitud, estados de ambas puntas entre 0 y 16 y potencia de $\mu$ tras el peso inicial de (1). Para (2) y (4) reinserté las posiciones de las marcas $N'$ mediante el binomial correspondiente y comparé contra las sumas directas en la tercera coordenada. No hubo discrepancias. Estos controles finitos comprueban los índices y pesos pequeños. Las identidades generales descansan en los argumentos anteriores y no incluyen el cociente armónico de la ley transformada.
