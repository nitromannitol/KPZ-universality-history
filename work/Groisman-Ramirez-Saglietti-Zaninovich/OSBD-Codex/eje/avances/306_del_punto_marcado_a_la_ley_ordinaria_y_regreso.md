# Del punto marcado a la ley ordinaria y regreso

**14 de diciembre de 2026. Objetivo B.** Para la comparación de [305] se necesitan dos traslados distintos de eventos. Uno preserva el exterior y cuesta un factor cúbico tras un corte exponencial. El otro fuerza una separación observable de dos caminos en el ambiente de llegada. Precisamos también el regreso desde una separación. En todas las cuentas las épocas de las marcas se integran en **tiempo físico**.

## 1. Dos destinos y un punto al azar

Usamos el equilibrio ordinario de [304] a precio $r=Mp$, $M$ grande y $p$ en un compacto negativo, extremos $0,n$ a tiempo cero, $n\ge1$. Empleamos los dos lados de cada marca y el desempate inferior. Con $\lambda,\mathfrak m_n$ de [304] y la notación de [254, §1] ponemos
$$
 \begin{gathered}
 I=I_{0n}=D+B_{0n}/2,\quad
    d\nu_n=I\,d\lambda/\mathfrak m_n,\qquad
 Z_*=\frac{B_{0n}}{2I},\\
       0\le Z_*\le1,\qquad
       \mathbb E_{\nu_n} Z_*=\frac j{2\mathfrak m_n},
           \qquad 1/2\le\mathfrak m_n\le C .                      \tag{1}
 \end{gathered}
$$
Aquí $Z_*$ se pone a cero fuera del soporte de $I$. El punto $(i,u)$ de $\nu_n$ es una arista que empieza en la fila $i$ a tiempo $u<0$. Su fondo es la configuración antes de hacer pruebas. Escribimos $a=i+1$ y usamos $k_i$ del cono de dos puntas de [254, §§2,4] en la última unidad previa a $u$, y $m_i=f_i+f_a$ justo antes de $u$. Como en [304, §1], $I$ está soportado en $X_0>0,\ d_n>d_0$ y es $\le m_i^2$. Por [275, (2)] y [304, (1)] se tiene (1) y
$$
                      \nu_n\{m_i+k_i>l\}\le C e^{-d l} .          \tag{2}
$$
Los gradientes pueden usarse como funciones medibles de los relojes anteriores. En efecto la prueba de los comparadores en [304, §2] encierra dos entradas independientes de equilibrio a época $-M^2T$ usando comparadores comunes. En cada sitio a tiempo cero las dos salidas coinciden salvo costo $C_H d^{-H}+2 M a_0/B$ con $B=d^{1/2-\gamma}$ y $a_0=B^\gamma$ en la notación de esa prueba. El último término viene de las medias ordenadas y la integralidad, y basta enviar $d$ a infinito para $M$ fijo. La varianza condicional de cada indicador de nivel dados los relojes de la losa tiene entonces media tendiente a cero, pues las dos salidas son copias condicionalmente independientes. Esto da la afirmación para cada tiempo fijo, y simultáneamente para los racionales y todas las filas. La evolución causal desde esos cortes da la versión usada en tiempos reales.

Los dos elegidos desde el pasado comparten historia hasta una separación única casi seguramente. En un corte anterior se usa la entrada estacionaria determinada por el pasado y la regla de predecesora izquierda en los empates. En un encuentro los prefijos así elegidos coinciden. La existencia de un encuentro en tiempo finito se sigue de [269, §2] a $M,n$ fijos. La separación se identifica por la fila inferior $b$ y la época $s$ de la marca en $b+1$ donde el camino al destino derecho avanza y el otro se queda en $b$. Ambas afirmaciones son cualitativas.

Se consultaron las versiones siguientes de `../avances/auditoria_kpz/` el 14 de diciembre. Las dependencias de constantes se comprueban abajo. No se usa una comparación previa entre masas.

| Archivo | SHA-256 abreviado | Paso |
|---|---|---|
| `prueba/09_intercambio.md` | e22f03afb8a2c047 | líneas 75–111, niveles |
| `prueba/34_palabra.md` | ae3358b0a97c75ed | líneas 3–51, separación |
| `alternativas/contraer.md` | 7ef934ae7364dd13 | transformación |
| `prueba/37_borrar.md` | f55a19d6ebc8a32f | líneas 3–37, regreso |
| `prueba/49_masas.md` | 4b9bcdcc6c613f54 | líneas 72–79, eventos |

