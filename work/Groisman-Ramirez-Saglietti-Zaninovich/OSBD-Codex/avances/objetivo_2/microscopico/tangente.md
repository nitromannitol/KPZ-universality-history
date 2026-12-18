# La ley de la interfaz y la tangente de una geodésica

## 1. Identidad en ley de trayectorias

Se puede utilizar la estacionariedad ya probada bajo (CU) y también su [demostración en el continuo](transportar.md) sin esa hipótesis.

Sea $\Gamma$ la geodésica en un paisaje dirigido independiente entre las dos entradas, de tiempo cero y uno respectivamente,
$$
                     B-R,\qquad -B-R .
$$
Aquí $B$ es un browniano estándar bilateral y $R$ un Bessel de dimensión tres bilateral, de mitades independientes desde cero, independiente de $B$. La curva maximiza la suma del precio de la primera entrada en su partida, su peso y el de la segunda entrada en su llegada. Entonces, como leyes sobre $C[0,1]$,
$$
       \boxed{\displaystyle
         (\mathcal I_0(s))_{0\le s\le1}
            \ \stackrel{\rm ley}=\ 
                (\Gamma(s)-\Gamma(0))_{0\le s\le1}.}
 \tag{Tangente}
$$
En particular ésta es la ley en (SegundaClase) a pendiente única. En la definición de $\Gamma$ las dos entradas comparten $B,R$. La identidad se refiere a la trayectoria recentrada, sin identificar los dos paisajes subyacentes.

Usamos la existencia y unicidad de $\Gamma$ y los [teoremas 1.1 y 7.4 de Dauvergne, Sarkar y Virág](https://arxiv.org/pdf/2010.12994#page=3). Para una curva $g$ pongamos
$$
          D_{u,h}g(s)=\frac{g(u+hs)-g(u)}{h^{2/3}},
                   \qquad 0\le s\le1.
$$
En la geodésica de $(0,0)$ a $(0,1)$, para cada lista finita de tiempos interiores distintos $u_i$, las trayectorias $D_{u_i,h}g$ convergen en ley cuando $h\downarrow0$ a copias independientes de $\Gamma-\Gamma(0)$. En efecto se toma $\epsilon=h^{1/3}$ en el [teorema 7.4](https://arxiv.org/pdf/2010.12994#page=29) y se resta el primer valor de cada curva. Se cancela así la posición auxiliar de centrado del teorema. Lo mismo vale para cualquier geodésica entre dos puntos deterministas, por escala y simetría de cizalla del paisaje. El desplazamiento de una recta de velocidad fija en el cociente es $O(h^{1/3})$.

## 2. Pasaje mediante un promedio en el tiempo

Fijemos $d_1<\cdots<d_k$ constantes no negativas y $0<a<b$ fijos. Para una función continua acotada $\Phi$ de $k$ trayectorias en $C[0,1]$, se tiene
$$
      \frac1{b-a}\int_a^b
          \Phi\big((D_{u+d_i,h}g)_{1\le i\le k}\big)\,du
          \ \longrightarrow\ m_\Phi
 \tag{PromedioTangente}
$$
en probabilidad, donde $m_\Phi$ es la esperanza en $k$ copias independientes de $\Gamma-\Gamma(0)$. Vale primero para $g$ geodésica de puntas deterministas que abarque en el interior $[a,b+d_k]$. La esperanza converge por §1 y convergencia dominada. Al elevar al cuadrado hay dos tiempos de integración $u,v$. Salvo en una unión finita de rectas, los $2k$ tiempos de evaluación son distintos. Aplicamos de nuevo §1 para obtener convergencia en segunda media.

Vale después para $g$ geodésica vertical infinita desde el origen. En un intervalo compacto contenido en $(0,\infty)$ que abarque en su interior a $[a,b+d_k]$, esta geodésica coincide con una de una familia numerable de geodésicas entre puntos racionales cuyas duraciones contienen ese compacto en su interior. Basta aplicar [Dauvergne, lema 3.3.1](https://arxiv.org/pdf/2302.07802#page=25) a una restricción algo más larga. Con probabilidad arbitrariamente grande basta alguna de una lista finita fija por continuidad creciente de probabilidades. Una unión finita transfiere la convergencia en probabilidad.

Finalmente vale para $g=\mathcal I_l$ con cada $l\ge0$ fijo. Esto se sigue de la continuidad absoluta en un compacto de tiempos como el anterior, comprobada en [empate §1](empate.md). La convergencia en probabilidad de una sucesión de funcionales a una constante pasa por continuidad absoluta sin necesidad de acotar la derivada de Radon–Nikodym.

Tomamos $k=1,d_1=0$ y $g=\mathcal I_0$. Por estacionariedad de los incrementos de [transporte de niveles](transportar.md) y (EscalaInterfaz) de [empate](empate.md) la esperanza de la expresión de la izquierda es exactamente $\mathbb E\Phi(\mathcal I_0|_{[0,1]})$ para cada $h>0$. El promedio está acotado, por lo que esa esperanza es $m_\Phi$. Esto prueba (Tangente).

## 3. Mezcla y reversibilidad de incrementos

En particular para cualesquiera $0\le d_1<\cdots<d_k$ fijos, cuando $n\to\infty$ por valores reales,
$$
      \big((\mathcal I_0(nd_i+s)-\mathcal I_0(nd_i))_{0\le s\le1}
                                                   \big)_{i=1}^k
             \ \Longrightarrow\
              (\mathcal I_0^{(i)}|_{[0,1]})_{i=1}^k
 \tag{SepararTangentes}
$$
para copias independientes de la interfaz. Basta el mismo cálculo de esperanza en (PromedioTangente) con $h=1/n$. Vale también para trayectorias en intervalos de longitud fija arbitraria por escala. A dos tiempos se obtiene mezcla de los desplazamientos de los incrementos. En efecto se prueba primero para dos funciones continuas acotadas de ventanas de longitud fija. Para funciones medibles acotadas de los incrementos de toda la semirrecta se aproxima en primera media por tales funciones con la misma cota de módulo, usando generación por tiempos racionales y regularidad de las leyes. Por estacionariedad el error no depende del desplazamiento. La afirmación es mezcla en el sentido ergódico para cada pareja de tests fijos.

Además $\Gamma(1-s)$ tiene la ley de $\Gamma(s)$ como proceso. Al invertir el tiempo se intercambian las entradas, operación que equivale a cambiar $B$ por $-B$, y la ley del paisaje invertido con intercambio de las dos puntas se conserva por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108). La simetría espacial y (Tangente) dan por tanto
$$
        (\mathcal I_0(b)-\mathcal I_0(b-s))_{0\le s\le b}
                   \ \stackrel{\rm ley}=\ 
                         (\mathcal I_0(s))_{0\le s\le b}
                       \qquad(b>0)
$$
usando nuevamente escala.
