# Lectura adversarial de las palabras de Bruhat y las geodésicas disjuntas

**15 de diciembre de 2026. Dictamen favorable para cada $k\ge2$ fijo.** Revisé [N341, §§1–6](../alternativas/palabras_bruhat.md), SHA-256 7e744d09a2325eced45d5e774b16d2f5c9172e32d7a523688987920e506da89c. Las referencias locales auxiliares son [N327](../alternativas/tres_puentes.md), [N328](disjuntas.md), [N330](../alternativas/triple_exacto.md), [N331](puentes_gibbs.md) y [N342](revisar_triple.md). Encontré una ambigüedad de orientación en la exposición de los saltos y una errata en una referencia de álgebra. Ninguna invalida las cotas. En §3 doy un refuerzo que elimina el factor $m^{3j}$ de (Palabra) y así permite omitir las amplitudes de las puntas en la integración de Gibbs.

En la ley ordinaria del paisaje dirigido estándar, para dos ventanas de radios $H,V$ a distancia temporal $d>0$, escribamos $h=H d^{-2/3}$, $v=\max(1,Vd^{-2/3})$ y $D=k(k-1)/2$. Se obtiene la cota superior
$$
      \mathbb P\{\text{existen }k\text{ geodésicas disjuntas en el interior}\}
                           \le C_k(v\sqrt h)^D .
 \tag{Varias}
$$
Los extremos se buscan en las ventanas y pueden coincidir. El control es uniforme en centros, tiempos y radios deterministas con los factores indicados, o condicional por datos independientes que los fijen. La disjunción es dos a dos en cada tiempo interior. La constante puede crecer con $k$. No se deduce una cota inferior, una estimación simultánea sobre ventanas escogidas tras observar el campo ni una convergencia de OSBD.

## 1. Álgebra con la convención de multiplicación de N341

