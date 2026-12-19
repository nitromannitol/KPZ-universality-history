# OSBD hasta el eje sin restricción de crecimiento

**15 de diciembre de 2026. Objetivo B.** Damos las conclusiones directas del eje en §§1–3. El empalme del §4 está condicionado a las entradas de la investigación a densidad fija. Salvo esa aplicación, las remisiones a la otra línea se restringen a los insumos identificados en las pruebas de las notas citadas. La revisión matemática es interna.

## 1. Modelo y teorema

En $\mathbb Z\times\mathbb R$ usamos relojes de Poisson ordinarios, independientes, de tasa uno. En una banda $[i,j]$ con columnas enteras y tiempos $u<v$ actualizamos en cada marca de la fila $l$
$$
       h(l)\gets 1+\max\{h(l-1),h(l)\},\qquad h(i-1)=-\infty .
$$
La altura final en $j$ es $H^P[i,j](u,v)$, con las marcas en $[u,v)$ y perfil inicial $P$ tal que $P(i)=0$, $-\infty\le P(l)\le0$ en las otras columnas. Escribimos $S$ para la semilla con una única entrada finita, $F$ para el plano nulo y $h_P(T,k)=H^P[0,k-1](0,T)$. En $K^{\rm raw}_{(i,j]}(u,v)$ se maximiza el número de marcas en tiempos estrictamente crecientes de $[u,v]$ y columnas no decrecientes, con al menos una en cada fila de $i+1$ hasta $j$ y sin usar otras. Los valores inviables valen $-\infty$. Con piso se reemplaza la altura por su máximo con cero **antes** de centrar.

**Una altura.** Para toda sucesión determinista de enteros $k\to\infty$ y duraciones $T$ con $\ell=T/k\to\infty$,
$$
 \boxed{\displaystyle
       \frac{h_P(T,k)-k g(T/k)}{\sqrt{T}\,k^{-1/6}}
                              \ \Longrightarrow\ {\rm TW}_{\rm GUE}.} \tag{1}
$$
Se admite cualquier elección medible del perfil, aun con los relojes. La diferencia entre los dos extremos $S,F$, en esa unidad, tiende a cero en probabilidad. Con piso se tiene convergencia de todos los momentos fijos. $g$ es la forma física de [56].

**Campo conjunto.** Para $K,\ell\to\infty$ deterministas, $K$ real, ponemos
$$
 \begin{aligned}
 T&=\ell K,\quad M=\sqrt\ell,\quad c=1/\ell,\quad b_\ell=g'(\ell)=v(r(c)),\\
 c_\ell&=g(\ell)-\ell b_\ell=-r(c),\qquad
 s_K=M K^{1/3},\qquad W=2K^{2/3},\qquad w_K=\ell W .
 \end{aligned}
$$
Sea $z=(x,s;y,t)$ en $\mathcal D=\{(x,s;y,t)\in\mathbb R^4:s<t\}$. Tomamos simultáneamente los siguientes tres campos en **los mismos relojes**.

* En la formulación de perfiles del tomo I, fijemos $\widehat w/w_K,\widehat s/s_K\to1$ deterministas positivos. Tomamos $i=\lfloor Ks\rfloor,\ j=\lfloor Kt\rfloor$ y
$$
 B^P(z)=
 \frac{H^P[i,j](Ts+\widehat w x,Tt+\widehat w y)
             -K g(\ell)(t-s)-b_\ell\widehat w(y-x)}{\widehat s}.
                                                                    \tag{2}
$$
* Para visitas usamos esos mismos índices y los tiempos $u=i\ell+w_K x,\ v=j\ell+w_K y$,
$$
 \mathcal H(z)=
 \frac{K^{\rm raw}_{(i,j]}(u,v)-b_\ell(v-u)-c_\ell(j-i)}{s_K}.       \tag{3}
$$
* En cortes físicos como en [209], tomamos $i=\lfloor Ks+W x\rfloor,\ j=\lfloor Kt+W y\rfloor$ y
$$
 U^P(z)=
 \frac{H^P[i,j](Ts,Tt)-T(t-s)v(r(c))+r(c)(j-i)}{s_K}.               \tag{4}
