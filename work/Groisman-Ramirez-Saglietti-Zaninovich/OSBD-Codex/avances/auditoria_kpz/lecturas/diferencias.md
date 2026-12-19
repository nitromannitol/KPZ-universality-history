# Segunda lectura de las diferencias de orden alto

**Dictamen del 14 de diciembre de 2026, Santiago de Chile.** Verifico las dos implicaciones para $p>1$ de [N159](../alternativas/diferencias.md), líneas 7–127, y la simplificación bajo (CU) de las líneas 129–131 para $p>3$. No encuentro una brecha sustantiva. En la línea 127 conviene identificar el límite de las diferencias ordinarias antes de pegar compactos, pues los coeficientes auxiliares pueden cambiar. Bajo (CU) se puede incluso usar el cociente ordinario para $p>2$ con un rango de módulos menor que el de la prueba de orden alto.

Concedo las premisas de N157, línea 7, con la sustitución de las estimaciones geométricas indicada en N159, línea 24, para la ruta bajo (CU). Sólo necesito $v\in C^1$, $c=v'(r)\in(0,1)$ estrictamente creciente, las leyes de equilibrio de densidad determinista y sus cotas previas a la curvatura, $\chi$ continua positiva y (Una-tasa). N145, líneas 4–10, da para OSBD una tasa que implica la hipótesis para cada $p$ fijo. Aquí examino la implicación para **un solo** $p$ y no revalido los lemas anteriores. No uso (Tangente), la conclusión de N151 ni un límite de campos.

## 1. Qué controla los dos recortes

En N159, líneas 7–53, fijo un intervalo compacto ampliado dentro de $I$ que contenga el compacto de trabajo en su interior. Los precios, escalas y sitios son deterministas y pueden variar. Trabajo a tiempo fijo, en equilibrio ordinario anclado en cero, con gradientes $\eta_i=h_{i-1}-h_i$ y futuro independiente. Las cotas son uniformes sobre los parámetros, sin exigir un evento simultáneo en todas las pendientes.

Pongo $B=\sqrt n$, $H=1/B$, $r_z=r+Hz$, $c_z=v'(r_z)$, $t=n/U_H$, $j=\lfloor ct\rfloor$ y $i_z=j-\lfloor c_z t\rfloor$. Uso $j$ para dejar $m$ libre para el orden de interpolación. Con $A_i=[H_{0,t}(i,j)+r(j-i)-tv(r)]/B$ y el perfil de N055,
$$
 X(z)=\max_i\{A_i+B_n^{r_z}(i/n)-zi/n\},\qquad
 \mathbb E X(z)=Q(z)+z(ct-j)/n.
$$
En efecto al multiplicar por $B$ se cancelan $-ri+r_z i-Hzi$ y la altura final media es $tv(r_z)-r_zj$. El término de redondeo es afín y hasta desaparece en las diferencias. Se conserva $-\infty$ sin acceso en la maximización. Hacia $j$ siempre es posible partir de $j$ en el máximo libre.

* Si $U_H=w_H(r)$, se tiene $|i_z|\le n+1$, $0\le Q(z)\le1$ y $B_t(r_z)\asymp B$ por N068, líneas 31–45. Las líneas 47–52 controlan el tránsito desde $i_z$ y todos los orígenes óptimos hacia $j$.
* Si $U_H=H$, (CU) da $|i_z|\le Cn+1$ y $0\le Q(z)\le C$. A tiempo $t=n^{3/2}$ se usan las estimaciones de N001, líneas 5–14 y 83–95. En la versión por conversión N161 o N162, líneas 5–35, sólo se toma la comparabilidad de las unidades, omitiendo la equivalencia que involucra $v''$. Esa conversión sí cita el reloj anterior. La ruta directa bajo (CU) prescinde de él.

