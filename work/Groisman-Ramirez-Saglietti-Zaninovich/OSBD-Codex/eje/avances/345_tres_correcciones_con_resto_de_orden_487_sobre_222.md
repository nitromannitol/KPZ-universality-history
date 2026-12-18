# Tres correcciones con resto de orden 487/222

**15 de diciembre de 2026. Objetivo A.** Usamos [336]–[344]. El balance deja activa la suma simple contra el error de los costos individuales en bloques de altura de orden $\ell$. Los dos extremos de altura que coincidían con esta obstrucción en [253] dejan margen.

## 1. Resultado y árbol de la raíz alta

Con la forma por fila de [56] y las constantes de [161] sea
$$
   g_3(\ell)=\ell+2\sqrt\ell-\frac\kappa\ell+
          \frac{b_P}{\ell^{3/2}}-\frac{c_{\rm fis}}{\ell^2}.
$$
Para cada $\epsilon>0$ se tiene
$$
          \boxed{\quad |g(\ell)-g_3(\ell)|
                    \le C_\epsilon\ell^{-487/222+\epsilon}.\quad} \tag{1}
$$
Fijamos
$$
 \Gamma=\frac{40}{111},\qquad R=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor},
                    \qquad H_0=2^{\lfloor(\log_2\ell)/4\rfloor}.
$$
Usamos $\lambda=\ell$ y la raíz determinista de $M=\lceil\ell^{120}\rceil$ filas de Poisson independientes a tasa uno de [340, §2], con horizonte $M\ell$. Dividimos cada hoja de altura $R$ de [340, (3)] en mitades sucesivas hasta altura $H_0$. Para cada padre de altura $H>H_0$ en estas divisiones, con mitades $A_1,A_2$, probaremos
$$
           |\mathbb E\delta(A_1,A_2)|
                  \le C_{\epsilon'}\ell^{\epsilon'}P_H,\qquad
          P_H=q_H\ell^{-5/6-\Gamma}=H\ell^{-11/6-\Gamma}           \tag{2}
$$
para toda $\epsilon'>0$. Aquí $q_H=H/\ell$, $s_H=\sqrt\ell H^{1/3}$ y $\delta=D_{A_1}+D_{A_2}-D_{A_1\cup A_2}$, con el cero conjunto de [117].

## 2. Las esquinas

Escribimos
$$
           x=\log_\ell H-1,\qquad u=\min(x,0),\quad
           p=\tfrac12\max(x,0),\quad Q_H=\min(1,q_H)=\ell^u .
$$
Sin contar pérdidas arbitrarias, la esquina de ancho $l$ de [129, (3)] cuesta a lo sumo
$$
   C\ell^{-5/2}l^{5/3}
       + C\begin{cases}
           \ell^{-2+1/25},&x\le 1/2,\\
           \ell^{-2+1/25+2/3},&x>1/2 .
         \end{cases}                                               \tag{3}
$$
Para $x\le1/2$ aplicamos [252, (2)] con $\iota=1/50$ y $\zeta$ positivo menor que $1/2$. Para $x>1/2$ usamos [344, (2)] con $\rho=1/5$, $\gamma=1/50$, $\eta=1/25$. En efecto $1+3\Gamma=1+40/37<2+2/15-1/25$. Los dos precios sin $l$ caben en (2) por $H\ge\ell^{1/4}$ y $x>1/2$ en sus casos respectivos.

Para $x\le-3\Gamma/2$ se toma $l=H/2$ y basta (3), pues $2x/3+\Gamma\le0$. En adelante $-3\Gamma/2<x\le3\Gamma$. Con
$$
       y=3(x-\Gamma)/5,\qquad
       l=\lfloor\ell^{1+y}/16\rfloor,\qquad m=\lfloor l/4\rfloor
$$
el primer término de (3) cabe por $5y/3-x+\Gamma=0$. Se tiene $-3\Gamma/2<y\le x$, $l\le H/16$. En cada una de las tres diferencias restantes de [129, (3)] hay grupos $A,J$ de longitudes en $[H/4,H]$, sin exigencias previas y con al menos $m$ filas libres a cada lado de una frontera intermedia $f$. Se puede tomar $f$ en la mitad del espacio que los separa. Ambas distancias extremas desde $f$ son $\le H$ salvo redondeos de una unidad, y los márgenes en la raíz son macroscópicos.

## 3. Precios para grupos separados

