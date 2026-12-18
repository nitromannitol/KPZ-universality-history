# Un bit de un puente y una franja interior

**Equivalencias bajo (CU).** Se deduce de la potencia buscada que toda la información de una caja alejada de la característica es asintóticamente irrelevante en variación total para el premio entre dos extremos fijos. A la inversa basta el bit que indica si se excedió la mediana. La caja se puede fijar de antemano en el interior temporal y a un solo lado del eje. En un fallo se lo detecta allí con puentes de premio alto. Basta además promediar en un intervalo fijo de velocidades el costo de revelar una sola franja, incluso revelando previamente sólo una parte de la caja.

La comparación con [franjas móviles](franjas_moviles.md) §§7–8 es la siguiente. Aquí no se usa ni la pared crítica ni una entrada aleatoria ni la integración de máscaras de pendientes próximas. La franja de Poisson es auxiliar, independiente de los relojes físicos. El control asintótico del bit sigue abierto.

## 1. Experimento finito

Sea $2<p\le3$, $\xi=(p+1)/(2p)$, $s$ en un compacto interior de pendientes, $c=v'(s)$. Fijamos $T>0$, $m=\lfloor cT\rfloor$. En el ambiente ordinario de relojes físicos de la recta ponemos
$$
       Y=H^+_{0,T}(-m,0),\qquad
       b_*=\min\{z\in\mathbb Z:\ \mathbb P(Y\le z)\ge1/2\},
       \qquad X=\mathbf1_{\{Y>b_*\}} .
$$
El premio vale cero si falta acceso. No hay sesgo de Palm. Se toma
$$
 \mathcal B=\{(x,u):\ 0.49T\le u\le0.51T,\quad
                       n\le x+c(T-u)\le2n\},\qquad
 \mathcal G=\sigma(\text{relojes en }\mathcal B),
$$
con $n$ entero positivo. Escribimos $\omega_{\mathcal B}$ para los datos de $\mathcal G$.

Consideraremos el régimen
$$
                  T\to\infty,\qquad T^\xi=o(n),\qquad n=o(T).
 \tag{LejosBit}
$$
Para $1\le L\le5$ usamos un proceso de Poisson independiente $N$ de tasa $c-Ln/T$, positiva eventualmente de manera uniforme. La franja que termina en el destino tiene fila $A(u)=-N((u,T])$. Definimos $\mathcal G_L^+$ y $\mathcal G_L^-$ dando todo $N$ y los relojes **sólo dentro** de $\mathcal B$ para $x\le A(u)$ y $x<A(u)$, respectivamente. Sean
$$
             D_L=\mathbb E\big[
             (\mathbb E[X\mid\mathcal G_L^+]
                    -\mathbb E[X\mid\mathcal G_L^-])^2\big].
$$
La esperanza incluye el reloj auxiliar.

**Teorema.** Bajo (CU) son equivalentes los cuatro enunciados siguientes. Todos los controles se piden localmente uniformes en $s$.

1. Se tiene la potencia $p$ de presión.
2. En (LejosBit),
$$
  d_{\rm TV}\big(\mathcal L(Y,\omega_{\mathcal B}),
                \mathcal L(Y)\otimes\mathcal L(\omega_{\mathcal B})\big)=o(1).
 \tag{ExteriorBit}
$$
3. En el mismo régimen,
$$
                       \operatorname{Var}(\mathbb E[X\mid\mathcal G])=o(1).
 \tag{UnBit}
$$
4. En el mismo régimen,
$$
                         \int_1^5 D_L\,dL=o(1/n).
 \tag{FranjaBit}
$$

También se puede reemplazar $A(u)$ por la fila determinista
$\lfloor(-c+Ln/T)(T-u)\rfloor$. En particular cualquiera de los criterios para $p=3$ es equivalente a (Objetivo), por [I] y [auditoría de vacío](auditoria_vacio.md). Es importante el pequeño orden. El mayorante de orden $1/n$ para la integral es automático incluso para un bit arbitrario.

## 2. Derivada en la velocidad de observación

Esta parte no requiere (CU) más allá de tener $c$ separado de cero. Es válida para cualquier $0\le X\le1$ en los relojes físicos. Sea $V=\operatorname{Var}(\mathbb E[X\mid\mathcal G])$. Para una lista fija $\nu$ de olvidos auxiliares definimos $K^\pm(\nu)$ como la varianza respecto de los relojes físicos de la proyección de $X$ en los datos de la respectiva porción de $\mathcal B$. Se puede integrar todo el complemento con otra copia independiente para tener versiones medibles. Por independencia y ortogonalidad,
$$
        D_L=\mathbb E[K^+(N)-K^-(N)],\qquad
        0\le K^-(N)\le K^+(N)\le V .
