# 013 · Incrementos espaciales, penalización y presión

14 de diciembre de 2026, versión 2. Trabajamos en BD lateral, ley ordinaria a tiempo determinista, con las convenciones de 001 v2 y 002 v2. Usamos 003b v2 §2, 004 v1 §§1–4, 007 v2, 009 v2, 010 v2 §§1–2 y 012 v2 §§1–4. Todos los compactos de pendientes estarán contenidos en $(-r_*,r_*)$ y los de direcciones en $\mathcal I$ de 010, salvo indicación en contrario. Los centros se indican en cada estimación.

## 1. Una envolvente espacial de error exponencial

Para cada compacto de pendientes y $\delta>0$, con $r$ en ese compacto, cualquier edad $s\ge0$, sitio determinista $i$ y $z\ge0$,
$$
 \mathbb P\{\exists m\in\mathbb Z:
   |h^r_{i+m}(s)-h^r_i(s)+rm|>\delta |m|+z\}
                         \le C_\delta e^{-d_\delta z}.
 \tag{72}
$$
Rige también para el equilibrio minimizante $\nu_c$ de 007 con $R(c)=r$, o equivalentemente para una ley admisible de densidad empírica determinista $r$ por 008 v1 §2. Con sólo una media $r$ una mezcla de leyes de dos pendientes distintas puede violar (72). La uniformidad es la de la cota de probabilidad a edad fijada, sin supremo temporal dentro del evento.

Para demostrarla podemos reducir $\delta$ de manera que el compacto ampliado por $\delta$ siga en el intervalo de pendientes. Para un $r$ dado podemos tomar en 004 §1 una raíz que genere pendientes estrictamente entre $r$ y $r+\delta/4$, con holgura a ambos lados. En efecto $R$ es continua y recorre todo el intervalo abierto. Se elige un intervalo de direcciones en el que $R$ atraviese dos valores intermedios. La construcción del árbol sólo exige masa positiva en su interior. Se admite tanto una raíz a la izquierda de cero como una a la derecha eligiendo esos valores de un mismo signo. La positividad de las pendientes de 004 §2 se usó para dominar el plano, reemplazado aquí por la recta $r$. El resto de la construcción y (23) valen sin cambio de signo, pues sólo importa la diferencia de las pendientes. Una misma raíz sirve en una vecindad de $r$ con pendientes de la cadena en $(r',r'+\delta/2)$ para cada $r'$ de esa vecindad. Un recubrimiento finito da constantes uniformes.

Sea $n=\lceil |m|+z\rceil$ para $|m|\ge1$. En las $|m|$ aristas intermedias hacemos las comparaciones superiores de 004 §4, con $s_0=nA$, sin efectuar la última cota por longitud de lista. Si $s\ge s_0$, los gradientes de la recta de interés quedan dominados por los de la primera pendiente de la cadena tras la duración $nA$ en el ambiente final, salvo probabilidad $\le C|m|e^{-d n}$. Para $s<s_0$ se conserva la propia recta a duración $s$. En ambos casos la suma de los gradientes dominantes en orden de izquierda a derecha es la pendiente elegida por $|m|$ más la diferencia de dos premios de recta, de igual media, a duración $\le n A$. Por (8) esa diferencia es $\le \delta|m|/2+z$ salvo error $Ce^{-d_\delta n}$. Para la suma inferior se refleja, cambiando $r$ a $-r$ y trasladando las aristas. La unión sobre $m$ prueba (72). En equilibrio se usa (39) para pasar primero cada conjunto finito de aristas al límite y luego se aumenta el conjunto. Los eventos de exceso estricto son abiertos.

## 2. Reemplazar la semilla por un perfil finito

Fijemos un compacto de direcciones $K$ y números
$$
            \sup_{c\in K}|R(c)|<p_0<p_1<p<r_* .
$$
Si $c=(y-x)/T\in K$, consideremos el dato $f_i=-p|i-x|$ y la lectura $P=h_y^f(T)$. Para alguna constante $d>0$ uniforme en $x,y,T\ge2$ con esa dirección,
$$
                \mathbb E\exp(d|P-H^+_{0,T}(x,y)|)\le C.
 \tag{73}
$$
Además la máxima distancia a $x$ de cualquier origen óptimo de $P$ tiene cola $\le Ce^{-dz}$ a distancia $z\ge0$. Las dos afirmaciones tienen constantes que pueden depender de los márgenes elegidos.

Para $\epsilon>0$ pequeño fijo se excluyen todos los orígenes $i$ a distancia $\ge\epsilon T$ con probabilidad de fallo $\le Ce^{-b T}$. En efecto con $r=R(c)$ se tiene simultáneamente
$$
 H_{0,T}(i,y)-p|i-x|\le W_T(r;y)-r(y-x)-(p-|r|)|i-x|.
$$
Por (9) y (10) el lado derecho para esos orígenes es estrictamente menor que $H_{0,T}(x,y)$ salvo el fallo indicado.

Para $|i-x|\le\epsilon T$ usamos (54). Sea $b$ la última marca de $y$ y exijamos $b\ge(1-\epsilon)T$. Condicionalmente en ese instante, las alturas invertidas de semilla con origen $y$ son finitas en el recinto $[x-\epsilon T-2,x+\epsilon T+2]$ y sus gradientes están entre los de las rectas $\pm p_1$, salvo fallo exponencial en $T$. En efecto para $\epsilon$ pequeño y $T$ grande las direcciones de esos puntos desde $y$ tienen $|R|\le p_0$ por continuidad y paridad de $g$. Se aplica el argumento de (56) eligiendo $D'$ con $p_0<R(D')<p_1$ y haciendo unión sobre sitios. El error total, incluida la posible ausencia de última marca, es exponencial.

