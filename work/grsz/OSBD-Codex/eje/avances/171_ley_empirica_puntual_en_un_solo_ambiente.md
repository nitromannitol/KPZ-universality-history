# Ley empírica de la altura en una sola realización

**13 de diciembre de 2026.** El límite puntual en ley se puede recuperar casi seguramente sin repetir el experimento con relojes nuevos. A un mismo tiempo físico promediamos sobre columnas de llegada consecutivas. Se permite escoger la ventana y el origen después de ver los relojes. Combinamos [170] a varias escalas usando que para un mismo índice las copias tienen una ley marginal idéntica.

## 1. Resultado

Tomemos los datos de [170, §1], en particular $n^a\le K\le n^b$, $0<a<b<1$, $T\in[n,n+1]$, $\ell=n/K$, $\Lambda=\log(2+n)$. Para $k\in[K,2K]\cap\mathbb Z$ usaremos las variables
$$
              X_k'=\frac{h_{G_k}(T,k)-k g(T/k)}
                                      {\sqrt T\,k^{-1/6}} ,
$$
desde cualquier origen común de tiempo y fila permitido en [170]. La familia de relojes es única para todos los tiempos y todas las columnas. Se admiten todos los perfiles, las perturbaciones y los redondeos de [170], incluso diferentes según $k$. El apoyo común de los tiempos físicos de las cajas se entiende antes de las perturbaciones.

Sea $I_0\subset[K,2K]\cap\mathbb Z$ un intervalo de $L$ enteros consecutivos. Definimos la medida empírica y el parámetro
$$
         \mu_{I_0}=\frac1L\sum_{k\in I_0}\delta_{X_k'},\qquad
                   Q=\frac{L}{K^{2/3}\Lambda^2}.
$$
Escribimos $\pi$ para la ley de Tracy–Widom GUE, con función de distribución $F_2$, y fijamos $0<\gamma<1/2$. Para $Q\ge1$, simultáneamente en todos esos datos, salvo probabilidad $O_A(n^{-A})$ para cualquier $A>0$, se tiene finitud sin piso y
$$
   \sup_z|\mu_{I_0}((-\infty,z])-F_2(z)|
      \le C_A\left(\ell^{-\gamma}+K^{-2/3}
                                    +\frac{1+\log Q}{\sqrt Q}\right).
                                                                    \tag{1}
$$
Para cada función de prueba fija $f:\mathbb R\to[-1,1]$ con constante de Lipschitz a lo sumo uno, bajo los mismos cuantificadores,
$$
       |\mu_{I_0} f-\pi f|
                    \le C_A(\ell^{-\gamma}+ Q^{-1/2}).             \tag{2}
$$
En (2) el evento puede depender de $f$. El origen debe ser común en cada muestra, pero puede elegirse con los relojes. No se da una velocidad simultánea sobre todas las funciones de Lipschitz.

En particular casi seguramente, para $Q\to\infty$, se tiene convergencia de la ley empírica a $\pi$ en distancia de Kolmogorov, uniforme en los demás parámetros indicados. Es una afirmación sobre todas las elecciones en una misma realización, incluso ventanas y tiempos aleatorios. Basta tomar $A>1$ y aplicar Borel–Cantelli en $n$. Se puede tomar una intersección numerable en $a,b$ racionales y $P,B_0$ enteros para abarcar todo exponente fijo estrictamente entre cero y uno.

## 2. Pruebas con una escala de independencia

Usamos las copias de $X_k$ de [170]. Para $n,K$ admisibles sea
$$
                  S_0=\lceil K^{2/3}\Lambda\rceil,\qquad
               S_j=2^j S_0,\quad Z_{k,j}=X_{k,S_j}
$$
hasta el mayor $j$ con $S_j\le K$. Se cumple [170, (2)] desde $S_0$ para $n$ grande. Así todos los $Z_{k,j}$ son, con probabilidad de fallo de orden arbitrario,
$$
                 |Z_{k,j}-X_k|\le C_A2^{-j}                      \tag{3}
$$
simultáneamente. A igual $k$ tienen la misma ley, y para $k$ en una clase de residuos módulo $S_j$ son independientes entre distintos $k$ los vectores de todas las escalas hasta $j$. Estas dos propiedades de ley se usan sin condicionar en (3).

Para $0<\gamma_1<1/2$, con $\beta=\ell^{-\gamma_1}+K^{-2/3}$, se tiene
$$
     \sup_z|\Pr\{X_k\le z\}-F_2(z)|\le C\beta .                   \tag{4}
$$
En efecto usamos [75, (1)] en las mismas columnas y [170, (4)] con un perfil fijo. El error $C_A\Lambda/s_k=O(\ell^{-\gamma_1})$ en el argumento de $F_2$ se absorbe por [63, (1)] para un punto, que da Lipschitz. Elegimos suficientemente grande el exponente de fallo de [170] para absorber también la convención en invalidez.

Recordamos el cálculo de concentración que usaremos. Para $m$ variables independientes centradas de módulo $\le M$, con segundo momento $\le v$ cada una, salvo probabilidad $2e^{-x}$ el promedio tiene módulo a lo sumo
$$
                     C(\sqrt{vx/m}+Mx/m) .                        \tag{5}
$$
En efecto si $0<t\le1/M$ la esperanza exponencial de cada una a parámetro $t$ es $\le\exp(Ct^2v)$ por Taylor. Se aplica Markov al producto con $t=\min(1/M,\sqrt{x/(mv)})$ y se repite para las opuestas. Los casos degenerados son inmediatos.

Tomemos $J=\lfloor\log_2\sqrt Q\rfloor$. Como $L\le K+1$, para $n$ grande se tiene $S_J\le K$, y hasta $J$ cada clase de residuos módulo $S_j$ dentro de $I_0$ tiene
$$
                    m\ge L/(2 S_j)\ge c\Lambda Q\,2^{-j}
$$
elementos. Usamos $x=C_A'\Lambda$ en (5). Todas las opciones de $n$ fijo en las que se aplicará (5) son de cardinalidad polinómica en $n$, incluidos los orígenes enteros, intervalos, escalas, residuos y los umbrales de la malla de §3. Se elige $C_A'$ según esa unión. El promedio de los distintos residuos ponderado por sus tamaños conserva la cota uniforme obtenida en cada uno.

## 3. Los dos signos de la distribución empírica

Para $j=0$ y $f_z(x)=\mathbf 1_{\{x\le z\}}$ aplicamos (5) a $f_z(Z_{k,0})$ centrada por su media, con $M=v=1$. El error es $O_A(Q^{-1/2})$. Para $1\le j\le J$ se aplica a
$$
                   f_z(Z_{k,j})-f_z(Z_{k,j-1}) .
$$
Su media es cero, $M=1$, y se puede tomar $v=C_A(2^{-j}+\beta)$. En efecto, si difieren los indicadores, fuera de la excepción de (3) debe ser $|X_k-z|\le 2C_A2^{-j}$. Usamos (4), la continuidad Lipschitz de $F_2$ y un exponente de fallo suficientemente grande. Esta estimación es marginal incondicional. Así, para cada umbral ensayado, la suma de los errores de los incrementos de los promedios se acota por
$$
 \begin{split}
     C_A\sum_{j=1}^J
          \left(\sqrt{(2^{-j}+\beta)2^j/Q}+2^j/Q\right)
        &\le C_A'\left(\frac{1+J}{\sqrt Q}
                                  +\sqrt\beta\, Q^{-1/4}\right)\\
        &\le C_A''\left(\frac{1+\log Q}{\sqrt Q}+\beta\right).
 \end{split}                                                       \tag{6}
