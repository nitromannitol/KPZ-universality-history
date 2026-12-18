# Revisión independiente de los dos tableaux y el índice del salto

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué [91, (1)–(6)](91_dos_tableaux_y_el_indice_del_salto.md), versión de prefijo SHA-256 5d55adf6de27a5f6, y rehice las identidades de [69, §2](69_bordes_colas_superiores.md). No encontré una brecha. La reversión de las transiciones que dejan la cola en cero es necesaria y está incluida. La recuperación del índice resiste los empates y la suma de masas utiliza correctamente la ley de los tableaux en el espacio de llegada.

La cota es incondicional para una ventana temporal determinista. En §5 compruebo el uso con costos aleatorios leídos dentro de esa ventana. En §6 doy una mejora separada del dictamen, con dependencia explícita en $h$ y rango $b\le c h w$ para constantes numéricas.

## 1. Dominación y reversibilidad con las marcas retenidas

Al tiempo cero las diferencias $F_i(0)-F_{i-1}(0)=Q_i$ son independientes de ley $\pi(q)=(1-\lambda^{-1})\lambda^{-q}$ para $q\ge0$, y se toman independientes del reloj de entrada y todos los de las filas. Las actualizaciones conservan el orden $0\le F_0\le F_1\le\cdots\le F_d$ y la monotonía temporal. Ante cada marca de la fila $i$, $F_i$ gana una unidad, y el valor nuevo se propaga hacia las filas posteriores mediante máximos. Por inducción a lo largo de cualquier subsecuencia de letras no decrecientes, su peso hasta la última marca recogida no supera el valor actualizado en su fila. Esto da $L_d(u)\le F_d(u)$, incluso si la cadena es vacía.

Supongamos probado que los instantes de aumento de $F_{i-1}$ forman un Poisson de tasa $\lambda$. Sólo usan relojes y condiciones iniciales anteriores a $i$, por lo que son independientes conjuntamente de $Q_i$ y el reloj propio. Se superponen este proceso y el de tasa uno de la fila $i$. Dadas las épocas ordenadas, la diferencia $F_i-F_{i-1}$ tiene estado inicial $\pi$ y matriz de transición
$$
 P(q,q+1)=\frac1{1+\lambda},\qquad
 P(q,(q-1)_+)=\frac{\lambda}{1+\lambda}.
$$
El paso $0\to0$ es una época de la lista. Se cumple $\pi(q)P(q,q+1)=\pi(q+1)P(q+1,q)$ y el balance del lazo es inmediato. La secuencia de estados tiene por tanto la misma ley invertida dadas las épocas. En sentido directo los aumentos de $F_i$ corresponden a nacimientos y lazos. En sentido inverso son descensos y lazos. En la cadena invertida estos últimos tipos juntos tienen probabilidad condicional $\lambda/(1+\lambda)$ cualquiera sea el estado y toda la historia hasta entonces, de modo que sus indicadores son independientes dadas las épocas. Aplicar esta selección al Poisson de tasa $1+\lambda$ produce el Poisson de tasa $\lambda$ requerido. Esto prueba el paso inductivo para el proceso de incrementos, con base en $F_0$.

En particular $Z=F_d(u)-F_d(0)$ tiene ley de Poisson de media $\mu=\lambda u$ y $F_d(0)=\sum_{j=1}^d Q_j$. No se necesita independencia entre estos dos sumandos. De hecho, para $d=1$ el proceso de salida tiene mayor intensidad inicial dada $Q_1=0$ que dada $Q_1>0$.

## 2. Transformada exponencial

Para $u>0$ tomo $w_0=\sqrt{u/d}$, $\lambda=1+1/w_0$, $D=\sqrt{du}+d=d(1+w_0)$ y $z=L_d(u)+d-1$. Entonces
$$
 \mu=d w_0(w_0+1),\quad
 \frac{\mu}{D^2}=\frac{w_0}{d(1+w_0)}\le\frac1d,\quad
 D(\lambda-1)\ge d,\quad
 (z-u)_+\le D+(Z-\mu)_++\sum_{j=1}^d Q_j .
