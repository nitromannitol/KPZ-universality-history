# Invariancia con tasa de potencia y predicción de un gradiente

En esta nota reforzamos [la identificación del perfil](../forma/browniano.md) usando [la comparación de masas](potencia.md). Todos los exponentes son positivos, uniformes en compactos interiores de pendientes, y se pueden disminuir al pasar de una conclusión a otra. La ley es la ordinaria en la recta a tiempo y sitio fijos. Denotamos por $\mathcal B$ un browniano bilateral estándar anclado en cero. Con las convenciones de (PerfilLibre) se tiene para algún $a>0$
$$
 \begin{aligned}
  |M_n(r)-M_\infty(r)|+\left|\operatorname{Var}_{\mu_r} S_n/n-\chi(r)\right|
                  &\le C n^{-a},\\
  d_{\rm BL}\big(\mathcal L(B_n^r),\mathcal L(\sqrt{\chi(r)}\mathcal B)\big)
                  &\le C_A n^{-a},\\
  |\chi(r)-\chi(s)| &\le C |r-s|^a,\qquad
       \chi(r)=2M_\infty(r)/v'(r)\ge v(r)/v'(r).
 \end{aligned}
 \tag{PerfilPotencia}
$$
El radio $A>0$ en la segunda línea es fijo. Para este resultado bastan los capítulos del tomo III previos a la comparación de masas y las pruebas [intervención](intervencion.md), [reinicio](reinicio.md) y [potencia](potencia.md). En particular se puede utilizar dentro de la prueba de curvatura.

## 1. El telescopio con funciones suaves

La primera línea de (CompararPotencia) sumada en las escalas diádicas y luego aplicada entre dos tamaños consecutivos de esa escala da $|M_n-M_\infty|\le C n^{-\kappa}$. Usamos las cotas $v/2\le M_n\le C$ para definir $\chi$. Si $n^{4/5}\le d\le C_A n$, la segunda línea de (CompararPotencia) a tamaño $d$, por traslación, da (ListaPerfil) con $C_A n^{-4\kappa/5}$ en vez del costo logarítmico. En efecto el radio admisible $d^2$ supera a $C_A n$, y $\sqrt d\le C'_A\sqrt n$.

En [perfil §2](../forma/browniano.md) tomamos $\delta,\epsilon$ con
$$
        \max(4/5,1/(2(1-\Theta)))<\delta<1,\qquad
                         0<\epsilon<1/2-\Theta
$$
y $l=\lfloor n^\delta\rfloor$. Para $m$ posiciones ordenadas $a_i$ en $[-(A+1)n,(A+1)n]$ ponemos $Q_i=(l\sqrt n)^{-1}\sum_{a_i<k\le a_i+l}(h_k+rk)$. Usamos funciones $G\in C_b^3(\mathbb R^m)$ invariantes por suma de constantes y $D_G=\sum_{e=0}^3 m^e H_e$ con $H_e$ la mayor cota de las derivadas parciales de orden $e$. En (GrupoLibrePerfil) el costo, dividido por $D_G$, queda acotado por una constante por
$$
 n^{-4\kappa/5}+n^{4/5}/l+\sqrt n/l+1/\sqrt n+
            \sqrt n\, l^{\Theta-1}+l^{\Theta-1/2+\epsilon}.
$$
En particular todos los exponentes son estrictamente negativos. Se usó que el costo de las derivadas del test $\partial_{ij}G(Q)$ suma a lo sumo $m H_3/\sqrt n$ en las alturas, incluso con repeticiones. Los errores de Taylor de la traslación y del área cuestan $O(\sqrt n/l+1/\sqrt n)$, el de pares cercanos $O(n^{4/5}/l)$ y el de la aproximación de la actividad los dos últimos términos. No se aplica el estimado nuevo a distancias menores que $n^{4/5}$.

Al abrir un hueco entre dos grupos, los términos internos de la segunda derivada se cancelan por antisimetría del signo y los demás, a hueco $\ge l$, suman la segunda derivada en la dirección del grupo derecho. Su coeficiente después de dividir por $v'(r)n$ es $\chi/(2n)$. El error de usar un incremento normal de varianza $\chi/n$ en ese grupo es por tanto $O_A(D_G n^{-1-\gamma})$ por paso, para algún $\gamma>0$ con $\gamma\le 1/2$ que absorbe también el resto cúbico gaussiano. Con hueco $<l$ basta $O_A(D_G/n)$. La convolución con los incrementos posteriores no aumenta $H_e$. Como en [perfil §3](../forma/browniano.md) se concluye
$$
 \left|\mathbb E G(Q)-
          \mathbb E G((\sqrt\chi\mathcal B(a_i/n))_i)\right|
            \le C_A D_G(n^{-\gamma}+m l/n).
 \tag{SuavesPotencia}
$$
La altura común de partida se cancela por invariancia. Se abren a lo sumo $2(A+1)n$ unidades en total, de las que a lo sumo $ml$ corresponden a huecos cortos. Se puede incluir el ancla cero en cualquier posición de la lista.

## 2. Malla, suavizado y momentos

