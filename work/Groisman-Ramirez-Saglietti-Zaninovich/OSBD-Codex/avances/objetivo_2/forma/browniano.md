# Ley espacial y coeficiente de difusión en las pendientes interiores

**Sin (CU).** Para $r<r_*$, $c=v'(r)\in(0,1)$, en el equilibrio ordinario a un tiempo determinista y desde el sitio cero, ponemos
$$
            B_n^r(k/n)=\frac{h_k-h_0+r k}{\sqrt n},
$$
con interpolación lineal. Sea $\mathcal B$ un browniano bilateral estándar con ramas independientes y ancla en cero. Demostramos la existencia de una función continua $\chi$ dada por
$$
 \boxed{\quad
      \chi(r)=\frac{2M_\infty(r)}{c}
               =\lim_{n\to\infty}\frac{\operatorname{Var}_{\mu_r}S_n}n
             \ge\frac{v(r)}{c}>0,\qquad M_\infty(r)=\lim_n M_n(r).
 \quad}
 \tag{VarianzaLibre}
$$
Para cada compacto de pendientes interiores y $A,p>0$,
$$
 \begin{aligned}
 d_{\rm BL}\big(\mathcal L(B_n^r),\mathcal L(\sqrt{\chi(r)}\mathcal B)\big)
                          &\le C_{A,p}(\log(2+n))^{-p},\\
    |M_n(r)-M_\infty(r)|
    +|\operatorname{Var}_{\mu_r}S_n/n-\chi(r)|
                          &\le C_p(\log(2+n))^{-p},\\
          |\chi(r)-\chi(s)|&\le C_p(\log(2+1/|r-s|))^{-p}
                                    \qquad(r\ne s).
 \end{aligned}
 \tag{PerfilLibre}
$$
La distancia de la primera línea se toma en $[-A,A]$ contra funciones de módulo y constante Lipschitz a lo sumo uno en la norma uniforme. En particular vale (IB) en $C_{\rm loc}(\mathbb R)$ incluso para pendientes convergentes a cualquier pendiente interior.

## 1. Una constante definida por los contactos

Por (CompararLibre) de [comparación](comparacion.md), sumando primero las diferencias en tamaños $2^j$ y después comparando con cada entero entre dos potencias de dos, existe $M_\infty$ con el resto indicado usando exponente $p+2$ en esa cota. Tenemos $v(r)/2\le M_\infty\le C$. **Definimos** $\chi=2M_\infty/c$ en esta etapa. Identificaremos la varianza por convergencia de momentos, sin necesitar una ecuación previa para su límite.

Para una lista finita de alturas en radio $C_A n$ de una fila $a$, una prueba acotada $F$ de esas alturas invariante por suma de constantes, de costos Lipschitz individuales $L_k$, y $n^{4/5}\le b-a\le C_A n$, se conserva (Lista) de [tasa §1](../tasa.md),
$$
 \left|\int I_{ab}F\,d\lambda-M_\infty(r)\mathbb E F\right|
      \le C_{A,p}(\log n)^{-p}
               \left(\|F\|_\infty+\sqrt n\sum_k L_k\right).
 \tag{ListaPerfil}
$$
En efecto (UnidadLista) de esa sección usa las áreas de [contactos](contactos.md), (ContactoLibre) y el retiro a lista fija, pagando $C\sum_k L_k$ con constante independiente de su longitud. Para $d=b-a$ el argumento de [comparación §3](comparacion.md) admite simultáneamente todas las filas a distancia $\le d^2$ de $a$, pues el costo de la unión para el cono aún es polinómico. La distancia en las alturas al omitir la losa completa en el éxito es $\le d^{9/20}$. Con anclaje común el error en $F$ es $\le d^{9/20}\sum_k L_k$ y $d^{9/20}/\sqrt n\le C_A n^{-1/20}$. Así se aplica la misma prueba de covarianza y §1 da (ListaPerfil).


## 2. Desplazar un conjunto de ventanas

Elijamos $\delta,\epsilon>0$ tales que
$$
       \max(4/5,1/(2(1-\Theta)))<\delta<1,\qquad
                 \epsilon<1/2-\Theta .
$$
Esto usa estrictamente $\Theta<1/2$. Tomamos $l=\lfloor n^\delta\rfloor$ y las notaciones de [tasa §2](../tasa.md). Para $m$ filas $a_1\le\cdots\le a_m$ en $[-(A+1)n,(A+1)n]$ y $A_i=(a_i,a_i+l]\cap\mathbb Z$ escribimos
$$
 \begin{aligned}
    Q_i(a)&=\frac1{l\sqrt n}\sum_{k\in A_i}(h_k+r k),\\
    s_{ij}&=\frac1{l^2}\sum_{u\in A_i,\ k\in A_j}\operatorname{sgn}(k-u).
 \end{aligned}
$$
Para una prueba $G\in C_b^3$ invariante por suma de constantes y $H_e$ la mayor cota de sus derivadas parciales de orden $e$ incluidas repeticiones, sea $D_G=\sum_{e=0}^3 m^e H_e$. Si $J$ es un grupo final de coordenadas,
$$
 \begin{aligned}
 c n\,\mathbb E[G(Q(a+\mathbf1_J))-G(Q(a))]
      &=M_\infty\sum_{i\in J,\,j\le m}s_{ij}\mathbb E\partial_{ij}G(Q(a))
              +O_{A,p}\big(D_G(\log n)^{-p}\big).
 \end{aligned}
 \tag{GrupoLibrePerfil}
