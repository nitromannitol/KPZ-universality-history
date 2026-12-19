# Tres correcciones con resto de orden 13/6

**14 de diciembre de 2026. Objetivo A.** La mejora de la esquina de [252] permite alcanzar simultáneamente el extremo de la calibración de [138] y el precio de las parejas no vecinas en las hojas de [251]. Se entiende siempre con pérdidas arbitrarias.

## 1. Resto

Usamos la forma física $g$ de [56] a tasa uno, $g_3$ y el signo de [251, §1]. Para todo $\epsilon>0$,
$$
   \boxed{\quad |g(\ell)-g_3(\ell)|
                           \le C_\epsilon\ell^{-13/6+\epsilon}.\quad} \tag{1}
$$

Sea $10/33<\Gamma<1/3$. Elegimos $\theta$ suficientemente pequeño según $\Gamma$, con $3\Gamma+\theta<1$, y conservamos $M,R,H_0,U$, la raíz determinista, la partición diádica de $U$ y el precio $P_H=H\ell^{-11/6-\Gamma}$ de [251, §2] para estos parámetros. Usamos $q_H=H/\ell$, $s_H=\sqrt\ell H^{1/3}$, $Q_H=\min(1,q_H)$, $x=\log_\ell H-1$, $u=\min(x,0)$ y $p=x_+/2$. Se toma $0<\zeta<1-3\Gamma$.

En cada padre de altura $H>H_0$ queremos [251, (2)]. En la esquina, con $0<\iota<(1/2-\Gamma)/2$, [252, (2)] cuesta salvo pérdidas arbitrarias
$$
                   C(\ell^{-2+2\iota}+\ell^{-5/2}l^{5/3}).
$$
Los dos términos se pagan como en [251, §2] tomando $l=H/2$ para $x\le-3\Gamma/2$. Esto termina esos padres. Para $-3\Gamma/2<x\le3\Gamma$ elegimos
$$
  y=\min\{3(x-\Gamma)/5,3\Gamma/5\},\qquad
  l=\lfloor\ell^{1+y}/16\rfloor,\qquad m=\lfloor l/4\rfloor ,
  \qquad
  a_d=(\Gamma+u-y/3)/4+\theta,\quad d=s_m\ell^{-a_d}.
$$
Se cumple $5y/3-x\le-\Gamma$, que cubre también la esquina ahora. El tope en $y$ asegura $m\le\ell^{6/5}$. Como $-3\Gamma/2<y\le x$ y $\Gamma<1/3$, tenemos $m\ge\ell^{1/2}$ para $\ell$ suficientemente grande. Se tiene $a_d\ge\theta$, $H/M\le\ell^{-\theta}$, los tres grupos de [129, (3)] se prueban con separaciones y márgenes como en [251], y $B_{\rm tope}=o(s_M)$ pues $2p\le3\Gamma<5/6+\Gamma$. Se toman los mismos cargos y topes de [248] y [250], con $b\lesssim\ell^{p+\xi}$, $\xi>0$ pequeño.

## 2. Tres intervalos de exponentes

Sean $D_d$ la potencia de $d$ salvo constantes y $z=p+5/6+x/3-2D_d$, de modo que $T_H=b s_H/d^2\lesssim\ell^{z+\xi}$. Resulta la tabla siguiente por sustitución.

| Rango de $x$ | $D_d$ | $z$ |
|---|---|---|
| $-3\Gamma/2<x\le0$ | $5/6-\Gamma/2-\theta$ | $x/3-5/6+\Gamma+2\theta$ |
| $0<x\le2\Gamma$ | $5/6+x/4-\Gamma/2-\theta$ | $x/3-5/6+\Gamma+2\theta$ |
| $2\Gamma<x\le3\Gamma$ | $5/6-\theta$ | $5x/6-5/6+2\theta$ |

En particular $D_d\ge5/6-\Gamma/2-\theta>1/2$, $p\le3\Gamma/2<1/2$. Se cumplen $2b\le d\ell^{-\eta}$, $d\ge\sqrt\ell\,\ell^\eta$, $d\le s_m\ell^{-\eta}$ con margen para $\xi,\eta$ suficientemente pequeños. El máximo de $z$ es $z_*=5\Gamma/2-5/6+2\theta<0$ con la elección indicada de $\theta$. Queda $T_H\le1$.

Dividimos los precios de [248, (1)] y [250, (2)] por $P_H$ como en [251, §4]. La tabla da cotas superiores de sus potencias en los tres intervalos, por sustitución y maximización de funciones afines. Escribimos $L_H=b^2Q_H^2/s_m$. Se omiten pérdidas arbitrarias y $O_n(\xi)$ en las potencias.

