# Una corriente que domina un proceso de Poisson en orden convexo

**Sin (CU).** La prueba pasa por un sistema finito en el espacio con entrada de Poisson. Lo construimos en tiempo bilateral, como en la representación [A, §5](../../../notas/A/OSBD_integrabilidad_bulk.md). Usaremos el intercambio de marcas de [predicción del bit, §§8 y 12](../../prediccion_bit.md) con la parametrización por capas de [contactos, §3](../contactos.md). Aquí se da la cuenta completa con el borde de entrada. No usamos momentos de orden mayor que uno en el equilibrio de la recta.

## 1. Entrada y salida de un número finito de colas

Fijemos $j>1$. En la fila cero sea $h_0$ un proceso de Poisson bilateral de saltos unitarios e intensidad $j$, anclado en cero. En las filas $k\ge1$ usamos relojes independientes de tasa uno, independientes también de la entrada. Definimos
$$
 h_k(t)=\sup_{s\in N_k,\ s\le t}\{h_{k-1}(s)+1+N_k(s,t]\},\qquad
 \eta_k=h_{k-1}-h_k,\qquad f_k=1+\eta_k^+.
 \tag{Tandem}
$$
Trabajamos a tiempo determinista ordinario. Para cada $k$ la diferencia $h_k(t)-h_0(t)$ es finita, estacionaria en tiempo y de colas exponenciales, con constantes que pueden depender de $k$. En efecto, para el lado inferior se sigue hacia atrás la última marca de cada una de las $k$ filas. Se obtiene $h_k(t)\ge h_0(t-\Gamma_k)+k$, con $\Gamma_k$ suma de $k$ exponenciales de tasa uno independiente de $h_0$. Para el lado superior se procede por inducción. A $t$ fijo se agrupan los $s$ según $t-s\in[l,l+1)$, $l\ge0$ entero. Cada candidato centrado por $h_0(t)$ queda por debajo de
$$
 h_{k-1}(t-l)-h_0(t-l)+1+N_k(t-l-1,t]-(h_0(t)-h_0(t-l)).
$$
En efecto, las alturas son no decrecientes por la fórmula. Los dos conteos son Poisson independientes de medias $l+1,jl$. Usando una fracción de $(j-1)l$ para el primer término, Chernoff y la hipótesis inductiva, la probabilidad de exceder $z\ge0$ es $\le C_k e^{-b_k(l+z)}$. Se suma y se obtiene además que el máximo se alcanza en tiempo finito. La construcción por traslación en tiempo da la estacionariedad de las diferencias. Puede hacerse primero en tiempos enteros y continuarse entre ellos por la recursión en las marcas, que equivale al mismo supremo.

En una marca interior $h_k$ pasa a $1+\max(h_{k-1},h_k)$, con incremento $f_k$ evaluado justo antes. Todas las diferencias en un corte dependen sólo de los relojes anteriores al corte. Por estacionariedad de la diferencia con la entrada y por compensación,
$$
 \mathbb E[h_k(t)-h_k(0)]=jt,\qquad \mathbb E f_k=j\qquad(k\ge1).
 \tag{Tasa}
$$

## 2. El intercambio con destino posterior a la izquierda

Tomamos enteros $0\le p\le q$ y tiempos $t>0$ y cero. Sean
$$
 F=h_p(t),\qquad G=h_q(0),\qquad Q(t)=F-G .
$$
Para toda función convexa y Lipschitz $\Phi$ en los enteros, con diferencia hacia adelante $\phi(x)=\Phi(x+1)-\Phi(x)$,
$$
 \mathbb E[\Phi(Q(t)+f_p(t))-\Phi(Q(t))]
                 \ \ge\ j\,\mathbb E\phi(Q(t))\qquad (p\ge1).
 \tag{Generador}
$$
Si $p=0$, la tasa terminal es $j$ y el tamaño del salto es uno, dando igualdad para el generador correspondiente. Las marcas terminales son de prueba y el tiempo de lectura es determinista.

**El potencial.** Anclamos antes de todas las marcas que se comparan. Al trasladar el ancla desde cero se desplazan por una misma constante las dos alturas, lo que deja el potencial invariante. Una inserción en la entrada agrega uno a su altura desde entonces. Escribimos $h=(F,G)$ y $h^i$ para el par de resultados con una inserción en la fila $i$ a tiempo $u\le t$, $A=h^i-h$. Las respuestas son enteras no negativas, acotadas por $f_i(u-)$ en el interior y por uno en la entrada. Para $u>0$, $A_G=0$. Usamos
$$
 \begin{aligned}
 \mathcal P(h,A)&=\sum_{w=1}^{A_F}
             \phi\big(F+(A_F-w)^+-G-(A_G-w)^+\big),
 \\
 K(u)&=\mathbb E\sum_{i=0}^q \lambda_i\mathcal P(h,h^i-h),\qquad
 \lambda_0=j,\quad\lambda_i=1\ (i>0).
 \end{aligned}
$$
Los sumandos se leen en orden decreciente de $w$. En cada paso que suma uno a $F$ se evalúa la diferencia $\phi$ en las alturas antes del paso. Con $A_G=0$ la suma telescopa. Por eso $K(t)$ es el primer miembro de (Generador). Al atravesar el tiempo cero en sentido creciente sólo se elimina la respuesta en $G$ conservando la de $F$, por lo que $K(0+)\ge K(0-)$. Para pasar en esperanza se puede usar $\sup_{|u|\le1} f_i(u-)\le1+(h_{i-1}(1)-h_i(-1))^+$ en el interior y la cota uno en la entrada.

