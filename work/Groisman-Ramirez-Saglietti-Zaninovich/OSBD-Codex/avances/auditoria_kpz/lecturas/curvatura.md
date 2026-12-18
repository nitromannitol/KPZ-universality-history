# Segunda lectura adversarial de III.101–103

**14 de diciembre de 2026, Santiago de Chile.** Lectura independiente de los originales. Concedo los resultados y las estimaciones internas de III.53–100 en su versión sin (CU). No presupongo (IB), la existencia de la varianza asintótica, la expansión cúbica ni el paisaje. Las líneas se cuentan desde uno en los archivos del inventario final. Las notas del tomo III están en `avances/objetivo_2/forma/` y las del I en `avances/objetivo_2/`. Los cuerpos de III.101 (`browniano.md`), III.102 (`curvatura.md`) y III.103 (`aplicacion.md`) coinciden con `manuscrito_forma.md` al normalizar enlaces, niveles de título y blancos. Sus títulos están en las líneas 4587, 4691 y 4814 del manuscrito. En las cotas deterministas $O_p$ indica dependencia de la constante en el parámetro $p$.

| Paso | Dictamen en el alcance concedido | Dependencia crítica |
|---|---|---|
| III.101, definición de $\chi$ y factorización para listas | Verificado | III.90, III.92 y los controles **internos** de III.100, líneas 59–76 de `comparacion.md` |
| III.101, (IB) cuantitativo, varianza y continuidad | Verificado | (ReemplazoLibre) con $\Theta<1/2$ y áreas sumadas por coordenada |
| III.102, (CU), positividad y módulo de $v''$ | Verificado | (IB) con toda potencia inversa del logaritmo, confinamiento en unidades propias y cota superior de (RadiosRelativos) |
| III.103 §1, piso estricto | Verificado. Incluso se puede adelantar al final de III.101 | Palabra de I.21 con III.77–78 y III.92 |
| III.103 §2 | Verificados el ingreso a I.23 y el cálculo final, condicionado a (Prom) y (Dual) | La demostración de (Prom) queda fuera de esta lectura |
| III.103 §3 | Verificados el cambio de unidades, centrado y marginal GUE dado (Paisaje) | La identificación de II.31 y el análisis de otros datos en II.52 quedan fuera de esta lectura |

No encontré una objeción que refute estas implicaciones. El enunciado aislado de (CompararLibre) para un número fijo de argumentos no bastaría para el uso de III.101. Explicito qué partes de su demostración salvan el problema. También doy una reducción de insumos para el recorte gaussiano y otra para el piso estricto. No queda certificada aquí la cadena que lleva hasta III.100.

## 1. De la medida de contacto al equilibrio ordinario

Escribo $K\Subset I_*=(-\infty,r_*)$ y trabajo en su casco convexo algo ampliado dentro de $I_*$. Por III.57, `limite_colas.md` 7–28 y III.60, `concavidad.md` 3–7, $v\in C^1$, $c=v'(r)$ varía en un compacto de $(0,1)$, $j=v(r)\ge1$, y $v'$ y $-g'$ son inversas. En la ley ordinaria $\mu_r$, a tiempo determinista, $\eta_i=h_{i-1}-h_i$, $\mathbb E\eta_i=r$, $\mathbb E f_i=j$ para $f_i=1+\eta_i^+$. Los relojes del futuro son independientes de la entrada. El acoplamiento ordenado sólo será necesario para el módulo de $\chi$. Véanse [A] 170–224 y III.57. Las constantes serán uniformes en $K$.

En el cálculo de I.3, `contactos.md` 7–25, con $a<b$ a tiempo cero, $d\lambda$ es la ley ordinaria por conteo de aristas $(i,i+1)$ y Lebesgue en el corte $u<0$. Se evalúan las alturas ordinarias sin las dos inserciones. $I_{ab}=D_{ab}+B_{ab}/2$ por integración de una función lineal a trozos con quiebres enteros. III.90, `contactos.md` 18–38, permite retirar el pasado a lista fija y da
$$
\int B_{ab}\,d\lambda=j,\qquad
j/2\le M_d=\int I_{ab}\,d\lambda\le C,\qquad d=b-a .
$$
Para $n\le n'\le2n$, III.100, `comparacion.md` 3–18 y 59–65, acota $|M_n-M_{n'}|$ por $C_q(\log n)^{-q}$ a todo $q$. Comparo $n$ con $2^{\lceil\log_2 n\rceil}$ y sumo desde allí. La cola vale $O_q((\log n)^{1-q})$ si $q>1$. Queda fijada desde ahora
$$
\chi(r)=2M_\infty(r)/c,\qquad j/c\le\chi(r)\le 2C/\inf_K c.
$$
La igualdad con una varianza aún requiere prueba. Esta definición evita el uso de (VarLim) de I.19, incluso su mera existencia.

### 1.1. Uniformidad frente al número de argumentos

Para una prueba acotada $F$ invariante por suma común, sea $L_k$ el costo Lipschitz en la altura de la fila $k$, $S=\sum_k L_k$. Se agregan destinos con costo cero. En I.3 63–145 las áreas se calculan anclando la coordenada activa, con dos caminos $C,A$. Por III.90 18–38 la misma identidad de horizonte finito y el retiro valen antes de (CU). Conviene conservar la suma exacta de errores. Al anclar en $b$, en los tramos donde coinciden los indicadores de inactividad de $a$, la integral de la diferencia de las funciones cuesta a lo sumo $\sum_{k\ne b}L_k I_{kb}^{\circ}$. Donde difieren, el costo de usar $F(h)$ es a lo sumo $2m_i^2S$ sobre $\{X_a>0,d_b>d_a\}$, con $m_i=f_i+f_{i+1}$ en el corte. En efecto, si $r_0=d_b-d_a>0$ la diferencia integrada de los indicadores es
$$
\min(X_a,r_0)-\left|[0,X_b]\cap[(X_a-r_0)^+,X_a]\right|
   =\min(r_0,(X_a-X_b)^+)=B_{ab}.
