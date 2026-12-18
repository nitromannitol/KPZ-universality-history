# Coeficiente de la raíz de una brecha de Palm y transición entre exponentes

**14 de diciembre de 2026.** Usamos los dos muestreos por punto de [225] y las unidades de [239]. El término principal de la media temporal de la raíz se simplifica si se conserva la ley por evento. Al ponderar por la intensidad hay una corrección explícita que puede divergir.

## 1. Resultados

Sean $N,\ell\to\infty$, $N=2\ell/\delta^2\le\ell^\nu$, $H=\ell N$, $p_s,p_t$ las intensidades de sitios ocupados y de pagos positivos. Escribimos $G$ para la longitud física de la siguiente brecha desde un punto bajo la ley de Palm correspondiente, sin ponderar por masa. Entonces
$$
 \begin{split}
 p_s\sqrt N\,\mathbb E_s^\circ\sqrt G
           &=\frac{\log N}{\sqrt{2\pi}}+O_\nu(1),\\
 \mathbb E_t^\circ\sqrt G
           &=\frac{\log H}{\sqrt\pi}+O_\nu(1),\\
 p_t\sqrt H\,\mathbb E_t^\circ\sqrt G
           &=\frac{1}{\sqrt{2\pi}}\left(
                    \log N+\frac{\log\ell}{1-\sqrt{2/N}}\right)+O_\nu(1).
 \end{split}                                                       \tag{1}
$$
El denominador temporal de la última línea no se puede reemplazar por uno con resto acotado si $(\log\ell)/\sqrt N$ es no acotado. Por ejemplo, se admite $N=\log\ell$. Las dos fórmulas de tiempo son compatibles porque
$$
             p_t\sqrt H=
             \frac1{\sqrt2(1-\sqrt{2/N})}+O_\nu(\ell^{-1/16}).
                                                                    \tag{2}
$$

Hay una descripción de todos los órdenes cercanos al crítico. Para $b>0$ sea $h=b-1/2$ y
$$
      D_h(L,U)=\int_L^U v^h\,\frac{dv}{v}
         =\begin{cases}(U^h-L^h)/h,&h\ne0,\\
                         \log(U/L),&h=0 .
           \end{cases}
$$
En la observación espacial ponemos $(R,C_*,a_*)=(N,\sqrt{2/\pi},p_s\sqrt N)$ y en la temporal $(R,C_*,a_*)=(H,2/\sqrt\pi,1)$. Uniformemente en $b$ en cualquier compacto de $(0,\infty)$ y $1\le L\le U\le R$,
$$
 \left|a_*\,\mathbb E^\circ[G^b\mathbf1_{\{L<G\le U\}}]
                -b C_* D_h(L,U)\right|\le C\max(L^h,U^h).         \tag{3}
$$
Para la media completa vale el mismo resultado con $L=1,U=R$ en los términos deterministas.

En particular para $b=1/2+\theta/\log R$, $|\theta|$ acotado, bajo la ley por punto con peso $G^b/\mathbb E^\circ G^b$, el logaritmo $\log G/\log R$ dista $O(1/\log R)$ en Kolmogórov de la probabilidad en $[0,1]$ con densidad proporcional a $e^{\theta x}$. Esta afirmación se refiere a una brecha bajo una ley ponderada. No es un promedio empírico de una lista de brechas dependientes.

## 2. La intensidad temporal con resto uniforme

Escribimos $M=\sqrt\ell$. En [208, (4)] $r=-M+O(M^{-2})$. Para $0\le u\le\delta$ tenemos $\delta/M=\sqrt{2/N}=o(1)$. La función $v$ es convexa por [208, (1)] y localmente Lipschitz por ser un supremo de funciones afines de pendientes acotadas. Donde existe $v'(r+u)$, cualquier dirección óptima coincide con esa derivada. Por [208, (5)] uniformemente ahí
$$
          v'(r+u)=(-r-u)^{-2}+O(M^{-5})
                    =(M-u)^{-2}+O(M^{-5}).
$$
Se ha usado el primer renglón de [208, (5)], sin derivar el resto del segundo. Por integración y continuidad absoluta
$$
             \Delta v=\frac{\delta}{M(M-\delta)}+O(\delta M^{-5}).