Una comprobación más corta cubre ambas rutas. Tomo $B'=A B$ con $A\ge1$ fijo grande y aplico N063, líneas 100–109, **centrado en $r_z$**, con paso $1/B'$. En la primera ruta $w_{1/B'}(r_z)\le w_{2H}(r)\le C w_H(r)$ por N068, líneas 5–11. En la segunda $w_{1/B'}(r_z)\le 2C H/A$ por (CU). Así $t w_{1/B'}(r_z)\le (B')^2$ en las dos rutas. Se respeta la restricción de un cuarto del paso en N063 porque la pendiente de consulta coincide con su centro. El tránsito tiene norma $O_q(B)$ y la desviación de todos los orígenes a escala $n$ tiene cola de cualquier potencia. De este modo, bajo (CU) bastan (Escala-propia) y (Difusivo), sin duplicación.

En cualquiera de estas deducciones agrego al tránsito la diferencia inicial centrada entre $i_z$ y cero, de norma $\le C_q\sqrt{|i_z|}$ por N055. Resulta $\|X(z)\|_q\le C_q$. Si el máximo se restringe a $|i|\le nL$ y se añade la opción $-L$, el error está acotado por $|X(z)|+L$ sobre la unión del fallo de confinamiento y $\{X(z)<-L\}$, y vale cero fuera. La unión cuesta $\le C_a L^{-a}$ para cada orden $a$. Cauchy–Schwarz con $a>2q+2$ da costo medio $\le C_q L^{-q}$.

**Prueba de alcance para ventanas crecientes.** N076 y (Puente-E) controlan $H^+$ a radio fijo $D$ con constantes dependientes de $D$. La línea 46 de N159 sólo requiere finitud para cada $n,L$. Basta incluso (Palabras) de N017, líneas 9–15, para dominar la parte positiva del máximo en una ventana finita, y la opción $-L$ para su parte negativa. Una cota de momentos ordinarios del premio crudo en presencia de inaccesibilidad sería falsa. No entra ningún $C_{L,q}$ de puentes en (Aprox).

## 2. Comparación de leyes y derivadas

Por orden de los gradientes con medias $r,s$, la primera norma de la diferencia de los dos $h_0-h_n$ es exactamente $n|r-s|$. Tras centrar y dividir por $\sqrt n$ cuesta a lo sumo $2\sqrt n|r-s|$. El coseno de la evaluación en uno es admisible en la convención de N145, línea 4. Se obtiene
$$
 |e^{-\chi(r)/2}-e^{-\chi(s)/2}|
 \le 2C(\log(2+n))^{-p}+2\sqrt n|r-s|.
$$
Con $n=\lceil |r-s|^{-1}\rceil$ para precios próximos distintos se deduce el módulo de N159, líneas 40–44, pues la inversa es Lipschitz en el intervalo imagen compacto. El piso de $\chi$ permite pasar al de $\sqrt\chi$.

Para $F$ y $f$ de N149, líneas 44–50, el test condicional
$$
 F(\sqrt L\,U(\cdot/L)-z\,\mathrm{id})-F(-z\,\mathrm{id})
$$
tiene norma en valor absoluto $\le\sqrt L\|U\|_\infty$ y constante Lipschitz $\le\sqrt L$. Los momentos de orden $a$ de $\|U\|_\infty$ son uniformes por (Difusivo) y traslación para ambas mitades del intervalo, o por la ley browniana. El corte a $\pm L^2$ cuesta $\le C_a L^{2-3a/2}$ por ley. Como $nL$ es entero la dilatación del perfil es exacta. Dada la losa, el test cortado dividido por $L^2$ es admisible para (Una-tasa) a tamaño $nL$ en $[-1,1]$. El cambio de coeficiente cuesta $\le C\sqrt L(\log n)^{-p}$ por el módulo anterior. Así
$$
 \eta=\sup_{|z|\le1}|Q(z)-f(z)|
 \le C_q L^{-q}+C L^2(\log n)^{-p}+n^{-1}.
$$
Aquí $f$ **no** varía con el precio inclinado en el coeficiente gaussiano. Cambiar éste antes de derivar es indispensable.

