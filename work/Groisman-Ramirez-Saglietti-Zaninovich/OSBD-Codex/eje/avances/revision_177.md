# Revisión adversarial de [177] · Suma de errores en tubos disjuntos

**13 de diciembre de 2026. Dictamen favorable a (1) y (2).** Revisé [177](177_suma_de_errores_en_tubos_disjuntos.md), versión ebc77441d567, tomando como entrada [176](176_control_local_medible_en_un_tubo.md), en particular su medibilidad local, su cota (3) y la implicación determinista de §3. La cola (1) vale para parámetros deterministas y con constantes uniformes en el rango enunciado. El acierto (2) puede imponerse simultáneamente sobre la ventana de orígenes. Los dos argumentos no requieren condicionar en el acierto del mayor nivel.

## 1. Geometría y medibilidad

En la banda exterior $p=M>K/8$ y $3K/4\le h<2K$. En las demás $p=h=dK$. En todos los casos
$$
 h\ge K^{1/2}\ge n^{a/2},\qquad
 \ell/2\le\lambda=\ell_k\le\ell,\qquad \ell\ge n^{1-b}.
$$
Sirve un grado fijo $\nu>\max(1,b/(1-b))$. Para $B_1$ fijo, $U<2B_1\Lambda^{2/3}$ para $n$ grande y se elige el parámetro $C_0$ de [176] según $a,B_1$ porque $\log(2+h)\ge c_a\Lambda$.

Tras trasladar la construcción por $(p\ell_k,p)$, el centro físico en la fila $r$, relativo al origen común, es exactamente $r\ell_k$. El radio es $64\ell_k h^{2/3}\sqrt u\le C\ell(dK)^{2/3}\sqrt u$. En cada fila común a dos bandas de igual etiqueta,
$$
   r|\ell_{k_i}-\ell_{k_{i'}}|
      =\frac{r n|k_i-k_{i'}|}{k_i k_{i'}}
      \ge \frac1{32} d K^{2/3}\ell\,|i-i'|.
$$
Se usaron $r>dK/8$ y la separación acumulada entre rangos. Si los intervalos cerrados de rangos son disjuntos entonces $|i-i'|>C_1d^{-1/3}(\sqrt u+\sqrt{u'})$. Tomar $C_1\ge32C$ basta para disjunción estricta de los tubos, incluso si difieren las alturas exteriores.

En cada etiqueta, los eventos de fallo de una lista determinista de tubos disjuntos son independientes por las restricciones de los procesos de Poisson. Las completaciones no cambian esto pues cada evento coincide casi seguramente con uno de la $\sigma$-álgebra respectiva antes de completar. Al cambiar de etiqueta, **todos** los niveles y direcciones usan filas disjuntas de las otras etiquetas. La exterior usa sólo filas posteriores a $M$. En consecuencia los $T_d$ son independientes. Los enlaces auxiliares usados para probar [176] pueden compartir filas, pero no entran en $P_{k,d}$. Estas variables y la selección con desempate fijo se construyen por operaciones medibles sobre listas finitas.

## 2. Selección después de ver los relojes

Como $v_d\ge1$, cada contribución a $T_d$ corresponde a un fallo efectivo al nivel $u=P_{k_i,d}$. El intervalo de cada centro descartado intersectó uno elegido de radio al menos igual al suyo. Si se asigna cada centro descartado a un solo elegido, cada elegido recoge a lo sumo $4R_d(u)+1$ centros contando el propio, cada uno con peso $\le d^{1/3}u$. Sirve $C_3=4C_1+1$ en (3). El exponente $3/2$ resulta de multiplicar el peso por el número de rangos cubiertos.

Sean $C_*e^{-c_*u^{3/2}}$ las cotas de [176, (3)] tras fijar $B_1$. Se puede tomar $c_2=c_*/2$ y aumentar $C_2$ hasta que $c_2 C_2^{3/2}\ge\max(2,\log C_*)$. Para toda lista disjunta determinista $B$ con niveles $u>v_d$,
$$
 \Pr\{\mathcal B=B\}
   \le \Pr\!\left(\bigcap_{(i,u)\in B}\mathcal G_{k_i,d}(u)^c\right)
   \le \exp\!\left(-c_2\sum_{(i,u)\in B}u^{3/2}\right).
