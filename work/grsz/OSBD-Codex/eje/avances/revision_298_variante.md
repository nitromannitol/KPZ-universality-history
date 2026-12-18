# Revisión independiente de [298], §5 y frase posterior a (1)

**Dictamen favorable.** Quedan verificadas (7), la identificación del perfil entero $F_B$ en $\lambda\ge0$ y la cancelación indicada después de (1). Se cancela la contribución de esa escala al término de orden $x$ del incremento. Las masas separadas en esa escala sí son de orden $x$. No encuentro una laguna ni una corrección necesaria.

Examiné [298](298_variacion_singular_de_las_dos_masas_de_puente.md), SHA-256 f7f8f73e743c36f2fbe08840e6d97dbc5d7a8c6df6dffdae6550a5d3bfe51891. Tomo de [297, (4)](297_puentes_entre_los_ejes_de_la_pareja.md), SHA-256 debf8022a71c7599447905383fd54c7779523a13dd7b57d0e218fde1cc01288b, el marginal ya sumado en el extremo final. Uso (5)–(6) de [298] según la [revisión anterior](revision_298.md) para cotejar perfil y parte finita. Recalculo (7) directamente por los momentos de la nueva prueba.

## 1. Cambios de índices y frontera de los momentos

Para $t>0$, $\mu=1+x$, $0\le x\le1$, el peso $q^m$ en [297, (4)] deja el factor $e^{-2xt}\mu^{2c}$ delante de $p_t(c+m)p_t(c)p_t(w)$. El cambio a $i=c+m+2$, $j=c+1$, $l=w$ es biyectivo sobre $i>j>l\ge0$ con inversa $m=i-j-1$, $c=j-1$, $w=l$. El numerador de $S$ pasa a $(i-j)(i-l)(j-l)$ y el denominador a $(i-1)i j$. Este último se cancela al reemplazar $p_t(i-2)p_t(j-1)$ por $(i-1)i j\,t^{-3}p_t(i)p_t(j)$. Todas las reagrupaciones hasta aquí son de sumandos positivos.

Fijo $j\ge1$. Para $a_r=\sum_{i>j}(i-j)^r p_t(i)$, $r=1,2$, y los $b_r$ de §5, los momentos completos dan $a_1-b_1=t-j$, $a_2+b_2=t+(t-j)^2$. La masa en $j$ se anula en ambos. La suma interior es
$$
 a_2 b_1+a_1 b_2=[t+(t-j)^2]b_1+(t-j)b_2 .
$$
La cancelación de los productos cruzados usa sólo momentos finitos a $j$ fijo. En cambio $b_0$ excluye estrictamente el sitio $j$. Por el desplazamiento de la masa de Poisson se tiene
$$
 \sum_{l<j} l p_t(l)=t(b_0-p_t(j-1)),\qquad
 \sum_{l<j}l(j-l)p_t(l)=t\sum_{h=0}^{j-2}(j-1-h)p_t(h)=t(b_1-b_0).
$$
En la segunda identidad agregar el sitio $j-1$ cuesta cero. Para $j=1$ la suma vacía da el mismo valor. Resultan $b_1=(j-t)b_0+t p_t(j-1)$ y $b_2=(j-t)b_1+t b_0$, por lo que la suma interior vale $t[b_1+(t-j)b_0]=t^2 p_t(j-1)$. Ahora $t^{-1}p_t(j)p_t(j-1)=p_t(j-1)^2/j$, lo cual da (7) al absorber $e^{-2xt}\mu^{2j-2}$. En $t=0$ sólo contribuye $m=c=w=0$ con $S=1$.

## 2. Integral y colas del perfil

Por Tonelli e integración de la densidad gamma, la integral del sumando de índice $c$ es
$$
 \frac{1}{2\mu(c+1)}\frac{\binom{2c}{c}}{4^c}.
$$
La suma sin el factor $1/(2\mu)$ vale $\int_0^1(1-z)^{-1/2}\,dz=2$ por convergencia monótona. De ahí $I_B(x)=1/(1+x)$, $I_B(0)=1$ y la parte lineal es $-x$ con resto $O(x^2)$.

Fijado $\lambda\ge0$, sea $\theta=t+\lambda\sqrt t$ y $r_c=(c-t)/\sqrt t$. En el límite $t\to\infty$ la condición $\lambda\le t^\eta$ de (5) se satisface. En (7) la suma reescalada es
$$
 \sum_{c\ge0}\frac1{\sqrt t}\frac{t}{c+1}
               \big(\sqrt t\,p_\theta(c)\big)^2 .
$$
En $|r_c|\le L$ los dos factores tras el paso de malla convergen uniformemente a $1$ y $\varphi(r_c-\lambda)^2$ por Stirling. Con $X$ de Poisson de media $\theta$, la zona $c<t/2$ cuesta a lo sumo $t^{3/2}\Pr(X<t/2)\le t^{3/2}e^{-c_0 t}$. En $c\ge t/2$, $|r_c|>L>\lambda$, la cota $\sup_c p_\theta(c)\le C/\sqrt t$ deja
$$
 C\Pr(|X-t|>L\sqrt t)\le \frac{C\theta}{t(L-\lambda)^2}.
$$
Esto permite hacer crecer $L$ después del límite en $t$. Se identifica por (5) el valor $F_B(\lambda)=\int_{\mathbb R}\varphi(r-\lambda)^2\,dr=1/(2\sqrt\pi)$ para cada $\lambda\ge0$. Basta esta identificación puntual para anular la última integral de (6), pues también $d_B=0$.

## 3. Alcance de la cancelación

Escribiendo $f(t)=D_B(t,0)$, (7) da $D_B(t,x)=f(\mu t)$. El cálculo anterior da $f(t)\sim t^{-3/2}/(2\sqrt\pi)$. Para $T\ge1$,
$$
 \int_T^\infty [D_B(t,x)-D_B(t,0)]\,dt
 =(\mu^{-1}-1)\int_T^\infty f(u)\,du
       -\mu^{-1}\int_T^{\mu T} f(u)\,du
 =O(xT^{-1/2}).
$$
Con $T=a x^{-2}$, $a>0$ fijo, esto es $O_a(x^2)$. Restar dos colas da la misma cancelación al primer orden en toda banda fija de esa escala. El coeficiente $e_B=-1$ es compatible con las otras dos integrales de (6), que suman $\int_0^\infty t f'(t)\,dt=-\int_0^\infty f(t)\,dt$ al integrar por partes, pues $t f(t)$ se anula en ambos extremos. El cálculo concierne al marginal $BA$ con los pesos de [298, §1] y deja abierta la suma de las demás transiciones.
