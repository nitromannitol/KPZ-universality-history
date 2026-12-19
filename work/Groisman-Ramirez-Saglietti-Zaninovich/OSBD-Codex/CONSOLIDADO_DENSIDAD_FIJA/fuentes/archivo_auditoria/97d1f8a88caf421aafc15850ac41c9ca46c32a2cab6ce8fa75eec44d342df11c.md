# Del máximo libre a una semilla prescrita

Antes de usar curvatura obtenemos simultáneamente para todos los pares de filas en $[0,\lceil T\rceil]$ de separación $n$ con $n/T\in K\Subset(0,1)$, a $T\ge1$,
$$
 \mathbb P\left\{\max_{i,j:\,j-i=n,\ n/T\in K}
  |H_{0,T}(i,j)-T G(n/T)|>z\right\}
 \le C_K(1+T)e^{-d_K z^2/T},\qquad 0\le z\le T .
 \tag{Puntual}
$$
En el máximo se entienden incluidas todas las separaciones indicadas. Si se usa $H^+$ se puede admitir todo $z\ge0$ con $\min(z^2/T,z)$ en el exponente. En particular el error máximo con ese piso tiene norma $p$ acotada por $C_{K,p}\sqrt{T\log(\mathrm e+T)}$ para cada $p$ finito.

## Erosión de ambos extremos

Escribamos $\mathcal G(t,x)=\inf_r\{tv(r)-rx\}$, homogénea y cóncava. Es finita para $0\le x\le t$ y $-\infty$ fuera por las cotas lineales para $v$. Sea $J(r)=v(r)-r/2$, entre $1+|r|/2$ y $C(1+|r|)$. Fijamos $L^2=\log(\mathrm e+T)+u$ con $0\le u\le b_0 T$ y $\delta_t=L\sqrt t$. Usamos $t=T,(2/3)T,\ldots$ hasta el primer tiempo $\le100 C_0^2 L^2$ inclusive. Tomamos primero las constantes de las estimaciones, luego $b_0$ pequeño y $T$ grande para que el primer nivel supere ese umbral.

Para cada tiempo no terminal pedimos en su losa final de duración $\tau=t/3$, simultáneamente para todo destino de la ventana y todo $r\in\mathbb R$, que el máximo afín $W$ satisfaga
$$
             |W(r)-\tau v(r)|\le e J(r),\qquad e=K_0\delta_\tau .
 \tag{Losa-afín}
$$
Incluimos la duración total $T$ con el mismo tipo de tolerancia. Por (Afín) el fallo cuesta $O(e^{-u})$ en total. En efecto, en la variable $\lambda=r/(1+|r|)$ el máximo dividido por $1+|r|$ es el máximo de $(1-|\lambda|)A(q)+\lambda q$ sobre desplazamientos viables, con $A(q)$ su premio óptimo. Su constante de Lipschitz es $\le2M_\tau$, que es $O(\tau)$ salvo error exponencial. Para $v/(1+|r|)$ la cota es absoluta por esperanza y límite. Usamos una malla de paso $\le T^{-2}$ y $O(T^2)$ puntos hasta esa distancia de los bordes. En las pruebas con media tolerancia el exponente es $\ge d K_0^2L^2$ si $C_0$ es suficientemente grande frente a $K_0$. Fijar primero $K_0$ grande absorbe la unión polinómica, incluidos los niveles y destinos.

Probaremos desde el nivel terminal hacia arriba, en cada $[0,t]$ y para todos los pares ordenados de la ventana, que
$$
             H_{0,t}(i,i+n)\ge
             \mathcal G(t-C_0\delta_t,n-C_0\delta_t/2).
 \tag{Erosión}
$$
En el último tiempo los casos no vacíos tienen $1/20\le n/t\le19/20$ y el lado derecho es $\le \mathcal G(t,n)-t/10$ por $J\ge1$. Como $t>(200/3) C_0^2L^2$, (Forma) a tolerancia fija y la unión sobre pares cuestan en total $O(e^{-u})$ para $C_0$ suficientemente grande.


## Dos desplazamientos óptimos

En el paso de $h=2t/3$ a $t$ sea
$$
 A=\tau+e,\quad B=h-C_0\delta_h,\quad
 x=\frac{n-C_0\delta_h/2+e/2}{A+B},\quad q_*=Ax-e/2 .
$$
Se tiene $A\le B\le2A$ y $C_0(\delta_t-\delta_h)\ge(1+2B/A)e$. Basta $C_0\ge20K_0$ y $t>100 C_0^2 L^2$, pues el lado izquierdo es $C_0(1-\sqrt{2/3})\delta_t$ y el derecho a lo sumo $5K_0\delta_t/\sqrt3$. Para un lado derecho finito en (Erosión),
$$
 \min(x,1-x)\ge\frac{C_0(\delta_t-\delta_h)+e}{2(A+B)}
           \ge e/A,\qquad e/2\le q_*\le\tau-e/2 .
$$
El desplazamiento viable máximo desde el destino hacia atrás es al menos $\tau-e/2$, por la cota inferior de (Losa-afín) dividiendo por $r$ y enviando $r\to+\infty$. El mínimo de $W(r)-rq_*$ se alcanza a precio finito aun en el borde de viabilidad por ser máximo de finitas rectas con pendientes que encierran el cero. En un minimizador $r$ existen dos desplazamientos óptimos $q_-\le q_*\le q_+$, que pueden coincidir.

Escogemos $q$ el más cercano de ambos a $q_*$. Entonces
$$
 y=q_*+(A/B)(q_*-q)\in[q_-,q_+],\qquad
 y+e/2=(A/B)(n-q-C_0\delta_h/2).
$$
La cota superior de (Losa-afín) **para todos los precios** implica que el premio óptimo para un desplazamiento viable $k$ es $\le\mathcal G(A,k+e/2)$. Para $q_\pm$ ese premio es $W(r)-rq_\pm$. Por concavidad $\mathcal G(A,y+e/2)\ge W(r)-ry$. En particular $0\le n-q-C_0\delta_h/2\le B$ y el punto de corte está en la ventana. Concatenando con el tramo inicial de la inducción obtenemos
$$
 \begin{aligned}
 H_{0,t}(i,i+n)&\ge W(r)-rq+(B/A)\mathcal G(A,y+e/2)\\
       &\ge (1+B/A)W(r)-r(q+(B/A)y)\\
       &\ge tv(r)-rn-[C_0\delta_h+(1+2B/A)e]J(r)\\
       &\ge\mathcal G(t-C_0\delta_t,n-C_0\delta_t/2).
 \end{aligned}
$$
Se aplica una sola vez la inducción, simultánea en las filas, sin condicionar el ambiente en el precio seleccionado.

Para $n/T\in K$, reduciendo $b_0$ según $K$, la pérdida por erosión es $O_K(\delta_T)$ por concavidad local. La cota superior se obtiene de (Losa-afín) a tiempo total con un minimizador en (Dual). La sustitución $u=d z^2/T-\log(\mathrm e+T)$ con $d$ pequeño da (Puntual), usando la cota trivial si $u<0$. El error con $H^+$ no aumenta. Para $T<z\le CT$ se aplica la cota a nivel $T$ reduciendo el exponente y más allá se usa (Palabras) con la unión sobre destinos. Integrando a partir de un múltiplo grande de $\sqrt{T\log(\mathrm e+T)}$ resulta la cota de momentos.

