# Puentes en una losa y localización cuando aparece una discrepancia

**14 de diciembre de 2026.** Usamos dos equilibrios auxiliares para acotar las posiciones de todos los puentes entre ventanas deterministas. Con ello se conserva el factor de rareza de una discrepancia al señalar excepciones de los relojes recientes. La construcción no usa las colas de orígenes a densidad fija.

## 1. Todas las semillas entre dos ventanas

Sean $K=j_0-i_0$ real, $8\le K\le\ell^{P}$ para $P\ge1$ fijo, $T=\ell K$, $W=2K^{2/3}$. En los relojes ordinarios de una losa de longitud $T$, tomemos ventanas de radio $b_0,b_1\ge0$ en las dos caras, centradas en $i_0,j_0$ respectivamente. Se supone $|b_0-b_1|\le K/2$. Sea $u\in[1/4,3/4]$ fijo, $D\ge1$. Salvo probabilidad $\le C_{p,P}D^{-p}$ para todo $p>0$ fijo, **todos** los óptimos de semilla con acceso entre esas ventanas tienen a tiempo $uT$ posiciones $i$ tales que
$$
      |i-i_0-uK|\le (1-u)b_0+u b_1+ C D W.                       \tag{1}
$$
El fallo se define sólo mediante los relojes de la losa y los parámetros deterministas.

En efecto para la barrera superior usemos $K'=K+b_1-b_0$, dirección $K'/T$ en $[1/(2\ell),3/(2\ell)]$ y destino $j'=\lceil j_0+b_1+10 D W\rceil$. Ponemos una entrada de equilibrio de esa dirección independiente de los relojes de la losa. Por [217, (1)] aplicado al horizonte entero y al último tramo, en el orden temporal, todos los óptimos de esta entrada a $j'$ tienen orígenes y posiciones a tiempo $uT$ a distancias respectivas $\le 2 D W$ de
$$
                       j'-K',\qquad j'-(1-u)K'
$$
salvo fallo $\le C_{p,P}D^{-p}$. Para el último tramo se usa la estacionariedad y el hecho de que cada sufijo de un óptimo es ganador desde la entrada evolucionada. El grado polinómico se amplía para la nueva dirección, y los avances efectivos $K'$ y $(1-u)K'$ son al menos uno.

En el acierto los dos extremos de cualquier óptimo de semilla considerado están a la izquierda de los de un óptimo auxiliar. Si en el corte aquel camino pasara por encima de la cota superior de (1) con $C=14$, tendría un contacto antes del corte y otro posterior con el camino auxiliar por el orden, los saltos de uno y la ausencia de marcas simultáneas. El intercambio de tramos entre esos contactos daría un óptimo auxiliar que viola la cota de $2 D W$ en el corte. Se intercambian tramos óptimos de igual premio, leyendo los cobros a un solo lado del corte en caso de marca. Para la barrera inferior se usa $K'=K-b_1+b_0$ y $j'=\lfloor j_0-b_1-10 D W\rfloor$. Esto prueba (1), integrando las entradas auxiliares. La existencia de un infractor de (1) sólo consulta los relojes de la losa, por lo que su cota sigue valiendo dado el pasado hasta su inicio. No se reutiliza una ley sesgada de los equilibrios auxiliares.

## 2. Pruebas de los relojes en presencia de una discrepancia

Usamos la ley ordinaria de [219], con $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$. Sea $c=1/\ell$, $c'$ una dirección para $r+\delta$. Tenemos $|c'/c-1|\le C N^{-1/2}$ por [218, (3)]. Para $m_0\ge1$ entero ponemos
$$
      p_m=\Pr\{Z_m(0)>Z_0(0)\},\qquad
      A_0=\max\left(1,\sup_{m\ge m_0} p_m\sqrt{N/m}\right).
$$
Esta constante es finita para cada pareja, pues $p_m\le1$. No presuponemos un control uniforme de $A_0$.

Tomemos $K,T,W$ de §1, $D\ge1$ con $D W\le K/8$, $W\ge m_0$. Sean $s,t\in[0,T/10]$ físicos y $x,y$ sitios deterministas. Consideremos el suceso
$$
             V=\{Z_y(t)>Z_x(s)\}.
$$
En el corte $-T$ pedimos la localización de todos los orígenes de $h^{r+\delta}$ hacia $(x,s)$ y todos los de $h^r$ hacia $(y,t)$ en sendos radios $DW$ alrededor de
$$
                x-c'(T+s),\qquad y-c(T+t).
$$
Llamamos $G$ al éxito de esta localización. Sea $E$ un suceso de probabilidad condicional $\le b\le1$ dado el pasado estacionario hasta $-T$, incluidos los gradientes en ese instante. Entonces, con
$$
             L=|y-x-c(t-s)|+D W+K/\sqrt N,
$$
se tiene
$$
 \begin{split}
   \Pr(V)&\le C A_0\sqrt{L/N},\\
   \Pr(V\cap G^c)&\le C_{q,P,\nu}D^{-q} A_0\sqrt{L/N}
                            \qquad(q>0),\\
   \Pr(V\cap E)&\le C_{q,P,\nu}(\sqrt b+N^{-q}D^{-q})
                                               A_0\sqrt{L/N}.     \tag{2}
 \end{split}