**Arista vecina.** En una losa de tiempo finito sin atravesar los destinos movemos la inserción en tiempo creciente. Sólo puede variar su efecto al cruzar una marca real de fila vecina. Para la arista $i,i+1=l$ integramos esa marca real por Mecke. En la configuración sin ella ponemos, con superíndices en orden de aplicación,
$$
 H=h^{li}=h^i\vee h^l,\qquad U=H-h^i,\qquad X=H-h^l,\qquad d=h^{il}-H .
$$
Los máximos son por coordenadas. En el orden $l,i$ no se cobra en un camino la pareja. El orden $i,l$ tiene la opción adicional de transmitir la nueva altura de $i$ a $l$ ganando uno. Esto incluye $i=0$, donde la nueva altura de $i$ es su anterior más uno. Por tanto $d\ge0$. La variación media de $K$ es la integral en tiempo de la suma por aristas de $\lambda_i\lambda_l$ veces la media de
$$
 \mathcal P(H-U,U+d)-\mathcal P(H-U,U)
       -\mathcal P(H-X,X+d)+\mathcal P(H-X,X).
 \tag{Arista}
$$
El primer par proviene de la marca real en $i$, el segundo de la marca real en $l$. Los pesos de las dos operaciones coinciden también en la primera arista. Las sumas son finitas y las esperanzas absolutas integrables por la cota de $\phi$ y (Tasa), pues dos inserciones cuestan a lo sumo la suma de los dos incrementos originales. Para la entrada se usa siempre el ancla anterior a la losa.

Cuando $u>0$ sólo importa $F$ y la suma telescópica hace nula (Arista). Cuando $u<0$, sean $b_i',b_l'$ las alturas producidas por las respectivas inserciones simples en sus filas. Si $P_i^a$ es el premio en el futuro desde $i$ hasta el destino $a$ ($F$ o $G$), sin altura inicial y con $-\infty$ si no hay acceso, escribimos
$$
 L_a=b_i'+P_i^a,\qquad R_a=1+b_i'+P_l^a,\qquad
 X_a=(L_a-h_a^l)^+,\qquad d_a=(R_a-H_a)^+ .
$$
En la fila cero el premio de permanencia cuenta sus marcas de tasa $j$. Así $d_a\le(1+b_i'-b_l')^+$ y hay igualdad si $U_a>0$. En particular, al parametrizar $U+d$ por capas se acumula primero $U$ y luego $d$. Más precisamente, para pesos $w$ superiores a $(1+b_i'-b_l')^+$ sólo se recorren los niveles de $U$ y a continuación se recorren los de $d$. Esto vale también con la evaluación antes de cada paso. (Arista) queda igual a
$$
        \mathcal P(H-X,X)+\mathcal P(H,d)-\mathcal P(H-X,X+d).
$$
Necesitaremos
$$
                    d_F>d_G\quad\Longrightarrow\quad X_G=0 .
 \tag{Orden}
$$
En efecto, si $d_F>0$ y $X_G>0$, existen las conexiones de $l$ a $F$ y de $i$ a $G$. En el corte de tiempo cero la primera trayectoria está a la izquierda de $G$ o en $G$, ya que $p\le q$. Los caminos se han encontrado y se pueden intercambiar las colas. Por ello $R_F-L_F\le R_G-L_G$ y $d_F\le(R_F-L_F)^+\le(R_G-L_G)^+=d_G$, usando $X_G>0$ en la igualdad final.

Comparamos los dos recorridos a la altura $H_F+z$ inmediatamente anterior a cada incremento de $F$, con $-X_F\le z<d_F$ entero. Las alturas de $G$ menos $H_G$ son, respectivamente,
$$
 C(z)=\begin{cases}\max(-X_G,z),&z<0,\\
                 (d_G-d_F+z)^+,&z\ge0,\end{cases}
 \qquad A(z)=\max(-X_G,d_G-d_F+z).
$$
Si $d_G\ge d_F$ entonces $C\le A$, y si $d_G<d_F$ hay igualdad por (Orden). Como $\phi$ es no decreciente, la diferencia de las dos sumas es no negativa. Por tanto $K$ es no decreciente.

**El pasado.** Al enviar $u$ a $-\infty$, la respuesta de ambos destinos a la inserción de la fila cero es finalmente uno casi seguramente. Basta tomar para cada uno una trayectoria que realiza (Tandem) y que ha salido de la entrada después de $u$. La cota superior por uno es determinista. Las demás filas tienen contribución que tiende a cero. En efecto, con $\phi=1$ (Arista) es nula a todo tiempo y en cero no hay cambio. La masa media total es $j$ por (Tasa), y la entrada sola alcanza ese límite. Se vuelve a $\phi$ general por acotación y se obtiene $K(-\infty)=j\,\mathbb E\phi(Q(t))$. Esto prueba (Generador).

## 3. Comparación convexa

Si $\Pi_j$ es un proceso de Poisson de tasa $j$ independiente del sistema, resulta para $0\le s\le t$
$$
 \boxed{\quad Q(t)\ \ge_{\rm cx}\ Q(s)+\Pi_j(t-s).\quad}
 \tag{OrdenPoisson}
$$
El orden se entiende como la desigualdad de las esperanzas para toda función convexa Lipschitz, con igualdad de las medias. A $t$ fijo tomamos en tiempo $u$ el test $\Phi_u(x)=\mathbb E\Phi(x+\Pi_j(t-u))$. Sigue siendo convexo, con la misma cota de Lipschitz, y $\partial_u\Phi_u=-j\Delta\Phi_u$ para la diferencia hacia adelante. Por compensación, la variación de $\mathbb E\Phi_u(Q(u))$ de $s$ a $t$ es la integral de la diferencia de (Generador) para $\Phi_u$. Los términos son integrables por (Tasa) y la cota de Lipschitz. La media se conserva por (Tasa). No se afirma aquí dominación de procesos como vectores.

