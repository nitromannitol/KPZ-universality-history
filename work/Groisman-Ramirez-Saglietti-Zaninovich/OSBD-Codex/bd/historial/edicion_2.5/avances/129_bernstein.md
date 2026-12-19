# 129 · Cota de Bernstein en equilibrio y en todas las edades de la recta

15 de diciembre de 2026, versión 1. BD bilateral clásico con adhesión lateral y relojes independientes de Poisson unitarios en la recta. Usamos 001 v2 §1, 007 v2 §§1–3, 109 v1 §2 y 124 v1 §§1–4. Para las consecuencias usamos además 125 v1 §§1–4 y 127 v1 §§1–5. Desarrollamos la adenda (B1)–(B3) de revisiones/124.md del 15 de diciembre, cerrando la recursión por edad finita.

## 1. Estimación

Sea $h$ el perfil en una fecha determinista desde la recta $h_i(0)=-qi$ de cualquier edad $T\ge0$, o en el equilibrio minimizante de gradiente medio $q$. Para cada compacto interior $K$ de pendientes existen $C,d>0$ tales que para $q\in K$, $n\ge1$ entero, $x>0$ y $z\in\mathbb Z$,
$$
 \mathbb P\left(\max_{|i|\le n}|h_{z+i}-h_z+qi|>x\right)
       \le C\exp\{-d\min(x^2/n,x)\}.
 \tag{941}
$$
La probabilidad promedia sobre toda la historia. Los parámetros son deterministas. En particular la estimación da $C(\sqrt{np}+p)$ para la norma de orden $p\ge1$ de ese máximo, por integración. Cubre la pendiente cero y no hay factor logarítmico en $n$.

Por traslación basta $z=0$. Primero trabajamos a edades finitas y umbrales $x=an$ con $0<a\le1$. Sea $F_T(n,a)$ el supremo de la probabilidad de (941) sobre los precios del compacto a edad $T$ desde recta. Ponemos $m=a^2 n$. Daremos constantes fijas $J\ge4$ entero, $H>1$, $0<\lambda<1$ con $2J\lambda^2\ge4$ tales que para $m\ge m_0$,
$$
 \begin{aligned}
   F_T(n,a)&\le C e^{-d m}
                +\mathbf1_{\{T\ge L\}}\sum_{j\ge0}
                        F_{(T-L)^+}(2^{j+1}Jn,\lambda a),\\
   L&=HJ n/a .
 \end{aligned}
 \tag{942}
$$
El horizonte $L$ se elige para que la variación de la forma en la ventana final, incluso desde una ventana inicial $J$ veces mayor, cueste menos que el umbral.

## 2. Elección de constantes

Sea $c=c(q)=v'(q)$ y $I_q(u)=v(q)-qu-g(u)$. Por (793) en un margen fijo alrededor de estas velocidades, los precios duales permanecen en un compacto interior ampliado y
$$
    |I_q'(u)|\le C_g|u-c|,\qquad 0\le I_q(u)\le C_g|u-c|^2 .
$$
Fijamos $H$ tan grande que $|u-c|\le4/H$ esté en el margen y $4 C_g/H\le1/8$. Tomamos $k,C,c_0$ de (907)–(908) para el compacto ampliado, $A=4$ y $\delta=1/2$. Elegimos $\alpha>0$ pequeño con $\alpha^3\le c_0$, $C\alpha H\le k/8$ y $\lambda=k\alpha/16<1$. Ahora tomamos $J\ge4$ entero con $2J\lambda^2\ge4$ y $k\alpha J\ge2$. Las constantes de ventana se fijaron antes de $J$. El umbral $m_0$ se elige al final.

## 3. Orígenes a distancia moderada

Para $T\ge L$ trasladamos las últimas $L$ unidades de tiempo a $[0,L]$. Centremos la entrada en $x_0=-\lfloor cL\rfloor$ y pongamos
$$
 \begin{aligned}
 X_i&=h_{x_0+i}(T-L)-h_{x_0}(T-L)+qi,\\
 K(i,y)&=H_{0,L}(x_0+i,y)+q(y-x_0-i)-L v(q),\\
 Y_y&=\max_i(X_i+K(i,y)).
 \end{aligned}
