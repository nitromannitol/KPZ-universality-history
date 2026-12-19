# De la integral de contacto a la separación de dos caminos ordinarios

**Hipótesis.** (CU) en un intervalo abierto. Las constantes son uniformes en $\rho$ en cada compacto interior $K$. Se usan el sistema estacionario ordinario, los relojes que lo construyen y la notación de [contactos §1](contactos.md) para dos destinos $0,n$ a tiempo cero. Se desempata por la izquierda hacia atrás. Ponemos $c=v'(\rho)$ y
$$
 M_n=\int I_{0,n}\,d\lambda,\qquad
 d\nu_n=M_n^{-1} I_{0,n}\,d\lambda,\qquad
 Z=B_{0,n}/(2I_{0,n})\quad\text{bajo }\nu_n.
$$
Aquí $d\lambda$ es la ley ordinaria por Lebesgue en $u<0$ por conteo en $i\in\mathbb Z$. Tenemos $v/2\le M_n\le C_K$ y $0\le Z\le1$. La ley $\nu_n$ es una probabilidad de ambiente con fila y tiempo marcados. La comparación siguiente no supone una densidad acotada del ambiente sin la marca.

## 1. Una palabra aleatoria con preimagen controlada

Por (DosOrigenes) de [coalescencia](coalescencia.md), casi seguramente los dos caminos elegidos coinciden en el pasado remoto. Hacia adelante se separan una sola vez, en una marca de fila $b+1$ a tiempo $s<0$, quedando el de la izquierda en $b$. En efecto, al encontrarse al retroceder los dos emplean el mismo predecesor desde entonces. Llamamos $(b,s)$ a la separación, y valoramos las posiciones de las trayectorias después de la marca cuando hay un salto.

Sea $A$ un suceso de la ley ordinaria, pudiendo usar la separación, las trayectorias y datos auxiliares independientes. En el espacio marcado, para $l\ge 2$ entero y $0<\tau<1$, sea $E$ una prueba tal que se satisfaga la implicación siguiente.

* Si $I_{0,n}>0$, $m_i\le l$, en $(u-\tau,u)$ no hay marcas en $i-1,i,i+1,i+2$ y ocurre $E$, al agregar la palabra de [predicción del bit §10](../prediccion_bit.md) en orden, a tiempos uniformes ordenados en ese intervalo, independientes de los relojes y de todos los demás datos condicionalmente en el intervalo y la longitud de la palabra, se cumple $A$ casi seguramente. Se mantienen los datos auxiliares. El ambiente con la palabra usa la misma entrada antes del intervalo.

Entonces con $d=30000$,
$$
 \boxed{\displaystyle
 \nu_n(E)\le C_K\left(e^{-c_K l}+(1+l)^{d+2}\sqrt\tau+
          (1+l)^3((l+2)/\tau)^{l+2}\,\mathbb P(A)\right).}
 \tag{Palabra}
$$

**Prueba.** El costo de $m_i>l$ es exponencial por la prueba de (Peso), absorbiendo un polinomio. La masa del fallo de vacío con $m_i\le l$ es a lo sumo $C_K l^2(1+l)^d\sqrt\tau$ por (RecienteEstricto) con longitud uno, (AristaCercana), y §82 de la [prueba reunida](../prueba_objetivo.md). En efecto en la arista estricta el déficit es a lo sumo $l$ y la probabilidad condicional de ese fallo es a lo sumo $\min(1,4\tau)$. Aplicamos primero a un horizonte finito y luego lo quitamos.

En el resto se usa $I_{0,n}\le l^2$. Sean $j=i+1$, $d_0$ la componente de $d$ de [contactos](contactos.md) en el primer destino y $b'=d_0+2\le l+2$. La palabra es $i,j$ y después $d_0$ veces $i$. El vacío hace que el resultado en el corte $u$ sea el mismo que para la palabra instantánea. En efecto las actualizaciones de las demás filas en el intervalo conmutan con la palabra. Es importante verificar la separación con el desempate estipulado. En la notación de [predicción del bit §10](../prediccion_bit.md), $e>d_0$, $x<0$, $a_F>0$. Después de la palabra se tienen las alturas $H_i+d_0,1+H_i$ en $i,j$, con $H_i>h_j$ antes de la segunda letra. El primer destino prefiere estrictamente el paso por $i$ a cualquier competidor salvo $j$, con el que podría empatar. El segundo prefiere estrictamente $j$ a todos. En el primer destino el menor origen ganador en ese corte es $i$, por ordenamiento y elección del camino inferior en empates. En cada actualización el mapa de predecesores es monótono y se elige el menor admisible. En las marcas suplementarias de $i$ su predecesor es la misma fila, pues la primera actualización la deja por encima de su vecino izquierdo. En la letra $j$ el segundo pasa desde $i$ y el primero se queda allí. Por tanto $(b,s)$ es precisamente $(i,\text{tiempo de la segunda letra})$.