$$
Para $F(L)=\mathbb E K^+(N)$ obtenemos la identidad
$$
       F'(L)=\frac nT\int_0^T
                 \mathbb E[K^+(N)-K^+(N+\delta_w)]\,dw .
 \tag{DerivarBit}
$$
En efecto condicionando en el número de puntos quedan tiempos uniformes independientes. Derivar los pesos de Poisson en la tasa da $T$ por la diferencia entre el valor con un punto uniforme adicional y el original. La tasa tiene derivada $-n/T$ y a $T,n$ fijos la serie y su derivada convergen uniformemente por la acotación de $K^+$.

El punto nuevo suprime la franja sólo en tiempos anteriores a $w$. Para $w>0.51T$ la suprime entera y para $w<0.49T$ no altera los datos físicos. Por ortogonalidad
$$
              0.49 n D_L\le F'(L)\le0.51 n D_L.
$$
En $L=1$ la porción observada está vacía salvo con probabilidad $O(T/n^2)$, mientras que en $L=5$ coincide con toda la caja salvo con esa misma cota. Basta Doob en el Poisson en edad con desviación $n/4$, pues $0.51+1/4<1$ y $5\cdot0.49-1/4>2$. Queda la comparación relativa
$$
      (1-O(T/n^2)) V\le F(5)-F(1)\le V .
$$
Junto con la derivada prueba la equivalencia de (UnBit) y (FranjaBit), pues $\xi>1/2$.

En la versión determinista escribimos $F(L)$ para la varianza con el corte inclusivo, extendida a $L$ real. Como $(T-u)/T\in[0.49,0.51]$ en la caja, al disminuir $L$ en $1/n$ se retrocede a lo sumo una fila y al disminuirlo en $3/n$ se retrocede por lo menos una. Así
$$
        F(L)-F(L-1/n)\le D_L\le F(L)-F(L-3/n).
$$
A $n$ grande $F$ es cero en $[1-3/n,1]$ y vale $V$ en $[5-3/n,5]$. Integrando queda $V/n\le\int_1^5D_L\,dL\le 3V/n$.

## 3. Confinamiento que se usará en los dos sentidos

Damos el argumento para no pagar una unión sobre todos los tiempos de la caja. Es el de (BandaMarca) en [objetivo.md](objetivo.md) §13.2, con origen fijo. Tomemos un puente desde $(-k,0)$ hasta $(0,S)$ con $|k-cS|\le C_0 R_*$, a escalas $B_*,R_*=\sqrt{S B_*}$ en uno de los dos casos siguientes.

* Bajo la potencia $p$, $B_*=S^{1/p}$.
* En el récord bilateral de [I] §7.1, $S=\tau t$, $\tau>0$ fijo, $s=\rho$, $B_*=H$. En este caso $R_*\asymp R=\sqrt{tH}$.

Se usará lo siguiente para pendientes $s'$ a distancia $O_D(R_*/S)$ de $s$ y duraciones $w\in[S,2S]$, a $D$ fijo arbitrario.

