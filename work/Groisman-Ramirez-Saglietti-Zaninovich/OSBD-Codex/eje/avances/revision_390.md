# Revisión adversarial independiente de [390] · Soporte en las ventanas aceptadas

**15 de diciembre de 2026. Dictamen favorable.** Revisé [390](390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md), SHA-256 13287c3256d100cb74c93e20bd5ac7a4625126259ed9d7aea3ff923e600ec63b. Considero justificadas (1)–(3), incluida la sustitución en [372, (4)] con sus hipótesis. No encontré una brecha que requiera corregir el texto. La ganancia viene de acotar dos veces **la misma masa en el ambiente original**, incluso con el retorno. El resto en (1) es aditivo para soportes arbitrariamente pequeños.

Cotejé [371](371_brecha_de_la_duplicacion_y_retorno_en_la_omision.md) 2471b4892a7121b6 y [372](372_el_soporte_en_el_costo_individual_de_visita.md) 0963c1ccd68ea2c2 con sus [dictámenes de 371](revision_371.md) 0b2b7397077d6678 y [de 372](revision_372.md) 3a576149a1a2449c. Los números abreviados son prefijos de SHA-256. La versión examinada de [372, §3] incluye la corrección de la última subida futura.

## 1. Uniformidad de la escala

La ley de partida es la ordinaria de una raíz determinista de $M$ filas de Poisson independientes, con duración $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le\ell^{P_0}$ de grado fijo y márgenes proporcionales de la fila $i$. El soporte de $Y$ sólo usa los relojes hasta $l$ y desde $g$ inclusive. La desigualdad es uniforme para cada test exterior fijado y para los índices permitidos. No es una estimación condicional dada una realización particular de los exteriores.

Con $m=\lfloor r/4\rfloor$ se tiene $m\ge\ell^{c_1/2}$ para $\ell$ grande, $m/M\le\ell^{-c}$ y $l\le i-1-m$, $g\ge i+1+m$. Se pueden disminuir las potencias fijas inferiores en [371] y [130, §1] 89ff194cf1a01285. Por ejemplo sirve un margen menor que $\min(c_1/2,\rho/2,c/2)$. Para los radios temporales resulta
$$
 \ell^{2\rho}\le H\le s_m^2\ell^{-2\rho}\le\ell^{5/3-2\rho},
 \qquad H/s_M^2\le\ell^{-2\rho-2c/3}.
$$
La razón de las raíces extremas es $s_m\ell^{-2\rho}\to\infty$ y está acotada por una potencia fija. Se llega al extremo superior en $O_\rho(1)$ pasos, acortando el último. La escala mínima asegura $H/K\ge\ell^\rho$ para todo polilogaritmo fijo $K$ y $\ell$ grande.

En particular, para $r\le\ell^{1/4}$ la demostración reutiliza la inversión y la selección de [372], sin usar el tamaño de $r$ supuesto en la segunda parte de [372, §1]. El módulo alrededor del máximo privado opera en las alturas de las dos caras, comparables con $M$. En [04, §§2–3] b0f035d3abbd6ccc y [134, §1] ea0e4100e2c76963 la inversión admite las últimas $m$ filas en cada orientación. [03, §3] b8acf0e67e56bfe0 admite todo el rango anterior de $H$. El estado $I(H)\le K\min(D,\sqrt H)$ se obtiene de [04, (T)] y es importante al superar $H=\ell$. Los polilogaritmos de separación pueden elegirse después de los de los extremos y el umbral de brecha en [371] después de ambos. No se usa la cota sumada (CI) de [04] ni se precisa extender el enunciado de [20, (3)].

## 2. Fibra, brecha y soporte

En $O_i$ se distingue la caída de la cara derecha en $s$ y se mantienen los dos lados de las marcas. Es la misma omisión de últimos cruces en las dos lecturas. Los datos $\mathcal D_H$ de [04] permiten reconocer todos los ensayos a radios mayores al prolongar la recursión de $I$. Así $E_H$, indicador de elegir $H$, es medible antes de integrar sus semipuentes. Los totales privados en las dos ventanas permanecen libres.

En cada cara la inversión por ínfimos con terminales y expulsiones fijos es no expansiva, incluso iterada. Con desvío de cuerda $\le B$ la brecha de duplicación cambia en $\le2B$. El umbral $4B$ de (F) garantiza positividad en todo el radio aceptado, incluida la caída. Los términos interiores ya no minimizan para recuperar el perfil de entrada a las últimas $m$ filas. Esto fija ambos exteriores leídos por $Y$. En el rechazo de $W$ por (F) aparece brecha duplicada $\le6B+1$ a esa escala. En el rechazo por piso, la segunda longitud ordinaria en la entrada es menor o igual que la primera, por lo que al concatenar las expulsiones comunes la segunda longitud ordinaria final es menor o igual que la duplicada. También en este caso se obtiene $\mathcal B(\sqrt W)$ aumentando el polilogaritmo. Los fallos de los extremos se pagan por la regularidad original.

