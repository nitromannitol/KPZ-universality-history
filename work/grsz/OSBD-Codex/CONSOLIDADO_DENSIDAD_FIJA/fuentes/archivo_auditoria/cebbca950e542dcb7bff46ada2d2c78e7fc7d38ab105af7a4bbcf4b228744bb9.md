# Desviaciones por la derecha en las unidades del reloj

Sea $D\ge1$ fijo. Para los precios de un compacto interior, $T$ suficientemente grande y $n$ entero con $|n-cT|\le D R_T$, existen constantes $a_0,d,C>0$ tales que para $B_T\le x\le a_0 T$,
$$
      e^{-C N_T(x)}\le
       \mathbb P\{\mathcal H_T(0,n)\ge x\}\le e^{-d N_T(x)} .
 \tag{Derecha}
$$
Para definir la tasa se toma $b\in[1/h_0,B_T]$ dado por
$$
            x=T\,w_{1/b}(r)/b,\qquad
            N_T(x)=T/t_r(b)=x/b .
 \tag{Tasa-propia}
$$
Existe y es único por (Inversas), continuidad y monotonía estricta. Se toma $a_0$ pequeño usando el mínimo positivo de $w_{h_0}$ en el compacto. Se tiene $N_T(B_T)=1$. Para $\lambda\ge1$ con ambos argumentos en el dominio y cierto $\omega>0$,
$$
          d_1\lambda^{1+\omega}\le
             N_T(\lambda x)/N_T(x)\le C_1\lambda^{2-\omega}.
 \tag{Cociente-tasa}