$$
Con $a=1/8$ y $v=2ad/D\le1/4$ se obtiene
$$
 \begin{split}
 \mathbb E e^{v(Z-\mu)_+}
    &\le 1+\exp\big(\mu(e^v-1-v)\big)\le1+e^{4a^2 d},\\
 \mathbb E e^{v\sum_j Q_j}
    &=\left(1-\frac{e^v-1}{\lambda-1}\right)^{-d}
        \le (1-4a)^{-d}.
 \end{split}
$$
Se usaron $e^v-1-v\le v^2$ y $e^v-1\le2v$. Por Cauchy–Schwarz,
$$
 \mathbb E \exp\!\left(a d\frac{(z-u)_+}{D}\right)
       \le e^{ad}(1+e^{4a^2d})^{1/2}(1-4a)^{-d/2}\le3^d .
$$
Para $u=0$ se tiene $z=d-1$ y la misma desigualdad. Por concavidad de la potencia $k/d$ resulta la versión reforzada
$$
 \mathbb E \exp\!\left(a k\frac{(z-u)_+}{D}\right)
                                \le 3^k,\qquad 1\le k\le d.       \tag{R1}
$$
Con $k=1$ es [91, (2)]. La mejora para $k$ creciente usa el factor $1/d$ en la varianza normalizada del Poisson.

## 3. Ley exacta de los tableaux

Para $d$ filas en duración determinista $u$, dados $n$ puntos las letras en orden temporal son independientes uniformes en $\{1,\ldots,d\}$. Cada palabra particular de longitud $n$ tiene masa $e^{-du}u^n/n!$. Casi seguramente los tiempos son distintos. El orden de lectura de la derecha se invierte junto con el de las letras, preservando las longitudes de subsecuencias débilmente crecientes.

En la inserción por filas la primera entrada estrictamente mayor se reemplaza y su valor continúa a la fila siguiente. La posición de sustitución o creación en esa fila queda débilmente a la izquierda de la previa, por la desigualdad estricta en columna. La celda superior es entonces estrictamente menor que el valor entrante, bien por la sustitución previa, bien por estar antes de la primera entrada mayor. La celda inferior, si existe, sigue siendo mayor. Esto conserva filas débiles, columnas estrictas y la forma de partición. La celda nueva recibe el índice de la letra en el tableau de registro. En la inversa se elimina su esquina de índice mayor y se sube el valor, reemplazando en cada fila la última entrada estrictamente menor. La columna previa o una a su derecha admite el reemplazo por la desigualdad vertical antes de retirar o reemplazar debajo. Si se avanza a la derecha, la celda inferior, cuando existe, supera al valor transportado porque en la fila anterior se escogió la última menor. Estas reglas se invierten y dan el par de tableaux de [69, §2].

La primera fila conserva en posición $j$ el menor símbolo terminal posible para longitud $j$. En efecto al leer $x$ sólo puede mejorar la primera posición con valor $>x$, o crear una posición al final si no existe tal valor. Restringir el tableau a símbolos $\le r$ conmuta con borrar de la palabra los $>r$, ya que un valor expulsado que supera $r$ sólo puede seguir alterando valores mayores que $r$. Las formas de las restricciones determinan el tableau de inserción por las diferencias sucesivas de diagramas. Son exactamente las particiones entrelazadas de [69, §2], con a lo sumo $r$ filas en el nivel $r$. Cada diferencia añade a lo sumo una celda por columna, condición que también basta para reconstruir el tableau.

Si la forma final es $\lambda$, $z_i=\lambda_i+d-i$, el número de registros compatibles es
$$
      n!\det\left[\frac1{(z_i-d+j)!}\right]_{i,j=1}^d
              =n!\frac{\prod_{i<j}(z_i-z_j)}{\prod_i z_i!}.
$$
Se toman factoriales inversos nulos en argumentos negativos. Al contar caminos desde la escalera permutada hasta $z$ con un incremento unitario por paso, las trayectorias con colisión se cancelan por transposición del prefijo hasta la primera igualdad. Antes de ella todas las coordenadas son distintas y sólo se movió una, por lo que el par es único. Queda únicamente el orden inicial correcto y los caminos equivalen a registros estándar. Al extraer $1/z_i!$ por fila, las columnas son factoriales descendentes mónicos de grados $d-1,\ldots,0$, con el signo positivo indicado. Entre palabras y registros se cancela $n!$. Para cada cadena completa de formas $\Gamma$ queda la masa
$$
         p_{d,u}(\Gamma)=e^{-du}u^{|\lambda|}
                         \frac{\prod_{i<j}(z_i-z_j)}{\prod_i z_i!}.
                                                               \tag{R2}
