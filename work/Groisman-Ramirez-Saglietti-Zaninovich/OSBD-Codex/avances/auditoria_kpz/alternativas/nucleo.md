# La versión continua del núcleo de Stein

Revisión de III.90, §§3–4 (V154), I, contactos §§6–8 (V116) y máximos (V248). Sin (CU), sin presuponer (IB). Esta vía comprueba también la derivación original de (Pocos). El núcleo de la demostración usa directamente [el cálculo finito](../prueba/30_maximos.md) y sólo necesita de esta nota el contraste de las conclusiones.

## 1. Extracción en el producto de posiciones y perfil

Fijemos $r_n\to r$ en un compacto interior y $B_n^{r_n}\Rightarrow X$ para (Perfil). Usamos $j=v(r)$, $c=v'(r)$ y $\mathbb P_*$ para la ley de $X$. Para $a=\lfloor nx\rfloor,b=\lfloor ny\rfloor$, consideremos las medidas
$$
       dx\,dy\,\mathbb E[\mathcal I_{ab}\delta_{B_n^{r_n}}]
$$
y análogamente con $\mathcal U,\mathcal D$ según [N086](../prueba/29_ventanas.md). Son simétricas y se anulan en las parejas de índices coincidentes. Su marginal de posiciones está dominada por $C\,dx\,dy$ por (Masas). Las dos últimas se dominan por dos veces la primera.

Sobre cada cuadrado compacto de posiciones la familia es ajustada. A radio $\epsilon>0$ y tolerancia $a_0>0$ en la masa del cuadrado, sea $K$ compacto de perfiles y usemos (Perfil-directo) de [N059](../prueba/17_contactos.md) con $F=\min(1,\operatorname{dist}(\cdot,K)/\epsilon)$ en la métrica allí indicada. Elegimos el corte $l$ grande según la tolerancia y el cuadrado, luego $K$ por el ajuste ordinario para que $C l^3 \mathbb P(B_n^{r_n}\notin K)$ sea suficientemente pequeño, y después el umbral de $n$ para $C l^4/(\epsilon\sqrt n)$. La masa fuera del entorno cerrado de radio $\epsilon$ es menor que $a_0$. Para los primeros índices se amplía $K$ por regularidad de las medidas finitas. Con radios tendiendo a cero y tolerancias sumables, la intersección de entornos cerrados es completa y totalmente acotada, por tanto compacta. Extraemos límites por diagonal. Las fronteras de los cuadrados no cobran masa por la dominación espacial.

Desintegramos el primer límite respecto de Lebesgue en las dos posiciones, sin normalizar las fibras $\nu_{x,y}$. Se obtiene simultáneamente, fuera de un nulo de posiciones,
$$
      \nu_{x,y}(E)\le C l^3\mathbb P_*(E)+C e^{-dl}
           \quad(l\ge2\text{ entero},\ E\text{ boreliano}).
$$
En efecto se integra (Perfil-directo) en posiciones contra un test continuo no negativo, se pasa al límite a $l$ fijo para cada test Lipschitz de perfil entre cero y uno, y después se aproximan abiertos de una base numerable y sus uniones finitas por abajo con sucesiones de tales tests. Se toman uniones crecientes y se usa regularidad exterior. Resulta la absoluta continuidad de cada una de esas fibras y, por Fubini, existe una densidad conjunta $\mathcal K$ con respecto a $dx\,dy\,\mathbb P_*$. Para $\{\mathcal K>2Cl^3\}$ la misma fórmula da, casi en toda pareja, una cota $C' l^{-3}e^{-dl}$ para su probabilidad. En particular $\exp(d'\mathcal K^{1/3})$ tiene primera norma de cota esencialmente uniforme para $d'>0$ pequeño.

Por (Unidad), la densidad límite para $\mathcal U$ es $j$. Basta ensayar funciones Lipschitz acotadas de listas fijas de evaluaciones del perfil, pues determinan la ley y sus costos Lipschitz totales en alturas son $O(1/\sqrt n)$ tras restar el ancla e interpolar. La densidad para $\mathcal D$ es $\mathcal K-j/2$. Por positividad y (Triángulo),
$$
  \mathcal K(x,y)\ge j/2,\qquad
  \mathcal K(x,y)+\mathcal K(y,z)-\mathcal K(x,z)\ge j/2,\quad x<y<z .
 \tag{Triángulo-límite}
$$
Estas afirmaciones valen casi en todas las posiciones y perfiles en el producto. Para la segunda se integra contra un test continuo no negativo, de posiciones ordenadas en un compacto y de perfil común. Cada término se pasa al límite añadiendo Lebesgue en la tercera posición y las coincidencias de índices no contribuyen por la dominación espacial. Una afirmación en una terna prescrita exigiría un argumento distinto.

