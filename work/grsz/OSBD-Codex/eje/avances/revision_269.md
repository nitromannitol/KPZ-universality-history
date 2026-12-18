# Revisión adversarial de los momentos temporales uniformes

**14 de diciembre de 2026. Dictamen favorable a la versión corregida.** Revisé [269](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), SHA-256 abreviado cbc8c04d04311e8d. Quedan verificadas (1)–(4) bajo las entradas indicadas, con constantes comunes para todo $M=c^{-1/2}$ suficientemente grande, cada duración determinista $t\ge0$ y todos los órdenes declarados. Las dos precisiones requeridas en la primera lectura, sobre el extremo en la inserción y sobre curvatura, están incorporadas en §§1–2. No encuentro otra brecha.

## 1. Ley, versiones y separación de dependencias

Cotejé la tabla de [269] y reconstruí la parte temporal de las pruebas de densidad fija. En la carpeta de su auditoría consulté [08, proyección y extinción](../../avances/auditoria_kpz/prueba/08_umbral.md), 9b95059957277a42, [09, potenciales hasta niveles con peso](../../avances/auditoria_kpz/prueba/09_intercambio.md), e22f03afb8a2c047, [10, comparación y varianza](../../avances/auditoria_kpz/prueba/10_ruido.md), b82efe7e6875045f, y [11, promedio e inducción](../../avances/auditoria_kpz/prueba/11_momentos.md), 0f729054bc455110. Los dictámenes [diádica](../../avances/auditoria_kpz/lecturas/diadica.md), 7e6344a04a5c7e4e, y [secantes](../../avances/auditoria_kpz/lecturas/secantes.md), c8ccf52a4b2cf049, aprueban esos pasos dados sus insumos en compactos interiores. La uniformidad al eje exige el cálculo adicional de [269].

