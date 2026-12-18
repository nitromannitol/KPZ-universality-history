# Revisión independiente de [143] · Tercer término individual

**Dictamen favorable.** El desarrollo lateral [143, (1)] y el valor de $c_{\rm ind}$ son correctos. Verifiqué la normalización del retorno de [03], los restos antes de integrar, los dos cálculos por el generador, las sumas de la posición y la inversión final. La única precisión que sugiero atañe al significado de derivar término a término en el punto crítico. La prueba del desarrollo de Taylor es suficiente. En §3 doy una verificación adicional por diferencias finitas si se quiere afirmar también derivabilidad ordinaria de orden dos.

Revisé [143](143_tercer_termino_del_costo_individual.md), SHA-256 07b2bb9c6347b9673d971b258013ce3b22ebb1cf3e9a04a5563ff3c1dde949a1, con [03](03_puente_todas_las_escalas.md), [114, §1] y el enunciado de [142, (3)]. El cálculo de la contribución individual es independiente de [142]. La última implicación sobre la forma usa esa reducción como entrada.

## 1. Normalización de [03]

Para la forma $(m,m,n)$ con $0\le n\le m$, la fórmula de reflexión a partir de $(2,1,0)$, o la de ganchos, da el multinomial de $(m,m,n)$ multiplicado por
$$
 R_{m,n}=\frac{(d+1)(d+2)}{(m+1)^2(m+2)},\qquad d=m-n.
$$
En la cuenta de palabras de [03, §1], el retorno a $I=0$ y al mismo $J$, sin bajar de su nivel inicial, exige totales $(m,m,n)$. El tableau de inserción de las dos letras $Q,N$ queda determinado por la forma $(m,n)$ y el contenido $(m,n)$. El registro con los instantes de $P$ da la cuenta anterior. En la representación por tres procesos de Poisson independientes, de tasas $\mu,\mu,1$, la masa a tiempo $t$ es el producto de las tres masas en $m,m,n$ por $R_{m,n}$. Integrando el factor exponencial por la potencia $t^{2m+n}$ se obtiene
$$
 F(m,m,n)\frac{\mu^{2m}}{(2\mu+1)^{2m+n+1}}.
$$
La serie de palabras evaluada en las probabilidades de las letras es $(2\mu+1)G_\mu$. Para pasar de la probabilidad de llegada a la ocupación se multiplica por el tiempo medio de permanencia $1/(2\mu+1)$.

Para verificar el uso de [03, (7)], llamo $a=\mu/(2\mu+1)$ a la probabilidad de cada una de las primeras dos letras, reservando $x=\mu-1$ para [143]. Hasta el primer acceso a $R$ no se permite $N$. Para descender luego de $R$ a $R-1$ sólo puede usarse $Q$ con $I=0$, y en el nuevo acceso $I$ sigue siendo cero. El movimiento entre esos descensos y regresos da la serie geométrica de [03, (3)]. La masa de su razón es a lo sumo $a(2\mu+1)G_\mu=\mu G_\mu<1$ cerca de uno, por continuidad y el valor de $G_1$ comprobado abajo. La recursión reescalada tiene $U_0=0,\ U_1=1,\ U_{j+1}=(2+1/\mu)U_j-U_{j-1}$. Para $D_j=U_{j+1}-\mu G_\mu U_j$ se verifica
$$
 \frac{U_j}{D_j}-\frac{U_{j-1}}{D_{j-1}}
 =\frac{U_j^2-U_{j-1}U_{j+1}}{D_jD_{j-1}}
 =\frac1{D_jD_{j-1}}.
$$
La raíz mayor es $z=1+(1+\sqrt{1+4\mu})/(2\mu)>1$. La suma desde $j=1$ da exactamente $\kappa_D=(z-\mu G_\mu)^{-1}$. No intervienen aquí los aproximantes a horizonte finito de [03, §3].

## 2. Taylor bajo la integral y en la serie

