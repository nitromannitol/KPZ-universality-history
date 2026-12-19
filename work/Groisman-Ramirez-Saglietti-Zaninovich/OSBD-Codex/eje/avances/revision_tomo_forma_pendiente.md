# Lectura adversarial de la pendiente en el tomo II

**13 de diciembre de 2026. Dictamen favorable con dos precisiones de alcance.** Verifiqué la integración de [10]–[24], [115] y [116] en el [tomo II](manuscrito_forma.md), incluidas las dependencias de los teoremas introductorios. La prueba da la pendiente de A para toda pendiente de apoyo, la comparación conjunta de C para cada grado fijo menor que seis y el umbral espacial de [116, (5)]. Hay que conservar $K\to\infty$ en C y fijar antes del supremo la constante de las perturbaciones de [116, (1)]. Ambas condiciones están explícitas en [116, §2] para su aplicación principal. No encontré una pérdida de potencia ni una hipótesis circular que obligue a reducir los exponentes. Para la primera línea de A y para B tomé [137, (6)] como entrada y verifiqué el paso a los enunciados de la portada.

Reproduje **en memoria** la lectura y la composición de [consolidar_forma.py](consolidar_forma.py). Tanto el Markdown como el TeX coinciden con los archivos generados. Prefijos SHA-256 del Markdown, [edición](edicion_forma.py), [portada](portada_forma.md) y compilador, respectivamente, 6bc3994c3ed92cc5, 88499c310436d5f0, efb8f089d5e21d1d y c5cb3714ba3b1e00. Las líneas citadas son del Markdown. Contrasté las diferencias por capítulo con las auditorías de [reinserción](auditoria_pendiente_reinsercion.md), [duración](auditoria_pendiente_duracion.md) e [iteración](auditoria_pendiente_iteracion.md) y con la [revisión del campo](revision_116.md). El original actual de [16] tiene prefijo 5eb3dd2875be0b02, distinto del de la [revisión anterior](revision_16.md). Comprobé directamente los pasos pertinentes de la versión integrada, que ya explicita $u\le4\ell$ y $\ell^\rho\le M\le H_0$.

## 1. Dos cuantificadores que conviene escribir

**Teorema C, líneas 73–78.** Si el lector hereda las escalas de B, el enunciado es correcto. De forma autónoma, $K\le\ell^\nu$, $\nu<6$ fijo, admite $K$ acotado. La convergencia cualitativa fallaría. Con $K=1$, $\tau=2\ell$, $\sigma=\sqrt\ell$ y $z_t=(0,0;0,t)$ para $t=1/4,1/2$, las dos columnas extremas coinciden. El libre inclusivo es un solo conteo de media $\ell t$. Una vez centrado y normalizado converge a una normal de media $-2t$ y varianza $t$. El cociente de las varianzas límite es dos. Para el paisaje, [Vol, 58, §3] da $\mathcal L(z_t)\stackrel{\rm ley}=t^{1/3}\mathcal L(z_1)$, cuyo cociente sería $2^{2/3}$. Ya los dos marginales contradicen esa extensión.

Propongo comenzar C con «Sean $K,\ell\to\infty$, $T=K\ell$ y $K\le\ell^\nu$ para algún $\nu<6$ fijo. Con las coordenadas de B…». Los grados positivos menores que uno se cubren aumentando a uno. Para la tasa rige [87, §1] con $B_0$ fijo y
$$
 |\tau/w_K-1|+|\sigma/s_K-1|\le B_0\ell^{-1/2},
 \qquad w_K=2\ell K^{2/3},\quad s_K=\sqrt\ell K^{1/3}.
$$
Los equivalentes deterministas dan convergencia cualitativa. Conviene escribir también «para todo $0<a<6/7$» en la apertura de [116], donde «al exponente $6/7$» puede sugerir igualdad. El último párrafo de §2 y la tabla de la portada ya excluyen esa inferencia.

