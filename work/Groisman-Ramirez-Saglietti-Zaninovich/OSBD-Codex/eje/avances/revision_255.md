# Revisión adversarial de [255] · Rareza relativa uniforme

**Dictamen favorable desde los insumos citados.** Revisé [255](255_rareza_relativa_uniforme_para_gradientes_positivos.md), SHA-256 f770f6d51e20defccdbd0138c357187c8bf76107eb97369b7c56ee59fb743bba. No encontré una brecha en (2) ni en (4)–(6). El argumento conserva el mismo $A$ de (3) con la restricción adicional sobre precios. Las constantes son uniformes en $\lambda_0\in[0,1]$, $n,N$ y cada pendiente $\rho\le\rho_*$, fijados $d,\beta$ y el auxiliar. La dependencia en $A$ **sigue presente** y su cota uniforme queda abierta. En §5 de este informe doy una alternativa para la cobertura que utiliza sólo III.63 en la pendiente fija.

## 1. Candidato, ley y finitud previa

Para $u$ determinista no hay marcas en ese instante, casi seguramente, y se puede usar $h(u-)$ en (1). La afirmación análoga en la integral vale por Tonelli. Se parte del equilibrio ordinario sobre la recta, con las alturas sin centrar y un ancla común anterior a la losa que se esté comparando. El índice $i$ se fija antes de integrar. No se impone una ley vista desde un ganador o una bifurcación.

En $J_i$ la identidad exacta es
$$
 d_i(h(u))=\max\{F-P_i,G-Q_j\}-h_i(u)\ge0.