Verifico N159, líneas 55–61. Para $Z=\sqrt{\chi(r)}\mathcal B$, $N=[Z(L)-Z(-L)]/(2L)$, $V=2L/\chi(r)$, se cumple $\operatorname{Cov}(Z(y),N)=y/V$ también para $y<0$. El proceso $Z-yN$ es independiente de $N$ y la losa es independiente de ambos. El promedio del máximo residual es convexo y $L$-Lipschitz, incluso si falta todo acceso en la ventana. Su segunda derivada como medida $\mu$ es positiva y tiene masa $\le2L$. Por convolución,
$$
 f^{(k+2)}(z)=\int G_V^{(k)}(z-u)\,\mu(du),\quad
 G_V^{(k)}(x)=V^{k/2}P_k(\sqrt V x)G_V(x),
$$
donde $G_V$ es la densidad de precisión $V$ y $P_{k+1}=P'_k-xP_k$ con $P_0=1$. Cada derivada es acotada a $L$ fijo, lo que permite integrar y derivar. En $|u|\le L$, $|z|\le L^{-2}$, el factor es $O_k(L^{k/2}L^{3k/2})$ y la razón con $G_V(-u)$ tiene logaritmo $V(zu-z^2/2)$ acotado. En $|u|>L$ con $L\ge2$, $|z-u|\ge |u|/2$ y queda una exponencial $\exp(-d_kL^3)$ aun tras absorber el polinomio y la masa total. Integrar la primera región contra la medida no negativa prueba, con $D=f''(0)\ge0$,
$$
 \sup_{|z|\le L^{-2}}|f^{(k+2)}(z)|
 \le C_k L^{2k}D+C_k e^{-d_kL^3}.
$$
No se divide todavía por $D$. Una medida concentrada muy lejos de cero podría dar un $D$ arbitrariamente pequeño.

## 3. Piso, signos y parámetros extremos

Para las líneas 26–36 y 64–87 de N159,
$$
 D_z^2 Q(0)=\frac{\int_0^{Hz}w_s(r)\,ds}{H U_H z^2}.
$$
En la primera ruta se integra sólo en $[Hz/2,Hz]$ y se usa $w_s(r)\ge c(s/H)^\beta w_H(r)$. En la segunda se integra $2\kappa s\le w_s(r)\le 2C s$. Esto da el piso $d z^{\beta-1}$, con $\beta=1$ en la segunda ruta, sin Taylor de $v$.

Para todo $\Delta=p-1-\rho>0$ una elección es $e=\Delta/[8(\beta+2)]$, $b=4e$, $q e>1+\rho+(\beta+1)b$ y $2m(b-2e)>1+\rho$. Los órdenes $q,m$ pueden ser enormes si $\beta$ es grande o $\Delta$ pequeño, pero son fijos antes de enviar $h$ a cero. Con $\ell=\log(1/h)$ y los redondeos de la línea 70, $\log n=2\ell-2b\log\ell+o(1)$, $z_0\asymp \ell^{-b}$, $L\asymp\ell^e$. Entonces $m z_0 L^2\to0$ y
$$
 \frac{\eta}{z_0^{\beta+1}}\le
 C_q\ell^{-qe+(\beta+1)b}
 +C\ell^{-p+2e+(\beta+1)b}
 +O(e^{-2\ell}\ell^{(\beta+3)b})
 \le C\ell^{-1-\rho}.
$$
La cola gaussiana dividida por cualquier potencia fija de $z_0$ es menor que toda potencia inversa de $\ell$.

La fórmula triangular y el caso $k=1$ dan por **ambos** lados
$$
 |D_{z_0}^2Q(0)-D|
 \le 4\eta/z_0^2+C z_0 L^2 D+C e^{-dL^3}.
$$
Los términos aditivos son $o(z_0^{\beta-1})$. El piso obliga a $D\ge c z_0^{\beta-1}$ y sólo entonces se obtiene $D_{z_0}^2Q(0)/D\to1$. No se suma este último error.

La positividad para las líneas 89–117 merece una prueba aparte. Por ejemplo con $m=2$ los coeficientes son $4/3,-1/3$. Para un paso fijo pequeño $a$, integro dos veces $g''=1+16\mathbf 1_{\{a<|x|<2a\}}$ casi en todas partes, con $g'(0)=1/2$. En un intervalo pequeño que contiene $[-2a,2a]$ satisface (CU) y $0<g'<1$. Sin embargo $D_a^2g(0)=1$, $D_{2a}^2g(0)=5$ y $\mathcal D_a g(0)=-1/3$. La convexidad y (CU) solas no autorizan tomar el logaritmo del operador con signos.

