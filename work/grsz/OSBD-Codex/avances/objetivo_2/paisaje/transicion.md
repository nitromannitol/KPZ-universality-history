# Tres regímenes de la semirrecta y campos reiniciados

Suponemos (CU) y las convenciones de [OSBD](osbd.md), con $\rho=\rho_T\in K\Subset I$, $c=v'(\rho)$, $R=T^{2/3}$, $B=T^{1/3}$. En cada caja de puntas
$$
         i=\lfloor cTs+\tau R x\rfloor,\qquad
         j=\lfloor cTt+\tau R y\rfloor,\qquad s<t ,
$$
usamos las filas $i,\ldots,j$ y los tiempos $(Ts,Tt]$. Al reiniciar se prohíben las filas a la izquierda de $i$. La inicialización $F$ da altura cero en toda la semirrecta, la semilla $S$ sólo en la primera fila, con valor $-\infty$ en el resto. Los datos $G$ entre $S$ y $F$ tienen $G_i=0$, $G_l\le0$ para $l>i$ y admiten $-\infty$. El campo centrado es
$$
       A^G_T(x,s;y,t)=
       \frac{\max_{i\le l\le j}\{G_l+H_{Ts,Tt}(l,j)\}
                           +\rho(j-i)-T(t-s)v(\rho)}{\sigma B}.
$$
En la ausencia de acceso se puede extender el premio de la semilla con piso cero para la interpolación. Se enuncian los resultados en compactos interiores de las cuatro variables, donde simultáneamente hay acceso desde las primeras filas con probabilidad tendiente a uno. Los costos enteros del cambio de perfil en una ventana a tiempo inicial fijo se estudian en [semirrecta](../semirrecta.md).

## 1. Pendiente negativa separada en unidades críticas

Si $\rho B\to-\infty$, en la misma realización
$$
   \sup_{(x,s;y,t)\in C}\;\sup_{S\le G\le F}
                    |A^G_T(x,s;y,t)-A^S_T(x,s;y,t)|
                 \xrightarrow{\mathbb P}0
 \tag{Reinicio}
$$
para todo compacto $C$ de $s<t$. En el suceso de accesos basta la diferencia entre el plano y la semilla y se admiten elecciones de $G$ dependiendo de los relojes y la caja. Para cada tal elección medible las interpolaciones convergen al paisaje dirigido, incluso conjuntamente para varias elecciones. Para la altura a tiempo $T$ en la columna $k$, con $c=(k-1)/T$ y primera fila cero, esto da la misma ley Tracy–Widom GUE con centro $Tg(c)$ y escala $\sigma B$ que en (GUE) de [consecuencias §1](consecuencias.md).

## 2. Ventana crítica

Si $\rho B$ tiene límite finito, entonces $0\in I$ por la compacidad de $K$ y
$$
           \lambda=\lim_T \frac{\rho\tau B}{\sigma}
$$
existe. El límite del campo del plano conjuntamente con la semilla es
$$
 \boxed{\quad
     A^F_T(x,s;y,t)\ \Longrightarrow\
           \sup_{z\ge x}\{\lambda(z-x)+\mathcal L(z,s;y,t)\}.
 \quad}
 \tag{Transicion}
$$
Se usa el mismo paisaje que para la semilla. En particular en la dirección crítica fija $c_0=v'(0)$ y a $s=x=y=0,t=1$, la ley del plano centrada por $Tv(0)$ es la del supremo en $z\ge0$ de $\mathcal A_2(z)-z^2$ en unidades $\sigma(0)B$. La ley de la diferencia con la semilla se toma con ambas funciones en el mismo paisaje.

**Prueba de los dos apartados.** En las coordenadas de origen $z_l=(l-cTs)/(\tau R)$ el premio del plano es el máximo de los premios de semilla en las filas $l\ge i$ añadiendo
$$
                  \frac{\rho(l-i)}{\sigma B}
                        =\frac{\rho\tau B}{\sigma}(z_l-z_i)
$$
en las unidades del campo. Los $z_l$ corresponden exactamente a la malla de filas al tiempo $Ts$, con $z_i=x+O_K(R^{-1})$. Al usar los valores en la malla se especifica la fila entera, sin ambigüedad en el piso.

