# Un producto de cancelaciones sin independencia exterior

## 1. Resultado para un máximo con precios

Para cada $0<a<1$ existen $\alpha>0$ y $C$ tales que en la situación de [valor](valor.md) si $Q=|\theta|T^{1/3}\ge1$, $0<|\theta|\le\pi$ y $D\le Q^\alpha$,
$$
        \boxed{\displaystyle
               \left|\mathbb E e^{i\theta M}\right|\le C Q^{-a}.}
 \tag{Fourier}
$$
Se conserva la fase cero sin acceso y la uniformidad local en la pendiente. Las listas y los precios son arbitrarios e independientes de los relojes, y deben entrar aditivamente, uno por cada extremo. El resultado es condicional si esos datos son aleatorios independientes. Para $H^+$ en el caso de una semilla y una sola consulta se suma el fallo de acceso, absorbible en la cota.

Tomamos $a<\nu<1$, $\epsilon$ con $\nu(1-\epsilon)>a$, y los parámetros de [grupos](grupos.md) reduciendo $r$ y después $\alpha$ para tener
$$
             (\nu-3\alpha)(1-\epsilon)-12r>a.
$$
Trabajaremos con $Q$ grande. Usamos $s,b,B$ de esa nota y $K=\lceil C_*\log Q\rceil$, fijando $C_*$ al final. Situamos $K$ losas de duración $s$ con inicios equiespaciados en $[T/3,2T/3]$, y preparamos en cada una de ellas una renovación independiente de **todos** sus relojes. Para $A\subset\{1,\ldots,K\}$ llamamos $M_A$ al valor cuando se usan las renovaciones en $A$ y los relojes iniciales en el resto. Cada muestra tiene la ley original.

## 2. Las sumas en un cuadrado

Fijemos $A$ y dos índices distintos $i,j$ fuera de $A$. Escribimos $A i=A\cup\{i\}$ y análogamente para las otras combinaciones. Vamos a probar que para algún $a'>a$, salvo costo $\le C Q^{-a'}$,
$$
                  M_A+M_{A i j}=M_{A i}+M_{A j}
 \tag{Cuadrado}
$$
con todos los valores reales. Se puede tomar cualquier $a'$ estrictamente entre $a$ y el miembro izquierdo de la desigualdad de parámetros anterior.

Entre las dos losas hay un segmento común determinista de largo $\ge T/(10K)$ dentro de $[T/4,3T/4]$. Consideremos en las cuatro versiones el ganador inferior. Si los dos ganadores de una diagonal se encuentran en ese segmento, la suma de sus dos valores es a lo sumo la de la otra diagonal. Basta intercambiar sus continuaciones en un encuentro, usando los precios separados y los relojes comunes entre las losas. Vale el intercambio en cualquiera de las dos lecturas en una marca.

Por [grupos §2](grupos.md), salvo costo rápido en las cuatro versiones, hay acceso, los ganadores pasan por parejas (Admisibles) en cada una de las dos losas y todos los puentes entre parejas que satisfacen las dos desigualdades geométricas de (Admisibles) tienen premio centrado de módulo $\le C_1 Q^{2\alpha} b$. La prueba por celdas de esa nota vale incluso si la finitud de algún precio exterior cambia entre versiones. Al comparar las versiones de una diagonal, cualquier ganador se puede realizar en la otra sustituyendo sólo los dos tramos, entre las mismas puntas, a costo $\le 4 C_1 Q^{2\alpha} b$. En particular los valores difieren a lo sumo en ese monto y el camino resultante es candidato de tolerancia $h=8 C_1 Q^{2\alpha} b$ en esa otra versión, conservando todo el segmento común.

Si no hubo encuentro tenemos en esta última muestra un candidato disjunto del óptimo elegido en el segmento. Aplicamos (Rival) de [franjas](franjas.md) con $u=Q^r$. En efecto $D\le u^{1/16}$, $1/(10 K)\ge u^{-1/4}$ para $Q$ grande y
$$
               q=(1+h)/B\le C Q^{2\alpha-\nu}\le u^{-A(\epsilon)}.
$$
Se usa $B\ge Q/\pi$ en la primera desigualdad. Se obtiene la cota de fallo anunciada por la elección de parámetros, tomando $p$ suficientemente grande en (Rival). Se aplica en cada diagonal sin condicionar en las renovaciones que dieron lugar al candidato. Esto prueba (Cuadrado).

## 3. Sumar sólo los cuadrados necesarios

Con $P_j=\{1,\ldots,j\}$ y $P_0=\varnothing$, para cada $j$ trasladamos la diferencia $M_{P_{j-1}\cup\{j\}}-M_{P_{j-1}}$ hasta $M_{\{j\}}-M_\varnothing$ por los cuadrados con $A=P_{i-1}$, $i<j$. Así por una unión sobre a lo sumo $K^2$ cuadrados, salvo costo $\le C K^2 Q^{-a'}$,
$$
          M_{P_K}=\sum_{j=1}^K M_{\{j\}}-(K-1)M_\varnothing.
$$
No se pide la igualdad en las $2^K$ configuraciones.

Condicionamos ahora en toda la muestra inicial. Los $M_{\{j\}}$ son independientes dado ese fondo. La media condicional de cada fase es $Z_j$, la media sobre la losa $j$ sola con su exterior inicial fijo. Usando que $M_{P_K}$ tiene la ley requerida y cobrando el error anterior **antes** de condicionar,
$$
             \left|\mathbb E e^{i\theta M}\right|
                   \le \mathbb E\prod_{j=1}^K |Z_j|
                                         + C K^2 Q^{-a'}.
$$
El factor del fondo puede definirse con módulo uno arbitrario en falta de acceso. Por (Renovacion) de [grupos](grupos.md) con $p=3$, la primera cantidad se acota por $(1-d)^K+C K Q^{-3}$. La constante $d$ no depende de $K$ porque esa prueba se hizo para cada tiempo en todo el intervalo central. Fijando $C_*$ suficientemente grande se obtiene (Fourier). La dependencia entre los $Z_j$ no interviene.

