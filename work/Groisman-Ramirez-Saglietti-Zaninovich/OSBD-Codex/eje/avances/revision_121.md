# Revisión adversarial de [121] · Integración sobre los repartos

**13 de diciembre de 2026. Dictamen favorable a [121, (1)](121_suma_por_partes_en_el_reparto_de_saltos.md), prefijo SHA-256 60209012c2632337.** Usé [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) y [120](120_traslacion_local_del_costo_en_una_cara.md), con la [revisión de la inversión y la legalidad](revision_120.md). No encontré un error en la ley de las listas, el sentido del desplazamiento, la normalización o la proyección final. El resultado es una reducción a una correlación con un test acotado de la primera cara. La media nula de $W$ por sí sola no anula esa correlación.

Las precisiones importantes son que se revelan las dos listas **sin señalar los elementos usados**, que la normalización al fijarlas incluye el piso, y que el vector de costos en la zona central se define a partir de un reparto central legal aunque el reparto original pueda estar fuera de ella. Puede hacerse la construcción con un mismo $W$ para todas las pérdidas $\epsilon>0$ de (1).

## 1. Espacio de probabilidad y ley en una celda

La caja y $A,B,f$ son deterministas en los márgenes de [120]. Los relojes de las dos caras son independientes de tasa uno. La malla se elige con origen uniforme independiente y la lista finita de celdas sólo depende de ese origen y los datos deterministas. La partición adjudica a cada lado de una frontera la celda correspondiente. Con ello $v_{j+1}=v_j-g_j\mathbf1_{J_j}$ y $\sum_j P_j=\Phi(C)-\Phi(C-\widetilde g)$ exactamente. Se tiene $g_j\in\{0,\ldots,b\}$, incluso en inviabilidad local, porque las longitudes son enteras y el tope es $\lceil\ell^d\rceil$.

Fijada la malla y una celda, sea $\mathcal D_j$ el dato anterior a las listas de [121, §2]. Incluye los terminales $C_i(T)$, los contadores de expulsiones con sus tiempos, el exterior de la primera línea, las posiciones de sus aumentos centrales sin su altura de base y el total $n$ en las dos fajas. Las puntas son libres de marcas casi seguramente por independencia de la malla. La información se toma sólo en la primera cara. La altura de base en el centro revelaría el reparto, por lo que es necesario omitirla.

La biyección de [04, §3] verificada en [revisión de 120, §3](revision_120.md) conserva tiempos y terminales con densidad constante en cada región de tiempos ordenados, con medida de conteo para los datos discretos. En particular, dado $\mathcal D_j$, la densidad que resta es constante en los dos símplices de tiempos, con el indicador de piso. Los símplices tienen volumen conjunto
$$
             \frac{u^a}{a!}\frac{u^{n-a}}{(n-a)!}
           =\frac{(2u)^n}{n!}\,p_a,\qquad p_a=2^{-n}\binom na .
$$
El peso $p_a$ corresponde a listas de uniformes sin la restricción de piso.

Escribo $Q_j$ para la medida de dos listas independientes de $n$ uniformes, cada una en su faja, y $\chi_a(\mathbf t)$ para la legalidad al tomar los prefijos de longitudes $a,n-a$ de las listas $\mathbf t$ y ordenarlos. Antes de fijar las listas, la ley aumentada del reparto y de ellas, condicional a $\mathcal D_j$, es
$$
          \frac{p_a\chi_a(\mathbf t)\,Q_j(d\mathbf t)}
          {\int\sum_{i=0}^n p_i\chi_i(\mathbf t')\,Q_j(d\mathbf t')}.
$$
En particular sus marginales en las listas ya contienen el peso del piso. Después de fijar $\mathcal H_j=\mathcal D_j\vee\sigma(\mathbf t)$ la masa de $a$ es
$$
 \frac{p_a\chi_a(\mathbf t)}{\mathcal N_j(\mathbf t)},\qquad
 \mathcal N_j(\mathbf t)=\sum_{i=0}^n p_i\chi_i(\mathbf t).
$$
El normalizador es positivo casi seguramente y común a todos los índices para esas listas. Revelar además la cara derecha no lo cambia.

