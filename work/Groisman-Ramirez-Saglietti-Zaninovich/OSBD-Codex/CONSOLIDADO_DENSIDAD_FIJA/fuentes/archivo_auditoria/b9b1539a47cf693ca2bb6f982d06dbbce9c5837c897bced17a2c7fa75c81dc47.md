
## El perfil como función continua

En $[-A,A]$ usemos la distancia $d_{\rm BL}$ entre leyes dada por el supremo de diferencias de medias contra funciones de módulo y constante Lipschitz a lo sumo uno para la norma uniforme. Afirmamos
$$
           d_{\rm BL}\left(\mathcal L(B_n^r),
                       \mathcal L(\sqrt{\chi(r)}\,\mathcal B)\right)
                           \le C_A e^{-d_A' L_n}.
 \tag{Perfil-normal}
$$
Tomemos $P=\lceil e^{\omega L_n}\rceil$ con $\omega>0$ pequeño. Usamos una malla de sitios $a_i/n$ que contenga el cero y cubra ambos extremos por fuera, en $[-A-1,A+1]$, de paso máximo $2/P$ con $m\le C_A P$ nodos. Es posible para $n$ grande porque $P=o(n)$. Para ambas leyes, la seminorma de Hölder de exponente $1/4$ está acotada en media en el compacto ampliado, por el cálculo diádico de (Perfil) y la misma cota de incrementos a orden ocho en el caso gaussiano. Así el costo esperado de interpolar en los dos casos es $O_A(P^{-1/4})$.

Componemos la función del test con la interpolación de los valores en los $m$ nodos después de restar en todos el valor en el nodo cero. La función $F$ obtenida es invariante, acotada por uno y de constante Lipschitz a lo sumo dos en norma supremo. Para el perfil discreto evaluado en ella se pueden usar los valores $(h_{a_i}+ra_i)/\sqrt n$ con cualquier ancla. Sustituirlos por $Q_i$ cuesta en media a lo sumo $C m\sqrt{\ell/n}$ por (Difusivo), sumando las cotas por nodo.

Suavizamos $F$ por convolución con gaussianas independientes de desviación $P^{-2}$. La pérdida uniforme es $O(mP^{-2})$ por la suma de los módulos medios y la función $G$ resultante conserva la invariancia. Para derivar $e$ veces con $1\le e\le3$, aun con repeticiones, la norma integral de las derivadas de los factores gaussianos da cota $C_e P^{2e}$, cambiando variables a desviación uno en cada factor afectado. De aquí $D_G\le C_A P^9$. Aplicamos (Lista-normal). El error total está acotado por
$$
   C_A\left(P^{-1/4}+P\sqrt{\ell/n}+P^{-1}
                       +P^9 e^{-d_A L_n}+P^{10}\ell/n\right).
$$
Tomamos $9\omega<d_A/2$ con $d_A$ de (Lista-normal). Como $\delta<1$, los términos con $\ell/n$ admiten cualquier potencia fija de $P$. Esto prueba (Perfil-normal).

## Varianza y pendientes móviles

Para $S_n=h_0-h_n$ se cumple $B_n^r(1)=-(S_n-nr)/\sqrt n$. En el equilibrio ordinario ese valor está centrado. Usamos en (Perfil-normal) la función $x\mapsto\min(x(1)^2,U^2)$ con $U\ge2$, de norma y constante Lipschitz acotadas por $U^2$. Al quitar el corte, cada error se acota por $C U^{-2}$ por las cuartas normas uniformes. Así
$$
             \left|\frac{\operatorname{Var}_{\mu_r} S_n}n-\chi(r)\right|
                   \le C U^2 e^{-d L_n}+C U^{-2}
                   \le C' e^{-d' L_n}
 \tag{Varianza-asintótica}
$$
eligiendo $U=2e^{d L_n/4}$. Con (Constante-contactos) se identifica la varianza, positiva y finita, sin presuponer su límite.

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

