# Franjas disjuntas y escala local

Fijemos una pendiente $r$, con $c=v'(r)$, $j=v(r)$, y un paso $0<h\le1$, con $r,r\pm h$ en un compacto interior. Para el horizonte $T$ ponemos
$$
 \begin{aligned}
 w_h(r)&=v'(r+h)-v'(r-h),\\
 b&=h^{-1}+hT w_h(r),\\
 U&=\max\{b,U_{r-h}(T),U_r(T),U_{r+h}(T)\},\qquad R=U/h.
 \end{aligned}
 \tag{Radio}
$$
En esta primera estimación $R$ es provisional. Cumple $R\ge T w_h(r)$ y $\sqrt R\le U$. No se usa una comparación entre $w_h$ y $h$.

## Salir y volver de la franja

En $[-t,0]$, $0<t\le T$, con destino fijo $y$ escribimos
$$
 \begin{aligned}
 m&=\lfloor ct\rfloor,\qquad
 S(x)=h_x(-t)-h_{y-m}(-t)+r(x-y+m),\\
 X&=h_y(0)-h_{y-m}(-t)+rm-jt
                 =\max_\pi\{Z_r(\pi)+S(i(-t))\},\\
 D(\pi)&=\sup_{0\le u\le t}|i(-u)-y+cu|.
 \end{aligned}
$$
Las trayectorias en el máximo van de la época $-t$ a $(y,0)$. Los gradientes son ordinarios de media $r$, de modo que $X$ tiene la ley de $X_r(t)$. Para algún $C_0$ fijo, $a\ge1$ y todo $q>0$,
$$
 \begin{aligned}
 \mathbb P\{\exists\pi:\ D(\pi)\ge C_0aR,\
     Z_r(\pi)+S(i(-t))\ge-aU\}&\le C_q a^{-q},\\
 \mathbb P\{X>aU\}&\le C_q a^{-q}.
 \end{aligned}
 \tag{Salida-franja}
$$
Si se omite $S$ también en el máximo, ambos costes son $\le C e^{-d\sqrt a}$.

En efecto, consideremos trayectorias con $sR\le D(\pi)\le 2sR$, $s\ge C_0a$. Cortamos en un instante de máximo desvío, permitiendo los límites de ambos lados de las marcas. El desplazamiento del sufijo difiere de su duración multiplicada por $c$ en al menos $sR$. Usando en éste el precio $z=r+h$ o $r-h$ según el signo, por convexidad
$$
  0\le v(z)-j-(z-r)c\le h w_h(r),\qquad
           Z_r(\pi)\le P_1+P_2-sU+hT w_h(r).
$$
Aquí $P_1$ es el máximo positivo a precio $r$ para tramos de época inicial fija y $P_2$ el mayor de los dos análogos a precios desplazados con época final fija, siempre en la franja de radio $2sR$ hacia $y$ de velocidad $c$. Por (Franja) tienen cola exponencial en unidades $U+\sqrt{2sR}\le C\sqrt s\,U$. La oscilación $|S|$ en el radio de la sección inicial tiene norma $p$ acotada por $C_p\sqrt{sR}$ por (Difusivo). Para $C_0\ge8$, si se alcanza $-aU$ alguno de estos tres aportes llega a $sU/8$. Tomamos $s=C_0a\,2^k$ y sumamos las probabilidades exponenciales y las de Markov a orden alto. Para la segunda línea basta añadir la franja central de radio $C_0aR$ aplicando de nuevo (Franja) y (Difusivo).


## Del primer momento a las dos colas

Sea $W_y(a)$ el máximo de $Z_r$ sin entrada, en toda la duración, hacia $(y,0)$ y con $D(\pi)\le C_0aR$. Puede valer $-\infty$. Depende sólo de la franja indicada. Tenemos
$$
       \mathbb P\{W_y(a)<-aU/2\}\le C/a,\qquad
       \mathbb P\{X<-aU\}\le C_q a^{-q}.
 \tag{Déficit-franja}
$$
En efecto $\mathbb P(X<-aU/4)\le4/a$ por la definición de $U$. En el complemento, por (Salida-franja) salvo coste $C_q a^{-q}$, todo óptimo del equilibrio está en la franja. Por (Difusivo), salvo el mismo tipo de error se tiene $|S|\le aU/4$ en su sección inicial. Se deduce la primera cota.

Fijemos ahora un entero $k>q$. Tomemos $k$ destinos, incluido $y$, separados por pasos $\lceil 4 C_0 aR\rceil$. Los $k$ máximos restringidos son independientes e idénticamente distribuidos. Usemos, sin embargo, un mismo equilibrio y los mismos relojes comunes para todos los tránsitos $X$. La diferencia de cada uno con el primero es una diferencia de dos incrementos espaciales centrados en los cortes extremos. Tiene norma $p$ a lo sumo $C_{p,k}\sqrt{aR}$, al igual que las oscilaciones de las entradas en las franjas. Por Markov a orden alto todas esas cantidades son a lo sumo $aU/8$ salvo coste $C_q a^{-q}$. Si $X<-aU$, en las $k$ franjas se tendría entonces $W<-aU/2$, porque siempre se puede ensayar en el equilibrio el camino restringido. El coste adicional es a lo sumo $(C/a)^k$. Esto demuestra (Déficit-franja).