$$
Esta identidad de [69, (4)] vale para todos los tamaños finitos. El rango polilogarítmico de [69, (3)] sólo interviene en su estimación posterior. En duración cero la única configuración de masa positiva es la vacía.

## 4. Recuperación y suma sobre los índices

Los dos alfabetos tienen tamaños $d_-=r$ y $d_+=m-l+1$, y duraciones $u_-=s$, $u_+=T-t$. Los tableaux son independientes por disjunción de los intervalos de tiempo, aun si las filas se superponen. La primera longitud a nivel $a$ de la izquierda es $X_a$ y a nivel $m+1-a$ de la derecha es $Y_a$. La reflexión completa lleva $[l,r]$ a $[m+1-r,m+1-l]$, el intervalo borrado a $[T-t,T-s]$ y el índice $i$ a $m+1-i-h$. Intercambia los $w_\pm$ y preserva la suma a estimar. Podemos tomar $w_+\ge w_-$. Si $r-l<h$ la suma es vacía.

Pongo $j=i+h$, $S_a=X_a+Y_a$, $M=\max_{l\le a\le r}S_a$. Todos los $S_a$ son realizables sin usar el intervalo borrado. Un óptimo del libre con las propiedades de [91, §2] da un peso a lo sumo $X_i+Y_j+b$, incluso si no eligió ninguna marca en uno o en ambos tramos exteriores. Por eso exige $G_i(b)$. En este evento, ensayando $S_i,S_j$ y usando la monotonía de las longitudes,
$$
     0\le X_j-X_i\le b,\qquad 0\le Y_i-Y_j\le b,\qquad
                        M-b\le S_i\le M.                         \tag{R3}
$$

Los aumentos acumulados son no negativos y no decrecientes dentro de cada tableau. Al pasar de un nivel $a$ al siguiente se conserva
$$
   \lambda^{(a+1)}_1+e_{a+1}
        \ge\lambda^{(a)}_1+e_a\ge\lambda^{(a+1)}_2
$$
y el resto de los entrelazamientos queda intacto. La prolongación constante es admisible hasta el último nivel, incluidos los casos en que ya se llegó a ese nivel. Los niveles de anclaje $i$ y $m+1-j$ pertenecen a los respectivos alfabetos y quedan sin alterar.

Sea $f$ el aumento de la derecha en la etiqueta original $i$. Si $a\le i$, el incremento de $S_a$ es $f$. Si $a>i$, la derecha aporta a lo sumo $f-(h+3)J_+$, pues aún no incluye el último incremento. La izquierda aporta a lo sumo $hJ_-\le hJ_+$. Llamando $M'$ al máximo en la imagen,
$$
   M+f-b\le S'_i\le M'\le M+f,\qquad
           S'_a\le M+f-3J_+\le M'+b-3J_+\quad(a>i).
$$
Como $J_+\ge1$ y $b\le J_+$, se tiene $3J_+>2b$. Luego $S'_i\ge M'-b$ y $S'_a<M'-b$ para todo $a>i$. Es [91, (5)], aun si hay empate exacto o $S_i=M-b$. El último aumento derecho da el margen estricto para esta exclusión.

A partir de la imagen se lee así $i$ y con él $j$. Por (R3), $X_{i+1},\ldots,X_j$ eran una lista no decreciente de enteros en $[X_i,X_i+b]$, con $X_i$ conocido. Análogamente $Y_{j-1},\ldots,Y_i$ estaban en $[Y_j,Y_j+b]$ con $Y_j$ conocido. El número de elecciones para ambas listas juntas es a lo sumo
$$
                 \binom{\lfloor b\rfloor+h}{h}^{\!2}
                               \le(1+b)^{2h}.                    \tag{R4}