Para $\mu=1+u$, $0\le u\le x\le1/2$, sea $Z=m-\mu t$. La tercera derivada del producto de las dos masas en $m$, dividida por ese producto, es
$$
 L^3-6mL/\mu^2+4m/\mu^3,\qquad L=2Z/\mu .
$$
Para $t\ge1$ su módulo es $\le C(t^{3/2}+|Z|^3)$, usando $t|Z|\le C(t^{3/2}+|Z|^3)$. En $m<t/2$ el costo exponencial de Chernoff absorbe todas las potencias. Para $m\ge t/2$ se quita una masa a costo $Ct^{-1/2}$, el denominador de $R_{m,n}$ da $Ct^{-3}$, y la suma de módulos queda acotada por
$$
 Ct^{-7/2}\mathbb E[(1+Z^2+Y^2+u^2t^2)(t^{3/2}+|Z|^3)],
$$
con $Z,Y$ ahora dos Poisson centrados independientes de medias originales $\mu t,t$. Los momentos absolutos de orden $j\le5$ son $O(t^{j/2})$ por los momentos pares hasta seis. Se obtiene $Ct^{-1}(1+u^2t)$. En $0\le t\le1$ basta $R_{m,n}\le1$ y momentos ordinarios uniformemente acotados. A tiempo fijo las series y sus derivadas convergen localmente de forma uniforme por los factoriales.

Para $x>0$ y $0\le t\le x^{-2}$ el resto integrado es a lo sumo
$$
 Cx^3\left(1+\int_1^{x^{-2}} (t^{-1}+x^2)\,dt\right)
       =O(x^3\log(2/x)).
$$
Para $t>x^{-2}$, la función en $1+x$ se integra a costo $O(x^3)$ por $t^{-5/2}(1+x^2t)$. Para cada $r=0,1,2$ el término de Taylor en uno cuesta $O(x^3)$ por
$$
 x^r\int_{x^{-2}}^\infty t^{(r-5)/2}\,dt
      =\frac{2x^3}{3-r}.
$$
Los tres coeficientes se integran en todo el semieje con suma de módulos finita por [03, (5)] en $u=0$. Para un par $m,n$ la integral es una gamma, derivable término a término. La primera derivada logarítmica en uno es $2(d-1)/3$, la segunda $-2m+4(3m-d+1)/9$. Al sumar el cuadrado de la primera se recupera el multiplicador $4(d^2-3d+2)/9-2m/3$ de [143, (3)]. Ésta es la suma que multiplica $x^2/2$.

## 3. Alcance de la derivación

La frase «Las derivadas de orden hasta dos en uno se pueden sumar e integrar término a término» es válida para calcular los coeficientes del Taylor ya justificado. Para evitar una lectura más fuerte basta escribir «Para cada coeficiente del polinomio de Taylor integrado, [03, (5)] en $u=0$ permite intercambiar la suma de las derivadas con la integral». La cota en (5) para $r=2$ y $u>0$ contiene $u^2t^{-1/2}$, que no daría por sí sola un dominante integrable en un entorno de uno.

También comprobé la derivabilidad clásica hasta orden dos agrupando en $m$. Para $\theta=1/(2\mu)$, $k=2m+1$, $N_k$ con función generadora $(1+\theta(1-z))^{-k}$ y $h_m(n)=(m-n+1)(m-n+2)\mathbf 1_{n\le m}$, la suma a $m$ fijo es
$$
 \frac{\binom{2m}{m}}{4^m(m+1)^2(m+2)}
               \theta\,\mathbb E_\theta h_m(N_k).
$$
Resulta de usar la masa $\binom{k+n-1}{n}\theta^n/(1+\theta)^{k+n}$. Derivando la generadora se tiene
$$
 \partial_\theta \mathbb E_\theta h_m(N_k)=k\mathbb E_\theta\Delta h_m(N_{k+1}),
 \qquad
 \partial_\theta^2 \mathbb E_\theta h_m(N_k)
        =k(k+1)\mathbb E_\theta\Delta^2 h_m(N_{k+2}),
