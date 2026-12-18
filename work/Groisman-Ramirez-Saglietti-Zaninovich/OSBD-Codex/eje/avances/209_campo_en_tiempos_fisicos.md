# El campo a cortes de tiempo físico

**14 de diciembre de 2026.** Pasamos a la geometría de la línea a densidad fija. El cambio intercambia el reloj de la trayectoria con la coordenada de las filas y refleja la coordenada transversal. Las dos observaciones se comparan sobre los mismos relojes ordinarios.

## 1. Las dos unidades

Sean $\ell=1/c\to\infty$, $K=cT\to\infty$ y $K\le \ell^\nu$ con $\nu\ge1$ fijo. Tomamos $b_\ell\in\partial^+g(\ell)$ determinista y escribimos $r=r(c)=-c_\ell$ como en [208, §2], $v(r)=b_\ell$. Sean
$$
  \sigma_0(c)=c^{-1/6},\qquad
  \tau_0(c)=2c^{2/3},\qquad
  S=\sigma_0(c)T^{1/3}=s_K,\qquad W=\tau_0(c)T^{2/3}=2K^{2/3}.
$$
En particular $w$ de [184] es $\ell W$. En una punta $(x,s)$ observamos el tiempo $Ts$ y la columna $i=\lfloor Ks+W x\rfloor$. En la otra $(y,t)$ tomamos $Tt$ y $j=\lfloor Kt+W y\rfloor$. Para OSBD desde un perfil $P$ de [59, §1] en $[i,j]$ consideramos el campo
$$
    U^P(x,s;y,t)
      =\frac{B^{P,{\rm raw}}((Ts,i);(Tt,j))
                   -T(t-s)v(r)+r(j-i)}{S}.                       \tag{1}
$$
Se admiten los desplazamientos de los tiempos físicos de módulo $\le B_0\log(2+\ell)$ de [184], ambas inclusiones, e incluso errores de hasta $R$ columnas en cada índice entero, usando en el centro el avance de los **índices efectivamente elegidos** y conservando $Ts,Tt$ nominales. Se admiten elecciones según los relojes.

Sea $\mathcal L$ el paisaje de [87, (1)] y
$$
                     L(x,s;y,t)=\mathcal L(-x,s;-y,t).
$$
Por [Dauvergne–Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108), $L$ tiene la ley de un directed landscape como campo conjunto, con parábola $-(y-x)^2/(t-s)$. Para $R=K^\epsilon$ de [184], con fallo $\le C R^{-100}$,
$$
          \sup_{\substack{z\in\mathcal D_{R/2}\\ P,\ {\rm elecciones}}}
                    |U^P(z)-L(z)|\le 2 R^{-4}.                   \tag{2}
$$
Se puede usar el mismo $R$ en todos los enunciados de esta nota. Las constantes dependen sólo de $\nu,B_0$ y de los compactos y umbrales fijos que se indiquen. En particular $K=T^{a+o(1)}$ con $0<a<1$ fijo da tasas de potencia en $T$.

Para la prueba ponemos
$$
        s'=i/K,\qquad X=(Ts-\ell i)/w=(Ks-i)/W
$$
y de la misma manera $t'=j/K$, $Y=(Kt-j)/W$. Entonces
$$
         |X+x|\le (R+1)/W,\qquad
         |s'-s|\le (W|x|+R+1)/K .
$$
Con los márgenes de [87, (2)] las distancias en las dos puntas son menores que $R^{-2000}$ para $K$ grande. En particular $z'=(X,s';Y,t')\in\mathcal D_R$. En [59, (1)] con $\tau=w$ y $\sigma=S$ los tiempos nominales para $z'$ son precisamente $Ts,Tt$ y el centro es
$$
      K(t'-s')g(\ell)+b_\ell w(Y-X)
            =T(t-s)v(r)-r(j-i).
$$
Aplicamos [87, (1)] a $z'$ con las inclusiones y perturbaciones indicadas. Por [87, (8)] la diferencia entre $\mathcal L(z')$ y $L(z)$ es $o(R^{-5})$ salvo probabilidad $O(R^{-100})$, simultáneamente. Esto prueba (2). Si se sustituye $j-i$ por $K(t-s)+W(y-x)$ se añade un error a lo sumo $C(R+1)K^{-1/3}$, usando [208, (4)].

## 2. Cambio pequeño de las puntas de una curva

Fijemos $B\ge2$, $D\ge1$. En este apartado usamos $\mathcal L$ y los déficits de [183]. En un evento de probabilidad $\ge1-C R^{-100}$, para toda pareja de datos $z_0,z_1\in\mathcal D_{2B}$ a distancia $\le R^{-2000}$ y toda curva del primer par de déficit $d\le D+2$ hay una curva del segundo con déficit $\le d+R^{-6}$ y distancia uniforme a la primera $\le R^{-6}$, en las parametrizaciones afines sobre $[0,1]$. Vale en ambos sentidos.