Denotemos $V_i=H_{0,T}(i,y)$ en este cálculo. Si $m>0$ se compara cada uno de los tres términos de (54) para $x+m$ con el término de igual desplazamiento terminal para $x$. Por telescopía, cada diferencia se acota por la de la recta de pendiente $-p_1$ sobre $m$ sitios, ya que los gradientes de la semilla son mayores o iguales que los de ella. Para $m<0$ se usa la pendiente $p_1$. Con (72), en el buen evento y simultáneamente en $|m|\le\epsilon T$,
$$
          V_{x+m}-V_x\le (p+p_1)|m|/2+Z,\qquad
                                 \mathbb P(Z>u)\le Ce^{-d u},
$$
tomando para $Z$ el máximo de los errores no negativos de esas seis envolventes, y cero si no hay última marca. Los desplazamientos terminales en (54) conservan sus bonificaciones. Esto controla tanto el exceso de $P$ sobre el premio de semilla como la distancia de todos los orígenes óptimos.

Para integrar el fallo de probabilidad exponencial en $T$, las dos cantidades se acotan siempre por $C(T+L_T)$ según el cono desde $y$, ya que se dispone en $P$ de la permanencia desde $y$ y $P\le B_T$ trasladado al destino. Por tanto para umbrales $u\le C_1 T$ basta la probabilidad de fallo y la cola de $Z$, y para $u>C_1T$ con $C_1$ grande se usa el cono factorial. Se ajustan las constantes en el rango acotado de tiempos. Esto prueba (73) y la cota sobre los orígenes.

## 3. Concentración de semilla y presión afín

Para todo $\epsilon>0$ fijo, $F=H^+_{0,T}(x,y)$ con dirección en $K$ verifica
$$
          \log\mathbb E e^{\theta(F-\mathbb EF)}
           \le C_\epsilon\theta^2 T/\log(2+T),\qquad
                        |\theta|\le T^{-\epsilon}.
 \tag{74}
$$
En efecto por (73) y Taylor, el logaritmo del momento centrado del error $F-P$ es $O(\theta^2)$ cerca de cero. Por Cauchy se combina con (67) para $P$ usando $\epsilon/2$ a tiempo grande, y se cubre el resto con el cono. Se obtiene (71) también para $F$. El argumento da una segunda vía a (53), sin estimación de energía de la semilla. Esta última sigue siendo útil para el borrado directo.

Para $r$ en un compacto de pendientes y $\lambda>0$ definimos
$$
          \mathcal P(\lambda,r)=\lim_{t\to\infty}
                   t^{-1}\log\mathbb E e^{\lambda W_t(r;0)} .
$$
El límite existe y es el supremo sobre $t>0$ por supermultiplicatividad del momento. Se elige un origen óptimo en la última losa, y el premio afín anterior hasta allí tiene la misma ley condicional que el de destino cero. Se usa no negatividad para la duración restante al dividir por bloques. El límite es finito por el conteo factorial. Para $0<\lambda<\lambda_0$ uniforme en el compacto,
$$
         0\le \mathcal P(\lambda,r)-\lambda v(r)
                        \le C\,\lambda^2/\log(1/\lambda).
 \tag{75}
$$
En particular la cota superior de la derecha domina $t^{-1}\log\mathbb E e^{\lambda(W_t(r;0)-tv(r))}$ en cualquier duración.

Para verlo usemos $Z(t)=\sum_n\mathbb E\exp(\lambda(H_{0,t}(-n,0)+rn))$ de 002 §3 con el parámetro sin escalar. Por submultiplicatividad y dominación del máximo, $Z(t)\ge e^{t\mathcal P(\lambda,r)}$. En $t=\lambda^{-4}$, el recorte del cono de 002 §3 y (67) con $\epsilon=1/5$ dan
$$
 Z(t)\le e^{-t}+(1+2Dt)
             \exp(\lambda m_r(t)+ C\lambda^2t/\log t).
$$
Como $m_r(t)\le tv(r)$ y $t^{-1}\log(2+2Dt)\le C\lambda^2/\log(1/\lambda)$, sigue la cota superior. La inferior es Jensen y el supremo de las medias.

## 4. Centro de las rectas

La misma comparación mejora el sesgo para las pendientes interiores. En $t\ge2$ grande tomamos ahora $\lambda=\log t/\sqrt t$. Sigue siendo admisible en (67) con $\epsilon=1/3$, y para el recorte factorial. De
$$
 e^{t\lambda v(r)}
   \le e^{-t}+(1+2Dt)
        \exp(\lambda m_r(t)+ C\lambda^2t/\log t)
$$
se deduce localmente en pendiente
$$
                0\le tv(r)-m_r(t)\le C\sqrt t .
 \tag{76}
$$
El sesgo de la recta es así de orden superior acotado por la raíz de la duración, sin el factor logarítmico de (9). No se identifica su término principal. La diferencia de un factor $\sqrt{\log t}$ respecto de la escala de concentración en (67) no se elimina mediante esta suma sobre todos los orígenes.