$$
Las diferencias $Y_y-Y_0$ son las de (941). Para $|i|\le Jn$, $|y|\le n$ y $u=(y-x_0-i)/L$, con fallo $\le C'e^{-d'm}$ hay simultáneamente acceso y
$$
                  |K(i,y)+L I_q(u)|\le an/8 .
 \tag{943}
$$

En efecto $|u-c|\le3a/H$. En ambas puntas dividimos en celdas de ancho $L^{2/3}$. Elegimos en cada pareja dos sitios representantes $(x_0+i',y')$ en los rangos indicados, con velocidad $u'$ y precio dual $q'$. Usamos (908) alrededor de la recta que los une con nivel $\rho m$, $0<\rho\le1$ fijo pequeño. Todos los pares de las dos celdas están cubiertos. En éxito
$$
  \left|H_{0,L}(x_0+i,y)-L\{g(u')-q'(u-u')\}\right|
      \le C L^{1/3}(\rho m)^{2/3}.
$$
La diferencia entre la tangente y $g(u)$ cuesta $\le C' L^{1/3}$ en premio, pues $|u-u'|\le2L^{-1/3}$. Como
$$
        L^{1/3}m^{2/3}=(HJ)^{1/3}an,\qquad m/L=a^3/(HJ),
$$
basta fijar $\rho$ suficientemente pequeño y $m_0$ grande para los dos errores y para $1\le\rho m\le c_0 L$. El número de pares de celdas es
$$
     \le C(1+Jn/L^{2/3})(1+n/L^{2/3})
                        \le C_{H,J}(1+m)^{2/3}.
$$
La unión sólo disminuye el coeficiente exponencial. Esto da (943).

Por la cota de $I'_q$ en el segmento entre las velocidades a $y$ y a cero se tiene en ese éxito
$$
 \sup_{|i|\le Jn,\ |y|\le n}|K(i,y)-K(i,0)|
       \le an/4+(3C_g/H)an<an/2.
$$
Además $K(0,y)\ge-an/4$ ya que $L I_q((y-x_0)/L)\le 4 C_g n^2/L\le an/8$. Si todos los máximos tienen un ganador de $|i|\le Jn$, se controla la oscilación de $Y$ sin condición sobre la entrada, tomando el máximo en ese mismo conjunto.

## 4. Orígenes lejanos

Aplicamos (907) al precio original $q$ con nivel $m_1=\alpha^3 a^3 L=\alpha^3 HJm$, admisible para $m\ge m_0$. Las llegadas se cubren por $O(1+n/L^{2/3})$ ventanas. Con fallo $\le C'e^{-d'm}$ se tiene simultáneamente para $|y|\le n$ y $|i|>Jn$
$$
 \begin{aligned}
 K(i,y)&\le C\alpha^2 a^2 L-k\alpha a(|i|-n-1)\\
       &\le-3k\alpha a|i|/8
 \end{aligned}
$$
por $|i|-n-1\ge|i|/2$ y $C\alpha H\le k/8$. Para ganar frente a $i=0$ se necesita
$$
              X_i\ge 3k\alpha a |i|/8-an/4\ge k\alpha a |i|/4,
$$
pues $k\alpha J\ge2$. En $2^j Jn\le |i|<2^{j+1}Jn=N$ esto implica $X_i>\lambda a N$. Se paga $F_{T-L}(N,\lambda a)$ por estacionariedad espacial de los incrementos. La unión se hace en radios y ancla deterministas, sin condicionar en el ganador. Queda (942) para $T\ge L$.

## 5. Edades menores

Para $T<\eta an$, con $\eta$ pequeño fijo, acotamos $0\le h_y(T)+qy\le (1+|q|)N_T(y)$ por espera y el máximo largo de lista al sitio $y$. La unión de la cola factorial para los $2n+1$ sitios al nivel $an/(1+\max_K|q|)$ cuesta $\le C(2n+1)e^{-d an}\le C'e^{-d'm}$, pues $an=\sqrt{nm}\ge\sqrt n$ y $an\ge m$.

Para $\eta an\le T<L$, en (907)–(908) usamos el nivel $m_T=\rho_1 (an)^{3/2}/\sqrt T$. Tenemos $m_T\ge\rho_1 m/\sqrt{HJ}$ y $m_T/T\le\rho_1\eta^{-3/2}$. Fijando $\rho_1>0$ pequeño y $m_0$ grande se cumple $1\le m_T\le c_0 T$. Entonces
$$
 \max_{|y|\le n}|h_y(T)+qy-Tv(q)|\le C T^{1/3}m_T^{2/3}
                            =C\rho_1^{2/3}an\le an/4
$$
fuera del fallo de las ventanas. Arriba usamos (907) con cualquier partida, abajo en (908) basta la oferta desde $y-\lfloor cT\rfloor$. La cantidad de ventanas es $O(1+n/T^{2/3})=O(1+(m_T/\rho_1)^{4/3}/m)$. Así se paga $C'e^{-d'm}$ por toda la unión. Esto completa (942).