La segunda lectura de 09 figura en [269, §1]. `lecturas/palabra.md`, 28ac887d4b4586d3, acepta versiones anteriores de 34 y de la contracción y advierte sobre los auxiliares. `lecturas/parada.md`, 031c7d588cc22c4f, verifica la deducción de comparación con 34 y 37 en las versiones indicadas y la parte de 49, con sus respectivas hipótesis. Las operaciones se prueban aquí con (2).

## 2. Traslado por niveles

Sea $l\ge2$ entero. A $i,u$ fijos en $m_i+k_i\le l$ contraemos los tiempos del cono en la unidad anterior a $u$ por el factor $1-\tau$ desde su comienzo, con $\tau=1/(l+1)$. Es la contracción de [254, §4], inyectiva con densidad restringida $\le e$. Mantiene los órdenes entre filas iguales y vecinas, preserva el estado en $u$ incluidas las alturas absolutas con un ancla anterior y deja vacía la última porción de longitud $\tau$ en las cuatro filas $i-1,i,a,a+1$. Se agrega una marca de $i$ con tiempo uniforme en esa porción y una de $a$ en $u$. El primer tiempo se sortea de nuevo, condicionalmente al punto, los relojes y cualquier auxiliar que se conserve.

Supongamos que un evento $E$ en la ley con punto y el corte $m_i+k_i\le l$, $I>0$, implica después de ambas operaciones un único evento ordinario $\mathcal A$, el mismo para todos los puntos. La implicación debe valer casi seguramente para la elección del tiempo. Los auxiliares se toman con una misma ley producto, independientes de la pareja formada por la configuración y el punto bajo la ley marcada, independientes de la configuración bajo la ley ordinaria e independientes del nuevo sorteo de inserción en ambos casos. Entonces
$$
                  \boxed{\displaystyle
        \mathfrak m_n\nu_n(E)\le C l^3\mathbb P(\mathcal A)
                                               +C e^{-d l}.}       \tag{3}
$$
En particular para una partición numerable determinista del dominio de $(i,u)$ en celdas y eventos $\mathcal A_C$ de los relojes exteriores a recintos que contienen para cada punto de su celda las filas de distancia $\le l+2$ de $i$ en $[u-1,u]$, se admite $E=\mathcal A_{C(i,u)}$, $\mathcal A=\bigcup_C\mathcal A_C$.

**Prueba.** Denotemos por $P_x,Q_x$ los premios futuros hacia $0,n$ desde el corte en $u$ sin las inserciones, por $F,G$ los dos valores originales y por $b_i'=h_i+f_i$ la altura después de la primera inserción. Por la cuenta de [254, (4)] para $I>0$ y [275, §7], al agregar ambas en orden $i,a$ se tiene
$$
 \begin{aligned}
     F'&=b_i'+P_i+d_0,\qquad G'=1+b_i'+Q_a,\\
     b_i'+P_i-F&\ge X_0>0,\qquad b_i'+Q_i\le G'-d_n<G'-d_0,\\
     1+b_i'&>1+\max(h_i,h_a),\qquad
              d_0=(1+P_a-P_i)^+,\quad d_n\le f_i .
 \end{aligned}
$$
En efecto $d_n>0$ fuerza usar la altura superior nueva en $a$. La primera marca conmuta con todas las restantes de la porción hasta $u$.

En la realización de llegada, al mover el corte $v$ usamos el máximo
$$
  \mathcal M(v)=\max_{x:\,P_x(v)>-\infty,\ Q_x(v)<P_x(v)+G'-F'}
                                      (h_x(v)+P_x(v)).
$$
El máximo vacío vale $-\infty$. Es no decreciente. Siguiendo desde una fila admitida una continuación óptima hacia cero, su puntaje no baja y la desigualdad estricta permanece cierta, pues si fallara se podría cobrar el mismo tramo hasta el nuevo corte y continuar hacia $n$. Después de la segunda inserción $i$ califica, con puntaje $F'-d_0$. Antes de ella los premios desde $i$ son $P_i+d_0$ y $1+Q_a$ por las desigualdades anteriores y se da igualdad en la comparación de premios. La fila $a$ no califica ni antes ni después, pues después su opción realiza $G'$ y cuesta a lo sumo $F'$ hacia cero, y al pasar de ese corte al anterior ambos premios futuros desde $a$ aumentan en uno si son finitos. Las otras filas antes de esa marca dan a lo sumo $F$ hacia cero. Luego en la marca de $a$ se cruzan al menos $X_0$ niveles enteros de $[F'-2l,F']$, contando los estrictamente mayores que el máximo previo y menores o iguales que el posterior.