| Precio | Cota en el primer rango | En el segundo | En el tercero |
|---|---|---|---|
| $T_H q_H H^{-2/3}\sqrt{Q_H}$ | $2\Gamma-2/3+2\theta$ | $2\Gamma-2/3+2\theta$ | $3\Gamma/2-2/3+2\theta$ |
| $T_H q_H H^{-1}$ | $3\Gamma-1+2\theta$ | ausente | ausente |
| $T_H q_H/s_H$ | $2\Gamma-5/6+2\theta$ | $2\Gamma-5/6+2\theta$ | $z_*$ |
| $L_H(d/s_m)^4$ | $-4\theta$ | $-4\theta$ | $-4\theta$ |
| $L_H b/d$ | $17\Gamma/10-5/6+\theta$ | $9\Gamma/5-5/6+\theta$ | $23\Gamma/10-5/6+\theta$ |
| $L_H T_H^n$ | $6\Gamma/5+n z_*$ | $6\Gamma/5+n z_*$ | $6\Gamma/5+n z_*$ |
| $q_H Q_H H^{-1/3} b/s_H$ | $\Gamma-1/3$ | $\Gamma-1/3$ | $\Gamma-1/3$ |

En detalle, las tres primeras potencias son respectivamente $z+1/6-2x/3+\Gamma+u/2$, $z-1/6-x+\Gamma$ y $z-x/3+\Gamma$. La potencia de $L_H/P_H$ es $u-y/3+\Gamma$, a lo sumo $6\Gamma/5$, y se suma $-4a_d$, $p-D_d$ o $nz$. La última potencia es $\Gamma-1/3+(u-p)/3$. Esto comprueba también las cotas en los puntos de cambio. Se elige $\theta>0$ para que las cotas con ese parámetro y sin $n$ sean estrictamente negativas, luego $n$ fijo con $6\Gamma/5+n z_*<0$ y por fin $\xi$ y las pérdidas suficientemente pequeñas. Todas las elecciones son independientes del padre. Se obtiene [251, (2)].

## 3. De la suma a la forma y al campo

La reducción de [251, §4] desde [138, (4)] vale para este nuevo $\Gamma$, pues $0<3\Gamma<3\Gamma+\theta<1$. En el cambio de raíz se mantiene $M\ge\ell^{9/5}$ y el error de orden $2+9/40$. La suma de las parejas no vecinas en las hojas cuesta $O_{\epsilon'}(\ell^{-13/6+\epsilon'})$ por fila, y la inclusión de las vecinas de frontera $O_{\epsilon'}(\ell^{-7/3+\epsilon'})$. Así para $v(\ell)=\ell+2\sqrt\ell-g(\ell)$ y $j(\ell)$ de [160] obtenemos
$$
    v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                         -\ell^{-2}j(\ell)
            +O_{\epsilon',\Gamma}(\ell^{-11/6-\Gamma+\epsilon'}).
$$
Como en [251], [143, (1)] y [160, (1)] bastan a esta precisión. Haciendo $1/3-\Gamma+\epsilon'<\epsilon$ se obtiene (1). Los dos términos ya calibrados, el individual y el de la pareja vecina en la raíz $N_\ell$ de [160] tras pagar el cambio desde $M$, conservan sus propios errores de orden $5/2$ con pérdida. La cota de (1) no permite aún aislar contribuciones de ese orden en el costo total.

En [251, §5] cambiamos $29/11$ por $13/6+1/2=8/3$. En efecto para los mismos perfiles, cualquier $k\le\ell^\nu$ entero con $\ell=t/k$ y $\nu\ge1$ fijo y cada $0<\gamma<1/2$,
$$
 \sup_z\left|\Pr\left\{\frac{h(t,k)-kg_3(\ell)}{\sqrt\ell k^{1/3}}\le z\right\}
       -F_{\rm GUE}(z)\right|\le C_{\nu,\gamma,\epsilon}
              (\ell^{-\gamma}+k^{-2/3}+k^{2/3}\ell^{-8/3+\epsilon})
$$
por [75, (1)] y [63, (1)]. El traslado de los centros en el campo, con $\beta=1+\ell^{-1/2}$, cuesta en cada compacto de $s<t$
$$
           C_{\epsilon,\mathcal C}
                         (K^{2/3}\ell^{-8/3+\epsilon}
                                      +K^{1/3}\ell^{-3/2})
$$
por (1) y [115, (2)] para la pendiente. El centro de [59, (1)] pasa a $K(t-s)g_3+\beta\tau(y-x)$ y el de [209, (1)] a $\beta T(t-s)+(g_3-\ell\beta)(j-i)$ con el avance efectivo. Se conservan la reflexión en la segunda carta, las unidades y los perfiles de [251, §5]. Por tanto se obtienen TW GUE y la convergencia conjunta uniforme en compactos en probabilidad en el acoplamiento para $k,\ell\to\infty$ o $K,\ell\to\infty$ de grado $\nu<4$, en particular **$0<a<4/5$ fijo**. No hay conclusión en la igualdad a partir de este precio.
