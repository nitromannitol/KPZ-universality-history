# Revisión independiente de [105] · Rigidez por orden

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué [105, (1)–(5)](105_rigidez_por_orden_entre_dos_paisajes.md) y el uso de [87, §§3 y 6](87_tasa_del_campo_en_un_dominio_creciente.md). La rigidez vale con las potencias y el logaritmo escritos. La independencia requerida es la independencia mutua de las parejas de hojas de la partición. Para el corolario con error $C h^\alpha$ conviene precisar que las puntas están en un compacto del espacio y el tiempo y que la constante cubre duraciones arbitrariamente pequeñas. En §4 detallo la distinción, que importa al aplicar el enunciado.

## 1. Sustitución de una hoja

Fijemos las puntas racionales, $M$ determinista como en [105, §2] y una partición uniforme. Para toda lista de $C([-M,M]^2)^n$ el máximo restringido se alcanza por compacidad del dominio de cortes $[-M,M]^{n-1}$. Al variar una de las hojas su variación en módulo es a lo sumo la norma uniforme del cambio, por comparación de las sumas en cada lista de cortes. Esto da continuidad y medibilidad de $F$. También da el control unilateral en (4) al usar la monotonía y el carácter Lipschitz de $f$.

Sea $\mathcal E_i=\sigma((A_j,B_j):1\le j\le n,\ j\ne i)$. Por hipótesis, condicionalmente a $\mathcal E_i$ las marginales de $A_i,B_i$ son las dos leyes originales, idénticas por la [Definición 10.1, I de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7#page=54). Para $U_i$ y $U_{i-1}$ queda fija la misma función de la hoja interior. Luego $\mathbb E[D_i^*\mid\mathcal E_i]=0$. Aunque $X_i$ use hojas de $A$ a la derecha donde las dos listas mixtas usan $B$, sigue siendo $\mathcal E_i$-medible. La independencia de los incrementos de cada paisaje por separado, dada por el inciso II de esa definición, por sí sola no autorizaría este condicionamiento. Tampoco se condiciona en la constante del defecto ni en un acierto de regularidad.

Las listas puras tienen la misma ley, de modo que $\mathbb E U_n^2=\mathbb E U_0^2$. Así
$$
  2\sum_i\mathbb E[(U_n-X_i)D_i^*]
       =2\mathbb E[U_n(U_n-U_0)]
       =\mathbb E[(U_n-U_0)^2].
$$
No hace falta que las diferencias de índices distintos sean ortogonales. Con $R_i=\min(1,\sup_{[-M,M]^2}(B_i-A_i)_+)$, el cambio de $B_i$ a $A_i$ cuesta en su parte negativa a lo sumo $R_i$. Se tiene
$$
    \sum_i |D_i^*|= U_n-U_0+2\sum_i(-D_i^*)_+
                           \le 1+2\sum_i R_i.
$$
Las listas para $U_n$ y $X_i$ difieren en una sola hoja de la lista pura. Esto da el segundo renglón de (4), con el signo positivo de la parábola dentro del valor absoluto.

## 2. Probabilidad de (5) sin pérdidas logarítmicas

Con $h=(t-s)/n$ y una hoja unitaria $\mathcal S$, la [escala de DOV](https://arxiv.org/pdf/1812.00309v7#page=5) da en ley, como función de las dos puntas,
$$
 A_i(u,v)+(u-v)^2/h
      \ \stackrel{\rm ley}=\ h^{1/3}J_1(u h^{-2/3},v h^{-2/3}),
       \qquad J_1(a,b)=\mathcal S(a,b)+(a-b)^2 .
$$
Para verificar [87, §6] aquí basta restringir los ensayos 1 y 2 a tiempos $0,1$. Estos tiempos son exactos en toda malla. La [Definición 1.2](https://arxiv.org/pdf/1812.00309v7#page=3) y la [inversión del Lema 9.1](https://arxiv.org/pdf/1812.00309v7#page=46) permiten usar en ambas direcciones espaciales la [cola puntual del Teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15) y la [cola de incrementos del Lema 2.4](https://arxiv.org/pdf/1812.00309v7#page=16) para el residuo. La estimación se realiza en la ley de una hoja, sin requerir observaciones de tiempos intermedios.

Tomemos $b$ la menor potencia de dos $\ge 2+Mh^{-2/3}+n$, $j=\log_2 b$, $k_0=3j+9$. Entonces $b2^{-k_0/3}=1/8$. Para $k\ge k_0$, $\delta=2^{-k}$ y $N=j+k$, la duración uno satisface el requisito del ensayo 2. El fallo puntual al nivel $m_0 N^{2/3}$ es $\le C\exp(-c m_0^{3/2}N)$. Para el segundo ensayo, a distancia máxima $\le4\delta$ se mueven sucesivamente ambas puntas. Al nivel $m_0\delta^{1/3}N^{2/3}$ el fallo queda acotado por
$$
   C\exp(-c m_0^2\delta^{-1/3}N^{4/3})
           \le C\exp(-c m_0^{3/2}N).
$$
El conteo $C2^{16N}$ de [87] es suficiente incluso antes de restringir los tiempos. Con $m_0$ fijo tal que $c m_0^{3/2}\ge22\log 2$, aumentando el umbral si hace falta, la unión en $k\ge k_0$ cuesta a lo sumo $C2^{-6(j+k_0)}\le Cb^{-6}$ por hoja. Es clave usar los ensayos para este radio y estos niveles. La cota global sobre la constante aleatoria de [87] por sí sola no da esta conclusión al umbral fijo $m_0$.

Los redondeos sucesivos de cada par de puntas pertenecen a la malla más fina y distan a lo sumo $(3/2)2^{-k}$ entre niveles $k-1,k$. El ensayo puntual a nivel $k_0$, el encadenamiento de [87, (13)] y continuidad dan en todo el cuadrado de radio $Mh^{-2/3}$ la cota
$$
   \sup |J_1|\le m_0(j+k_0)^{2/3}
      + m_0\sum_{k>k_0}2^{-k/3}(j+k)^{2/3}
        \le C m_0(j+k_0)^{2/3}.
$$
Como $j+k_0=4j+9=O_{M,s,t}(\log(2+n))$, reescalar por $h^{1/3}$ da (5). El fallo total es $\le C n b^{-6}=O(n^{-5})$, suficiente para el $O(n^{-4})$ anunciado, por unión aun sin usar independencia.

## 3. Paso al límite para radio fijo

Denotemos por $G$ el acierto de (5) y por $\epsilon_n$ su cota determinista. En $G^c$ se usan $|U_n-X_i|\le1$, $|D_i^*|\le1$. La identidad del §1 aplicada antes de separar los sucesos da
$$
  \mathbb E[(U_n-U_0)^2]\le
       2\epsilon_n\left(1+2\sum_i\mathbb E R_i\right)
                         +2n\Pr(G^c).
$$
El segundo término es $O(n^{-3})$ y el primero es $o(1)$ por (2). Ningún producto de probabilidades entre el acierto y el error unilateral fue necesario. El radio permanece fijo en este límite.

Bajo (1) determinista la suma de $R_i$ es a lo sumo $C(t-s)$. Para $C$ aleatoria y $2/3<p\le1$, se tiene
$$
 \sum_i\mathbb E R_i\le n h^p\mathbb E C^p
      =(t-s)^p n^{1-p}\mathbb E C^p
      =o(n^{1/3}/\log^{2/3}(2+n)).
$$
Esta aplicación usa el test truncado de (4), sin precisar integrabilidad de $C$ ni deducir (2) sin truncamiento. Para $p>1$ hay integrabilidad. En el corolario con $C$ integrable y exponente $\alpha>2/3$ la suma de (2) se acota por $(t-s)^\alpha n^{1-\alpha}\mathbb E C$, del orden requerido. En los exponentes frontera la misma cuenta no bastaría.

## 4. Cuantificador del compacto

En [105, §1] entiendo la constante común para $C h^\alpha$ como $C_{M,s,t}$ integrable, válida para todas las piezas de las particiones uniformes de $[s,t]$ al crecer $n$, con $u,v\in[-M,M]$. Esto se cumple si el error vale para todo par de puntas en $[-M,M]\times[s,t]$ de tiempos estrictamente ordenados, aun cuando la duración tienda a cero. Conviene escribirlo explícitamente.

Si se entendiera sólo una constante por cada compacto de **cuádruplas** dentro de $\{s<t\}$, el corolario con esa lectura sería falso. Dos paisajes independientes satisfacen la independencia de parejas y, en cada uno de esos compactos, el supremo del defecto positivo dividido por la duración a la potencia $\alpha$ es integrable por [87, (5)] y la separación de la diagonal. Sus valores en $(0,0;0,1)$ son independientes con [ley Tracy–Widom GUE](https://arxiv.org/pdf/1812.00309v7#page=15) no degenerada. El enunciado (2) y el orden global de (1) no presentan esta ambigüedad.

## 5. Eliminación de la restricción espacial

Sean $H=t-s$ y $r\in(s,t)$. Para cada tramo de duración $d\le H$ en la composición a través de $z$, en [87, (5)] se tiene $\|p\|_2+2\le C_{x,s,y,t}(2+|z|)$. La contribución de los dos logaritmos multiplicada por $d^{1/3}$ es $O_{x,s,y,t}(\log^2(2+|z|))$ uniformemente en $r$, porque $d^{1/3}\log_+^{4/3}(1/d)$ está acotada. A la vez, para $|z|\ge 2\max(|x|,|y|)$,
$$
    -\frac{(x-z)^2}{r-s}-\frac{(z-y)^2}{t-r}
                        \le -\frac{z^2}{2H}.
$$
Se puede tomar una constante aleatoria finita común a los dos residuos de ambos paisajes. Elegir $M_*$ como el primer entero suficientemente grande para que el mayorante fuera de ese radio sea estrictamente inferior al menor de los dos valores directos es medible, tomando el supremo del mayorante continuo sobre $z$ racionales. Se incluyen también las dos puntas en la ventana.

La [Definición 10.1, III de DOV](https://arxiv.org/pdf/1812.00309v7#page=54) da máximos simultáneos para todas las ternas de tiempos y posiciones. Su iteración produce al menos una lista óptima para cada partición finita. En cualquier lista óptima la suma hasta un corte y la suma restante están acotadas por los valores directos de ambas partes. Su suma es el valor global, de modo que la composición por ese corte también lo alcanza. Por ello todas las posiciones intermedias de las listas puras están dentro del radio elegido, para toda partición a la vez. No se requiere controlar las listas mixtas al retirar la restricción.

Para $M$ determinista y $A_*=A(x,s;y,t)$, $B_*=B(x,s;y,t)$, resulta
$$
  \mathbb E[(f(A_*)-f(B_*))^2]
          \le\mathbb E[(U_n-U_0)^2]+\Pr(M_*>M).
$$
Se envía primero $n$ y luego $M$ a infinito. La inyectividad de $f$ da igualdad casi segura en las puntas fijadas. Para puntas racionales todas las particiones uniformes tienen tiempos racionales. En (1) basta extender por continuidad espacial desde posiciones racionales y usar intersecciones numerables. Finalmente la igualdad de los dos campos continuos en una parte densa numerable da igualdad simultánea casi segura.