En N159 los pesos son las evaluaciones en cero de las bases de Lagrange en $1^2,\ldots,m^2$. Así conservan la constante y anulan las potencias $j^{2i}$ para $1\le i<m$. Los dos Taylor de $f$ hasta grado $2m+1$ en $\pm jz$ eliminan los términos impares y dejan, tras dividir por $(jz)^2$, un resto acotado por $2(jz)^{2m}\sup|f^{(2m+2)}|/(2m+2)!$. El costo de reemplazar $f$ por $Q$ es $\le16\eta z_0^{-2}\sum_j |a_j|/j^2$ si $z\in[z_0/2,z_0]$. Resulta
$$
 \left|\frac{\mathcal D_z Q(0)}{D}-1\right|
 \le C_m\left[(z_0L^2)^{2m}
 +\frac{e^{-d_mL^3}}{z_0^{\beta-1}}+\frac{\eta}{z_0^{\beta+1}}\right]
 \le C_m'\ell^{-1-\rho}.
$$
Esto descarta el fallo de signo. El **mismo** $D$ y el factor positivo $H/U_H$ se cancelan en la razón entre los pasos $s=Hz$ y $h=Hz_0$. El logaritmo está justificado y vale (Suma). No se necesita $w_H\asymp H$ en la primera ruta.

## 4. Pegado y recuperación clásica

Para las líneas 120–127 de N159, a $m$ fijo se parte de un $h_0$ pequeño uniforme en el compacto. La continuidad y el piso estricto de $\mathcal D_{h_0}v$ acotan su logaritmo. La cola diádica $\sum_{j\ge0}(\ell+j\log2)^{-1-\rho}$ es $O_\rho(\ell^{-\rho})$ y un paso intermedio cuesta una comparación más. Se obtiene $\mathcal D_h v\to\lambda_K$ con ese error absoluto y $0<\inf_K\lambda_K\le\sup_K\lambda_K<\infty$. Por la comparación ordinaria y la de signos en $z_0$, $D_h^2v/\mathcal D_hv\to1$ uniformemente.

**Precisión de orden en la línea 127.** Si cambian $m,\beta,\rho$ entre compactos, la unicidad del límite de una misma familia se aplica ahora a $D_h^2v$, antes de pegar las $\lambda_K$. Así no se invoca unicidad entre familias de operadores diferentes. En $[x,y]\Subset I$ con $a=(y-x)/N$,
$$
 a\sum_{i=1}^{N-1}D_a^2v(x+ia)=
 \frac{v(y)-v(y-a)}a-\frac{v(x+a)-v(x)}a.
$$
Se obtiene $\int_x^y\lambda=v'(y)-v'(x)$ y por continuidad $v''=\lambda$. Sólo después se acota $\operatorname{Lip}(\mathcal D_a v)\le (2\sup|v''|/a)\sum_j |a_j|/j$ en una ampliación. Con $a=\sqrt{|r-s|}$ se recupera el módulo $O((\log(1/|r-s|))^{-\rho})$. El promedio triangular de $v''$ entrega el mismo error para $D_h^2 v$. Una mera equivalencia $1+o(1)$ de los cocientes no habría transferido la tasa por sí sola.

## 5. Versión sin signos bajo (CU)

