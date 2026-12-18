# Revisión independiente de [365] · Inversión del flujo y corte de entrada

**15 de diciembre de 2026 UTC. Dictamen favorable como implicación desde [364, (1)].** Revisé [365, §§1–4](365_invertir_el_flujo_y_cortar_en_la_primera_marca_de_entrada.md), SHA-256 0a99609b86b4df2797b8e7d31a85f0cc1e6986964d74c729f6d5dd30276a4534. Considero justificados (1)–(4) con la tasa indicada. No encontré una laguna pendiente. El paso decisivo es conservar todas las marcas candidatas de la primera fila a la derecha. La elección del cruce óptimo y el acierto de la localización podrían sesgar la ley de la corriente si se incluyeran en el condicionamiento.

## 1. Versiones y alcance

Las huellas abreviadas son prefijos SHA-256. Tomo como hipótesis [364, (1)](364_maximo_de_la_corriente_frente_a_pagos_a_tiempos_arbitrarios.md) e53694b3e10809db, con [revisión separada](revision_364.md) 08471968e555a474 favorable como implicación desde [363, (2)]. Uso el enunciado para cualquier lista determinista finita y cualquier duración, con el error explícito que contiene el número de intervalos. La observación sobre listas polinómicas por sí sola no daría el argumento directo para una cantidad de marcas de soporte no acotado.

* [59, §§1–2](59_transferencia_osbd.md) ee11e302642973a4 y [208, §§1–2](208_forma_dual_y_curvatura_media.md) e6d08132f68154dd fijan los caminos, el premio de semilla, los apoyos y la expansión de las velocidades.
* [211, §1](211_oscilacion_ordinaria_y_origen_estacionario.md) 87629ecc0263d104 y [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md) b426b9325e78f91f fijan la ley ordinaria. Cotejé también la fuente interior [03, Gradientes, densidad y orden](../../avances/auditoria_kpz/prueba/03_equilibrio.md) cf6eb30e13fe82ad citada en [268]. Se usan estacionariedad, media del gradiente, compensación de la corriente e independencia de la entrada respecto del futuro en un corte determinista.
* [282, (1) y (4)](282_transitos_en_unidades_del_eje_y_escala_local.md) 3d1fa026e6cc9e0e y [286, (3)](286_cotas_simultaneas_de_tramos_con_reloj_variable.md) e6572efdd3fd8256 dan confinamiento y momentos a cada orden fijo en un compacto ampliado de precios reducidos.
* [325, (3)–(4) y §5](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) 9c3bed007210d13f, con [dictamen](revision_325.md) 0b147763dccae370, da curvatura, reloj y unicidad del apoyo. De [284, §4](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md) c4a94a736373f5e1 se retoma la descomposición gaussiana, que verifico directamente abajo. La prueba de [325] es anterior e independiente de la comparación temporal de [364].

## 2. Inversa, precio físico y centro

En un compacto negativo ampliado, [208, (5)] con argumento $-M|p|$ da $V_M(p)=-1/p+O(M^{-3})$. El maximizador interior de [208, (1)] es $v'(Mp)$ por diferenciabilidad, de donde la primera línea de [208, (5)] da $C_M(p)=p^{-2}+O(M^{-3})$. Esto evita diferenciar el resto. Eligiendo los extremos del intervalo negativo con margen estricto para la imagen por $-1/p$, quedan cubiertos el compacto de $q$ y los $q+Hz$ para $n,M$ grandes. Como $C_M$ está acotada por ambos lados por constantes positivas, la inversión conserva el orden del error en $F$. La fórmula $F'=1/(C_M\circ F)$ da el error en $F'$ y $-F''=(V_M''/C_M^3)\circ F$ da el signo y las cotas por [325, (3)].

Escribo $C_z=C_M(p_z)$ y $c_z=C_z/M^2$. El precio $Mp_z$ apoya en $c_z$ por [208, (3)] y es precisamente $r(c_z)$ por [325, §5]. En consecuencia la comparación temporal se aplica con $M_z=c_z^{-1/2}=M/\sqrt{C_z}\asymp M$ y flujo exacto $j_z=1+(q+Hz)/M$. Con gradiente $h_{i-1}-h_i$ de media $Mp_z$, la esperanza del salto espacial hasta $m$ es $-Mp_zm$. En la fila cero la corriente media en el intervalo de duración $M^2T$ es $j_zM^2T$. Por tanto
$$
 \mathbb E X(z)=\frac{-m(p_z-p)+HzT}{\sqrt n}=Q(z).