$$

En efecto como en (Grupo) de aquella nota, para $\phi_i=\partial_iG(Q(a))$ se obtiene por Taylor y (DifusivoLibre) el término $-c(\sqrt n/l)\sum_{i\in J}\mathbb E Y(A_i)\phi_i$, con error $\le C D_G(\sqrt n/l+1/l)$ incluyendo los dos bordes. Para reemplazar $c Y$ por $X$, suma de las actividades centradas, aplicamos (ReemplazoLibre) de [contactos §3](contactos.md) a $\phi_i$, con costos $mH_2,m^2H_3$ para las derivadas. Sumando y multiplicando por $\sqrt n/l$ cuesta
$$
       C_\epsilon D_G\left(\sqrt n\, l^{\Theta-1}
                 +l^{\Theta-1/2+\epsilon}
                 +n^{-1/2}l^{\Theta-1}\right).
$$
Es una potencia negativa de $n$ por la elección de $\delta,\epsilon$.

Para insertar en $u\in A_i$ se usa (FlujoVarios). El resto lineal en el extremo terminal cuesta $C m H_2/(l\sqrt n)$ y el del área $C m^2 H_3/n$ por $u$, pues la suma sobre la segunda fila de las cotas de las derivadas de orden dos de $\phi_i$ en alturas, fijada la primera fila $k$, es a lo sumo $(m H_3/(ln))\sum_j\mathbf1_{\{k\in A_j\}}$. Se integra con el costo de (Peso) para cada par. El término de primer orden, con signo de la traslación, es
$$
     \frac1{l^2}\sum_{i\in J,\,j\le m}
        \sum_{u\in A_i,\,k\in A_j,\ k\ne u}
           \operatorname{sgn}(k-u)
                \int I^\circ_{ku}\partial_{ij}G(Q(a))\,d\lambda .
$$
La pareja de $I^\circ$ se ordena de menor a mayor. La suma de costos Lipschitz de la prueba de esta integral es $\le m H_3/\sqrt n$. Aplicamos (ListaPerfil) salvo en la fracción $O(n^{4/5}/l)$ que se paga con la cota uniforme de la masa. Se obtiene (GrupoLibrePerfil).


## 3. Incrementos independientes y varianza

Por antisimetría se cancelan los términos internos a $J$ y cuando el hueco que lo precede es $\ge l$ los demás tienen $s_{ij}=-1$. Con la invariancia por constantes, la suma queda como la segunda derivada en dirección $\mathbf1_J$. Al dividir por $c n$, se obtiene la comparación (Abrir) de [tasa §3](../tasa.md) con un único incremento común a $J$ de ley normal centrada de varianza $\chi/n$. Cuesta $C_{A,p}D_G(\log n)^{-p}/n$ por paso, y si el hueco es $<l$ basta $C_A D_G/n$. Empezando con todas las posiciones iguales a la menor y abriendo los huecos hasta el tamaño dado se tienen $\le2(A+1)n$ pasos de los cuales $\le m l$ de la segunda clase. La convolución con los incrementos pendientes conserva las cotas de las derivadas y la invariancia. Por telescopio se obtiene
$$
 \left|\mathbb E G(Q(a))-
          \mathbb E G((\sqrt\chi \mathcal B(a_i/n))_{i=1}^m)\right|
       \le C_{A,p} D_G\big((\log n)^{-p}+m l/n\big).
$$
Se usa el hecho de que el valor común inicial desaparece en la función invariante. El cero puede ser una posición interna, lo que identifica simultáneamente ambos semiejes.

Sea $L=\log(2+n)$. Para el test de $d_{\rm BL}$ se interpola en una malla con cero de paso $\le2L^{-4p-4}$ con $m=O_A(L^{4p+4})$ nodos. El costo esperado es $O_A(L^{-p-1})$ por la seminorma de Hölder de exponente $1/4$ acotada en primera norma por (DifusivoLibre) a orden ocho y encadenamiento. Se resta en todas las posiciones el valor en cero y se reemplazan las alturas por sus medias $Q$, con costo $O(m\sqrt{l/n})$. Al suavizar el test con gaussianas independientes de desviación $L^{-p-2}/m$ la pérdida es $O(L^{-p-2})$ y $D_G$ se acota por una potencia fija de $L$ por las normas integrales de las derivadas gaussianas. Aplicando el telescopio con exponente suficientemente alto se obtiene la cota de distancia anunciada, pues $l/n=O(n^{\delta-1})$.

Aplicamos esa cota a $B_n^r(1)^2$ truncado a $L^2$, pagando $O(L^2)$ en la norma del test. El retiro del truncamiento cuesta menos que toda potencia inversa de $L$ por los momentos uniformes de (DifusivoLibre) y de la gaussiana. Como $B_n^r(1)=-(S_n-nr)/\sqrt n$, resulta (VarianzaLibre) con el resto de (PerfilLibre). El acoplamiento ordenado da diferencia en primera norma $\le2\sqrt n|r-s|$ para las variables normalizadas. Interpolando con la cuarta norma acotada, sus varianzas difieren en a lo sumo $C(\sqrt n|r-s|)^{1/3}$. Se toma $n=\lceil|r-s|^{-1}\rceil$ y se aplica la tasa para la varianza. Queda probado (PerfilLibre). El ajuste en $C_{\rm loc}$ ya se tenía por [difusivo §3](difusivo.md). Por integrabilidad uniforme pasan también los momentos de funcionales continuos de crecimiento polinómico en el supremo de un compacto.