En N159, línea 131, con $\delta=p-3-3\rho>0$ sirven $e=\delta/16$ y $b=1+\rho+3e$. Entonces $b-2e>1+\rho$ y $2b+2e<p-1-\rho$. La cota triangular bilateral anterior y $D_{z_0}^2Q(0)\le C$ dan $D\le C'$ al absorber el término $CL^2 z_0D$. También $\sup|G_V'|\le C V$ y $\mu(\mathbb R)\le2L$ dan $\sup|f'''|\le CL^2$ sin cota relativa. En toda la octava el error absoluto es $\le C(z_0L^2+\eta/z_0^2)=O(\ell^{-1-\rho})$. Como $D_z^2Q(0)\ge\kappa$, las comparaciones de logaritmos se siguen directamente. La suma y recuperación anteriores valen con $m=1$.

**Mejora opcional, deducción de esta lectura.** Bajo (CU) basta $p>2$ para la prueba sin signos con $0<\rho<(p-2)/2$. La simetría del promedio triangular elimina $u f'''(0)$ y $\sup|f^{(4)}|\le 2L\sup|G_V''|\le C L^{5/2}$. Así el error absoluto se acota por $C(z_0^2L^{5/2}+\eta/z_0^2)$. Tomando $0<e<\min((p-2-2\rho)/6,(1+\rho)/8)$ y $b=(1+\rho)/2+2e$, se verifican $2b-5e/2>1+\rho$ y $2b+2e<p-1-\rho$. Se repite la suma. Esta mejora sólo simplifica la prueba en ese rango. Con signos sigue valiendo todo $0<\rho<p-1$. El caso $p=1$ queda fuera de la suma y esta revisión no prueba que el umbral sea necesario.

## Versiones cotejadas

Fechas locales de modificación en Santiago, UTC−03. SHA-256 comprobados sobre los archivos. N161 conserva N153. N154 y N163 se consultaron para contraste tras el cálculo independiente.

| Fuente | Líneas | Fecha local | SHA-256 |
|---|---|---|---|
| [N159](../alternativas/diferencias.md) | 7–131 | 2026-12-14 22:53:32 | `0e2cf3863722d73e46e4e0f5b8e8109c6f0feeac9de9f8a5a12cead7c90b46a5` |
| [N157](../alternativas/tangentes.md) | 5–7 | 2026-12-14 22:48:11 | `02e70f1ce944234f57d3c9cc9d8e4b8680e1e4f466330815b85cc0aa8f3916a6` |
| [N017](../prueba/01_modelo.md) | 5–22 | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N019](../prueba/03_equilibrio.md) | 18–28, 67 | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [N030](../prueba/06_velocidad.md) | 198–204 | 2026-12-14 18:54:04 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| [N055](../prueba/16_difusivo.md) | 3–10, 63–68 | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| [N062](../prueba/18_franja.md) | 3–12 | 2026-12-14 20:38:10 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| [N063](../prueba/19_replicas.md) | 16–26, 100–111 | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| [N068](../prueba/22_escalas.md) | 5–11, 31–52 | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| [N076](../prueba/23_puentes.md) | 3–11, 53–60 | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| [N001](../prueba/60_compacidad.md) | 5–14, 83–102 | 2026-12-14 18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| [N161](../revisadas/61_conversion_v1.md) | 5–48 | 2026-12-14 22:43:00 | `4684655f3f909ca6b6975b82ab93f6e4f606a46027a06a36a53a83421027118b` |
| [N162](../prueba/61_conversion.md) | 5–48 | 2026-12-14 22:54:47 | `201a2293abf4770ad9d0363587559c0fbbb691a92b95603c72eda5e267870d47` |
| [N145](../prueba/53_browniano.md) | 4–10, 24 | 2026-12-14 22:30:50 | `b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47` |
| [N149](../prueba/54_curvatura.md) | 7–35, 44–72, 78–109 | 2026-12-14 22:34:49 | `0b4bcebb8463b280fb5f0c2c672e8ba449d8e81abb858033cfffd61bc5e3a5e7` |
| [N151](../prueba/55_cocientes.md) | 4–11, 43–60, 74–77 | 2026-12-14 22:39:09 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| [N154](../lecturas/cocientes.md) | 3–25 | 2026-12-14 22:43:34 | `6a88110b15df7128bee47f65a28805ede52518ea41268025c69c9bedf1ac9205` |
| [N163](../lecturas/tangentes.md) | 3–33 | 2026-12-14 22:54:04 | `e6b1b2a3eb34dbf3a05f15de39ab8a29ded4b8ec7f0face93edfb31a3114fc29` |