Usamos $I\le d_n X_0\le l X_0$, el precio de densidad $e(l+1)$ y Mecke en el par de tiempos, incluido $u$. En la realización de llegada se cuenta sólo la primera marca admisible por cada segunda, pues aquélla ha de ser la última en $i$ antes de la segunda. Todos los pares así contados se pagan con la **misma** indicadora de $\mathcal A$ y a lo sumo $2l+1$ niveles en total por monotonía. Se han mantenido las restricciones de partida al hacer el cambio inyectivo y al limitar las listas posibles. Esto da (3) por (2), primero anclando antes de un horizonte finito y luego por monotonía. En la variante de eventos exteriores basta observar que las dos operaciones ocurren en el recinto indicado.

## 3. Traslado con separación prescrita

En lugar de las dos inserciones de §2, tras la misma contracción añadimos la palabra
$$
                     i,\ a,\ \underbrace{i,\ldots,i}_{d_0}
                                                                    \tag{4}
$$
en $(u-\tau,u)$, en tiempos uniformes ordenados sorteados de nuevo con las mismas independencias. Entonces la separación en la realización de llegada tiene $b=i$ y $s$ es el tiempo de la **segunda** letra. Si un evento $E$ en el corte de §2 implica tras las operaciones el evento ordinario común $\mathcal A$, se cumple
$$
        \boxed{\displaystyle
          \nu_n(E)\le C e^{-dl}+
                    \exp\{C l\log(2+l)\}\mathbb P(\mathcal A).}     \tag{5}
$$

En efecto las cuatro filas vacías garantizan que en $u$ sólo cambian las dos alturas indicadas, cuyos valores son $b_i'+d_0,1+b_i'$. En el destino cero la opción de $i$ da $F'$ y gana incluso en empate con $a$, pues todas las demás filas cuestan a lo sumo $F<F'$. En el destino $n$ la opción de $a$ da $G'$ y supera estrictamente a todas las demás por $d_n>d_0$ y $G'>G$. La regla inferior escoge la menor fila ganadora en cada corte por ordenación de caminos con mínimo y máximo. En la segunda letra $a$ escoge estrictamente desde $i$ y en las repeticiones $i$ elige quedarse, pues la primera letra ya la elevó sobre su vecina izquierda. Esto da la separación.

Para un largo $h\le l+2$ la densidad de tiempos ordenados es $h!/\tau^h$. Tras el cambio por la contracción restringida usamos Mecke para las $h$ marcas manteniendo las condiciones de partida. Para $u$ y $h$ dados a lo sumo hay una lista que borrar en la realización ordinaria, pues $i=b$, la segunda marca está determinada y son todas las marcas de las cuatro filas en la porción indicada. La longitud de integración posible en $u$ es $\le\tau$ por $s<u<s+\tau$. Así basta el costo $C e\,l^2(l+2)(l+2)!\tau^{-(l+2)}$ sobre $\mathbb P(\mathcal A)$, por $I\le l^2$ y (1). Con (2) da (5). Como antes se agotan los horizontes y las filas para las integrales no negativas. En ambos cambios se usa la causalidad de la entrada anterior al intervalo y las propiedades casi seguras en el ambiente de llegada por la identidad de inserción.

## 4. Regreso

Sea $\mathcal C$ un dominio determinista de puntos y $U\ge0$ una función medible del punto y del ambiente sin la marca indicada. En la ley ordinaria con separación $(b,s)$ se tiene
$$
 \mathbb E\!\left[{\bf1}_{\{(b,s)\in\mathcal C\}}\,
          U(b,s,\omega\setminus\{(b+1,s)\})\right]
    \le\int_{\mathcal C} B_{0n}U\,d\lambda
    \le 2\int_{\mathcal C} I U\,d\lambda .                         \tag{6}
$$
Es Mecke con [276, §3] al agregar la marca en $i+1$, donde se probó $B_{0n}\ge1$ si se produce la separación elegida. Se admite condicionar en el exterior de un recinto determinista que contenga toda marca posible a borrar, leyendo en cada miembro la esperanza interior correspondiente. En efecto al multiplicar por cualquier función exterior no negativa, ésta se conserva al borrar y se aplica la misma desigualdad. En una losa finita con entrada entera y datos de continuación fijados por los relojes exteriores, el mismo argumento acota la suma de ensayos sobre las separaciones en la losa, aunque no se garantice la existencia de una separación. Se requiere la elección inferior consistente con esos datos.

Para el uso posterior en las unidades de [282], el cambio $u=M^2 t$ en (1)–(6) lleva el factor $M^2$ a la medida de los puntos. Es el mismo factor que en la intensidad de las marcas ordinarias. El área $I$ y el peso $B_{0n}$ siguen calculándose en alturas enteras. Tanto los costos de cambio como las conclusiones son independientes de $M,n$. $\square$