$$
Se usa el mismo $m$ redondeado en el destino y en $T=mF'(q)$. El tiempo real no requiere redondeo adicional. Por (1), $Q(z)\ge0$ y $Q(z)\le C m H^2 z^2/\sqrt n\le C z^2$.

La parte centrada de $X(z)$ es el incremento de la altura corregida de [286, §2] entre $(0,0)$ y $(m,T)$, dividido por $\sqrt n$, al precio $p_z$. Como $C_z F'(q+Hz)=1$,
$$
 |m-C_zT|\le C mH|z|\le C n,\qquad
 B_{p_z}(T)\asymp T^{1/3}\asymp\sqrt n.
$$
[286, (3)] da así la cota de (3) de [365] para cada orden fijo, admitiendo el umbral de $M$ correspondiente.

## 3. Localización y corte sin información de la izquierda

Tomemos $A=M^2 nL$ y $U=T+nL$. Al iniciar en $-A$ se observa una duración reducida $U\le C n^{3/2}$, con $T>nL$ para $n$ grande por $L\le n^{1/4}$. En [282, (4)] el centro es $p_z$, el paso $h=1/(C_1\sqrt n)$ y el radio base $R=C_1^2 n$. De [325, (3)] resulta $U w_h(p_z)\le Cn/C_1\le R$ al fijar $C_1$ grande. Los cortes reducidos $v=-nL,nL$ corresponden a tiempos transcurridos $0,2nL$. Sus centros
$$
               (m-C_zT)+C_z v
$$
son respectivamente $\le-d nL$ y $\ge d nL$ con $d>0$ uniforme y $L_0$ suficientemente grande. Se elige $a=dL/(2C_1^2)\ge1$ en [282, (4)]. El fallo cuesta $C_l L^{-l}$ para todo orden fijo. La cota incluye los empates, las dos caras de los saltos y en particular la posición inicial. Los signos estrictos con filas enteras garantizan un paso de cero a uno en la ventana.

En cada camino que cruza, ese paso es único por monotonía y cobra una marca de la fila uno por [59]. Puede haber muchas marcas anteriores de esa fila en el ambiente. Para cada candidata $s_\lambda$ se puede concatenar la mejor altura en cero justo antes de ella, el cobro unitario y el premio de semilla desde uno en el intervalo posterior. Hay máximos realizados por el alcance finito. Se excluye $s_\lambda$ en el sufijo, también si la convención usual de $H$ incluye el extremo izquierdo. Sin acceso se conserva $-\infty$. Ni los extremos deterministas de la ventana ni el final ocasionan cobros dobles. Casi seguramente la fila cero carece de marcas simultáneas con cualquiera de las candidatas.

La expresión (4) se reduce exactamente a
$$
 \frac{h_0^z(s_\lambda)-h_0^z(0)+1+H_{s_\lambda,M^2T}(1,m)
                      +Mp m-j_0M^2T}{M\sqrt n}.
$$
En efecto $(j_z-j_0)s_\lambda/(M\sqrt n)=z s_\lambda/(M^2 n)$, incluso cuando $s_\lambda<0$. El máximo sin piso queda debajo de $X(z)$ siempre y lo alcanza en el acierto por descomposición de un óptimo. Para el máximo con piso $W(z)$ y el fallo $E_z$ se obtiene
$$
 \mathbb E|W(z)-X(z)|
 \le L\Pr(E_z)+\|X(z)\|_2\Pr(E_z)^{1/2}
                  +L^{1-l}\mathbb E |X(z)|^l.
$$
Esto cubre la lista vacía y todos los sufijos inaccesibles. Basta elegir $l>2N+2$.

## 4. Ley de la lista y costos físicos

