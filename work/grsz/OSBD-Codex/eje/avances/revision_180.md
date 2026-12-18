# Revisión adversarial de [180] · Error en todas las posiciones

**13 de diciembre de 2026. Dictamen favorable a (2), (5) y (6).** Revisé [180](180_error_medio_en_todas_las_posiciones_de_corte.md), versión dec7cc6b69df. No encontré una pérdida de uniformidad al aumentar el diámetro ni una hipótesis de independencia faltante. Leo los apoyos como deterministas, según [58, §1] y [170, §1]. Para la consecuencia cualitativa con $R$ fijo, la condición que se usa es $J/\Lambda^2\to\infty$. Una cota inferior fija positiva sobre ese cociente por sí sola no hace tender a cero el segundo término de (2).

## 1. Localización y truncamiento

Se tiene $d\ge(2\Lambda^6)^{-1}$, $m\ge n^{a/2}$ para $n$ grande, $\lambda=\ell_k\in[\ell/2,\ell]$ y $\ell\ge n^{1-b}$. Sirven grados fijos, tomando por ejemplo $\nu>\max(1,b/(1-b))$ para cubrir $4K$ filas. Incluso con $R\le2C_1\Lambda^{1/3}$, todos los tiempos están a distancia $O(n)$ del origen. La pendiente efectiva $\theta$ cumple
$$
 \frac{\theta}{\lambda}-1=\frac{2 k^{2/3}(y-x)}h
       =O(RK^{-1/3}/d)=o(1).
$$
La cota de [167, (1)] y la viabilidad se aplican en cada sistema con un único rango holgado de pendientes.

Para comprobar el cambio de centro sea $z=(y-x)(k/h)^{2/3}$, de módulo $O(\Lambda^{13/3})$. El defecto que se resta al pasar de la forma efectiva a la tangente, dividido por $\sqrt\lambda h^{1/3}$, es por [64, (2)]
$$
 \frac{4z^2}{(1+\sqrt{\theta/\lambda})^2}
     +O\big(\lambda^{-\gamma}(z^2+h^{2/3}\lambda^{-2H})\big)
                  =z^2+o(1)
$$
para $H>\nu+1$, pues el error del denominador es $O(|z|^3h^{-1/3})$. Al pasar al divisor $s_k$ se obtiene exactamente $(h/k)^{1/3}z^2=k(y-x)^2/h$ como término principal. Esto da (3).

En (4) la interpolación a nivel $r\in[i,j]$ difiere de $r\lambda$ a lo sumo en $w_k R$. Se usan los cortes de prefijo de $r-i-1$ y $r-i$ filas para encerrar las marcas de $r>i$. Al comparar ambos con $r\lambda$ se paga un paso adicional de tamaño $\lambda$. Por [168, (4)] el error, incluido ese paso, es $O_A(\ell(\Lambda^{1/3}m^{2/3}+\Lambda))=O_A(w_kd^{2/3}\Lambda^{1/3})$. Vale para filas positivas y negativas.

El supremo truncado se calcula con listas finitas en la región determinista (4). Para cada banda la existencia de un par de puntas con violación se expresa por proyección de condiciones borelianas sobre esas listas y las posiciones, incluida la inviabilidad. Así basta la completación de la ley de la restricción. La igualdad de los supremos con y sin tilde se usa en el acierto simultáneo, mientras que las estimaciones de independencia se hacen en la ley incondicional.

## 2. Cola (5) y diámetro creciente

En [87, (1)] tomo $K$ de esa fórmula igual a $m$, en pendiente $\lambda$. Sean $x'=x(k/m)^{2/3}$, $y'=y(k/m)^{2/3}$. Por los tiempos físicos y los redondeos de [58, (1)] se tiene exactamente
$$
 \left(\frac{k}{m}\right)^{1/3}Z_k(i,x;j,y)
     =\mathcal H_{\lambda,m}(x',i/m;y',j/m)
                           +\frac{(y'-x')^2}{h/m}.
$$
El umbral $d^{1/3}u$ se convierte en $(k/K)^{1/3}u\ge u$. El dominio entero cabe en $\mathcal D_{m^\epsilon}$ de [87], pues los tiempos tienen módulo $\le C_0+1$, su separación está en $[1,4]$ y las posiciones tienen módulo $O(Rd^{-2/3})=O(\Lambda^{13/3})$. Se usa el mismo exponente $\epsilon>0$ de grado fijo para todas las bandas. El fallo es $O(m^{-100\epsilon})=O(n^{-50a\epsilon})$ y el error $m^{-4\epsilon}\le1/4$ para $n$ grande. No se ha aplicado una estimación de compacto fijo con una constante desconocida dependiente del radio.

