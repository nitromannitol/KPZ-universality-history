# Campos conjuntos hasta el exponente 6/7 y umbral de la pendiente libre

**13 de diciembre de 2026.** Consecuencia de [115, (2), (5)–(6)] bajo las entradas que allí se especifican. Aquí se usan los mismos relojes para comparar las observaciones de OSBD y del libre de Poisson. El único paisaje en la afirmación conjunta se obtiene del acoplamiento físico de [87]. La extensión al exponente $6/7$ es respecto de la prueba por productos intermedios de [109]–[110]. El rango ya se había obtenido cualitativamente en [26] con un centro auxiliar.

## 1. Dos perfiles de prueba

Fijemos $R_0\ge1$ y $\nu\ge1$. En las mismas $1\le m\le\ell^\nu$ filas de Poisson consideremos las puntas $u=x$, $v=m\ell+y$, $|x|,|y|\le R_0 w_m$, $w_m=2\ell m^{2/3}$. Pedimos $4R_0m^{-1/3}\le1/2$ salvo que se use sólo $(0,0)$, donde basta $m\ge1$. Sea $s_m=\sqrt\ell m^{1/3}$ y $B_m=1+\sqrt{m/\ell}$. Definimos
$$
 \begin{split}
  X(x,y)&=L_m(u,v)-m a_0(\ell)-\beta(y-x),\\
  Y(x,y)&=K_m^0(u,v)-m g(\ell)-b_\ell(y-x).
 \end{split}
$$
Se admite en $Y$ la altura de OSBD con piso cero y cualquier perfil entre semilla y plano. En cada caso también se pueden usar perturbaciones de las puntas de tamaño $O(\log(2+\ell))$ y las inclusiones de [115, (6)], manteniendo los centros indicados.

Para cada $p\ge1$ fijo y $\epsilon>0$,
$$
 \left\|\sup_{x,y}|X(x,y)-Y(x,y)|\right\|_p
          \le C_{\epsilon,p,R_0,\nu}\ell^\epsilon\min(B_m,s_m).   \tag{1}
$$
En el supremo se incluyen las selecciones permitidas. La misma cota rige simultáneamente con excepción de potencia arbitraria para las versiones sin piso, ajustando la constante según la potencia. En particular, se tiene (1) para el módulo de la diferencia de los máximos contra cualquier mismo par de perfiles de prueba de [109, §1], incluso perfiles de máximos reales seleccionados con los relojes. Se entiende el supremo si en alguna convención no se alcanza el máximo, y se usa un mayorante medible simultáneo.

En efecto sea $\lambda=(v-u)/m$, de modo que $|\lambda-\ell|\le4R_0\ell m^{-1/3}$. Por [115, (6)] basta acotar
$$
      m|v_{\rm def}(\lambda)-v_{\rm def}(\ell)
                        -(\beta-b_\ell)(\lambda-\ell)|,
$$
donde $v_{\rm def}=a_0-g$ denota la función $v$ de [115]. Si $m\le\ell^6$, por [115, (5)] la expresión es
$$
   \le C_\epsilon\ell^\epsilon
       (m^{1/3}/\ell+m^{2/3}/\ell^{3/2})\le C'_\epsilon\ell^\epsilon B_m.
$$
Además $B_m\le C s_m$. Si $m>\ell^6$, usamos [64, (2)] con $H=\nu+1$ y la misma diferencia es $\le C s_m\le C'B_m$. La excepción de potencia arbitraria se integra para el semieje positivo con piso cero mediante los momentos polinómicos del total de marcas de la ventana y de los centros. El paso a perfiles de prueba se debe a la desigualdad de los dos supremos.

En particular la cota para el segundo momento en unidades $s_m^2$ es, ajustando $\epsilon$,
$$
       C_\epsilon\ell^\epsilon
       \min\left\{1,\frac{1}{\ell m^{2/3}}+
                         \frac{m^{1/3}}{\ell^2}\right\}.           \tag{2}
$$
A diferencia de una comparación marginal de distribuciones, el costo de (1) controla también la elección conjunta de los dos perfiles de prueba con ambas observaciones.

## 2. El campo en un dominio creciente

Se tienen las conclusiones de [110, (1)] para todo $1\le\nu<6$ fijo. En detalle, tomemos $K,\ell\to\infty$, $K\le\ell^\nu$, $T=K\ell$, con las escalas de [87, §1] y $B_0$ fijo. Sean $\mathcal H_{\ell,K},\mathcal P_{\ell,K}$ los campos de visitas y libre de [58, (1)] y [106, §1] sobre $(i,j]$ con sus centros y unidades exactas. En las columnas $i,\dots,j$ se usan en cambio $B_r^G,\mathcal P_r^{\,o}$ de [87, §1] y [106, §1], con los propios centros y las perturbaciones allí admitidas. Todos usan los mismos relojes sin pisos. Para algún $\eta>0$ según $\nu$ y $R=K^\eta$, sobre $\mathcal D_R=[-R,R]^4\cap\{t-s\ge1/R\}$ se obtiene con probabilidad $\ge1-C_{\nu,B_0} R^{-100}$ en el acoplamiento de [87]
$$
 \begin{split}
 \sup_{\mathcal D_R}\max\big\{&
       |\mathcal H_{\ell,K}-\mathcal L|,
       |\mathcal P_{\ell,K}-\mathcal L|,\\
       &\sup_{G,r}|B_r^G-\mathcal L|,
       \sup_r|\mathcal P_r^{\,o}-\mathcal L|\big\}\le R^{-4}.     \tag{3}
 \end{split}
