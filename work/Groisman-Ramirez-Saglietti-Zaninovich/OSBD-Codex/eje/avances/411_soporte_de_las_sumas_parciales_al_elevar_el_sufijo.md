# Soporte de las sumas parciales al elevar el sufijo

**15 de diciembre de 2026. Objetivo A.** En la estimación recíproca de la duración queda un costo de la malla izquierda sin el precio de omitir en la izquierda. Para recuperarlo se conserva una cadena de presupuesto mayor que el de la disjunción.

## 1. Estimación

Usamos las condiciones de [404, §1] y $m^3/H\ge\ell^\omega$ para $\omega>0$ fijo. En particular $A,J$ son intervalos de longitudes en $[H/4,H]$ con $H\le\ell$, hay al menos $m$ filas libres a cada lado de $f$ y ambos extremos lejanos están a distancia $O(H)$. En la raíz de [391, §1], en ley ordinaria y con las dos mallas deterministas, $b=B=\lceil\ell^\xi\rceil$, $0<\xi<1/4$. Los cargos son cero. Con la notación de [404] se tiene para todo $\epsilon>0$
$$
 \boxed{\begin{aligned}
  \frac{|\mathbb E[S_1\Theta(C)]|}{w_H}
   \le C_\epsilon\ell^\epsilon q_H\bigg[
   &\frac b{s_m}\{(d/s_m)^4+(e/s_m)^4+U_d+U'_e\}\\
   &+T'_e(H^{-2/3}+1/s_H)+H^{-1/3}/s_H\bigg] .
 \end{aligned}}                                                      \tag{1}
$$
Aquí $q_H=H/\ell$, $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, $T_d=b s_H/d^2$, $T'_e=s_H/e^2$, $U_d=T_d(d/s_m+T_d)$ y $U'_e=T'_e(e/s_m+T'_e)$. El nuevo factor $q_H$ afecta a $U_d$.

## 2. Selección y presupuesto

Sea $\mathcal B$ el suceso de que un nodo seleccionado en la izquierda tenga $W_i\ne0$. Usamos la suma $\widehat S_g$ de [336, §4] para $g=[C-C_A]_b$, con retirada de $p=\max J-f$ filas al hacer la selección. Sea $\mathcal E$ la disjunción en las primeras $m$ filas posteriores a $f$ de dos cadenas de déficit $\le20b$ en la raíz original. Probaremos
$$
            \Pr(\mathcal E,\mathcal B)
                 \le C_\epsilon\ell^\epsilon (b/s_m) q_H .         \tag{2}
$$
El mismo argumento permite retirar $p+m$ filas para la selección.

Para $u\ge1$ sea $Z(u)$ la existencia de una cadena de déficit $\le u$ en la raíz original con corte $t$ en $f$ tal que $g(t)>0$. En particular la condición sobre el corte sólo lee el prefijo. Para cualquier polilogaritmo $K$ de grado fijo,
$$
                   \Pr(Z(Ks_H))\le C_\alpha\ell^\alpha q_H          \tag{3}
$$
para todo $\alpha>0$. En efecto completamos la canónica libre del prefijo en $t$ por el mejor sufijo. La canónica omite alguna $i\in A$, también entre sus propios cortes en la banda de $9r_i$ filas del cálculo de [250, §3], con $r_i=\lfloor\min(H,f-i)/20\rfloor$. En la raíz original basta [250, (3)] con el alcance de [339, §2] por $r_i\ge m/30$ y $m^3/H\ge\ell^\omega$. Para precisar esta aplicación, en la banda las duraciones son comparables por [08, (2)] con $H^{1/6}/\sqrt{r_i}$ pequeño como potencia. La lista en la copia usa celdas de ancho $w_H\ell^\delta$ en la entrada y subdivisión a paso $w_{r_i}$, con el margen de grado de $H$ respecto de $M$ para elegir $\delta$. Por la duración de la cadena testigo, que presenta una omisión en la canónica privada, se usan a lo sumo $K'\ell^{2\delta}(H/r_i)^{5/6}$ pares. [08, (6)] cuesta $K''/\ell$ por par. Se suma $(H/r_i)^{5/6}$ en $i\in A$ a costo $\le C H$ como en [250, §3], dando (3).

Salvo error de potencia arbitraria, $\mathcal B$ implica $Z(K_0s_H)$ para un polilogaritmo fijo $K_0$. En efecto $W_i\ne0$ exige $g(x_i)>0$ por [125, (3)] y la selección da
$$
        C(x_i)+F^{\rm ext}(x_i+p\lambda)
                             \ge\bar L-K_1s_H
$$
por [152, §2], con $\bar L$ el libre de la raíz reducida. Para volver a la caja original insertamos las $p$ filas a duración exacta $p\lambda$ con valor $\ge p(\lambda+2\sqrt\lambda)-K_2s_H$. Por otro lado
$$
                     L\le\bar L+p(\lambda+2\sqrt\lambda)+K_3s_H .
$$
En efecto se toma un óptimo de $L$ y se borran las $p$ filas. Su duración era $p\lambda+v$, $|v|\le K_4w_H$ por [08, (2)]. Si $t$ es el corte tras $f$, el valor en esas filas está acotado superiormente por
$$
            p(\lambda+2\sqrt\lambda)+(1+1/\sqrt\lambda)v+K_5s_H
$$
por [113, §1] y la tangente del libre. En $F^{\rm ext}(t+p\lambda+v)$ se resta ese mismo término lineal respecto de $F^{\rm ext}(t+p\lambda)$ con error $K_6s_H$ por [07, (MC3)]. Se usan los márgenes y las regularidades uniformes de [152, §2], incluyendo ambos lados de los tiempos de corte. Esto prueba la implicación. Se ha reemplazado la selección en la raíz reducida por una condición de existencia en la raíz completa antes de cambiar la ley.

## 3. Dos presupuestos en una elevación

En $\mathcal E$ se tiene $T_k(20b)=\mathcal A_k(20b,U)$ para un $k$ de la lista de [408, §2], con $U=c_*w_m/\log^3(2+\ell)$, salvo fallo de potencia arbitraria. Fijemos uno de esos $k$. Usaremos el aumento de [119, §2] para obtener
$$
      \Pr(T_k(20b),Z(K_0s_H))
         \le K_7(b/s_m)\Pr(Z(K_8s_H))+O_L(\ell^{-L})              \tag{4}
$$
para cada orden de fallo $L$ prefijado, cambiando los polilogaritmos.

A diferencia de la prueba de [119, (1)] tomamos la celda de uno de los dos cortes separados de presupuesto $20b$, que no necesita ser el corte en $k$ de la testigo de $Z$. El otro queda fuera de la terna. Como en [408, §2] se aumenta el reparto en la vecina de la cara posterior de orientación creciente. Aquí tomamos los aumentos entre $d_*/2$ y $d_*$ de [119, §2], con $d_*=\lfloor\sqrt{U/10}/\log^{C_1}(2+\ell)\rfloor$ y $C_1$ suficientemente grande. Se tiene $b/d_*=o(1)$ con margen de potencia. Las masas se conservan a constante por la regularidad simultánea de las dos vecinas, el piso se respeta y todos los óptimos resultantes pasan en la terna. La inversión deja a lo sumo $40b+3$ repartos de origen por la diferencia entre los máximos central y exterior. La multiplicidad de ternas se acota por cuatro en la imagen.

La cadena de $Z$ conserva su prefijo hasta $k$ y puede usar el mejor sufijo nuevo. En efecto todas las alturas de la cara posterior aumentan o permanecen iguales y el máximo de la raíz sube a lo sumo $d_*\le s_H$. Así el nuevo déficit de esa cadena es $\le (K_0+1)s_H$ y mantiene el test $g(t)>0$ en la misma frontera $f$. Esto prueba (4) tras retirar los datos auxiliares. Se suman los $k$ y se aplica (3) con pérdidas suficientemente pequeñas para llegar a (2). No se conservó el propio selector al elevar el perfil.

## 4. Dos usos de la intersección

En la sustitución telescópica de [336, §4] sobre la izquierda se multiplica el máximo de las sumas parciales **seleccionadas** por la variación de las lecturas, como en [391, §3]. La primera cantidad es $\le C_\alpha\ell^\alpha U_d$ por [391, (2)] y se anula sin $\mathcal B$. La variación está acotada por $C_\alpha\ell^\alpha$ en la regularidad y se anula sin $\mathcal E$. En el segundo uso, al volver de $D(h)$ a $h(z_*)$ en [391, §4], la suma entera es nula sin $\mathcal B$. La diferencia de esos dos indicadores es de módulo $\le1$ y sólo puede ser no nula en $\mathcal E$, por la propia detección de [336, §3]. Los dos costos se acotan entonces con (2), dando el precio $C_\epsilon\ell^\epsilon q_H(b/s_m)U_d$. Las condiciones de soporte se usan tras las identidades en las fibras. No cambia ningún otro término de [404]. Los polilogaritmos, incluido el que aparece al recuperar la duración en [336, §5], se absorben en las pérdidas arbitrarias, y las excepciones por los topes polinómicos. Resulta (1). $\square$