1. El máximo lineal $W_w^x(s')$ en un destino fijo tiene cola superior sobre $w v(s')+zB_*$ a lo sumo $C e^{-c_1z}$, $z\ge0$.
2. Para desplazamiento $j=v'(s')w+O(R_*)$ el déficit $(w v(s')-s'j-H^+(w,j))^+$ cuesta a lo sumo $C B_*$ en primera norma. El factor implícito en el desplazamiento para esta afirmación se toma fijo independientemente de $D$. La falta de acceso tiene probabilidad $\le C e^{-c_1 S}$.

En el primer caso usamos [F] (ColPu), (MedPu) y (ParPu), en el segundo [I] (EscBi) y (PuBi). Los desplazamientos dejan margen uniforme al cono de velocidad uno y la probabilidad de no acceder es la cola de un conteo de Poisson. Las constantes de 1 y 2 pueden depender de $\tau,C_0$ pero no de $D$ fijo, después de avanzar en la escala. En el récord se usa $O_D(R/t)=o(d_0)$ para el margen de [I] §7.1.

Para $D$ grande fijo, salvo probabilidad $\le C D^{-2}+o(1)$, el puente tiene acceso y **todos** sus óptimos están en
$$
             |x+c(S-u)|\le \lceil D R_*\rceil+2,
                          \qquad 0\le u\le S.
 \tag{TuboBit}
$$
En efecto, para cada signo $\sigma$ miramos en tiempo $u$ las filas $i=-\lfloor c(S-u)\rfloor+\sigma\lceil D R_*\rceil+j$, $|j|\le1$. La contribución de un camino por ellas al premio inclinado y centrado se descompone en
$$
  U=H_{0,u}(-k,i)+s(i+k)-uv(s),\qquad
  V=H_{u,S}(i,0)-si-(S-u)v(s).
$$
Para las comparaciones de caminos se conserva la convención $-\infty$ ante falta de acceso. Damos las cotas para cualquier lista finita de tiempos racionales en $(0,S)$.

Eligiendo $s'=s-\sigma\theta D R_*/S$ con $\theta>0$ pequeño, por (CU)
$$
  V\le W_{u,S}^0(s')-(S-u)v(s')
           +(s'-s)(i+c(S-u))+C S(s'-s)^2
    \le W_{u,S}^0(s')-(S-u)v(s')-4eD^2 B_*
$$
para cierto $e>0$. Si el máximo centrado de la última línea supera $2eD^2 B_*$ en algún tiempo de la lista, paramos en el primero en sentido inverso. Desde su origen ganador se prolonga hacia atrás hasta $-S$ con un puente de desplazamiento $\lfloor v'(s')(S+u)\rfloor$ hacia ese origen. Por 2, con probabilidad condicional al menos $1/2$ hay acceso y se pierden a lo sumo $C B_*$ en el tramo nuevo. Se usa independencia de las marcas anteriores en cada uno de los tiempos posibles. Así para $D$ grande 1 a duración $2S$ y destino cero acota la probabilidad de parar por $C e^{-c_2D^2}$.

Paramos ahora hacia adelante al superar $U$ el valor $e D^2 B_*$. Desde la fila del cruce prolongamos hasta $x=\lfloor cS\rfloor+\sigma\lceil D R_*\rceil$ en tiempo $2S$. El desplazamiento difiere de $c(2S-u)$ en una cantidad acotada. Usando 2 en las marcas nuevas y 1 en $W_{0,2S}^x(s)$ se obtiene de nuevo probabilidad de parar $\le C e^{-c_2D^2}$.

La unión creciente sobre listas excluye, salvo esa cota, todo paso por el borde con contribución mayor que $-e D^2 B_*$. En efecto las variaciones de las filas y de la línea redondeada son unitarias y casi seguramente no simultáneas. Un camino que sale de la banda, con los extremos dentro para $D$ grande, atraviesa el borde durante un intervalo de tiempo positivo. Por 2 y Markov el óptimo tiene contribución superior al umbral y hay acceso salvo probabilidad $O(D^{-2})+o(1)$. Esto demuestra (TuboBit).

## 4. Necesidad y señal de un fallo

Bajo la potencia $p$ reemplazamos los relojes de la caja por otros independientes de la misma ley. La variable $Y'$ calculada con ellos es independiente de los relojes originales de la caja. A $D$ fijo en (TuboBit) con $S=T$ y $k=m$, el tubo es disjunto de la caja para todo índice suficientemente avanzado en (LejosBit). En el éxito de ambos confinamientos los premios $Y,Y'$ coinciden, pues admiten óptimos que sólo usan marcas exteriores. Por acoplamiento la distancia de (ExteriorBit) queda acotada en límite superior por $C D^{-2}$. Hacemos $D\to\infty$. A su vez la distancia en variación total para el bit y los relojes, respecto del producto, es $\mathbb E|\mathbb E[X\mid\mathcal G]-\mathbb E X|$, que domina la varianza de (UnBit).

Supongamos ahora que falla la potencia. Tomamos el récord bilateral de [I] §7.1, escribiendo
$$
 H=1/b,\qquad m_*=\Delta_b(\rho)/b^p\to\infty,\qquad
 s=\rho,\qquad t=H^p/m_*,\qquad R=\sqrt{tH}.