En efecto imponemos $M\le R$ en [183, (2)] y el módulo de [87, (8)] con parámetro $R^{24}$, que proviene exclusivamente de las cotas del paisaje de [87, §6]. En esta aplicación la separación mínima es $1/(5R^{24})$ y las distancias entre consultas son a lo sumo $R^{-2000}$, menores que el paso de orden $R^{-480}$. La cota es $o(R^{-120})$ para cada diferencia. Las curvas de partida tienen posiciones acotadas por $C_{B,D}R$ por [183, (4)].

Cortamos la primera curva a distancia $R^{-24}$ de cada punta en tiempo, mantenemos intacto el tramo intermedio y completamos los dos tramos faltantes hacia las nuevas puntas mediante geodésicas. Por [188, §2] la acción es aditiva. Reemplazar dos tramos por geodésicas entre sus mismas puntas no la disminuiría, y por el módulo la alteración adicional al mover esas puntas y la del máximo global suman a lo sumo $R^{-6}$. Esto controla el déficit. Las dos curvas satisfacen ahora [183, (6)] con déficit $\le D+3$, y oscilan en tiempos a distancia $\le 3 R^{-24}$ en $o(R^{-6})$. Los parámetros afines envían un mismo punto de $[0,1]$ a tiempos que difieren a lo sumo en $R^{-2000}$. Dentro del tramo común basta su módulo, y si una consulta cae fuera se usa la junta cercana. Se obtiene la distancia afirmada. Por reflexión vale lo mismo para $L$.

## 3. Trayectorias en las dos parametrizaciones

Sean $z\in\mathcal D_B$ y $u,v_*$ los tiempos físicos efectivos de sus dos puntas, $v_*>u$. Para $0\le b\le1$ escribimos
$$
       \theta_b=(1-b)s+bt,\qquad
       T_b=(1-b)u+bv_* .
$$
Se lee una cadena hacia adelante. La columna $\pi$ empieza en la del dato inicial y se actualiza al tomar cada marca, pasando a la de esa marca. En el instante de una marca se permite cualquiera de las dos versiones. Sea
$$
                 Z(b)=\frac{\pi(T_b)-K\theta_b}{W}.               \tag{3}
$$
Se puede conservar la función escalonada de la columna en (3) o interpolar el resultado en una partición de $[0,1]$ de paso $\le1/K$. Denotemos por $d$ el déficit de la cadena en unidades $S$ respecto del premio de OSBD para esa caja y perfil. Para una curva continua $\gamma$ entre las puntas de $z$ llamamos $a$ a su déficit en $L$, siempre con parametrización en $[0,1]$.

Salvo probabilidad $\le C R^{-100}$ valen simultáneamente, con $E_R$ de [185], las afirmaciones siguientes.

* Para toda cadena con $d\le D$ hay una curva con $a\le d+C R^{-3}$ y $\|Z-\gamma\|\le C E_R(d)$.
* Para toda curva con $a\le D$ hay una cadena con $d\le a+C R^{-3}$ y $\|Z-\gamma\|\le C E_R(a)$. Se pueden exigir visitas completas, partiendo de la primera columna.

Para probarlo trabajamos en el acierto de §§1–2 y de [184, 185] para $2B,D+3$. Primero consideremos una cadena de déficit $\le D+1$. Por [184, §1] es no vacía. Sea $f$ la interpolación sobre $[0,1]$ de [185, §1], para $z'$ de §1, y $e_n=(v_n-n\ell)/w$ las posiciones de sus cortes físicos. En el sufijo $(l,j]$ visitado se tiene $v_l=u$ y $v_j=v_*$. Para cada $T_b$ se puede elegir $l\le n<j$ con
$$
          v_n\le T_b\le v_{n+1},\qquad |\pi(T_b)-n|\le1 .
$$
Para verlo tómese el mayor $n<j$ entre los índices desde $l$ con $v_n\le T_b$. Ya se visitó hasta $n$ inclusive, con la posible excepción de la propia marca en $T_b$ si se lee a izquierda, y no se ha avanzado más allá de $n+1$ pues $v_{n+1}>T_b$ o $n+1=j$. Si $n=l$ se usa que la cadena comienza en $l$ o $l+1$. Las marcas de filas distintas no coinciden. En particular esta prueba admite cualquier elección de los cortes admisibles para la cadena.

La función $f$ toma los valores $e_n$ salvo errores $\le R^{-40}$ en los parámetros
$$
                 b_n=\frac{n-i+1}{j-i+1}.
