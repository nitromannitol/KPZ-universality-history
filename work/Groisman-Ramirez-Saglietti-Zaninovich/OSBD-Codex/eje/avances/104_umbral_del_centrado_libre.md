# Umbral del centrado libre y primer término explícito

**13 de diciembre de 2026.** La estimación [103, (3)] permite determinar el efecto de usar el centro libre en los límites de OSBD. Para la pendiente hace falta controlar la variación del defecto en escalas pequeñas. Se usa [64, (2)] con [72, (1)].

## 1. Pendiente de la forma

Denotemos por
$$
     a_0(\ell)=\ell+2\sqrt\ell,\qquad
     \beta=1+\ell^{-1/2},\qquad \xi=1/30000.
$$
Para todo $0<\xi'<\xi/2$, cada $b_\ell\in\partial^+g(\ell)$ satisface
$$
                |b_\ell-\beta|\le C_{\xi'}\ell^{-3/2-\xi'}.      \tag{1}
$$
En efecto para $h=\ell^{1/2-\xi/2}$ y $0<\gamma<1/2$ se tiene, por el resto de tangente citado con parámetro de distancia $2$,
$$
 \left|v(\ell+h)-v(\ell)-(\beta-b_\ell)h\right|
             \le C_\gamma\ell^{-\gamma}
                    (h^2\ell^{-3/2}+\ell^{-7/2}).
$$
Por [103, (3)] la diferencia de $v$ es $O(h/\ell^2+\ell^{-1-\xi})$. Dividiendo por $h$ y tomando $1/2-\gamma<\xi/2-\xi'$ se obtiene (1). La precisión no permite interpretar el término $\kappa/\ell^2$ como una corrección ya identificada para $b_\ell$.

## 2. Efecto en el campo

Usemos las coordenadas y escalas de [59, (1)] con $K\to\infty$, $\ell\to\infty$, $K\le\ell^\nu$ de grado fijo, $\tau\sim2\ell K^{2/3}$ y $\sigma\sim\sqrt\ell K^{1/3}$. Sea $\mathcal L$ el paisaje acoplado allí. Para $z=(x,s;y,t)$, consideremos el campo $B^G_{\rm lib}$ de las mismas alturas de OSBD centradas por
$$
            \chi_{\rm lib}(z)=K a_0(\ell)(t-s)+\beta\tau(y-x)
$$
y divididas por $\sigma$. Definimos el factor $\rho=K^{2/3}/\ell^{3/2}$. En la misma realización de todas las cajas, uniformemente en compactos de $s<t$ y simultáneamente en los perfiles, se tiene
$$
    B^G_{\rm lib}(z)=\mathcal L(z)-\kappa\rho(t-s)
                         +o_{\mathbb P}(1+\rho).                 \tag{2}
$$
En efecto la diferencia frente a [59, (1)] es exactamente
$$
       -K v(\ell)(t-s)/\sigma+(b_\ell-\beta)\tau(y-x)/\sigma .
$$
En cada compacto la segunda contribución tiene módulo a lo sumo
$C K^{1/3}\ell^{-1-\xi'}=C\sqrt\rho\,\ell^{-1/4-\xi'}=o(1+\rho)$.
El primer término tiene la expansión de (2) con error $o(\rho)$ por [103, (3)]. Se admiten los redondeos de [59, §2] por el mismo cálculo, con los mismos centros.
Así si $\rho\to r<\infty$, el límite uniforme es $\mathcal L(z)-\kappa r(t-s)$. Si $\rho\to\infty$, al dividir el campo ya centrado por $\rho$ se obtiene $-\kappa(t-s)$ uniformemente en probabilidad. En particular el supremo en todo compacto no vacío tiende a $-\infty$ en probabilidad sin esta última división. Estas conclusiones caracterizan por subsucesiones el alcance del centrado libre. La convergencia al paisaje en su normalización original exige y admite $\rho\to0$, por la ley no invariante bajo traslaciones de una altura a tiempo positivo.

## 3. Una altura

Sean $\ell=t/k$ y $\rho=k^{2/3}/\ell^{3/2}=(k/t^{9/13})^{13/6}$ en el régimen de [59, (3)]. De (3) de [103] y [59, (3)] resulta
$$
   \frac{h_G(t,k)-t-2\sqrt{tk}}{\sqrt t\,k^{-1/6}}
       \ \Longrightarrow\ {\rm TW}_{\rm GUE}-\kappa r
                                  \qquad\text{si }\rho\to r<\infty .
                                                                    \tag{3}
$$
Si $\rho\to\infty$ el lado izquierdo dividido por $\rho$ converge en probabilidad a $-\kappa$. Así, para $k=t^{a+o(1)}$, el centro libre es suficiente si $0<a<9/13$ y da divergencia negativa si $9/13<a<1$. A $a=9/13$ interesa el cociente real de las escalas, al igual que en el campo. Se conserva la uniformidad en los perfiles por el encierro de [59].

## 4. Dos recetas intermedias

* En la altura se puede centrar por $k(a_0(\ell)-\kappa/\ell)$ si $k=o(\ell^{9/4+3\xi/2})$, usando la misma escala de (3). En el campo se admite $\chi_{\rm lib}-K\kappa(t-s)/\ell$ si $K=o(\ell^{9/4+3\xi/2})$. La diferencia del término de valor con el centro exacto, en unidades de altura, es $O(\rho\ell^{-\xi})=o(1)$ y la de pendiente también se desvanece por (1).
* Con el término de valor exacto $K g(\ell)(t-s)$ se puede tomar $\beta$ en vez de $b_\ell$ en la pendiente si $K\le\ell^\alpha$ con $\alpha<3+3\xi/2$ fijo. Basta tomar $\xi'<\xi/2$ suficientemente próximo a ese límite en (1), pues $K^{1/3}\ell^{-1-\xi'}=o(1)$.

En los exponentes restantes siguen valiendo [59] y las recetas de calibración por dos medias de [60] y [66]. Las cotas de esta nota son de cambio de centros en las leyes. No se ha usado aquí una estimación de la diferencia aleatoria entre OSBD y el libre centrados por sus respectivas formas.