Escribí $G$ para la regularidad común y $\mathbb E_o$ para la ley en $O_i$ de masa positiva. Con valor cero cuando se anula el denominador, el representante es
$$
  U_H=E_H\,
   \frac{\mathbb E_o[Y{\bf1}_G\mid\mathcal D_H]}
        {\mathbb E_o[{\bf1}_G\mid\mathcal D_H]} .
$$
En $G$ coincide casi seguramente con $E_HY$ por la constancia anterior. Por ello, para cualquier suceso $F$,
$$
 \Pr(O_i,U_H\ne0,F)
 \le \Pr(O_i,G,E_H=1,Y\ne0,F)+\Pr(G^c).
$$
Se toma $F$ seguro o $F=\mathcal R(a,v)$. En la parte regular se tiene $\mathcal G(\sqrt H)$ y se aplica [371, (3)] al suceso exterior $\{Y\ne0\}$. Si existe $W$, se conserva alternativamente su rechazo y se usan [371, (1)–(2)] con $a\le H<W$. Los dos precios llevan el mismo factor de retorno. Al tomar el mínimo basta $U(\sqrt W)\le(\sqrt W/s_m)^4$ en la notación de [371]. Las excepciones siguen siendo aditivas. No hay división por $P$ ni producto de probabilidades de aceptación y rechazo.

En particular la parte delicada de [371, (3)] sólo exige conservar los exteriores en la amplificación del retorno. La terna de celdas de lado $a/4$ que contiene a $s$ queda dentro del radio $H$. Al subir la primera longitud, una variación en la entrada a las últimas $m$ filas forzaría por [124, (1) y (4)] 1ad62b6c014b26ef una brecha nula en la realización menor donde cambió la salida. Esto contradice la positividad en la fuente. El máximo privado sube tanto como la altura central y cada visita a lo sumo eso. El último máximo y la omisión se conservan. El conteo inverso con el máximo lejano fijo cuesta $O(v+1)$ frente a $\gtrsim\sqrt a/K$ repartos comparables. En esta estimación se puede perder el rechazo de $W$. La segunda estimación descarta el soporte y usa el argumento de brecha pequeña de [371]. En ningún caso se condiciona el reparto a la elección de ventana.

## 3. Semipuentes y costo por fila

Una vez sustituido $Y$ en el evento elegido, [03, (8)] se integra en toda la fibra de $\mathcal D_H$ bajo la omisión. La restricción a $G$ sólo se usó para la identificación del representante y para cotas en la ley original. Los dos semipuentes son condicionalmente independientes. El error de quitar y reponer los pisos es arbitrario por la separación, con el control de $I(H)$ de §1. Para un umbral de costo $R$ se piden $R$ en el pasado y $R-1$ en el futuro por [04, (V)]. El nivel cero aporta uno. El producto de los términos principales suma $\kappa_D$ por [03, (7)], con cola exponencial. Comprobé los errores que podrían hacer perder el soporte.

* El error $K/\sqrt H$ usa sólo la masa. Si $2^j\le1+J(H)<2^{j+1}$ y $2^j\le\sqrt H$, el error de estado cuesta $K2^{-j}$. El estado bajo implica retorno a distancia $H/2$ con tolerancia $\le 2^{j+1}+1$. Con $I(H)=0$ sirve el cruce y con $I(H)>0$ sirve la marca más lejana de la visita. La ausencia de marcas en la segunda mitad cuesta $e^{-H/2}$ antes de pedir $O_i$ porque $s$ es privado y la lista es determinista. El factor de retorno cancela $2^{-j}$ dejando $O(K/\sqrt H)$ por nivel. En la cola del estado basta la masa.
* El prefijo largo de [03, (4)] implica un retorno de tolerancia polilogarítmica por la última subida a nivel positivo, con $I=0$. Se usa el nivel futuro corregido y se omite la prueba a nivel cero. El cambio al mínimo físico exige una visita lejana. En ambos casos se cobra en la ley original con los pisos repuestos y distancia al menos $H/K$. Las tolerancias y distancias de estos usos admiten umbrales deterministas.

