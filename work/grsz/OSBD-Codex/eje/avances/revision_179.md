# Revisión adversarial de [179] · Umbral casi seguro para la altura

**13 de diciembre de 2026. Dictamen favorable.** Revisé [179](179_umbral_casi_seguro_para_la_altura.md), versión 9197ea625500, tomando como entrada [178](178_energia_de_los_cortes_y_aproximacion_exterior.md), versión bb5b57d141af, §1. Verifiqué el uso de la fracción de errores, la independencia, el orden de constantes, la selección de los datos y la necesidad a partir de [175, §1]. No detecté una brecha en la deducción de (1)–(2).

## 1. Dos usos diferentes de la fracción de errores

Fijemos primero el origen entero, $n,K,I_0$ y una clase $\mathcal J$ módulo $S=\lceil K^{2/3}\rceil$, todos deterministas. Sus índices están separados por al menos $K^{2/3}$ como requieren [177, §1] y [178, §1]. Sean
$$
 H=\frac1J\sum_{k\in\mathcal J}\mathbf1_{\{|X_k-A_k|>\xi\}},
 \qquad p_{n,J}=2e^{-cJ}+C_{A'}n^{-A'} .
$$
Por [178, (3)] vale $\Pr(H>\xi)\le p_{n,J}$ y, dado que $0\le H\le1$, también $\mathbb EH\le\xi+p_{n,J}$. La segunda desigualdad es la de [179, (3)]. Ninguna exige que los índices acertados sean deterministas o que el error de cada dirección por separado tenga probabilidad a lo sumo $\xi$.

Denoto por $F_X,F_A$ las funciones de distribución empíricas de las dos listas en la clase y pongo $G=\mathbb E F_A$. Las variables se toman con las convenciones finitas de [170, (1)] y [178, (2)]. Para todo $z$, en cada realización,
$$
 \begin{split}
 F_X(z-\xi)-H&\le F_A(z)\le F_X(z+\xi)+H,\\
 F_A(z-\xi)-H&\le F_X(z)\le F_A(z+\xi)+H .
 \end{split}
$$
Esto incluye átomos y errores exactamente iguales a $\xi$. En la primera línea se toma esperanza. La cota marginal de [171, (4)] con $\gamma_1=1/4$ da
$$
 \|\mathbb E F_X-F_2\|_\infty\le C(\ell^{-1/4}+K^{-2/3}).
$$
Su demostración por [75, (1)] y [170, (4)] con perfil fijo es puntual y se aplica aunque $L/(K^{2/3}\Lambda^2)<1$. Usando $C_F=\operatorname{Lip}(F_2)$ de [63, (1)] en la hoja a un punto se obtiene
$$
 \|G-F_2\|_\infty\le(1+C_F)\xi+p_{n,J}
                       +C(\ell^{-1/4}+K^{-2/3}).
$$
Se verifica así [179, (4)]. En la segunda línea del encaje, al regresar a $F_X$, se requiere la cota aleatoria $H\le\xi$. La esperanza sola no daría allí el fallo exponencial por clase.

## 2. Independencia y concentración antes de la selección

En cada fila común $r>p>\delta K/2$ las posiciones centrales de [178, (1)] distan al menos $\delta\ell |k-k'|/8$. La suma de los radios es
$$
 R(w_k+w_{k'})=2Rn(k^{-1/3}+{k'}^{-1/3})\le4R\ell K^{2/3}.
$$
Al dividir los **rangos** de la clase módulo un entero $m_*>32R/\delta$, dos índices de una misma subclase están separados por al menos $m_*S$. Las restricciones son disjuntas. El supremo en [178, (2)] sólo usa esas restricciones, incluidos sus extremos factibles y la regla de sustitución en inviabilidad. Se tiene independencia mutua de los $A_k$ dentro de cada subclase en la ley original sin condicionar en $H$.

Si $J\ge2m_*$ cada subclase tiene $h\ge J/(2m_*)$ índices. Para un umbral determinista, se centra cada indicador por su propia probabilidad. En [171, (5)] sirven $M=v=1$ y $x=c_0\xi^2 h$ con $c_0>0$ absoluto suficientemente pequeño. Ponderando por $h/J$ se obtiene
$$
 \Pr\{|F_A(z)-G(z)|>\xi\}\le2m_*\exp(-c_0\xi^2J/(2m_*)).