De las dos colas y de la misma comparación con el máximo restringido obtenemos para todo orden fijo $p\ge1$
$$
 \sup_{t\le T}\|X_r(t)\|_p+
 \sup_{t\le T}\|W_t(r)-jt\|_p\le C_p U.
 \tag{Momento-franja}
$$
En efecto, para el déficit del máximo libre $W_t(r)-jt$ se repite el argumento de la primera cota de (Déficit-franja) con la segunda cota ya probada en vez de $4/a$. Queda también $\mathbb P\{W_y(a)<-aU/2\}\le C_q a^{-q}$, y el máximo libre domina al restringido. El caso $t=0$ es inmediato.


## Dos copias

Para cada $\epsilon>0$ se cumple
$$
 U_r(T)\le C_\epsilon b+\epsilon\max(U_{r-h}(T),U_{r+h}(T)).
 \tag{Retroacción}
$$
Damos el cálculo en primera norma. En dos de las franjas disjuntas, sean $X_1,X_2$ los tránsitos de equilibrio y $V_1,V_2$ los máximos restringidos truncados al intervalo $[-aU,aU]$, asignando el extremo inferior al vacío. Por (Déficit-franja) y (Salida-franja) hay óptimos de equilibrio dentro de cada franja salvo coste $C_q a^{-q}$. Dentro de ese evento bueno cada máximo restringido difiere de su tránsito en a lo sumo la oscilación de entrada. Al truncar ambos se conserva esa cota. Al retirar el corte sólo en el tránsito, usando (Momento-franja), resulta para cualquier $q>0$
$$
   \mathbb E|X_l-V_l|\le C\sqrt{aR}+C_q a^{-q}U,\qquad
   \mathbb E|X_1-X_2|\le C\sqrt{aR}.
$$
En el fallo basta $2aU$ para las dos truncaciones y se eleva en uno el exponente de caída.

Por centrado, Jensen y la independencia de $V_1,V_2$,
$$
 \begin{aligned}
 \mathbb E|X_1|&\le 2\mathbb E|X_1-V_1|+\mathbb E|V_1-\mathbb E V_1|\\
 &\le 2\mathbb E|X_1-V_1|+\mathbb E|V_1-V_2|\\
 &\le C\sqrt{aU/h}+C_q a^{-q}U.
 \end{aligned}
$$
La constante es uniforme en $t\le T$. Para $\epsilon_0>0$ pequeño fijamos $a$ grande y luego acotamos la raíz por $\epsilon_0 U/2+C_{\epsilon_0}/h$. Se sigue $U_r(T)\le C_{\epsilon_0}/h+\epsilon_0 U$. Al separar el máximo de (Radio) y absorber el propio término se obtiene (Retroacción).


## Iterar dentro de un intervalo

Para $B=1/h$ obtenemos en realidad
$$
            \sup_{|z-r|\le h/2} U_z(T)\le C(B+hT w_h(r)).
 \tag{Local-exacto}
$$
En un punto interior $z$ de $[r-h,r+h]$ apliquemos (Retroacción) con paso $(h-|z-r|)/2$ y $\epsilon=1/4$. Seguimos en cada iteración una de las dos ramas de costo máximo. Si se parte de $|z-r|\le h/2$, en el paso de índice $k\ge0$ la distancia al borde es al menos $2^{-k-1}h$ y la variación de velocidad utilizada es a lo sumo $w_h(r)$. La suma de los términos es a lo sumo $C\sum_{k\ge0}4^{-k}(2^k B+hT w_h(r))$. El resto va a cero a $h,T$ fijos por la cota inicial de (Tránsito).

De ahora en adelante usamos $R=B^2$. En toda la ventana $0\le t\le T\le B^2/w_h(r)$ y con $|z-r|\le h/4$,
$$
 \begin{aligned}
  \|X_z(t)\|_p+\|W_t(z)-t v(z)\|_p&\le C_p B,\\
  \mathbb P\{\text{algún óptimo de equilibrio tiene }
                            D_z(\pi)>aR\}&\le C_p a^{-p},\qquad a\ge1 .
 \end{aligned}
 \tag{Escala-propia}
$$
En la segunda línea el destino es fijo y $D_z$ usa la característica de $z$ en toda la duración $t$. Basta aplicar (Radio) con centro $z$ y paso $h/4$. Por (Local-exacto) las unidades resultantes son a lo sumo $C B$ para la altura y $C R$ para el radio. Usamos (Momento-franja) y (Salida-franja) con la cota de déficit del tránsito. Los factores constantes se absorben aumentando $C_p$ para $a$ acotado.

En particular, **si** $v'$ es localmente Lipschitz, tomando $B=C_1(1+t)^{1/3}$ con $C_1$ grande tenemos $t\, w_{1/B}(r)\le B^2$. Por tanto se cumplen las dos cotas de (Momentos-E) mediante (Difusivo) y (Escala-propia). La segunda usa traslación para centrar el tránsito en la fila inicial deseada. Esta deducción condicional no usa la presión ni conoce la ley límite del perfil.

