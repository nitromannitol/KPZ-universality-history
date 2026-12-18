# Cortes dados por etiquetas en el anillo ordinario

**Resultados parciales.** Probamos una comparación de energía a período fijo. La pared de [objetivo.md](objetivo.md) §§55–56 se sustituye por una etiqueta de discrepancia del anillo. El corte se mueve precisamente cuando puede intervenir el candidato que cruza la costura. Esto permite construir alturas auxiliares con saltos de tamaño arbitrario en los cortes, sin cambiar el acoplamiento de los perfiles originales. En el fallo de la potencia cúbica obtenemos un orden para las etiquetas bajo el sesgo por dos respuestas, que se añade al hueco de [vueltas.md](vueltas.md) §6. El orden no basta para acotar ese sesgo.

## 1. Cortes y subsoluciones

Usamos el acoplamiento de [objetivo.md](objetivo.md) §14.1 a período $P\ge2$. Las masas enteras de cualquier intervalo acotado se toman en equilibrio directo estacionario conjunto ordenado con los mismos relojes. Para la masa $j$ escribimos $h^j$ con torsión $-j$, $\eta^j_i=h^j_{i-1}-h^j_i$, $F_j$ para el sitio de la unidad de discrepancia de $j$ a $j+1$. Las constantes de altura se mantienen al actualizar. Sean
$$
 R^j=h^j-h^{j+1},\quad
 V_j=v_P(j/P),\qquad \delta_j=V_{j+1}-V_j .
$$
La escalera $R^j$ sube en uno en cada copia de $F_j$. En una marca del sitio $i$ su valor en $i$ baja en $\mathbf1_{\{F_j=i,\ \eta_i^j\ge0\}}$ y los demás residuos no cambian. En ese caso la etiqueta avanza de $i$ a $i+1$. Estas fórmulas son la resta de las dos reglas de actualización y usan integralidad.

Fijamos un índice $k$ y dos listas deterministas $A,B$ de índices de etiquetas, admitiendo repeticiones. Suponemos $a\ge k$ para $a\in A$, $b<k$ para $b\in B$. Sean $n=|A|+|B|$, $d=k-|A|+|B|$ y
$$
                   g=h^k+\sum_{a\in A}R^a-\sum_{b\in B}R^b .
$$
La torsión es $-d$. Si $g'$ se calcula con todos los perfiles actualizados en $i$ y $\Phi_i$ denota una marca OSBD, se cumple
$$
                          g'\le\Phi_i g .
 \tag{SubCorte}
$$
En efecto sean $p,q$ las cantidades de etiquetas de $A,B$ en $i$ y $p',q'$ las que avanzan. La parte del aumento en $g_i$ por encima de uno es
$$
        (\eta_i^k)^+-p'+q'\le(\eta_i^k-p+q)^+,
$$
porque para $\eta_i^k\ge0$ se tiene $p'=p$ y para $\eta_i^k<0$ se tiene $q'=0$. La discrepancia está en el sitio $i$ y no supera $n$. Por ejemplo si $\eta_i^k\ge0$ el exceso del lado derecho es $q-q'$ o $p-\eta_i^k-q'$, y si $\eta_i^k<0$ es a lo sumo $q+p'$.

## 2. Identidad y comparación

Para una altura $w$ de torsión $-j$ sea
$$
 \mathcal H_j(w)=\mathbb E_b\max_{x\bmod P}(w_x+b_x^j),\qquad
 U_i(w)=\mathcal H_j(\Phi_i w)-\mathcal H_j(w),\quad u_i^j=U_i(h^j).
$$
Las máscaras $b^j$ tienen las leyes ordinarias reflejadas de §14.1 de la referencia, independientes de los directos, ancladas en cero. Se las puede acoplar ordenadas en gradientes. Para todo $w$, $\sum_i U_i(w)=V_j$. Esto se ve trasladando cada marca a la máscara. La suma de los aumentos medios es entonces la de su altura en cero, porque la media del máximo menos esa altura es estacionaria. Sólo se precisa integrabilidad, válida a período fijo por [multilineas.md](multilineas.md) §1.

