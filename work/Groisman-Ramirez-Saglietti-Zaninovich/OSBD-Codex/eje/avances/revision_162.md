# Revisión independiente de [162] y del programa verificar_pareja.py

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué (1)–(4), las dos cuentas enteras de §2 y los ensayos del programa. Tomé de [69, §2] la correspondencia RSK y de [146, §§1–2], [147, §§1–2] y [149, §§1–3] los resultados analíticos citados. Los ensayos finitos comprueban implementaciones. La certificación del intervalo infinito usa además una inclusión de sucesos válida a todo horizonte.

## 1. Retorno y muerte

La ley de (1) es la de letras libres independientes con probabilidad $1/4$ cada una. Con $l=0$, el salto $Q$ desde un estado vivo deja la primera coordenada en $\min(a,c-1)$. Para morir así se necesita $c=0$, luego $a=b=c=0$. Por [146, §2] el libre menos la cuenta de $P$ es el máximo de $T_2-P$ sobre los prefijos, incluido el vacío. Por tanto la supervivencia con retorno equivale a que libre, cuenta de $P$ y cuenta de $Q$ sean iguales. En el recíproco se usa $Q\le T_1\le T_2\le P$ al final.

Para el valor común $m$, las $m$ columnas estrictas tienen ambas letras extremas. Al retirarlas quedan $z$ columnas dobles forzadas y $r-z$ simples, determinadas por elegir de $0$ a $r-z$ letras $N_1$ a la izquierda y llenar el resto con $N_2$. La altura decreciente en sentido débil permite restaurar los extremos. Cada relleno admite los $f^{(m,m,r,z)}$ registros de [69, §2]. En `tablas`, para longitud $k$, los rangos son exactamente
$$
 \lceil k/4\rceil\le m\le\lfloor k/2\rfloor,\qquad
 \lceil(k-2m)/2\rceil\le r\le\min(m,k-2m),\qquad z=k-2m-r .
$$
El producto usa los cuatro desplazamientos correctos y la división exacta. Se incluye el prefijo vacío, que aporta $1/4$ a $G_4$. Se admiten retornos anteriores en una palabra viva. La disjunción al sumar proviene del instante de la primera muerte.

## 2. Cómputo independiente y significado de (2)

Denoto por $R_k$ el número de retornos vivos al paso $k$ y por $S_k$ el de supervivientes. Recalculé los enteros sin usar la recurrencia de holguras ni la fórmula factorial de los registros. Para cada partición $\rho=(a,b,c,d)$ con hasta cuatro partes, propagué desde la vacía el número $f^\rho$ de registros, añadiendo una caja en cada posición legal. Es la descomposición por la posición de la etiqueta mayor.

Para sobrevivir, el número de $P$ debe ser $a$. Quitando la $P$ del pie de cada columna queda la forma $(b,c,d)$ en tres símbolos. La reconstrucción siempre respeta las filas. Los dos niveles de entrelazamiento inferiores son $b\ge u\ge c\ge v\ge d$ y $u\ge w\ge v$. Hay $\sum_{u=c}^b\sum_{v=d}^c(u-v+1)$ elecciones. Para volver, la cuenta $w$ de $Q$ ha de ser $a$, lo que fuerza $a=b=u=w$ y deja $c-d+1$ opciones. Así calculé
$$
 S_k=\sum_{|\rho|=k} f^\rho\frac{(b-c+1)(b-d+2)(c-d+1)}2,\qquad
 R_k=\sum_{|\rho|=k,\ a=b} f^\rho(c-d+1).
$$
Comprobé en cada nivel $0\le k\le60$ que la suma sobre todos los registros y rellenos sin restricciones vale $4^k$, y que los $R_k$ coinciden con `tablas`. Obtuve
$$
 \begin{aligned}
 R_{60}&=13167932331534237080422973501435,\\
 d_{60}=\sum_{k=0}^{59}4^{59-k}R_k&=380046639885429356628282727276149252,\\
 S_{60}&=6532358949880308703638794600346620 .
 \end{aligned}
$$
Cada muerte anterior por $Q$ admite cuatro extensiones arbitrarias y cada retorno vivo una extensión mortal por $Q$. Esto da $d_{k+1}=4d_k+R_k$. Quien muera por $Q$ después de $k$ debe estar vivo en $k$. Por ello la masa que falta a $4^{-k}d_k$ está entre cero y $4^{-k}S_k$, sin asumir siquiera muerte casi segura.