$$
Por [185, (1)] está a distancia $\le C E_R(d)$ de una curva de $\mathcal L$ con déficit $\le d+C R^{-3}$. Por [183, (4), (6)] en el evento de §2 esto implica $\|f\|\le C_{B,D}R$ y
$$
               |f(b)-f(b')|\le C E_R(d)
                  \quad\text{si } |b-b'|\le R^{-30}.             \tag{4}
$$
En particular $|e_{n+1}-e_n|\le C E_R(d)$, pues $j-i+1\asymp_B K$.

Se tiene $v_n/T=n/K+(W/K)e_n$ y lo mismo para $n+1$. Por tanto
$$
       |\theta_b-n/K|\le C_{B,D,B_0}R K^{-1/3},
       \qquad |\theta_{b_n}-n/K|\le C_B R K^{-1/3}
$$
por las cotas de §1 y $|T_b-T\theta_b|\le B_0\log(2+\ell)$. Luego $|b-b_n|\le R^{-31}$ para $K$ grande. Además
$$
 \begin{split}
   |Z(b)+e_n|
     &\le W^{-1}+(v_{n+1}-v_n)/w+B_0\log(2+\ell)/w\\
     &\le 2W^{-1}+|e_{n+1}-e_n|+B_0\log(2+\ell)/w .
 \end{split}
$$
Así, por (4), $\|Z+f\|\le C E_R(d)$, también al interpolar $Z$ en la malla indicada.

Para la primera afirmación aplicamos [185, (1)] y después §2 desde $z'$ a $(-x,s;-y,t)$, reflejando finalmente la curva. Para la recíproca se refleja la curva de partida, se usa §2 en sentido inverso y [185, (2)] con esas nuevas puntas. El déficit resultante está acotado por $a+C R^{-3}$, de modo que $E_R(d)\le C E_R(a)$ para la comparación de $Z$ y $-f$. Esto prueba ambas afirmaciones.

En particular vale la conclusión de [206, (3)] para el campo (1), sus cadenas y sus trayectorias interpoladas en una partición común fija por escala, con $L$ en lugar de $\mathcal L$, moviendo una punta espacial y fijando todos los demás parámetros del paisaje. La prueba usa [206, (1)–(2)] directamente en $L$ y la primera afirmación de este apartado. Análogamente valen [190, (3)–(4)] sobre los subniveles a umbral y puntas deterministas y, para un umbral determinista de déficit discreto, la cota puntual que resulta de [186, (5)] con tolerancia $d+C R^{-3}$. En efecto la prueba de [190, §3] sólo emplea la comparación bilateral con tolerancia y, para $q$ muy chico, la existencia de un óptimo discreto y la cota de diámetro en puntas deterministas. Con la versión escalonada se usa la norma uniforme en funciones acotadas, sin exigir continuidad de la representación.

## 4. Las normalizaciones de densidad fija

Consulté el tomo II de la línea superior, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, preámbulo y caps. 31 y 32 §4, y el tomo III, `../avances/objetivo_2/manuscrito_forma.md`, `1c082de9ff1a19bb`, cap. 103 §3. En la consulta del 14 de diciembre constaban las revisiones de `../avances/objetivo_2/paisaje/revision.md` §§3–4, 14, `fd6cfdfdbc8191df`, y `../avances/objetivo_2/forma/revision.md` §§36, 39, `02cb90f8783215c3`. Son favorables para esta geometría y las hipótesis internas. De allí se retienen las coordenadas físicas y el centrado. No se usa la convergencia del campo ni de caminos a densidad fija. Las pruebas de §§1–3 son anteriores lógicamente a cualquier control de la susceptibilidad estacionaria. La inversión de las coordenadas en §3 requiere un módulo en las dos parametrizaciones, y no se basa en una cota de regularidad de las trayectorias discretas en un compacto interior de pendientes.

Para medir exactamente lo que falta para los factores del tomo III, si se toman como insumo sus teoremas interiores en cada $c$, escribimos
$$
       A_c=c\,\chi(r(c)),\qquad B_c=\frac{v''(r(c))}{2c^{3/2}},
       \qquad
       \sigma^3=\tfrac12\chi^2 v'',\qquad \tau=2\sigma^2/\chi .
$$
Las dos razones son
$$
          \frac{\sigma}{\sigma_0}=(A_c^2 B_c)^{1/3},\qquad
          \frac{\tau}{\tau_0}=A_c^{1/3}B_c^{2/3}.                 \tag{5}
$$
Por tanto las dos equivalencias simultáneas son equivalentes a $A_c,B_c\to1$, despejando los dos logaritmos. Bajo esas equivalencias, (2) da la convergencia en compactos con $\sigma,\tau$, simplemente evaluando en $((\tau/\tau_0)x,s;(\tau/\tau_0)y,t)$ y multiplicando por $\sigma_0/\sigma$. El centro conserva el avance entero efectivo. Las unidades de (2) están justificadas sin esa hipótesis. Una media de $v''$ como en [208, (7)] no permite dar por verificada (5) con razones tendiendo a uno.