Para realizar la ley aumentada a partir de los relojes originales, en cada faja se permutan uniformemente los tiempos usados y se completan las posiciones siguientes hasta $n$ con uniformes frescos independientes. Condicionalmente a los tiempos usados y su número, todas sus permutaciones tienen el mismo peso, pues la legalidad sólo lee el conjunto ordenado. Es exactamente la desintegración de la fórmula anterior. La lista que entra en $\mathcal H_j$ es el vector de longitud $n$ con su orden de muestreo. Deben omitirse las permutaciones auxiliares, las banderas de uso, las semillas y los relojes crudos interiores que pudieran recuperar el reparto. Se pueden generar todos los auxiliares condicionalmente a la caja con azar independiente por celda. Cada integral usa solamente el dato de su celda, sin condicionar en las demás listas.

## 2. Zona de legalidad y vector común

En una faja de duración $u$, [07, (MC3)] da cuenta de aumentos $\beta_\lambda u+O_{\log}(\sqrt u)$ con $\beta_\lambda=1+\lambda^{-1/2}$. Por tanto la suma de las dos está en $[u,4u]$ y $|a-n/2|\le Q\sqrt u$ en regularidad, pues se cancela la deriva en la diferencia. La interpolación exterior $C^0$ en la celda es la misma para todas las asignaciones. Vale $\|C-C^0\|_\infty\le H/10$ con $H=K_1\sqrt l$. Los intervalos están dentro del corredor de origen fijo y son más cortos que $w_f$ con margen de potencia.

Al aumentar $a$ en un entero $t$, en la primera faja se agregan $t$ tiempos y en la segunda se quitan $t$ tiempos. Los prefijos de las listas se anidan. Entre fajas queda un aumento exacto $t$ del perfil. En la segunda todavía se conserva parte de ese aumento hasta el último tiempo retirado. En el exterior el cambio es cero y en norma uniforme es $\le |t|$, también al disminuir. Esto incluye los lados de los tiempos. La comparación no exige que todas las candidatas se hayan invertido ya a relojes físicos.

Sea $S_j=\{i\in\mathbb Z:|i-n/2|\le4Q\sqrt u\}$. Cuando $u\le n\le4u$ se tiene $S_j\subset[0,n]$ pues $4Q\sqrt u=o(u)$. En el acierto, todas las trayectorias de $S_j$ quedan a distancia a lo sumo
$$
              H/10+5Q\sqrt u\le H
$$
de la cuerda, usando $\sqrt{u/l}=\ell^{-0.006}$. Si vale [120, (5)], la verdadera trayectoria es legal y cercana, y por [120, §3] todas estas candidatas son legales. No hay coincidencias con los tiempos de las expulsiones, ni entre tiempos distintos de las listas, salvo en conjuntos nulos. El dato $\mathcal B_j$ de [121] exige el éxito del test, los límites de $n$, y cercanía y legalidad para **cada** $i\in S_j$. Esta condición es medible en $\mathcal H_j$. La regularidad de la trayectoria verdadera sólo intervino al probar que el test bueno implica $\mathcal B_j$ en el acierto.

En $\mathcal B_j$ el reparto $\lfloor n/2\rfloor$ da una trayectoria legal cercana. Se puede usar como representante sin saber $a$. Por [120, (4)–(5)] se elimina la celda entera del ínfimo de inversión para cada punto del perfil de nivel $k=f-r$. El resultado y luego los relojes de todas las primeras $k$ filas son idénticos para todo $i\in S_j$. Así se conservan todos los $C_{k,A}(a_i)$ y $C_k(a_i)$, incluidos los de otras celdas y los que usan tiempos dentro de $J_j$. En la fórmula de [121] se usan los $g_i$ comunes y el $v_j$ correspondiente. Si el reparto verdadero está fuera de $S_j$ no se afirma que su vector sea el mismo. En ese caso no aportará peso.

## 3. Comparación de los sumandos

Se prolonga $\psi$ por cero fuera de $[0,n]$. En $\mathcal B_j$, si $\psi(a)>0$, entonces $|a-n/2|<2Q\sqrt u$ y $a-g_j\in S_j$ por $g_j\le b=o(\sqrt u)$. Si $\psi(a+g_j)>0$ ocurre lo mismo para $a$ y $a+g_j$. En las dos situaciones el vector común coincide con el original. Por tanto (3) está bien definido donde contribuye. Cuando falla $\mathcal B_j$ se puede definir el vector auxiliar por cero y anular el sumando.