## 6. Cierre sin un resto a tiempo infinito

En (942), $m'=2^{j+1}J\lambda^2m\ge4\cdot2^j m$ y $0<\lambda a\le1$. En cada llamada recursiva se descuenta por lo menos una unidad de edad. Tomando $m_0$ mayor si hace falta,
$$
        \sum_{j\ge0}e^{-4d\,2^j m}\le\tfrac12 e^{-dm},
                                  \qquad m\ge m_0 .
$$
Por inducción en $\lfloor T\rfloor$ se tiene $F_T(n,a)\le2C e^{-dm}$, usando las constantes comunes de (942). Si $m<m_0$ basta aumentar la constante. El paso a equilibrio se obtiene para $n,x$ fijos por (39) y el carácter abierto del suceso de exceso estricto. El caso $x>n$ se reduce al radio $n'=\lceil x\rceil$ con el mismo $x$, pues $x^2/n'\ge x/2$. Se concluye (941). El cierre por inducción no necesita una cota de resto en equilibrio. Los resultados de ventanas usados sí tienen entre sus dependencias (559).

## 7. Dos consecuencias

En el caso de entrada con edad previa arbitraria o en equilibrio, (915) vale con el mismo fallo exponencial $\le C e^{-dm}$ que en la recta fresca. En efecto, la única pérdida en 125 §3 proviene de exigir en cada corona de diámetro comparable a $2^j C_1 R(T)$ que la oscilación inicial en radio $\le C 2^j C_1 R(T)$ no supere $d_1 2^j C_1 B(T)$. Para $1\le m\le c_0 T$, con $c_0\le1$, se tiene $B(T)^2/R(T)=m$ y $B(T)\ge m$. Por (941) se paga $\le C e^{-d 2^j C_1 m}$, sumable. En el resto del rango se usa directamente 125 §4.

Para cada compacto espacial fijo, el coste de (927) se mejora a
$$
   \mathbb E\sup_{|u|\le D}|Z_n^{\rm lin}(u)-\sqrt{\chi(q)}\,\mathcal W(u)|
                \le C_{K,D} n^{-d_0/7}\sqrt{\log(2+n)}
 \tag{944}
$$
con $d_0$ el exponente $d$ de 126 §1. En efecto (929) ya tiene esa cota en los sitios de la malla. Por (941) la mayor oscilación de las $m'-1$ piezas de longitud $s_n=\lceil n^{1-2d_0/7}\rceil$ en el perfil físico tiene primera media a lo sumo $C(\sqrt{s_n\log(2+m')}+\log(2+m'))$ por unión e integración. Para el browniano basta el primer sumando. Aquí $m'\le C_D n^{2d_0/7}$ y al dividir por $\sqrt n$ se obtiene (944). Dado que 126 admite disminuir arbitrariamente poco su exponente estricto, también se puede prescindir del logaritmo eligiendo un exponente estrictamente menor.