**[115, §4] y [116, §1].** En [116, (1)] se incluyen en el supremo las selecciones permitidas. Fijar $0\le B_0<\infty$ antes de las elecciones, exigir en cada punta de ambas observaciones un cambio de módulo $\le B_0\log(2+\ell)$ y permitir que la constante de (1) dependa de $B_0$. Ésta es exactamente la convención de [61, §1] y [87, §1]. El texto mantiene $O(\log(2+\ell))$ sin explicitar la constante común. Si se unieran todas las clases, en $m=1$, $x=y=0$ se podría dejar fija la visita y prolongar sólo el libre en $n\log(2+\ell)$ para todo entero fijo $n$. El supremo a $\ell$ fijo sería infinito casi seguramente. La misma convención debe regir para [115, (6)]. Los centros conservan la duración nominal.

## 2. Las dos transferencias de extremos

Las remisiones a «[02, §2] para (TRm)» llevan al uso canónico en el primer signo. La recursión que allí se detalla corresponde al segundo signo. La forma general está en [Cua, lema de transferencia](../notas/OSBD_tres_cuartos.md), líneas 330–363, y en el caso indicador de [08, §5]. El primer apartado de [02] sí cita [Cua]. No hay que imponer a [10]–[24] la hipótesis de (H) ni la altura $\ell^{1+\zeta}$ del caso particular (C). Esto importa para las hojas pequeñas de [15]. Sugiero explicitar en [02, §2] el siguiente alcance.

* Sea $M\ge\ell^c$, $c>0$ fijo. Todo el soporte de lectura, incluidas filas vecinas, deja márgenes $\ge\alpha M$, $\alpha>0$ fijo. El puntaje $W$ es no negativo, medible con los supremos que se usan, de tope polinómico y se lee en los relojes y la restricción canónica de ese soporte. Se mantiene la misma regla, incluidos centro y parámetros externos, en cada recorte. Para celdas deterministas de ancho $\le w_M$ y diferencia de centros $M\lambda+O_{\log}(w_M)$, $\lambda\asymp\ell$, se tiene
$$
 \mathbb E\sup_{x,y}W(\pi_{x,y})
       \le K_B\sup_{\text{vértices}}\mathbb EW(\pi_{x',y'})
           +O_A(\ell^{-A}).
$$
  Los vértices son de cajas deterministas de altura $M'\in[M/2,M]$ con márgenes $\ge\alpha M/2$ y duración $M'\lambda+O_{\log}(w_M)$. En [Cua] se usa $\ell$ en el centro. Usar $\lambda$ como escala y subdividir por factores acotados cubre el compacto.
* Con $d_0=\lceil\Lambda\rceil$, $h=\lfloor\alpha M/(8d_0)\rfloor$ y $\delta=\Lambda^{-B}$ se recorta a lo sumo $d_0$ veces. Por [08, (2)] el desvío de los centros se multiplica por $1-h/M'$ y se añade $O(w_M+K w_h)$. Los exponentes de los radios se fijan antes de $B$. Si el testigo encuentra flancos en los dos bordes, el orden da una esquina común, posiblemente mixta. Por herencia la canónica coincide en el soporte. Si falla un borde, al quitarlo el puntaje se conserva. Sólo se pide la existencia de tres óptimos disjuntos en marcas en ese borde, con entrada en la pieza y salida en la ventana determinista ampliada. El otro extremo queda en su celda completa. Se descarta la localización antes de multiplicar por la media del supremo residual en filas disjuntas.
* En el fallo se unen $O(\Lambda^{2/3}/\delta)$ piezas de **un solo extremo**. [07, (B3)] cuesta $K\delta^{9/8}$ más un fallo arbitrario, con potencia de $K$ independiente de $B$. Incluidas las cubiertas de salida, la contracción es $K\delta^{1/8}\le\Lambda^{-2}$ eligiendo $B$ grande. Los pares de vértices cuestan un polilogaritmo que sí puede depender de $B$. La recursión en primera media paga tanto el fondo tras $d_0$ pasos como los fallos con el tope polinómico. Así basta [07] en lugar del exponente histórico de [T].