$$
En (4) se admiten además perturbaciones de cada índice en hasta $E_K=o(W)$ columnas, manteniendo en el centro el avance de los índices **efectivos**. En los tres campos se puede alterar cada tiempo en hasta $D_K=o(s_K)$ sin modificar el centro nominal e incluir o excluir las marcas de los extremos. Los márgenes $D_K,E_K$ son deterministas.

Hay un acoplamiento de la sucesión completa con un solo directed landscape $\mathcal L$, de modo que, escribiendo $L(x,s;y,t)=\mathcal L(-x,s;-y,t)$, para cada compacto $\mathcal C\subset\mathcal D$,
$$
 \boxed{\displaystyle
 \sup_{z\in\mathcal C,\,P,\,\text{elecciones}}
  \max\{|B^P(z)-\mathcal L(z)|,\ 
       |\mathcal H(z)-\mathcal L(z)|,\ |U^P(z)-L(z)|\}
                           \xrightarrow{\mathbb P}0 .}              \tag{5}
$$
Los perfiles de las dos bandas se pueden elegir separadamente. Las elecciones son simultáneas y pueden depender del ambiente. Cada paisaje tiene la ley usual, con parábola $-(y-x)^2/(t-s)$, y en (5) están ligados por la reflexión indicada. Con piso la convergencia de ese error se cumple en toda norma fija. Los supremos admiten el control medible por extremos de [291, §2], o pueden tomarse en el sentido exterior. Las interpolaciones multilineales sobre mallas deterministas de paso tendiente a cero, para selecciones medibles con piso o completando los fallos por valores reales, convergen conjuntamente en ley en $C_{\rm loc}(\mathcal D)^3$. Como en [58, §5] pueden fijarse en cero los valores de la malla fuera del dominio o sin geometría admisible. Cada compacto ampliado dentro de $\mathcal D$ termina teniendo geometría admisible. Los experimentos de la sucesión conservan la ley de todos sus relojes en cada índice. No se prescribe cómo se acoplan entre índices distintos.

## 2. Prueba y controles de centro

Tomamos $p_M=r(1/\ell)/M$, de modo que $C_M(p_M)=1$. En virtud de [325, (4) y §5],
$$
 \lambda_K=\frac{B_{p_M}(K)}{K^{1/3}}
       =1+O\!\left(K^{-2/3}+\exp[-d\log M/\log\log M]\right).
                                                                    \tag{6}
$$
La conclusión (5) a altura $\lambda_K s_K$ y ancho $\lambda_K^2 W$ es [291, (5)] **antes** de aplicar [291, (7)]. Su insumo de identificación es [290] para el reloj adaptado. En particular, en el orden de la prueba, la identificación usada para demostrar [323] y [324] antecede a (6).

En (2) se admitían ya esos $\widehat w,\widehat s$ pues se mantienen las dos equivalencias con las escalas de [291]. En (3) y (4) se sustituyen simultáneamente $x,y$ por $x/\lambda_K^2,y/\lambda_K^2$ en las fórmulas adaptadas. Las columnas y los tiempos de observación quedan **exactamente** en las fórmulas presentes, al igual que sus centros. Para recuperar los campos se multiplica el resultado por $\lambda_K$. Los nuevos puntos están en un compacto fijo ligeramente mayor y tienden uniformemente a los dados. Los márgenes siguen siendo admisibles. Se aplica la continuidad uniforme del mismo paisaje sobre ese compacto y la acotación de sus momentos allí, como en [291, §2]. Esto prueba (5), incluso la afirmación en normas con piso. Por convexidad de la interpolación en cada celda se obtiene la misma aproximación añadiendo el módulo del paisaje al diámetro de celda. La probabilidad de algún fallo de acceso en el compacto ampliado tiende a cero por [247, (1)–(2)], lo que justifica la alternativa de completar valores para el límite en ley.

