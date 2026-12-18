# Umbral casi seguro para la medida empírica de la altura

**13 de diciembre de 2026.** La obstrucción de [175] es precisa en orden para la convergencia casi segura uniforme en intervalos de columnas. El resultado refina cualitativamente [171] en las ventanas más cortas. Aquella estimación conserva la ventaja de una tasa explícita en las largas.

## 1. Teorema

Con los datos de [171, §1], $n^a\le K\le n^b$, $0<a<b<1$, en una sola realización de los relojes, sea $I_0$ un intervalo de $L$ columnas de llegada en $[K,2K]$, $\mu_{I_0}$ su medida empírica de alturas normalizadas con la forma exacta y
$$
     d_{\rm K}(\mu,\pi)=
          \sup_z|\mu((-\infty,z])-F_2(z)|,\qquad
                       \pi=\operatorname{Ley}({\rm TW}_{\rm GUE}).
$$
Para cada $A>0$ y $\eta>0$ existe una constante $C$ según estos parámetros y los fijos de [170, §1] tal que, salvo probabilidad $O_A(n^{-A})$,
$$
        L\ge C K^{2/3}\log(2+n)\quad\Longrightarrow\quad
                           d_{\rm K}(\mu_{I_0},\pi)\le\eta .        \tag{1}
$$
El evento es simultáneo en todos los datos permitidos, con los tiempos reales $T\in[n,n+1]$, los orígenes en las ventanas de [170], los perfiles entre semilla y plano y las perturbaciones, incluyendo los dos redondeos. Se conserva el requisito de origen común dentro de cada muestra.

Por tanto casi seguramente se tiene convergencia en Kolmogorov uniforme para
$$
                        \frac{L}{K^{2/3}\log(2+n)}\to\infty .      \tag{2}
$$
La condición es necesaria si se pide uniformidad en la localización del intervalo de longitud dada en $[K,2K]$, aun al restringir al origen fijo, tiempos enteros y un solo perfil. Es decir, en un mismo evento de probabilidad uno, para toda sucesión de $K,L$ con $1\le L\le K+1$, el supremo del error para esos intervalos tiende a cero si y sólo si (2) se cumple. No se afirma necesidad para una localización prefijada en una subsucesión arbitrariamente rala de tiempos.

## 2. Una clase de residuos

Fijemos inicialmente $n,K,I_0$ y un origen entero. Trabajamos con $X_k$ de [170, (1)] con la convención finita y con [178] para una precisión $0<\xi<1$ que se elegirá. Sea $\mathcal J$ una clase de residuos módulo $S=\lceil K^{2/3}\rceil$ en $I_0$. Si $L\ge 2S$, su cardinal es $J\ge L/(2S)$. Tomamos los funcionales $A_k$ de [178, (2)] con exponente de fallo $A'$ suficientemente grande para todas las uniones posteriores. Por (3) de esa nota,
$$
   \frac1J\sum_{k\in\mathcal J}\Pr\{|X_k-A_k|>\xi\}
                       \le \xi+2e^{-cJ}+O_{A'}(n^{-A'}).          \tag{3}
$$
Esto se deduce tomando esperanza de la fracción, separando según sea o no mayor que $\xi$. También el número de errores mayores que $\xi$ es a lo sumo $\xi J$ salvo probabilidad $2e^{-cJ}+O_{A'}(n^{-A'})$.

Sea $G$ la media de las funciones de distribución de los $A_k$ en la clase. Usamos [171, (4)] sin suponer nada sobre la longitud del intervalo, pues esa estimación es marginal. Por (3) y la cota Lipschitz de [63, (1)] para $F_2$ a un punto, si $C_F$ es su constante, entonces
$$
   \sup_z|G(z)-F_2(z)|
        \le (1+C_F)\xi+2e^{-cJ}+O_{A'}(n^{-A'})
                                      +C(\ell^{-1/4}+K^{-2/3}).    \tag{4}
$$
En efecto se comparan las funciones de distribución de $A_k$ con las dos de $X_k$ a umbrales desplazados por $\pm\xi$, con las probabilidades de (3) como error. No se necesita un conjunto de índices buenos fijo antes de la observación.

Por [178, §1] hay un entero $m_*$ fijo tal que al ordenar la clase y separar sus rangos módulo $m_*$, los $A_k$ de cada subclase son independientes. Con $J\ge2m_*$ las subclases contienen al menos $J/(2m_*)$ términos. Por [171, (5)] en cada una y promediando con sus tamaños, para cualquier $z$ determinista el error entre la frecuencia de $A_k\le z$ en la clase y $G(z)$ es a lo sumo $\xi$, salvo probabilidad $\le 2m_* e^{-c' J}$ con $c'>0$ según $\xi,m_*$. Se usó independencia antes de imponer la comparación con los originales.

Tomamos una malla determinista de cuantiles de $F_2$ con incrementos a lo sumo $\xi$, de cardinal $O(1/\xi)$, agregando ambos extremos infinitos. Por (4) en la malla y monotonía, para $n,J$ suficientemente grandes la distancia en Kolmogorov de la distribución empírica de los $A_k$ a $\pi$ es a lo sumo $(4+C_F)\xi$ salvo probabilidad $C' e^{-c' J}$. Al volver a los $X_k$, para no más de $\xi J$ índices podemos tener un error mayor que $\xi$ fuera de la excepción de §2. Los dos encajes de umbrales añaden $\le(1+C_F)\xi$ a la distancia. Así, con fallo $\le C'' e^{-c'' J}+O_{A'}(n^{-A'})$, la clase de los $X_k$ tiene error $\le (5+2C_F)\xi$.

## 3. Ventanas y necesidad

Fijamos $\xi$ suficientemente pequeño para que $(6+3C_F)\xi\le\eta$. Para cada $n$ el total de elecciones de $K$, origen entero, intervalo y clase es polinómico, digamos $\le n^{P_*}$ con un grado que se fija previamente y que puede depender del grado de la ventana de orígenes. Se elige $A'>A+P_*+1$ y después de fijar todas las constantes de §2 se elige $C$ en (1) tan grande que las excepciones exponenciales por clase sean $\le n^{-A-P_*-1}$. Es posible porque $J\ge(C/4)\log(2+n)$ bajo esa hipótesis. Los errores en el intervalo son promedios ponderados de los de las clases.

Finalmente se usa [170, (4)] con error menor que $\xi$ para $n$ grande al cambiar de $X_k$ a $X_k'$ en los relojes originales, con la simultaneidad indicada en §1. Los encajes de umbrales agregan a lo sumo $C_F\xi$, probando (1). Todas las conclusiones sobre los datos no numerables se deducen de los eventos en los orígenes enteros y de la cota simultánea de [170].

Tomando $A>1$ y una sucesión numerable de $\eta$ hacia cero, Borel–Cantelli da la suficiencia de (2). Si (2) falla hay una subsucesión en que el cociente está acotado por un entero positivo. Se aplica [175, §1] en el evento común para todos esos enteros, obteniendo intervalos que violan la convergencia para la prueba $f=\tanh$. Como la variación total de $f$ es dos, el error en esa prueba es a lo sumo dos veces la distancia de Kolmogorov, por integración de las funciones de distribución. Así el supremo del error no tiende a cero.
