# Dos bloques exteriores de etiquetas y una fase común

**Resultado parcial.** Bajo (CU), si se dispone de una potencia de presión $2\le p<3$, obtenemos un criterio condicional que daría una potencia estrictamente mayor. El costo por estimar es una probabilidad de cercanía de dos orígenes a escala mesoscópica, bajo el sesgo de los incrementos del mínimo de una segunda diferencia de perfiles. No se ha probado el criterio para OSBD.

## 1. Escalas y experimento

Ponemos $\nu=2/(p+1)$ y suponemos que la presión satisface $\Delta_b=O(b^p)$ localmente en el abierto de (CU). Elegimos un compacto interior con ampliación fija. Para
$$
\nu<\alpha<1,\qquad
0<\epsilon<\min(\alpha-\nu,(1-\alpha)\nu),
$$
y período grande $P$, sean enteros
$$
L=\lfloor P^\alpha\rfloor,\qquad
m=\lceil P^{\alpha\nu+\epsilon}\rceil,\qquad
G=\lceil P^{1+\nu-\alpha+\epsilon}\rceil,\qquad W=GL/(4P).
$$
Sólo $W$ puede no ser entero. Se tiene $m\ll P^\nu\ll W\ll G\ll P$.

Usamos índices de masa en todos los superíndices, salvo indicación contraria. Partimos de perfiles directos enteros estacionarios ordenados de masas $K-G,K,K+G$, con los mismos relojes y $K/P$ en el compacto. Se usan dos máscaras de torsiones $K-m,K+m$, independientes entre sí y de los directos, con la ley traspuesta de [marcadores.md](marcadores.md) §6. Escribimos
$$
\begin{gathered}
A=h^K-h^{K+G},\qquad B=h^{K-G}-h^K,\qquad
\Omega=B-A,\qquad \psi=\min_i\Omega_i,\\
V_j=v_P(j/P),\qquad
c_A=P(V_{K+G}-V_K)/G,\qquad
c_B=P(V_K-V_{K-G})/G,\\
c_-=P(V_K-V_{K-m})/m,\qquad
c_+=P(V_{K+m}-V_K)/m .
\end{gathered}
$$
Las dos escaleras $A,B$ tienen torsión $G$. Para una actualización directa en $i$ usamos prima y $\nabla_i$ para valor posterior y diferencia. En particular
$$
0\le\nabla_i\psi\le G,\qquad
\mathbb E\sum_i\nabla_i\psi=V_{K+G}+V_{K-G}-2V_K=\frac GP(c_A-c_B).
\tag{MinFase}
$$
Como en [objetivo.md](objetivo.md) §14.2, el perfil central elige una de dos ramas y los extremos pueden emplear esa misma rama. Esto impide una baja del mínimo. La oscilación de $\Omega$ es a lo sumo $G$ y queda un residuo intacto. El promedio usa la estacionariedad de $\psi-\Omega_0$ y compensación para las tres alturas en cero.

Tomamos $X=X_z$ el primer sitio desde la derecha en que $h^K+b^{K-m}$ alcanza el nivel $z$ y $Y=Y_w$ el primero desde la izquierda para $h^K+b^{K+m}$ y el nivel $w$. Ambos directos son ahora **el mismo**. Los niveles son uniformes en $\{1,\ldots,m\}$ e independientes de todo, también entre sí. Al ensayar la marca en $i$, $X',Y'$ usan $h^{K\prime}$ y las mismas máscaras y niveles. Para $d$ la distancia en el ciclo, ponemos
$$
\mathcal R=\mathbb E\sum_i(\nabla_i\psi)\,\mathbf1_{\{d(X',Y')\le 4L\}}.
\tag{CercaFase}
$$
Así $\mathcal R$ es el producto de la intensidad de (MinFase) y la probabilidad de esa cercanía al muestrear los incrementos del mínimo, si la intensidad es positiva. El peso depende sólo de los directos. No se impone ninguna condición adicional a las dos máscaras.

## 2. Comparación con las ganancias armónicas

