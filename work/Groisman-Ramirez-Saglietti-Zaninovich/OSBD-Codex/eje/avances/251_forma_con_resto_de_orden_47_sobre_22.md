# Tres correcciones de la forma con resto de orden 47/22

**14 de diciembre de 2026. Objetivo A.** Combinamos el desplazamiento de [248] en los padres grandes y la estimación de soporte de [249]–[250] en los más chicos. Desaparecen las dos restricciones activas de [157].

## 1. Resultado

Con las convenciones de [161, §1] y [163, (1)],
$$
    g_3(\ell)=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
                            -c_{\rm fis}/\ell^2,\qquad
                       c_{\rm fis}=c_{\rm ind}-J_*>0.7785 .
$$
Para todo $\epsilon>0$ y $\ell$ suficientemente grande,
$$
 \boxed{\quad |g(\ell)-g_3(\ell)|
                        \le C_\epsilon\ell^{-47/22+\epsilon}.\quad} \tag{1}
$$
Aquí $g$ es la forma física por columna de [56], con relojes de Poisson de tasa uno. La mejora sobre $21/10$ es $2/55$. No se afirma que el orden sea óptimo.

## 2. Parámetros y esquina

Sea $4/15<\Gamma<10/33$. Tomemos $\theta>0$ suficientemente pequeño en función de $\Gamma$, en particular $3\Gamma+\theta<1$. Usamos $\lambda=\ell$, $M=\lceil\ell^{1+3\Gamma+\theta}\rceil$, $R=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor}$, $H_0=2^{\lfloor(\log_2\ell)/3\rfloor}$. En una raíz determinista de $M$ filas y duración $M\ell$, fijamos $U$ de $R$ filas con márgenes $\ge M/5$, y dividimos por mitades hasta hojas de altura $H_0$. Las pérdidas por visitas se anulan conjuntamente en inviabilidad completa. Sea $q_H=H/\ell$, $s_H=\sqrt\ell H^{1/3}$. Para las mitades $A,B$ de cada padre de altura $H>H_0$ probaremos, para toda $\epsilon'>0$,
$$
        |\mathbb E\delta(A,B)|\le C_{\epsilon',\Gamma}\ell^{\epsilon'}P_H,
      \qquad P_H=q_H\ell^{-5/6-\Gamma}
                 =H\ell^{-11/6-\Gamma}.                            \tag{2}
$$
Se usa el signo $\delta(A,B)=D_A+D_B-D_{A\cup B}$.

Sea $x=\log_\ell H-1$, $u=\min(x,0)$, $p=x_+/2$. Se tiene $x=2p+u\le3\Gamma$. Para la esquina de [129, (3)] de ancho $l$ usamos [138, §2] con $0<\zeta<1-3\Gamma$. Hasta distancia $\ell^\iota$ tomamos la primera cota de [127, (1)] y por encima la segunda con $\gamma=\iota$. Aquí $0<\iota<(1/2-\Gamma)/2$ es fijo, separado del exponente del resto. Son a lo sumo $h$ parejas a distancia $h$, con imposiciones previas en dos intervalos exteriores. Así el precio de la esquina es, salvo pérdidas arbitrarias,
$$
                    C(\ell^{-2+2\iota}+\ell^{p-5/2}l^{5/3}).
$$
El primero dividido por $P_H$ es $O(\ell^{-1/2+\Gamma+2\iota})$. Para $x\le-3\Gamma/2$ tomamos $l=H/2$ y se paga el segundo porque $2x/3+\Gamma\le0$. En ese caso esto prueba (2).

