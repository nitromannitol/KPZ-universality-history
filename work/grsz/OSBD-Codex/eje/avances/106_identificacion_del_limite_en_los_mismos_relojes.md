# Identificación del límite conjunto en los mismos relojes

**13 de diciembre de 2026.** Aplicamos la rigidez de [105] en el umbral del centrado libre. Separamos la coincidencia de los valores centrados y el límite del costo sin centrar. La identificación conjunta de esta nota utiliza sólo la cota superior del defecto de la forma y una cota de pendiente. El valor explícito del costo se añade al final.

## 1. Convenciones y afirmaciones

Tomemos $\ell,K\to\infty$ con
$$
                \rho=K^{2/3}\ell^{-3/2}=O(1).
$$
La escala admite $K\asymp\ell^{9/4}$ sin pedir que el cociente converja. Sean $w_K,s_K,\mathcal H_{\ell,K},i,j,u,v$ como en [58, (1)], $a_0,\beta$ como en [104, §1]. En las mismas filas $(i,j]$ y los mismos tiempos $[u,v]$, con los mismos relojes, pongamos
$$
   \mathcal P_{\ell,K}(z)=
    \frac{L_{(i,j]}(u,v)-(j-i)a_0(\ell)-\beta w_K(y-x)}{s_K},
$$
con $L$ el libre de Poisson de [67]. Para cada compacto $\mathcal C\subset U=\{s<t\}$ se tiene
$$
 \sup_{z\in\mathcal C}
       |\mathcal P_{\ell,K}(z)-\mathcal H_{\ell,K}(z)|
                                     \xrightarrow{\mathbb P}0.     \tag{1}