$$
En efecto, si $b'$ corresponde al umbral mayor, (Radios) da $d_2(b/b')^{1+\alpha}\le\lambda\le C_2(b/b')^{1+\beta}$. La tasa se multiplica por $\lambda b/b'$. Se puede tomar $\omega=\min(1/(1+\beta),\alpha/(1+\alpha))$.

## Compensar el desplazamiento de los éxitos

Existen $L\ge1,q_0,s_0$ fijos tales que, para $q\ge q_0$ entero con $s=T/((1+L)q)\ge s_0$,
$$
      \mathbb P\{\mathcal H_T(0,n)\ge(\zeta/2)q B_s\}\ge p^q/2
 \tag{Concatenar}
$$
con los parámetros de (Subir). En efecto pedimos $q$ éxitos en las primeras $q$ losas de largo $s$, avanzando el mismo número determinista $m$ de filas cada vez. El desplazamiento $k=n-qm$ en la última losa, de largo $t=Lqs$, satisface
$$
      |k-ct|\le A q R_s+D R_T\le (A+1)q R_s
$$
para $q$ grande según $L,D$, pues $R_T/R_s\le C((1+L)q)^{2\Theta}$ con $2\Theta<1$.

Fijemos $\epsilon\in(0,1)$ tan pequeño que $\epsilon(A+1)\le\zeta/4$. Elegimos $L$ grande. Entonces $v'(z)=k/t$ para algún $|z-r|\le\epsilon/B_s$. En efecto la desviación de velocidad es $\le(A+1)w_{1/B_s}(r)/L$ y por (Cambiar-precio) y (Radios) cada extremo de la ventana de pendientes cubre al menos $d_3\epsilon^\beta w_{1/B_s}(r)$ en velocidad. En particular para $s$ suficientemente grande el desplazamiento es positivo y la dirección está en un compacto interior ampliado.

Al volver de $z$ a $r$ para una trayectoria de ese avance se tiene exactamente
$$
   Z_r=Z_z-(z-r)(k-ct)+t\{v(z)-j-c(z-r)\}
         \ \ge\ Z_z-(\zeta/4)q B_s.
$$
La llave tiene signo favorable por convexidad. El costo de la corrección usa toda la desviación de avance, incluido $n-cT$.
Por (Puentes), la primera norma del premio centrado con piso a precio $z$ es a lo sumo
$$
          C B_t(z)\le C'(Lq)^\Theta B_s(z)
                   \le C''(Lq)^\Theta B_s
$$
por (Reloj) y la comparación de centros a escala $s$. Por Markov y descontando el fallo de acceso, con probabilidad al menos $1/2$ hay una conexión de precio $Z_z\ge-(\zeta/4)q B_s$. Se eligen primero $\epsilon,L$, luego $q_0$ y finalmente $s_0$. La última losa es independiente de los ensayos anteriores. La suma de los precios da (Concatenar).

Ahora tomamos $q=\lceil C_*N_T(x)\rceil$ con $C_*$ grande fijo. Como $s=t_r(b)N_T(x)/((1+L)q)$, por (Reloj),
$$
               qB_s\ge d_4 C_*^{1-\Theta}(1+L)^{-\Theta}x
$$
si $s\ge s_0$. Se fija $C_*\ge q_0$ para superar el nivel y después se disminuye $a_0$ para asegurar $s\ge s_0$. En efecto $b$ se hace uniformemente tan grande como se quiera reduciendo $a_0$, por el mínimo de $w_{1/b_0}$ a cada $b_0$ fijo. Como $q\le 2 C_* N_T(x)$ se obtiene la cota inferior de (Derecha).

## Estimación uniforme con extremos libres y varianza

La probabilidad de que exista **alguna** trayectoria de duración completa $T$ con $Z_r\ge x$, con la sola restricción de tocar una celda transversal determinista de ancho $R_T$ en algún momento de la losa, es a lo sumo
$$
                          C e^{-d N_T(x)} .
 \tag{Derecha-libre}
$$
En efecto en (Multiescala) se toma $b'=C' b$ con $C'$ fijo suficientemente grande. Si $b'>B_T$ se tiene $N_T(x)\le C''$ por (Radios), y basta el prefactor. En el otro caso $T/t_r(b')\le (C')^{-2}N_T(x)$, luego el primer término $C_0 T/t_r(b')$ en el umbral de (Multiescala) es a lo sumo $x/(2b')$. Se toma allí $u=x/(2b')=N_T(x)/(2C')$.

Para una pareja prescrita en la ventana consideremos $Y=H^+_{0,T}(0,n)+rn-jT$. Por (Puentes), $\|Y\|_2\le C_D B_T$. Además
$$
                 \mathbb E Y\le C_D T e^{-d_D T}.
$$
Con acceso se domina por el máximo libre hacia $n$ a precio $r$ menos $jT$, de media no positiva por la definición de $v$. En el fallo se añade a ese mayorante a lo sumo $(rn)^+$ por la opción vertical. La cota inferior ya probada con $x=B_T$ implica $\mathbb E Y^+\ge d_5 B_T$, luego $\mathbb E Y^-\ge d_5 B_T/2$ a $T$ grande. Por Cauchy–Schwarz, $Y\le-d_5 B_T/4$ tiene probabilidad al menos una constante positiva, incluso exigiendo acceso si se la disminuye.

Así para una pareja prescrita se puede quitar el prefactor de (Derecha-libre) disminuyendo el exponente. Se combina la cota alejada de uno en tasas acotadas con la exponencial en tasas suficientemente grandes. Esto termina (Derecha). Aplicando la fórmula de la varianza por dos copias independientes a los sucesos de ambos signos se tiene también
$$
                \operatorname{Var} H^+_{0,T}(0,n)\asymp_D B_T^2 .
 \tag{Varianza-semilla}
$$
En particular, bajo (CU), cuando $B_T\asymp T^{1/3}$ y $R_T\asymp T^{2/3}$, la varianza tiene orden $T^{2/3}$ y $N_T(x)\asymp (x/T^{1/3})^{3/2}$ en el dominio de (Tasa-propia). Estas últimas comparaciones se obtienen sustituyendo $w_{1/b}\asymp 1/b$. La demostración de (Derecha) no utilizó presiones.