En el resto tomamos como en [157, §2]
$$
 \begin{split}
 y&=3(x-p-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor,
                           \qquad m=\lfloor l/4\rfloor,\\
 a_d&=(\Gamma+u-y/3)/4+\theta,\qquad d=s_m\ell^{-a_d}.
 \end{split}
$$
La esquina se paga pues $p+5y/3-x=-\Gamma$. Quedan tres términos con grupos de tamaños entre $H/4$ y $H$, con al menos $m$ filas libres a cada lado de una frontera intermedia, y ancho total dentro de $H$. Los grupos no tienen exigencias anteriores.

## 3. Comprobación de los márgenes

Se tiene $-3\Gamma/2<y\le3\Gamma/10$, $y\le x$ y $4(a_d-\theta)=(6\Gamma+4u-p)/5\ge0$. Así $\ell^{1/2}\le m\le\ell^{6/5}$ para $\ell$ grande, $m\le H/4$, $d\le s_m\ell^{-\theta}$ y $H\le M\ell^{-\theta}$. Para $H\le\ell$ usamos los topes de [250] y para $H>\ell$ los de [248], con $\xi>0$ pequeño. En ambos casos $b\lesssim\ell^{p+\xi}$ y $B_{\rm tope}\lesssim\ell^{2p+\xi}$. Como $s_M\gtrsim\ell^{5/6+\Gamma}$ y $2p\le3\Gamma<5/6+\Gamma$ tenemos $B_{\rm tope}=o(s_M)$ con margen. Además
$$
 d\asymp\ell^{5/6+p/4-\Gamma/2-\theta},\qquad
 \frac{d}{\ell^p}\gtrsim\ell^{5/6-13\Gamma/8-\theta}.
$$
La última potencia tiene exponente positivo para $\theta$ pequeño. También $d/\sqrt\ell$ crece como potencia, porque $1/3-\Gamma/2-\theta>0$. Por tanto se puede tomar $\eta>0$ fijo cumpliendo todos los márgenes de [248] y [250]. Es importante que [248] no requiera $B_{\rm tope}\ll d$.

Por último $T_H=b s_H/d^2\lesssim\ell^{z+\xi}$, con
$$
 z=p/2+x/3-5/6+\Gamma+2\theta
    \le z_*:=11\Gamma/4-5/6+2\theta<0
$$
para $\theta$ pequeño por la restricción $\Gamma<10/33$. La elección final de $\xi$ se hace después de fijar el número entero de cambios.

## 4. Balance y forma

En las estimaciones [248, (1)] y [250, (2)] escribimos $Q_H=\ell^u$ y $L_H=b^2 Q_H^2/s_m$. Dividimos por $P_H$ y, como en [157], omitimos las pérdidas $\ell^{O_n(\xi)}$ y las pérdidas arbitrarias adicionales. Para las potencias resultantes se obtiene la tabla siguiente.

| Precio | Potencia relativa | Cota superior |
|---|---|---|
| $T_H q_H H^{-2/3}\sqrt{Q_H}$ | $2\Gamma-2/3+2\theta+(u-p)/6$ | $2\Gamma-2/3+2\theta$ |
| $T_H q_H H^{-1}$ si $x\le0$ | $2\Gamma-1+2\theta-2x/3$ | $3\Gamma-1+2\theta$ |
| $T_H q_H/s_H$ | $p/2-5/6+2\Gamma+2\theta$ | $z_*$ |
| $L_H(d/s_m)^4$ | $u-y/3+\Gamma-4a_d$ | $-4\theta$ |
| $L_H b/d$ | $u-y/3+\Gamma+3p/4-5/6+\Gamma/2+\theta$ | $101\Gamma/40-5/6+\theta$ |
| $L_H T_H^n$ | $u-y/3+\Gamma+n z$ | $6\Gamma/5+n z_*$ |
| $q_H Q_H H^{-1/3} b/s_H$ | $(u-p)/3-1/3+\Gamma$ | $\Gamma-1/3$ |

En efecto $L_H/P_H$ tiene potencia $u-y/3+\Gamma=(6\Gamma+4u-p)/5$. En la quinta fila resulta $4u/5+11p/20+17\Gamma/10-5/6+\theta$, máxima en $p=3\Gamma/2$. Las demás cotas siguen de $u\le0$, $0\le p\le3\Gamma/2$ y $x>-3\Gamma/2$. Elegimos $\theta$ pequeño de modo que todas las cotas menos la sexta sean estrictamente negativas. Después tomamos $n$ fijo suficientemente grande para que $6\Gamma/5+n z_*<0$. Las pérdidas de $b$ se absorben eligiendo $\xi$ al final, y se ajustan los márgenes positivos. Esto demuestra (2), conservando la pérdida arbitraria de la esquina.

Escribimos $\Delta_M(I)=\mathbb E_M D_I-\sum_{i\in I}\mathbb E_M c_i$ como en [157]. Sumando (2) con $R/H$ padres por generación, dividiendo por $R$ y aplicando [138, (4)] con $\alpha=3\Gamma$ y $\tau=3\Gamma+\theta$, obtenemos para $D=\sqrt\ell$, $p(\ell)=(1+D)^{-2}$ y $v(\ell)=\ell+2\sqrt\ell-g(\ell)$,
$$
   v(\ell)=\kappa_D p(\ell)
         +\frac{1}{R}\sum_{Q\ {\rm hoja}}\Delta_M(Q)
         + O_{\epsilon',\Gamma}(\ell^{-11/6-\Gamma+\epsilon'}).