En el evento regular $\psi(a)=1$. En $\mathcal B_j$ se compara la segunda función de $P_j$ con la segunda de $P'_j$ por medio de las perturbaciones de la **misma** $C$ original
$$
 v_j-g_j\mathbf1_{J_j},\qquad v_j+(C^{(a-g_j)}-C).
$$
Son iguales entre las fajas y fuera de la celda. El segundo cambio está entre $-g_j$ y cero y sólo se aplica donde $v_j$ es cero, con cambio nulo en las fronteras exteriores de la celda porque las dos trayectorias allí coinciden. Ambas perturbaciones están en $[-b,0]$. En [120, (2)] se puede usar este par elegido con la realización, sin atribuir una ley de caja a las nuevas candidatas. Una diferencia obliga a $\mathcal E_R$ y a un corte relevante en las fajas de esta celda. Si falla $\mathcal B_j$ en regularidad, ha fallado [120, (5)] y la diferencia se reduce a $P_j$. Por la misma (2) exige $\mathcal E_R$ y un corte relevante en esa celda mala.

Sea $N$ el número de celdas relevantes, que se puede mayorar por la cuenta de toda la malla en $[0,T]$. Así en regularidad
$$
 \sum_j|P_j-P'_j|\le 2b\,N\,
                  \mathbf1_{(Z_2\cup Z_3)\cap\mathcal E_R}.
$$
La probabilidad de la intersección se usa después de promediar la malla, en especial para $Z_3$. [119, (3)] en cambio da momentos de $N$ de todos los órdenes fijos uniformes en la malla. Para $p>1$ se tiene
$$
 \mathbb E[N\mathbf1_E]\le
 \ell^{\epsilon/2}\Pr(E)+C_p\ell^{-(p-1)\epsilon/2}.
$$
Se escoge $p$ suficientemente grande según $\epsilon$. Por [120, (6)–(8)] resulta [121, (4)] tras absorber los logaritmos. El pago fuera de la regularidad es $\le 2b$ por celda con un número determinísticamente polinómico de ellas. El argumento no condiciona (4) a un origen de malla particular.

## 4. Identidad de pesos y control del borde

Fijadas $\mathcal H_j$ y la cara derecha, en $\mathcal B_j$ sea $g=g_j$ el valor común y $\phi_i=\Phi(C^{(i)}+v_j)$ para los repartos centrales. Se puede dar cualquier valor acotado a $\phi_i$ en otros índices. Usando la ley de §1 y el soporte de §3, la esperanza condicional de $P'_j$ en estos datos es
$$
 \begin{aligned}
 \mathcal N_j^{-1}\sum_{i=0}^n p_i\psi(i)(\phi_i-\phi_{i-g})
  &=\mathcal N_j^{-1}\sum_{i=0}^n
            \big[p_i\psi(i)-p_{i+g}\psi(i+g)\big]\phi_i\\
  &=\mathcal N_j^{-1}\sum_{i=0}^n p_i\chi_i
             \left(\psi(i)-\frac{p_{i+g}}{p_i}\psi(i+g)\right)\phi_i.
 \end{aligned}
$$
La primera línea usa que bajar el perfil en $g$ entre fajas requiere reducir en $g$ el reparto de la primera. La suma después del cambio usa $i+g$ en el numerador, con la señal menos y sin pérdida por los extremos de $[0,n]$. Los indicadores $\chi_i$ pueden reponerse porque en todo índice de peso no nulo hay legalidad. Ningún normalizador se compara entre listas distintas. Si $g=0$ ambos lados son cero. En $\mathcal B_j^c$ también son cero por definición.

La última línea coincide con la esperanza condicional de $W_j\Phi(C+v_j)$ usando el vector original en el producto. Hacer la misma cuenta con $\phi_i=1$ prueba la media nula de $W_j$ incluso a esos datos fijos. Integrar da (6) a malla fija. Este cálculo no restringió la ley a que el reparto verdadero fuera típico o que la realización estuviera en el evento de (4).