$$
Si $r_0<0$, $X_b=0$ por Monge, y si $r_0=0$ ambos indicadores coinciden. La sustitución en la integral terminal cuesta $L_b\mathbb E f_b^2/2$. El peso integrado está acotado por III.78, `aristas.md` 139–149, y los momentos de $f_b$ por III.63, `encaje.md` 79–83. Así
$$
\left|\int B_{ab}F\,d\lambda-j\mathbb E F\right|\le C S.
\tag{1}
$$
La desaparición del extremo remoto se pide para cada lista finita por separado antes de variar $n$. Es legítimo que allí no haya tasa en el tamaño de la lista.

### 1.2. El perfil evaluado con el punto marcado

Sea $\nu_d=I_{ab}\lambda/M_d$, $Z_*=B_{ab}/(2I_{ab})\in[0,1]$ bajo esta ley. Tras trasladar $a$ a cero, tomo $n^{4/5}\le d\le C_A n$ y cualquier lista de filas en radio $C_A n$. Se incluye toda ella en $[-d^2,d^2]$ para $n$ grande. De III.100 59–65, en el dato exterior inicial $G$ a nivel $\lfloor(2/5)\log_2 d\rfloor$,
$$
\|\mathbb E_{\nu_d}(Z_*\mid G)-j/(2M_d)\|_1\le C_q(\log d)^{-q}.
\tag{2}
$$
En III.100 67–76 se omite la losa **entera** entre los cortes de la celda marcada. El nuevo perfil se calcula con el mismo anclaje en el corte inferior y queda medible en $G$. Para justificar la extensión a todas las filas a la vez se usan los siguientes márgenes.