$$
donde $\Delta r(n)=r(n+1)-r(n)$. Son identidades de sumas finitas. Aquí $\Delta h_m(n)=-2(m-n+1)_+$ y $\Delta^2 h_m(n)=2\mathbf1_{n\le m}$, incluido el extremo $n=m$. Las tres expresiones antes del prefactor combinatorio son $O((m+1)^2)$ con sus factores $k$ y $k(k+1)$ y en compactos de $\theta$. El prefactor es $O((m+1)^{-7/2})$, de modo que hay convergencia uniforme hasta orden dos. Esto confirma que [143, (3)] es también la segunda derivada de $G_\mu$ en uno.

## 4. Ocupación, generador y paso al límite

Para $\mu=1$ y posiciones estrictas desde $(2,1,0)$, el borde $a=1$ consiste exactamente en $(m+2,m+1,n)$, $m\ge n\ge0$, con $b=d+1$. El peso $W_{m,n}$ es la ocupación en tiempo continuo, con permanencia media $1/3$. La transición letal de tipo dos tiene intensidad uno. No corresponde dividir los sumandos de Dynkin por tres otra vez.

Los incrementos de $b$ para los tres saltos son $0,1,-1$. Los de $b(2a+b)$ son $2b,2a-1,-2a-2b+1$. Ambas sumas son cero. En $b=1$ el salto letal de tipo tres ya llevaría el polinomio a cero. En $a=1$ el de tipo dos habría dado $b+1$ y $(b+1)^2$, respectivamente. En el proceso matado la corrección es por tanto el opuesto de esos dos valores, también en $a=b=1$. Los valores iniciales son $1,3$.

En horizonte acotado se puede parar además al llegar a $L$ saltos y luego enviar $L$ a infinito por dominación con el conteo de tasa tres. Para el límite de tiempo, la reflexión de caminos que chocan produce el determinante con columnas de partida $2,1,0$. Extrayendo los factores de Poisson queda $t^{-3}$ por el determinante de filas $(y_i(y_i-1),y_i,1)$, que vale $\prod_{i<j}(y_i-y_j)$. Las diferencias se pueden escribir en variables centradas. El término superviviente de Dynkin es $O(t^{-1})$ para $b$ y $O(t^{-1/2})$ para el segundo polinomio por los grados cuatro y cinco, respectivamente, tras incluir el determinante. Las integrales del opuesto del generador son crecientes. Se concluye
$$
 \sum (d+2)W_{m,n}=1,\qquad
 \sum(d+2)^2 W_{m,n}=3,\qquad
 \sum dW_{m,n}=1-2G,\quad \sum d^2W_{m,n}=4G-1.
$$

## 5. Cálculo de las sumas en $m$

Recalculé las dos identidades de [03, §4] que entran en [143]. Para $p_m(n)=\binom{2m+n}{n}(2/3)^{2m+1}3^{-n}$, se tiene $(n+1)p_m(n+1)=(2m+n+1)p_m(n)/3$. Restando $3(m+1)/2$ al polinomio $(m-n+1)(m-n+2)$ queda
$$
 n f(n)-(2m+n+1)f(n+1)/3,\qquad f(n)=3(n-m-2)/2.
$$
La suma ponderada telescopa hasta $(3m+1)p_m(m)/2$. Sustituyendo el prefactor de §3 en $\theta=1/2$ resulta
$$
 \sum_{n=0}^m W_{m,n}=(A_m-A_{m+1})F_m+b_m .
$$
El evento de hasta $m$ fracasos antes del éxito $2m+1$ con probabilidad de éxito $2/3$ es el de hasta $m$ fracasos en $3m+1$ ensayos. Para $X\sim{\rm Bin}(3m-2,1/3)$, al añadir tres ensayos se obtiene
$$
 27(F_m-F_{m-1})=8\Pr(X=m)-7\Pr(X=m-1)-\Pr(X=m-2).
