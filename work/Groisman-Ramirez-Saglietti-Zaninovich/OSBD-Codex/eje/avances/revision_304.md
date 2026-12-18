# Revisión independiente de [304] · Transporte en las unidades reducidas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [304](304_transporte_de_ventanas_a_precios_reducidos.md), SHA-256 570a3d53be9112296b52df60395378cd47c9bd19d714352dcb08f4de94b6120b. Se sostienen (1)–(4) y el error $O(n^{-1/13})$ por suma de normas para la elección final. No encontré una brecha. La uniformidad es para parámetros deterministas, en la ley ordinaria a tiempo fijo. Se permite cualquier lista finita de ventanas, incluso repetidas, sin cota superior en los tamaños. El peso de contacto y el perfil se mantienen en el mismo ambiente.

## 1. Fuentes y unidades

Cotejé en sólo lectura los siguientes archivos de la auditoría interior. Los códigos son prefijos SHA-256. Coinciden las seis versiones que figuran en [304, §1] y las lecturas son favorables en los tramos utilizados, con las hipótesis locales declaradas en ellas.

| Archivo y líneas | Versión | Segunda lectura |
|---|---|---|
| [17, 3–112](../../avances/auditoria_kpz/prueba/17_contactos.md) | 054ba929901b8b99 | [Flujo](../../avances/auditoria_kpz/lecturas/flujo.md), 9e7821466d55b431 |
| [28, 60–81](../../avances/auditoria_kpz/prueba/28_mezcla.md) | 820a8767ba9f34c1 | [Actividad](../../avances/auditoria_kpz/lecturas/actividad.md), 6f831c352e335969 |
| [29, 3–97](../../avances/auditoria_kpz/prueba/29_ventanas.md) | d862fd27913b5f9c | [Ciclo, §1](../../avances/auditoria_kpz/lecturas/ciclo.md), a10ddeb01722f8dc |