$$
Por resta se recuperan los aumentos acumulados y por diferencias sucesivas todos los incrementos, así como ambos aumentos finales que determinan las colas de niveles posteriores. Las demás longitudes de los diagramas se leen sin modificación. Esto acota la multiplicidad total incluyendo el índice y todas las opciones, aunque un mismo par de tableaux de origen pueda satisfacer varios $G_i(b)$.

**Comparación de masas.** Si el aumento final es $e>0$ en el lado $d,u$, entonces $J=\lfloor\delta w_0\rfloor\ge1$ y $w_0=\sqrt{u/d}\ge1$ para $\delta\le1$. Por (R2),
$$
 \frac{p_{d,u}(\Gamma)}{p_{d,u}(\Gamma')}
     =u^{-e}\prod_{k=1}^{e}(z_1+k)
             \prod_{v=2}^d\frac{z_1-z_v}{z_1+e-z_v}
     \le (z'_1/u)^e
     \le \exp\!\left(\frac{e}{u}(z'_1-u)_+\right).
$$
Aquí $z'_1=z_1+e$ incluye la escalera. El aumento izquierdo es $\le hJ_-$ y el derecho $\le(2h+3)J_+$. Puesto que $w_0 D/u=1+1/w_0\le2$, el exponente queda acotado por $(4h+8)\delta(z'_1-u)_+/D$. Si $e=0$ las masas coinciden, incluso con $u=0$ en su soporte.

Para la prueba escrita basta $\delta\le a/(4h+8)$ con $a$ de (R1), $w\ge2/\delta$ y $b\le\delta w/2$. Sea $P$ la ley producto original de las cadenas de formas. Cada origen con índice elegible da exactamente $A=(1+J_-)^h(1+J_+)^h$ opciones, pues el rango especial derecho tiene también $1+J_+$ enteros. Para $\gamma$ un par de configuraciones defino
$$
       W(\gamma)=\prod_{\sigma\in\{-,+\}}
          \exp\!\left(a\frac{(z_{\sigma,1}(\gamma)-u_\sigma)_+}
                              {\sqrt{d_\sigma u_\sigma}+d_\sigma}\right).
$$
Si $n(\gamma)$ cuenta todas las ternas de origen, índice y opciones que dan $\gamma$, se tiene
$$
     A\sum_{i=l}^{r-h}\Pr(G_i(b))
        \le\sum_\gamma n(\gamma)P(\gamma) W(\gamma)
        \le 9(1+b)^{2h}.
$$
Se agrupan las masas iniciales según su imagen. La expectativa de $W$ se calcula bajo $P$ en el espacio de llegada, por (R1) con $k=1$ e independencia. La ley empujada por la transformación podría ser muy diferente. Por $1+\lfloor\delta w_0\rfloor\ge\delta(1+w_0)/2$ resulta [91, (3)]. Se puede usar la misma constante $C_h$ en la condición y la cota tomando el máximo de las dos requeridas.

## 5. Un solo tableau y tolerancias elegidas en el intervalo borrado

Para [91, (6)] el nivel $d-h$ queda intacto. Todos los $h$ niveles superiores de la primera longitud estaban en el intervalo de $1+\lfloor b\rfloor$ enteros que empieza en esa longitud. Basta un factor de (R4) y hay $(1+\lfloor\delta w_0\rfloor)^h$ opciones. Se usa el mismo cociente de masas, ahora con aumento final $\le h\delta w_0$. No se necesita separar ningún índice, de modo que la deducción vale para todo $b\ge0$, también si $w_0<1$ o $u=0$. El caso en que se conservan las últimas filas se obtiene por inversión de tiempos y letras. El libre restringido usa los mismos relojes que el completo.

Para el uso en [92, §3 y (6)](92_cota_de_la_perdida_sin_logaritmos.md) fijemos un intervalo determinista y variables $B_i$ enteras no negativas, $V_i\ge0$ integrables, leídas dentro del intervalo, con ley conjunta común a todos los $i$. Pueden ser dependientes de índice a índice. Por independencia de los exteriores y suma de términos no negativos,
$$
 \sum_i\mathbb E\big[V_i {\bf1}_{B_i\le B}{\bf1}_{G_i(B_i)}\big]
     =\sum_{k=0}^{\lfloor B\rfloor}
           \mathbb E[V_{i_0}{\bf1}_{B_{i_0}=k}]\sum_i\Pr(G_i(k))
$$
para un índice cualquiera $i_0$ de la lista no vacía. Si $B\le c_h w$ y $w\ge C_h$ se aplica (3) adentro. En particular se permite $V_i=(1+B_i){\bf1}_{Z_{i,q}}$ para la cuenta $B_i=H_{i,q}$ y el vacío de la terna de [92], una vez fijado $q$. Se une después en los posibles $q$. Esta verificación sólo cubre el uso de los tableaux en esa cuenta. No se ha condicionado la ley de los exteriores en que un óptimo tenga la omisión o en que se cumplan las cotas de localización.

## 6. Variante uniforme en el número de niveles

La siguiente extensión usa (R1) y se distingue de la prueba para $h$ fijo. Para todo $h$ entero positivo, si $w\ge160$ y $0\le b\le h w/160$, se tiene
$$
     \sum_{i=l}^{r-h}\Pr(G_i(b))
         \le
       \left[\frac{(480\mathrm e)^2(1+b/h)^2}
                        {(1+w_-)(1+w_+)}\right]^h .              \tag{R5}
$$
En el ensayo de un solo tableau, para todo $d>h$ y $b\ge0$,
$$
       \Pr\{L_d(u)-L'_{d-h}(u)\le b\}
                \le\left[\frac{480\mathrm e(1+b/h)}
                                   {1+\sqrt{u/d}}\right]^h .     \tag{R6}
$$
Aquí $\mathrm e=\exp(1)$.

En efecto, tomemos $\delta=1/80$ y mantengamos $J_\pm$ de [91]. En la derecha el último incremento se elige ahora entre $4hJ_+$ y $(4h+1)J_+$ inclusive. Se tiene $J_+\ge w/160$, luego $b\le hJ_+$. Para $a>i$ en el argumento de recuperación la pérdida respecto de $f$ es al menos $4hJ_+-hJ_-=3hJ_++h(J_+-J_-)\ge3hJ_+>2b$. El aumento total en la derecha vale a lo sumo $5hJ_+$ y en la izquierda $hJ_-$. En ambos lados el coeficiente del exponente en la comparación de masas es a lo sumo $10h\delta=h/8$ cuando el aumento es positivo. Si la lista no es vacía entonces $d_\pm\ge h+1$. Por tanto se puede aplicar (R1) con $k=h$ a cada lado. La suma de probabilidades queda acotada por
$$
       \frac{3^{2h}\binom{\lfloor b\rfloor+h}{h}^{\!2}}
              {(1+J_-)^h(1+J_+)^h}.
$$
Usando $\binom{\lfloor b\rfloor+h}{h}\le[\mathrm e(1+b/h)]^h$ y $1+J_\pm\ge(1+w_\pm)/160$ resulta (R5). Para (R6) se usa una sola potencia del binomial, el mismo $\delta$ y (R1) en ese lado. El argumento no exige ninguna cota de $b$ ahí.

## 7. Pruebas finitas de refutación

Además del argumento general, enumeré las 26 219 palabras de longitudes cero a seis sobre alfabetos de uno a cinco símbolos. Contrasté la primera longitud en cada nivel con el cálculo directo de la subsecuencia máxima, comprobé los entrelazamientos y conté los registros mediante el determinante de §3. No hubo discrepancias.

Para comprobar la recuperación y la multiplicidad enumeré los tableaux distintos producidos por palabras de longitud a lo sumo tres, con $2\le m\le4$, todo $1\le l<r\le m$, $1\le h\le r-l$ y $(J_-,J_+)$ en $(0,1),(1,1),(1,2)$. Para cada par de tableaux y cada índice elegible usé todas las opciones enteras. Ensayé $b=0,J_+$ en la versión escrita y $b=0,hJ_+$ en §6. En cada combinación fija de parámetros conté las preimágenes de cada par de cadenas de formas modificado. Se comprobaron 1 592 712 opciones en la primera versión y 2 359 700 en la segunda, de las cuales 178 272 y 206 476 respectivamente tenían máximos empatados en la imagen. Siempre se recuperó el índice, la imagen mantuvo los entrelazamientos y se respetó (R4). Estas pruebas sólo verifican casos finitos. Las cotas uniformes proceden de las identidades y estimaciones anteriores.