* Por III.85 29–45 y III.92, `ramas.md` 67–74, la antigüedad está en $[d,d^{A'}]$ y la coordenada transversal en radio $d^{3/2}$ salvo $C_q(\log d)^{-q}$, con $A'>1+1/(2\theta)$. Se elige el $\epsilon$ de (ZonaLibre) menor que $1/(2\Theta)-1$ y que $1/2$. Las celdas posibles son una lista determinista de tamaño polinómico. En III.98, `datos.md` 3–17, la distancia entre cortes es $4S_C=O(d^{2/5})$.
* Bajo relojes ordinarios, para todos esos cortes y todas las filas del radio $d^2$ los conos del presente caben al corte superior en radio $d^{A'+2}$ salvo fallo de orden arbitrariamente pequeño por la cadena de Poisson. Los aumentos sin centrar entre cortes en este radio tienen norma $p$ a lo sumo $C_p d^{2/5}$ por III.79 3–10. Al pedir techo $d^{9/20}$ la pérdida por sitio es $O_p(d^{-p/20})$, suficiente para cualquier unión polinómica.
* En la transferencia de III.92 56–65, la palabra se añade entre esos cortes. El cono posterior queda igual y el aumento por sitio sólo puede crecer. Así el fallo de la celda implica un fallo ordinario en la unión sobre toda la lista tras añadir la palabra. Con $l=\lceil(\log d)^{1/3}\rceil$ y $\tau=\exp(-(\log d)^{1/3})$, la densidad cuesta $d^{o(1)}$. El término $\exp(C\log^{100}(2+l))\sqrt{\tau}$ también es menor que toda potencia inversa de $\log d$ asintóticamente. Sólo se transfiere el fallo de costo polinómico en $d$. El recorte por (ZonaLibre) ya era en ley marcada.

En el éxito, la contracción de máximos restringida a cada cono da un error $\le d^{9/20}S$ en $F$. Poner la aproximación a cero fuera de las celdas admitidas y usar (2) da
$$
|\operatorname{Cov}_{\nu_d}(Z_*,F)|
\le C_q\|F\|_\infty(\log d)^{-q}+2d^{9/20} S .
$$
La identidad $2M_d\operatorname{Cov}_{\nu_d}(Z_*,F)=\int B_{ab}F\,d\lambda-j\mathbb E_{\nu_d}F$, junto con (1), $j\ge1$ y $d^{9/20}/\sqrt n=O_A(n^{-1/20})$, prueba
$$
\left|\int I_{ab}F\,d\lambda-M_\infty\mathbb E F\right|
\le C_{A,q}(\log n)^{-q}(\|F\|_\infty+\sqrt n S).
\tag{3}
$$
Así se justifica III.101 35–42 incluso cuando el número de alturas crece. Reemplazar directamente $\nu_d$ por $\mu_r$ para pruebas arbitrarias habría dejado sin argumento este paso.

## 2. Apertura de ventanas y varianza

### 2.1. Signo y tamaño de los errores de III.101 45–84

Tomo las $m$ ventanas $A_i=(a_i,a_i+l]$ de III.101 52–58, posiciones enteras ordenadas con repeticiones en $[-(A+1)n,(A+1)n]$ y $l=\lfloor n^\delta\rfloor$. Escribo $Y(A)=\sum_A(\eta_k-r)$ y $X(A)=\sum_A(f_k-j)$. Para $G\in C_b^3(\mathbb R^m)$ invariante por constantes uso $H_e=\max\|\partial^eG\|_\infty$ y $D_G=\sum_{e=0}^3m^eH_e$. Desplazar la ventana $i$ un paso a la derecha cambia su promedio normalizado $Q_i=(l\sqrt n)^{-1}\sum_{k\in A_i}(h_k+rk)$ en $-Y(A_i+1)/(l\sqrt n)$. Así, para un segmento final $J$, con $\phi_i=\partial_iG(Q)$,
$$
cn\,\mathbb E\Delta G=
-\frac{\sqrt n}{l}\sum_{i\in J}\mathbb E[cY(A_i)\phi_i]
+O\big(D_G(\sqrt n/l+1/l)\big).
$$
Los dos bordes cuestan $O(1)$ en primera norma y $\|Y(A_i+1)\|_2\le C\sqrt l$ da el resto cuadrático, sin exigir independencia entre ventanas. Por III.90 57–81 el reemplazo de $cY$ por $X$ cuesta, después de sumar,
$$
C_\epsilon D_G(\sqrt n\,l^{\Theta-1}+l^{\Theta-1/2+\epsilon}
 +n^{-1/2}l^{\Theta-1}).
$$
Aquí $C_1\le m H_2,\ C_2\le m^2H_3$ en (ReemplazoLibre). El resultado usa la primitiva con exponente $1+\Theta$ y la segunda línea de (MezclaLibre) de III.89 3–12. La primitiva reutiliza sólo el telescopio de I.1, `varianza.md` 118–147. Cada término característico cuesta $O(l^\Theta)$ por III.83 y III.85, la compensación $O(l)$ y el bloque sobrante $O(\sqrt l)$ por III.79. La elección $\max(4/5,1/[2(1-\Theta)])<\delta<1$ y $0<\epsilon<1/2-\Theta$ es posible incluso si $\Theta$ es muy próximo a $1/2$ en ese compacto.

Para cada $u\in A_i$, en (FlujoVarios) de I.3 108–129 con III.90 31–38, hay que deshacer la constante implícita en el número de destinos de I.3 114. En el segmento entre las dos listas de alturas, cada coordenada se aparta de $h$ en a lo sumo $m_{\rm loc}$, la suma de las dos actividades del corte. Por ello el resto de área integrado cuesta a lo sumo
$$
\sum_{k\ne u}\sum_v\|\partial_{h_kh_v}\phi_i\|_\infty
              \int m_{\rm loc} I_{ku}^{\circ}\,d\lambda
\le C\sum_k\frac{m H_3}{ln}\sum_j1_{\{k\in A_j\}}
=\frac{Cm^2H_3}{n}.
$$
El extremo terminal cuesta $C mH_2/(l\sqrt n)$ por $u$. Los dos restos juntos, con el prefactor y toda la suma, cuestan $O(D_G(l^{-1}+n^{-1/2}))$. El signo de (Area) es $\operatorname{sgn}(u-k)$, y el signo menos del desplazamiento lo cambia a $\operatorname{sgn}(k-u)$. En el término principal el test $\partial_{ij}G(Q)$ tiene $S\le m H_3/\sqrt n$. Por (3) se puede reemplazar cada masa probada por $M_\infty\mathbb E\partial_{ij}G(Q)$ excepto para $|k-u|<n^{4/5}$. Esa fracción de pares es $O(n^{4/5}/l)$ por pareja de ventanas, la diagonal tiene signo cero y las demás masas son acotadas. En consecuencia
$$
cn\,\mathbb E\Delta G=M_\infty\sum_{i\in J,j\le m}s_{ij}
\mathbb E\partial_{ij}G(Q)+O_{A,q}\big(D_G(\log n)^{-q}\big)
$$
con $s_{ij}$ el promedio de $\operatorname{sgn}(k-u)$ para $u\in A_i,k\in A_j$. La constante es independiente de $m$.

### 2.2. La ley conjunta y el retorno a los momentos

En III.101 87–99 la suma en $J\times J$ es nula por antisimetría. Si el hueco que separa $J$ del resto es al menos $l$, para $i\in J$, $j\notin J$ se tiene $s_{ij}=-1$. Como $\sum_j\partial_{ij}G=0$, el operador resultante es $+\partial_J^2$. Se obtiene $M_\infty/(cn)=\chi/(2n)$, coeficiente de Taylor del promedio al sumar a **todo** $J$ una normal común de varianza $\chi/n$. El resto gaussiano es $O(D_G n^{-3/2})$. Para hueco menor se paga $O(D_G/n)$ sin suponer esa identidad de operadores.

Se parte de todos los índices en el mínimo final y se desplaza cada segmento final tantas veces como su brecha prescrita. Son $\le2(A+1)n$ pasos y a lo sumo $ml$ malos. El test en cada comparación se promedia previamente por las normales de los pasos ulteriores. Siguen valiendo la invariancia y las cotas de derivadas. El inicio común desaparece, las diferencias sucesivas son normales independientes de varianza $\chi(a_{i+1}-a_i)/n$, y al reanclar en cero se obtienen ramas independientes incluso si el cero era una posición interna. El costo es
$$
C_{A,q}D_G\big((\log n)^{-q}+ml/n\big).
$$
Son comparaciones de esperanzas, que no requieren independencia condicional de los valores de las ventanas.

Para $B_n^r(k/n)=(h_k-h_0+rk)/\sqrt n$ interpolado, III.79 3–10 y 91 dan $\|\Delta B_n^r\|_8\le C\sqrt{|x-y|}$ también por debajo de la malla. La norma del máximo de incrementos diádicos de nivel $k$ es $O_A(2^{-3k/8})$ por suma de octavos momentos. Multiplicada por $2^{k/4}$ resulta sumable, igual para el browniano. Con $L=\log(2+n)$ tomo nodos de la malla $n^{-1}\mathbb Z$ que rodeen $[-A,A]$, incluyan cero y tengan paso $\le2L^{-4p-4}$, en cantidad $m=O_A(L^{4p+4})$. Interpolar cuesta $O_A(L^{-p-1})$ y cambiar a las medias cuesta $O(m\sqrt{l/n})$ por III.79. El test de los nodos reanclados es $2$-Lipschitz en supremo. Suavizar con normales independientes de desviación $e=L^{-p-2}/m$ cuesta $O(me)$, mantiene invariancia y da $D_G\le C(1+m/e)^3$. Basta elegir $q$ mayor que $p$ más el grado de esa potencia de $L$. Esto prueba la tasa BL en cada compacto espacial fijo.

Ahora se aplica a $x\mapsto\min(x(1)^2,L^2)$ a radio uno, de norma BL $O(L^2)$, tomando exponente mayor que $p+2$. El error del recorte es $O_p(L^{-p})$ por momentos de orden $>p+2$. Por tanto
$$
n^{-1}\operatorname{Var}_{\mu_r}S_n=\mathbb E B_n^r(1)^2
      =\chi(r)+O_{K,p}(L^{-p}),\qquad S_n=h_0-h_n.
$$
Bajo acoplamiento ordenado la diferencia de los $B_n(1)$ para $r,s$ tiene primera norma $\le2\sqrt n|r-s|$, cuarta norma acotada y segunda norma $\le C(\sqrt n|r-s|)^{1/3}$. Cauchy–Schwarz da la misma cota para la diferencia de varianzas normalizadas. Con $n=\lceil1/|r-s|\rceil$ resulta el módulo de III.101 24–25. Esto completa (IB) en $C_{\rm loc}$ para pendientes convergentes, con uniformidad en compactos de pendientes para la distancia BL de cada ventana. No se ha supuesto regularidad alguna de $M_n$ como función de $r$.


## 3. Curvatura por diferencias relativas

### 3.1. Un solo tiempo para los precios vecinos

III.102 19–36 fija $B=\sqrt n$, $H=1/B$, $w_H=v'(r+H)-v'(r-H)$, $t=n/w_H$ y $m=\lfloor ct\rfloor$. Para $|z|\le1$ sea $r_z=r+Hz$. Escribo $A_i=(H_{0,t}(i,m)+r(m-i)-tv(r))/B$, con $-\infty$ sin acceso. Si la entrada de pendiente $r_z$ se ancla en cero, el máximo
$$
X(z)=\max_i\{A_i+B_n^{r_z}(i/n)-zi/n\}
     =(h_m^{r_z}(t)+r m-t v(r))/B
$$
da, al usar $\mathbb E h_m^{r_z}(t)=tv(r_z)-r_zm$,
$$
Q(z)=\frac{v(r_z)-v(r)-cHz}{H w_H}
=\mathbb E X(z)+z(m-ct)/n .
\tag{4}
$$
El signo del redondeo se obtiene de $tH/B=1/w_H$. Por integración de $v'-c$, $0\le Q(z)\le1$. La distancia $|m-tv'(r_z)|\le1+t w_H=1+n$ no requiere linealidad de $w_H$.

Conviene aclarar el radio en (EscalaPropia) de III.83, `inmovilidad.md` 20–29. Allí el centro permitido difiere de la pendiente en a lo sumo un cuarto del paso. Aquí se toma como centro la propia $r_z$ y como paso $1/B_t(r_z)$. Por III.85, `escalas.md` 7–45, $B_t(r_z)\asymp B$ y $R_t(r_z)\asymp n$. La altura centrada al destino característico de $r_z$ tiene norma $p$ a lo sumo $C_p B$ por III.80, `franja.md` 3–9, y III.83. Llevarla a $m$ cuesta $O_p(\sqrt n)$ en la misma norma por III.79. De (4) se sigue $\sup_{|z|\le1}\|X(z)\|_p\le C_p$. Para $L=\lceil\log(2+n)\rceil$, el máximo se logra en $|i|\le nL$ salvo probabilidad $C_q L^{-q}$ a todo $q$, aplicando el confinamiento de III.85 63 a radio una fracción constante de $L$ en sus propias unidades. Cada $z$ es determinista para esta estimación, con constantes uniformes. Sólo se toma el supremo sobre las esperanzas.

### 3.2. Sustitución de la entrada y reducción de insumos

En III.102 38–55, $F(U)=\max(-L,\max_{|i|\le nL}\{A_i+U(i/n)\})$. El piso es necesario si la lista de accesos está vacía. El error al recortar en (4) se domina por $(|X(z)|+L)$ si falla el confinamiento o si $X(z)<-L$, y vale cero en el resto. Cauchy–Schwarz con $q$ grande y los momentos ya probados dan $O_p(L^{-p})$ en media para cada $p$.

**Se puede omitir la apelación a III.87 3–14 en este paso.** Dado el futuro $\mathcal F_+$, cada candidato en $X(0)$ tiene media condicional $A_i$ si hay acceso. Por la media cero del perfil,
$$
\left(\sup_i A_i\right)^+\le \mathbb E[X(0)^+\mid\mathcal F_+].
$$
Esto también acota por Jensen todos los momentos positivos necesarios para la integrabilidad de $F$. El supremo se toma sobre índices numerables y $i=m$ es viable. En el original (ExcesoTotal) es aplicable por su versión de celda de llegada.

Con el futuro fijado, la diferencia $F(\sqrt L\,U(\cdot/L)-z\,\cdot)-F(-z\,\cdot)$ es $\sqrt L$-Lipschitz en $[-1,1]$, acotada en módulo por $\sqrt L\|U\|_\infty$. Truncarla en $\pm L^2$ cuesta en esperanza $O_p(L^{-p})$ por los momentos de los supremos de III.79 y del browniano. Como $L$ es entero, $B_n^{r_z}(y)=\sqrt L\,B_{nL}^{r_z}(y/L)$ incluso entre nodos. Para la prueba truncada III.101 cuesta $O_q(L^2(\log(nL))^{-q})$ condicionalmente, gracias a independencia del futuro. Al reemplazar $\sqrt{\chi(r_z)}$ por $\sqrt{\chi(r)}$ se paga $C\sqrt L\,|\chi(r_z)-\chi(r)|$. Es menor que toda potencia inversa de $L$ por el piso uniforme y el módulo de III.101, pues $|r_z-r|\le n^{-1/2}$. Con $Z=\sqrt{\chi(r)}\mathcal B$ independiente de la semilla y $f(z)=\mathbb E F(Z-z\,\cdot)$ obtenemos
$$
\sup_{|z|\le1}|Q(z)-f(z)|\le C_p L^{-p}.
\tag{5}
$$
El único paso de I.22, `curvatura.md` 62–66, reutilizado aquí es la sustitución de la entrada a radio fijo. Se prescinde de la duración $n^{3/2}$, el recorte por (PresionFinal) y el control absoluto de la tercera derivada de aquel capítulo.

### 3.3. Segunda derivada como mezcla positiva

En III.102 57–83, $N=(Z(L)-Z(-L))/(2L)$ tiene varianza $\chi(r)/(2L)=1/V$. Para $y<0$ la covarianza de $Z(y)$ con $Z(-L)$ es $-\chi y$, y con $Z(L)$ es cero. Para $y>0$ se invierten las ramas y resulta en ambos casos $\operatorname{Cov}(Z(y),N)=y/V$. Por gaussianidad $Z_0(y)=Z(y)-yN$ es independiente de $N$ en toda la lista. También lo es el par de $Z_0$ con la semilla. En particular $f=\phi*G_V$ con
$$
\phi(u)=\mathbb E F(Z_0-u\,\cdot),\qquad
G_V(u)=\sqrt{V/(2\pi)}\exp(-Vu^2/2).
$$
El piso de $F$ es una opción afín de pendiente cero. Por tanto $\phi$ es convexa y $L$-Lipschitz en toda la recta y $\mu=\phi''$ en distribuciones es positiva de masa $\le2L$. El crecimiento lineal permite dos integraciones por partes contra la gaussiana y da $f''(z)=\int G_V(z-u)\,\mu(du)$.

Para $|z|\le z_0\le L^{-2}$ y $|u|\le L$, el logaritmo del cociente de núcleos vale $Vuz-Vz^2/2$, de módulo $\le C L^2 z_0$ ya que $V\asymp L$. Fuera de ese radio cada integral vale a lo sumo $C L^{3/2}\exp(-dL^3)$. Integrar la comparación con medida positiva da
$$
|f''(z)-f''(0)|\le C L^2 z_0 f''(0)+C e^{-d'L^3}.
\tag{6}
$$
Este cálculo admite masa nula o concentrada muy lejos de cero y todavía no divide por $f''(0)$.

### 3.4. Comparación en la misma escala y suma

Para $D_h^2v(r)=(v(r+h)+v(r-h)-2v(r))/h^2$, el numerador es $\int_0^h w_u(r)\,du$. En $[h/2,h]$, $w_u\ge C^{-1}2^{-\beta}w_h$ por III.85 7–13. En consecuencia
$$
A_z=D_z^2 Q(0)=\frac{H}{w_H}D_{Hz}^2 v(r)
 \asymp\frac{w_{Hz}}{z w_H}\ge d z^{\beta-1}\quad(0<z\le1).
\tag{7}
$$
La prueba usa el **mayorante** $w_H/w_h\le C(H/h)^\beta$ para los dos pisos. $w_h\asymp h$ aún sería una hipótesis circular.

Fijado $a>0$ tomamos $\ell=\log(1/h)$, $M>a+3$, $n=\lfloor h^{-2}\ell^{-2M}\rfloor$. Para $h\downarrow0$, $L\asymp\ell$, $z_0=h/H\asymp\ell^{-M}\le L^{-2}$. La representación triangular $D_z^2 f(0)=\int_{-1}^1(1-|u|)f''(zu)\,du$ y (5)–(6) dan, con $b=f''(0)$ y $z\in[z_0/2,z_0]$,
$$
|A_z-b|\le 4C_p L^{-p}z^{-2}+C e^{-d'L^3}+C L^2 z_0 b.
$$
Dividir sólo los dos primeros términos por (7) cuesta a lo sumo
$$
C_p \ell^{-p+M(\beta+1)}
+C\ell^{M(\beta-1)}e^{-d''\ell^3}.
$$
Con $p>M(\beta+1)+a+1$ resulta $|A_z-b|\le\epsilon(A_z+b)$, $\epsilon=C_a\ell^{-a}<1/2$. Esto **implica** $b>0$ y encierra $A_z/b$ entre $(1-\epsilon)/(1+\epsilon)$ y su inversa. El mismo $b$, con un mismo $n,t,m,r$, sirve para todo el intervalo. Al cancelar $H/w_H$,
$$
\sup_{r\in K,\ h/2\le s\le h}
 |\log D_s^2v(r)-\log D_h^2v(r)|\le C_{K,a}\ell^{-a}.
\tag{8}
$$
Intenté refutarlo con $v(x)=c_0x+|x|^{2+\gamma}$ cerca de cero, $0<c_0<1$, $\gamma>0$. Allí $dv'$ es duplicante, $D_h^2v(0)=2h^\gamma$ y las diferencias **aditivas** en pasos comparables incluso decaen como potencia. Pero la diferencia de logaritmos en pasos $h,h/2$ es $\gamma\log2$. La exclusión de este ejemplo usa (5) con precisión arbitraria y (6) simultáneamente. Se aprecia por qué la mera convergencia uniforme aditiva habría dejado abierta la positividad.

Para un $h_*$ fijo bastante pequeño, $D_{h_*}^2v$ es continuo y estrictamente positivo en $K$ por (7) o por III.60. Su logaritmo es acotado. En los pasos $h_*2^{-j}$ la cola de (8) es $O((1+j)^{1-a})$ para $a>1$, y (8) también cubre cada paso intermedio. Por convergencia uniforme el límite logarítmico es real y continuo en cada compacto. Al exponenciar se obtiene una función $\lambda$ positiva con mínimo positivo y máximo finito en $K$, con error $O_p(\ell^{-p})$ para $a>p+1$. Para $\psi\in C_c^\infty(I_*)$ se tiene $\int\psi D_h^2 v=\int v D_h^2\psi\to\int v\psi''$. Por tanto $v''=\lambda$ en distribuciones y, restando una doble primitiva de $\lambda$, queda una función afín en cada intervalo. Así $v\in C^2$ clásicamente. Ahora $|(D_h^2v)'|\le2\sup_{K'}\lambda/h$ en una ampliación compacta. Con $h=\sqrt{|r-s|}$ resulta el módulo anunciado, y la inversión de $v'$ da $g''(c)=-1/v''(r)$.

## 4. Aplicaciones y límites del dictamen

### 4.1. Un piso estricto aun antes de recuperar (CU)

III.103 5–11 se sigue integrando $v''$ en el casco convexo y usando [I] 54–61 para (CU). En [I] 1538–1554 y 2140–2150 la ley del vacío es la ordinaria, con relojes comunes. III.79 73–81 da (ObjetivoLibre) y III.88, `bernstein.md` 105–112, incluso su versión exponencial sin invocar la equivalencia (Vacio).

Para la última frase de III.103 11 se puede evitar el rodeo por las hipótesis de I.21, `estricta.md` 9–29 y 69–79. En la ley ordinaria con desempate inferior, por III.92 45–53 los dos destinos $0,n$ comparten antepasado con probabilidad tendiente a uno al abrir el horizonte para cada $n$. Hay una sola separación, por consistencia. Mecke en el reloj $i+1$ da masa uno para el evento $E$ de que la marca añadida en $(i+1,u)$ sea la separación. A horizonte finito basta condicionar en el conteo de marcas y usar $k\mathbb P(N=k)=|J|\mathbb P(N=k-1)$ en un intervalo temporal $J$, con marcas uniformes condicionales. Se suma en las filas, luego se abre el horizonte por monotonía.

Por I.14, `inversa.md` 5–22, al anclar $h_i=0$, las desigualdades de precios futuros $P,Q$ son $h_{i+1}\le0$, $P_i\ge1+P_{i+1}$, $Q_i\le Q_{i+1}$ y $h_k+P_k\le P_i$, $h_k+Q_k\le1+Q_{i+1}$. Para $Q$ el empate con $i$ habría elegido $i$, y se usa integralidad. En particular $E$ exige la arista estricta y déficit $\le1$ de III.78 7–22. Por III.77, `testigos.md` 7–28, con $z=1$, duración uno y antigüedad cero, se puede imponer $|h_k|\le C$ en $i-3,\dots,i+1$ y la caja vacía de I.21 15–21 con costo $\le C_K(e^{-d C/3}+\sqrt{12\tau})$. Se usa unión sobre cuatro gradientes y la cota condicional de algún reloj en las seis filas durante $2\tau<1$. Así queda masa al menos $1/2$, uniforme en $n$.

Recalculé I.21 31–67. En lugar de la caja vacía se prescribe $R=3C+10$ veces la fila $i-2$ antes de $u-\tau$, luego $L+1$ veces $i+1$ y $L$ veces $i$, $L=R+3C+10$. La prueba del contacto en $(i-1,u-\tau)$ compara los órdenes de las dos inserciones. Con $H=R+1+\max(h_{i-3},h_{i-2})$, $B_0=1+\max(h_{i-1},0)$, $h=H-B_0\ge3$, en las filas $(i,i+1)$ los resultados al tiempo $u$ con la sola prueba en $i$, las dos en orden $i,i-1$ y las dos en orden $i-1,i$ son
$$
L+(B_0,B_0+1),\qquad L+(H,B_0+1),\qquad L+(H+1,H+2),
$$
donde $L$ se suma a ambas coordenadas. Las otras filas subieron menos de $L$ y se aplican las desigualdades de precios. Resulta $X_a=h$, $d_a=1$, $X_b=(h-1+Q_i-Q_{i+1})^+\le h-1$ y $d_b=h+1-X_b$, también con $Q_i=-\infty$. Por tanto $D_{ab}=\sum_{z=X_b}^{h-1}z\ge1$. Las filas de guarda impiden que los cambios alcancen el exterior durante la palabra. Condicionalmente en el exterior la razón de probabilidades de esa palabra y del vacío es $\gamma_K=\tau^{R+2L+1}/(R!(2L+1)!)$. El orden de las letras está prescrito. El cambio $(i,u)\mapsto(i-1,u-\tau)$ preserva la medida sobre su imagen. De aquí $\int D_{0,n}\,d\lambda\ge\gamma_K/2$ y $c\chi=2M_\infty\ge j+\gamma_K$. Se puede omitir la última apelación a (VarEntera) y (VarLim) de I.21.

### 4.2. Coeficientes y semilla

En III.103 15–36 la hipótesis (CS) de [E] 1355–1359 se obtiene por doble integración, (BE) de [E] 1361–1366 por III.88 3–10 con ambos signos. Para (UC) de [E] 1368–1375 basta el extremo derecho de (PresionPropia) de III.91, `derecha.md` 80–95, porque $w_b\le2b\sup_{K'}v''$ tras III.102. Concatenar bloques de una duración fija empezando por el ganador de la losa posterior y luego tomar el límite da la versión a tiempo finito con constante aditiva cero. Para (IB) de [E] 1377–1385 el perfil interpolado en malla $b^2$ es $b\sqrt n\,B_n^r(y/(nb^2))$, $n=\lfloor b^{-2}\rfloor$. El módulo diádico de §2 controla el cambio de argumento y también el redondeo si se usan escalones. La variación de la pendiente es admisible en cada compacto.

Dado (Prom) **uniforme** en $r,\theta$ de I.23, `coeficiente.md` 38–44 y 214–222, se promedia el desarrollo de $v(r+b(\theta+\chi y))$ para $|y|\le1/2$. La media de $y$ es cero y la de $y^2$ es $1/12$. Tras restar $bv(r)+b^2 c\theta$ y dividir por $b^3$, queda $v''(r)(\theta^2+\chi(r)^2/12)/2+o(1)$. En $\theta=0$ se obtiene $\chi^2v''/24$. Por (Dual) de I.23 18–24 y [A] 1229–1273 se minimiza en toda la recta. La convexidad y el piso en $\pm U$ dado por $\inf_{K'}v''\,U^2/2$ mayor que el techo en cero confinan el mínimo con un $U$ fijo antes de tomar el límite. Luego la misma constante vale para la presión puntual con $e^{b(-\infty)}=0$. La verificación de hipótesis de [E] por sí sola sólo daría el teorema de esa nota con la uniformidad allí declarada en $\theta$. La versión móvil usa el argumento adicional de I.23.

En III.103 38–53 las identidades $\chi\tau/\sigma^2=2$, $\tau^2/(2\sigma v'')=1$ y $\sigma^3/12=\chi^2v''/24$ concuerdan. La presión asintótica exacta no es necesaria para calcular la marginal a partir de (Paisaje). Concedido II.31, `paisaje/osbd.md` 3–33, en $x=y=s=0,t=1$ y $c=(k-1)/T$ se tiene $i=0,j=k-1$ exactamente y $rj-Tv(r)=-Tg(c)$. Por [A] 79 el fallo es $\mathbb P(\operatorname{Pois}(T)<k-1)$, exponencialmente pequeño uniformemente en todo compacto de direcciones interiores. Por tanto valen el piso cero para $H^+$ y el condicionamiento a acceso para esta marginal. El reemplazo de las interpolaciones por valores crudos a nivel de campo requiere la aproximación uniforme en probabilidad de II.31 29–31. La estimación puntual de acceso por sí sola no justifica esa sustitución simultánea.

La ley de $\mathcal L(0,0;0,1)$ se lee directamente en [Dauvergne, Ortmann y Virág, definición 10.1(I) y observación 1.1(6)](https://arxiv.org/pdf/1812.00309), que dan respectivamente la hoja de Airy de escala uno y su marginal GUE en $(0,0)$. [Matetski, Quastel y Remenik, ecuación (4.14)](https://arxiv.org/pdf/1701.00018) fija además la convención de la parábola para la cuña puntual citada en II.32, `paisaje/consecuencias.md` 3–25. Ninguna de estas referencias identifica por sí sola el campo de OSBD. La alusión a II.52, `paisaje/transicion.md` 3–27 y 60 ss., requiere distinguir regímenes del perfil plano.

## 5. Reenvíos que importan para esta lectura

| Lugar | Uso efectivo y sustituciones |
|---|---|
| III.101 33–42 | I.20, `tasa.md` 13–31, e I.18, `comparacion.md` 161–190, aportan el argumento de listas y covarianza. Se sustituyen (VarLim), (Comparar), (RangoMarca), (Palabra) por la suma de §1, III.100 59–76 y III.92 56–74. En I.9, `palabra_marcada.md` 15–31, se conserva la implicación geométrica de añadir la palabra, antecedente en `avances/prediccion_bit.md` 654–673. |
| III.101 45–99 | Se reutilizan I.20 33–120 y el área de I.3 63–145 con el conteo por coordenada. En vez de (EspP), (Transporte) y la primitiva de I.1 bajo (CU) se usan III.79 y III.90. El cálculo a horizonte finito de `avances/prueba_objetivo.md` 172–194 es Mecke para el cruce de una marca. La cola combinatoria de 448–455 aparece ya en III.78 149. No se importan los límites remotos del Objetivo 1. [Gu, Quastel y Xian](https://arxiv.org/pdf/2611.33444) en I.3 3 es inspiración en otro modelo. |
| III.102 | De I.22 62–66 sólo se usa el cambio de perfil condicionado en los relojes, explicado en §3.2. No se usa I.19 ni el coeficiente de I.23. |
| III.103 §1 | I.21 13 y 21 remite a I.8, al Objetivo 1 §22 y `avances/prueba_objetivo.md` 647–668 y 967–994. III.92, III.77 y III.78 los reemplazan en §4.1. I.14 5–22 es álgebra a entrada entera fija. |
| III.103 §2 | La vía original de I.23 26–36 por Objetivo 1 §84, `avances/prueba_objetivo.md` 1187–1199, y [F] 683–693 no se necesita para verificar las entradas a su §2. III.88 y III.91 las proporcionan. [E] §10 identifica el criterio, [A] §§2 y 11.3 la dualidad. |
| III.103 §3 | II.31 remite para la interpolación a I.2, `consecuencias.md` 34–41, [G] 2650–2751 y [F] (Pu) 196. En (EscL) basta $B=T^{1/3}$ con el mayorante ya obtenido para $\Delta$. La prueba de identificación de II.31 se mantiene como insumo separado. |

De [A]–[I] quedan como referencias directas o explícitas al salir de los capítulos concedidos [A], [E], [F], [G] e [I] en los sentidos indicados. No se necesita una nueva aplicación de [B], [C], [D], [H], [A] §5 ni de la recíproca de [I] (Vacio) para III.101–102. Esto no audita las dependencias internas de III.53–100 ni de la identificación o de (Prom). Las tres fuentes web mencionadas se consultaron en sus PDF el 14 de diciembre de 2026.

## 6. Versiones consultadas

Se cotejaron las huellas de los 44 archivos indicados. Figuran las fechas locales de modificación y los SHA-256 de los originales. Las rutas de la tabla parten de la raíz de densidad fija.

| Archivo | Fecha local | SHA-256 |
|---|---|---|
| `MAPA.md` | 2026-12-12 18:40:56 -0300 | `1fa96e0c24b64f4d9ff51b68b0521a61897c7c7600a08e96483199559fe50905` |
| `notas/A/OSBD_integrabilidad_bulk.md` | 2026-12-12 18:36:08 -0300 | `0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197` |
| `notas/E/OSBD_limite_singular.md` | 2026-12-12 18:36:08 -0300 | `4ca3ab3cba04105914b4d2846bbec112d28b2ccf34dc0d623fdaabf14187848e` |
| `notas/F/OSBD_Bernstein_apertura.md` | 2026-12-12 18:36:08 -0300 | `f9f0033dcfd40ca4e2480600b81e59afe80a9ef5c6e2cd7884f4a2cb77160ecb` |
| `notas/G/OSBD_RepQ_mejora_polinomica.md` | 2026-12-12 18:36:08 -0300 | `4c3522746b7ad563c730bf0e3bb303b169d20a1a81d6444fb2e99cd5bd708079` |
| `notas/I/OSBD_varias_lineas.md` | 2026-12-12 18:36:08 -0300 | `24dc17c62c30bcaa47017d0d31f9ed21138b93e5e0d47743a8d171ed42de4b70` |
| `avances/prueba_objetivo.md` | 2026-12-13 16:11:21 -0300 | `7aee037f6303ef625d33f477aef0583e097a15064e3c36035fb7d0b648c66991` |
| `avances/prediccion_bit.md` | 2026-12-13 16:08:41 -0300 | `ae9b6d301cbbb3ebb554625940809be373de2e1413edcc8da52d9edd04171587` |
| `avances/objetivo_2/manuscrito_equilibrio.md` | 2026-12-13 21:15:04 -0300 | `2e10e3e000ea06dfbbd84f6004c7f8ead76f64eb476fc7dcba08e04548a8fe08` |
| `avances/objetivo_2/manuscrito_forma.md` | 2026-12-13 23:42:17 -0300 | `1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25` |
| `avances/objetivo_2/varianza.md` | 2026-12-13 16:41:47 -0300 | `58c822c68ea19fe469ca784dbf17554ddb04b48bc911ccc5740b5b271f16bead` |
| `avances/objetivo_2/consecuencias.md` | 2026-12-13 16:45:56 -0300 | `e446e9b6bb401f6b9555982e3757732d98c35f52c349a19e4e38155991ef64da` |
| `avances/objetivo_2/contactos.md` | 2026-12-13 17:13:15 -0300 | `c276975949f18464f802f0ef25b7f60dabb817973ef171552666779e276a03ef` |
| `avances/objetivo_2/palabra_marcada.md` | 2026-12-13 18:14:55 -0300 | `af3225e8304f70d6c41e2135546529ac3f1c36e9e7112617f5e98d95a18007b4` |
| `avances/objetivo_2/inversa.md` | 2026-12-13 18:35:44 -0300 | `f986a7d9d3040a0a5af5d4c240d511e69f9d533ec599e9b72ed8d5cc21f9f67a` |
| `avances/objetivo_2/comparacion.md` | 2026-12-13 21:14:46 -0300 | `71c91f66dd9764711b9548851893b18782a3fb1e150501ee3291a6933839c866` |
| `avances/objetivo_2/browniano.md` | 2026-12-13 21:10:03 -0300 | `3cb7f390c5d9f2dedd17420553a305a978d9fe22592f8773484789ccb7497aa0` |
| `avances/objetivo_2/tasa.md` | 2026-12-13 18:54:20 -0300 | `b3ac47a03679aea5828bd30ac590299597c2117776cc2cfbc630349a2ff5e1ce` |
| `avances/objetivo_2/estricta.md` | 2026-12-13 19:10:18 -0300 | `a628c4f0516250670ff92f48e061e1f7d6b5b76bb168b08629170c4018395df4` |
| `avances/objetivo_2/curvatura.md` | 2026-12-13 21:08:04 -0300 | `a3ad1e510175ad815cac2f95692ded1a0c87db4b33b9cf3826af0232aee40e6a` |
| `avances/objetivo_2/coeficiente.md` | 2026-12-13 19:03:44 -0300 | `3903108a253703b4ca21a4501f26f4431192377c2934869818e2c95e3718b222` |
| `avances/objetivo_2/paisaje/osbd.md` | 2026-12-13 19:39:59 -0300 | `92861a41734da09948beb118d640d1a336ac294f84bd6d05f0b85a6458c01789` |
| `avances/objetivo_2/paisaje/consecuencias.md` | 2026-12-13 21:14:46 -0300 | `75e925175f94d20005dd43ad8160bb9174692acdfb6a5b15545bde225f2922f3` |
| `avances/objetivo_2/paisaje/transicion.md` | 2026-12-13 20:59:37 -0300 | `64851188be659d32b379400802ce77146f072261fe64c08258744ce3a710c31e` |
| `avances/objetivo_2/forma/limite_colas.md` | 2026-12-13 21:30:53 -0300 | `e0074de208a575f187541ca9c281b07faec482e9d14d45867b2c9268817abcbb` |
| `avances/objetivo_2/forma/concavidad.md` | 2026-12-13 21:35:25 -0300 | `7b5e62a65e7d22d60dff61b10090cb2f044010bd18132c456eb951b4440e53fa` |
| `avances/objetivo_2/forma/encaje.md` | 2026-12-13 21:46:53 -0300 | `4bc97e36d6e365bb1bf5bb04a7de0496d63acd34a09d672db325e6b142075ed9` |
| `avances/objetivo_2/forma/testigos.md` | 2026-12-13 22:33:09 -0300 | `b446e9e3d39d2012491280be639caa6d2f20b9c3c616066a11960cbba2efc035` |
| `avances/objetivo_2/forma/aristas.md` | 2026-12-13 23:32:23 -0300 | `383984825e5ca43d3e5ca4da5d3762e22b114afa64cd098cc52a5dd89a4aecfd` |
| `avances/objetivo_2/forma/difusivo.md` | 2026-12-13 22:41:07 -0300 | `028a437bd4957c861413b60c2eaac9fac04aceb9a63b2465d9a9bf82b46c0bff` |
| `avances/objetivo_2/forma/franja.md` | 2026-12-13 22:39:32 -0300 | `6fa9b74269415414efc0118a44d5b53937cad982ddca3f582312f97d89df32ee` |
| `avances/objetivo_2/forma/inmovilidad.md` | 2026-12-13 22:51:55 -0300 | `d9eb4e8520842e303bfc252b1388734eafbe1e9fe75d877deb9e0e3e0d0aee14` |
| `avances/objetivo_2/forma/escalas.md` | 2026-12-13 22:55:34 -0300 | `f3f338a66790d4be63cc30ea566f0068fe909527ae7b410b98ca7f784c8aa356` |
| `avances/objetivo_2/forma/premio_superior.md` | 2026-12-13 23:32:23 -0300 | `e7eca20501f64d39d60d8b25d2adcf79202d1ad70f765077ac6c7db8fd9ecd9b` |
| `avances/objetivo_2/forma/bernstein.md` | 2026-12-13 23:40:06 -0300 | `16cecc16e81c0d035cce3884f475e154b74d306c99b8ace4cd2235aab3646ba6` |
| `avances/objetivo_2/forma/mezcla.md` | 2026-12-13 23:01:10 -0300 | `77e5c985894014df7da86d0a8b330e031b075978bf389a7f05cae547d3aa6e74` |
| `avances/objetivo_2/forma/contactos.md` | 2026-12-13 23:05:29 -0300 | `e6c88bf2828441a9333095afe8407c50adb503435c9761bcdb6daf315d0506ca` |
| `avances/objetivo_2/forma/derecha.md` | 2026-12-13 23:06:55 -0300 | `7852e109a0713973ef3368d3710199cd2c4ec17db7795a31a776f1bb36cf2413` |
| `avances/objetivo_2/forma/ramas.md` | 2026-12-13 23:11:15 -0300 | `de201c171f1935e4ff0f5ea01648ca61c6d51deac0ea758dd39324b548cff1cc` |
| `avances/objetivo_2/forma/datos.md` | 2026-12-13 23:18:14 -0300 | `65c9dce21ba3c3c408cc331a5bda09c38c0f8649fefaadab363462e49cf644f8` |
| `avances/objetivo_2/forma/comparacion.md` | 2026-12-13 23:23:29 -0300 | `0ef91ae336d78161ce57132a31b0f0ca0580d2c19e9633b40ce7e85134f1f061` |
| `avances/objetivo_2/forma/browniano.md` | 2026-12-13 23:32:23 -0300 | `344ed0f16f3154e187ba072526a048b940792a816bf4791feeb130a16e19d938` |
| `avances/objetivo_2/forma/curvatura.md` | 2026-12-13 23:24:27 -0300 | `f7f9ac3e17f6d61c5be8480ff657fe8035b879c54885b2560581c6f06ca13349` |
| `avances/objetivo_2/forma/aplicacion.md` | 2026-12-13 23:30:06 -0300 | `c70b74bfc9a3b6aadc5f674c4184d14bedd9a37948e8de3715cb05085b3dc111` |
