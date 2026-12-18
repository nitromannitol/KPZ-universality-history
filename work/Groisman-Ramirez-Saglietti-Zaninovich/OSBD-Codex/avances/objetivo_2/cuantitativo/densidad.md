# Densidad analítica del origen con un sumando browniano

Para una sola línea de Airy y una entrada browniana la relación entre la densidad de la posición y la segunda derivada de la varianza se estudia en [*Integration by Parts and the KPZ Two-Point Function*, fórmulas (1.6)–(1.7)](https://arxiv.org/pdf/2007.07726#page=4). Aquí damos un control de regularidad por una inclinación en ventanas finitas. Usaremos solamente estacionariedad, la localización y la unicidad de [maximizador](maximizador.md). La aplicación a OSBD es la regularidad del perfil límite en [covarianza](covarianza.md).

## 1. Inclinación y extensión compleja

Tomamos $X$ de (SumasAiry) con $f=0$, $|\lambda|$ separado de cero y las demás restricciones compactas de aquella nota. Sea $Z$ la posición del máximo, $F$ su función de distribución. Entonces $F$ se extiende a una función entera, con
$$
     |F(z)|\le C \exp(C|z|^3),\qquad
             |F^{(j)}(x)|\le C_j e^{-d|x|^3}
                     \quad (x\in\mathbb R,\ j\ge1).
 \tag{Entera}
$$
Escribamos $a=\sum_i 1/t_i$, $\alpha=2a/\lambda$. En $X$ aparte del browniano hay una parte estacionaria y una parábola de término cuadrático $-a x^2$ y parte lineal determinista. Agregar $2a u x$ desplaza el máximo en ley en $u$. En efecto al evaluar el proceso modificado en $x+u$ se recupera la misma parábola salvo una constante y el browniano reanclado tiene la misma ley e independencia de la parte estacionaria. Basta preservar las diferencias.

Para entero $N\ge1$ sea $Z_N$ el lugar del máximo sin inclinar en $[-N,N]$, y definamos
$$
 \begin{aligned}
    L_N(z)&=\exp\{\alpha z(\mathcal B(N)-\mathcal B(-N))
                                      -N\alpha^2 z^2\},\\
    G_N(z)&=\mathbb E[L_N(z)\mathbf1_{\{Z_N\le0\}}].
 \end{aligned}
$$
Son $G_N$ enteras por la integrabilidad gaussiana localmente uniforme. Se tiene $\mathbb E L_N(z)=1$. Para $u$ real, $G_N(u)$ es la probabilidad de que el máximo del proceso inclinado en ese intervalo esté a la izquierda de cero en sentido amplio. Por localización y el desplazamiento recién demostrado, para $N\ge C_0(1+|u|)$ y $C_0$ suficientemente grande,
$$
      |G_N(u)-F(-u)|\le C e^{-dN^3}.
$$
Para $z=u+iv$, $\mathbb E[L_{N+1}(z)\mid X\text{ construido en }[-N,N]]=L_N(z)$, entendiendo la condición como los datos del browniano en ese intervalo y de todas las líneas independientes. Además $|L_N(z)|=e^{N\alpha^2v^2} L_N(u)$. Al comparar los eventos de los dos máximos restringidos bajo la inclinación real a radio $N+1$, un desacuerdo implica que el máximo inclinado global en la recta queda fuera de $[-N,N]$ en la realización con deriva prolongada. Se obtiene
$$
    |G_{N+1}(z)-G_N(z)|
            \le C\exp\big((N+1)\alpha^2 v^2-dN^3\big)
                      \qquad (N\ge C_0(1+|u|)).
 \tag{Capas}
$$
Por convergencia uniforme en compactos $G(z)=\lim_N G_N(z)$ es entera y extiende $F(-z)$. Tomando como radio inicial $N=\lceil C_1(1+|z|)\rceil$ con $C_1$ grande, la suma posterior es acotada y $|G_N(z)|\le e^{N\alpha^2v^2}$. Esto da la primera cota de (Entera).

Para $u>0$ grande y $|v|\le1$, con $N$ de orden $C_1(1+u)$, resulta
$$
      |G_N(u+iv)|\le e^{C N}G_N(u)\le C e^{-d' u^3}
$$
por la cola cúbica de $Z$. Se suma (Capas). Para $u<0$ grande en módulo se procede igual con $1-G_N$. Las estimaciones de Cauchy en discos de radio fijo dan las de todas las derivadas en la recta. En particular $Z$ tiene densidad analítica $p=F'$.


## 2. Cotas cúbicas por ambos lados

En todos los parámetros anteriores hay constantes uniformes positivas tales que
$$
                 c e^{-C |x|^3}\le p(x)\le C e^{-c |x|^3}
                                \quad (x\in\mathbb R).
 \tag{DensidadOrigen}
$$
Por §1 sólo falta el minorante. Hay $x_0$ en un compacto fijo con $p(x_0)\ge c_0>0$ por la cola de $Z$. Como $p'$ está uniformemente acotada, para todo $0<h\le h_0$ y constantes fijas pequeñas,
$$
               \mathbb P\{Z\in[x_0,x_0+h]\}\ge c_1 h .
$$
Fijemos $x$, tomemos $u=x_0-x$ y $N$ grande respecto de $1+|u|$. Para $E=\{Z_N\in[x_0,x_0+h]\}$ la probabilidad real inclinada difiere de $\mathbb P\{Z\in[x,x+h]\}$ en a lo sumo $C e^{-d N^3}$ por desplazamiento y localización. La probabilidad sin inclinar de $E$ es $\ge c_1 h-Ce^{-dN^3}$. Siempre que $Ce^{-dN^3}\le c_1 h/2$, Hölder aplicado al cambio inverso de ley con exponente tres para la densidad da
$$
 \begin{split}
       \mathbb P\{Z\in[x,x+h]\}
         &\ge c_2 h^{3/2}\exp(-C_2 N u^2)-Ce^{-d N^3}.
 \end{split}
$$
En efecto bajo la ley inclinada el tercer momento de $1/L_N(u)$ es $\mathbb E L_N(u)^{-2}=\exp(6N\alpha^2 u^2)$. Eligiendo $M$ fijo grande, $R=1+|x|$, $N=\lceil M R\rceil$, $h=\exp(-M^2 R^3)$ se cumple la condición sobre $h$. Al dividir por $h$, el primer término inferior es al menos
$$
                  c_2 \exp\big(-(M^2/2+C_3 M)R^3\big).
$$
El segundo cuesta $\le C\exp(-(dM^3-M^2)R^3)$. Pasar de la media en $[x,x+h]$ a $p(x)$ cuesta a lo sumo $\|p'\|_\infty h$. Para $M$ grande estos dos costos suman menos que la mitad de la cota del primer término uniformemente en $R\ge1$. Esto concluye (DensidadOrigen).

## 3. Consecuencias para la característica

En [covarianza](covarianza.md) la ley de $-\mathcal Z$ es de este tipo, con una línea y $|\lambda|=\sqrt2$, reflejando el espacio si hace falta. Así $\mathcal V''(y)=4p(y)$ en sentido clásico y la identidad se extiende por primitivas a funciones enteras. Para $\psi$ de (VentanaEstructura), se obtiene además
$$
       \sum_j C_T(j)\, b^{-1}\psi((y_j-z)/b)
          =\chi p(z)+O\big(b+(T^{-a}+T^{-4/3})b^{-2}\big)
 \tag{PerfilEstructura}
$$
uniformemente en cada compacto de $z$. Si $\int u\psi(u)\,du=0$ se puede cambiar $b$ en el error por $b^2$, usando Taylor y la cota de $p''$. En particular hay una tasa de potencia y un límite estrictamente positivo en todo compacto interior de coordenadas para anchos $b=T^{-\theta}$ como allí.

Para el origen discreto en equilibrio de [aplicaciones §1](aplicaciones.md), denotemos por $O_T$ su posición en unidades de $\tau T^{2/3}$ en las convenciones de esa nota y por $\widetilde p(y)=p(-y)$ la densidad de $\mathcal Z$. Si $a'>0$ es el exponente de (Elegido), se sigue que
$$
        b^{-1}\mathbb P\{O_T\in[z,z+b]\}
             =\widetilde p(z)+O(b+b^{-1}T^{-a'})
$$
por comparación de distribuciones en ambos extremos, admitiendo átomos en la ley discreta. El error es uniforme en $z$ y se tiene convergencia relativa incluso en $|z|\le\epsilon(\log T)^{1/3}$ para $b=T^{-\theta}$, $0<\theta<a'$, escogiendo $\epsilon$ suficientemente pequeño según $\theta,a'$ y (DensidadOrigen).