$$
Este paso usa sólo fallos necesarios. La condición exacta $P_{k_i,d}=u$ podría requerir conocer niveles superiores y tubos más anchos. Tampoco se usa independencia de las decisiones de retener o descartar.

Al particionar por $\mathcal B$ y aplicar (3) con $\rho=c_2/(2C_3)$ se obtiene la primera desigualdad de (4), incluida la lista vacía. Se cuentan conjuntos de pares, pues el orden de procesamiento ya está determinado. Al suprimir la disjunción queda el producto sobre $i$ con a lo sumo una elección por centro. Si $\alpha=c_2 C_2^{3/2}/2\ge1$, aun extendiendo la lista diádica hasta infinito,
$$
 \sum_{u>v_d} e^{-c_2 u^{3/2}/2}
    \le \sum_{j\ge0}\exp[-\alpha(1+|\log d|)2^{3j/2}]
    \le C_4 d .
$$
La estimación sigue siendo válida si $v_d\ge U$.

Escribamos $F(D)=D^{1/3}(1+|\log D|)^{2/3}$. Hay a lo sumo una etiqueta en cada $(2^{-j-1}D,2^{-j}D]$, por lo que $\sum_{d\le D}d\le2D$ y $\sum_{d\le D}d^{1/3}v_d\le C_5 F(D)$, sumando $2^{-j/3}(1+j)^{2/3}$. Multiplicar (4) y aplicar Markov da como exponente
$$
    -\rho t + 2 C_4 JD - \rho(C-C_5)J F(D).
$$
Como $F(D)\ge D$, basta $C\ge C_5+2 C_4/\rho$. Resulta (1) sin prefactor ni costo por contar etiquetas.

## 3. Nivel máximo y orden de elección de las constantes

Para (2) se puede aplicar [167, (1)] con parámetro $\ell=n/K$, rango $[\ell/4,2\ell]$ y un exponente de fallo $A'$ tal que $(1-b)A'>A+1$, suficiente incluso para unir sobre los $K$ enteros. Se toma un grado fijo de ventana que abarque los orígenes, $O(K)$ filas adicionales y $O(n)$ en tiempo. En efecto los desplazamientos laterales son $O(\lambda h^{2/3}\sqrt U)=o(\lambda h)$ para cualquier $B_1$ fijo. Se cubren así los enlaces de [176, §3]. El grado de ventana y las comparabilidades quedan fijados antes de $B_1$.

Para las puntas de [176, (4)] se tiene $h'=\lfloor ht\rfloor-\lfloor hs\rfloor$ entre $h$ y $3h$. Por [58, (1)] la duración física es $h'\lambda+2\lambda h^{2/3}(y'-x')$, incluso con tiempos negativos. Por tanto $\theta/\lambda=1+O(\sqrt U h^{-1/3})$, y $s_{h'}(\theta)/s_h(\lambda)$ queda acotado por una constante fija. El error de [167] en las unidades requeridas es $\le C_A\Lambda^{2/3}$ con $C_A$ independiente de $B_1$. Sólo el umbral de $n$ puede aumentar al fijar éste.

Para pasar a la tangente se resta, por [64, (2)] con $H>\nu+1$,
$$
 \frac{h'}{h^{1/3}}\big(\sqrt{\theta/\lambda}-1\big)^2
       +O\!\left(\lambda^{-\gamma}(U+h^{2/3}\lambda^{-2H})\right).
$$
El término principal es $4h(y'-x')^2/[h'(1+\sqrt{\theta/\lambda})^2]$. El error al cambiar el denominador de raíces por cuatro es $O(U^{3/2}h^{-1/3})$ y el del redondeo de $h'/h$ es $O(U/h)$. Ambos son $o(1)$ uniformes por $h\ge n^{a/2}$.

Así se puede fijar $B_1>2C_A/\varepsilon$, luego exigir $n$ suficientemente grande para que [176, (4)] se cumpla en $U$ con error $\varepsilon U$. La implicación determinista de [176, §3] da (2). El evento de [167] cubre todas las consultas de la ventana, incluidos los orígenes de tiempo móviles. La proyección de una violación puede tomarse en la completación usando las listas finitas de marcas y los parámetros de la ventana, como en [176, §1]. No hace falta unir sobre conjuntos de direcciones ni condicionar por las consultas. Sólo después de fijar $B_1$ se toman $C_0$, las constantes de [176, (3)] y las de la cola (1).