## 2. Ecuación de Stein

Pongamos $A(x,y)=\operatorname{sgn}(y-x)\mathcal K(x,y)$, antisimétrico, y
$$
   A_\delta(x,y)=\delta^{-2}\int_x^{x+\delta}\int_y^{y+\delta}A(s,t)\,dt\,ds.
$$
Para todo $0<\delta<1$, lista finita fija de posiciones $x_i$ incluso repetidas y $\phi\in C_b^2$ invariante por traslación común,
$$
 c\,\mathbb E_*[Q_\delta'(x_i)\phi(Q_\delta)]
        =\sum_{k}\mathbb E_*[A_\delta(x_i,x_k)\partial_k\phi(Q_\delta)].
 \tag{Campo-suave}
$$
En efecto, en (Campo-finito) tomamos $\ell=\lfloor\delta n\rfloor$ y centros $\lfloor nx_i\rfloor$. El primer miembro converge por (Perfil-promediado). Cada término del segundo corresponde a la integral contra la medida de §1 sobre las celdas $[a/n,(a+1)/n)\times[b/n,(b+1)/n)$ de los dos bloques, con factor $n^2/\ell^2$ y signo de $b-a$. Se desplazan los bordes una distancia $O(1/n)$ y los de la diagonal como mucho una celda, a un costo que se anula por la dominación espacial. En compactos de perfiles las medias convergen uniformemente por equicontinuidad, y basta el ajuste para salir de esos compactos. Las fronteras restantes son nulas. Esto da la afirmación para posiciones prescritas. En particular $A_\delta(x_i,x_i)=0$.

Aplicando la fórmula a $\phi=\partial_i G$ para $G$ invariante por constantes, con derivadas de órdenes uno a tres acotadas, y derivando en una posición,
$$
 c\,\partial_{x_i}\mathbb E_*G((X(x_k))_k)
     =\sum_{k\ne i}\mathbb E_*[A(x_i,x_k)\partial_{ik}G((X(x_j))_j)]
 \tag{Derivada}
$$
en distribuciones. Para $\delta>0$ la derivación ordinaria bajo la esperanza es lícita por los momentos de la oscilación en compactos. Después los promedios de $A$ convergen a $A$ en toda norma finita local del producto por continuidad de traslaciones y las medias de $X$ convergen por continuidad con dominación de la oscilación. De aquí el paso a $\delta\downarrow0$ en distribuciones. Una convolución en las alturas extiende la identidad a $G$ de clase $C^2$ con primeras y segundas derivadas acotadas, manteniendo la invariancia. La esperanza continua es localmente Lipschitz en las posiciones pues el lado derecho es esencialmente acotado. Para campos que no son gradientes, (Campo-suave) y el mismo paso en el lado derecho definen el límite distributivo del producto regularizado con $Q_\delta'$. No se infiere una integral estocástica respecto de $X$.

## 3. Orden convexo

Los incrementos de $X$ son estacionarios. A una traslación real se la aproxima por una de la malla de paso $1/n$, con reanclaje, y se aplica el ajuste. También tienen media cero por integrabilidad uniforme. Para $G(z_1,z_2)=\varphi(z_2-z_1)$ con $\varphi$ convexa de clase $C^2$ con derivadas primera y segunda acotadas, $\partial_{21}G=-\varphi''$. El signo de $A(x_2,x_1)$ es negativo para $x_2>x_1$. Al integrar en la primera posición contra un test no negativo de integral uno y escribir $t=x_2-x_1>0$, resulta
$$
  \frac d{dt}\mathbb E_*\varphi(X(t))\ \ge\
                \frac{j}{2c}\mathbb E_*\varphi''(X(t))
$$
en distribuciones. No se evalúa el núcleo sin promediar en $x_1=0$. Para $t<t_0$ se reemplaza $\varphi$ por su convolución con la normal centrada de varianza $(t_0-t)j/c$. En cada subintervalo compacto interior la función de $t$ es suave en las normas de sus derivadas y en la norma ponderada por $(1+|x|)^{-1}$ para sus valores. La regla del producto distributiva se sigue primero para combinaciones finitas de funciones fijas con coeficientes de tiempo suaves, y en general por aproximar en clase $C^1$ mediante interpolación lineal temporal y convolución. El término de tiempo cancela exactamente el del calor. Equivalentemente se integra por particiones usando la desigualdad a prueba congelada en cada segmento y la derivada explícita en el extremo derecho. El error tiende a cero por continuidad uniforme de las esperanzas en ambos tiempos en compactos interiores. Por continuidad hasta los extremos se concluye
$$
   \mathbb E_*\varphi(X(t_0))\ge
        \mathbb E\varphi\big(\sqrt{j t_0/c}\,\mathcal N\big),
                     \qquad\mathcal N\sim N(0,1).
$$
Se incluyen las partes positivas respecto de todo nivel por suavización, luego el orden convexo completo por igualdad de medias y aproximación por máximos de rectas soporte. El semieje opuesto se obtiene por incrementos estacionarios y reflexión de la función. Para el paso a (SubirLibre) basta también (Viaje) y (Poisson-cx) antes de esta construcción.

## 4. Comprobación de las dos temperaturas en el continuo

Verifico el orden de límites de V248 adaptado por V154. Sean $N,\alpha,\beta$ fijos y $d_0>1$. En la notación de [N087](../prueba/30_maximos.md) tomemos $g(t)=\max(-1,\min(1,t/d_0))$ y los promedios $F,p,V$ en $Q_\delta$. La densidad interior es $w_x(s)=\mathbf1_{[x,x+1]}(s)e^{\alpha(Q_\delta(s)-F(x))}$. Definimos
$$
 \bar A_\delta(x,y)=\iint w_x(s)w_y(t)A_\delta(s,t)\,ds\,dt .
$$
Aplicamos (Campo-suave) a la malla de centros y desplazamientos de N087. El álgebra de (Ciclo-finito) vale ahora sin resto con $T_s=Q_\delta'(s)$ y matriz $A_\delta(s,t)$. Para $\delta$ fijo, esta matriz es continua en $(s,t)$ para casi todo perfil y su supremo en el compacto se domina por $\delta^{-2}$ veces la integral de $|A|$ en un compacto ampliado. El primer miembro converge por la misma cota de oscilación de N087, el segundo por esta cota de supremo y convergencia de las cuadraturas. Se obtiene
$$
  c\,\mathbb E_*\int_0^N p(x)V(x)F'(x)\,dx
   =\frac{\beta}{3}\mathbb E_*\iiint p(x)p(y)p(z)
                           J_{\bar A_\delta}(x,y,z)G(x,y,z)\,dx\,dy\,dz.
$$
La integración por partes del primer miembro da un minorante $-cP_2/(\beta d_0)$, ahora con distancia de corte $d_0$.

En el segundo miembro $A_\delta\to A$ en norma dos local del producto. Si $H$ es la seminorma de Hölder de orden $1/3$ de $X$ en el compacto ampliado, tanto $Q_\delta$ como $F$ tienen esa seminorma a lo sumo $H$, por traslación de las ventanas. Para una función $f$ con la misma cota en un intervalo de longitud $D>0$, la densidad proporcional a $e^{a f}$, $a>0$ fijo, se acota por $C_{a,D}(1+H)^3$. Se integra hasta distancia $\min(D,(1+aH)^{-3})$ de un máximo, con pérdida a lo sumo un factor $e$. Por (Difusivo), $H$ tiene todos los momentos fijos. Basta el encadenamiento de (Perfil) con $p>6$, con suma de costos $O(2^{k(1/3+1/p-1/2)})$ al nivel $k$. Esto controla por Hölder el producto de las densidades contra $A_\delta-A$, y después basta convergencia dominada contra $A$. No hace falta un control uniforme al crecer $\alpha$ en este paso.

Una vez $\delta\downarrow0$ las ventanas de $w_x$ tienen longitud uno y se calculan con $X$. Para $x<y<z$ con $z-x\le d_0$, $G=0$. Si $z-x>d_0$, $G\le0$ y al ordenar las tres muestras $s<t<u$ se integra $J_A(s,t,u)$ contra el determinante de las densidades. Por (Triángulo-límite) el primer factor es al menos $j/2$ casi en todas partes. El segundo es no negativo, pues las ventanas extremas disjuntas y los menores no negativos de orden dos dan exactamente la expansión de N087. Si ambos huecos son al menos $d_0$, el determinante integra uno en el dominio ordenado y $G=-1$. La simetría del producto da como mayorante $-\beta j P_3/6$. El lado de $P_2$ converge por acotación de probabilidades. Así
$$
                  P_2\ge(3+6c/(\beta^2 j d_0))^{-1}.
$$
Con $d_0=2$, $\beta=1$, el paso a $\alpha\to\infty$ de N087 cierra (Pocos). Esta deducción confirma el mecanismo del tomo I. N087 evita en cambio el manejo de un núcleo definido casi en todas partes.