Anclando en $(-A,0)$ la entrada ordinaria independiente de los relojes posteriores, el proceso en la fila cero hasta $A$ es medible en esa entrada y los relojes de filas $\le0$. Esto vale para todo el intervalo por unilateralidad y finitud del alcance. La resta del valor en tiempo cero también es medible allí. Los relojes de filas $\ge1$ en $[-A,M^2T]$ son independientes de esos datos y determinan por completo los pares $(s_\lambda,A_\lambda)$. Condicionar en ellos conserva la ley ordinaria de la corriente. La correlación entre los distintos sufijos es admisible. No hay sesgo de Palm sobre la fila cero ni selección condicional por el éxito del confinamiento.

Pongamos $S=2A$, $b=M\sqrt n$ y $\widehat Y(t)=h_0^z(t-A)-h_0^z(-A)-j_z t$ para $0\le t\le S$. Entonces $Y_z(s)=\widehat Y(A+s)-\widehat Y(A)$. Para aplicar [364, (1)] se usan los tiempos $A+s_\lambda$ con pagos $b(A_\lambda+zu_\lambda)$, el tiempo $A$ con pago $-bL$ y $0,S$ con pagos $-\infty$. Se conserva el mayor pago en cada tiempo repetido. Del máximo se resta $\widehat Y(A)$, también en la alternativa del piso. Esta variable tiene media condicional cero. Del máximo browniano se resta análogamente $B(A)$. La igualdad de medias tras estas restas no requiere independencia entre el valor intermedio y el máximo, ni reversibilidad temporal del equilibrio.

Si $r$ cuenta los intervalos, $r\le 3+P$ con $P$ Poisson de media $S$. Aplicando la desigualdad completa antes de promediar, con $K_z=\lceil(\log M_z)^{500}\rceil\le C K$, resulta
$$
 \begin{aligned}
  \frac{M_z}{b}\mathbb E\log(r+2)
       &\le C\frac{\log(S+5)}{\sqrt n}\le C_D\frac{\log M}{\sqrt n},\\
  \frac{\sqrt S\,K_z^{1500}}{bM_z}
       &\le C\sqrt L\,K^{1500}/M,\\
  \frac{S\mathbb E r}{b}\,\mathcal E_z
       &\le C\frac{S(S+3)}{M\sqrt n}\exp[-d'(\log M)^{101}]
          \le C_D\frac{\log M}{\sqrt n}.
 \end{aligned}
$$
Aquí $S\le 2M^{2+5D/4}$ y $\log M_z=\log M+O(1)$. El grado $D$ se fija antes del umbral de $M$. Se integra una desigualdad entre esperanzas condicionales de máximos de listas finitas medibles. El piso acota por abajo y la cota anterior junto con (3) controla la integrabilidad del comparador.

## 5. Función común y derivadas

El proceso $[B(A+b^2u)-B(A)]/b$ en $[-L,L]$ tiene dos ramas independientes de varianza $|u|$ por incrementos independientes y escala. El signo al leer hacia atrás no cambia la ley browniana de la rama negativa. La misma ley de los relojes derechos y del browniano independiente sirve para todos los $z$, ya que $m,T,p,j_0$ están fijos. Así se obtiene una sola función $f$ por esperanza, convexa y $L$-Lipschitz también fuera de la ventana de comparación. Su finitud en cero basta. La uniformidad en $z$ de las cotas anteriores da el supremo de diferencias de medias, sin acoplar los equilibrios a precios distintos.

Para $N_0$ de [365, §4] se tiene $\operatorname{Var}N_0=1/(2L)$ y $\operatorname{Cov}(\mathcal B(u),N_0)=u/(2L)$ en ambas ramas. La proyección residual $\mathcal B(u)-uN_0$ es independiente de $N_0$ conjuntamente con los datos derechos. La función de máximos promediada con el residual sigue siendo finita, pues el cambio cuesta a lo sumo $L\mathbb E|N_0|$, y sigue siendo $L$-Lipschitz. Su convolución con la densidad de $N_0$ es $f$. Una derivada débil del primer factor cuesta $L$ en norma uniforme y las $k-1$ derivadas del núcleo cuestan $C_k L^{(k-1)/2}$ en norma integral. Esto prueba todas las cotas globales de derivadas de (2).

La tasa de (2) es una desigualdad uniforme para los tamaños indicados. Su lado derecho puede no tender a cero para algunas elecciones admisibles de $n,L$. Tampoco se deduce aquí una aproximación conjunta de las corrientes como procesos ni una comparación a grado creciente. Con esos alcances no hace falta reparar la demostración de [365].