Así el precio por radio es $C_\alpha K\ell^\alpha B_H/\sqrt H$ más fallo arbitrario. Si hay radio siguiente, $\min(u,v^4)\le u^{3/4}v$ da
$$
 \frac{B_H}{\sqrt H}\le (P/\ell)^{3/4}\frac{\sqrt{W/H}}{s_m}
 \le \frac{\ell^{2\rho+1/4}P^{3/4}}{\ell s_m}.
$$
En el mayor se obtiene $P\ell^\rho/(\ell s_m)$. Sin aceptación, la primera línea de [371, (3)] no exige brecha. Combinada con [371, (1)] a radio mínimo da el precio $\min(P/\ell,(\ell^\rho/s_m)^4)\le(P/\ell)^{3/4}\ell^\rho/s_m$ antes de las pérdidas, sin retorno ni división por $\sqrt H$. El costo se recorta a un polilogaritmo por [01, §5] c21cb3320a0ff2fc. Los momentos polinómicos y el aumento previo del exponente del fallo permiten cualquier $L$ final. Con $\alpha+2\rho<\epsilon$ estrictamente y $s_m\asymp s_r$ queda (1). Si $P=0$ el lado izquierdo es cero. Para $P$ superpolinómicamente pequeño se conserva el resto escrito.

## 4. Grupo, centrado y potencias

Ahora $H$ cuenta filas. Con los márgenes de [348, §1] 3ff07266e9b43b22 y $H\le\ell$, cada pieza de §4 de esa nota admite $r=\lfloor h/8\rfloor$. Si su tamaño previsto era $a=2^j h_0$, el efectivo está entre $a$ y $3a$, con margen exterior de al menos $a$ y opuesto de al menos $\lfloor H/2\rfloor$. Todos los retardos crecen con una potencia inferior común. La suma de (1) cuesta a pérdidas arbitrarias
$$
 \sum_h \frac{h}{\ell s_r}\ell^{1/4}P^{3/4}
 \le C\frac{H^{2/3}}{\ell^{3/2}}\ell^{1/4}P^{3/4}
 = C\frac{q_H}{s_H}\ell^{1/4}P^{3/4}.
$$
La misma estimación para el test uno, multiplicada por $|\mathbb E Y|\le P\le P^{3/4}$, permite centrar sin ampliar el soporte del test. La suma de [348, (6)] para las omisiones cuesta $C\ell^\epsilon P q_H H^{-2/3}$ porque $\sum_h h^{1/3}\le C H^{1/3}$. Las duraciones pertenecen a la misma canónica. Queda el término con signo $-\kappa_D p'(\lambda)(V_J-\mathbb EV_J)$ dentro del residuo, con $p'(\lambda)=-p^2(1+1/D)$.

Por [370, (1) y (4)] cf0dcf710ba14ce9 con $\zeta=1/2$, las parejas vecinas cuestan en total $O_\epsilon(\ell^\epsilon H\ell^{-2})$ y el resto $O_\epsilon(\ell^\epsilon H^{5/3}\ell^{-5/2})$. Al dividir por $q_H/s_H$ se obtienen $s_H/\ell$ y $H/\ell$. Centrar cuesta a lo sumo dos veces la primera media absoluta. Incluso el primer precio absorbe los errores aditivos tomando $L$ suficientemente grande antes de sumar. Es lícito tomar el mínimo con [372, (3)] para el mismo residuo.

En [372, (4)] se conservan todas las condiciones de [348, (7)] y [152, §1] 6b748df8f1d58faf, incluidos $m^3\ge H\ell^\omega$, $T_d\le1$ y los cargos nulos. La selección de [339, §2] 7dfe99c5981b76f8 conserva la lectura hasta $f$ y desde $\max J+m+1$. El truncado de cada suma seleccionada de orden positivo y su división por un tope determinista conservan el requisito de algún nodo seleccionado de peso no nulo. El soporte tiene probabilidad a lo sumo $C_\alpha\ell^\alpha q_H$ por [348, §5]. La media arbitrariamente pequeña de [156, (4)] f3a558366d172231 permite retirar las constantes de costo y duración sin centrar el test. La cota es monótona en $P$ y los dos argumentos del mínimo admiten el cambio de $|J|\asymp H$ por $H$ a factores constantes. Por ello se puede usar $q_H$ a pérdidas arbitrarias en el primer renglón, sin mejorar los otros precios.

Para $H=\ell^{1+x}$, los tres exponentes nuevos son $1/4+3x/4$, $-1/6+x/3$ y $x$. En $H=\ell^{1/3}$ resultan $-1/4,-7/18,-2/3$, frente al término antiguo de exponente $-1/18$ de la suma por piezas. Para $H=\ell$ la alternativa anterior evita pagar $\ell^{1/4}$. Estos controles concuerdan con el mínimo, sin extenderlo fuera del rango de (3).