$$
Esto conserva un factor $\delta$ aun para intervalos de pendiente muy cortos. Sustituyendo en [232, (3)] y usando $\sqrt H=M\sqrt N$ se obtiene (2).

## 3. Un error integrable en la longitud logarítmica

En ambas observaciones
$$
       \int_1^R\left|a_*\sqrt u\,P^\circ(G>u)-C_*\right|
                            \frac{du}{u}\le C_\nu .               \tag{4}
$$
En espacio es [239, (3)] integrado con $m=u$. Para tiempo, primero en $1\le u\le\ell$, por [232, (2) y (5)],
$$
     \left|\sqrt u\,P_t^\circ(G>u)-2/\sqrt\pi\right|
                    \le C_\nu\left(u^{-1}+(u/\ell)^{1/8}\right).
$$
El error es integrable con norma uniforme. Entre $\ell$ y $H$ escribimos $m=u/\ell$. Por [239, (3)] y (2),
$$
     \left|\sqrt u\,P_t^\circ(G>u)-2/\sqrt\pi\right|
       \le C_\nu\left(m^{-e}+\sqrt{m/N}+N^{-1/2}+\ell^{-1/16}\right).
$$
Los términos constantes se integran sobre una longitud logarítmica $\log N$, que es $O_\nu(\log\ell)$. Así se obtiene (4). Aquí importa la distinción entre $\log N$ y $\log H$, pues no se ha supuesto $\log\ell=O(\log N)$.

Al escribir $T(u)=P^\circ(G>u)$, se tiene incluso en las longitudes atómicas
$$
 \mathbb E^\circ[G^b\mathbf1_{\{L<G\le U\}}]
    = L^b T(L)-U^b T(U)+b\int_L^U u^b T(u)\,\frac{du}{u}.
$$
Los bordes multiplicados por $a_*$ cuestan $O(\max(L^h,U^h))$ por [230, (1)]. En la integral usamos (4) y el mismo máximo. Se obtiene (3). La contribución de $G\le1$ es acotada y la de $G>R$ cuesta $O(R^h)$ por [230, (1)] con orden de cola mayor que el supremo de los exponentes considerados. Esto da el enunciado para la media completa.

Para $b=1/2$ resultan las dos primeras líneas de (1). Multiplicando la segunda por (2) se obtiene la tercera, porque $N^{-1/2}\log N$ y $\ell^{-1/16}\log H$ son acotados. Para la ley ponderada con $b=1/2+\theta/\log R$ aplicamos (3) entre $1$ y $R^x$, $0\le x\le1$. El término principal es $b C_* \log R\int_0^x e^{\theta y}\,dy$ y los errores incluyendo el extremo inferior son $O(1)$ uniformemente para $\theta$ acotado. Se divide por la fórmula de la media completa con término principal de orden $\log R$. Las dos colas exteriores cuestan $O(1/\log R)$ en esa ley. En $\theta=0$ la ley de comparación es uniforme.

## 4. Por debajo del exponente crítico en tiempo

Para $0<b<1/2$ fijo, si $L_0$ tiene la ley de $L$ en [232, (1)], se tiene además
$$
          \mathbb E_t^\circ G^b=\mathbb E L_0^b
                                 +O_{b,\nu}(\ell^{-e_b})           \tag{5}
$$
para algún $e_b>0$. La diferencia de colas en $(0,1)$ se acota por la variación total $O_\nu(\ell^{-1/8})$. Hasta $\sqrt\ell$ desde uno, el error relativo a $u^{-1/2}$ es $\le C_\nu\ell^{-1/16}$ por [232, (2)]. Desde $\sqrt\ell$ hasta infinito ambas colas son $\le C_\nu u^{-1/2}$ por [230, (1)] y [232, (5)]. Integrando contra $b u^{b-1}$ se obtiene (5) con $e_b=\min(1/16,(1/2-b)/2)$.

Se cotejó el tratamiento del exponente crítico del [tomo IX, cap. 204 §1](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, con [dictámenes §§9 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63. Su estimación para listas en ventanas ocupadas y con tiempo medido en unidades de avance no se usó en esta prueba. Aquí se trata la ley por punto en unidades físicas y se integran las colas de [232] y [239] en los dos rangos. En particular ninguna estimación de la otra línea sobre brechas de tamaño inferior a una unidad de avance se aplica al intervalo $[1,\ell]$.