Tomemos
$$
 \begin{split}
     \Delta&=\Gamma+u-y/3,\qquad a=\Delta/4,\qquad
                  d=s_m\ell^{-a-\theta},\\
     T_d&=b s_H/d^2,\qquad L_H=b^2 Q_H^2/s_m,\qquad
                T_* =T_d\big(\sqrt{d/s_m}+T_d\big),
 \end{split}
$$
donde $\theta>0$ será arbitrariamente pequeño. Usamos los cargos nulos, $b=B=\lceil\ell^\xi\rceil$ de [136] para $x\le0$. Para $0<x\le9/50$ usamos [126, §4] con [138, §1], cargos con $v_2$ y $b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil$, $B=b+\lceil C(1+q_H)\rceil$ con $C$ suficientemente grande. Para $x>9/50$ usamos los cargos con $v$ de [340, §4] y los mismos topes de este último caso. En particular $b\lesssim\ell^{p+\xi}$, con $\xi>0$ suficientemente pequeño.

La potencia de $s_m$ es $\sigma=5/6+y/3$ salvo factores acotados. Si se omiten por el momento $\theta,\xi$, las de $d,T_d$ son
$$
             D=\sigma-a=5/6+p/2-\Gamma/2,\qquad
             z=p+5/6+x/3-2D=x/3-5/6+\Gamma .