$$
Dividiendo por $\Pr(X=m-1)$ las razones de los extremos son $(2m-1)/(2m)$ y $(m-1)/m$, incluida la segunda razón nula para $m=1$. Queda $A_m(F_m-F_{m-1})=-b_{m-1}/9$.

Para corroborar el término constante de [03], la suma por partes con $A_0=1/2,\ F_0=2/3$ da $G=1/3+(8/9)\sum b_m$. El cociente $C_{m+1}/C_m=(m+1/3)(m+2/3)/(m+1)^2$ verifica $r_m C_m-r_{m+1}C_{m+1}=6b_m$ con el $r_m$ numérico de [03, §4]. Como $r_0=9$ y $mC_m\to c$ por Stirling, la diferencia de extremos da $G=5/3-9c/2$.

Para el nuevo momento, $A_{m+1}/A_m=(m+1/2)/(m+2)$ da la cola $\sum_{j\ge m} A_j=2(m+1)A_m$ por diferencias y $m A_m\to0$. La suma por partes da $\sum A_m F_m=2/3-2T/9$, donde $T=\sum(m+2)b_m$. Es importante el $(m+2)$ después de desplazar el índice. Por el cociente de $C_m$ la segunda telescopía tiene término general
$$
 (27m+9)C_m-(27m+36)C_{m+1}
 =(3m+1)\left(9-\frac{(3m+4)(3m+2)}{(m+1)^2}\right)C_m
 =6(m+2)b_m.
$$
El borde en infinito vale $27c$, de modo que $T=(9-27c)/6$. Finalmente $m(A_m-A_{m+1})=3A_m/2-2(A_m-A_{m+1})$ da
$$
 \sum mW_{m,n}=1-2G+2T/3=6c-4/3 .
$$
Se tiene $A_m=O(m^{-3/2})$ y $b_m=O(m^{-3})$. Estas operaciones son absolutamente convergentes. Los resultados de §§4–5 dan $G'_1=2/3-2G$ y $G''_1=4(12G-4)/9-2(6c-4/3)/3=8-28c$.

## 6. Constantes, control numérico y alcance físico

Para $z(\mu)$ de §1 obtuve $z'(1)=-1/2-3/(2\sqrt5)$ y $z''(1)=1+13/(5\sqrt5)$. En $z-\mu G_\mu$ resultan
$$
 z(1)-G=\kappa^{-1},\qquad
 z'(1)-G-G'_1=-A,\qquad
 z''(1)/2-G'_1-G''_1/2=B.
$$
En particular $B=-5/6+13/(10\sqrt5)+5c$. La inversión da $\kappa+\kappa^2Ax+(\kappa^3A^2-\kappa^2B)x^2+O(x^3\log(2/x))$. Multiplicar por $x^2(1-2x+3x^2+O(x^3))$ da el segundo coeficiente $-b_P$ con las constantes de [114] y
$$
 c_{\rm ind}=3\kappa-2\kappa^2A+\kappa^3A^2-\kappa^2 B
            =0.7358731755776967760\ldots .
$$
El resto es $O(\lambda^{-5/2}\log\lambda)$. Como control aparte recalculé las constantes con aritmética decimal de 60 cifras y comprobé con racionales las dos identidades de $F_m$ y las dos telescopías de $C_m$ para $0\le m\le100$, comenzando en uno para la diferencia de $F_m$.

Con [142, (3)] como entrada, tomando $\ell=\lambda$ y $0<\epsilon<1/100$ se tiene
$$
 \lambda^2(v(\lambda)-v_2(\lambda))+\lambda^2J_M(U)
   = c_{\rm ind}+O_\epsilon(\lambda^{-1/100+\epsilon}
                             +\lambda^{-1/2}\log\lambda).
$$
El signo y la equivalencia final de [143] son correctos para cualquier elección determinista admisible $U=U_\lambda$ de [142]. El resultado individual no implica por sí mismo la convergencia del término de vecinas ni el valor del tercer coeficiente de la forma física.