En el anillo de masa $j$, $u^j$ denota el vector de ganancias medias de [objetivo.md](objetivo.md) §14 y $D_j=\|u^j\|^2$, con norma al cuadrado igual a la suma en los sitios integrada en los directos. Para cada nivel y cada marca de prueba, sean
$$
a_{i,z}=\mathbf1_{\{X'-X<P\}}\left(\frac{A'(X')-A(X)}G\right)^+,
\qquad
b_{i,w}=\mathbf1_{\{Y-Y'<P\}}\left(\frac{B(Y)-B'(Y')}G\right)^+ .
$$
Si el origen posterior no está en el residuo $i$, el peso es cero. En caso contrario podemos identificar el levantamiento de $i$ con ese origen. Las posiciones son las de primera llegada en la recta. Los dos pesos están entre cero y uno por monotonía de las escaleras y la propiedad $A_{i-1}\le A_i'\le A_i$ y análoga para $B$. Sea $a_i$ el promedio en la primera máscara de la **suma** de los $m$ pesos y $b_i$ el análogo de la segunda. La notación $b_{i,w}$ y $b_i$ sólo se usa aquí para pesos, las máscaras se distinguen por el superíndice de masa.

Se tiene, para todo $q>0$,
$$
\|a-u^{K-m}\|^2+\|b-u^{K+m}\|^2
\le C m^2(c_A-c_-+c_+-c_B)/P+C_q P^{-q}.
\tag{GananciaFase}
$$
En efecto las dos comparaciones de [vueltas.md](vueltas.md) §2 (AproxVuelta) y los recortes de §3 se aplican por separado. Para la primera usamos las masas $K-m,K,K+G$, y para la segunda $K-G,K,K+m$. Cada una de esas pruebas emplea sólo las tres masas indicadas y la máscara exterior respectiva. Los directos de masas $K\pm m$ se pueden añadir en orden por promedios temporales como en [marcadores.md](marcadores.md) §5. El crecimiento de $m$ por potencia admite cualquier exponente fijo en los errores de (Fracciones). En particular no se usa (Parciales) de aquella nota, que requiere un único bloque interior común a ambos marcadores.

## 3. Núcleo de dos rangos

Para un real $z$ escribimos $[z]_G\in[0,G)$ para el residuo y
$$
K_G(z)=3[z]_G-[z]_G^2/G .
$$
Es no negativa, está acotada por $2G$ y cumple $K_G(z+d)-K_G(z)\le3d$ para $d\ge0$, porque los saltos ocurren hacia abajo. Además
$$
\begin{split}
&K_G(\theta)-K_G(\theta+a)-K_G(\theta+b)+K_G(\theta+a+b)
\le -2ab/G,\\
&\hspace{30mm}a,b,\theta\ge0,\qquad \theta+\max(a,b)<G .
\end{split}
\tag{CurvaFase}
$$
Para $\theta+a+b<G$ vale con igualdad por el polinomio. En el otro caso el último término añade $2(\theta+a+b)-4G\le0$ a ese cálculo sin residuos.

**Proposición.** Para todo $q>0$ en las escalas anteriores se tiene
$$
\boxed{\displaystyle
\langle a,b\rangle
\le C\frac{m^2}P(c_A-c_-+c_+-c_B)
+C\frac{m^2}W\mathcal R+C_qP^{-q}.}
\tag{DosFases}
$$

**Prueba.** Para $v\in[0,W]$ usamos la función
$$
F_v(x,y)=K_G(B(y)-A(x)-\psi+v)
$$
sobre los dos residuos y los directos, con $F'_v$ la función con los directos actualizados en $i$. La definición es independiente de los anclajes, pues $\psi$ absorbe los cambios de constante en $B-A$. Aplicamos estacionariedad a la media de $F_v(X,Y)$ dadas las líneas directas. Por (RamaNivel) de [marcadores.md](marcadores.md), $\bar X=X'-\chi^- I$, $\bar Y=Y'-\chi^+J$ para los orígenes al actualizar la máscara respectiva en vez del directo, donde
$$
I=\mathbf1_{\{X'\equiv i\}},\quad J=\mathbf1_{\{Y'\equiv i\}},\qquad
\chi^-\le\mathbf1_{\{\eta_i^K>0\}},\quad
\chi^+\ge\mathbf1_{\{\eta_i^K\ge0\}}.
$$
Igual que en (Restar), restando las sumas de esperanza cero por cambiar sólo una máscara resulta
$$
0=\mathbb E\sum_i\big[
F'_v(X',Y')-F_v(\bar X,Y)-F_v(X,\bar Y)+F_v(X,Y)
\big].
\tag{IdentidadFase}
$$
La uniformidad módulo $m$ permite reanclar la máscara en cada suma individual. La igualdad exige la independencia de las máscaras y niveles entre sí al condicionar en los directos.

Abreviamos
$$
\begin{aligned}
D_A&=A_i-A_{i-1},\quad d_A=A_i-A'_i,\quad
e=I(d_A-D_A\chi^-),\\
D_B&=B_i-B_{i-1},\quad d_B=B_i-B'_i,\quad
g=J(D_B\chi^+-d_B).
\end{aligned}
$$
Ambos errores son no negativos, y por (CruceOrigen) con las ramas por nivel de §6 y (SecanteNivel),
$$
\mathbb E\sum_i(e+g)=\frac GP(c_A-c_-+c_+-c_B).
\tag{ErrorFase}
$$
Para precisar las orientaciones, en $A$ el marcador es el extremo inferior del bloque desde $K$ hasta $K+G$ y en $B$ es el superior desde $K-G$ hasta $K$. Sus velocidades son $c_-$ y $c_+$, respectivamente. Las comparaciones se aplican por separado, como en §2.

Primero mantenemos $\psi$ anterior en el primer término de (IdentidadFase). Si $I=J=0$ el corchete así obtenido se anula. Si sólo uno de los indicadores vale uno, se acota por $3(e+g)$ al usar
$$
A(\bar X)=A'(X')+e,\qquad B(\bar Y)=B'(Y')-g.
$$
Si $I=J=1$ tomamos $i$ como representante común de los dos destinos posteriores en el argumento de $K_G$. Esto sólo requiere trasladar los dos pares de posiciones por múltiplos de $P$, conservando cada diferencia de rangos de una línea. Escribimos
$$
\theta=\Omega_i'-\psi+v,\quad a_*=A'(X')-A(X),\quad b_*=B(Y)-B'(Y').
$$
El corchete con $\psi$ fijo se convierte en
$$
K_G(\theta)-K_G(\theta+b_*-e)-K_G(\theta+a_*-g)+K_G(\theta+a_*+b_*).
$$
La cantidad $b_*$ es no negativa. Si $a_*<0$, necesariamente $X'=X$, $\chi^-=0$ y $a_*=-d_A=-e$. Entonces se cancelan el segundo y el último sumando y la cota es $3(e+g)$. En efecto la lista de $X$ busca desde la derecha y, al alcanzar el nivel ya antes en $i$, lo alcanza también en el mismo sitio tras la marca traspuesta. Para $a_*\ge0$, si se cumplen las condiciones de (CurvaFase), se obtiene la cota
$$
3(e+g)-2a_* b_*/G .
$$

**Verificación de las condiciones.** Por (GlobalN) de [multilineas.md](multilineas.md), con fallo $O_q(P^{-q})$ para todo $q$, podemos pedir que cada perfil directo corregido en un período tenga oscilación $o(W)$ con una ganancia fija de potencia en $P$. También se puede pedir que todos los gradientes locales de los tres directos sean $o(W)$ en módulo por (MomN). Los mismos controles se conservan tras una marca, simultáneamente en los $P$ ensayos. Así
$$
\begin{gathered}
0\le\Omega_i'-\psi\le o(W),\quad
0\le\nabla_i\psi\le o(W),\qquad
\theta\le W+o(W),\\
A(y)-A(x)=G(y-x)/P+o(W),\qquad
B(y)-B(x)=G(y-x)/P+o(W)
\end{gathered}
$$
uniformemente, también para las escaleras posteriores. Se usa la monotonía del mínimo para la primera cota inferior.

Por (LocalContacto) ampliada en [marcadores.md](marcadores.md) §8.1 se puede exigir, con el mismo tipo de fallo, que las oscilaciones corregidas del perfil central y ambas máscaras en tramos de longitud $2L$ sean $o(m)$. Basta tomar un margen en esa estimación menor que $\epsilon$. La diferencia de las pendientes cuesta $2Lm/P=o(m)$. Si $X'=i$, levantando el nivel a ese sitio, el candidato $i-P+2L$ en la lista anterior tiene valor al menos el valor posterior en $i$ más $m-o(m)$ y por tanto alcanza el nivel. Se usa también que el aumento en el sitio por la marca es $o(m)$ por (MomN). De ahí $0\le X'-X\le P-2L$. Análogamente $0\le Y-Y'\le P-2L$. Estas comparaciones valen para todo nivel al trasladar la marca a su levantamiento efectivo, como en [marcadores.md](marcadores.md) §8.2. Por consiguiente
$$
\max(a_*,b_*)\le G-2GL/P+o(W)=G-8W+o(W).
$$
Así en los casos de producto positivo se puede aplicar (CurvaFase). En conjunto, con la fase mantenida fija, se obtuvo la cota $3(e+g)-2G a_{i,z}b_{i,w}$. Los fallos afectan a términos acotados por $C G$ y se suman en un número polinómico de índices.

**Cambio de la fase.** Ahora promediamos en $v$ uniforme en $[0,W]$. Al bajar el argumento del primer $K_G$ en $\nabla_i\psi$, sólo puede haber incremento si se cruza un múltiplo de $G$. Como $W<G$, la probabilidad en $v$ de tal cruce es a lo sumo $\nabla_i\psi/W$ por longitud. En el acierto de los controles de oscilación, para que haya cruce debe cumplirse
$$
\operatorname{dist}(B'(Y')-A'(X')-\psi, G\mathbb Z)\le W+o(W).
$$
Por la aproximación lineal de $B'$ y la cota $\Omega'_{X'}-\psi=o(W)$ esto exige $d(X',Y')\le 4L$. La contribución del cambio está entonces acotada por $2G\mathcal R/W$ tras sumar e integrar, salvo el mismo error despreciable. Sumando las demás cotas en (IdentidadFase), aplicando (ErrorFase) y multiplicando por $m^2/(2G)$ para convertir los niveles uniformes en sumas se obtiene (DosFases).

## 4. Implicación condicional para mejorar un exponente

Dada una potencia de presión admisible $2\le p<3$, supongamos que hay $\alpha\in(\nu,1)$, $2-2\nu<\gamma\le1$ y $\epsilon$ como en §1, con
$$
3\epsilon<(1-\alpha)(\gamma-2+2\nu),
$$
tales que localmente en la pendiente se verifica
$$
\boxed{\displaystyle
\mathcal R\le C\frac{G^2}{P^2}\left(\frac LP\right)^\gamma .}
\tag{HipFase}
$$
Basta una elección de leyes estacionarias ordenadas admisibles a cada pendiente y período. Entonces la presión tiene toda potencia $p'>p$ tal que
$$
\nu'=\frac{2}{p'+1}>
\max\left\{\tfrac12,\ \alpha\nu+\epsilon,\
\nu-\tfrac13(1-\alpha)(\gamma-2+2\nu)+\epsilon\right\}.
$$
El intervalo para elegir $p'$ no es vacío. La conclusión es local para los compactos en los que se satisfacen las hipótesis con margen fijo de pendientes.

**Prueba.** Ante un fallo de $p'$ aplicamos [objetivo.md](objetivo.md) §14.3 con esa potencia. Escribimos $K,H$ para la masa central y escala vertical de la sucesión de fallo, de modo que $H\gg P^{\nu'}$, $D_K\gtrsim H^3/P^2$. Los anchos $m$ son $o(H)$ por elección de $p'$. La comparación (NormaContacto) de [marcadores.md](marcadores.md) §7.2 usa sólo (ModuloCov) y $D_K\gtrsim H^3/P^2$, por lo que también vale en este fallo. Así $\|u^{K\pm m}-u^K\|=o(\sqrt{D_K})$.

Las cuatro secantes de §1 difieren de $v'(K/P)$ en a lo sumo $C G/P$. Para verlo, por [multilineas.md](multilineas.md) §4 bajo la potencia previa $p$ se tiene $0\le v-v_P\le C P^{-2(1-\nu)}$. A distancia a lo sumo $G/P$ de la pendiente central comparamos cualquier pendiente de soporte de $v_P$ con las secantes de longitud $G/P$ en ambos lados. Usamos convexidad, (CU) y $G\gg P^\nu$. Esto da la cota anunciada aun cuando $G$ sea mayor que el radio de (ModuloCov).

Por (DosFases) y (HipFase),
$$
\langle a,b\rangle\le
 C\frac{m^2G}{P^2}\left(\frac PL\right)^{1-\gamma}
 +C_q P^{-q}.
$$
El exponente del factor que multiplica $P^{-2}$ es
$$
2(\alpha\nu+\epsilon)+1+\nu-\alpha+\epsilon+(1-\alpha)(1-\gamma)
=3\nu-(1-\alpha)(\gamma-2+2\nu)+3\epsilon<3\nu'.
$$
Por tanto $\langle a,b\rangle=o(D_K)$ y (GananciaFase) da $\|a-u^K\|+\|b-u^K\|=o(\sqrt{D_K})$. Hay contradicción. Al usar (NormaContacto) y la comparación de (GananciaFase) se puede ampliar la familia ordenada de perfiles en el mismo acoplamiento. Como en (CovPeriodo), la norma al cuadrado $D_K$ no depende de la elección de la ley estacionaria a período fijo.

**Obstáculo.** La única estimación directa por (MinFase) y las secantes da $\mathcal R\le C G^2/P^2$, sin el último factor de (HipFase). Su sustitución no mejora $p$. El sesgo por $\nabla_i\psi$ y el uso de marcadores posteriores a esa misma marca impiden tratar los orígenes como dos sitios uniformes independientes. La prueba tampoco daría de manera automática el extremo por una iteración de potencias con constantes divergentes.