En [10, (11)] se transfiere el módulo del puntaje local, con la visita de la fila ensayada explícita y el cero por falta de lectura diferenciado del tope por falta de injerto. En [13, (3)] se pasa el módulo de la suma con el mismo centro. En [14, (3)] las dos anclas dentro de $J$ encierran el corte y la segunda asegura la lectura de su último cruce. A extremos fijos [08, (4)] se usa con $h'\asymp d^{3/2}l$, $s_{h'}\asymp\sqrt d\,s_l$ y $(b+1)/s_{h'}\lesssim\ell^{-\chi/2+\eta/2}$. El $d=\ell^{-\eta}$ de esa prueba no reemplaza a $\delta$ en (B3). En [15], [21] y [23] los cruces del incremento o de la duración se determinan dentro de la ampliación, con convención local si faltan marcas. Los errores de lectura se pagan posteriormente en el evento simultáneo.

En [16, (8)] y [24, (6)] se usa **el segundo signo** de [02, (C)]. El testigo que visita $J$ puede optimizar sus bordes libres. El tramo entre encuentros retiene los cortes que delimitan $J$, con sus lados, visitas y duración. El déficit sólo puede disminuir tanto en el empalme como en el recorte. Para [24] se fija $\tau$ en todo el proceso, y $d(\tau)<0$, $V_J\ge0$ dan $(-T_J^\tau)_+\le Cq_M$. Esto cubre los cortes elegidos sin postular una ley condicional de los relojes tras elegirlos.

## 3. Qué se obtiene de las entradas incorporadas

**[06, (3)].** El centro llamado $v$ en [02], [06] y [10] es $v_2$ en la portada. La frase después de la caja de [06, (3)] incluye los dos signos para $D_{\rm total}$. Es la parte que necesitan [10, (D)] y [115, §2]. La restricción estricta $Y<8/3$ se usa antes, al demostrar [02, (U)] y [06, (4)]. La partición de [06, §3] permite luego toda altura polinómica, incluida la potencia $8/3$. Se pueden invertir tiempo y filas a la vez en el libre y las visitas completas, preservando los lados correspondientes. En puntas elegidas la afirmación gráfica se toma de [59, (4)], [61, (1)] y [115, §4]. El recorte editorial desde [06, §4] no elimina una dependencia de la pendiente.

**[11, §4].** La inserción en líneas 1866–1875 conserva la cuenta de [auditoría de duración, §2.2](auditoria_pendiente_duracion.md). Se usa [05, (N)] extendida a $\ell^{1+c}\le M\le C\ell^3$, con $J$ determinista, $|J|\ge M/2$ y márgenes proporcionales. Para evitar que «de aquí en más» de [11, §1] oculte el alcance, abriría §4 explicitando estos datos y la notación de [05]. [18, §5] requiere esta extensión del conteo, independientemente del cálculo de dos retardos de [11, §§2–3].

Con $q=M/\lambda$, $p=(1+\sqrt\lambda)^{-2}$ y $n_*\asymp M^{1/3}$, el cambio de remisión al argumento estacionario de [05, §4] se justifica por
$$
 n\sqrt\Lambda M^{-1/4}+n^2/M+nK M^{-1/3}
       =O(\sqrt{n\Lambda}+\Lambda),\qquad n\le M^{1/3}.
$$
El precio $Kp^2/M$ para $W_2$ sobre volumen $K\lambda M^{5/3}$ da $KqM^{-1/3}$. La brecha futura estrecha usa la repulsión cúbica de [113, (2)] contra el inverso cuadrático. Como $n_*p=O(1)$ se absorbe $p^3$ en $O(p^2/n)$. Las raíces de los gastos $Kq n/\ell$ suman $O_{\log}(\sqrt q)$ y $q M^{-1/3}/\sqrt q=M^{1/6}/\sqrt\lambda=O(1)$ incluye el extremo. La reposición del término lineal de [18, (1)] sólo cuesta ese último orden por [08, (2)]. No se pide una ganancia de potencia en la igualdad.

**[12], [13], [20], [21].** Las inserciones sobre el prefijo y la medibilidad son suficientes. El test puede leer el instante y el lado de su último corte, sin la rejilla futura. En [13] se fija una regla por tira y se hace la unión polinómica sobre reglas deterministas. El evento que justifica el truncamiento se paga fuera del test. Los retardos largos $m=\lfloor c_1kr\rfloor$ cumplen $r\ell^{\delta/2}\le m\le f/2$. La ilustración de [12, §6] con $m=\lceil\ell^2\rceil$ presupone $f\ge2m$. Para el cambio de tope de [13, §4] hay que fijar **antes del horizonte** el grado de la caja auxiliar. Con $r\asymp\ell^{3/2}$ basta la de $\lceil\ell^{120}\rceil$ y un retardo proporcional pequeño, pues $(r/M_0)^{1/3}\asymp\ell^{-39.5}$ y $n\lesssim\ell^{3/2}$. La prueba principal de [23] fija los topes y la precisión de [12, (3)] desde el inicio.

La portada, línea 121, atribuye a [18] y [20] la duración en el conteo y el costo. Conviene distinguir tres operaciones. [18] centra $N_J$ por $p|J|+p'(V_J-\lambda|J|)$ en media fija. [20] centra los costos individuales por $\kappa_D\mathbf1_{O_i}+\varphi_r$ contra tests de prefijo. [21] pasa a las tiras móviles y en (2) introduce $d(V_J-\lambda |J|)$ para los costos, con $d=\kappa p'$. Para [18] en el paso móvil se tiene $u\ge M'/2$ y $M'\le2\ell^6$. En la raíz $M_0=\lceil\ell^{120}\rceil$ se usa la cuenta separada de [21, §5] con $n_*\asymp M_0^{1/3}$ y la suma completa de recompensas de [18]. El gasto terminal y la corrección de duración por fila son $O_{\log}(\ell^{-41})$. El traslado con el indicador de [08, (6)] en $9\lceil\ell\rceil$ filas cuesta $C_\alpha\ell^{-1+\alpha}(\lceil\ell\rceil/M_0)^{1/3}$. La prueba de [20, (8)] proporciona para test uno la cota por fila $C_\alpha\ell^\alpha/(\ell s_m)$ a retardo proporcional pequeño. Es suficiente para [21, (3)]. No se aplica [18, (1)] ni [21, (2)] en altura $M_0$.

## 4. Las dos entradas de la iteración afín

**Por [15]–[16].** En A se usa $v_2$ y $q_h\ell^{-5/6}\le\sqrt{q_h}$ hasta $R_{8/3}$. Hasta $\ell^3$ se usa en [14] el error propio de [06] y [10], de cociente $\le C\ell^{\eta-1/3}$ frente a $s_h$. La suma de [16, (6)] cuesta $K\ell^{3\eta-7/6}q_M$. Sólo después de obtener A en cualquier ventana y con pérdida arbitraria se inicia B, incluso en la caja auxiliar de [15]. Allí el cociente de $e_h$ con $s_h$ es
$$
 1/s_h+h^{1/6}/\ell+h^{1/3}/\ell^{3/2},
$$
con margen a $Y<9/2$ fijo. Se aplica [14] hasta la altura ya alcanzada. En el arranque excepcional de [23] a $P=3$ el centro anterior es el propio $v_R$ por definición. Sus incrementos ordinarios usan [14, (7)] y el control de intervalos de [16]. En líneas 3315–3321 pondría «En el caso ordinario» antes de aplicar (A) al promedio de bloques. En la rama excepcional se omite **todo** ese cálculo de comparación y se obtiene (A) después, por [23, (3)]. La alusión de [16] al cuadro y la segunda fila puede sustituirse por «las dos etapas» y «la etapa B».

**Por [115, §2].** Se usan las definiciones de [15, (1), §2], la partición de §4 y el árbol equilibrado de [16, §2]. Se extienden las demostraciones de [23] y [24] a $P=8/3$, fuera del enunciado impreso. Para $h\le R$, $h\ell^{-11/6}/\sqrt{q_h}=\sqrt h\,\ell^{-4/3}\le1$. Se tiene $v_2'-d=O(\ell^{-5/2})$, $v_2''=O(\ell^{-3})$. Puede fijarse $Y=3$ en [22] y $H_*=R$. El $r$ diádico de [21] divide $R$. Los incrementos completos tienen padres de altura $\ge2r$, por lo que se permite $0<c_1<\delta$ en [22, (8)]. La hipótesis (D) llega a los padres, aunque la raíz de lectura tenga $9h$ filas. La línea 3172 remite al contraejemplo de tres filas de una revisión ausente. Sustituiría esa frase por la justificación del uso de la altura mínima en la absorción de tamaños pequeños de (8), o incluiría el ejemplo de [revisión 22, §1](revision_22.md).

Para [23, (2)] se cancela la parte lineal en la tira macroscópica de la raíz auxiliar, con costo medio por bloque $\le Kq_R M_0^{-1/3}$. En [23, (7)] el signo es
$$
 v_R=a_r+z_r/r-\sum_{h>r}z_h/h+e_R,\qquad \ell|e_R|\le\ell^{-22}.
$$
Se suman las correcciones de las hojas y se restan los incrementos de los cortes impuestos. A $u=nR\le\ell^6$ se tienen $q_u/s_u\le\sqrt{q_u}$ y $q_u\ell^{-22}\le\ell^{-17}$. La duración usada es la de la tira completa. La separación de (2) y (3) en la edición conserva sus etiquetas.

Para $Y=7/2$ se tiene $q_H/s_H\gtrsim\ell^{5/18}$ en padres $H\gtrsim R$, suficiente para el uno de [22, (7)], y $1+P/3-Y/2=5/36$. De ahí el exponente $3\eta-5/36<0$ en [24, (5)]. En los recortes de (6) la media se evalúa a la altura ya probada, incluso si baja de $R$. En la banda nueva $L=cH\ell^{-5\delta}\ge\ell^2$. Para (8) el exponente de $b'/s_L$ se acota por $\eta+8\delta+5\delta/3+Y/6-1<0$. En la amplificación se usan $\alpha+10\delta/3+\delta/2<\eta$ y $\delta/2>0$. Los topes dominan por inducción, pero las variables que se independizan por generación sólo usan filas disjuntas con redondeos fijos. Después de completar esta etapa en todo compacto y grado, se puede arrancar en $P_0=3$ con (A) ordinaria. $P_i=6-3(5/6)^i$ da un número finito de etapas para cada objetivo $Y<6$. No se deduce uniformidad al aproximarse a seis.

## 5. Del centro auxiliar a los teoremas

Para $m=\lfloor\ell^{6-\delta}\rfloor$, $0<\delta<1$, se integra [115, (1)] a puntas deterministas con piso cero en las visitas. Se pagan los fallos por momentos del total de marcas. Por fila $B_m/m\asymp\ell^{-7/2+\delta/2}$, y [67, (1)] con [72, (1)] cuesta $O_\alpha(\ell^{-4+2\delta/3+\alpha})$. Se obtiene [115, (3)] uniformemente por uniformidad de las medias puntuales. Para $\mu=\lambda+\ell^{-1}$, $x=\ell^{-2}$, dividir (4) por $\ell|\mu-\lambda|$ cuesta $O_\epsilon(\ell^{-5/2+\epsilon})$. El error de reemplazar el cociente incremental por $\beta-b_\lambda$ es $O_\alpha(\ell^{-3+\alpha})$ por [64, (2)] con $H=3$ y [72]. El signo es $b_\lambda=\beta-\kappa p'(\lambda)+O_\epsilon(\ell^{-5/2+\epsilon})$. Se usa concavidad para integrar la cota de pendiente casi en todas partes. No se deriva el resto de la expansión del valor.

Para $h\le m$, $h\ell^{-7/2+\delta/2}\le\sqrt{q_h}$ y $B_h\le C s_h$. Para $h>m$ se aplican simultáneamente [74, (3)] a las dos leyes puras y $s_h/B_h\le C\ell^{\delta/6}$. Así se obtiene el mínimo de [115, (6)]. [61, (1)] se usa para cambiar las puntas en las visitas y el reinicio por encierro entre cajas. Se recupera el libre por la comparación en la caja desplazada. En [116, (1)] el resto de tangente es $\lesssim_\epsilon\ell^\epsilon(m^{1/3}/\ell+m^{2/3}/\ell^{3/2})$ hasta $\ell^6$, y después $\lesssim s_m$ por [64, (2)] con $H=\nu+1$. El supremo sobre los mismos perfiles de prueba en las dos leyes se acota antes de la selección. Los momentos requieren el piso cero. Para los crudos sólo queda la afirmación simultánea fuera de un fallo de potencia arbitraria.

En [116, §2] se usan las **definiciones** de [106], sin su restricción inicial sobre $K^{2/3}\ell^{-3/2}$. Para $M=j-i$ o $M=j-i+1$, $N=K(t-s)$, $\Delta=V-M\ell$, el cambio en la segunda convención entre la recta en $M$ y la recta en $N$ es
$$
 (M-N)\left[v(\ell)-\ell(\beta-b_\ell)\right]=O(\ell^{-1}).
$$
Con $R=K^\eta$, $\eta<1/12$, $\nu(1+\eta)<6$ y $|\Delta|\le C\ell RK^{2/3}$, el error normalizado está acotado por
$$
 C_\epsilon R^3\ell^\epsilon
      \left(\ell^{-1/2}K^{-1/3}+K^{1/6}/\ell\right).
$$
Tras elegir $\epsilon<\min(1/4,(1-\nu/6)/2)$ se puede pedir $7\eta<\min(1/3,(1-\epsilon)/\nu-1/6)$, $\eta$ menor que el exponente de [87] y $A>100\nu\eta$. Se obtiene (3) en los mismos relojes con el único paisaje de [87]. El umbral de la pendiente libre tiene signo positivo y coeficiente $2\kappa$ porque se agrega $(b_\ell-\beta)\tau(y-x)/\sigma$. La necesidad de $\xi\to0$ en (5) concierne al campo completo, usando una caja con $x\ne y$.

Por último, al insertar [137, (6)] y la pendiente en [59], el cambio normalizado del centro de B en compactos es
$$
 O_\epsilon(K^{2/3}\ell^{-5/2+\epsilon}+K^{1/3}\ell^{-3/2}),
$$
y en una altura queda el primer término con $k$ columnas. Ambos se anulan para $\nu<15/4$ fijo. Los supremos se reducen a los perfiles extremos. La interpolación y la completación de los sucesos simultáneos son las de [58]–[59]. Los desplazamientos de la tabla tienen los signos $-\kappa$, $+b_P$, $+2\kappa$ con los cocientes allí escritos. Las potencias $9/13,3/4,15/19,9/11,6/7$ corresponden a grados en $\ell$ iguales a $9/4,3,15/4,9/2,6$. Los capítulos usados de [Vol](manuscrito_eje.md) están presentes. No se requieren [17], [19] ni una identificación previa del centro de [15] con la forma física.
