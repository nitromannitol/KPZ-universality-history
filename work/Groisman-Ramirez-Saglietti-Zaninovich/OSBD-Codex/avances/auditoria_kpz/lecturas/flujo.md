# Segunda lectura de las cotas difusivas y el flujo por contactos

14 de diciembre de 2026, Santiago. Revisión matemática independiente del agente revisor de flujo, sin consultar otros dictámenes. Numeración por líneas de los archivos en `../prueba/`. El inventario al pie identifica las versiones.

**Veredicto.** Verifiqué la inclusión de 15.115–131 y las implicaciones de 16.3–68 y 17.3–133 concediendo los enunciados anteriores especificados abajo. No encontré un fallo que requiera modificar las conclusiones. La ley es la ordinaria bilateral, con la integral de contacto evaluada en el fondo previo a las inserciones. Las constantes son uniformes en compactos interiores de pendientes. La retirada se hace para cada lista finita fija. Las desigualdades de flujo y unidad resultantes tienen constantes comunes para todas esas listas. No intervienen (CU), (IB) ni una tasa de mezcla.

## 1. Un camino en el fondo, 15.115–131

En la integral de 14.7–15 el factor $\mathbf1_{J_i}$ está fijado por el futuro. A entrada, futuro y certificado insertado $\pi$ fijos, la fórmula de 01.113–119 conserva para el fondo la ley de Poisson antes de ponderar por $E_\pi$. En 15.78–85, al borrar marcas del fondo siguen presentes el certificado y su valor. Los rivales sólo pueden desaparecer y las cotas superiores con $Y_\pi$ fijo se preservan. Esto usa los certificados que admiten omitir permanencias. La regularidad depende sólo de la lista fijada.

En cambio el camino de $Q'_\pi$ usa el convenio de cobro de 01.7. Si ninguna marca de $\pi$ se cobra en esa mitad, tampoco sostiene un avance ni una permanencia con premio. Al borrarlas se conserva el camino, con sus tiempos de ocupación, extremo y premio. Esto da $Q'_\pi\subseteq\widetilde Q_\pi$. La reinserción puede obligar al cobro, de modo que usar la inclusión inversa sería injustificado. En el fondo, añadir marcas conserva los avances de un camino y sólo puede aumentar su premio. Así $\widetilde Q_\pi$ es creciente.