En ambos casos el coeficiente está acotado por arriba. Se usa (Libre) de [consecuencias §2](consecuencias.md) con una penalización mayor que esa cota positiva más uno, uniformemente en todos los tiempos del compacto. Para explicitar esta extensión, por (Trayecto) de [coronas §1](../coronas.md) se puede acotar simultáneamente el premio desde cualquier fila hasta cualquiera de las puntas finales en la característica de pendiente $\rho\pm a/B$ dentro de una losa fija que contiene todos los tiempos usados. Los destinos relativos en esas coordenadas siguen en un compacto por (CU). Al volver al centrado original, la corrección es
$$
       \frac{T(t-s)(v(\rho+\alpha)-v(\rho))-\alpha(j-l)}{\sigma B},
                   \qquad \alpha=\pm a/B.
$$
Se toma el signo opuesto al de $z_l$ y la cota es $C_{K,C,a}-a\tau |z_l|/\sigma$, eligiendo $a$ suficientemente grande. En la fila $i$ hay un candidato que da un minorante ajustado simultáneo por (Paisaje). Podemos recortar los $z_l$ a un compacto determinista con error de probabilidad arbitrariamente pequeño.

En el primer caso, en ese compacto el supremo de los premios de semilla es ajustado y, para cada $\epsilon>0$, el costo de $z_l-z_i\ge\epsilon$ tiende uniformemente a infinito. Se concluye por la equicontinuidad en probabilidad de (Paisaje), dejando bajar $\epsilon$. En el segundo caso, en la base compacta se pasa al máximo por continuidad uniforme y densidad de las mallas. El recorte en el paisaje es válido por su caída parabólica uniforme para las otras coordenadas del compacto, como en [consecuencias §2](consecuencias.md). Así el campo límite es continuo. Los argumentos incluyen la aproximación de los valores originales por interpolaciones continuas en mallas comunes, usando un compacto algo mayor. En (Reinicio) la diferencia con la semilla se acota en el suceso de accesos antes de interpolar.


## 3. Interior del régimen plano

Aquí se supone $0\in I$. Sea $c_0=v'(0)$ y usemos $\sigma_0,\tau_0$ de esa pendiente. En las cajas ancladas en la primera fila cero a tiempo cero, consideremos $t$ en un compacto de $(0,\infty)$ y $y$ en un compacto real. Sea
$$
      j=x_T+\lfloor c_0 Tt+\tau_0 R y\rfloor,\qquad x_T/R\to+\infty
$$
con $x_T$ un entero determinista. En la semirrecta iniciada desde el plano,
$$
           \frac{h_F(Tt,j)-Tt\,v(0)}{\sigma_0 B}
            \ \Longrightarrow\ \sup_{z\in\mathbb R}\mathcal L(z,0;y,t)
 \tag{PlanoInterior}
$$
con convergencia local uniforme tras interpolación. Con probabilidad tendiente a uno hay igualdad exacta del campo original en ese compacto con la evolución del plano de la recta entera. En efecto, al trasladar el origen a $x_T$ se trata del caso afín de [consecuencias §2](consecuencias.md). El recorte de los orígenes del máximo en esa nota encierra todos los óptimos en una ventana de radio $O_{\mathbb P}(R)$, que está contenida en las filas $\ge0$ con probabilidad tendiente a uno. En $t=1$ la ley puntual es $F_{\rm GOE}(4^{1/3}z)$ en el umbral $z$, con el proceso de Airy$_1$ especificado allí.

En particular esto se aplica con $t=1$, $y=0$ y $x_T=k-1-\lfloor c_0 T\rfloor$ si $((k-1)/T-c_0)T^{1/3}\to+\infty$. No se exige que $(k-1)/T$ en ese caso sea la dirección de otra pendiente en $I$. Si se observan varias ventanas de este tipo con interceptos separados por distancias mucho mayores que $R$, los procesos límite son independientes por (Separacion) de [direcciones](direcciones.md) y el mismo recorte. En los tres regímenes se conserva la distinción entre los centros de semilla y del plano en [A, (Plano)](../../../notas/A/OSBD_integrabilidad_bulk.md).

Los argumentos de este archivo no transfieren la cota de coste logarítmico en $\ell$ de [eje, 61]. Una separación negativa fija de la pendiente da un coste en unidades de altura ajustado en una caja determinista por (Ganancia), mientras que en la ventana crítica se necesita el máximo en un semieje de (Transicion).