$$

Para verificarlo sea $M$ el número de filas en una u otra convención, $N=K(t-s)$ y $V$ la duración nominal. Se tiene $K/(2R)\le M\le3KR$, $|M-N|\le2$. Sea $\Delta=V-M\ell$ de modo que $|\Delta|\le C\ell R K^{2/3}$. Si $\eta<1/12$, la pendiente es comparable con $\ell$. Las cajas caben en una ventana polinómica determinista y, si pedimos $\nu(1+\eta)<6$, tienen $M\le\ell^6$ cuando $\ell$ es grande.

La diferencia de los dos centros que se quiere sustraer del defecto es $M v_{\rm def}(\ell)+(\beta-b_\ell)\Delta$ en la primera convención. En la segunda se cambia $M$ por $N$ en el primer término y $\Delta$ por $\tau(y-x)=V-N\ell$ en el segundo. El cambio cuesta $O(1/\ell)$ por [114, (2)] para el valor y [115, (2)] para la pendiente. Basta [103, (3)] para la cota del valor. Por [115, (5)] el resto para el valor exacto en $V/M$ está acotado por
$$
  C_\epsilon\ell^\epsilon
     \left(\frac{\Delta^2}{M\ell^3}+\frac{|\Delta|}{\ell^{5/2}}\right)
    \le C'_\epsilon\ell^\epsilon
         \left(R^3 K^{1/3}/\ell+ R K^{2/3}/\ell^{3/2}\right).
$$
Se emplea [115, (6)] para las puntas nominales y perturbadas, incluidas versiones diferentes en cada ley. Al dividir por $\sigma\asymp s_K$ o $s_K$, en los relojes originales obtenemos simultáneamente con excepción $O_A(\ell^{-A})$
$$
 \begin{split}
 \sup_{\mathcal D_R}\max\{|\mathcal P_{\ell,K}-\mathcal H_{\ell,K}|,
              \sup_{G,r,r'}|\mathcal P^{\,o}_r-B^G_{r'}|\}
 \le C_\epsilon R^3\ell^\epsilon
     \left(\ell^{-1/2}K^{-1/3}+K^{1/6}/\ell\right).
 \end{split}                                                       \tag{4}
$$
Se usaron $K^{1/6}/\ell\le1$ y $\ell^{-3/2}\le K^{1/6}/\ell$. El evento admite los dos redondeos.

Elijamos $0<\epsilon<\min(1/4,(1-\nu/6)/2)$. El último paréntesis multiplicado por $\ell^\epsilon$ es $O(K^{-c})$ con $c=\min(1/3,(1-\epsilon)/\nu-1/6)>0$. Tomamos $7\eta<c$ y además $\eta$ estrictamente menor que el exponente de [87, (1)]. En este dominio reducido, la cota de [87] y el lado derecho de (4) son $o(R^{-4})$. Aumentando $A$ queda (3), también con un mismo paisaje en una sucesión por [87]. Para escalas sólo equivalentes a las indicadas se obtiene la versión cualitativa en compactos como en [110, §1], por el cambio exacto de coordenadas y la continuidad del paisaje. Se cubre así $K=T^{a+o(1)}$ con todo $0<a<6/7$ fijo. (4) no identifica el límite conjunto cuando $K\asymp\ell^6$.

## 3. Umbral de la pendiente libre con valor físico exacto

Ahora tomemos cualquier grado fijo $\nu\ge1$, con escalas equivalentes como en [59] y $K\le\ell^\nu$. Sea $\bar B^G$ el campo de OSBD centrado por
$$
             K g(\ell)(t-s)+\beta\tau(y-x)
$$
y dividido por $\sigma$. Se permite toda la familia de perturbaciones de [87, §1]. Para $\xi=K^{1/3}\ell^{-3/2}=(K/T^{9/11})^{11/6}$, en el acoplamiento de [59] y su versión para perturbaciones obtenida de [61, (1)],
$$
       \bar B^G(z)=\mathcal L(z)+2\kappa\xi(y-x)
                             +o_{\mathbb P}(1+\xi).               \tag{5}
$$
La cota es simultánea en perfiles, versiones y compactos fijos de $s<t$ en el sentido de [59]. En efecto el cambio es $(b_\ell-\beta)\tau(y-x)/\sigma$ y se usa [115, (2)]. Si $\xi\to r<\infty$ resulta el paisaje con el término lineal $2\kappa r(y-x)$. Si $\xi\to\infty$, al dividir por $\xi$ se obtiene $2\kappa(y-x)$ uniformemente en probabilidad. En particular el centro propuesto da el paisaje en la normalización original si y sólo si $\xi\to0$. Para la necesidad basta una caja fija con $y\ne x$ y una subsucesión con $r\in(0,\infty]$. El uso de $\beta$ es exacto en este cambio sobre $x=y$, sin importar $K$.

Si se sustituye $\beta$ por $\beta+\kappa/\ell^2$ se obtiene el paisaje original para todo $\nu<6$ fijo por [115, (2)], pues el error adicional que queda es $O_\epsilon(K^{1/3}\ell^{-2+\epsilon})$ en cada compacto. No se necesita una expansión a más términos de $g$ para identificar estos efectos de pendiente.