Para la lista regular, la región retirada tiene $\le C R_L$ filas por tiempo. De 15.43–51, $\log L_a\sim\kappa(\log L)^2$, luego $C R_L=o(L_a)$. Hay $O(a)$ filas finales y dos mitades. (Delgada), 13.45–53, se aplica uniformemente con $\epsilon=1/2$. Por asociación entre un evento creciente y otro decreciente,
$$
 \mathbb P(E_\pi,Q'_\pi)\le\mathbb P(E_\pi)\mathbb P(\widetilde Q_\pi).
$$
Se integra el primer factor por unicidad en 15.80. El segundo absorbe $w(Z)$, pues $\log w(Z)=O((\log h)^{400})$ y se puede pedir cualquier potencia de $\log a$. Las listas no regulares cuestan el error de 15.85. Se obtiene (Cerca). La asociación se aplicó antes de condicionar en el éxito de la elección.

## 2. La estimación difusiva, 16.14–68

En 11.16–42 se comparan los potenciales de $F=(0,t)$ y $R=(0,z)$ contra $(h_F-h_G-jt)^{p-1}$, $G=(0,0)$, $-D\le z<0$. Reutilizo de 11.29–33 únicamente el costo inicial, acotado uniformemente con $D,T$ de 11.18–19. La sustitución del promedio por $j$ cuesta a lo sumo
$$
 C D^{-1/2}\log^{3/2}(2+D)\,[Cp^2(1+t)]^{p-1}
$$
por 10.38–47, 08.51–55 y la compensación de 11.52–57. Es acotada para $p$ fijo. La cota de borde de 11.36–40 es $\le C_p(1+\|Y_t\|_p^{p-2})$ por Hölder y 07.88–92. En el borde $z$ pueden variar ambas coordenadas del test.

Para el potencial de $F$ sólo queda el par con $G$ antes de cero. Para $R$ hay los pares con $F,G$ antes de $z$. Al contar ambas orientaciones son a lo sumo seis áreas. En todos los casos el corte de contracción precede a las dos lecturas de $Y_t$. En particular el peso de 09.113–122 es aplicable para $p>2$ aunque $z$ tienda a cero. En cada orientación,
$$
 I_{ak}\le m_i^2\mathbf1_{\{X_a>0,\ d_k>d_a\}} .
$$
Por 15.173–186, con una tasa exponencial reducida, $\nu(B_i\ge l)\le Ce^{-dl}$ para $B_i=m_i+K_i$. El corte $B_i\le l$ implica los dos cortes de 09.116–120, aplicado al orden par $p+2$. La integral del peso a potencia $p$ cuesta $\le C l^3(\|Y_t\|_p+4l)^p$. En la capa $l-1<B_i\le l$, Hölder da entonces
$$
 C e^{-2d(l-1)/p} l^{3(1-2/p)}(\|Y_t\|_p+4l)^{p-2}.
$$
La suma da (Actividad) por 09.66–72. Con $p=2$ basta la masa de cada área. No se ha elegido un corte según el valor observado de $Y_t$ ni se ha supuesto independiente de la arista.

La compensación de 11.60 da el término $p\mathbb E[(f(t)-j)Y_t^{p-1}]$ y los de orden $k=2,\dots,p$, acotados por $\binom pk\|f(t)\|_p^k\|Y_t\|_p^{p-k}$. Así $(1+m_p)^{2/p}$ crece a razón acotada casi en todas partes y se integra desde $m_p(0)=0$. En 13.57–63 se toma $t=n/c$ con $c$ separado de cero. (Viaje) da la cota espacial a un extremo. El costo del máximo a escala $k$ en 11.79–83, con orden par $q\ge\max(4,p)$, es ahora $C_q\sqrt n\,2^{-k(1/2-1/q)}$. Esto da (Difusivo).

Con la cuarta norma ya obtenida, 12.55–86 admite $L=1$. La brecha de las secantes se extiende a $\min(\alpha,\beta)\ge1$ por compacidad y convexidad estricta de 06.198–204, absorbiendo el diámetro al cuadrado. Para $r_1=R(x)<R(y)=r_3$ y $r_2$ intermedio equidistante, $y-x\ge u_b-u_a\ge d(r_3-r_1)^2/4$. La cota inferior de varianza es 13.63–75. En 16.63–68 la estimación por celda y la suma de los dos tramos extremos y el tramo de nodos dan incrementos con norma ocho $\le C\sqrt{|x-y|}$. En un compacto fijo la serie diádica para el exponente $1/4$ cuesta $C\sum_{k\ge0}2^{-k/8}$ y el perfil se anula en cero. Se obtiene ajuste, sin identificar todavía la ley.

## 3. Extremo remoto, 17.22–42

Sea $D_*$ el diámetro de las filas terminales. Para una inserción de respuesta común, la invariancia por constantes reales deja el test igual en toda la capa. En el resto, si $A_i^a>0$, por integralidad $\sum_k|A_i^a-A_i^k|\ge1$. Truncando las amplitudes de los conos en $C_0\log(2+T)$ y usando 08.64–76 se obtiene
$$
 |K_{\mathcal P_a}(-T)-\mathbb E L_a\phi(h)|
 \le C\|\phi\|_\infty
 \left[\log(2+T)(1+T)^{-1/4}\sum_k|a-k|+o(1)\right].
$$
Para el resto basta que el fallo cueste $O(T^{-6})$, por Cauchy–Schwarz con $\|L_a\|_2=O(1+T)$. Se obtiene de 01.9 y 07.88–92 con la lista fija. El otro potencial queda acotado directamente por $\|\phi\|_\infty\mathbb E\sum_i|A_i^b-A_i^a|$.

La pareja de comparadores ordenados de 03.20–28 se muestrea a $-T$ independientemente del estado original y del futuro. Después se comparten los relojes. Denotando por $\mathcal G$ la información de esa pareja inicial y de la losa, 04_listas.9–18 da exactamente
$$
 \mathbb E[L_a\mid\mathcal G]=j.
$$
La lista de premios futuros es finita en su soporte y la entrada original sigue teniendo ley $\mu_r$ al condicionar. Esto es suficiente aunque el estado terminal original dependa del peso.

Para $\epsilon$ fijo pequeño, el hueco mínimo $\Delta$ de velocidades de los tres precios es positivo, uniformemente en el compacto por 06.198–204. Con $0<\delta<\Delta/5$, por 07.103–108 el origen a precio alto hacia $x$ menos el original hacia $x-1$ es $\le1-(\Delta-4\delta)T<0$ fuera de un fallo exponencial en $T^{1/3}$. El intercambio de 01.22 da $h_x^++h_{x-1}\le h_{x-1}^++h_x$, o $\eta_x\le\eta_x^+$. Cruzando el original hacia $x$ y el inferior hacia $x-1$ se obtiene $\eta_x^-\le\eta_x$. El fallo $A$ del encaje en todo el intervalo satisface $\mathbb E[L_a\mathbf1_A]\le C(1+T)\sqrt{\mathbb P(A)}=o_T(1)$.

La discrepancia $B$ entre comparadores en ese intervalo pertenece a $\mathcal G$ y por orden y medias tiene probabilidad $\le2D_*\epsilon$. Por ello $\mathbb E[L_a\mathbf1_B]=j\mathbb P(B)$. En $(A\cup B)^c$ el test coincide con el del inferior. Restando la identidad exacta para ese comparador se obtiene
$$
 |\mathbb E[(L_a-j)\phi(h)]|
 \le 2\|\phi\|_\infty
 \left(\mathbb E[L_a\mathbf1_A]+j\mathbb P(A)+2j\mathbb P(B)\right).
$$
Primero $T\to\infty$, luego $\epsilon\downarrow0$. No queda factor $D_*$ en la identidad límite. Aplicar Cauchy–Schwarz también en $B$ habría dejado un costo creciente en $T$.

## 4. Signos, restos y masa, 17.3–18 y 17.46–112

En 09.36–46 se resta el recorrido único del partido, con la coordenada de pago común. Para $a<k$, si $X_k>0$ y $d_a>0$, los accesos $i+1\to a$ e $i\to k$ se cruzan, de donde $R_a-L_a\le R_k-L_k$. Como $X_k>0$ fuerza $H_k=L_k$, se sigue $d_a\le d_k$. Por tanto cuando $d_k<d_a$ el área inversa se anula y en el resto la diferencia en la coordenada $k$ es no positiva. Para $k<a$ el signo es no negativo. Por 09.53–64 resulta, con $C$ partido y $A$ único,
$$
 \int(C_k-A_k)\,dz=\operatorname{sgn}(a-k)I_{ak}^{\circ},
 \qquad \int|C_k-A_k|\,dz=I_{ak}^{\circ}.
$$
Los extremos de ambos recorridos y todo el segmento de comparación quedan en $h+[0,m_i]^{\#\mathrm{lista}}$. El resto de primer orden se acota por $m_i\sum_{k\ne a}I_{ak}^{\circ}\sum_l\|\partial_{kl}\phi\|_\infty$. Por 15.173–186, $\int(1+m_i) I_{ak}^{\circ}\,d\lambda\le C$ por par. El argumento Lipschitz usa sólo las diferencias, sin pagar la propia coordenada. El corte escalar suave de 17.71 aporta una suma finita de productos de normas dividida por $M$ y desaparece para cada lista. La invariancia permite anclar en una fila terminal para integrar el crecimiento lineal por 07.88–92.

Para el segundo potencial escribo $x=X_a,\ y=X_b,\ s=d_b-d_a$. En $(-y,d_b)$ el indicador único es $\mathbf1_{\{z\le s-x\}}$ y el partido es $\mathbf1_{\{z\le-x\}}$ para $z<0$, $\mathbf1_{\{z\le s\}}$ para $z>0$. Al integrar partido menos único se obtiene
$$
 (y-x)^++s^+-(y-x+s)^+.
$$
Si $s<0$ se tiene $y=0$ por cruce y ambos indicadores se anulan. Si $s\ge0$ el resultado es $\min(s,(x-y)^+)$. Para $s=0$ o $x=0$ los indicadores coinciden. En otro caso la discrepancia tiene longitud $\le y+d_b\le 2m_i$. Se paga $2m_i^2\mathbf1_{\{X_a>0,d_b>d_a\}}\sum_kL_k$ al sustituir por $\phi(h)$ en esa región. En la región común se paga $\sum_{k\ne b}L_k I_{bk}^{\circ}$. Ambas cantidades tienen integral $\le C\sum_kL_k$ y (Flujo) en $b$ da (Unidad). Para el test no acotado, el argumento con $|\phi|\wedge M$ da primero integrabilidad bajo $B_{ab}\,d\lambda$.

**Prueba de esfuerzo.** Tomar filas de inserción $0,1$, destinos $1,2$, alturas previas en $-1,0,1,2$ iguales a $(1,0,0,0)$ y marcas futuras en filas $1,2,0,0,1$ en ese orden, sin otras en esas cuatro filas. Las alturas terminales de fondo, con inserción simple izquierda, simple derecha y doble izquierda–derecha son respectivamente $(4,2),(5,4),(4,3),(5,5)$. Así $x=y=s=1$, $d_a=0$. El indicador partido menos el único vale $-1$ en $(-1,0)$ y $+1$ en $(0,1)$. La longitud firmada $B_{ab}$ se anula y el costo absoluto sigue siendo positivo. Esto refuta un posible atajo por dominación con $B_{ab}$ y confirma la necesidad de usar el evento de (Contacto) en 17.98.

Finalmente la integral de $\min(X_a,X_b+z)$ sobre cada intervalo unitario es el promedio de sus extremos por integralidad. La corrección telescópica es $B_{ab}/2$, con signo positivo. El test uno da $\int B_{ab}=j$. Para $h_a-h_b-r(b-a)$ el borde de pago añade $+\mathbb E f_a^2/2$ y el producto de los signos en la otra fila es $(-1)(-1)=1$. Resulta (Mixta) con $M_n$ a la derecha.

## 5. Pesos funcionales y exteriores, 17.115–133

A horizonte finito se fija una sola ancla anterior a todas las unidades afectadas y se conservan los relojes exteriores completos. En $m_i+K_i\le l$ cada antecesora está a distancia $\le l$ de $i$ y la contracción de 09.98–104 deja intacto el estado en el corte. Las inserciones cambian cada altura posterior en a lo sumo $m_i$, por 09.19–24 y contracción en supremo. Incluso usando $2l$ como cota se obtiene tras reanclar y linealizar una distancia de perfiles $\le4l/\sqrt n$. Para el otro peso basta que $E_Q$ se lea fuera de la unión determinista de las vecindades especificadas para $Q$. Todas las alteraciones de los relojes quedan dentro de esa unión.

Antes de quitar los cortes se mayoran los pesos por $F(B_n^{r,\mathrm{llegada}})+4l\operatorname{Lip}(F)/\sqrt n$ o por $\mathbf1_{\cup_Q E_Q}$ evaluados **en la llegada**. Para cada segunda marca queda a lo sumo una primera posible, y el salto del máximo estricto de 09.77–93 cobra al menos $X_a$ niveles. El área cuesta $\le l X_a$. Los $2l+1$ niveles son comunes a todos los pares de marcas con los mismos dos destinos. Con el jacobiano y la densidad del hueco de 09.100–109 esto da $\mathrm e\,l(l+1)(2l+1)$ veces la esperanza ordinaria del mayorante. No se suma sobre las celdas una cota por celda. La cola cuesta $Ce^{-dl}$ por 15.173–186 al reducir $d$. Se retira el horizonte por monotonía. Ambas desigualdades son uniformes en los destinos.

## Inventario de archivos leídos

Fechas de modificación locales, 2026-12-14, UTC−03. Hash SHA-256 del archivo entero.

~~~text
18:43:33  93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9  01_modelo.md
18:43:54  cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03  03_equilibrio.md
18:50:29  8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812  04_listas.md
18:54:04  854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012  06_velocidad.md
18:56:41  2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854  07_encaje.md
19:01:49  9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359  08_umbral.md
19:04:10  e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb  09_intercambio.md
19:05:08  b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba  10_ruido.md
19:09:52  0f729054bc455110c8613ef7893c4c0394b6c72ec5e51ad4f34eb17ac961e081  11_momentos.md
19:12:29  e412e98c7777514d430e1542f05a4691df061e0d2649c51cc628879414a65566  12_secantes.md
19:23:27  26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69  13_bandas.md
19:27:32  32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31  14_testigos.md
19:32:24  83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676  15_aristas.md
19:30:53  035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149  16_difusivo.md
20:30:07  054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6  17_contactos.md
~~~