$$
Así $D>1/2$, $D-p$ es uniformemente positivo y $z\le 2\Gamma-5/6<0$. También $a\ge0$ y la pérdida $\theta$ separa $d$ de $s_m$. Se satisfacen por tanto $d\ge\sqrt\ell\,\ell^{\eta'}$, $2b\le d\ell^{-\eta'}$, $d\le s_m\ell^{-\eta'}$ para un $\eta'>0$ fijo menor que $\theta$, $T_d\le1$ y $B=o(s_M)$. En $x\le9/50$ se tiene además $B\le d\ell^{-\eta'}$ y $m\le\ell^{6/5}$, con márgenes. En los usos de [338] los valores de $g$ en los dos nodos extremos del telescopado son nulos por convención de [125]. Para estimar las sumas de pesos interiores se prolonga la regla de desplazamiento de los nodos interiores a todo el corredor, lo que no cambia ningún peso interior.

Usamos los puntos de división
$$
                  x_0=-13/30,\qquad x_1=-1/10,\qquad x_2=9/50.
$$
En los tres casos que siguen se admiten factores $C_\alpha\ell^\alpha$ para cualquier $\alpha>0$. Las cotas se aplican al módulo de la media de cada diferencia separada.

**Bloques cortos, $x\le x_0$.** Aplicamos [339, (3)]. Se tiene $m^3/H\gtrsim\ell^{2+4x/5-9\Gamma/5}\ge\ell^{2-3\Gamma}$. En el test truncado del §2 de esa nota reemplazamos el tope de la suma seleccionada por el de [338, §5]. Las propiedades de la selección son las mismas con el retardo adicional de [339] y su soporte no aumenta. En el término de reemplazo de lecturas se mantiene el precio anterior. Queda
$$
 T_* q_H\big(m^{-2/3}\sqrt{q_H}+m^{-4/3}
                            +\ell^{-1}+1/s_m\big)
       +L_H\big((d/s_m)^4+T_d\big)
                      + q_H^2 H^{-1/3}b/s_m .                    \tag{4}
$$

**Bloques restantes, $x>x_0$.** Para $x\le0$ se tiene $m\ge\sqrt\ell$ con margen porque $y\ge3(x_0-\Gamma)/5>-1/2$. Usamos [250, (2)] hasta $x=0$, [156, (1)] hasta $x=x_2$ para $x>0$ y [340, (4)–(5)] a continuación. En los tres casos elegimos $n=5$ en la expansión finita. Aplicamos [338, §5] en todas las sumas simples seleccionadas, antes de normalizar en [250, §4] o [156, §6]. En los órdenes desde dos basta $T_d^j\le T_*$. Esta es también la sustitución de [340, (5)]. Queda el precio
$$
 \begin{split}
   & T_* q_H\big(H^{-2/3}\sqrt{Q_H}
                         +\mathbf1_{\{x\le0\}} H^{-1}+1/s_H\big)\\
   &\quad +L_H\big((d/s_m)^4+b/d+T_d^5\big)+W_H,\qquad
         W_H=q_H Q_H H^{-1/3}b/s_H .                             \tag{5}
 \end{split}
$$

**Duración en $[x_1,x_2]$.** Allí hacemos una modificación de (5). Para los órdenes desde dos [156, (7)] cuesta a lo sumo $W_H T_d$ tras sumar, hasta una constante. Para el orden uno usamos [336, (1)] con $e=s_m\ell^{-1/20}$, pues $B\le\ell^{-\eta'}\min(d,e)$ y ambos pasos cumplen los márgenes de esa nota. En el producto con $|\kappa_D p'(\lambda)|$ de [156, §6] se entiende aquí $D=\sqrt\lambda$ en el subíndice y $p(\lambda)=(1+\sqrt\lambda)^{-2}$, ajenos a los exponentes de esta nota. El factor con la duración es $O(q_H H^{-1/3})$ al incluir $w_H$. Así reemplazamos $W_H$ por
$$
 W_H T_d+q_H H^{-1/3}
   \left[\frac{b^2}{s_m}\{(d/s_m)^4+(e/s_m)^4+T_d+T'_e\}
                 + T'_e q_H (H^{-1/3}+1/s_H)\right],
           \qquad T'_e=s_H/e^2 .                                 \tag{6}
$$
Se conserva $1/s_m$ sin $Q_H^2$ en las llaves, incluso a la izquierda de cero.

## 4. Verificación de las potencias

Las cuentas que siguen omiten $\theta,\xi$ y las pérdidas libres. Se tiene $z+a/2\le -19/222$ en todo el intervalo, por sustitución en los extremos y en cero. Luego $T_*$ tiene como cota la potencia $z-a/2$. Sea
$$
 \begin{split}
    J_0 &=z+5/6+\Gamma-a/2,\qquad
                      w=\Gamma-1/3+(u-p)/3,\\
    E&=\Gamma-1/3+2p-(x+y)/3,\qquad
             z_e=5/6+x/3-2\sigma+1/10 .
 \end{split}
$$
Son respectivamente las potencias de $T_* q_H/P_H$, $W_H/P_H$, $q_H H^{-1/3} b^2/(s_m P_H)$ y $T'_e$. La potencia de $L_H/P_H$ es $\Delta$, por lo que $L_H(d/s_m)^4/P_H$ tiene potencia cero. Para las demás potencias relativas a $P_H$ las cotas son las siguientes. Se incluyen los extremos en las cuentas y se paga en (6) $1/s_H\le H^{-1/3}$.

| Uso | Potencia relativa | Máximo |
|---|---|---|
| (4) | $J_0-2(1+y)/3+x/2$ | $-1/3330$ |
| (4) | $J_0-4(1+y)/3$ | $-8/111$ |
| (4) | $J_0-1$ | $-391/900$ |
| (4) | $J_0-\sigma$ | $-3631/33300$ |
| (4) | $\Delta+z$ | $-4426/8325$ |
| (4) | $w+(x-y)/3$ | $-1717/16650$ |
| (5) | $J_0-2(1+x)/3+u/2$ | $0$ |
| (5), $x\le0$ | $J_0-1-x$ | $-1/900$ |
| (5) | $J_0-5/6-x/3$ | $-37/300$ |
| (5) | $\Delta+p-D$ | $-1/6$ |
| (5) | $\Delta+5z$ | $-77/222$ |
| (5), fuera de $[x_1,x_2]$ | $w$ | $-11/3700$ |
| (6) | $w+z$ | $-1539/3700$ |
| (6) | $E-4a$ | $-1/5$ |
| (6) | $E-1/5$ | $-469/27750$ |
| (6) | $E+z$ | $-6379/27750$ |
| (6) | $E+z_e$ | $-5801/13875$ |
| (6) | $\Gamma+5/6+x-2(1+x)/3+z_e$ | $-131/9250$ |

Para comprobar la tabla basta evaluar las expresiones afines por tramos en
$$
           -3\Gamma/2,\quad x_0,\quad x_1,\quad 0,\quad
                                x_2,\quad 3\Gamma
$$
dentro de cada rango. En particular en $x_0$ la primera fila da $9\Gamma/4-2/3+x_0/3$ y la octava $37\Gamma/20-1-23x_0/30$. La séptima es
$$
       37\Gamma/20-2/3+
       \begin{cases}x/15,&x\le0,\\ -37x/120,&x\ge0,\end{cases}
$$
de máximo cero en $x=0$. El cálculo racional se puede reproducir en [balance_345.py](balance_345.py). Como todos los errores de potencia omitidos son $O(\theta+\xi+\alpha)$ con constante fija para $n=5$, se pueden elegir los tres parámetros positivos suficientemente pequeños según $\epsilon'$ en (2). Primero se elige $\theta$, luego $\xi$ y después las pérdidas auxiliares y de regularidad. Las tolerancias de las excepciones se toman antes de las uniones en la ventana. Se concluye (2).

## 5. Del árbol a los dos centros

Dividimos las sumas de toda la raíz de [340, (3)] por $R_*$. Cada nivel de padres de altura $H$ contiene $R_*/H$ padres y el costo de (2) es $O_{\epsilon'}(\ell^{-11/6-\Gamma+\epsilon'})$ por fila. El costo de (3) de esa nota es del mismo orden por $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}$. En cada hoja de altura $H_0$, [142, (1)] sustituye el déficit por la suma de los individuales **menos** la suma de las parejas vecinas $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$ interiores. El costo por fila es
$$
              C_{\epsilon'}\ell^{\epsilon'} H_0\ell^{-5/2}
                   \lesssim C_{\epsilon'}\ell^{-9/4+\epsilon'}.
$$
Por [265, §2] en esta misma raíz, cada costo individual tiene media $\kappa_{\sqrt\ell}p(\ell)+O(\ell^{-30})$ y cada $Z_i$ media $\ell^{-2}j(\ell)+O_{\epsilon'}(\ell^{-12+\epsilon'})$. Se trata de las estimaciones por fila y pareja con margen $\ge M/5$, independientes del tamaño del bloque usado en [265]. Completar el factor $1-H_0^{-1}$ a uno en el segundo término cuesta $O(\ell^{-9/4})$ por [160, (1)]. Así, tomando las pérdidas menores para absorber el número logarítmico de niveles, queda
$$
        v(\ell)=\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                +O_\epsilon(\ell^{-11/6-\Gamma+\epsilon}).
$$
Como $11/6+\Gamma=487/222<9/4$, por [143, (1)] y [160, (1)] se obtiene (1) con $c_{\rm fis}=c_{\rm ind}-J_*$. En [265, (1)] se deduce $T(\ell,U)=O_\epsilon(\ell^{-487/222+\epsilon})$ en las condiciones de esa nota. No se determina el coeficiente de cinco medios.

En la geometría de perfiles entre semilla y plano de [75] el costo del cambio de centro de altura en su unidad de fluctuación es
$$
             O_\epsilon(k^{2/3}\ell^{-299/111+\epsilon}),
                          \qquad \ell=t/k .
$$
De hecho, para grado fijo $\nu\ge1$, $k\le\ell^\nu$ y $0<\gamma'<1/2$, la cota de distancia de Kolmogórov respecto de TW GUE con centro $k g_3$ y divisor $\sqrt\ell\,k^{1/3}$ es
$$
 C_{\nu,\gamma',\epsilon}
   \big(\ell^{-\gamma'}+k^{-2/3}+k^{2/3}\ell^{-299/111+\epsilon}\big)
$$
por [75, (1)] y [63, (1)]. Para el campo tomamos $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$, con costo de apoyo $O_\epsilon(\ell^{-5/2+\epsilon})$ por [115, (2)]. En los centros de [59] y [209] se sustituyen $g,b_\ell$ por $g_3,\widehat b_\ell$ usando el número efectivo de avances en la segunda carta. Por [260, §3] el cambio de los campos en cada compacto cuesta a lo sumo
$$
     C_{\epsilon,\mathcal C}
        \big(K^{2/3}\ell^{-299/111+\epsilon}
                        +K^{1/3}\ell^{-2+\epsilon}\big)
$$
en las unidades de [326]. Quedan los perfiles y visitas de [58]–[59] y los cortes físicos de [209], en su mismo acoplamiento, con convergencia uniforme en probabilidad en compactos a $\mathcal L$ en la primera carta y a $\mathcal L(-x,s;-y,t)$ en la segunda. Aquí se pide $K,\ell\to\infty$, $K\le\ell^\nu$ con $\nu<299/74$ fijo, y análogamente para la ley puntual. En particular sirve **$0<a<299/373$ fijo** en $k=t^{a+o(1)}$. Es un umbral suficiente para estos centros. Para el centro exacto se mantiene [326] sin restricción polinómica. $\square$
