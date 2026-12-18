# Interacciones macroscópicas y cola de envolventes lejanas

**14 de diciembre de 2026. Objetivo A.** Identificamos una contribución de orden $\ell^{-5/2}$ en la suma de los grupos con distancia entre puntas grande. Su signo en la pérdida es positivo, de modo que se resta en la forma. La prueba conserva los grupos múltiples con las mismas puntas.

## 1. Interacciones de intervalos

Usamos las convenciones de [259, §1] y la raíz de [262] de $m\le\ell^P$ filas, $P$ fijo y tiempo $m\ell$. Para $i<j$ abreviamos
$$
 T_{ij}=-\delta(i,j\mid(i,j)),\qquad
            D_{[a,b]}=\sum_{i=a}^b c_i+
                                  \sum_{a\le i<j\le b}T_{ij}.      \tag{1}
$$
Los intervalos abiertos de filas dentro de la condición usan las posiciones enteras. Por [262, (1)], si $A,B$ son intervalos disjuntos de largos $a,b$ con $A$ anterior a $B$ y $S$ es el intervalo entre ellos, posiblemente vacío, entonces
$$
 \begin{split}
    -\delta(A,B\mid S)
       &= \sum_{i\in A,\,j\in B} T_{ij}\\
       &= \frac{2\kappa^2 ab}{m}\ell^{-5/2}
                + O_\epsilon\!\left(\ell^\epsilon
                      (m\ell^{-3}+\sqrt\ell\,m^{1/3})\right).
 \end{split}                                                       \tag{2}
$$
La misma estimación de la segunda línea vale para $-\delta(A,B\mid\varnothing)$ en lugar de $-\delta(A,B\mid S)$, aun cuando $S$ no sea vacío. Las estimaciones son simultáneas en las posiciones y largos, salvo fallo de potencia arbitraria, y el error máximo admite la misma cota en primera media. Para la primera igualdad basta aplicar la diferencia de cuatro intervalos a (1). Para la estimación se usa
$$
         D_U=|U|(v(\ell)-\kappa^2\ell^{-5/2})
             +\frac{|U|^2}{m}\kappa^2\ell^{-5/2}
             +O_\epsilon\!\left(\ell^\epsilon
                      (m\ell^{-3}+\sqrt\ell\,m^{1/3})\right)         \tag{3}
$$
en los cuatro conjuntos de la definición de $-\delta$, todos con $J\le5$. Se anula la parte lineal y la diferencia del cuadrado vale $2ab$ con cualquiera de los dos fondos. El caso vacío usa $D_\varnothing=0$. Si $a,b\ge c_0 m$, $c_0>0$ fijo, y $m\ge\ell^{9/2+\xi}$, $\xi>0$ fijo, $\delta$ tiene signo negativo con probabilidad tendiente a uno y la media admite el mismo equivalente con signo, con $\mathbb E[ab]$ para largos elegidos con los relojes.

La primera línea de (2) se refiere a los $T_{ij}$ de la **misma** raíz. En particular no se deduce ese signo para cada sumando, ni para cada pareja sin requisitos, ni una cota de variación total de la medida de puntas. Con la misma condición $m\ge\ell^{9/2+\xi}$ y para intervalos de cualquier largo con $A$ anterior a $B$, la suma normalizada $(\ell^{5/2}/m)\sum T_{ij}$ en cualquiera de esos rectángulos de posiciones converge al área del rectángulo en coordenadas $i/m,j/m$ multiplicada por $2\kappa^2$, en el sentido del error uniforme en rectángulos disjuntos indicado por (2).

## 2. Eliminar las envolventes cortas

Dado un entero $R$ con $1\le 2R\le m$, definimos para $d\ge0$
$$
        \psi_R(d)=2\min(1,d/(2R))-\min(1,d/R)
          =\begin{cases}
                 0& d\le R,\\
                 d/R-1& R<d<2R,\\
                 1& d\ge2R .
            \end{cases}
$$
Simultáneamente en $R$ y con los mismos tipos de control que en (2),
$$
 \boxed{\displaystyle
 \frac1m\sum_{i<j}\psi_R(j-i)T_{ij}
      =\kappa^2\ell^{-5/2}
        + O_\epsilon\!\left(\ell^\epsilon
          \left(\ell^{-3}+\frac{R}{m}\ell^{-5/2}
                            +\frac{\sqrt\ell\,m^{1/3}}R\right)\right).}  \tag{4}
$$
A diferencia de (2), la región retenida incluye todas las distancias desde $2R$ y puede acercarse en coordenadas de la caja a la diagonal.