En los cocientes usados, cada paso verifica
$$
 \left|\log\frac{p_{i+1}}{p_i}\right|
     =\left|\log\frac{n-i}{i+1}\right|\le C Q/\sqrt u
$$
por $n\asymp u$ y distancia $O(Q\sqrt u)$ del centro. Al sumar a lo sumo $b$ pasos se obtiene $O(Qb/\sqrt u)=o(1)$. Para (7) basta descomponer la diferencia en el cambio de $\psi$, acotado por $b/(Q\sqrt u)$, y el cociente menos uno por $\psi(i+g)$, acotado por $C Qb/\sqrt u$. La estimación alcanza los dos lados de la transición entre peso positivo y cero de $\psi$. Fuera de la zona o si falla $\mathcal B_j$ el peso es cero. Por eso la cota para $W_j$ no tiene término de probabilidad pequeña.

## 5. Proyección y orden de los parámetros

En el producto de (6) se puede sustituir $\Phi(C+v_j)$ por $\Phi(C)$ por [120, (2)] y (7). La suma de los errores es
$$
 K\frac{w_M}l\frac b{\sqrt u}\, b\Pr(\mathcal E_R)
  +\text{error excepcional}
 \ \le\ K\frac{w_M}l\frac b{\sqrt u}\frac{b^2}{s_m}
  +\text{error excepcional}.
$$
El número de celdas es $\le K w_M/l$ y las potencias multiplicadas son
$$
 \tfrac23(1.000024-0.966)+0.03=0.052682666\ldots,\qquad
 0.052682666\ldots+0.00005-0.801=-0.748267333\ldots .
$$
Se absorben los polilogaritmos hasta $-0.748$, suficiente para el precio $\ell^{-0.01}$ en (1). En el acierto de [120, §1] se tiene $\Phi(C)=L-L_B=D_B$. La convención de cero en inviabilidad total se mantiene pagando la excepción con los momentos del total de marcas.

Sea $\mathcal F$ la información de los relojes originales de ambas caras hasta $T$. Si $V=\sum_jW_j$, todos los datos para generar $V$ son funciones de los relojes de $\mathcal W$ y de azar auxiliar independiente de $\mathcal F$, incluida la malla. Por tanto
$$
 \mathbb E[V\mid\mathcal F]=\mathbb E[V\mid\mathcal W]=W,
 \qquad
 \mathbb E[V D_B]=\mathbb E[W D_B],
$$
pues $D_B$ es $\mathcal F$-medible e integrable. La proyección conserva la media cero y la cota determinista. Es importante pasar por $\mathcal F$, dado que $D_B$ no es en general $\mathcal W$-medible. Se puede escoger una versión acotada del test en las configuraciones nulas. Con la telescopía, (4), (6) y [120, (8)] queda (1) en la ley original, sin observar la cara derecha al evaluar $W$.

**Un único test para las pérdidas de (1).** Por ejemplo, para los eventos de regularidad que fijan $K_0,K_1,Q$ se puede pedir de antemano un fallo total $O(\ell^{-20})$, aumentando las potencias internas antes de las uniones. El total de marcas en la caja tiene norma de segundo momento $O(\ell^{3+2\tau})$. El costo de las excepciones en la interacción y en el reemplazo por $D_B$ queda por Cauchy–Schwarz en $O(\ell^{3+2\tau-10})$. En los sumandos acotados se paga a lo sumo $2b K w_M/l$ por la probabilidad de fallo. Ambos son menores que $b^2\ell^{-0.01}/s_m\asymp \ell^{-0.8419}$. Las estimaciones de momentos de [119] que se piden después para truncar $N$ según $\epsilon$ se refieren a la misma malla y al mismo umbral $20b$. Aumentar allí el orden de momentos no modifica la construcción de $W$. Así se respeta el orden de cuantificadores incluso si se quiere fijar $W$ antes de toda $\epsilon$.

El dictamen es uniforme en las elecciones deterministas del enunciado. La estimación posterior de $\mathbb E[W D_B]$ requiere aprovechar el signo, pues el déficit de visitas involucra también la primera cara.