También comprobé las convenciones de [01, Caminos y cruce](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, [03, equilibrio y orden](../../avances/auditoria_kpz/prueba/03_equilibrio.md), cf6eb30e13fe82ad, [04, Masa](../../avances/auditoria_kpz/prueba/04_listas.md), 8498e4198f10e151, [07, Gradiente y Origen](../../avances/auditoria_kpz/prueba/07_encaje.md), 2bdf74abb1464766, y [09, Potenciales, Rutas y Área](../../avances/auditoria_kpz/prueba/09_intercambio.md), e22f03afb8a2c047. El uso de estas entradas es el de [269, §§1–2](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, y [277, §§1–2](277_capas_enteras_para_una_lista_espaciotemporal.md), 7a8765dc3f5fc850. Las verificaciones pertinentes de 04, 07 y 09 son [común](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f, [encaje](../../avances/auditoria_kpz/lecturas/encaje.md), c8c9a1f144bbe9ea, y [diádica](../../avances/auditoria_kpz/lecturas/diadica.md), 7e6344a04a5c7e4e.

Distingo la unidad de precio $M$ de la unidad $M_*=c^{-1/2}=M/\sqrt{C_M(p)}$ de las estimaciones anteriores. Por [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, se tiene $C_M(p)=p^{-2}+O(M^{-3})$ en el compacto ampliado. Así $M_*\asymp M$ en todo el uso de [269], [275]–[279]. El orden con un precio físico fijo mayor controla todos los momentos fijos de $f_i$ uniformemente por [269, (2)]. El módulo del gradiente completo sí puede costar orden $M$.

## 2. Flujo y contacto en (1)

La retirada del capítulo 17 se realiza primero a precio y lista fijos. En la sustitución por el potencial de respuesta común, [269, (3)] da para la parte truncada un costo a lo sumo proporcional a
$$
 M_*\log(2+T)(1+T)^{-1/4}\sum_b|a-b|.
$$
El resto tiende a cero usando el cono, el momento exponencial de $f$ y la segunda norma de la masa de respuestas. La retirada del potencial que exige la coordenada quieta se paga directamente con la diferencia de respuestas. Para separar el test de la masa se usan los comparadores de [277, §2] a distancia física fija $\delta$ del precio. El fallo de cruce se paga a cada precio fijo por (Origen) y la segunda norma de la masa. La discrepancia entre comparadores tiene probabilidad $O(\delta)$ para la lista fija y cuesta exactamente $j$ veces esa probabilidad bajo el peso, por (Masa) condicional en la losa y los comparadores iniciales. Se envía primero $T$ a infinito y después $\delta$ a cero. Ningún diámetro de lista ni constante local en el precio queda en la identidad resultante.

Para $a<b$, el cruce da $d_a>d_b\Rightarrow X_b=0$. Así, en el recorrido partido menos el único de 09, la integral de la diferencia de la coordenada $b$ al cobrar $a$ es $-I_{ab}$. En el orden contrario es $+I_{ab}$. La corrección al pasar de la suma izquierda entera a la integral del mínimo es $+B_{ab}/2$, por afinidad en cada intervalo unitario. La coordenada que paga coincide en ambos recorridos.

Sea $m_i=f_i+f_{i+1}$. Los dos recorridos permanecen entre $h$ y $h+m_i$ coordenada a coordenada. En efecto la segunda marca puede ganar a lo sumo el aumento de la primera además de su propia actividad, y el máximo futuro es contractivo para el supremo. El resto al sustituir el gradiente del test en el segmento de comparación se domina por
$$
 m_i\sum_{b\ne a} I_{ab}\sum_d\|\partial_{bd}\varphi\|_\infty .
$$
El índice $d$ incluye $a$. Cada área ordenada es a lo sumo $m_i^2$ en el evento de [275, (2)](275_contacto_exponencial_uniforme_a_todas_las_edades.md), 8cf7e13da53c7a22, y nula fuera. Esto da constantes uniformes por par, también para la versión Lipschitz.

En (Unidad) la diferencia de indicadores puede tener ambos signos aun si la diferencia de longitudes es cero. Con $s=d_b-d_a$, su integral firmada vale $(X_b-X_a)^++s^+-(X_b-X_a+s)^+=B_{ab}$. La región de diferencia tiene longitud a lo sumo $2m_i$ en $\{X_a>0,\ d_b>d_a\}$. Se paga allí $2m_i^2\sum_d L_d$ para poner el test en el fondo. En la parte común basta $\sum_{d\ne b}I_{bd}L_d$. Son los costos cubiertos por [275, (2)] para destinos fijos. Al tomar el test uno y usar [276, (2)–(3)](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), 98a3861602aec07f, se obtiene $\int B_{ab}\,d\lambda=j$ y $\mathfrak m_{b-a}-j/2=\int D_{ab}\,d\lambda\in[0,C\epsilon_{M_*}]$. La primera norma finita permite escribir las esperanzas con $\mathcal I_{ab}$ en el mismo fondo. No se necesitó [276, (4)] ni una hipótesis de varianza límite.

## 3. Actividad en (2)

Usé [282, (1)–(4)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, y [286, §2](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), e6572efdd3fd8256. En $B=d^{1/2-\gamma}$, $a=B^\gamma$, se tiene $1\le a\le\epsilon_0 B$ a $d$ grande para la constante de [286]. El tiempo $T=t_p(B)$ es reducido, la losa física dura $M^2T$. El comienzo del régimen exacto del reloj está acotado uniformemente en el compacto ampliado.

Para aplicar [282, (4)] se centra la prueba **por separado en cada precio** $z=p,z_+,z_-$. Con $h=1/(2B_z(T))$ se cumple $T w_h(z)\le4B_z(T)^2=h^{-2}$. No hace falta que $z_\pm$ esté en la ventana de radio $h/4$ centrada en $p$. Los radios cuestan a lo sumo $Ca^{2\eta} B^2$ en cualquier norma fija y la separación característica es al menos $d_0a^{1-\eta}B^2-1$, con $\eta=1/12$. El cociente permite pagar $C_q a^{-q(1-3\eta)}$ para $q$ arbitrario fijo. Se elige $q$ según $\gamma,H$ antes del umbral de $M$. El origen a precio mayor hacia $i$ queda a la izquierda del original hacia $i-1$. Intercambiar las continuaciones da $h_i^++h_{i-1}\le h_{i-1}^++h_i$, luego $\eta_i\le\eta_i^{z_+}$. La cota inferior intercambia el original y el menor.

Las medias auxiliares dadas las observaciones hasta el comienzo de la losa son sus medias ordinarias. En efecto las entradas auxiliares y el futuro son conjuntamente independientes de ese pasado. La diferencia de medias se paga con
$$
 |v(Mz)-v(Mp)|=M^{-1}\left|\int_p^z C_M(s)\,ds\right|
      \le C a/(MB).
$$
La excepción del encierro cuesta en segunda norma a lo sumo una cuarta norma uniforme por la raíz cuarta de su probabilidad, usando Jensen condicional seguido de Hölder ordinario. No se pide uniformidad de la probabilidad dado cada pasado.

Los tubos $|k-i-cu|\le d/4$ para $i=0,d$ a tiempo físico $u\le0$ conservan porciones deterministas disjuntas de los Poisson. Las reposiciones independientes hacen los dos cálculos independientes dado el pasado. Los óptimos hacia $i-1,i$ en el original y en su copia quedan dentro del tubo salvo costo de todo orden en $d^{-1}$, pues $(d/4-1)/B^2\asymp d^{2\gamma}$. Con el ancla común en la entrada de cada comparación se preservan los dos premios en ambos sentidos, incluidas las permanencias. Se aplica la localización en las leyes marginales ordinarias, sin condicionar en el éxito. Las cuartas normas de actividad controlan el error del producto. El producto de las dos medias condicionales centradas cuesta en primera norma
$$
 C_\gamma M^{-2}d^{-1+3\gamma-2\gamma^2}+C_{\gamma,H}d^{-H}.
$$
Sumando por distancia se obtiene $\operatorname{Var}X(A)\le C_\gamma(l+M^{-2}l^{1+3\gamma})$. Basta $3\gamma<2\epsilon$. Para $Y(A)$ se usa [279, (1)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, con extremo derecho fijo y $M_*\asymp M$.

## 4. Primitiva y generador

Con $q(t)=\lfloor ct\rfloor$, el $Z_i(t)$ de [304] es exactamente $M$ veces el incremento de $Y_p$ de [286, (3)] entre $(i-q(t),0)$ e $(i,t/M^2)$. El desajuste espacial es menor que uno. En $0\le t\le M^2l$, [285, (5)] y el tramo inicial constante dan $B_p(t/M^2)\le C l^{7/20}$, pues $1/(3-1/12)=12/35<7/20$. Se obtiene $\|Z_i(t)\|_2\le CM l^\Theta$.

Tomando $a$ como el entero anterior al primer sitio de $A$, sea $\mathcal M_A$ la suma de las corrientes menos la integral de las actividades, y $\rho_t=ct-q(t)$. La identidad exacta es
$$
 R_A(t)=-\mathcal M_A(t)+\sum_{i\in A} Z_i(t)
       -\rho_tY(A-q(t))(0)-c\int_0^t[Z_a(u)-Z_{a+l}(u)]\,du .
$$
El término fraccionario se obtiene al integrar los bloques con medida $c\,du$. Incluye $q(t)=0$. La martingala tiene segunda norma $\sqrt{lt\,\mathbb E f_0^2}\le CMl$ por compensación y ausencia de saltos simultáneos. Los otros tres costos son $CMl^{1+\Theta}$, $CM\sqrt l$ y $CMl^\Theta ct$, con $ct\le Cl$. Esto prueba (3) como supremo de segundas normas.

Con $b_{iz}=\mathbf1_{\{z\in A_i\}}/(lM\sqrt n)$, se tiene $\sum_z b_{iz}=1/(M\sqrt n)$ y $\sum_z b_{iz}b_{jz}\le1/(lM^2n)$ incluso para ventanas idénticas. El término común de primer orden del generador se anula por $\sum_i\partial_i\phi=0$. El resto lineal usa (2) y el cuadrático la cuarta norma uniforme de $f_z$. Así resulta el mayorante de $\|\mathcal L\phi(Q)\|_2$ de [304, §4].

En el producto con $R_A$ no hay covariación de saltos. El segundo momento de la integral contra la martingala se acota por $4 C_0^2|\bigcup_i A_i|\int_0^{M^2l}\mathbb E R_A(t)^2\,dt<\infty$. El tamaño de la unión sólo interviene para justificar la esperanza nula. La invariancia del test permite usar estacionariedad de las diferencias. Dividir por $M^2l$ y aplicar (3) da los costos de sustitución
$$
 C_\epsilon\left(
     M^{-1}l^\Theta C_0+
     l^{\Theta+1/2+\epsilon}n^{-1/2}C_1+
     l^\Theta(Mn)^{-1}C_2\right).
$$

## 5. Signos y tamaño del resto

El factor de sustitución es $-M\sqrt n/l$ porque $c'=M^2c$ y $T_i=-\sqrt n\,Y(A_i)/(Ml)$. En (1) se usa la lista de sitios distintos con $\varphi(h)=\phi(Q(h))$. Sus derivadas satisfacen $\|\partial_a\varphi\|_\infty\le C_1/(lM\sqrt n)$ y $\sum_{b,d}\|\partial_{bd}\varphi\|_\infty\le C_2/(M^2 n)$. Reponer $f_a\varphi(h)$ cuesta a lo sumo $\mathbb E f_a^2 C_1/(2lM\sqrt n)$ por sitio. Tras la suma y la multiplicación se añaden $O(C_1/l+C_2/(M\sqrt n))$. El coeficiente de cada par de sitios es $\operatorname{sgn}(b-a)/l^2$. La diagonal es nula, y las intersecciones y las repeticiones quedan cubiertas por las sumas ordenadas de normas.

Los costos de sustitución se vuelven $\sqrt n\,l^{\Theta-1}C_0$, $Ml^{\Theta-1/2+\epsilon}C_1$ y $l^{\Theta-1}C_2/\sqrt n$. Se recupera (4). Con $l=\lfloor n^{9/10}\rfloor$, $\epsilon=1/40$ y $M\le n^{1/40}$ los dos primeros exponentes son $-17/200$ y a lo sumo $-7/80$. Ambos son menores que $-1/13$, y las otras potencias decrecen más rápido. Los pisos cuestan sólo una constante. Este cálculo no depende del criterio condicional [285, (9)] ni de una identificación previa del perfil. Tampoco separa el peso $\mathcal A$ del test de las ventanas.