$$
La referencia de los dos términos es $h_i$. Si $D>0$, por [254, (4)](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269, $P_i,Q_j$ son finitos, $1+Q_j-Q_i\ge d_b>d_a\ge1+P_j-P_i$ y $d_b\le f_i$. Así, cuando existe el precio cruzado $P_j$, se obtiene incluso $P_j-P_i\le f_i-2$. La desigualdad de $J_i$ es automática si falta alguno de los dos accesos cruzados. Las cotas de $F,G$ de [254] dan respectivamente $f_i-1$ y $f_i+1-d_b\le f_i$ para los dos términos del déficit. Esto prueba (2). La parte algebraica de [254] vale para cualquier pendiente interior.

Por el recorrido ávido hacia atrás desde el primer destino hay $1+\operatorname{Pois}(-u)$ filas accesibles en ley. Elegir el siguiente retroceso en la primera oportunidad maximiza el alcance y toda fila intermedia admite quedarse allí. Por tanto el volumen esperado es $N+N^2/2$. Para cualquier selector $p_i(u)$ del futuro, al omitir las restricciones salvo el acceso al primer destino y condicionar en $\mathcal G_u$, la media del factor $\exp\sqrt{\eta^+_{p_i(u)}(u)}$ se acota por una constante. En efecto [216, §5](216_momentos_uniformes_del_equilibrio.md), 3cf4a1d695351cec, usa el orden y (LateralesExp) en un solo equilibrio auxiliar. Resulta
$$
 A\le B_*\le C(N+N^2/2)<\infty .
$$
La última cota sólo entra para legitimar la absorción. El supremo es de números, sin necesidad de elegir un optimizador medible. Para la integración se entiende medibilidad conjunta de las familias de ensayos y selectores en índice, tiempo y realización, como en la parte VI §2 de la fuente.

## 2. Retroceso unilateral y precios fijos

Sea $\mathcal H=\mathcal G_u\vee\mathcal F_{u-L}$. El número máximo de cobros con origen libre hacia $i$ en la losa se denotará $M$. Las primeras $m$ marcas vistas desde el extremo en cualquier trayectoria se describen por una de a lo sumo $2^m$ listas de filas, con tiempos estrictamente ordenados. La medida factorial, también con filas repetidas, da
$$
 \Pr(M\ge m\mid\mathcal H)\le (2L)^m/m!\le (2e/16)^m
 \quad(m\ge16L).
$$
Los relojes de la losa son independientes de $\mathcal H$. En una clase con cota $v$, cada origen posible es $i-s$ con $0\le s\le v$. La diferencia de alturas de entrada es $\sum_{r=0}^{s-1}\eta_{i-r}(u-L)\le vY$ con $Y$ de §2. Por ello $h_i(u)-h_i(u-L)\le v(1+Y)$. El máximo con la lista $b_{i,k}$ fija sólo puede aumentar. Para $Y=y$ entero, $C_i(z)$ en esa clase implica el candidato de entrada al umbral $z'=z+v(1+y)$, **con los precios del corte $u$**, pues también $P_j-P_i\le z\le z'$.

La condición ampliada junto a $Y=y$ es $\mathcal H$-medible. Para la intersección del ensayo con la clase inicial la cota condicional en $J_i$ es $\delta$. En las clases posteriores es $\min(\delta,C e^{-b v})\le C'\sqrt\delta e^{-b v/2}$. No se multiplican probabilidades de eventos de la misma losa. Una vez aplicada esta cota, se sustituye la entrada de $u-L$ por la de $u$ en la esperanza restante, por igualdad en ley de las diferencias e independencia del futuro original. En particular no se sustituye la lista de precios ni se desplaza el tiempo en la integral.

Para $Y=y$ se usa la mayoración por $e^{-\sqrt y}\sum_{r=0}^{v-1}\exp\sqrt{\eta^+_{i-r}}$, también válida con $y=0$. Los $v$ selectores son admisibles en $B_*$. Por tanto antes del factor condicional, sumando en $y$, la cota dividida por $w(z)$ es a lo sumo
$$
 v(1+v)^d e^{v^{2\beta}/2} B_*
 \sum_{y\ge0}(1+y)^d e^{-\sqrt y+(1+y)^{2\beta}/2}.
$$
Se usaron $(z')^\beta-z^\beta\le v^\beta(1+y)^\beta$, $\lambda_0\le1$ y $(1+z')/(1+z)\le(1+v)(1+y)$. La serie converge por $2\beta<1/2$. Se absorbe el prefactor polinómico en $C e^{C v^{2\beta}}$ para cada $\beta>0$ fijo. El costo inicial usa $v_0\le17L$ y los posteriores son sumables incluso sobre todos los enteros $v$ por el factor $e^{-b v/2}$. Esto demuestra (4) con $B_*$ para todo ensayo admisible.

## 3. Cobertura original del gradiente

Contrasté la [prueba reunida de densidad fija](../../avances/prueba_objetivo.md), 7aee037f6303ef62, §§22.2, 79.3, 83.1 y parte VI §§1–2, 4, con [A, §§3.1–3.2](../../notas/A/OSBD_integrabilidad_bulk.md), 0ee03802ef56c913, [B, §2](../../notas/B/OSBD_presion_cubica.md), 8501c429bd373fb1, y [F, §5](../../notas/F/OSBD_Bernstein_apertura.md), f9f0033dcfd40ca4. Se usan el [tomo III](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, caps. 55, 60, 63 y 102–103, y los dictámenes favorables de [equilibrio, §2](../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md), edcb723099e1a333, bajo (CU), y [forma](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a, en compactos interiores. La auditoría ulterior de la línea superior sigue en curso. Esta revisión verifica la descarga de las hipótesis en los enunciados empleados.

1. Los caps. 55 y 60 y [A] dan la ley ordinaria de densidad determinista de cada pendiente interior. La auxiliar $\rho_*=-G'(1/2)$ es fija y tiene margen interior. En el acoplamiento estacionario de [A] (Can), el orden de las densidades determina el de los gradientes. Se puede empezar cada horizonte con la **ley conjunta** invariante independiente de los relojes posteriores. Las leyes son consistentes y cada marginal con sus relojes tiene la ley requerida. El orden en un sitio y época fijos transfiere el evento positivo al auxiliar. No hace falta elegir un evento simultáneo para todas las pendientes.
2. Para [F] §5, además de (CU) se necesita (Pot). Basta $p=2$. La cota $\Delta_\theta(s)\le e^{\theta v(s)}-1-\theta v(s)\le C\theta^2$ en [B] §2 y §83.1 de la prueba reunida usa la suma de costos medios de un máximo finito y Jensen, con los equilibrios de [A]. Precede a la rareza relativa. El compacto alrededor de $\rho_*$ y sus ampliaciones se fijan una sola vez. Los caps. 102–103 dan (CU) allí. Con $p=2$ los exponentes de [F] y de §22 son $4$ en el costo de inclinación y $\xi=3/4$ en el desplazamiento. No se requiere la presión cúbica.
3. Para precisar (TestigoEstricto), sea $\varepsilon>0$ una inclinación fija suficientemente pequeña, $t=y$, $t_j=L_0^jt$, $\varepsilon_j=\theta^j\varepsilon$ con $L_0\theta^4\ge2$. Para $y$ grande se cumplen $1\le\kappa t_j\varepsilon_j/4$ y $t_j\varepsilon_j^4\ge2^j y\varepsilon^4$. En (OrdP) se encajan las diferencias de dos sitios vecinos de las rectas de pendientes $\rho_*\pm\varepsilon_j$ en los horizontes consecutivos. Los fallos leen únicamente relojes de duración $t_{j+1}$ y cuestan $C e^{-b 2^j y}$. Los cuatro fallos iniciales a tolerancia $t\varepsilon^2$ cuestan $C e^{-b y}$ por (ColPu).
4. En el cierre a nivel $J$, los óptimos de las dos rectas tienen desplazamientos a lados opuestos de $ct_J$, $c=1/2$, con margen $3\kappa t_J\varepsilon_J/4$ por [F] §5.3. Los óptimos ordinarios en los dos extremos quedan dentro de $\kappa t_J\varepsilon_J/4$ salvo probabilidad tendiente a cero. Para ver el ajuste de §22.2 basta la primera norma de (MedPu) para el puente característico, pagando la falta de acceso por el cono, y (ColPu) para las dos rectas de inclinación adicional $\pm t_J^{-1/4}$. Frente al centro, éstas dan penalización de orden $R\sqrt{t_J}$ a distancia $R t_J^{3/4}$ y costo $O_{\mathbb P}(\sqrt{t_J})$. En cada corona la oscilación de la entrada tiene primera norma $O(R^{2/3}\sqrt{t_J})$ por (EspP) y encadenamiento diádico con momento $q>3/2$. La suma de los errores $O(R^{-1/3})$ sobre radios diádicos se hace pequeña al iniciar lejos. Finalmente $\varepsilon_J t_J^{1/4}\to\infty$.
5. El cruce de la recta superior al destino derecho con el óptimo ordinario al izquierdo da una cota superior para la diferencia izquierda menos derecha del equilibrio. El cruce opuesto da la inferior. Por tanto, si no falló ningún ensayo de relojes, salvo el fallo terminal a nivel $J$ se tiene $|\eta^{\rho_*}-\rho_*|\le\varepsilon+2t\varepsilon^2$. El lado derecho es $\le y/2$ con la inclinación pequeña y $y$ grande. Hacer $J\to\infty$ en la ley ordinaria deja una inclusión salvo un nulo. Queda justificado el uso de la cobertura sin aplicar (4) a un evento que consulte el equilibrio en la entrada remota.

## 4. Cambio de ley, suma de duraciones y cierre

Para $\eta_{p_i(u)}^+(u-a)$ se prueba el gradiente entre $p_i(u)-1$ y $p_i(u)$ a la época $u-a$. Primero se toma la unión de nulos en la cobertura sobre todos los sitios enteros para $u$ fijo. Luego se usa Tonelli en $u$. La medida de candidatos a horizonte finito es absolutamente continua respecto de la ley ordinaria por conteo y Lebesgue. Queda así retirada la comparación terminal. En cada ensayo de nivel $j$ el sitio es fijo al condicionar en $\mathcal G_u\vee\mathcal F_{u-L}$ y los relojes usados están en $(u-L,u]$ al tomar $L=1+a+C L_0^{j+1} y$. El mismo costo probabilístico sirve por traslación. La elección por el futuro evita una unión cuantitativa sobre los posibles sitios. Una fila escogida por los relojes de la losa reciente o por el ganador del candidato requeriría otra justificación.

Escribiendo $\alpha=2\beta$, la contribución total en (4) con $B_*$ se acota, salvo $Cw(z)B_*$, por
$$
 e^{C(1+a)^\alpha}
 \sum_{j\ge0}\exp\{C' L_0^{\alpha(j+1)} y^\alpha-b_0 y\,2^j/2\}.
$$
Puesto que $L_0^\alpha<\sqrt2$ y $\alpha<1/2$, para $y$ grande el término positivo dentro de la suma es $\le b_0 y\,2^j/4$ a todos los niveles. La suma es $O(e^{-b y})$. Ahora se usa $a=0$ y un entero $y_0$ fijo grande. La contribución de $\eta^+>y_0$ al supremo auxiliar tiene coeficiente de $B_*$ a lo sumo $C\sum_{m>y_0}e^{\sqrt m-b(m-1)}<1/2$. Los restantes valores cuestan $e^{\sqrt{y_0}}A$. La finitud previa permite concluir $B_*\le2e^{\sqrt{y_0}}A$. Hasta aquí no se usó ninguna cota absoluta de $A$ uniforme en $N$.

El cono de dos puntas de [254] depende sólo de una unidad de relojes. Con $m=\lfloor y/10\rfloor$ para $y$ grande, la probabilidad condicional de cadena de largo $m$ es $\le2\cdot3^m/m!$. Sin tal cadena, el conteo se acota por el de un rectángulo fijo de media $\le2m+2$. Se usa la probabilidad de exceder $y$ en ese rectángulo, sin condicionar en ausencia de cadenas. Chernoff y (4) con $L=1$ prueban (6) tras reducir $b$.

Finalmente, en la clase $f_i+k_i=m$ y con $D>0$ vale $C_i(m)$ por (2) y $D\le m^2$ por [254, (5)]. Para $m$ grande se cumple $\eta_i^+>m/2-2$ o $k_i>m/2-1$. Por (5) y (6) el costo de la clase en la integral de $D$ sobre $[-N,0]$ es $\le C m^2 e^{-bm}w(m)A$, con $b$ reducido. La suma desde $m\ge L$ cuesta $\le C' e^{-b'L} A$ uniformemente en $\lambda_0$. Para retirar el horizonte por esta estimación hace falta todavía controlar el $A$ correspondiente. El lema no avala aplicar (4) a un fallo conocido sólo en probabilidad ordinaria sin la cota condicional pedida.

## 5. Alternativa de verificación usando sólo III.63 para los testigos

Este atajo no es necesario para validar el texto revisado. En el mismo tomo III, cap. 63 §§3–4, (LocalExp) y el párrafo de (GradExp) dan directamente la **inclusión** para $n=1$ por ensayos de relojes, a la pendiente fija $\rho_*$. Así se puede evitar el uso de (CU) en [255, §3]. Para $y$ grande, tomando $z'=y-C$ en esa fuente, $T=C_\delta(2+z')\asymp y$ con $\delta$ fijo, hay una prueba inicial de duración $T$ y costo $\le C e^{-b y}$. Las demás tienen, con $R_k=C_*^{(3/2)^k-1}$ y $C_*>1$ fijo,
$$
 \text{duración}\le T R_{k+1}=T C_*^{1/2}R_k^{3/2},
 \qquad
 \text{probabilidad}\le C e^{-b T R_k^{1/3}}.
$$
Importa que la duración sea la del nivel siguiente. La inclusión salvo un nulo es la de (EntreRectas) con el ajuste de tiempos de §4. En la fuente se obtiene por comparación con la recta redondeada, promediando el horizonte para un número fijo de niveles y sólo después enviando ese número a infinito.

A antigüedad $a$ se usa (4) con $B_*$ y $L=1+a+T R_{k+1}$. El costo positivo en el exponente es a lo sumo
$$
 C(1+a)^{2\beta}+C' T^{2\beta} R_k^{3\beta}.
$$
Si $0<\beta<1/9$, el segundo término se absorbe para todo $k$ en $b T R_k^{1/3}/4$ a $y$ grande. La serie de los restos exponenciales es $O(e^{-b'y})$ por el crecimiento al menos geométrico de $R_k$. Esto basta para repetir la absorción de §4 de este informe. No bastaría citar sólo los momentos exponenciales marginales de (GradExp). Lo que permite el uso ponderado es la cobertura por relojes con las duraciones anteriores.