En [Postnikov y Stanley, *Chains in the Bruhat order*, v1 del 16 de febrero de 2005, pp. 4–6](https://arxiv.org/pdf/math/0502363v1#page=4) (3.2) da el operador de diferencia dividida, (3.5) el peso de una cobertura por reflexión a derecha y (4.1) la suma sobre cadenas dividida por el factorial de la longitud. En tipo $A_{k-1}$ las raíces y corraíces se identifican con $e_a-e_b$ en el hiperplano de suma cero. Los polinomios se extienden a las $k$ coordenadas por invariancia bajo traslación común. En [corolario 6.1, (6.1) y teorema 6.5, pp. 9–11](https://arxiv.org/pdf/math/0502363v1#page=9) la integral por la raíz simple $i$ transforma $D_u$ en $D_{us_i}$ si aumenta la longitud. Así, con la notación de esa fuente, el polinomio de N341 es $P_w=D_w=I_{w^{-1}}1$. El orden de los operadores integrales se invierte respecto de las diferencias divididas. Para $w=s_1s_2=231$ sale $g_1g_2+g_2^2/2$, de acuerdo también con el ejemplo 4.1. Intercambiar $w$ y $w^{-1}$ daría un polinomio distinto.

En la versión citada, en p. 4 tras (3.2) y en [corolario 6.4, p. 11](https://arxiv.org/pdf/math/0502363v1#page=11), aparece una potencia del producto de dos generadores nilpotentes igual a la identidad. Esto es imposible, por ejemplo las diferencias divididas anulan las constantes. Se requieren las dos palabras alternadas de longitud $m_{ij}$ iguales entre sí y el cuadrado de cada generador igual a cero. La prueba de N341 no usa la relación errónea.

### 1.1. Expresiones, inversiones y signos

Comprobé el argumento directo sin presuponer las fórmulas externas. Actúan primero los operadores de la derecha. Las dos trenzas de longitud tres coinciden porque, en las tres variables consecutivas, ambas son el alternador dividido por el mismo Vandermonde $\prod_{a<b}(z_a-z_b)$. Para verificar el signo basta expandir el primer producto y observar que el coeficiente del término sin permutar es el inverso de ese Vandermonde. El cuadrado de una diferencia se anula porque su imagen es simétrica en el par. La inducción sobre dos expresiones reducidas de un mismo elemento usa descensos **izquierdos** al comparar las primeras letras. Deshacer uno de esos descensos permuta los valores correspondientes, que están en posiciones invertidas. Dos descensos adyacentes invierten el orden de los tres valores y permiten ambas trenzas iniciales. El resto se conecta por inducción. Ante el primer prefijo no reducido, el prefijo precedente admite una expresión reducida terminada en la misma letra que se le va a agregar. Esto justifica anular todo producto no reducido.

Con $w=s_{i_1}\cdots s_{i_j}$, sea $v_r=s_{i_{r+1}}\cdots s_{i_j}$. El coeficiente al borrar la letra $r$ en la conmutación con la multiplicación por $\langle y,z\rangle$ es $\langle y,v_r^{-1}\alpha_{i_r}\rangle$. En efecto, el sufijo ya atravesado transformó el vector $y$ en $v_ry$. Los dos valores consecutivos $i_r,i_r+1$ están en las posiciones $a=v_r^{-1}(i_r)$ y $b=v_r^{-1}(i_r+1)$, con $a<b$ por reducción. Al anteponer la transposición cambia sólo la inversión de esas dos posiciones, pues los valores son consecutivos. Cada par creado permanece al seguir anteponiendo letras. Por tanto los pares que se obtienen así recorren las inversiones de posiciones de $w$ exactamente una vez.

En la serie formal, tras multiplicar por $\langle y,z\rangle$, la contribución que sobrevive al aplicar $j$ operadores y evaluar en cero es $jP_w$. Los términos de borrado no nulos son $P_{w_{\widehat r}}$ multiplicados por una suma de huecos consecutivos. La inducción da positividad de los coeficientes en los huecos. El término de borrar la primera letra está siempre presente y el sufijo conserva los demás pares. Iterando ese término se obtiene de hecho coeficiente por coeficiente
$$
          j!P_w\ \ge\ \prod_{a<b,\ w(a)>w(b)}(y_a-y_b)
$$
en las variables $g_i$. La armonicidad para el laplaciano ordinario es inmediata al conmutar la multiplicación simétrica por $\sum z_i^2$ con todas las diferencias y evaluar en cero.

### 1.2. Eliminar un acercamiento

Para $w=us_i$ con aumento de longitud,
$$
  \int_0^{g_i}e^{\langle y-t\alpha_i,z\rangle}\,dt
     =\frac{e^{\langle y,z\rangle}-e^{\langle y,s_i z\rangle}}{z_i-z_{i+1}} .
$$
Aplicando $\partial_u$ y evaluando en cero se recupera la integral de N341. Con $y_a=X_a+(k-a)\epsilon$, si el hueco original $i$ está en $[0,\epsilon]$, los huecos modificados son todos $\ge\epsilon$ y el $i$ es $\le2\epsilon$. En la integral sólo cambian el $i$, que vale $g_i-2t$, y los vecinos, que pasan a $g_{i\pm1}+t$. El valor absoluto de cada uno es a lo sumo tres veces el original. El integrando puede tener signo, pero su módulo está acotado por $3^{j-1}P_u(y)$ por homogeneidad y coeficientes no negativos. Esto justifica (Borrado) con un solo desplazamiento fijo durante todas las paradas. No se presupone una cota inferior positiva uniforme de los huecos originales.

Como control finito adicional calculé $Q_w=j!P_w$ por suma sobre las coberturas inferiores de Bruhat y contrasté, con aritmética racional, la identidad $Q_w=j I_i Q_{ws_i}$ para todos los descensos derechos, la armonicidad y el minorante coeficiente a coeficiente. Pasaron todas las permutaciones para $2\le k\le6$, incluidas las 1800 pruebas de integral para $k=6$. La justificación para todo $k$ es la inducción anterior.

## 2. Supervivencia y paradas

En la cámara abierta, con $x_i=X_i-X_{i+1}$, la función auxiliar de N341 satisface exactamente
$$
 (\partial_{X_i}-\partial_{X_{i+1}})\Phi
 =2e^{-x_i}-(1-e^{-x_i})
   \left(\sum_{a<i}e^{-(X_a-X_i)}
               +\sum_{b>i+1}e^{-(X_{i+1}-X_b)}\right).
$$
Resulta el minorante de la línea 103. Basta $x_i\le1/k$ para que la diferencia sea al menos uno, por $e^{-x_i}\ge1-x_i$. El laplaciano es el generador sin deriva para varianza dos. Para $F$ desplazado, el producto $e^{-2\Phi}F$ añade el término de gradiente $-4\nabla\Phi\cdot\nabla F$ al retirar el exponencial. Las otras contribuciones, excepto $b\cdot\nabla F$, son múltiplos acotados de $F$. Cuando $x_i\le1/k$, el coeficiente de $\partial_{x_i}F$ es $\le2-4<0$. En el resto basta $(x_i+\epsilon)\partial_{x_i}F\le D F$. Se obtiene una supermartingala con descuento hasta el contacto, con constantes uniformes en $\epsilon$. Se puede localizar y pasar por Fatou. El valor al contacto es no negativo y puede descartarse.

En (Supervivencia múltiple) se mantienen sólo las restricciones de orden interiores a cada grupo de inicios contiguos con huecos menores que uno. Para derivas constantes esos grupos son independientes. Tras trasladar cada grupo a $[0,k]$, el determinante de las densidades sin colisión se obtiene por reflexión a la primera colisión bajo deriva cero. El cambio a diferencias divididas sucesivas de Newton extrae el producto de las distancias iniciales. Para los órdenes de derivación $\le k-1$ las gaussianas trasladadas a $[0,k]$ se acotan por $C_k e^{-c z_i^2}$ en cada fila. Unas derivas constantes deterministas de módulo $\le L$ sólo multiplican la densidad de llegada por un factor $\le C_{k,L}\exp(C_L\sum_i|z_i|)$ al conservar los puentes. La integral es finita. Cada distancia intragrupo es $\le k$ y toda distancia entre grupos es $\ge1$. Esto verifica el producto de factores truncados. Retener sólo las inversiones de cualquier $w$ lo aumenta y desplazar los huecos los aumenta otra vez. Se aplica (Inversiones) con el factorial absorbido en $C_k$.

Los tiempos de primera entrada sucesiva en franjas cerradas, incluyendo el instante anterior en la búsqueda siguiente, son tiempos de parada. Se truncan al final del intervalo de pruebas y se guarda el éxito hasta cada corte. Si existe una lista válida, la elección sucesiva de las primeras entradas tiene éxito, pues sólo adelanta los tiempos respecto de cualquier lista válida. Se cobra supervivencia durante una unidad tras la última entrada, se usa (Borrado) allí y se retrocede con (Retroceso) para el polinomio del prefijo. El indicador que se descarta al retroceder es el del último acierto, conservando la supervivencia hasta ese instante. Los aciertos anteriores ya son medibles en el corte precedente. Así se obtiene $C_k\epsilon^j$, incluso para entradas simultáneas.

Para los puentes, el reloj $s=t/(1-t)$ y el cambio de alturas $X_a(t)/(1-t)$ dan movimientos independientes con deriva del nivel final. Restar una deriva común deja los módulos $\le m$. Cada lista de índices de piezas de duración $m^{-2}$ agrupa las pruebas de cada bloque en una subpalabra consecutiva, que es reducida. Luego de multiplicar alturas por $m$ y tiempos por $m^2$, cada bloque original dura a lo sumo $j\le D$ y se agrega una unidad de supervivencia sin invadir el interior de otro bloque. El último se puede prolongar porque el orden se exige para todo tiempo finito del nuevo reloj. Los costos condicionales se multiplican por iteración a tiempos deterministas. La unión sobre $O_{k,c}(m^{2j})$ listas paga, junto con el ancho $m\epsilon/c$, el factor $m^{3j}$ de N341.

## 3. Refuerzo uniforme en todas las puntas

Se puede quitar $m^{3j}$ de (Palabra). Más aún, para $0<\epsilon\le1$, si $a,b$ son los vectores inicial y final, un mayorante es
$$
 C_{k,c}\epsilon^j
     \exp\left\{-c_{k,c}\sum_{L}
                 \left[(\operatorname{diam} a_L)^2+
                       (\operatorname{diam} b_L)^2\right]\right\}.
 \tag{Puntas}
$$
Aquí $L$ recorre las componentes de los índices de curvas unidos por una arista $(i,i+1)$ cuando la letra $i$ aparece en la palabra. Los diámetros sólo cuentan dentro de cada componente. Para $\epsilon>1$ basta la cota uno para el mayorante uniforme sin exponencial.

### 3.1. Movimientos con derivas adaptadas

El argumento de §2 que da $C_k\epsilon^j$ para movimientos en un intervalo de duración acotada con una unidad adicional de supervivencia sigue valiendo si los movimientos tienen parte de martingala dada por brownianos independientes de varianza dos y derivas progresivamente medibles de módulo $\le1$ respecto de una filtración en la que siguen siendo brownianos. En efecto, (Retroceso) sólo usa la desigualdad puntual del generador para cada elección permitida de las derivas, válida en la fórmula de Itô también con derivas variables.

Para la supervivencia tras el último corte no se supone independencia de las curvas con derivas adaptadas. Usando los mismos incrementos brownianos a partir del corte, comparemos con las derivas deterministas
$$
                              \widehat b_i=k+1-2i .
$$
Cada deriva de hueco en ese sistema es dos, por lo que cada hueco domina trayectoria por trayectoria al hueco original con el mismo valor inicial. Los incrementos brownianos futuros son independientes del pasado en el corte. Por tanto el mayorante de supervivencia para las derivas deterministas, ya probado con $L=k$, vale condicionalmente para las originales. Los demás pasos sólo usan supermartingalas y expectativas condicionales. En particular, el argumento de las piezas de §2 da $C_{k,c}m^{3j}\epsilon^j$ en el reloj $s$ con franjas de ancho $\epsilon/c$ en $[c/(1-c),(1-c)/c]$, exigencia de orden hasta $1/c+2$ y derivas adaptadas acotadas por $m\ge1$. Este horizonte contiene las piezas prolongadas.

### 3.2. Cambio de deriva hasta un primer acercamiento

Al descartar el orden y el entrelazamiento temporal entre componentes, basta multiplicar las probabilidades para sus palabras respectivas, pues usan conjuntos disjuntos de puentes. Letras de componentes distintas conmutan, así que se pueden reagrupar por componentes sin alterar el elemento. Cada palabra de componente es reducida. Basta probar la estimación para una sola componente con al menos dos índices, renumerada en orden. Escribamos $n$ para su tamaño, $j'$ para su cantidad de letras y $M=\operatorname{diam} b_L$.

En el reloj de los movimientos restemos la menor deriva común y sigamos llamando $b$ al vector resultante. Tiene valores en $[0,M]$. Sea $i$ una letra de máxima diferencia final
$$
             G=b_i-b_{i+1}\ge M/(n-1).
$$
Existe porque toda arista interna de la componente está probada. Denotemos por $Y$ el proceso en el nuevo reloj y por $x=Y_i-Y_{i+1}$ ese hueco. Sea $\sigma$ el primer instante de $[s_0,s_1]=[c/(1-c),(1-c)/c]$ con $x\le\epsilon/c$, truncado en $s_1$. En el evento de interés se acierta forzosamente y $x(\sigma)\le\epsilon/c$. Sólo se necesita el evento mayor del último párrafo de §3.1, con las franjas ya ampliadas y el horizonte reducido.

Bajo la nueva ley se usan hasta $\sigma$ las derivas
$$
              b'=b-\tfrac G4(e_i-e_{i+1})
$$
y desde entonces las originales $b$, con los mismos incrementos de los brownianos conductores. Este proceso se construye primero con deriva constante $b'$ hasta la entrada o el truncamiento y luego se continúa con la otra deriva. Las dos listas están en $[0,M]^n$. La razón de la ley original a la modificada sobre el horizonte completo es
$$
 \exp\left\{\frac{(b-b')\cdot(Y(\sigma)-Y(0))}{2}
                 -\frac{|b|^2-|b'|^2}{4}\,\sigma\right\}
       =\exp\left\{\frac G8(x(\sigma)-x(0))
                           -\frac{3G^2}{32}\sigma\right\}.
$$
En efecto, para dos derivas constantes el cociente hasta tiempo determinista se verifica por densidades gaussianas y conservación de puentes. Es una martingala cerrada por el cociente en $s_1$, por lo cual se puede evaluar en $\sigma$. Tras $\sigma$ las transiciones condicionales coinciden. Esto justifica el cociente para todo el suceso, incluyendo pruebas posteriores al corte.

En el suceso ampliado, $x(0)>0$, $\sigma\ge s_0>0$ y $x(\sigma)\le1/c$. Así la razón es $\le C_c e^{-c'_c G^2}$. Bajo la ley modificada se aplica §3.1 con $m=\max(1,M)$. La probabilidad en la ley original queda acotada por
$$
       C_{k,c}\epsilon^{j'}\max(1,M)^{3j'}
                      e^{-c'_c M^2/(n-1)^2}
          \le C'_{k,c}\epsilon^{j'}e^{-c''_{k,c} M^2}.
$$
La misma prueba en los puentes invertidos usa la palabra inversa, también reducida, y las puntas iniciales. Tomando la media geométrica de los dos mayorantes y multiplicando en las componentes se obtiene (Puntas). En particular la cota uniforme $C_{k,c}\epsilon^j$ es válida sin restringir la amplitud de ninguno de los extremos. Es una probabilidad con la condición de orden incluida en el suceso, antes de normalizar por la aceptación. Para $j=0$ la cota vale con el producto vacío.

## 4. Del déficit a la palabra

### 4.1. Los caminos al salir del primer destino

La [proposición 5.9 de Dauvergne y Zhang v5, DZ, (62)](https://arxiv.org/pdf/2102.00954v5#page=47) da simultáneamente para todo $k$ y todos los destinos crecientes débiles $q$ el valor desde el origen común como
$$
          \sum_{l=1}^k \mathfrak A_l(q_1)
                 +\mathfrak A[(q_1^k,k)\to(q,1)].
$$
Sólo se requiere esta primera parte de la proposición. En [DZ, §2 y §2.1](https://arxiv.org/html/2102.00954v5#S2), una trayectoria desde $(q_1,k)$ es no creciente en el índice, continua por la derecha, con límite izquierdo inicial fijado en $k$, y puede saltar instantáneamente. Los índices en las porciones abiertas de dominio común están en orden estricto.

Supongamos primero $q_1<\cdots<q_k$. Inmediatamente tras $q_1$ hay $k-1$ trayectorias. La de etiqueta $l\ge2$ tiene índice $r_l\le l$, ya que se precisan $k-l$ índices mayores que $r_l$ dentro de $\{1,\dots,k\}$. En la línea 153 de N341 corresponde leer **máximos índices posibles**, pues esos niveles no son forzosos. Por ejemplo, en $k=3$ se pueden tener los niveles $1,2$ para las etiquetas $2,3$ inmediatamente después de $q_1$, con salto del tercero a 1 al terminar el segundo. La línea 155 de N341 contiene la desigualdad correcta.

Se puede atribuir a la etiqueta $l$ un inicio en la línea $l$ y completar en $q_1$ los saltos desde $l$ hasta $r_l$. Esto no añade incrementos horizontales. Con $u_{i,l}$ el salto desde $i+1$ hasta $i$, incluidos los saltos simultáneos, la longitud de esa trayectoria es
$$
  \mathfrak A_1(q_l)-\mathfrak A_l(q_1)
                   -\sum_{i=1}^{l-1}g_i(u_{i,l}),\qquad
              g_i=\mathfrak A_i-\mathfrak A_{i+1}.
$$
Para $l=1$ es cero. La suma inicial en (62) cancela exactamente los términos de base, incluso si $r_l<l$. El déficit es la suma de $D$ brechas no negativas en una familia óptima. Se puede tomar una sucesión optimizante y extraer tiempos convergentes en el compacto $[q_1,q_k]^D$ si sólo se usa el supremo.

### 4.2. Orden cronológico y destinos coincidentes

En una misma columna $l$ se cumple $u_{i+1,l}\le u_{i,l}$. Entre dos columnas sucesivas se requiere $u_{i,l}\le u_{i+1,l+1}$ cuando ambos existen. De fallar esto, durante todo un intervalo abierto antes de $u_{i,l}\le q_l$ el índice de la trayectoria $l$ sería $\ge i+1$ y el de $l+1$ sería $\le i+1$. Como $q_l<q_{l+1}$ y el tiempo de entrada de la segunda es $\ge q_1$, ese intervalo está en ambos dominios abiertos. Se contradice la disjunción ordenada. Sólo se usan restricciones necesarias. En particular, que no se enuncien aparte las condiciones de no compartir la primera línea después de un último salto no convierte esta implicación en un problema de suficiencia.

Si se repiten destinos, aproximamos por vectores estrictamente ordenados y pasamos a una subsucesión de todos los tiempos de salto. La continuidad de los valores en (62), de las líneas y del déficit da la misma suma en el límite, con las mismas desigualdades débiles. Aunque el déficit de los aproximantes pueda exceder $\epsilon$, las brechas límite sí están acotadas por $\epsilon$ cuando lo está el déficit del vector original. Se pueden elegir los aproximantes dentro de $[-v,v]$ para $v\ge1$.

En el orden inicial de columnas $l$ crecientes, con $i$ decreciente dentro de cada columna, los bloques $s_{l-1}\cdots s_1$ aplicados por la derecha forman la inversión total en $D$ letras. Si $l<l'$, la desigualdad entre columnas y luego la de una sola columna implican
$$
      u_{i,l}\le u_{i+1,l+1}\le u_{i,l+1}.
$$
Iterando se llega a $u_{i+1,l'}$, y de allí a todos los $u_{i',l'}$ con $i'\le i+1$. En particular dos letras no conmutativas, o iguales, no invierten su orden al ordenar por tiempo con desempate estable. Una ordenación por intercambios adyacentes de pares invertidos sólo usa conmutaciones. Se sigue obteniendo una expresión reducida de la inversión total. Las pruebas asignadas a una ventana consecutiva forman una subpalabra reducida. Este argumento es determinista para todo $k$. Como prueba auxiliar de índices comprobé las precedencias en el cierre transitivo para $2\le k\le12$.

## 5. Cambio de ley en una o varias ventanas

Uso la notación de [N328 §§5–6](disjuntas.md), con $D$ reservado ahora al número de pruebas. Es importante que $v\ge1$ en (Déficit múltiple), como en §1 de N341. Para ventanas más angostas se puede usar $\max(1,v)$.

### 5.1. Uniformidad de la oscilación para las primeras $k+1$ curvas

Para cada $l\le k+1$ el [teorema 3.1, (5)–(6), de Dauvergne y Virág v4](https://arxiv.org/pdf/1812.00311v4#page=11) y el [teorema 2.1 de Dauvergne, Ortmann y Virág v7, DOV](https://arxiv.org/pdf/1812.00309v7#page=15) dan colas $C_k e^{-c_k a^{3/2}}$ de la línea compensada en un punto. Primero se fija $a$ y luego se hace crecer el número de líneas del modelo auxiliar, por lo que $a<5n^{2/3}$ basta. La estacionariedad y la reversibilidad se leen en [Dauvergne v4, (8)–(9)](https://arxiv.org/pdf/2302.00097v4#page=10). Invertir los tiempos transpone la matriz del núcleo, preservando los determinantes. La propiedad de Gibbs de [Corwin y Hammond v2, CH, teorema 3.1, p. 12](https://arxiv.org/pdf/1108.2291v2#page=12) se aplica a las líneas parabólicas, de varianza dos en las unidades de N341.

En (O1) se quita la barrera de la línea $l+1$ para bajar las primeras $l$ líneas y luego se bajan sus puntas en $i\sqrt r$. Cuando $l=k+1$ se usa así la existencia de la línea $k+2$ en Gibbs, pero ninguna estimación cuantitativa de ella. La monotonía es la de [CH, lemas 2.6–2.7, p. 7](https://arxiv.org/pdf/1108.2291v2#page=7). El minorante del orden de puentes libres resulta de reducir todos los huecos a $\sqrt r$ con las mismas fluctuaciones. Para $l$ puentes de varianza dos en tiempo $T$ y esas puntas equiespaciadas, por reflexión a la primera colisión y Vandermonde el resultado es
$$
  \prod_{j=1}^{l-1}(1-e^{-jr/(2T)})^{l-j}
                       \ge c_l(r/T)^{l(l-1)/2},\qquad 0<r\le T .
$$
Con $T=a/(8r)\ge2r$, al tomar $a\ge C_k(\sqrt r+r^2)$ el corrimiento de la última línea cuesta a lo sumo $a/4$. La media de la caída libre está por debajo de $a/4$ en el exterior bueno de N328 y la varianza no supera $2r$. El exterior malo cuesta $C_k e^{-c_k(aT/r)^{3/2}}\le C_k e^{-c'_k a^2/r}$. Queda una potencia a lo sumo $k(k+1)/2$ de $1+a/r^2$ junto a la exponencial gaussiana. El encadenamiento diádico de N328 la absorbe para $k$ fijo. Así se obtiene uniformemente para longitud $t\ge1$ una cota de oscilación compensada $C_k(t^2+\sqrt t\,U)$ con cola $\mathbb P(U>u)\le C_ke^{-c_ku^2}$.

### 5.2. Una ventana

Tras trasladar y corregir por la misma función afín, tomamos $I=[0,t]$, $J=[-S,S]$, $S=Kt$, $K\ge2$. El verdadero exterior de las primeras $k$ curvas en $J$ determina los extremos $x,y$ y la barrera $f$ de la línea $k+1$. Sean $\nu$ los puentes libres, $N$ el orden estricto sobre $f$ en todo $J$, $N_0$ el mismo orden sólo en $[-S,0]\cup[t,S]$ y $\mu=\nu(\cdot\mid N_0)$. La condición sobre dos segmentos está permitida por [CH, definición 2.3 y lema 2.7, pp. 6–7](https://arxiv.org/pdf/1108.2291v2#page=6). Todas las puntas ordenadas de las leyes condicionadas están estrictamente sobre su barrera y las aceptaciones son positivas por soporte.

Dado el exterior de $I$ dentro de $J$ bajo $\mu$, la probabilidad del orden y barrera faltantes es $Z_I$. Por tanto en esos datos exteriores el cambio de ley de $\mu$ a la verdadera ley de Gibbs en $J$ tiene densidad $Z_I/\mu(N)$. Para cualquier función no negativa $F$ de los tramos exteriores,
$$
       \mathbb E[F Z_I^{-1}\mid\mathcal F_J]=\mu(F)/\mu(N).
$$
Se puede truncar primero. Esta identidad exige que $F$ no observe el interior abierto de $I$. Sirve para $F=1$ y para la amplitud de la punta final elevada a $3D$.

Escribamos $D_0=\sqrt t+\operatorname{osc}_I f$ y $M=\sqrt S+\operatorname{osc}_J f+\max_i|x_i-y_i|$. Al elevar las puntas de la curva $i$ en $M+(k+1-i)\sqrt S$, el orden exterior tiene probabilidad libre $\ge c_k$ al exigir fluctuaciones de módulo $\le\sqrt S/3$ respecto de las cuerdas. Bajo las puntas elevadas y el orden exterior, las cotas superiores $B_i(0)-x_i,B_i(t)-y_i\le C_k M$ tienen probabilidad al menos $c_k$. Como el suceso es decreciente en esos niveles, la monotonía conserva el minorante bajo $\mu$.

Al sumar en ambos cortes $z_i=(k+1-i)D_0$ y extender la traslación por tramos afines se conserva $N_0$. Con $u=B(0)$, $w=B(t)$, el logaritmo del cociente entre las densidades evaluadas en los cortes trasladados y originales es
$$
    -\frac{2(u-x)\cdot z+|z|^2}{4S}
            -\frac{2(w-y)\cdot z+|z|^2}{4(S-t)} .
$$
Las fluctuaciones de los tramos no cambian. El signo exige sólo las cotas superiores anteriores. En el tramo central los cortes elevados aseguran huecos $\ge D_0$ y altura de la última cuerda sobre la barrera $\ge\sqrt t$. Una fluctuación de módulo $\le\sqrt t/3$ para todas las líneas asegura el orden. Resulta
$$
         \mu(N)^{-1}\le C_k\exp(C_k(D_0^2+D_0M)/S).
$$
Bajo la ley exterior verdadera, §5.1 y la parábola dan $D_0\le C_k(t^2+\sqrt t\,U)$, $M\le C_k(S^2+\sqrt S\,U)$ mediante una unión finita. En particular las diferencias de puntas exteriores se toman a $-S,S$, donde las parábolas coinciden. Los productos de partes aleatorias dan como mucho $C_k K^{-1/2}U^2$ en el exponente. Los mixtos se pagan por Young con el mismo coeficiente y un término $C_{k,K}t^3$. Escogiendo $K$ suficientemente grande se controla el momento $2D$ de $1/\mu(N)$ para $t$ en cualquier intervalo acotado de $[1,\infty)$. No se toma ese momento de $Z_I^{-1}$.

Para el mayorante de N341 se toma $F=m_I^{3D}$ con $m_I=1+\mathfrak A_1(t)-\mathfrak A_k(t)$ en estas coordenadas. El diámetro no es creciente. Bajo $\mu$ lo domina $1+B_1(t)-f(t)$, que sí es creciente y positivo bajo $N_0$. Tras elevar los extremos y tomar la parte positiva o módulo al retirar la condición, queda
$$
                 \mu(F)\le C_k(1+M+y_1-f(S))^{3D}
$$
por la cota de media de la primera cuerda y varianza $\le S$ del puente. La diferencia $y_1-f(S)$ elimina la parábola y tiene todos los momentos. De ahí el control en $L^{2D}$ para $\mu(F)$ y en $L^D$ para $\mu(F)/\mu(N)$ por Cauchy–Schwarz. Con el refuerzo (Puntas) basta directamente $F=1$.

### 5.3. Listas y fusiones

Para las $D$ abscisas ordenadas hay $O_k(v^D)$ listas de partes enteras, incluyendo repeticiones, y un número acotado en función de $k$ de palabras posibles. Se fija cada lista antes de mirar las líneas. A cada parte entera $j$ se asocia $[j-1,j+2]$. Se fusionan sólo ventanas consecutivas con ampliaciones en contacto, reemplazándolas por su envolvente y volviendo a ampliar. Si todos los pares vecinos de ampliaciones son disjuntos, las ampliaciones están separadas en el mismo orden que sus centros, pues éstos son los extremos izquierdos de las ventanas. Por ello no puede subsistir una intersección no vecina. Al fusionar dos de longitudes $\le T$, sus extremos izquierdos distan $\le2KT$, por lo que la nueva longitud es $\le(2K+1)T$. Las $D-1$ posibles fusiones dejan longitudes $\le3(2K+1)^{D-1}$ y cada prueba queda a distancia al menos uno del borde.

El parámetro $K$ se ha elegido antes de esta cota de longitudes, que ahora es una constante de $k$. Al desintegrar por el exterior de la unión de las ampliaciones $J$, los interiores son independientes, como se ve aplicando Gibbs en la envolvente y fijando los tramos intermedios. El promedio condicional de cada factor $F Z_I^{-1}$ depende sólo de las puntas de $J$ y de la barrera. Al promediar los productos basta Hölder con exponente $D$ y, si hay menos de $D$ factores, se completa con unos. Para $k=2$, $D=1$ y sólo se pide la primera norma.

Finalmente, dados los exteriores de los $I$, sólo se retira la barrera inferior en los numeradores y se conserva el orden. Cada grupo de pruebas es una subpalabra reducida consecutiva. En duración uno, el umbral y la amplitud se dividen por $\sqrt{|I|}$ y el margen puede fijarse en el inverso del doble de la longitud máxima. La cota de N341 por lista es $C_k\epsilon^D\prod_I (m_I^{3D}/Z_I)$. La versión de §3 deja directamente $C_k\epsilon^D\prod_I Z_I^{-1}$. Ambas se integran como se indicó. La unión da (Déficit múltiple) con umbral determinista.

## 6. Geodésicas y cierre de la recurrencia

En [DZ, definición 1.1, teoremas 1.4, 1.6 y 1.7](https://arxiv.org/html/2102.00954v5#S1), el dominio de $k$ coordenadas admite empates y el supremo sobre familias disjuntas se alcanza simultáneamente para todos los extremos. La unicidad puntual no se requiere. La independencia de hojas extendidas se formula para intervalos abiertos disjuntos. La composición escalar simultánea y la compacidad de los cortes están en [DOV, lema 10.8](https://arxiv.org/pdf/1812.00309v7#page=60). La concatenación de caminos múltiples de N341 usa cortes interiores estrictamente ordenados. No depende de extrapolar a extremos aleatorios una composición múltiple sólo enunciada puntualmente.

Repito la cuenta para que se vea dónde interviene $k$. Pongamos $p=D/2$, $x=hv^2\in(0,1/8]$. Con $t_j=2^jh^{3/2}$, $J$ el último índice con $t_J\le1/(4v^3)$ y $H_j=Mh2^{5j/6}$, el control transversal de N330 se hace sobre todos los cortes de las ventanas. No exige una unión en $k$. En el último tiempo $2^J>1/(8x^{3/2})$. En el tiempo medio entre $0$ y $t_{j+1}$ el margen es
$$
               H_j-(h+H_{j+1})/2
                    \ge H_j(1-2^{-1/6}-1/(2M)).
$$
Con $M$ grande las excepciones son $C_N M^{-N}x^{N/4}$ en el último corte y $C_N M^{-N}2^{-jN/6}$ en ese tramo previo. En $A_k$, el fallo seguido de un corte bueno obliga a la excepción de la losa previa y a $k$ geodésicas disjuntas en la posterior. Se usa sólo la intersección de estas dos consecuencias, independientes, sin condicionar en cuál fue el corte bueno.

En $t_0$ la ley a escala espacial $h$ y vertical $\sqrt h$ es fija. Si las hojas iniciales escalares y de $k$ caminos desde el origen común en las cajas fallan la cota $K_0\sqrt h$, ese fallo se paga junto al requisito de $k$ geodésicas en la losa restante, independientes tras descartar el control global del corte. En el caso bueno se pagan $2k$ términos al usar los cortes escalares desde cero como competidores para los orígenes de los testigos. Para la cota múltiple se usan los cortes de los propios testigos, con costo de otros $k+1$ términos. Resulta un déficit $\le(3k+1)K_0\sqrt h$. Se descartan los controles iniciales antes de aplicar (Déficit múltiple) en la ley ordinaria. Se obtiene $C_k K_0^D x^p$.

Los problemas restantes tienen parámetro $x_i=M 2^{5i/6}(1-t_i)^{-2}x$ entre $Mx$ y $2M2^{5i/6}x$. Tomando $N>5p+6$ se tiene a la vez $N/4>p$, $N>p$ y $\sum_{j\ge0}2^{-jN/6+5p(j+1)/6}<\infty$. La elección sucesiva de $M$, $K_0$ y la constante de inducción de N341 deja coeficiente total menor que uno para los términos recursivos. Con $M\ge2$ se procede por franjas diádicas descendentes desde $x\ge1/8$, cubierto por la cota trivial. El caso $h=0$ sigue por inclusión. Esto prueba (Varias).

### Comprobación alternativa

También se puede omitir la identificación del paisaje extendido usando [N342 §5](revisar_triple.md). Las modificaciones son tomar las primeras $k$ líneas transformadas desde el origen común en los cortes deterministas, usar las $k-1$ pruebas estrictas vecinas en cada subintervalo interior y usar el umbral $(3k+2)K_0\sqrt h$ en el límite inferior de sucesos. En el modelo de filas disjuntas de N342, la [proposición 4.1 y el lema 5.1 de DOV](https://arxiv.org/pdf/1812.00309v7#page=23) permiten usar las primeras $k$ líneas hasta el primer destino. Los demás saltos satisfacen las restricciones de §4. Para la continuidad del valor con destinos móviles se puede llevar los tiempos de todas las trayectorias por una misma aplicación no decreciente que envía los destinos viejos a los nuevos si los viejos son distintos. Para cubrir también empates, doy el argumento siguiente.

Con destinos estrictos, además de las desigualdades de §4, se exige $q_{l-1}\le u_{1,l}\le q_l$ y $q_1\le u_{i,l}$ para todas las celdas. Estas condiciones caracterizan las familias admisibles. En efecto, si la trayectoria $l+1$ está en el nivel $i+1\ge2$ en tiempo $r<q_l$, ya efectuó el salto a ese nivel o aún estaba en su nivel inicial $l+1$. En el primer caso $u_{i,l}\le u_{i+1,l+1}\le r$ y el nivel de la trayectoria $l$ es $\le i$. En el segundo es $\le l$. La trayectoria $l+1$ no puede haber entrado en 1 antes de $q_l$. Esto prueba el orden estricto en los dominios comunes. La desigualdad adicional $q_l\le u_{1,l+1}$ es necesaria porque la trayectoria $l+1$ no puede estar en 1 mientras la $l$ sigue activa. La misma descripción sirve con destinos repetidos. El politopo es no vacío, ya que $u_{i,l}=q_l$ cumple las relaciones. Para las etiquetas que terminan en $q_1$ se ponen todos sus saltos en $q_1$. Para las activas, la cuenta de los índices mayores sigue implicando $r_l\le l$.

El conjunto de tiempos es así un politopo compacto definido por un número fijo de relaciones de orden entre variables y los $q_l$. Para una perturbación $q'$ de los destinos, se puede trasladar cualquier solución $u$ a una nueva solución cambiando cada tiempo a lo sumo en $\|q'-q\|_\infty$. En efecto, para cada celda tomamos como cotas inferior y superior el máximo de los destinos que la preceden y el mínimo de los que la siguen en el orden transitivo, incluyendo el orden de los propios destinos. Usamos aquí las relaciones formales, sin invertir desigualdades por empates numéricos. Para las nuevas cotas se proyecta cada tiempo antiguo sobre su intervalo nuevo. Las dos cotas son no decrecientes entre celdas comparables y los intervalos son no vacíos, así que la proyección conserva todas las desigualdades. La distancia indicada se sigue de la de los destinos. Esto da continuidad del mínimo de la suma de brechas, también en las caras. La prueba auxiliar de N342 se aplica entonces sin más cambios para cualquier $k$ fijo.