Se trabaja en la recta bilateral, con gradientes enteros $\eta_i=h_{i-1}-h_i$, ley ordinaria de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) y futuro independiente desde cada corte determinista. El flujo medio es $j=\mathbb E f_i=v(r)$, $f_i=1+\eta_i^+$. La identificación con la ley ordenada usada en [216, (2)](216_momentos_uniformes_del_equilibrio.md) se justifica incluso partiendo de las hipótesis mínimas de [211]. En efecto, [01, (Caminos)](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, usa los mismos premios crudos y la misma dualidad de [208, (1)–(3)](208_forma_dual_y_curvatura_media.md). La densidad espacial de Birkhoff se conserva por la identidad de corrientes de [03, primer apartado](../../avances/auditoria_kpz/prueba/03_equilibrio.md), cf6eb30e13fe82ad, pues $J_{\pm n}(s)/n\to0$ casi seguramente a tiempo fijo por integrabilidad y suma de colas. Condicionalmente a esa densidad $m$, Jensen para la entrada da flujo medio $j'\ge v(m)$. La igualdad en media $j-cr=G(c)$ fuerza $v(m)-cm=G(c)$ en cada componente salvo nulo. Por [02, conclusión](../../avances/auditoria_kpz/prueba/02_apoyo.md), 17a5597754487839, el minimizador es único. Así $m=r$ y se aplica la unicidad y el orden de 03 por (Cancelación). En un acoplamiento invariante de relojes comunes las discrepancias no pueden tener dos signos opuestos, pues una lista finita de marcas los haría cancelar con probabilidad positiva. La densidad fija determina el orden y, en caso de igualdad, fuerza coincidencia por traslación.

Para el límite de corriente basta comparar $J_0(s)$ con $W_s(r)$ de [208]. Sobre alcance $\le 2s$ su distancia es a lo sumo $\max_{0\le n\le 2s}|h_{-n}(0)-h_0(0)-rn|=o(s)$ casi seguramente por Birkhoff. La excepción tiene probabilidad tendiente a cero por el cono. Por [208, (2)] se obtiene $Y_s/s\to0$ en probabilidad a cada precio fijo.

La constante de [216, (2)] en la parte negativa se toma a orden cuatro **fijo**. Su prueba usa grados polinómicos fijos con [60, §3](60_centro_fisico_y_topologia.md), [211, (2)] y las secantes de [208, (7)] por [64, (2)](64_curvatura_de_la_forma.md). No se sustituye allí el tamaño del bloque por $t,D,T$ de [269]. Para la parte positiva, $r/M\to-1$ y basta ordenar con una única pendiente interior de dirección $1/2$ por [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md) y [216, §5]. Se usa (Gradiente) de [07](../../avances/auditoria_kpz/prueba/07_encaje.md), 2bdf74abb1464766, en esa pendiente fija. De [255, §3](255_rareza_relativa_uniforme_para_gradientes_positivos.md) basta el primer párrafo. El testigo del párrafo siguiente sí remite a (CU) y queda fuera del argumento. Las lecturas [recta](../../avances/auditoria_kpz/lecturas/recta.md), 86f363b18a89c2c3, [común](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f, y [encaje](../../avances/auditoria_kpz/lecturas/encaje.md), c8c9a1f144bbe9ea, cubren la ruta previa con las entradas allí especificadas. La [velocidad de 06](../../avances/auditoria_kpz/prueba/06_velocidad.md), 854da77aad4e8c0d, se admite en un compacto fijo para 07. No se necesita [268], [258], curvatura puntual ni la identificación final del paisaje de densidad fija.

## 2. La respuesta con una cuarta norma

El convenio nuevo de [269, §2] coincide con 01 y 09. La altura terminal cuenta la prueba simultánea y se usa una sola ancla anterior a las modificaciones, por ejemplo anterior a $-T-1$ para la cuenta con contracción. En particular se evita la siguiente falla del convenio de extremo derecho abierto de [59, §1](59_transferencia_osbd.md) si se trasladara literalmente a la marca de prueba. Para $T=0$, $a=(0,0)$ y $b=(0,\epsilon)$, la respuesta en $a$ sería cero y la de la fila cero en $b$ sería al menos uno cuando no hay otra marca allí. La primera cota de (3) exigiría $e^{-\epsilon}\le CM\epsilon$. El cambio de convenio no afecta ninguna ley ordinaria en los cortes deterministas.

En 08 el desempate mínimo produce etiquetas no decrecientes en el destino, coherentes al retroceder. De ahí la monotonía temporal de $\lambda_1$, la media uno de la distancia por traslación y la probabilidad $\lambda_1$ de que una fila sea elegida por algún destino. Para lo último cada origen ocupado se empareja con su último descendiente, finito por el cono.

Al revelar hacia atrás los relojes, la proyección de $\mathbf1_{\{\eta_1>l\}}$ es una martingala acotada. En horizontes acotados tiene una lista finita de cambios posibles por los dos conos. Su salto al revelar una marca de $i$ se calcula promediando el cambio en la entrada independiente. La integral de la suma de cuadrados de estos saltos potenciales queda acotada en esperanza por la varianza del indicador. A lista fija $P_i-Q_i$ es no creciente por cruce donde hay algún acceso, con infinitos permitidos. Si excede $l$ la marca sólo puede encender el indicador, en el resto sólo puede apagarlo. Con orígenes $k<b$, $b-k\le R$, para $l$ igual a la diferencia terminal se tiene $P_k-Q_k>l\ge P_b-Q_b$ por el desempate mínimo. Actualizar $k$ enciende el indicador y $k$ está entre los $R$ enteros que terminan en la última fila con diferencia $>l$. La lista se fija sin consultar la entrada. Cauchy–Schwarz, el promedio en $[t/2,t]$ y Markov para $b-k>R$ dan exactamente (Balance-umbral) usado en [269]. En $|l|>2M$ la raíz de la varianza cuesta $CM^2/l^2$ por la cuarta norma en ambos signos. La suma total cuesta $CM$. Para $t<1$ basta la cota uno.

Por (2), $\|f_i\|_q\le Cq$ para $q\ge1$. En una unidad con $N$ anillos de una fila,
$$
 (\textstyle\sum f)^q\le N^{q-1/2}(\textstyle\sum f^{2q})^{1/2}.
$$
Cauchy–Schwarz, la norma de Poisson y Mecke con valores previos dan $Cq^2$ en norma $q$ de la suma. Esto controla $Y_t$ por adición de unidades. Cada inserción tiene máximo de respuesta decreciente en sentido amplio y variación total igual al doble de ese máximo por los intervalos de nivel. En el promedio de 08 las edades en la lectura a $t-1$ son $\le t$. Si al retirar alguna marca real hay pérdida, todo ganador del destino afectado la cobra. En el tiempo cero hay entonces un origen elegido en $[0,\lceil\log t\rceil]$ salvo un exceso de alcance de una unidad. La unión en ley ordinaria cuesta $CM(1+\log t)t^{-1/3}+C_A t^{-A}$ para $t\ge3$. Hölder con orden diez para la suma de amplitudes da el factor $M^{9/10}(1+\log t)^{9/10}t^{-3/10}\le CM t^{-1/4}$. Para edades menores basta la amplitud inicial. La traslación transforma la variación total en la primera suma de (3) para filas vecinas. Entre tiempos se compensan los cambios de respuesta acotados por la diferencia previa de vecinos y se integra esa misma estimación. Para la segunda cota se condiciona en el cono futuro de longitud $1+\mathrm{Pois}(T+u)$ y se suman normas de amplitudes iniciales. Así se verifican los tres renglones de (3).

## 3. Qué se traslada de 09

En toda la aplicación los destinos están en la fila cero y las potencias involucran sólo $Y_t$. Para integrar a horizonte fijo basta (3) junto con
$$
 \sup_{s\le v\le s+1}f_i(v)\le f_i(s)+h_{i-1}(s+1)-h_{i-1}(s).
$$
Al mover la inserción, a distancia $m\ge2$ en tiempo acotado por $t_*$ deben quedar al menos $m-2$ avances ordinarios. La cota de 09 por $C(1+m)^2(1+t_*)^m/(m-2)!$ es sumable incluso tomando raíces cuadradas. Con ello se justifican las integraciones de Mecke y los límites laterales. Aquí sólo importa la finitud para cada horizonte y orden. En particular no se invoca una cota uniforme de momentos altos de diferencias espaciales de alturas.

Verifiqué el signo y la magnitud de (Rutas) en 09. Al integrar el cruce por una marca vecina y escribir $l=i+1$, $H=h^{li}=h^i\vee h^l$, $U=H-h^i$, $X=H-h^l$, $d=h^{il}-H$, la contribución con base $H-U$ es
$$
 {\cal P}(H-U,U+d)-{\cal P}(H-U,U)={\cal P}(H,d).
$$
En efecto $U_a>0$ implica $d_a=(1+b_i'-b_l')^+$, el máximo posible de $d$, donde las primas son las salidas simples. Queda el recorrido por $X$ y luego $d$ menos el directo por $X+d$. A coordenada de pago fija $H_a+z$, la integral de la distancia en la coordenada $k$ es $I_{ak}$ si $d_k\ge d_a$ y $I_{ka}$ si $d_k<d_a$. En el segundo caso las longitudes para $z<0$ y $z>0$ suman
$$
 \min(X_a,(X_k-s)^+)+\min(X_k,s)=\min(X_k,X_a+s)
 \quad(0<s<d_a-d_k).
$$
Como $X,d\le f_i$ coordenada a coordenada, cada área cuesta a lo sumo $f_i^2$. La derivada del test da exactamente el factor $(p-1)(|Y_t|+2m_i)^{p-2}$, sin costo exponencial en $p$ por delante.

La cuenta para (4) usa el máximo estricto de 09 hasta el primer destino del par. Aun con tiempos finales distintos, seguir un óptimo hacia $a$ conserva la desigualdad estricta frente a $k$, pues si se perdiera se podría seguir el mismo prefijo hacia $k$. En la realización con las dos marcas $i,l$ y $I_{ak}>0$ valen $X_a>0$, $d_k>d_a$ y
$$
 h'_a=b_i'+P_i^a+d_a,\qquad h'_k=1+b_i'+P_l^k.
$$
Justo antes de la segunda marca, la fila $i$ realiza ambos valores, así que no califica. La fila $l$ tampoco califica. Después de la marca se tiene $1+b_i'+P_l^k=h'_k$ y $1+b_i'+P_l^a\le h'_a$. Antes se agrega uno a ambos premios finitos desde $l$, conservando la comparación. Las demás opciones aportan a lo sumo $h_a$. Después de la segunda marca, la fila $i$ califica por $b_i'+P_i^k\le h'_k-d_k<h'_k-d_a$. De ahí el cruce de al menos $X_a$ niveles en $[h'_a-2b,h'_a]$ y $I_{ak}\le b X_a$.

La cola de $K_i$ se obtiene con $m=\lfloor b/10\rfloor$, costo $3^m/m!$ o exceso del conteo en $2m+1$ filas durante una unidad. Contraer los tiempos de los antecesores por $b/(b+1)$ conserva todo orden entre filas iguales o vecinas. La lista se recupera porque una marca anterior vecina de una movida también sería antecesora dentro de la unidad. Por inyectividad el costo de densidad es a lo sumo $(1+1/b)^b$. El hueco en $i-1,i,l$ permite insertar $i$ con densidad $b+1$ y luego $l$ en el extremo. En Mecke para pares cada segunda marca determina a la primera como la última de $i$ anterior a ella. El máximo estricto en el ambiente de llegada cuenta a lo sumo $2b+1$ niveles en total, sumando todas las filas y tiempos. Si $F,G$ son posteriores, la contracción conserva las dos alturas y las inserciones modifican su diferencia en a lo sumo $2b$ por $m_i\le b$. El peso común en la llegada queda acotado usando $|Y'_t|+4b$. Esto prueba el coeficiente de (4) en ley ordinaria. Para $p=2$ sólo cuentan los dos tiempos del área, pues el peso es uno.

## 4. Comparación diádica de 10

Para $t>0$ se comparan $F=(0,t)$ y $R=(0,2t)$ con test $Y_t$ y $G=(0,0)$. En $-T$ las dos integrales por fila comparten integrando y sólo se paga la diferencia de longitudes. Con $n=2+t+M$, $T=n^{64}$, el costo truncado de [269] queda acotado por $C n^{-13} b^2$. La excepción cuesta en probabilidad
$$
 C(T+t+1)e^{-db}+Ce^{-dT}.
$$
En efecto se restringen los tres conos a $[-4T,0]$, se truncan allí las amplitudes iniciales a $b$, las de las marcas de la fila cero en $(0,t]$ a $b$ por Mecke y su conteo a $C(1+t)b$ por Chernoff. Se elige $C_0$ absoluto para obtener $CT^{-20}$. La norma segunda de $L_*(|Y_t|+2L_*)$ es $O(T^2)$ por (3) a orden cuatro, con $L_*$ la suma de las masas de los tres destinos. El costo del fallo en esperanza es $O(T^{-8})$.

En los tramos el descarte dentro de $[-4T,0]$ cuesta $CT^2 e^{-db}$ por Cauchy–Schwarz. A la izquierda un área no nula exige acceso desde la fila en duración $\le T+2t\le2T$. Las raíces de las probabilidades para distancias $m>4T$ suman $O(e^{-dT})$ por Chernoff, y a la derecha de cero no hay acceso. Basta disminuir $d$ antes de elegir $C_0$. En $(0,t)$ puede aportar el par $R,F$ aunque la contracción atraviese cero, por el peso constante. Después de $t$ no queda par activo. Al terminar, los potenciales valen en media $f_0(t)Y_t+f_0(t)^2/2$ y $f_0(2t)Y_t$, respectivamente. Cada paso por otra lectura cuesta a lo sumo $\mathbb E f_0^2$. Con (4) el precio total es $O(1+b^3)$.

Para $V(t)=\mathbb E Y_t^2$ y $B=\mathbb E f_0^2$ la compensación y la polarización de los incrementos estacionarios dan
$$
 2\mathbb E[(f_0(t)-f_0(2t))Y_t]
       =2V'(t)-V'(2t)-B .
$$
Se deriva primero en $s>t$ y luego se pone $s=2t$. La continuidad de las medias se obtiene por ausencia de marcas a tiempos fijos y la dominación en unidades del §3. Puesto que $Y_s/s$ es acotado en cuarta norma para $s\ge1$, su límite en probabilidad del §1 vale en segunda media y $V'(s)/s\to0$. Al telescopar el resto $2^{-k}V'(2^kt)$ desaparece a $M,t$ fijos. La serie restante admite la cota uniforme por $\log(2+2^kt+M)\le\log n+k\log 2$. Integrar desde cero da $Ct\log^3 n$ también a tiempos pequeños.

## 5. El promedio de 11 y la inducción

Sea $p\ge2$ par, $n=n_*=2+t+p+M$, $D=\lceil n^{1000(p+1)}\rceil$, $T=D^{100}$. Para $z\in[-D,0)$ se usa $R=(0,z)$. Tras trasladar el origen temporal a $z$, el corte inicial queda en $-(T+z)$, con $T+z\ge T-D$, y $t-z\le 2D$. Por (3) la suma esperada de diferencias de longitudes es $\le C M D^{-24}$. Como $b\le Cp^2\log n\le Cn^3$, el costo truncado se acota por
$$
 Cn(Cn^7)^{p-1}n^{-24000(p+1)} .
$$
La cota es uniforme incluso si $p$ domina a $M$ y $t$. Con $C_*$ fijo grande el mismo cálculo de fallo del §4 da $CT^{-50p}$. Por (3) a orden $2p$, la segunda norma del costo inicial es $\le(Cp^2T)^p$. Multiplicada por $CT^{-25p}$ permanece acotada. Para tramos, bordes y resto de Taylor se usa
$$
 \|m_i^2(|Y_t|+2m_i)^{p-2}\|_2\le[Cp^2(1+t)]^p
$$
y lo mismo con $f_0$. Aun el precio $Cp^3 T^2(Cn^3)^p(e^{-db}+e^{-dT})$ está acotado uniformemente, pues $e^{-db}\le T^{-d C_*p}$ y $\log T\ge 10^5(p+1)\log n$. Estas absorciones se hacen tras fijar $d,C_*$, usando $p\le n$.

Para el potencial de $F$ sólo queda el par $F,G$ en épocas anteriores a cero. El potencial de $R$ termina en $z$ y todas sus áreas preceden a $F,G$. Así se usa (4) con peso. El cruce de $z$ no cambia el potencial de $F$. En el extremo de $R$ la marca de prueba puede modificar ambas lecturas del test, lo que cuesta a lo sumo $2(p-1)\mathbb E[f_0^2(|Y_t|+2f_0)^{p-2}]$ con $f_0$ en el borde. Ningún paso requiere distancia mínima de $z$ a cero. La cota de (Pasado) se integra sobre $z$ por los momentos crudos. La corriente centrada de $-D$ a cero menos la martingala compensada da la integral de la actividad centrada. La isometría y la varianza ya demostrada acotan el costo adicional por
$$
 CD^{-1/2}\log^{3/2}(2+D+M)(Cn^3)^{p-1}\le C .
$$
No hace falta independencia entre el promedio y la corriente futura.

La compensación da el término de orden uno en el salto $p\,\mathbb E[(f_0(t)-j)Y_t^{p-1}]$ y un resto con factor $p(p-1)$ por Taylor integral. Tras truncar, separar en $|Y_t|\ge4pb$ y su complemento da el coeficiente $Cp^2 b^3\le C p^8\log^3 n$ delante de $m_{p-2}+(8pb)^{p-2}$. Fijados $t,p$, el mismo $R_0=C_1p^4\log^{3/2}n$ domina $8pb$ y $\sqrt{2Cp^2 b^3}$ para todos los tiempos y órdenes pares menores. Desde $m_0=1$, si $m_{a-2}(s)\le R_0^{a-2}(2+t)^{(a-2)/2}$ para $s\le t$, la integración da
$$
 m_a(s)\le s R_0^a(2+t)^{(a-2)/2}\le R_0^a(2+t)^{a/2}.
$$
El siguiente par por encima de $q\ge2$ es $\le2q$, el logaritmo sólo cambia por un factor absoluto y $Y_0=0$. Resulta la segunda cota de (1).

**Alcance.** Quedan verificados los momentos temporales ordinarios sin restricción entre duración, orden y $M$ grande. La uniformidad describe las constantes para parámetros deterministas. El argumento no da una cota para un supremo sobre los tiempos o las pendientes, una lectura en una marca escogida con los relojes, ni la parte espacial de 11 en todo el semieje.
