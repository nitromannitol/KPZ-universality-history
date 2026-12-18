# Revisión adversarial independiente de [406] · Las tres cartas

**15 de diciembre de 2026. Dictamen favorable** para [406](406_tres_campos_en_ventanas_crecientes_sin_grado_fijo.md) `677500df061e9c43fcb7b3d8b9fb77f79f82505916eded865f803f248b13d112`. Tomando [399, (1)] como lema, verifiqué (1)–(4), incluida la simultaneidad en las elecciones dentro de los márgenes y la separación entre crudos y premios con piso. No detecté una laguna matemática. El último párrafo corregido precisa el alcance de la tasa en $K$.

## 1. Insumos, constantes y cuantificadores

Uso los siguientes originales, con prefijos SHA-256.

* [399, §1](399_potencia_uniforme_en_ventanas_crecientes_del_campo.md) `5a017b3b4496a842`, [381, (1)–(2)](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) `83d506387d026a6a` y [383, (1)](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) `e0e5a99d5e110c98` para la semilla, las unidades y el módulo del paisaje.
* [326, §§1–2](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89`, [208, (3)–(4)](208_forma_dual_y_curvatura_media.md) `e6d08132f68154dd`, [360, (1)](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) `b4cedc222cc6b988` y [366, §§1, 5](366_curvatura_con_cualquier_potencia_menor_que_uno.md) `34a54b37624bbec6` para los centros y las constantes físicas.
* [247, §§1, 4–5](247_sufijos_y_perfiles_sin_restriccion_polinomica.md) `a72640ff5a95afba`, [291, §2](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md) `7986eed44eba5379`, [59, §§1–2](59_transferencia_osbd.md) `ee11e302642973a4` y [87, §1](87_tasa_del_campo_en_un_dominio_creciente.md) `05b957ece069efd0` para los perfiles, la reflexión y la comparación de formatos.

Fijo por ejemplo $c_0=1/2$ en [399]. Basta $\ell_0$ absoluto grande con $1/\ell_0\le c_0$, $2/\ell_0\le\delta$ de [247] y los márgenes de las unidades cerca del eje. Se toma $J=0$ y fase cero en [399]. Si su exponente original $a_3$ era menor que 100, aumentar $a_3$ reduce $n$ y $X$, relaja los umbrales y conserva ambas cotas con el mismo acoplamiento. Se tiene
$$
  0<\theta\le 1/800,\qquad K^\theta/2\le n\le K^\theta,\qquad
  1\le R\le n^{1/2000}.
$$
La ley de los relojes es la ordinaria bilateral. $K,\ell$ y las cotas $D,E$ se entienden deterministas como en [326]. En una realización se varían a la vez las consultas, las inclusiones, los índices y tiempos permitidos, $h,u$ y todos los perfiles entre semilla y plano. La dirección empleada en [399] sigue siendo la misma en todo el argumento. En particular basta la uniformidad exterior en dirección de ese lema. Los momentos de órdenes diferentes sólo requieren pruebas de las cotas con constantes distintas. La desintegración dado el paisaje y el producto condicional numerable de las leyes de relojes conservan en cada experimento de una sucesión determinista el acoplamiento requerido. No se supone que los relojes permanezcan idénticos entre experimentos.

## 2. Módulo a duración variable

El número total de cajas es $\sum_w O(1+R/w)=O(R^2)$ porque $1/(C_0R)\le w\le 2C_0R$ y los $w$ son diádicos. Trasladar el origen temporal y usar el escalamiento del paisaje preserva su ley en cada caja. Se usa sólo la parte de [383, (1)] del paisaje, válida para todo $L$. El máximo de los costos en las cajas se estima en orden $p'\ge\max(4,p)$ por la suma de sus potencias, perdiendo $\le C R^{1/2}$. La parábola tiene módulo $\le C R^3$ y la parte compensada cuesta $C w^{1/3} L^\epsilon$ en cada caja, $L\le C R^{5/3}$. Esto incluso da $C R^{7/2}$ para las alturas.

Si $b\le1/(4C_0R)$, al situar el primer punto en una caja, el segundo queda en coordenadas temporales normalizadas de módulo $\le 3+1/4$ y duración $\ge1/2$. Sirve el parámetro ocho con $a w^{-2/3}, b/w$ como desplazamientos. Incluso antes de aprovechar cancelaciones de factores en $w$, la norma del incremento compensado en todas las cajas es a lo sumo
$$
 C R^{1/2+1/3+5\epsilon/3}
 \big(R^{1/3}\sqrt a+R^{4/3}\sqrt b+R^{1/3}b^{1/3}\big)^{1-\epsilon}.
$$
El exponente exterior total en $R$ es menor que tres y los exponentes finales de $a,b$ son al menos $1/2-\epsilon,1/3-\epsilon$ respectivamente. El segmento entre las dos consultas queda en la ventana convexa, de modo que las derivadas espaciales de la parábola cuestan $O(R^2)$ y las temporales $O(R^4)$. Para $b>1/(4C_0R)$ se tiene $R^{7/2}\le C R^6 b^{1/3-\epsilon}$. Esto verifica (2), incluidos $a=0$ o $b=0$.

## 3. Acceso y comparación simultánea con una semilla nominal

Pongo $d=t-s\ge 1/R$ y $m=a_1-a_0+1$. El número de filas es $Kd+O(1)$ en las dos primeras cartas y $Kd+O(W R)$ en la de cortes físicos, aun si el desplazamiento alcanza $W$. En visitas la banda cerrada es $[i+1,j]$. En la primera carta la tolerancia adicional de una unidad por índice se suma al redondeo. La duración nominal es $Td+O(\ell W R)$ incluso en visitas, donde el redondeo en las épocas cuesta hasta $O(\ell)$. Se cumple
$$
 WR^2/K=O(K^{-1/3+\theta/1000})=o(1),\qquad
 (D+1)R/T=O(K^{-2/3+\theta/2000})=o(1).
$$
Así, aun retrayendo y ampliando en $D+1$ por punta para formar $I'\subset I$, $m\ge1$, $|I'|\ge T/(2R)$ y $m/|I'|\le 2/\ell$. Tomando $t_*=C T R$ quedan incluidas todas las filas y épocas. Se tiene $R\le T^{\theta/2000}$, luego $T/(2R)\gg C_A\log t_*$ uniformemente para cada $A$ fijo.

El acierto único de [247] encierra todos los premios, incluida la semilla nominal con su convención temporal, entre el valor de visitas completas en $I'$ y éste más $C_A(\log t_*+4(D+1))$. Las visitas en una duración intermedia se acotan por inclusión desde abajo y por la semilla de esa duración desde arriba. Las inclusiones de los extremos quedan cubiertas por la holgura de una unidad. Por tanto todas las lecturas son accesibles y positivas en ese acierto. La probabilidad de fallo es $\le C_A T^{-A}$, sin condicionar en la selección de perfiles o de cajas.

En el fallo las diferencias de premios con piso se acotan por el conteo total de una ventana determinista, de norma $2p$ a lo sumo $C_p (T R)^2$. Se puede usar directamente para la diferencia con la semilla nominal con piso, dejando la comparación de esta última con el paisaje en [399]. Hölder cuesta a lo sumo $C_{A,p}(T R)^2 T^{-A/(2p)}$ aun sin dividir por la altura. Con $A=8p$ es menor que $C_p K^{-1}$, uniformemente incluso si $\ell$ domina toda potencia de $K$. Es esencial el piso antes de centrar, pues pueden existir entradas arbitrariamente negativas. Son válidos mayorantes medibles por los supremos de [399], el acierto de [247], los conteos y los módulos del paisaje. El argumento cubre también los supremos exteriores pedidos.

## 4. Centros, orientación y potencias de (1)

De [208] y [326], $b_\ell=v(r)$ y $c_\ell=-r=g(\ell)-\ell b_\ell$. Con fase cero en [399] las coordenadas $((a_l-t_l/\ell)/(\omega K^{2/3}),t_l/T)$ dan el piso de $a_l$ exactamente, también para tiempos negativos. En particular el centro de la semilla nominal es
$$
 C_*=b_\ell(t_1-t_0)+c_\ell(a_1-a_0).
$$
Las diferencias del **centro de la carta menos** $C_*$ en orden $B^P,\mathcal H,U^P$ son
$$
 c_\ell[Kd-(a_1-a_0)],\qquad c_\ell,\qquad 0 .
$$
En los numeradores centrados intervienen con signo opuesto. La primera cuesta a lo sumo $3|c_\ell|$, la segunda proviene de contar una visita más que avances y la tercera requiere exactamente los índices efectivos. La resta en visitas cancela el tiempo redondeado sin dejar un residuo de orden $\ell$. En la primera carta se conserva la misma $\widehat w$ en las épocas y el centro. Salvo el término $O(D/s_K)$, el error de premios y centros en el acierto cuesta
$$
 C_A\frac{\sqrt\ell+1+\log\ell+\log K}{\sqrt\ell K^{1/3}}
 \le C'_A K^{-1/4},
$$
por $|c_\ell|\le C\sqrt\ell$ y $\widehat s\ge s_K/2$.

El paisaje de partida de [399] se escribe $\mathcal L(-x,s;-y,t)$ por la simetría conjunta utilizada en [291, §2]. No se refleja la ley de una trayectoria discreta individual. La altura de [399] se multiplica por $\sigma(c)T^{1/3}/s_K=\alpha$ y adicionalmente por $1/h$ en $B^P$. Como $\omega K^{2/3}=W/\lambda$, las puntas iniciales trasladadas al paisaje $\mathcal L$ son las siguientes, con $\rho_s=\lfloor Ks\rfloor-Ks$ y $e_s$ el cambio entero permitido en la primera carta.
$$
 \begin{array}{c|cc}
 &\text{espacio}&\text{tiempo}\\ \hline
 B^P &\lambda ux-\lambda(\rho_s+e_s)/W &s+uWx/K\\
 \mathcal H &\lambda(x-1/W)&s+\rho_s/K+Wx/K\\
 U^P &-\lambda x'&s
 \end{array}
$$
Las puntas finales sustituyen $(x,s)$ por $(y,t)$, con espacio $\lambda y$ para visitas por la columna cerrada. Los parámetros $\alpha,\lambda$ y sus inversas están acotados por [381]. Las duraciones relativas cambian en $O(R^2 K^{-1/3})$. Así todas las consultas y referencias caben en $\mathcal W(C_0 R)\subset\mathcal W(X)$ con $C_0$ fijo y $K$ grande. El divisor $1+d^{1/3}$ es comparable al de [399] también cerca de la diagonal.

La diferencia de las puntas con las de $Z$ está acotada por $C K^{-2/3}$ en espacio y $C R K^{-1/3}$ en tiempo. Para $\epsilon=1/12$ en (2) resulta
$$
 C_p R^6(K^{-5/18}+R^{1/4}K^{-1/12})\le C_p n^{-4}
$$
pues $K\ge n^{800}$ y $R\le n^{1/2000}$. Markov de orden dos a umbral $n^{-3/10}$ cuesta $O(n^{-37/5})$. En probabilidad se usa el supremo absoluto de [399] y en momentos su versión con divisor, de exponente $d_p=\min(3/10,2/p)$. El error $K^{-1/4}$ se absorbe en ambos. Esto verifica (1). Para los crudos se computa el fallo de acceso como evento adverso, sin asignarles momentos en ese evento.

## 5. Equivalentes y márgenes de (3)–(4)

[366, §5] da $\sigma(c)=c^{-1/6}(1+O_\epsilon(c^{1/2-\epsilon}))$ y $\tau(c)=2c^{2/3}(1+O_\epsilon(c^{1/2-\epsilon}))$. La segunda razón se invierte con constantes acotadas. Para $N\le\min(\ell,K)$, con los márgenes de (3),
$$
 |\alpha/h-1|+|\alpha-1|+|\lambda u-1|+|\lambda-1|
   \le C N^{-2/5},\qquad
 |x'-x|,|y'-y|\le N^{-1}+1/W.
$$
Aunque $1/W$ puede superar $1/N$, es $O(N^{-2/3})$. Así basta el margen espacial $C R_N N^{-2/5}$ y el temporal cero. Por (2) a $\epsilon=1/10$ se paga $C_p R_N^7 N^{-4/25}\le C_p N^{-1/8}$, también para la amplitud. El exponente usado satisface $7\theta/4000<4/25-1/8$.

Además $R_N\le X^{1/2}$ eventualmente incluso con el piso de $n$, $n^{-6}\le C R_N^{-100}$ y $n^{-3/10}+N^{-1}=o(R_N^{-4})$. Ya Markov a orden uno en el cambio de referencia cuesta $C R_N^4 N^{-1/8}\le C R_N^{-100}$, pues $104\theta/4000<1/8$. Esto prueba (3). En la versión con piso se puede usar el mismo acierto de [247].

En un compacto fijo el divisor de (1) es acotado. En (2) basta el desplazamiento espacial $C_{\mathcal C}(\ell^{-1/2+\epsilon}+\Delta+K^{-2/3})$ y el temporal cero. Si excede uno la cota de alturas da el mismo control elevándolo a $1/2-\epsilon$. Los cambios de amplitud quedan absorbidos. Se cumplen
$$
 (1/2-\epsilon)^2\ge1/4-\epsilon,\qquad
 (2/3)(1/2-\epsilon)>1/6>\theta d_p.
$$
Se obtiene (4), con el término $D/s_K$ separado y sin imponer la relación de tamaño de [87]. Para los márgenes de esa nota, $D/s_K\le C\log(2+\ell)/(\sqrt\ell K^{1/3})$ y los errores de escalas $O(\ell^{-1/2})$ permiten $N\asymp\min(\ell,K)^{1/4}$. En el rango $K\le\ell^\nu$ esto da también una potencia de $K$ al reducir el radio si se requiere.

Cotejé que el único cambio desde la lectura inicial `cd31a50272dcb3f1` es la última frase. La versión revisada enuncia la suficiencia de conservar las constantes físicas en $Z$ y absorber $D/s_K$ para la tasa de (1). En (3)–(4) los centros siguen siendo exactos. Ninguna de estas cuentas permite sustituirlos por una expansión de orden fijo en $\ell$ para $K$ arbitrario.