Explicitamos los costos de [291] que permiten pasar entre las tres cartas. Con columnas $a,b$ y tiempos $u,v$ el centro común es $b_\ell(v-u)+c_\ell(b-a)$. En (2) la diferencia entre el centro de la fórmula y el común es
$c_\ell[K(t-s)-(j-i)]$. Para (3), con $a=i+1,\ b=j$, es $c_\ell$. Para (4) es cero. Los primeros dos costos son $O(M)$ por [208, (4)] y al dividir son $O(K^{-1/3})$. En las coordenadas físicas, las puntas de (2) y (3) tienen posiciones transversales $-x+o(1),-y+o(1)$, lo que da la reflexión entre (4) y las otras cartas. Los tiempos macroscópicos de esas puntas cambian en $O_{\mathcal C}(K^{-1/3})$. En la comparación simultánea por [247, (2)] se paga
$$
   C_{\mathcal C,A}\frac{1+D_K+\log(2+T)}{M K^{1/3}}=o(1)
$$
salvo probabilidad $O_{\mathcal C,A}(T^{-A})$ a todo $A$ fijo. Esto utiliza $\log T=2\log M+\log K$. La unión sobre las cajas está ya hecha en [247], lo cual permite los índices elegidos con los relojes. La igualdad en ley de los dos paisajes y la identificación de su valor en $(0,0;0,1)$ se usan con las referencias de [291, §§2–3].

Para (1) tomamos $K=k,\ x=y=s=0,\ t=1$ en (4), cambiando en una unidad la columna final. El centro exacto de esa observación es
$$
        Tv(r(c))-r(c)(k-1)=k g(T/k)-c_\ell .
$$
Se paga de nuevo $O(k^{-1/3})$. Si se prefiere la dirección de avance, por [208, (3)–(4)] sobre $[(k-1)/T,k/T]$,
$$
                |T G((k-1)/T)-k g(T/k)|\le C M .                  \tag{7}
