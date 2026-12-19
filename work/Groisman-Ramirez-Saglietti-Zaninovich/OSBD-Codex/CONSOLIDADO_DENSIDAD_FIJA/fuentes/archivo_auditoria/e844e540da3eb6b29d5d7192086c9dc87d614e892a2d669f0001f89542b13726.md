
## El perfil como función continua

En $[-A,A]$ usemos la distancia $d_{\rm BL}$ entre leyes dada por el supremo de diferencias de medias contra funciones de módulo y constante Lipschitz a lo sumo uno para la norma uniforme. Afirmamos
$$
           d_{\rm BL}\left(\mathcal L(B_n^r),
                       \mathcal L(\sqrt{\chi(r)}\,\mathcal B)\right)
                           \le C_A e^{-d_A' L_n}.
 \tag{Perfil-normal}
$$
Tomemos $P=\lceil e^{\omega L_n}\rceil$ con $\omega>0$ pequeño. Usamos una malla de sitios $a_i/n$ que contenga el cero y cubra ambos extremos por fuera, en $[-A-1,A+1]$, de paso máximo $2/P$ con $m\le C_A P$ nodos. Es posible para $n$ grande porque $P=o(n)$. Para ambas leyes, la seminorma de Hölder de exponente $1/4$ está acotada en media en el compacto ampliado, por el cálculo diádico de (Perfil) y la misma cota de incrementos a orden ocho en el caso gaussiano. Así el costo esperado de interpolar en los dos casos es $O_A(P^{-1/4})$.

Componemos el test del perfil con la interpolación de los $m$ valores de la malla. La función obtenida está acotada por uno y tiene constante Lipschitz uno para la norma uniforme. La evaluaremos sobre $W$ y $Z$ de (Lista-normal), ambos anclados en cero.

Suavizamos por convolución con un producto de $m$ copias de una densidad suave, de soporte en $[-1,1]$, reescaladas a radio $\delta=P^{-1/2}$. El costo uniforme es $\le\delta$. En la función $G$ obtenida cada derivada de orden $1\le j\le3$ está acotada por $C_j'\delta^{1-j}$. En efecto se deja una derivada como cociente incremental de la función original y se aplican las otras $j-1$ a la densidad, cuya derivada correspondiente tiene norma integral $\le C_j'\delta^{1-j}$ por cambio de variables, incluso si se repiten coordenadas. Resulta $\sum_{j=1}^3 C_j(G)\le C_A P^4$. Con (Lista-normal) y ambas aproximaciones el costo total está acotado por
$$
     C_A(P^{-1/4}+P^{-1/2}+P^4 e^{-d_A L_n}).
$$
Tomando $4\omega<d_A/2$ queda (Perfil-normal).

## Varianza y pendientes móviles

Para $S_n=h_0-h_n$ se cumple $B_n^r(1)=-(S_n-nr)/\sqrt n$. En el equilibrio ordinario ese valor está centrado. Para una sola posición $x_1=n$ aplicamos (Identidad-normal) al test $\phi(w)=w$. Por (Difusivo) la segunda norma del test está acotada uniformemente. Como $\Sigma_{11}=\chi(r)$ obtenemos
$$
             \left|\frac{\operatorname{Var}_{\mu_r} S_n}n-\chi(r)\right|
                   \le C e^{-d L_n}.
 \tag{Varianza-asintótica}
$$
Con (Constante-contactos) se identifica la varianza, positiva y finita, sin presuponer su límite.

Para $r,s$ en el compacto interior acoplamos en orden los gradientes de equilibrio. Como tienen medias respectivas $r,s$, la primera norma de la diferencia de los dos $S_n$ es $n|r-s|$. Para los valores centrados y normalizados se obtiene $2\sqrt n|r-s|$ como cota de primera norma. La cuarta norma es acotada, luego la segunda norma se acota por $C(\sqrt n|r-s|)^{1/3}$ por interpolación. Cauchy–Schwarz da la misma cota para la diferencia de varianzas de esas variables. Tomando $n=\lceil |r-s|^{-1}\rceil$ en (Varianza-asintótica) para $|r-s|$ pequeño, obtenemos
$$
               |\chi(r)-\chi(s)|
                  \le C\exp\left[-d\big(\log(2+1/|r-s|)\big)^{1/5}\right]
                         \qquad (r\ne s).
 \tag{Módulo-varianza}
$$
Para $|r-s|$ separado de cero basta aumentar la constante.

En particular para cada sucesión $r_n\to r$ interior, en la ley ordinaria a tiempo determinista,
$$
      B_n^{r_n}\ \Longrightarrow\
                 \sqrt{\chi(r)}\,\mathcal B
                     \quad\text{en }C_{\rm loc}(\mathbb R).
 \tag{IB}
$$
En efecto hay ajuste por (Perfil) y en cada compacto el único límite posible está dado por (Perfil-normal) y la continuidad de $\chi$. Pasan también los momentos de los funcionales continuos de crecimiento polinómico en el supremo de un compacto, por (Difusivo) y uniformidad de sus momentos de orden fijo arbitrario. El punto de anclaje es determinista. El regreso desde el sesgo en la prueba fue el de (Quitar-sesgo) y (Lista-perfil).