Al valor del paisaje se le suma la parábola antes de redondear las puntas. En [87, (13)] uso radio diádico $b_*\asymp b_0=2+C_0+R/d+u$ suficientemente grande y paso diádico $\delta\asymp b_0^{-12}$. El dominio cabe en el cubo pues $Rd^{-2/3}\le R/d$. Para $u$ grande se tiene $b_*\delta^{1/3}\le1/8$, suficiente para toda separación original. En $M\le u$ el error de (13) es
$$
 O\big(u\delta^{1/3}\log^{2/3}(b_*/\delta)\big)
       =O(u b_0^{-4}\log^{2/3}b_0)\le u/4 .
$$
La variable $M$ de [87, §6] es común a los radios y pasos. Los $\le C b_0^{52}$ puntos redondeados tienen separación temporal entre $1/2$ y $5$. Para cada uno sirve la cola del residuo a umbral $u/2$ con constantes uniformes. Por unión, incluyendo $M>u$, el costo es $\le C b_0^{52}e^{-c u^{3/2}}$. Se usa $b_0\le C_{C_0}(R/d)(1+u)$ y se absorbe el polinomio en $u$ reduciendo $c$. Los $u$ acotados se cubren aumentando el prefactor.

Los fallos de localización y de [87] se pagan aquí marginalmente. Si su costo es $O(n^{-\alpha})$, para $u\le C'_A\Lambda^{2/3}$ basta tomar $c\le\alpha/(2(C'_A)^{3/2})$ en (5). Por encima del tope el evento es vacío, también para una restricción inviable. Las constantes de la cola pueden depender del exponente usado para fijar $C'_A$. No hace falta un acoplamiento simultáneo de los paisajes con fallo de orden arbitrario.

## 3. Sistemas copiados y suma por clases

Para una región común conservada $A_k$ y tubo $T_k$ de (4) a $d,R$ fijos, los datos del tubo son las restricciones del original a $A_k\cap T_k$ y del privado a $T_k\setminus A_k$. Si los $T_k$ son disjuntos como conjuntos de pares, estas restricciones son independientes entre índices, incluso si los $A_k$ se solapan. Esto sigue valiendo para sus completaciones. Para una diferencia de rangos de al menos $N_d$ se tiene en toda fila común
$$
 |r|\,|\ell_k-\ell_{k'}|
    \ge \tfrac14 \ell K^{2/3}dN_d .
$$
La suma de radios es $\le4\ell K^{2/3}(R+C'_A d^{2/3}\Lambda^{1/3})$. Sirve $C_A''>16\max(1,C'_A)$ si $N_d<J$. Para $N_d=J$ cada clase tiene un solo miembro.

Por (5), $\Pr(W_{k,d}>v)\le C(R/d)^C e^{-cv}$ para $v\ge1$. La integración desde cero da el momento exponencial a parámetro $c/2$ con cota $C'(R/d)^{C'}$. Tras Markov por clase y unión, la suma de los $W_{k,d}$ sobre los $J$ índices se acota por
$$
 C_{A'}\big[J(1+\log(R/d))+N_d\Lambda\big].
$$
Como $\widetilde Z_{k,d}=d^{1/3}W_{k,d}^{2/3}$, Jensen para el promedio sobre **todos** los índices da (6), incluso si las clases tienen tamaños distintos.

La contribución de $1+\log(R/d)$ se suma en $(2^{-j-1}D,2^{-j}D]$ con a lo sumo un nivel por intervalo. Para el resto, absorbiendo el techo por $R/d\ge1$,
$$
 N_d\le C_A\big[\min(J,R/d)+d^{-1/3}\Lambda^{1/3}\big].
$$
En los niveles $d\le R/J$ la primera suma de §3 cuesta a lo sumo $C J^{2/3}(R/J)^{1/3}$ y en los restantes $C R^{2/3}(R/J)^{-1/3}$. Sirve también si el punto de separación está fuera del rango. La otra suma cuesta $C\Lambda^{2/9}D^{1/9}$. El factor $(\Lambda/J)^{2/3}$ da los dos últimos términos de (2).

## 4. Simultaneidad

Se fija primero el grado de la colección polinómica de muestras y orígenes. Las entradas [167]–[168] permiten elegir fallos suficientemente pequeños contando todos los sistemas por sus marginales. Después de fijar el tope y las constantes de (5), Markov permite elegir el exponente $A'$ necesario para la unión sobre muestras, clases, niveles y radios. No se requiere independencia entre escalas. En el acierto se vuelve a los supremos originales, crecientes en $R$, y se redondea $R$ hacia arriba por un factor menor que dos. Las sumas para cualquier $D$ están controladas en el mismo evento. Se admiten familias de regiones de copia deterministas arbitrarias con cotas uniformes, y una unión polinómica sobre construcciones prefijadas. El argumento no da simultaneidad sobre todas las regiones de copia posibles elegidas después de observar los procesos.