A 60 pasos los extremos racionales empiezan por $0.28591531406996$ y $0.29082971473756$. Comprobé por fracciones las desigualdades estrictas de (2), incluso aplicando las cotas redondeadas a ocho decimales en ambas funciones crecientes de $G_4$ y minorando $\sqrt3$ por $1.732050$ en la cota superior. La igualdad para $p_1$ usa [149, (6)]. La suma de [149, (5)] mayoriza la media de la parte positiva del funcional. No se deduce igualdad para $J_*^+$ ni el signo de $J_*$.

## 3. Ensayos del programa

Ejecuté el programa con las aserciones activas. Verifiqué también las transiciones por actualización directa de $Q,T_1,T_2,P$ y la función $H_q$ por enumeración de ternas. Los $5\binom{15}{3}=2275$ casos cubren $0\le a\le b\le c\le12$ y los cinco racionales declarados. La ecuación ensayada resulta de dividir las tasas de [146, §1] por $\mu$. En el conteo de vivos se distinguen las letras y se excluye todo sucesor con primera coordenada negativa.

En `lado` se continúa aun después de cruzar cero para medir el déficit libre y el mínimo en letras interiores de [149, §1]. En `ganancias` se conservan por separado los tres usos exactos de las filas centrales, antes y después de empezar el sufijo de $P$. Cotejé ambos procedimientos enumerando directamente subsecuencias no decrecientes, también en los casos sin marcas admisibles. En `mitades` se invierten el orden temporal y el alfabeto del pasado. La $P$ insertada es la caída distinguida, y el valor privado de referencia en ese corte es la cuenta previa de $Q$ más la posterior de $P$ más uno. Se ensaya [149, (3)] sin requerir orden, la necesidad de supervivencia de [147, §2] con ambos órdenes y [149, (2)] con pisos $-1,-2,-3$.

Las $\sum_{k=0}^7(k+1)4^k=167481$ palabras con corte dieron 54283 casos con ambos órdenes. Reobtuve este último conteo verificando directamente el último máximo de $Q-P$ justo antes de la caída. Coincide con sumar $\binom{2s+1}s\binom{2(k-s)+1}{k-s}$ sobre $0\le s\le k\le7$, por reflexión en cada mitad.

**Detalle de reproducción.** La ejecución ordinaria muestra los extremos redondeados. Para ver también los dos enteros de §2 se pueden usar las fracciones que devuelve la función desde el directorio de esta línea.

~~~python
from avances.verificar_pareja import retornos
lo, hi = retornos(60)
print(4**60 * lo, 4**60 * (hi - lo))
~~~

## 4. La cota inferior

En (4) se entiende $r$ entero y se incluye el estado al final del prefijo. La masa del cilindro se obtiene telescopando los cocientes de [146, (2)] bajo la medida sin normalizar. Si $\mathbf d_1<r$ el lado derecho es cero. En otro caso, en los siguientes $n$ saltos el piso $r\ge-l$ garantiza la legalidad a nivel $l$. En cada continuación admisible se puede minorar el peso terminal por $H_1$ del estado sin desplazar menos $r\mathbf1$, por inclusión de ternas. Al sumar con pesos $4^{-n}$ esto da exactamente $H_1(\mathbf d-r\mathbf1)$ por armonicidad con muerte en la primera infracción. El límite decreciente es válido bajo la masa finita. El reloj superpuesto de [146, §1] sigue teniendo tasa cuatro.

Las cinco letras del pasado terminan en $(1,2,3)$. Las dos marcas interiores se leen como $i,j$ en tiempo físico y juntas ganan $2-3=-1$. El piso posterior uno preserva esa cota para toda última marca en la lectura desde el centro. En el futuro el piso cero y la caída privada dan la misma cota. Ambas condiciones implican el orden exterior, y una palabra interior en ambos lados gana a lo sumo $-2$ por [147, §2]. Así $z=-1$, $x,y\le-1$ y $G=0$ incluso después de aplicar el piso para $b\ge1$. Se obtiene $F_b(\infty)=1$. Las masas independientes son al menos $4^{-5}H_1(0,1,2)=5/1024$ y $H_1(0,0,0)=1$. El producto ya incluye las dos normalizaciones de [147, (1)]. Su límite inferior para la contribución positiva da (3).
