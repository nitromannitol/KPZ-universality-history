# Consecuencias del piso de varianza bajo (CU)

**13 de diciembre de 2026.** Se usan la ley ordinaria de la recta, [varianza](varianza.md) §§1–5, las notaciones de [G](../../notas/G/OSBD_RepQ_mejora_polinomica.md) §§11–14 y la potencia tres de [Objetivo 1](../prueba_objetivo.md) §84. Las constantes son uniformes sobre compactos interiores de pendientes. En particular se permiten sucesiones de pendientes $\rho_T\in K$. Al usar campos de premio, $H^+$ se reserva a los momentos y a la interpolación, y en las composiciones se mantiene $H=-\infty$ cuando falta acceso.

## 1. Perfil inicial, corrientes y dispersión de los incrementos

Escribimos $c=v'(\rho)$, $v=v(\rho)$ y $J_i(t)=h_i(t)-h_i(0)$, con tiempos bilaterales. (EspP) a potencia tres da los momentos de toda norma fija de los incrementos centrados de longitud $l$ acotados por $C_q\sqrt{l}$. En la interpolación espacial a escala $n$, el incremento de $x$ a $y$ dividido por $\sqrt n$ queda acotado en esa norma por $C_q\sqrt{|y-x|}$, usando la linealidad dentro de cada celda y separando a lo sumo dos fragmentos. Así hay ajuste en $C_{\rm loc}(\mathbb R)$. Si $X$ es cualquier límite de los perfiles centrados, tras extraer $\rho_n\to\rho_*$,
$$
 \frac{v(\rho_*)}{v'(\rho_*)}|y-x|
 \ \le\ \mathbb E(X(y)-X(x))^2\ \le\ C_K |y-x|,\qquad
 \|X(y)-X(x)\|_q\le C_{K,q}\sqrt{|y-x|} .
 \tag{Rugosidad}
$$
Se usa (2) de [varianza](varianza.md) con largo $\lfloor ny\rfloor-\lfloor nx\rfloor$ para $y>x$ e integrabilidad uniforme. Los incrementos son estacionarios y centrados. Por interpolación entre la primera y la cuarta norma, su primera norma es al menos $d_K\sqrt{|y-x|}$. Por centrado, cada una de las partes positiva y negativa tiene la mitad de esa esperanza. Para $x\ne y$, Cauchy–Schwarz implica que superan $\delta_K\sqrt{|y-x|}$ con probabilidad al menos $\delta_K>0$, por separado.

En la misma realización (Transporte) da para $t\ge1$
$$
 \left\|J_0(t)-tv-\sum_{i=1-\lfloor ct\rfloor}^0 T_i(0)\right\|_q
 \le C_{K,q}t^{1/3}.
$$
En particular $\operatorname{Var}J_0(t)=V_{\lfloor ct\rfloor}+O_K(t^{5/6})$ por Cauchy–Schwarz. Por (VarEntera), con $m=\lfloor ct\rfloor$ grande,
$$
 \frac{\operatorname{Var}J_0(t)}{t}
 = v+2m^{-1}\sum_{j=1}^m D_j+O_{K,\epsilon}(t^{-1/8+\epsilon}).
 \tag{VarCorriente}
$$
El piso temporal es $v$. El campo espacial se recupera en los incrementos temporales hacia adelante con inversión del argumento espacial. Con $B_n$ de (IB), para cada $A<\infty$,
$$
 \sup_{0\le s\le A}
 \left|\frac{J_0(ns)-nsv}{\sqrt n}- B_n(-cs)\right|\longrightarrow0
$$
en toda norma fija. En la malla de tiempos enteros físicos se aplica una unión en norma $q>6$ a (Transporte), con error $O(n^{-1/6+1/q})$. Redondeo e interpolación cuestan $O(n^{-1/2+1/q})$ por los momentos locales, monotonía de la corriente en una unidad y la cota para los gradientes. Se puede aumentar $q$ arbitrariamente. Para una lista bilateral se desplaza el origen al primer tiempo y se resta la lectura correspondiente al tiempo cero, por estacionariedad de los incrementos. Así, en ley, (IB) equivale a (IBQ) de [G] §11.1, con varianza temporal $c\chi$. Esta afirmación bilateral no identifica los tiempos negativos y positivos con una misma realización espacial a tiempo cero.

## 2. Campo límite y no degeneración

Tomamos $B=T^{1/3}$, $R=T^{2/3}=B^2$ y las coordenadas $i=\lfloor cTa+Rx\rfloor$, $j=\lfloor cTd+Ry\rfloor$. Por [G] §§14.1–14.3 los campos
$$
 \mathcal L_T(x,a;y,d)=
 \big[H^+_{Ta,Td}(i,j)+\rho(j-i)-T(d-a)v\big]/B,\qquad a<d,
$$
admiten límites continuos tras interpolación en compactos. Cada límite posee composición por el máximo, traslaciones en ley y losas de interiores disjuntos independientes. Para especificar las dependencias usadas aquí, (EscL) se cumple con $B^3/T=1$ por (PresionFinal) en una ampliación fija. El margen $T^{-1/4000}$ para los cambios de pendiente y las duraciones mínimas de orden $T^{9/20}$ de [G] §14.1 entran en [F] (Pu). En la malla de paso $\delta$ se emplean (IncL) a orden $q>64$ para sus $O(\delta^{-4})$ aristas y conectores en la última malla de paso comparable con $T^{-1/10}$. Su tolerancia $\delta^{1/4}B$ es mayor que la escala $(\delta T)^{1/3}$ por un factor de orden $T^{1/120}$. Acortando por dentro a tiempos enteros hay $O(T^4)$ pares de extremos posibles. Para esos conectores se toma un orden separado $Q>480$ en [F] (Pu), con error de unión $O(T^{4-Q/120})$ además del fallo exponencial de acceso. El cambio acotado del centro y el desplazamiento adicional de orden $\delta R$ cuestan $O(1+\delta B)$ en la tangente. En ésta se trunca primero el corte por (LocBl), después se usa la cola parabólica (ColL) en el límite. Desplazar tiempo y espacio puede mover una fila por redondeo, sin efecto por la aproximación uniforme. Estas estimaciones siguen válidas para pendientes variables en $K$.

En toda subsucesión se puede extraer
$$
 q_T(w)=\frac TB\left[v-\rho(c+wR/T)-g(c+wR/T)\right]
 \longrightarrow q(w)
$$
en $C^1$ local, con $q(0)=q'(0)=0$ y secantes de $q'$ entre $1/\Gamma$ y $1/\kappa$, siendo $\kappa,\Gamma$ los extremos para las secantes de $v'$ en (CU). Por dualidad y [F] (Pu) junto con el mayorante lineal,
$$
 \mathbb E|\mathcal L(x,a;y,a+s)+s q((y-x)/s)|\le C_K s^{1/3}.
 \tag{FormaL}
$$
Se fija primero $s>0$ y $x,y$ finitos. Se centra al desplazamiento exacto con su pendiente dual, eventualmente en la misma ampliación. El costo de redondeo dividido por $B$ desaparece. La constante es independiente de los valores fijados, permitiendo después tomar $s$ grande. El argumento da momentos de cada orden con la misma escala.

Por (Rugosidad) vale (AleL) con $2\alpha=1$. Recordamos el paso del §14.7. Si un límite fuese determinista sería de la forma $K_s(y-x)$. Componer $n$ veces el mismo desplazamiento y usar (FormaL) da $K_s(z)\le-sq(z/s)$. Si fuese estricta en $z$, por continuidad y convexidad uniforme el defecto frente a la tangente
$$
 -s q(z/s)-q'(z/s)(u-z)-K_s(u)
$$
tendría mínimo estrictamente positivo sobre $u$. Sumando en los $n$ desplazamientos de una descomposición de $nz$ se perdería una cantidad lineal en $n$, en contradicción con (FormaL). Por tanto el campo sería la forma completa.

Desde el equilibrio con ancla cero consideremos $Y=(h_{\lfloor csT\rfloor}(sT)+\rho\lfloor csT\rfloor-sTv)/B$, de media cero. La competencia desde cero y (Transporte) implican $\mathbb E Y^-\to0$ en tal subsucesión. Con acceso se usa el convergente $\mathcal L_T(0,0;0,s)\to0$, y sin él se usa Hölder y el fallo exponencial. Así $\mathbb E|Y|\to0$. Con el competidor desde $\lfloor R\rfloor$ se obtiene para todo $s>0$
$$
 \mathbb E X(1)^+\le s q(-1/s)\le1/(2\kappa s).
$$
Esto contradice (Rugosidad) al crecer $s$. **Ningún límite del campo es determinista.** No se presupone una ley para esos límites.

## 3. La ventana de presión y un conjunto excepcional

Bajo (CU) se cumple
$$
 \max_{|z-\rho|\le A_K b}\Delta_b(z)\ \ge\ d_K b^3 ,
 \qquad 0<b<b_K,\quad \rho\in K .
 \tag{VentL}
$$
Revisamos [G] §14.8. Si fallase elegiríamos $b\downarrow0$, $\rho\in K$ variable, $A_b\to\infty$ y $\epsilon_b\to0$ con $\Delta_b\le\epsilon_b b^3$ en la ventana. Se puede exigir $A_b b\to0$. Elegimos $l_b\to\infty$ con $\epsilon_b l_b^2\to0$ y ponemos $B=l_b/b$, $T=B^3$, $R=B^2$. Para $\theta>0$ fijo la convexidad en el parámetro y $\Delta_0=0$ dan
$$
 T\Delta_{\theta/B}(z)\le\theta\epsilon_b l_b^2\longrightarrow0 .
$$
En una cuádrupla fija la pendiente dual exacta se aparta de $\rho$ en $O(1/B)$, dentro de la ventana. La cota exponencial del premio lineal y el fallo de acceso despreciable dan, en cualquier límite extraído como en §2,
$$
 D(x,a;y,a+s)=-s q((y-x)/s)-\mathcal L(x,a;y,a+s)\ge0
$$
casi seguramente. En efecto, para un exceso $u>0$ antes del límite se paga a lo sumo $\exp(-\theta u+Ts\Delta_{\theta/B})$ más el error de acceso, con el centrado dual exacto. Se pasa al límite y después se toma $\theta\to\infty$. Basta continuidad desde puntos racionales.

Si $D$ fuese positivo con probabilidad positiva en algún punto, por traslación y continuidad existirían $s>0,w\in\mathbb R$ y $a_0,h,\pi>0$ tales que con probabilidad al menos $\pi$,
$$
 D(x,0;y,s)\ge h\quad (|x|\le a_0,\ |y-w|\le a_0).
$$
Para $n$ tramos de duración $s$ desde cero hasta $nw$, una lista óptima $x_j=jw+u_j$ satisface
$$
 D(0,0;nw,ns)\ \ge\
 \sum_{j=1}^n D(x_{j-1},(j-1)s;x_j,js)
       +(2\Gamma s)^{-1}\sum_{j=1}^n|u_j-u_{j-1}|^2 .
$$
Un defecto menor que $\delta n$ daría variación total de la lista $u$ a lo sumo $n\sqrt{2\Gamma s\delta}$. Desde cero se conserva el último redondeo en $(a_0/4)\mathbb Z$ mientras la distancia sea a lo sumo $a_0/2$, y al excederla se toma el punto de malla más cercano. Cada cambio consume al menos $3a_0/8$ de variación y su tamaño es a lo sumo la variación consumida más $a_0/4$. La variación de la lista redondeada en unidades de malla es a lo sumo $m=\lfloor C n\sqrt\delta\rfloor$, y hay a lo sumo $2^m\binom{n+m}{m}$ listas, distribuyendo módulos y signos.

Para cada lista determinista se trasladan las cajas al sitio $(j-1)w$ más el redondeo anterior y al tiempo $(j-1)s$. Por independencia de las losas, menos de $\pi n/2$ éxitos cuestan $e^{-c_\pi n}$. El logaritmo del número de listas dividido por $n$ tiende uniformemente a cero con $\delta$. Si $\delta$ es suficientemente pequeño, con probabilidad tendiente a uno todas tienen al menos $\pi n/2$ éxitos y a lo sumo $m\le\pi n/4$ cambios. En los éxitos sin cambio la caja contiene los dos sitios reales. El defecto excede entonces $\delta n$ para $\delta<h\pi/4$, lo que contradice (FormaL). Así $D=0$ y se contradice el §2.

Por convexidad de $P(b,\cdot)$ y secantes a paso $b$, (CU) y $0\le\Delta_b\le C b^3$ dan $|\partial_z\Delta_b|\le C_K b^2$ casi en todas partes, luego la cota de Lipschitz por integración. Por tanto en cada ventana de radio $(A_K+1)b$ hay un intervalo de largo al menos $d'_K b$ donde $\Delta_b(z)\ge d_K b^3/2$. En particular
$$
 \limsup_{b\downarrow0}\Delta_b(\rho)/b^3\ge d_K/2
 \quad\text{para casi todo }\rho\in K .
$$
Para justificarlo, donde falla esta última afirmación hay un entero $m$ tal que para todo $0<b<1/m$ se tiene $\Delta_b< d_K b^3/2$. Se puede cubrir este conjunto por conjuntos medibles usando umbrales racionales estrictamente inferiores a $d_K/2$, con desigualdad débil y $b$ racional por continuidad. Cada uno tiene en todo punto, a toda escala suficientemente pequeña, un agujero relativo uniforme por la ventana. No tiene puntos de densidad. La conclusión del límite superior vale a lo largo de cualquier sucesión prefijada $b_j\downarrow0$. Para excluir un punto de densidad bastan los agujeros relativos a los radios $(A_K+1)b_j$ y se usa la misma descomposición numerable con umbrales racionales. El conjunto excepcional puede depender de la sucesión. Esta prueba de (VentL) no da el inferior central para cada $b$.

## 4. Relojes futuros y colas en tándem

Con $\mathcal V(T)=\mathbb E\operatorname{Var}(J_0(T)\mid\eta(0))$ y
$K_m=\mathbb E\operatorname{Var}(h_{-m}(0)-h_0(0)\mid \mathcal A_m)$, donde $\mathcal A_m$ es la trayectoria bilateral de la corriente de entrada en $-m$, se cumple
$$
 \boxed{\quad\mathcal V(T)\asymp_K T^{2/3},\qquad K_m\asymp_K m^{2/3}.\quad}
 \tag{RuF}
$$
La cota superior de $\mathcal V$ usa la predicción de §1 y (Transporte). Para $K_m$ usamos $\rho m+J_{-m}(-m/c,0]-vm/c$ como predictor de la suma sin centrar, con la misma estimación característica entre $(-m,-m/c)$ y $(0,0)$. En ambos casos el error en cualquier norma fija $q\ge1$ es $O_{K,q}(T^{1/3})$ o $O_{K,q}(m^{1/3})$, también al usar la mejor predicción en segunda media, por Jensen y la desigualdad triangular.

Para el minorante seguimos [G] §14.9. Si $\mathcal V(T)/B^2\to0$, tomemos dos futuros independientes desde un mismo perfil anclado y $Y_T,\widetilde Y_T$ como $Y$ de §2 a $s=1$. Por traslación se tiene
$\mathbb E|Y_T-\widetilde Y_T|^2=2\mathcal V(T)/B^2$.
El par del primer $Y_T$ y el perfil inicial es independiente del campo de premios del segundo futuro. Para hacer bilateral este último campo, prolongamos sus relojes a tiempos negativos con una familia independiente de todo lo anterior. Extrayendo un límite conjunto, por la competencia de cada sitio inicial $\lfloor -Rz\rfloor$ y el acceso para cada $z$ racional fijo, se obtiene
$$
 \mathcal L(-z,0;0,1)\le Y-X(-z)
$$
simultáneamente en los racionales, con independencia de $\mathcal L$ respecto del par $(Y,X)$. Por tanto, si $-D(z)$ es el supremo esencial del miembro izquierdo, es finito, $Y-X(-z)\ge-D(z)$ casi seguramente y $D(z)\ge0$ por centrado. Se deduce
$$
 2(D(z)+D(w))\ \ge\ \mathbb E|X(-z)-X(-w)|
 \ \ge\ d_K\sqrt{|z-w|}.
$$
Una sucesión minimizante de $D$ es acotada al comparar con $w=0$. Pasando a un punto de acumulación $z_*$ y usando $\inf D\le D(z)$, por traslaciones racionales y continuidad,
$$
 \mathcal L(x,l;y,l+1)\le -d\sqrt{|y-x-z_*|}
      \qquad(x,y\in\mathbb R,\ l\in\mathbb Z).
 \tag{Restriccion}
$$

Para controlar los saltos grandes de un óptimo, sea $U_{i,j}$ el supremo de $\mathcal L(x,0;y,1)$ en $[i,i+1]\times[j,j+1]$. Se tiene $\mathbb E e^{U_{i,j}}\le C e^{-d(j-i)^2}$ uniformemente. En efecto para $i,j$ fijos se usa la pendiente dual de $c+(j-i)R/T$ en el campo discreto. Al volver a la central, la pérdida en unidades $B$ es al menos $d'(j-i)^2-C'|j-i|-o(1)$ por (CU). El máximo sobre destinos de la recta centrada en la nueva pendiente tiene momento exponencial uniforme, prolongando el ganador durante $T$ a un destino fijo a distancia $O(R)$ de su característica. El puente independiente pierde a lo sumo $CB$ con probabilidad condicional al menos $1/2$ por [F] (Pu) y (CU). El premio lineal prolongado está controlado por $2T\Delta_{1/B}=O_K(1)$. Se usa $-\infty$ en falta de acceso y se pasa al límite con exponencial truncada. Las constantes valen tras tomar el límite a índices fijos y después se puede sumar en ellos.

Por independencia de las losas, para etiquetas enteras $i_l$, $i_0=0$, se tiene
$$
 \mathbb E\exp\left\{\sup_{i_1,\ldots,i_n}
 \sum_{l=1}^n[U^{(l)}_{i_{l-1},i_l}+(d/2)|i_l-i_{l-1}|^2]\right\}
 \le e^{Cn}.
$$
Basta sumar sobre los incrementos. Así el supremo es a lo sumo $(C+1)n$ salvo probabilidad $e^{-n}$. Para $0<|w|\le1$ fijo, (FormaL) da $\mathcal L(0,0;nw,n)\ge-C_2 nw^2$ con probabilidad tendiente a uno al crecer $n$. Tomando un óptimo por (CompL) y sus sitios redondeados hacia abajo como etiquetas, los incrementos reales $u_l$ cumplen, con probabilidad tendiente a uno,
$$
 \frac1n\sum_l u_l^2\le C_3,\qquad
 \frac1n\sum_l|u_l-z_*|^{1/2}\le C_4 w^2 .
$$
La segunda cota usa (Restriccion). Interpolando con pesos $2/3,1/3$ en los momentos de orden $1/2,2$, resulta $|w-z_*|\le C_5 |w|^{4/3}$. Las constantes son independientes de $w$, pudiendo depender de $z_*$. La desigualdad determinista para cada $w$ obliga primero a $z_*=0$ y después es imposible. Esto da el minorante de $\mathcal V$ incluso en pendientes variables.

Para transferirlo basta la mitad superior de [G] (FutQ). Fijemos $\varepsilon>0$ con $c+\varepsilon<1$ uniformemente y $T=m/(c+\varepsilon)$. Condicionamos en todos los relojes hasta cero y además en la trayectoria de los relojes en filas $i\le-m$ a todo tiempo. El incremento $J_{-m}(T)$ y la suma inicial en $(-m,0]$ están fijados. Por conservación, la varianza condicional media de $J_0(T)$ es la de la suma final, a lo sumo $K_m$ por unilateralidad y estacionariedad. Por otro lado restringir el cálculo de $J_0(T)$ a orígenes entre $-m+1$ y $0$ da una variable con la misma proyección sobre esta información que sobre la historia hasta cero, pues sólo usa las últimas $m$ filas en el futuro. El reemplazo cuesta menos que cualquier potencia inversa en segunda norma, por (OriM) a distancia $\varepsilon T$ y $0\le J_0^{\rm restr}\le J_0$ con momentos polinómicos. La proyección sobre la historia hasta cero coincide con la condicionada en $\eta(0)$ por independencia de los relojes futuros. Pitágoras aplicado a las dos proyecciones da $\mathcal V(T)\le K_m+O_{K,q}(T^{-q})$ para cada $q$ fijo. Esto prueba (RuF).

En particular dos futuros independientes con entrada común presentan una diferencia de corrientes de módulo al menos $d_K T^{1/3}$ con probabilidad al menos $d_K$, por el segundo momento y el cuarto momento. Lo mismo vale para las dos salidas espaciales en tándem al fijar la trayectoria de entrada común, en probabilidad promediada en la entrada. Como $v>1$ por $v\ge1$ y $v'(\rho)>0$ en un punto interior, por (Cola) de [A] el condicionamiento se puede realizar repitiendo independientemente los relojes de las últimas filas. Las conclusiones no requieren una cota inferior para cada realización de la entrada.