Para cada valor de $b'$ fijamos la lista de filas de la palabra. La densidad temporal de los puntos ordenados es $b'!/\tau^{b'}$. Por Mecke multivariado las sumas e integrales de la adición se escriben en la configuración ordinaria con la palabra ya presente, sumando las listas de marcas que podrían borrarse para obtener los datos de partida. En esa configuración sólo puede valer $i=b$ y $s<u<s+\tau$. Para cada $u$ y $b'$ hay **a lo sumo una** lista, pues debe contener exactamente todas las marcas de las cuatro filas en $(u-\tau,u)$. Por tanto la integral, sin la densidad temporal y el factor $l^2/M_n$, es a lo sumo $\tau\mathbb P(A)$. Esto vale también con datos auxiliares por integración. Se puede aplicar Mecke en cajas, condicionando primero hasta $-N-1$ para $-N\le u<0$ y con el ancla de alturas allí. La construcción ordinaria es causal y al retirar un número finito de puntos la evolución posterior se calcula con esa misma ancla. La unión de los horizontes usa monotonía de las integrales de las pruebas no negativas. Sumando en $b'$ se obtiene (Palabra).

En particular, para $l=\lceil(\log n)^{1/3}\rceil$ y $\tau=\exp(-(\log n)^{1/3})$, el costo de densidad es $n^{o(1)}$ y los errores son menores que toda potencia inversa de $\log n$. Un fallo de probabilidad $O(n^{-\alpha})$, $\alpha>0$ fijo, se transfiere con errores de esa clase si se verifica la implicación. Esta elección no conserva una tasa que sólo sea de potencia del logaritmo.

## 2. Escala del punto marcado

Sea $T_n=n^{3/2}$. Para $\varepsilon>0$ y $q>0$ fijos se tiene
$$
 \nu_n\left(\{|u|\notin [n^{-\varepsilon}T_n,n^\varepsilon T_n]\}
           \cup\{|i-cu|>n^{1+\varepsilon}\}\right)
     \le C_{K,\varepsilon,q}(\log n)^{-q}\qquad (n\ge 3).
 \tag{RangoMarca}
$$
Además, uniformemente para $L\ge 2$,
$$
 \sup_{n\ge1}\sup_{\rho\in K}
 \nu_n\left(\{|u|\notin [T_n/L,LT_n]\}\cup\{|i-cu|>Ln\}\right)
 \le C_K e^{-k_K\sqrt{\log L}}.
 \tag{AjusteMarca}
$$

En efecto en la ley ordinaria la probabilidad de $|s|>LT_n$ es $\le C_K L^{-2/3}$ por (DosOrigenes). Para $|s|<T_n/L$ los dos orígenes a duración $T_n/L$ coinciden. Si $T_n/L\ge1$, por (OriM) con momentos a la escala $t^{2/3}$ para los dos destinos, la probabilidad es $O_{K,p}(L^{-p})$ para cada $p$.  En $|s|\le LT_n$, (TubM) para el primer destino en esa duración da que la probabilidad de $|b-cs|>Ln/2$ es $O_{K,p}(L^{-p})$, pues el radio natural es $L^{2/3}n$. Se usa también la posición anterior a la marca, permitiendo un error de uno. Al agregar la palabra, $i=b$ y $|s-u|\le\tau$. Sea $t=T_n/L$. En la cola corta $|u|<t$, si $t\ge1$ se usa $|s|<2t$, con la cota anterior ampliando la constante. Si $t<1$ se conserva en Mecke la longitud $\min(t,\tau)$ en lugar de $\tau$. Se tiene $|s|<t+\tau$ y un origen común a esa duración requiere una cadena de marcas en las filas $1,\ldots,n$. La probabilidad de esa cadena es $\mathbb P(\operatorname{Pois}(t+\tau)\ge n)\le (t+\tau)/n$. Con el factor adicional $\min(1,t/\tau)$ en la cuenta de Mecke cuesta a lo sumo $2t/n=2\sqrt n/L\le2L^{-2/3}$. En la cola larga se aplica la cota ordinaria directamente. El fallo espacial con $|s|\le LT_n$ queda cubierto por $|b-cs|>Ln/2$ salvo tamaños acotados. Tomando en los tres casos $l=\max(2,\lceil\sqrt{\log L}/2\rceil)$, $\tau=\exp(-\sqrt{\log L}/2)$, el costo de densidad antes del factor adicional es a lo sumo $L^{1/4+o(1)}$. Esto da (AjusteMarca), y $L=n^\varepsilon$ da (RangoMarca).