$$
Las constantes pueden depender de los grados polinómicos fijos de la nota, y son independientes de $m_0$.

Para $\ell,N$ grandes y $D W\le K/8$ se tienen $K\ge8$ y $D\le C K^{1/3}$. Sea $T_j=2^j T$, $a_j=D W\,2^{3j/4}$. Denotemos por $G_j$ la misma localización en $-T_j$ con tiempos totales $T_j+s,T_j+t$ y radio $a_j$. Así $G_0=G$. En cualquier corte $-T_j$, si $i,k$ son sendos orígenes en el orden indicado, la comparación [218, (6)] da
$$
        Z_i(-T_j)\le Z_x(s)<Z_y(t)\le Z_k(-T_j)
                                     \qquad\text{en } V.          \tag{3}
$$
Se conservan las mismas anclas en los dos tiempos. Por tanto $V\cap G_j$ implica que hay masa positiva en un intervalo determinista en $-T_j$ que contiene los dos radios. Basta cubrirlos por un intervalo de sitios de longitud $\ge m_0$ y $\le C 2^j L$ contando las diferencias entre extremos, por la separación de las velocidades y el redondeo. Sea $U_j$ esa presencia de masa. Es un evento del pasado hasta $-T_j$, de probabilidad
$$
                   \Pr(U_j)\le C A_0\,2^{j/2}\sqrt{L/N}.         \tag{4}
$$

## 3. Cuánto cuesta retroceder una vez

Detenemos los ensayos en $J=\lceil\log_2 N\rceil$. Las direcciones $c,c'$ se corresponden con duraciones por avance comparables con $\ell$ y todos los avances nominales están acotados por $C K N$, de grado fijo ampliado. Para $1\le j\le J$, $G_j\cap G_{j-1}^c$ exige el fallo de una prueba de **sólo los relojes** desde $-T_j$ hasta los destinos, de probabilidad
$$
                    \le C_{p,P,\nu}(D2^{j/12})^{-p}              \tag{5}
$$
para todo $p>0$ fijo. En efecto prolongamos un infractor de la localización en el corte más reciente hasta $-T_j$ por un prefijo estacionario óptimo, posible por composición y el cono finito. Por $G_j$ el origen está en el radio $a_j$. Desde allí es un óptimo de semilla hasta su destino. En (1) se toman como centros el nominal inicial y el destino, con radios $a_j,0$, y duración $T_j+v$ con $v=s$ o $t$. La condición en los radios se sigue de $a_j/K\le 2^{3j/4}/8$ y $c'/c\to1$. El corte a tiempo $-T_{j-1}$ tiene fracción transcurrida $u=(T_j/2)/(T_j+v)\in[1/4,3/4]$. Además
$$
            (1-u)a_j\le(11/21)2^{3/4} a_{j-1}<0.89 a_{j-1}.
$$
La recta nominal pasa por el centro del radio siguiente. El ancho característico de esa duración es $\asymp 2^{2j/3}W$, mientras que $a_{j-1}$ dividido por ese ancho es $\asymp D2^{j/12}$. Tomando en (1) un múltiplo fijo suficientemente pequeño de esa razón obtenemos (5), usando la cota trivial cuando el parámetro resultante es menor que uno. Finalmente [217, (1)] aplicado directamente en $-T_J$ da
$$
                 \Pr(G_J^c)\le C_{p,P,\nu}(D2^{J/12})^{-p}.
$$

Para $V$ consideramos el primer éxito $G_j$ de la lista. En $j=0$ usamos (4) sin factor adicional, o con $b$ al imponer $E$. En $j\ge1$ usamos (4) y el factor de (5) por independencia de la prueba fresca respecto de $U_j$. Si se impone $E$, su probabilidad condicional dado el pasado en $-T_j$ es $\le b$ por la torre. Así se puede usar el mínimo de $b$ y (5), acotado por la media geométrica. No se condiciona en que $j$ sea el primer éxito. Sumando y tomando $p$ suficientemente grande se obtienen (2), pues la última excepción $\Pr(G_J^c)$ se absorbe en $C_q D^{-q}N^{-q} A_0\sqrt{L/N}$ por $2^J\ge N$, $L\ge1$ y $A_0\ge1$.

## 4. Relación con el esquema de la otra línea

La comparación (3) y la sucesión de radios proceden del tomo II cap. 35 §1 de la línea superior, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, con el dictamen global favorable de `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §14 para la estimación de bloque corto, consulta del 14 de diciembre. Para las dos duraciones se comparó asimismo con el cap. 198 del tomo IX, versión de [220, §5], dictamen favorable en §6 de la revisión de ese tomo. Aquí se usa (1) en vez de una estimación de tubo uniforme en un compacto interior. La prueba sólo utiliza gradientes ordinarios y [217], anterior a las estimaciones de rareza. Al cortar tras $\lceil\log_2 N\rceil$ pasos queda un error explícito en la última línea de (2). El supuesto $N\le\ell^\nu$ mantiene todos los tamaños usados en el régimen de [217].
