# Comparación en ley para toda altura polinómica en la pendiente

**13 de diciembre de 2026.** Cierre de la inducción de [40]. Esta nota se refiere al modelo de visitas obligatorias. Se especifican los centros, el carácter uniforme de las comparaciones y los límites que se pueden deducir directamente de ellas. El paso a OSBD y la identificación conjunta de las franjas requieren otros argumentos.

## 1. Teorema

Sea $\nu\ge1$ fijo. Para $\ell$ suficientemente grande tomemos $m_0,m_b,e_d,R_c,R_e,J_d$ según [44, §1], con
$$
 \xi=1/(2000\nu),\qquad e_d=\ell^{-1/500}d^\xi,\qquad
             m_0=\lceil\ell^{1/50}\rceil\le d\le\ell^\nu .
$$
Para $\lambda\in J_d$, $\lambda\asymp\ell$, usamos $s_d=\sqrt\lambda\, d^{1/3}$, $w_d=2\lambda d^{2/3}$. La ley real es la del peso $K_d^f$ de [44, §2] en $d$ procesos de Poisson de tasa uno independientes, con una o más visitas a cada fila, puntas cerradas y piso $-\ell^{10+4\nu}$ después de maximizar. La referencia usa movimientos brownianos de varianza uno por fila con deriva uno, con todos los cortes no decrecientes. Los dos núcleos de [44, (3)] se centran por
$$
 \mathcal Z_{d,\lambda}(V)=d A_d(\lambda)+B_d(\lambda)(V-d\lambda),
 \qquad
 \mathcal T_{d,\lambda}(V)=d(\lambda+2\sqrt\lambda)
                     +(1+\lambda^{-1/2})(V-d\lambda)
$$
respectivamente, con $V=d\lambda+w_d(y-x)$. Se dividen por $s_d$.

**Teorema.** Hay coeficientes deterministas $A_d,B_d$ en los dominios indicados, iguales a los de $\mathcal T$ hasta $m_b$, y constantes $A_0,C_*$ independientes de $\ell,d,\lambda$, con las siguientes propiedades.

1. Para todos los perfiles semicontinuos superiores $f,g$ de [29] con máximos reales y soportes en un intervalo de longitud $R$, $1\le R\le R_e$, se tiene para $M_D=f\star D\star g$
$$
            |\mathbb E\Phi_z(M_Q)-\mathbb E\Phi_z(M_P)|
                                      \le e_d R^p               \tag{1}
$$
para todo umbral $z$, incluido el de media. Aquí $p=10000$. Se tienen también las pruebas (C), (U), (S) de [39] con $e_d,C_*$ en este rango. Las leyes en cada prueba son las prescritas en [39, §1].
2. Se cumplen [43, (3)–(4)] en el dominio de cada altura y [43, (11)–(12)] con constante $A_0 C_*$ en las intersecciones de los dominios. En particular, en todas las pendientes comunes para $m_0\le i\le j\le\ell^\nu$,
$$
           i|A_i-A_j|+w_i |B_i-B_j|\le C s_i e_i.               \tag{2}
$$
3. Para cada orden de momento fijo se tienen [45, (2)] y [46, (1), (4)] con constantes uniformes para $\ell$ suficientemente grande según el orden. En [45, (2)] y [46, (4)] se puede elegir cualquier exponente positivo suficientemente pequeño. La estimación de [47, (1)] vale en cualquier compacto fijo y se tiene [47, (2)] para un perfil de entrada por vez.

En particular $e_d\le\ell^{-3/2000}$. Las alturas y pendientes pueden variar arbitrariamente con $\ell$ en estos dominios. Las pruebas con perfiles deterministas son uniformes. Su extensión a datos aleatorios por condicionamiento requiere conservar la ley de la franja.
## 2. Parámetros y dependencias

Se puede usar
$$
  \eta=\xi/(10^4 p),\quad \sigma=\eta,\quad
  \alpha=1/(100p),\quad \rho=\eta/100,\quad \rho_0=\rho/2,
  \qquad h=\left\lceil\frac{10^5(p+10)}{\min(\sigma,\alpha)}\right\rceil.
$$
Aquí $\alpha$ es el exponente de [42] y se usa $p$ como exponente de crecimiento en [34]. Estas elecciones cumplen a la vez [49, §1], [51, §1], [52, §1] y [53, §1]. En las hipótesis de una sola ley fijamos $H_*\ge2h+4$ y se aumentan los órdenes auxiliares de momentos según se requiera. Fijamos el umbral $\delta$ de contacto para [33]–[36] y [41] como allí. Estos parámetros son independientes de los coeficientes que se buscan.

* Fijamos $A_0$ por [50], independiente del valor de $C_*$. Elegimos $C_*\ge2$ suficientemente grande según [49, §1], que permite esa dependencia lineal en las comparaciones de centros. En esta elección se ha fijado el entero de subdivisión de [49, §2].
* Fijamos $R_0\ge2$ según [51], una vez fijadas esas constantes. Se podrá aplicar [54] a este compacto, por grande que sea.
* Fijamos $\theta,n,\omega$ de [54, §5]. La subdivisión de [54] no es la de [49] y tampoco la de [51]. Sólo la de [54] interviene en la elección de los coeficientes.
* Se hace $\ell$ suficientemente grande para estas elecciones. La aproximación cualitativa de [28]–[29] se usa con número de piezas y proporciones fijos, y lo mismo vale para el acoplamiento de perfiles en [52] y la calibración de [53]. Las estimaciones de [45] y [46] a orden fijo no necesitan que se disponga inductivamente de cotas de momentos a órdenes mayores. Se deducen en cada paso de las **pruebas de distancia** a alturas menores y de las comparaciones de centros, por sus argumentos internos de amplificación y bisección. Para cada cota de momento solicitada se necesitan sólo órdenes auxiliares finitos en el modelo de referencia y potencias finitas de fallo en las cotas gruesas. Así el umbral de $\ell$ en la inducción no aumenta con el número de pasos.