**Demostración.** Para $r=R,2R$ tomamos los $r$ desplazamientos enteros de la partición de $\mathbb Z$ en intervalos de largo $r$. En cada partición $\mathcal P$ restringimos a $[m]$, incluyendo ambas piezas recortadas si son no vacías. La fracción de desplazamientos que separan $i,j$ es $\min(1,(j-i)/r)$ por los posibles residuos de la primera frontera entre ellos. Así con media aritmética sobre los desplazamientos, en cada palabra
$$
 \begin{split}
     F(r)&=\frac1m\sum_{i<j}\min(1,(j-i)/r)\,T_{ij}\\
         &=\frac1m\left(D_{[m]}-
                 \operatorname{prom}_{\mathcal P}
                              \sum_{I\in\mathcal P}D_I\right).
 \end{split}                                                       \tag{5}
$$
Los términos de un solo sitio se cancelan, y se cuentan exactamente los grupos que tienen puntas en bloques diferentes, sea cual sea el tamaño del subconjunto.

Para el miembro derecho de (5) aplicamos [262, (1)] al total y a cada $I$ con $J\le3$. Se conservan los factores $|I|/m$ de la parte del error procedente de la forma. En efecto
$$
    \sum_{I\in\mathcal P}\frac{|I|}m\left(1-\frac{|I|}m\right)
       =1-\sum_{I\in\mathcal P}\frac{|I|^2}{m^2}
             \in [1-r/m,1].
$$
Para la parte de fluctuación hay a lo sumo $m/r+2$ intervalos. La combinación da
$$
  F(r)=\kappa^2\ell^{-5/2}+
         O_\epsilon\!\left(\ell^\epsilon\left(
                \ell^{-3}+(r/m)\ell^{-5/2}
                                +\sqrt\ell\,m^{1/3}/r\right)\right).
$$
El acierto y el control en media son uniformes por [262]. La identidad $\psi_R=2\min(1,\cdot/(2R))-\min(1,\cdot/R)$ da (4). $\square$

## 3. Consecuencia en la forma y el coeficiente que falta

Tomamos cualquier $p\ge6$ fijo y
$$
                 R=\lceil\ell^p\rceil,\qquad
                 m=\lceil \ell^{p+1/2}\rceil.
$$
En (4) el último error antes de pérdidas tiene potencia $2/3-2p/3\le-10/3$ y el del cociente es de orden $\ell^{-3}$. Así
$$
   \frac1m\mathbb E\sum_{i<j}\psi_R(j-i)T_{ij}
           =\kappa^2\ell^{-5/2}+O_{\epsilon,p}(\ell^{-3+\epsilon}).
                                                                    \tag{6}
$$
Por $0\le\psi_R\le1$ esto implica también una cota inferior $(\kappa^2-o(1))\ell^{-5/2}$ para $m^{-1}\sum_{j-i>R}\mathbb E |T_{ij}|$, en el sentido de un minorante con ese valor. Se puede escoger el exponente $p$ tan grande como se quiera **antes** de enviar $\ell$ al infinito, agrandando también la raíz. La fórmula no trata un corte abrupto en $R$.

Definamos en esta misma raíz
$$
 \begin{split}
   C_m&=m^{-1}\mathbb E\sum_i c_i,\qquad
   Z_m=m^{-1}\mathbb E\sum_{i=1}^{m-1} Z_i,\\
   I_{m,R}&=m^{-1}\mathbb E\sum_{j-i\ge2}
                               (1-\psi_R(j-i))T_{ij}.
 \end{split}
$$
Los $Z_i$ son los de [259, §1]. Aplicando [262, (1)] al conjunto completo, su pérdida por fila en media es $v(\ell)+O_\epsilon(\ell^{1/2+\epsilon}m^{-2/3})$. Por (1) y (6) se obtiene
$$
       \boxed{\displaystyle
       g(\ell)=a(\ell)-C_m+Z_m-I_{m,R}-\kappa^2\ell^{-5/2}
                           +O_{\epsilon,p}(\ell^{-3+\epsilon}).}    \tag{7}
$$
El error indicado es menor que el término aislado. En esta separación de la forma aparecen, respectivamente, términos individuales, parejas vecinas, envolventes con interior no vacío y peso de distancia menor que $2R$, y la suma complementaria de envolventes lejanas. Sólo las dos últimas partes reparten el intervalo de transición. Las fronteras están incluidas aun en $C_m,Z_m$. La suma de grupos que se acaba de calcular proviene de la redistribución de las duraciones. No es una deducción del coeficiente total de $\ell^{-5/2}$ en $g$. Para éste hay que controlar al mismo orden las otras tres cantidades o su combinación, que aún pueden aportar o cancelar términos.