$$
En particular vale esa última cota para la diferencia entre el promedio de $f_z(Z_{k,J})$ y $F_2(z)$, por telescopía y (4).

Usamos como umbrales deterministas puntos de cuantiles $i/n$, $1\le i<n$, de $F_2$. Por continuidad se escogen con valor exacto de la función de distribución. Por monotonía, añadiendo los extremos infinitos, la cota vale para todo $z$ a costo adicional $1/n$. En el evento de [170, (4)] y (3) se tiene $|X'_k-Z_{k,J}|\le C_A(\ell^{-\gamma_1}+Q^{-1/2})$ simultáneamente. El promedio de $f_z(X_k')$ queda entre las dos versiones del promedio para $Z_{k,J}$ desplazando el umbral en ambos sentidos por este monto. El costo en $F_2$ es del mismo orden. Tomando $\gamma_1=\gamma$ resulta (1). La probabilidad estimada en la extensión por relojes auxiliares vale también para los originales, ya que la conclusión sólo los involucra. Se puede tomar como evento de los originales aquel en que las condiciones uniformes de [170, (4)] y finitud se cumplen y en que los promedios canónicos de $X_k$ tienen la cota deducida del mismo encaje. Es medible en la completación, usando sólo cuantiles para estos últimos.

## 4. Pruebas de Lipschitz

En (4) elegimos $\gamma<\gamma_1<1/2$. Por [167, (1)] y la cola puntual de [87, (5) y §6], la masa de ambas leyes fuera de $[-C_A\Lambda^{2/3},C_A\Lambda^{2/3}]$ es $O_A(n^{-A})$ para la constante apropiada. Integrando (4) contra la derivada de $f$ en ese intervalo y acotando las colas se deduce
$$
     |\mathbb E f(X_k)-\pi f|\le C\Lambda^{2/3}\beta+C_A n^{-A}
                              \le C'(\ell^{-\gamma}+ Q^{-1/2}) .
$$
Aquí se toma $A$ grande, se usa $\ell\ge n^{1-b}$ y $Q\le 2K^{1/3}/\Lambda^2$.

Se repite el cálculo con las mismas escalas. Para $j\ge1$ truncamos la diferencia $f(Z_{k,j})-f(Z_{k,j-1})$ al intervalo $[-3C_A2^{-j},3C_A2^{-j}]$, por proyección al punto más próximo. Por (3) las variables truncadas coinciden simultáneamente con las originales salvo probabilidad de orden arbitrario. Sus medias son $O_{A'}(n^{-A'})$ para un exponente suficientemente grande prefijado, pues las diferencias originales tienen media cero y módulo a lo sumo dos. La truncación se hace sobre cada diferencia, preservando la independencia por residuos en la ley no condicionada. Después de centrar podemos usar $M=C'_A2^{-j}$ y $v=M^2$ en (5). El costo de todas las escalas más el de la escala inicial es a lo sumo
$$
       C_A\sum_{j=0}^J 2^{-j}\big(\sqrt{2^j/Q}+2^j/Q\big)
                                  \le C_A' Q^{-1/2}.
$$
Las medias de la truncación tienen suma despreciable. Por la propiedad de Lipschitz se vuelve de $Z_{k,J}$ a $X_k'$ con el mismo costo que en §3. Ello prueba (2).