## 3. Inducción

En la base, [44, §§3–5] da las cuatro pruebas y los centros son exactamente los de referencia. Los coeficientes de corrección son cero y satisfacen todas las comparaciones. Se usa la versión de [44, (4a), (6a)–(6c)] y [46, §3] que evita los resultados anteriores sobre ahorro colectivo.

Supongamos que se han verificado las partes 1 y 2 del teorema en todas las alturas anteriores a $m>m_b$, en sus dominios completos. [45]–[46] dan además todas las estimaciones de una ley usadas en las alturas menores. En $m$ ya se tienen con el centro provisional de [45, §1]. Se cumple [44, (7)] en las alturas anteriores y con el centro provisional por (2) desde $m_0$, como en [44, §6]. En los usos de [48] para [54] se admite también la modificación de ese centro detallada en [54, §2].

Para cada $\lambda\in J_m$ se toman $A_m,B_m$ iguales a los coeficientes de [54, §1]. [54, (1)] implica (1) en $1\le R\le R_0$ y, en particular, las dos medias de [50, (1)]. Se obtiene de [50] la comparación de centros en altura con la misma constante $A_0 C_*$. Para los centros en pendiente basta (1) hasta $R=1$ para aplicar [43, §2]. Estas verificaciones se hacen antes de la propagación en diámetro. [51] da (1) hasta $R_c$. Por fin [49] proporciona las tres pruebas fuertes y las cuatro pruebas en el intervalo de saturación $[R_c,R_e]$. Se ha recuperado el enunciado sin aumentar ninguna constante inductiva.

Todas las verificaciones anteriores se hacen con umbral uniforme de $\ell$ bajo las hipótesis a las alturas menores. Más formalmente, si para una sucesión de $\ell\to\infty$ hubiese una primera altura con falla de este procedimiento, los lemas citados se aplicarían en esa altura a lo largo de la sucesión. [54] produce allí la cota con holgura y [50], [51] y [49] impiden las demás fallas para los índices suficientemente grandes. Se elige cualquier ajuste de [53] obtenido en su prueba y todos satisfacen las estimaciones empleadas. Esto prueba las partes 1 y 2. La parte 3 resulta ahora de [45]–[47], también para órdenes de momento que no hubieran intervenido en el paso de altura. Las familias de centros en este argumento se usan sólo en parámetros deterministas. Las comparaciones entre cartas dependen exclusivamente de las desigualdades uniformes y no de una elección aleatoria de rama en la calibración.
## 4. Centro determinista por dos medias y una consecuencia

Para separar el enunciado puntual de las decisiones del ajuste, sea $K_d^0=\max(K_d^{\rm raw},0)$ y sea
$$
   M_d(V)=\mathbb E K_d^0(0,V)-\mathbb E P_d^{\rm raw}(0,V).
$$
Con $a(\lambda),b(\lambda)$ de [43], defínanse
$$
 \begin{split}
  \bar A_d(\lambda)&=a(\lambda)+M_d(d\lambda)/d,\\
  \bar B_d(\lambda)&=b(\lambda)
             +\frac{M_d(d\lambda+w_d)-M_d(d\lambda)}{w_d}.
 \end{split}                                                      \tag{3}
$$
Son cantidades de caja finita con puntas deterministas, independientes de $\nu$ y de los parámetros auxiliares. Por (1) en dos puntos y la viabilidad de [44, §2],
$$
        d|\bar A_d-A_d|+w_d|\bar B_d-B_d|\le C e_d s_d .           \tag{4}
$$
El cambio del piso al cero cuesta en media menos que cualquier potencia fijada de $\ell^{-1}$ en esas duraciones. En consecuencia (2) y las cotas de [43, (2)–(4)] valen con los centros (3) y cambio de constantes, usando $w_i/s_i\propto i^{1/3}$, $i/s_i\propto i^{2/3}$ y $\xi<1/3$. No se reclama conservar el prefactor uno de (1) después de este cambio.

Por (1) y [29, (4)] en el origen, y el límite de la referencia [Dauvergne, Ortmann y Virág, Teo. 1.3](https://arxiv.org/pdf/1812.00309) con su definición de la hoja de Airy, se tiene
$$
            \frac{K_d^0(0,d\lambda)-d\bar A_d(\lambda)}{s_d}
                         \ \Longrightarrow\ {\rm TW}_{\rm GUE}.  \tag{5}
$$
Sirve también $K_d^{\rm raw}$ con su convención de inviabilidad o $K_d^f$, y el resultado es uniforme en las alturas y pendientes del teorema en el sentido de sucesiones. En (5) la ley límite no está centrada en su media. Se comparó la corrección de **medias crudas**, con el fin de conservar la media de la referencia después de sustraer su tangente. Por la parte 3 se tiene también integrabilidad uniforme de cualquier potencia fija de la versión finita. Las comparaciones de (1) no identifican por sí solas la ley conjunta del núcleo. En particular (5) aún concierne a las visitas obligatorias.