$$
Aquí $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}$, y se absorbió el número logarítmico de niveles usando antes pérdidas menores.

En cada hoja, [142, (1)–(2)] da **menos** la suma de $\mathbb E_M Z_i$ sobre las parejas vecinas, con $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$. El resto por fila cuesta $O_{\epsilon'}(\ell^{\epsilon'}H_0\ell^{-5/2})$ por las parejas a distancia al menos dos con exigencias interiores. Incluir las vecinas de las fronteras cuesta por fila $O_{\epsilon'}(\ell^{\epsilon'}\ell^{-2}/H_0)$ por [127, (1)]. Los dos exponentes de ahorro respecto de la unidad son $13/6$ y $7/3$, mayores que $47/22$.

Por [144, (1)] con $r=\lceil\ell^{9/8}\rceil$ pasamos a la pareja central de la raíz $N_\ell=\lceil\ell^{120}\rceil$ de [160]. Como $M\ge\ell^{9/5}$, el error por pareja es $O_{\epsilon'}(\ell^{-2-9/40+\epsilon'})$, y completar el coeficiente $(R-1)/R$ a uno cuesta $O_{\epsilon'}(\ell^{-2+\epsilon'}/R)$. De aquí
$$
 v(\ell)=\kappa_D p(\ell)-\ell^{-2}j(\ell)
                    +O_{\epsilon',\Gamma}(\ell^{-11/6-\Gamma+\epsilon'}).
$$
Aplicamos [143, (1)] y [160, (1)] con su error agregado $O_{\epsilon'}(\ell^{-5/2+\epsilon'})$. Eligiendo $10/33-\Gamma$ y las pérdidas menores que la tolerancia total queda (1), pues $11/6+10/33=47/22$.

## 5. Altura y campo

Para $k$ entero, $\ell=t/k$, $1\le k\le\ell^\nu$ con $\nu\ge1$ fijo, todo perfil medible entre semilla y plano, $0<\gamma<1/2$ y $\epsilon>0$, se obtiene
$$
 \sup_z\left|\Pr\left\{\frac{h(t,k)-kg_3(\ell)}{\sqrt\ell\,k^{1/3}}\le z\right\}
                     -F_{\rm GUE}(z)\right|
 \le C_{\nu,\gamma,\epsilon}
      \left(\ell^{-\gamma}+k^{-2/3}+k^{2/3}\ell^{-29/11+\epsilon}\right).
$$
Es [75, (1)] trasladada por (1) con la cota de densidad de [63, (1)]. En el campo de [59, (1)] tomamos centro
$$
         K(t-s)g_3(\ell)+\beta\tau(y-x),\qquad \beta=1+\ell^{-1/2},
$$
con $\tau\sim2\ell K^{2/3}$ y divisor $\sigma\sim\sqrt\ell K^{1/3}$. En un compacto de $s<t$ la alteración normalizada del centro está acotada por
$$
       C_{\epsilon,\mathcal C}
              (K^{2/3}\ell^{-29/11+\epsilon}+K^{1/3}\ell^{-3/2})
$$
por (1) y, **por separado**, $|b_\ell-\beta|\le C\ell^{-2}$ de [115, (2)]. En tiempos físicos de [209, (1)] se usa $\beta T(t-s)+(g_3-\ell\beta)(j-i)$. El error de pendiente multiplica a $T(t-s)-\ell(j-i)=O_{\mathcal C}(\ell K^{2/3})$ en los índices permitidos allí. La misma cota vale en esa carta con el paisaje reflejado.

En consecuencia se conservan TW GUE puntual y el acoplamiento en probabilidad uniforme en compactos de [59] y [209], con los perfiles y convenciones de esas notas, para $k,\ell\to\infty$ o $K,\ell\to\infty$ de grado $\nu<87/22$. Esto da en ambas formulaciones $0<a<87/109$ fijo. Son umbrales suficientes. No se determina corrimiento en la igualdad ni se modifica el alcance del acoplamiento con el libre de [116].