$$
Esto prueba (1) con los dos centros, y los momentos por el acoplamiento con piso. La convergencia al evaluar en la punta límite es a la ley de Tracy–Widom GUE por [Dauvergne, Ortmann y Virág, teorema 2.3 y definiciones 8.1 y 10.1](https://arxiv.org/pdf/1812.00309v7#page=15).

## 3. Cuantificadores y familias de prueba

Para los parámetros exactos de (2) y márgenes nulos, sea $\delta_{\mathcal C}(K,\ell)$ el ínfimo sobre acoplamientos de la esperanza exterior del error de (5) truncado en uno. El truncamiento vale uno si se presenta alguna inviabilidad. Entonces
$$
       \lim_{R\to\infty}\sup_{\min(K,\ell)\ge R}
                    \delta_{\mathcal C}(K,\ell)=0 .
$$
Si fallara, una sucesión testigo contradiría (5) por acotación del costo truncado. Lo mismo vale con márgenes cuyas razones tiendan uniformemente a cero y escalas cuyas razones tiendan uniformemente a uno. Esto expresa uniformidad de las leyes a parámetros deterministas. No se requiere un sólo ambiente para variar la dirección macroscópica ni se afirma la tasa de potencia de [87] sobre dominios crecientes.

Para $k=\lfloor T/\log T\rfloor$ y $k=\lfloor T/\log\log T\rfloor$ se tiene, respectivamente, $\ell\sim\log T$ y $\ell\sim\log\log T$. El término exponencial de (6) tiende a cero en ambos casos, aunque $\log k$ supere $R(\sqrt\ell)$ de [285]. Se obtienen (1)–(5) con los centros de las fórmulas. En particular no se sustituye $\ell$ por su equivalente en el centro. Para estos ejemplos $k$ domina toda potencia fija de $\ell$, y un resto de orden algebraico fijado en $\ell$ por sí solo no hace despreciable el costo $k^{2/3}|g-g_{[q]}|/\sqrt\ell$.

## 4. Toda dirección por debajo del borde derecho, condicional en el interior

**Hipótesis de la otra línea.** En compactos de $0<c<1$ suponemos la parametrización interior con $v''>0$ continua, $\chi$ positiva y continua, y (Paisaje) para la semilla en (Campo-OSBD) con la aproximación en probabilidad de los campos con piso en cada compacto, para toda sucesión determinista en dichos compactos de direcciones. Es la entrada de [292, §2] para el campo interior.

Consultamos el 15 de diciembre en modo lectura, en `../avances/auditoria_kpz/`, las versiones siguientes. La columna de versión da los 16 primeros caracteres del SHA-256.

| Archivo | Versión | Alcance |
|---|---|---|
| `prueba/01_modelo.md` | 93ea5f5cd5d0db5a | Líneas 5–7, premio de semilla |
| `prueba/74_osbd.md` | a6be33d5442d2f38 | Líneas 5–26, parámetros y (Campo-OSBD) |
| `prueba/76_conclusion.md` | 831245e42aff7668 | Líneas 1–21, (Paisaje) y (GUE) |
| `lecturas/osbd.md` | 78ce06ab8ee387bf | §1, segunda lectura de la implicación de II.31–32 |
| `DICTAMEN.md` | 3e0ffa52a38aeb6c | Fallo por enunciado. Ensamblado A01–A09 verificado, examen integral de antecedentes en curso |

En 74 se usó la versión actual de las definiciones. La lectura de II.31–32 se refiere a sus originales. El [estado de la línea interior](../../ESTADO_ACTUAL.md), 7744f80d0818eba9, §§1 y 5, mantiene pendiente el cruce de dependencias. Esta hipótesis no interviene en (1)–(7).

**Conclusión bajo esa hipótesis.** Para toda sucesión determinista de enteros $k\to\infty$ y tiempos $T$ con $\limsup(k-1)/T<1$, usemos a cada paso
$$
       c=(k-1)/T,\qquad r=r(c),\qquad
       \sigma^3=v''(r)\chi(r)^2/2,\qquad \tau=2\sigma^2/\chi(r).
$$
Entonces
$$
 \boxed{\displaystyle
       \frac{H^+(T,k-1)-T G(c)}{\sigma T^{1/3}}
                                  \ \Longrightarrow\ {\rm TW}_{\rm GUE}.} \tag{8}
$$
Aquí $H^+$ es la semilla de [208, §1] con piso. Para el campo tomamos
$$
 \begin{aligned}
 i&=\lfloor cTs+\tau T^{2/3}x\rfloor,\qquad
 j=\lfloor cTt+\tau T^{2/3}y\rfloor,\\
 A_T(z)&=\frac{H^+_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}
                       {\sigma T^{1/3}} .
 \end{aligned}
$$
En el campo interior $H^+_{a,b}$ se cuentan las marcas en $(a,b]$ como en 01. En la altura a tiempos deterministas esto coincide casi seguramente con la otra convención. Para el campo se usa la libertad de elegir ambas inclusiones en (5), sin identificar simultáneamente los valores crudos. Se tiene convergencia al directed landscape por aproximación uniforme en probabilidad en compactos con interpolaciones convergentes en ley en $C_{\rm loc}$.

En efecto de cada subsucesión extraemos otra con $c$ convergente en $[0,1)$. Si el límite es positivo se aplica la hipótesis, con la dirección efectiva de cada elemento. Si es cero, en (4) tomamos $K=k-1$ y $\ell=1/c$. Por [325, (9)],
$$
    \frac{\tau T^{2/3}}{2K^{2/3}}\to1,\qquad
    \frac{\sigma T^{1/3}}{\sqrt\ell K^{1/3}}\to1 .
$$
Se multiplica $x,y$ por el primer cociente, conservando exactamente el avance en el centro. El segundo sirve para los divisores. Por (5) con piso y continuidad, el límite tiene la misma ley en ambas alternativas. Como en [292, §2], puede tomarse una malla determinista común de paso tendiente a cero. El error al interpolar los crudos en cada subsucesión extraída se controla por su distancia uniforme a la aproximación continua en un compacto mayor y el módulo de ésta al diámetro de celda, que tiende a cero en probabilidad por ajuste. La extracción prueba entonces la convergencia de toda la sucesión. En $z=(0,0;0,1)$ se tiene $j=k-1$ y $Tv(r)-r(k-1)=TG(c)$, dando (8).

No es necesario estimar las constantes de (Paisaje) de la línea interior en compactos que se acerquen a cero. La rama del eje cubre todos esos límites mediante (5) y [325]. La afirmación unificada se ha hecho para semilla. $\square$