$$
En coordenadas de OSBD usemos [59, (1)] con $\tau\sim w_K$, $\sigma\sim s_K$, $T=K\ell$, centro $\chi$ y campos $B^G_r$ de [87, §1], permitiendo también estos equivalentes arbitrarios en las escalas. El libre correspondiente $\mathcal P^{\,o}_r$ usa las columnas $i,\ldots,j$ y los tiempos $Ts+\tau x,Tt+\tau y$, con perturbaciones y convenciones de marcas $r$ como las de OSBD. Su centro es $\chi_{\rm lib}=K a_0(\ell)(t-s)+\beta\tau(y-x)$ y se divide por $\sigma$. Para cada $B_0$ fijo se admiten perturbaciones de módulo $\le B_0\log(2+\ell)$. Entonces
$$
 \sup_{z\in\mathcal C}\sup_{G,r,r'}
       |\mathcal P^{\,o}_r(z)-B^G_{r'}(z)|
                                      \xrightarrow{\mathbb P}0.    \tag{2}
$$
Tanto $G$ entre semilla y plano como las dos versiones de puntas pueden elegirse con los relojes y por separado en cada evaluación. Como en [87] el enunciado se interpreta mediante un evento medible simultáneo. El costo en las alturas crudas correspondientes, libre menos OSBD, dividido por $\sigma$, es
$$
                    \kappa\rho(t-s)+o_{\mathbb P}(1)               \tag{3}
$$
con la misma uniformidad y $\kappa$ de [103, (2)]. Se entienden siempre errores infinitos ante puntas no admisibles o alturas no finitas. En una altura se toma $K=k$, $T=t$ y la caja con $k$ columnas y duración $t$, como se precisa en §3.

## 2. Límite conjunto

Para las visitas se tiene [87, (1)]. La misma construcción acopla $\mathcal P_{\ell,K}$ a un paisaje con la misma cota de fallo. En efecto en el régimen $K\ge\ell^{1/100}$ en [87, §§2–4] tomamos siempre el libre en vez de las visitas con $a_0,\beta$ en lugar de $g,b_\ell$. El acoplamiento de una pieza es [86, (1)–(2)] para esa elección, las estimaciones simultáneas (1)–(4) de [74] incluyen el libre y la composición es [67, §3]. En el otro régimen basta [71, (4)] sin el costo de exigir las visitas y sin cambio de centro. En (7) de [87] los cuatro enlaces tienen la misma cota inferior por [74, (2)]. Así se llega a [87, (9)] con el libre, y se redondea en (8).

En cada índice adjuntamos ambos paisajes a los relojes originales, usando por separado las leyes condicionales dadas las filas completas en esos acoplamientos. Sea $(A_K,B_K)$ la pareja que aproxima al libre y a las visitas respectivamente. Todas sus leyes son tensas en $C(U)^2$ con la convergencia localmente uniforme, por tener dos marginales fijas en un espacio polaco. Sea $(A,B)$ cualquier límite en ley de una subsucesión. Son dos paisajes. Sobre una lista finita de puntas racionales, los dos campos de los relojes convergen conjuntamente en ley a sus evaluaciones por la aproximación en probabilidad. Si se precisa una versión real en esa lista, se pone cero en cada evaluación no finita. La probabilidad de que se use tiende a cero.

Para tiempos de partición racionales, las parejas de evaluaciones en cada intervalo dependen exclusivamente de sus filas $(\lfloor Ks\rfloor,\lfloor Kt\rfloor]$. Tales grupos son disjuntos. La independencia conjunta entre intervalos pasa al límite en cada lista finita, luego a las hojas por continuidad y generación de su sigma-álgebra por evaluaciones racionales. No se usó independencia entre los paisajes adjuntos tras desintegrar.

Por [92, (2)] se tiene $0\le v(\ell)=a_0(\ell)-g(\ell)\le C/\ell$. En la estimación de tangente de [64, (2)] con [72, (1)] tomemos la distancia $\sqrt\ell$, parámetro de ventana $2$ y exponente $3/8$, de modo que
$$
 |\beta-b_\ell|\le C\ell^{-3/2}+C\ell^{-11/8}.
$$
En efecto los dos valores de $v$ tienen suma $O(1/\ell)$ y el resto de tangente es $O(\ell^{-7/8})$ antes de dividir por $\sqrt\ell$. En cada punto fijo de $U$, por orden en crudo,
$$
 \mathcal P_{\ell,K}(z)-\mathcal H_{\ell,K}(z)
  \ \ge\ -\frac{(j-i)v(\ell)}{s_K}
            -(\beta-b_\ell)\frac{w_K}{s_K}(y-x)
  \ \ge\ -C'(t-s)-o(1).                                         \tag{4}
$$
Usamos $K/(\ell s_K)=\rho$ acotado y $w_K/s_K=2s_K=O(\ell^{5/4})$. La constante no depende del punto. La desigualdad para las versiones reales se impone sólo en viabilidad. Por paso al límite en conjuntos cerrados, con tolerancias positivas que luego se hacen tender a cero, vale $A\ge B-C'(t-s)$ casi seguramente en todos los puntos racionales y de ahí en todo $U$. Se aplica [105, (1)]. Cada límite es diagonal y la norma de $A_K-B_K$ en el compacto tiende a cero en probabilidad por continuidad de esa norma. Se obtiene (1) por las dos aproximaciones. La afirmación de probabilidad se refiere sólo a los relojes.

## 3. Vuelta a las columnas

Con $p=Ts+\tau x,\ q=Tt+\tau y$ se aplican los campos de (1) en los argumentos
$$
        \left(\frac{p-(i-1)\ell}{w_K},\,\frac{i-1}K\ ;\
              \frac{q-j\ell}{w_K},\,\frac jK\right).
$$
Estas coordenadas convergen uniformemente a las originales y permanecen en un compacto ampliado de $U$. El costo en [58, (1)] de usar $\chi$ en lugar del centro correspondiente a las nuevas puntas es $O(\sqrt\ell)$ por la identidad con $c_\ell$ de [87, §4]. Para el libre la misma identidad usa $a_0(\ell)-\ell\beta=\sqrt\ell$. Los costos divididos por $\sigma$ son $O(K^{-1/3})$ y el factor común $s_K/\sigma$ tiende a uno.

Por [61, (1)] la comparación entre las visitas en $[p,q]$ y todas las variantes de OSBD cuesta $O_A(\log(2+\ell))$ en crudo con fallo de potencia arbitraria, como en [87, §4]. Para el libre basta encerrar todos los intervalos perturbados entre dos con puntas cerradas y desplazamientos de $(B_0+1)\log(2+\ell)$ en ambos sentidos. El libre es monótono por inclusión. Para cada uno de los dos intervalos se hace la sustitución de coordenadas anterior con sus tiempos modificados, a distancia espacial adicional $O(\log(2+\ell)/w_K)$ y con costo adicional de centro $O(\log(2+\ell))$. La diferencia de las dos evaluaciones de $\mathcal P_{\ell,K}$ tiende uniformemente a cero en probabilidad por §2 y continuidad uniforme en el compacto ampliado de un paisaje de ley fija. Se prueba (2). Por la identidad de centros
$$
    (\chi_{\rm lib}-\chi)/\sigma=\kappa\rho(t-s)+o(1)
$$
por [103, (3)] y la estimación bilateral de la pendiente anterior a (4), queda (3). Todas las inclusiones y comparaciones se imponen antes de las selecciones.

En una altura, con la ley de $k$ columnas desde $1$ y duración $t=k\ell$, se usa directamente (1) en $(0,0;0,1)$, donde aparecen las $k$ columnas $(0,k]$, y [61, (1)]. Así para $k^{2/3}\ell^{-3/2}=O(1)$ y $k,\ell\to\infty$,
$$
   \sup_{S\le G\le F}
        \frac{|L_k(0,t)-h_G(t,k)-\kappa k/\ell|}{s_k}
                                      \xrightarrow{\mathbb P}0.
$$
Con piso cero en la altura se tiene además convergencia en $L^p$ para cada $p\ge1$ finito. En efecto los dos extremos de OSBD centrados por la forma y divididos por $s_k$ tienen momentos acotados de orden $2p$ por [60, §3], también leyendo $k$ columnas como en [59, (3)]. Para el libre sirven [67, §§3–4] y las cotas de momentos de [45] con su cambio de centro o, por debajo de la base, [71, (4)] y la cota de un punto de la referencia. El desplazamiento determinista adicional en unidades $s_k$ permanece acotado. Esto da integrabilidad uniforme de la potencia $p$ de la diferencia.