Ponemos $S_j=\mathcal H_{j+1}(h^{j+1})-\mathcal H_j(h^j)$, $D_i^j=u_i^{j+1}-u_i^j$ y
$$
\begin{aligned}
 Z&=\mathcal H_d(g)-\mathcal H_k(h^k)+\sum_{a\in A}S_a-\sum_{b\in B}S_b ,\\
 w_i&=U_i(g)-u_i^k+\sum_{a\in A}D_i^a-\sum_{b\in B}D_i^b,\\
 q_i&=\mathcal H_d(\Phi_i g)-\mathcal H_d(g'),\\
 \kappa&=V_d-V_k+\sum_{a\in A}\delta_a-\sum_{b\in B}\delta_b.
\end{aligned}
$$
Escribimos $\|w\|^2=\mathbb E\sum_i w_i^2$, siempre en la ley conjunta directa ordinaria.

**Proposición sin (CU).** Se tiene $0\le q_i\le n$, $\mathbb E\sum_i q_i=\kappa$ y, con $Z'_i$ el valor de $Z$ tras la marca en $i$,
$$
 \boxed{\displaystyle
  \|w\|^2 =\mathbb E\sum_i q_i(2Z'_i+q_i)-2\kappa\mathbb E Z
                    \le 13n\kappa .}
 \tag{EnergiaCortes}
$$

**Prueba.** Las constantes agregadas a cualquiera de los perfiles se cancelan en $Z$. Con todos anclados en cero, la oscilación desde ese sitio en las escaleras es a lo sumo uno en $[0,P)$ por etiqueta. En ese bloque $|g-h^k|\le n$, $|b^d-b^k|\le n$ usando el acoplamiento de máscaras y $|S_j|\le1$ pues los términos del cambio de ambas ramas tienen signos opuestos y están en $[-1,1]$. Queda $|Z|\le3n$, también en los estados posteriores. La cota de $q_i$ es (SubCorte) y la contracción del máximo. La variación de $Z$ es $w_i-q_i$ y $\sum_i w_i=\kappa$. Se compensa en $Z$ y en $Z^2$ usando $(Z+w_i)^2=(Z'_i+q_i)^2$. Esto prueba las afirmaciones.

### 2.1. Una pared y una pendiente distinta

Para $A$ formado por $m$ copias de $k$, $B=\varnothing$ y $d=k-m$, la altura $g$ se escribe $h^k+mR^k$. Desde $x=F_k$ hasta $x+P-1$ es $h^k$ más una constante. Así $\mathcal H_d(g)$ usa el máximo de $h^k+b^d$ en $[x,\infty)$ con esa corrección, ya que la lista baja $m$ por período. El único $q_i$ posible es el de la marca $x$ cuando $\eta_x^k\ge0$, y
$$
       \mathbb E q_x=V_{k-m}-V_k+m\delta_k .
$$
Es la desviación respecto de la tangente derecha, con coeficiente $m/P$ delante de la velocidad de la etiqueta. Para calcular la pérdida, usemos la misma constante en todos los candidatos, sin escribirla.
 Si avanza la etiqueta el nuevo candidato directo en $x$ es $1+h^k_{x-1}-m+b_x^d$. La actualización OSBD de $g$ permite además $1+h^k_x+b_x^d$. El resto de candidatos no cambia. La caída del máximo por quitar esta opción, promediada en la máscara, es $q_x$. Esto explica la diferencia con la pared que olvida a tasa de Poisson independiente.

De hecho se puede comparar con la respuesta del equilibrio en la masa $k-m$. Para $a\le b$,
$$
          \|D^b-D^a\|^2\le 17(\delta_b-\delta_a).
 \tag{DosEtiquetasCorte}
$$
Para verificarlo escribimos $r=[F_b-F_a]_P/P$ con residuo en $\{0,\ldots,P-1\}$ y $\overline R^j$ la media espacial sobre un período fijado. Usamos
$$
               Y=S_b+\overline R^b-S_a-\overline R^a+r .
$$
Es estacionaria. La resta de anclas se cancela en $S_j+\overline R^j$, que está en $[-1,2]$ por el cálculo anterior. Así $|Y|\le4$. La variación de $r$ es el avance de $F_b$ menos el de $F_a$, dividido por $P$, menos una posible vuelta $W_i\in\{0,1\}$. En coincidencia, si avanza $F_a$ avanza también $F_b$, lo que excluye un cruce inverso. Los dos avances se cancelan con la variación de las medias espaciales y queda $D_i^b-D_i^a-W_i$. La misma prueba del cuadrado da una constante $17$ con $|Y|\le4$.

Aplicamos (DosEtiquetasCorte) para comparar $m D^k$ con la suma de $D^j$ desde $k-m$ hasta $k-1$. La desigualdad de Cauchy–Schwarz da un error de norma al cuadrado a lo sumo $17m\sum_{j=k-m}^{k-1}(\delta_k-\delta_j)$. Con (EnergiaCortes) resulta
$$
 \boxed{\displaystyle
     \big\|U(h^k+mR^k)-u^{k-m}\big\|^2
              \le 60m\big(V_{k-m}-V_k+m\delta_k\big) .}
 \tag{UnaParedAnillo}
$$
Esta cota compara respuestas de la misma máscara. En el primer vector la etiqueta determina un corte en el directo de masa $k$, mientras que en el segundo se usa su acoplamiento ordinario de masa $k-m$.

## 3. Dos cortes, sin cambiar la pendiente

Para $a<k\le b$ escribamos $I=[F_a,F_b)$ para el arco recorrido hacia la derecha, vacío si coinciden. Tomamos $A$ formado por $m$ copias de $b$ y $B$ por $m$ copias de $a$. Salvo una constante la altura $g$ vale
$$
                           h^k-m\mathbf1_I .
$$
En (EnergiaCortes) resulta $\kappa=m(\delta_b-\delta_a)$. Aplicando también (DosEtiquetasCorte),
$$
 \boxed{\displaystyle
 \|U(h^k-m\mathbf1_I)-u^k\|^2
                 \le 86\, m^2(\delta_b-\delta_a) .}
 \tag{DosParedesAnillo}
$$

Fijados el directo y una máscara ordinaria de masa $k$, sea $p_i$ el premio de inserción en el máximo de $h^k+b^k$. Denotemos por $\widetilde p_i$ el mismo ensayo usando la altura penalizada $h^k-m\mathbf1_I$. Si $i$ pertenece al **interior** del arco, es decir $i,i-1\in I$, se tiene siempre $0\le\widetilde p_i\le p_i$. En efecto el candidato posterior baja en $m$ y el máximo anterior baja a lo sumo en $m$. Si además
$$
    \operatorname{osc}(h^k+b^k)+f(\eta_i^k)\le m ,
 \tag{InteriorCorte}
$$
entonces $\widetilde p_i=0$, ya que el complemento del arco es no vacío y aporta un candidato sin penalización. Por tanto para todo suceso $E$ que implique (InteriorCorte) se tiene en esos sitios
$$
     \mathbb E_b[p_i\mathbf1_E]\le u_i^k-U_i(h^k-m\mathbf1_I).
$$
Esto admite sucesos que usen datos auxiliares de la máscara y del directo, integrando esos datos al tomar la esperanza condicional cuando corresponda. Se necesita que la máscara completa tenga su ley ordinaria bajo el condicionamiento de partida.

## 4. Orden en el sesgo por dos respuestas

**Resultado condicional al fallo cúbico.** Supongamos (CU) y el fallo de la potencia tres, con la sucesión de [objetivo.md](objetivo.md) §14.3. Usamos $t,H=H_*,P,k_0$ con $P\asymp\sqrt{tH}$, $H/\sqrt P\to\infty$ y
$$
       D_0=\|u^{k_0}\|^2\ge c_*H^2/t,\qquad
       |k_0/P-\rho|\le C H/P.
$$

El centro se puede escoger, al pasar a una subsucesión, con la siguiente propiedad adicional
$$
                t(\delta_L-\delta_K)\longrightarrow0
           \qquad\text{si }K,L=k_0+o(H),\quad K\le L .
 \tag{ContinuidadCorte}
$$
En efecto alrededor del centro original $k_*$ la masa de la medida
$$
       \sum_{|j-k_*|\le aH} t(\delta_j-\delta_{j-1})\,
                 \delta^{\rm Dirac}_{(j-k_*)/H}
$$
es acotada para $a>0$ pequeño fijo por la cota de pendientes de soporte en (ModuloCov) de la referencia y $P^2\asymp tH$. En un límite débil se toma un punto interior $x$ sin átomo y $k_0=k_*+\lfloor xH\rfloor$. Basta acotar desde arriba la masa de los intervalos que se encogen por la de intervalos cerrados fijos con centro $x$. Por (VentanaCov) se conserva la cota inferior de $D_0$, con otra constante.

Acoplamos en orden las masas de la ventana necesaria en la ley ordinaria conjunta. Sea
$$
 \mathbb Q(C)=D_0^{-1}\mathbb E\sum_i (u_i^{k_0})^2\mathbf1_{C(i)}
$$
la ley sesgada sobre los directos y un sitio $I$ observado. Para $K,L=k_0+o(H)$ se cumple
$$
 \boxed{\displaystyle
 \mathbb Q\!\left\{[F_K-I]_P\le [F_{K+1}-I]_P\le
                                \cdots\le [F_L-I]_P\right\}\to1 ,}
 \tag{OrdenCorte}
$$
con residuos en $\{0,\dots,P-1\}$. Así la ventana puede contener un número creciente de etiquetas, sin exigir separación entre ellas. Además por (HuecoBilateral) de [vueltas.md](vueltas.md) §6 el conjunto entero de esos residuos se mantiene alejado de ambos extremos en escala $P$, en el sentido de ajuste de esa nota.

### 4.1. Sucesos de la losa y ganancias condicionadas

Trabajamos en una losa de duración $t$, con directos ordinarios a tiempo cero, máscaras ordinarias conjuntas y ordenadas a tiempo $t$, y relojes de la losa, los tres datos independientes. Cada perfil está anclado en cero en su entrada. Las alturas se evolucionan con sus constantes, los directos hacia adelante y las máscaras con las marcas traspuestas hacia atrás. Escribimos
$$
 M_j=\max_{x\bmod P}\{h^j_x(s)+b^j_x(s)\},
 \qquad 0\le s\le t .
$$
El resultado no depende del corte $s$ por trasposición. La inserción de una marca en $(i,s)$ aumenta $M_j$ en $p_i^j(s)$, calculado con el directo de masa $j$ precedente a la marca y la máscara posterior. Sea $\mathcal F_{s-}$ el dato de los directos iniciales y relojes antes de $s$. Denotemos por $\mathcal P W$ la proyección condicional, en cada $i,s$ y respecto de $\mathcal F_{s-}$, del campo $W_i(s)$. Usamos
$$
       \|W\|_*^2=\mathbb E\int_0^t\sum_i W_i(s)^2\,ds.
$$
En particular $\mathcal P p^j=u^j$ evaluado en el directo corriente. Si $\Delta Y$ es el campo de diferencias al insertar la marca en una variable global de segunda norma, 
$$
                    \|\mathcal P\Delta Y\|_*\le \|Y\|_2
$$
para las variables usadas aquí. Se prueba por dualidad contra integrales de Poisson compensadas con integrandos simples previsibles, mediante Mecke e isometría, como en (ProyeccionVuelta) de la misma nota. A período y tiempo fijos nuestras variables están acotadas o dominadas por el rango inicial y el número total de marcas, con momentos de todo orden.

Para toda $\pi>0$ fija elegimos un suceso $E$ cuyo complemento es la unión de un número fijo de eventos crecientes, decrecientes o independientes de los relojes con los perfiles de entrada fijados. Cada uno tiene probabilidad $\le\pi$. Podemos exigir en $E$, con $C_\pi$ fijo y $c=v'(\rho)$, lo siguiente.

1. Los rangos de $h^{k_0}_x(s)+(k_0/P)x$ y de $b^{k_0}_x(s)-(k_0/P)x$ son $\le C_\pi H$ para todo $s$.
2. Poniendo $j_\pm=k_0\pm\lceil 2H\rceil$, el premio inclinado $G+(j_\pm/P)n$ de cualquier camino de la losa con $n$ avances y premio $G$ vale a lo sumo $tv(j_\pm/P)+C_\pi H$.
3. $M_{k_0}\ge tv(k_0/P)-C_\pi H$.

Además $\|M_{k_0}-tv(k_0/P)\|_4\le C H$. Para el primer punto usamos (RangoInterior) de [vueltas.md](vueltas.md) §5.1 con la cobertura por eventos de los signos indicados, agrupando por signo. Para la máscara basta aplicar el resultado a $a$ en la orientación inversa y tomar el máximo de vecinos. Para el segundo se subdivide el tiempo en un número fijo de partes como en esa prueba, sumando las cotas de los máximos inclinados desde la recta a todos los sitios. El fallo es creciente. La cota de cuarta norma es la de crecimiento en esa misma sección para los directos y el rango de la máscara terminal al evaluar el máximo en $t$. Esto da también el tercer punto, con fallo decreciente por monotonía del máximo al agregar marcas. Las perturbaciones de pendiente son $O(H/P)=O(t^{-1/4})$ como requiere esa aplicación.

Para $|j-k_0|\le H$ el primer punto se extiende a $j$ con otra constante por orden de gradientes y la torsión de las diferencias. En $E$ todos los óptimos de $M_j$ entre ambos bordes de la losa tienen
$$
                         |n-ct|\le C'_\pi P .
$$
En efecto para el camino con desplazamiento $n$, el premio total difiere de $G+(j/P)n$ en $O_\pi(H)$ por los rangos de las entradas y las anclas. Primero a masa $k_0$, se comparan el segundo y tercer punto usando (CU) y $t(H/P)^2=O(H)$. Resulta $(H/P)|n-ct|\le C_\pi' H$ en los óptimos de esa masa. Usar uno de éstos en cada masa $j$ da $M_j\ge tv(j/P)-C_\pi'' H$ por la misma expansión. Las dos pendientes exteriores están a distancia al menos $H/P$ de $j/P$ y repitiendo la comparación se concluye la cota.

En particular para $j,j+1$ en esa ventana,
$$
                      |G_j|:=|M_{j+1}-M_j-ct/P|\le C'''_\pi
                    \qquad\text{en }E .
$$
Al probar el mismo camino en dos masas vecinas, el cambio en las entradas es $n/P+O(1)$ por el orden, las torsiones y el anclaje, así que basta usar los dos óptimos. También $|\Delta_{i,s} G_j|\le 2$ sin imponer $E$. En efecto en el corte de la inserción se pueden reanclar ambos directos y ambas máscaras en $i-1$, sin cambiar el premio de inserción. Las sumas de alturas de las dos masas difieren en a lo sumo uno en $[i-1,i-1+P)$ por el orden de los gradientes. Esto vale antes y después de la actualización directa, pues las diferencias de los dos directos siguen siendo no crecientes, de torsión $-1$ y con valores en $[-1,0]$ en ese intervalo al no cambiar el ancla.

### 4.2. Proyección de las ganancias buenas

Ponemos $v^j=\mathcal P(p^j\mathbf1_E)$, evaluando $E$ **antes** de insertar la marca. Se cumplen
$$
 \begin{aligned}
 \|u^{k_0}-v^{k_0}\|_*&\le C H \left((1+R)\pi^{1/4}+R^{-1}\right),\qquad R\ge1,\\
 \|v^{j+1}-v^j\|_*&\le C_\pi \qquad
        (|j-k_0|,|j+1-k_0|\le H).
 \end{aligned}
 \tag{ProyectarCorte}
$$
Para la primera basta sumar sobre los eventos de fallo. Es el argumento de (RaroVuelta) con $\Delta M_{k_0}=p^{k_0}\ge0$. En detalle, con $Y=M_{k_0}-tv(k_0/P)$, para un fallo creciente $A$ se tiene
$$
 \mathbf1_A\Delta Y
     \le \Delta\left((Y+RH)^+\mathbf1_A\right)+\Delta\left(-(-RH-Y)^+\right).
$$
Para un fallo decreciente usamos los dos términos $-(RH-Y)^+\mathbf1_A$ e $(Y-RH)^+$ dentro de las diferencias. Esto vale también para fallos independientes de las marcas. Las segundas normas de los dos términos sin diferenciar se controlan por el cuarto momento de $Y$ y dan la primera cota usando la desigualdad de proyección.

Para la segunda se observa que
$$
 (p_i^{j+1}-p_i^j)\mathbf1_E
  =\Delta_{i,s}(G_j\mathbf1_E)
             -G_j(\omega^{i,s})\Delta_{i,s}\mathbf1_E ,
$$
donde $\omega^{i,s}$ incluye la marca. En el último producto $|G_j(\omega^{i,s})|\le C_\pi''' + 2$ cuando cambia el indicador por las dos cotas de §4.1. El módulo de su diferencia está dominado por la suma de $|\Delta\mathbf1_A|$ en los fallos elegidos. Para cada uno $|\Delta\mathbf1_A|=\pm\Delta\mathbf1_A$ con signo fijo, así que su proyección tiene norma $\le1$. Para el primer término usamos de nuevo la proyección y $\|G_j\mathbf1_E\|_2\le C_\pi'''$. Queda (ProyectarCorte). En particular para $J=[K,L]$ ampliado hasta incluir $k_0$, con los extremos de (OrdenCorte), la desigualdad triangular a lo largo de la ventana da
$$
 \left\|\max_{j\in J}|v^j-v^{k_0}|\right\|_*
                  \le C_\pi |J|=o(H).
$$
Se trata del máximo puntual en cada coordenada y tiempo. La cota no exige que el índice seleccionado sea fijo.

### 4.3. Suma en los arcos

Para $K<j\le L$ usemos $a=j-1,k=j,b=j$ en §3, y llamemos $I_j$ al arco correspondiente. Escogemos $m=\lceil C_\pi^* H\rceil$ de modo que (InteriorCorte) valga en $E$ para todos esos $j$, $i$ y tiempos. Esto se puede hacer por el primer punto de §4.1, usando las dos pendientes opuestas en la oscilación y $f(\eta_i^j)\le 1+|j|/P+\operatorname{osc}(h^j_x+(j/P)x)$. Sea $\mathcal A_i$ el evento sobre el directo corriente de que $i$ sea interior de alguno de esos arcos. Por §3 y la independencia de las máscaras futuras dado $\mathcal F_{s-}$ antes de pedir $E$,
$$
  \mathbf1_{\mathcal A_i}v_i^{k_0}
   \le \max_{j\in J}|v_i^{k_0}-v_i^j|
       +\Big(\sum_{j=K+1}^L
                  |u_i^j-U_i(h^j-m\mathbf1_{I_j})|^2\Big)^{1/2} .
$$
El último campo tiene norma $\|\cdot\|_*$ al cuadrado a lo sumo $86t m^2(\delta_L-\delta_K)=o(H^2)$ por (DosParedesAnillo), estacionariedad y (ContinuidadCorte). Por tanto
$$
  \limsup \frac{\|\mathbf1_{\mathcal A}u^{k_0}\|_*}{H}
     \le C \left((1+R)\pi^{1/4}+R^{-1}\right).
$$
Tomando $\pi\downarrow0$ y luego $R\to\infty$ queda $\mathbb Q(\mathcal A_I)=o(1)$ pues $tD_0\ge c_* H^2$. Por (HuecoBilateral) de [vueltas.md](vueltas.md) §6 la probabilidad de que algún $F_j$ coincida con $I$ también tiende a cero. Fuera de ambas excepciones los residuos de dos etiquetas consecutivas leídos desde $I$ no pueden descender, como se quería.

El paso al sesgo por dos respuestas en esta prueba usa la **forma cuadrática** del costo de la penalización. El término $\delta_L-\delta_K$ pequeño se obtiene en una ventana sin átomo en la escala elegida. No se deduce que ese costo sea pequeño para dos pendientes separadas en una proporción arbitraria de $H/P$, ni que disminuya la norma de la propia respuesta.


## 5. Comparación directa con la masa de la altura auxiliar

La siguiente mejora de §§2–3 sólo usa la subsolución y el perfil acoplado de la masa $d$. No se necesita (CU). Con las listas generales de §1 definimos
$$
              Y=h^d-g,\quad z=\min_{x\bmod P}Y_x,\quad
              W=\mathcal H_d(h^d)-\mathcal H_d(g)-z .
$$
Escribimos $\Delta_i z$ para la variación de $z$ si todos los perfiles se actualizan en $i$, conservando las constantes, y $W_i'$ para el nuevo $W$. Entonces
$$
 \boxed{\displaystyle
   \|u^d-U(g)\|^2\le
          2n\kappa-\mathbb E\sum_i(\Delta_i z)^2 .}
 \tag{MinimoCorte}
$$
En particular la constante $60$ de (UnaParedAnillo) se puede sustituir por $2$.

**Prueba.** La función $Y$ es periódica y su oscilación no supera $n$. En efecto se escribe como combinación de escaleras con igual cantidad de signos positivos y negativos, a lo sumo $\max(|A|,|B|)$ de cada uno, al telescopar $h^d-h^k$. Esto vale en cada estado de la cadena, así que $0\le W\le n$. Por la monotonía, la invariancia aditiva y (SubCorte),
$$
           \Phi_i h^d\ge \Phi_i g+z\ge g'+z .
$$
En particular $\Delta_i z\ge0$, y $\Delta_i z\le n$ por cualquier sitio no actualizado. Como $Y_0-z$ es una función acotada y estacionaria de los gradientes, la suma media de los incrementos de $z$ es la de $Y_0$, igual a $\kappa$ por la definición de $g$.

Sea $W_i^*=W+u_i^d-U_i(g)$. Este valor usa $\Phi_i h^d$ y $\Phi_i g$ con el mínimo anterior. Por monotonía se encuentra entre cero y $n$ y
$$
                   W'_i=W_i^*+q_i-\Delta_i z .
$$
Ahora $\sum_i(u_i^d-U_i(g))=0$ y $W^2$ es estacionaria, de modo que
$$
  \|u^d-U(g)\|^2
     =\mathbb E\sum_i((W_i^*)^2-(W_i')^2)
     \le\mathbb E\sum_i\big(n^2-(n-\Delta_i z)^2\big).
$$
La última desigualdad usa $W'_i\ge(W_i^*-\Delta_i z)^+$ y la monotonía de $x^2-((x-a)^+)^2$ para $x,a\ge0$. Se obtiene (MinimoCorte).

### 5.1. Sobrecosto en la vuelta

En el caso de (DosParedesAnillo) la oscilación está acotada por $m$ en vez de $n=2m$ y el mínimo salta en $m$ exactamente cuando $F_b$ avanza desde el último sitio anterior a $F_a$. Llamemos $C_i$ a este evento para la marca ensayada en $i$. En efecto los mínimos son los sitios fuera de $I$, y para que el mínimo pueda subir debe quedar un único sitio fuera de $I$ y aumentar su diferencia $Y_i$. En tal caso tras la actualización el arco es vacío y $W_i'=0$. La suma de las probabilidades de $C_i$ es $\delta_b-\delta_a$ por el cálculo de los incrementos del mínimo.

Para $C_i$ ponga $D_i(b^k)=\max_x((\Phi_i h^k)_x+b_x^k)-1-h_i^k-b_i^k\ge0$. En estos estados $\Phi_i g$ salvo constante es $\Phi_i h^k$ penalizado en $m$ en todos sus candidatos, admitiendo además el candidato no penalizado de premio $1+h_i^k+b_i^k$. Por tanto $W_i^*=\mathbb E_b\min(m,D_i(b^k))$. Los términos fuera de $C_i$ en la comparación de cuadrados son no positivos. Esto da
$$
  \|U(h^k-m\mathbf1_I)-u^k\|^2
     \le \sum_i\mathbb E\!\left[\mathbf1_{C_i}
                   \big(\mathbb E_b\min(m,D_i(b^k))\big)^2\right]
     \le m^2(\delta_b-\delta_a).
 \tag{CostoVuelta}
$$
En particular se puede sustituir $86$ por $1$ en (DosParedesAnillo). Para quitar la dependencia en $m$ en la cota se puede dejar el segundo momento del costo medio $D_i$ en una vuelta. Es finito a período fijo, sin obtener aquí una estimación uniforme en el período.