Elijamos $0<b<\min(\gamma,1-\delta)/20$. Interpolamos en un conjunto de $m=O_A(n^b)$ nodos de la malla $n^{-1}\mathbb Z$ que incluye cero y encierra $[-A,A]$, con paso máximo $\le2n^{-b}$. El error esperado del perfil o del browniano para un test de norma acotada Lipschitz uno es $O_A(n^{-b/4})$. Basta la seminorma de Hölder de orden $1/4$ acotada en primera norma por (DifusivoLibre) a orden ocho y encadenamiento. En el test de los nodos se resta primero el valor en cero, obteniendo una función de módulo $\le1$, invariante, de constante Lipschitz dos en la norma uniforme. La sustitución de los nodos del perfil por las medias $Q$ cuesta $O_A(m\sqrt{l/n})$ por la primera norma de las sumas de equilibrio.

Se suaviza el test de los nodos con gaussianas independientes de desviación $n^{-2b}$. El costo es $\le C m n^{-2b}$ y las derivadas parciales quedan acotadas por $C_e n^{2be}$ por las normas integrales de las derivadas de la gaussiana, con a lo sumo tres coordenadas implicadas por derivada. Resulta $D_G\le C_A n^{9b}$, y al aplicar (SuavesPotencia) se paga $O_A(n^{9b-\gamma}+n^{10b+\delta-1})$. Esto da la segunda cota de (PerfilPotencia) con exponente $a_0=b/4$.

Para la varianza aplicamos el resultado a la evaluación del cuadrado en uno, truncada a $n^{a_0/2}$. El costo en norma de test es $O(n^{a_0/2})$ y el error al retirar el truncamiento es $O(n^{-a_0/2})$ por los cuartos momentos uniformes. Para el módulo en pendiente, el acoplamiento ordenado da diferencia de las sumas centradas normalizadas en primera norma $\le2\sqrt n |r-s|$, y su diferencia en segunda norma queda acotada por $C(\sqrt n|r-s|)^{1/3}$ por interpolación con la cuarta. Tomando $n=\lceil|r-s|^{-1}\rceil$ a distancia pequeña se obtiene (PerfilPotencia) con $a=\min(a_0/2,1/6,\kappa)$.

## 3. Predicción y series de covarianzas

Escribimos $T_i=\eta_i-r$. Para $A>1$ y $R$ entero, sea $U$ la lista de las sumas centradas divididas por $\sqrt R$ en todos los intervalos enteros incluidos en uno de los dos tramos $[-AR,-R]$ y $[R,AR]$. Para algún $\epsilon_1>0$,
$$
  \sup_{F(0)=0,\ {\rm Lip}_\infty(F)\le1}
         |\mathbb E_{\mu_r} T_0 F(U)|\le C_A R^{-1/2-\epsilon_1}.
 \tag{SitioPotencia}
$$
Usamos [predicción](../prediccion.md) con (Exterior) que ya se sigue de [MezclaLibre](../forma/mezcla.md) con un sitio. En (Trasladar) de esa nota tomamos $m=\lfloor R^{1-a/4}\rfloor$. El error por la traslación del test es
$$
          O_A(R^{-1/2}\sqrt{m\log R/R}+R^{-4})
$$
por la misma truncación exterior, usando (BernsteinLibre) en los bloques de borde y los momentos de las normas uniformes. Para el término del promedio truncamos $Y((0,m])/\sqrt R$ y $F(U)$ en módulo a $R^{a/8}$ por proyección. La norma del test producto en el perfil está acotada por $C R^{a/4}$ y los restos de truncación decrecen más rápido que toda potencia por los momentos de todos los órdenes. En el browniano los factores sin truncar tienen producto de media cero por independencia de los incrementos. Por (PerfilPotencia) el término del promedio cuesta
$$
             O_A\big((\sqrt R/m)R^{-3a/4}\big)
                      =O_A(R^{-1/2-a/2}).
$$
Se puede tomar $\epsilon_1=a/16$. Esto incluye (T) para cada número fijo de intervalos y frecuencias acotadas. Para (TB) a intervalos macroscópicos fijos separados basta sumar (SitioPotencia) con $R$ una fracción fija de la longitud de referencia y trasladar el sitio.

Por [predicción §3](../prediccion.md) cada cola lateral de la serie bilateral de $\operatorname{Cov}(\eta_0,\eta_j)$ desde radio $R$ cuesta $O(R^{-\epsilon_1})$, por suma sobre anillos diádicos enteros y control del último intervalo parcial. Las de $\operatorname{Cov}(f_0,\eta_j)$ cuestan $O(R^{-a})$ por la primera línea de (PerfilPotencia), la identidad de $M_n$ y la simetría de [browniano §1](../browniano.md). En efecto (FlujoVarios) en [contactos §2 del tomo III](../forma/contactos.md) con $\phi=h_0-h_n$, $a=0$, da $M_n=\operatorname{Cov}(f_0,S_n)+\mathbb E f_0^2/2$. La simetría se comprueba en [varianza §3](../varianza.md) por estacionariedad y anulación de las covarianzas a infinito, aquí por (MezclaLibre) y truncación con los momentos de un sitio. Se conservan las sumas $\chi$ y $v'\chi$ respectivamente. Estas cotas son para las colas con signo. En particular, para dos bloques adyacentes de tamaño $m$, el módulo de la covarianza dividido por $m$ es $O(m^{-a})$ por la diferencia de varianzas normalizadas en tamaños $2m,m$.