$$
Por [auditoría de vacío](auditoria_vacio.md) §3, aplicado como en [multilineas.md](multilineas.md) §24.3, hay $\tau,z,\pi>0$ fijos y un desplazamiento entero $k=c\tau t+O(R)$ para el que con probabilidad al menos $2\pi$ existe un camino de premio al menos $\tau t v(s)-sk+zH$ entre extremos deterministas a esa distancia en duración $\tau t$. La selección bilateral satisface las dos cotas que se usan allí en la ventana alrededor de $\rho$, $\Delta_a\le2m_* b^{p-3}a^3$ para $a\ge b$ pequeño y $\Delta_a\le 2m_*b^{p-1}a$ para $0<a<b$. La primera basta en el parámetro $2b$ y la segunda es por convexidad. Por (TuboBit) en el récord, ajustando las constantes, hay $D$ fijo con
$$
        |k-c\tau t|\le DR,\qquad
        \mathbb P(\text{éxito dentro de la banda})\ge\pi ,
$$
donde se pide el camino de premio indicado dentro de una banda de radio $D R$ alrededor de la recta de velocidad $c$ desde su punto inicial. El evento se prueba sólo con las marcas de esa banda. Se cobra una marca en la fila que ocupa el camino inmediatamente después de utilizarla.

Tomamos un entero $J$ grande fijo y
$$
       r=J^{7/4},\quad T=(2r+J\tau)t,\quad
       n=\lceil8(D+1)JR\rceil,\qquad m=\lfloor cT\rfloor .
$$
Se verifica (LejosBit), pues $R/t\to0$ y $R/t^\xi=m_*^{1/(2p)}\to\infty$. En $[rt,T-rt]$ concatenamos $J$ ensayos desde la fila $i_0$ más próxima a $-c(T-rt)+3n/2$ y terminamos en $i_J=i_0+Jk$. El evento de éxitos $E$ tiene probabilidad al menos $\pi^J$ por independencia de las losas. Es $\mathcal G$ medible. En efecto ese intervalo temporal está en $[0.49T,0.51T]$ para $J$ grande, y en cada banda la diferencia entre $x+c(T-u)$ y $3n/2$ es de módulo a lo sumo $1+JDR<n/2$.

Faltan los dos tramos exteriores desde $-m$ hasta $i_0$ y desde $i_J$ hasta cero. Sus desplazamientos difieren de $crt$ en $O(n)$, con constante uniforme en $J$. Por (EscBi),
$$
       R_{rt}\ge J^{7/6}R,\qquad
       B_{rt}\le J^{7/8}H,\qquad
       B_T\le \sqrt{2r+J\tau}\,H .
$$
Así $n=o_J(R_{rt})$ en el orden de tomar primero el límite en el récord y luego $J\to\infty$. Los tramos usan las losas anterior y posterior a la concatenación, independientes de $E$. La caja $\mathcal B$ puede incluir relojes de ambos tramos. Por (PuBi) y el cono de acceso, salvo probabilidad $\le C J^{-1/8}+o(1)$ tienen acceso y pierden juntos a lo sumo $JzH/2$ frente al tiempo por $v(s)$ menos el desplazamiento por $s$.
Por otro lado
$$
                b_*\le T v(s)-s m+C B_T.
$$
Se aplica la segunda cota de (PuBi) a $W_T^0(s)$ en caso de acceso, agregando la probabilidad exponencialmente pequeña de la excepción. Las constantes de estos usos de (PuBi) son uniformes en los múltiplos fijos de $t$ que intervienen.

Se fija entonces $J$ suficientemente grande. Para el récord avanzado, con probabilidad al menos $3/4$ en los relojes exteriores, los dos tramos tienen las propiedades indicadas. En el evento $E$ esto basta para obtener $Y\ge T v(s)-s m+JzH/2>b_*$. Resulta
$$
         \mathbb E[X\mid E]\ge3/4,\qquad
         \operatorname{Var}(\mathbb E[X\mid\mathcal G])
                          \ge \pi^J/16 ,
$$
pues $\mathbb E X\le1/2$ y, por Cauchy–Schwarz y $E\in\mathcal G$,
$$
  \mathbb P(E)/4
  \le \mathbb E[\mathbf1_E(\mathbb E[X\mid\mathcal G]-\mathbb EX)]
  \le \sqrt{\mathbb P(E)\operatorname{Var}(\mathbb E[X\mid\mathcal G])}.
$$
No es necesario que la excepción en los tramos exteriores tenga probabilidad menor que $\pi^J$. Esto contradice (UnBit) y completa la prueba.

**Límite del resultado.** La integral de (FranjaBit) cuenta en promedio una sola fila móvil, en una ventana intermedia de tiempo. Un camino puede usarla muchas veces. El cálculo de (DerivarBit) por sí solo sólo da un múltiplo fijo de $1/n$. No demuestra que ese coeficiente tienda a cero.