$$
No se exige una misma media entre subclases ni independencia entre ellas.

Para $n,J$ grandes, $p_{n,J}+C(\ell^{-1/4}+K^{-2/3})\le\xi$ uniformemente. En una malla de cuantiles de $F_2$ de paso en masa a lo sumo $\xi$ resulta $|F_A-F_2|\le(3+C_F)\xi$ salvo fallo $C'e^{-c'J}$. El término $p_{n,J}$ en el sesgo ya es determinista. La monotonía, incluidos ambos extremos infinitos, da $\|F_A-F_2\|_\infty\le(4+C_F)\xi$ sin exigir continuidad de $G$. Al intersectar con $H\le\xi$ el costo adicional en distancia es $(1+C_F)\xi$ y el costo adicional en probabilidad es $p_{n,J}$. Queda el tope $(5+2C_F)\xi$ para la clase original.

## 3. Orden de constantes y datos continuos

Para evitar el doble uso de $P$ en [179, §3], escribo $P_0$ para el grado de la ventana de orígenes de [170, §1] y $P_1$ para el de la unión. Basta $P_1>2P_0+11b/3$ pues hay $O(n^{2P_0})$ orígenes enteros, $O(n^b)$ opciones de $K$, $O(n^{2b})$ intervalos y $O(n^{2b/3})$ residuos por intervalo. Esta cuenta abarca todas las longitudes antes de fijar $C$.

Se fija $\xi$ como en [179, §3], luego $A'>A+P_1+1$, después $\delta,R,c$ de [178] y finalmente $m_*$ y el exponente $c''$ del fallo combinado por clase. Bajo la hipótesis de (1), para $n$ grande,
$$
 J\ge\lfloor L/S\rfloor\ge L/(2S)\ge(C/4)\Lambda .
$$
Se puede elegir ahora $C$ con $c''C/4>A+P_1+1$, y luego tomar $n$ suficiente para $J\ge2m_*$ y para todos los requisitos del sesgo. Las constantes de [178] ya no cambian.

A umbral fijo las diferencias con signo se promedian con pesos $J/L$. La distancia de Kolmogorov del intervalo se acota por el promedio de las distancias. Por [170, (4)] con finitud, el paso a las alturas $X_k'$ de [171, §1] cuesta en cada valor a lo sumo
$$
 C_{A'}\Lambda/s_k=O_{A'}(\Lambda n^{-1/2+b/6})<\xi .
$$
Se mantienen sus propios centros $kg(T/k)$ y divisores $\sqrt T\,k^{-1/6}$. El último encaje agrega sólo $C_F\xi$ en distancia, de modo que $(6+3C_F)\xi$ tiene margen. Las comparaciones son simultáneas para los tiempos y orígenes reales permitidos, los perfiles y los dos redondeos. Basta intersectar el evento de [170, (4)] con los de los datos discretos. Se pueden escoger los datos después de ver los relojes, conservando el origen común dentro de cada muestra.

## 4. Necesidad para el supremo en las localizaciones

La intersección de Borel–Cantelli para $A>1$ y $\eta\downarrow0$ numerable da la suficiencia en un mismo evento para toda sucesión admisible. Para la recíproca se usa la **primera** afirmación de [175, §1]. Para cada entero $M\ge1$ hay $\eta_M>0$ y, casi seguramente para todo $n$ suficientemente grande, para todos los $K,L$ admisibles con $L\le M K^{2/3}\Lambda$ existe una localización con desviación al menos $\eta_M$ en la prueba $\tanh$. El origen cero, $T=n$ y por ejemplo el plano sin perturbaciones bastan. En el evento de finitud, por integración,
$$
 \mu\tanh-\pi\tanh
    =\int_{\mathbb R}\frac{F_2(t)-F_\mu(t)}{\cosh^2 t}\,dt,
 \qquad
 |\mu\tanh-\pi\tanh|\le2d_{\rm K}(\mu,\pi).
$$
Por tanto el supremo sobre las localizaciones es al menos $\eta_M/2$. Tras la intersección numerable sobre $M$, si falla (2) se puede elegir incluso según los relojes una subsucesión con el cociente acotado por un mismo $M$. Esto impide la convergencia del supremo. El intervalo testigo puede depender de $n,K,L$ y de la realización. Esta parte de la prueba no da una desviación en cada localización considerada por separado.
