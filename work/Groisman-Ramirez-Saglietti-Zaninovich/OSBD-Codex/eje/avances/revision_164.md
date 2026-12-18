# Revisión adversarial de [164] · Estabilidad en franjas

**Dictamen favorable a (2) y a la localización (4).** Revisé [164](164_estabilidad_al_reemplazar_relojes_en_pocas_franjas.md), SHA-256 43550eaa32fae8e12c266d0a0257b3a069e07a76879270b27db050a8d685c2ee. No encontré una pérdida de escala ni una condición de independencia faltante. La probabilidad se refiere a la implicación en la ley original de cualquier acoplamiento con las dos marginales prescritas. No es una cota de probabilidad condicional dada la coincidencia en el tubo. Interpreto $R$ como parámetro determinista que puede crecer arbitrariamente despacio, y $b_\ell$ como una misma elección determinista en ambos campos.

## 1. El dominio simultáneo

En [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md) se necesita sólo la parte de visitas de [58, (1)](58_campo_de_visitas.md). Se puede tomar unidades exactas en esa aplicación. Si el exponente original es $\epsilon_0$, reducirlo a $0<\epsilon\le\epsilon_0$ permite restringir el evento del dominio mayor a $\mathcal D_E$, con $E=K^\epsilon$. Quedan error $\le E^{-4}$ y fallo $\le C E^{-100}$. Por [87, §6] pedir constante $\le R$ en (5) de allí cuesta $\le C\exp(-cR^{3/2})$. Ambas probabilidades se absorben en $C'R^{-100}$ porque $E\ge R^{100}$.

Para toda consulta de la prueba, incluidas las dos prolongaciones y los reemplazos, las coordenadas de fila divididas por $K$ tienen módulo $\le5R$, las espaciales tienen módulo $\le2R^4$ y la duración de paisaje $h$ está entre $R^{-30}$ y $10R$. En efecto $K R^{-30}\to\infty$ y $R^{-30}\le q/K\le 2R^{-30}$. Todas caben en $\mathcal D_E$. Las duraciones físicas correspondientes a altura $d=Kh$ son $d\ell+w(Y-X)$, con error relativo $O(R^{34}K^{-1/3})=o(1)$. El argumento de cada logaritmo de [87, (5)] está acotado por una potencia de $R$ con factor constante. En particular se obtiene simultáneamente
$$
 |V(p,X;p+d,Y)+(X-Y)^2/h|
          \le E^{-4}+C R h^{1/3}\log^2 R .
$$
Este punto evita una pérdida en $\log K$ o $\log\ell$ cuando $R$ crece lentamente. Para (3) se usa $h\ge1/(4R)$ y $|x-y|\le8R$, luego $V\ge-C'R^3$.

## 2. Enlaces y fila duplicada

El recorrido comienza dentro de la región de (4) para $R$ grande. En el primer punto de igualdad, si se corta durante el cambio de nivel $p-1$ a $p$, se puede tomar $p_-=p_+=p-1$ y pasar toda la fila $p$ al sufijo. Si se corta durante la permanencia en $p$, se asigna cualquier marca del corte una sola vez. Cuando las dos partes retienen marcas de $p$, se toma $(p_-,p_+)=(p,p-1)$. Si sólo la izquierda retiene marcas se toma $(p,p)$, y si sólo la derecha, $(p-1,p-1)$. Estas posibilidades cubren las esquinas de los segmentos y las partes vacías, pues originalmente toda fila tiene alguna marca.

Los enlaces exteriores van de $u-q\ell$ a $u$ y de $v$ a $v+q\ell$. Con puntas espaciales iguales el precio inferior de cada valor normalizado es $-O(R^{-9}\log^2 R+E^{-4})$. Las cadenas prolongadas tienen al menos $q$ filas y tiempo positivo incluso con prefijo o sufijo vacío. Dentro de cada concatenación los tramos vecinos están en filas distintas. La ausencia simultánea de marcas a un mismo tiempo en dos filas distintas permite los intervalos cerrados, incluso cuando el corte se eligió en una marca.

Si $\delta=p_--p_+$ y $m=j-i$, las dos alturas prolongadas suman $m+2q+\delta$. Las duraciones suman exactamente $v-u+2q\ell$. Por tanto la suma de centros es
$$
 c_\ell m+b_\ell(v-u)+2q g(\ell)+\delta c_\ell.
$$
Los dos enlaces aportan $2q g(\ell)$ antes del centrado. Resta el término $-\delta c_\ell/s_K$ en la minoración (5), de módulo $O(K^{-1/3})$ por [57, (2)](57_centro_de_forma.md). Los dos máximos en que puede figurar $p$ se usan por separado para mayorar los pesos de las dos cadenas. No se concatenan esos máximos entre sí ni se exige independencia entre ellos.

Ambas distancias espaciales en los problemas prolongados son al menos $R^4-4R-\ell/w\ge R^4/2$. La suma de parábolas es $\le-c R^7$ y los residuos cuestan $O(R^{4/3}\log^2 R+E^{-4})$. Esto contradice la minoración $-C R^3$ incluso para el déficit $R^3s_K$ y cualquier elección de los cortes. La comparación se hizo en el punto de igualdad y en las puntas, sin usar ninguna cota exterior al dominio.

## 3. Franjas y cortes elegidos con los relojes

Las dos propiedades (4) y (6), con la viabilidad correspondiente, son propiedades marginales de cada familia de relojes. En ventanas finitas la violación de cada propiedad se expresa por elección de listas finitas de marcas y de parámetros reales con condiciones borelianas. Su proyección es medible en la completación. Se pueden intersectar los dos aciertos por unión de fallos, antes de observar las franjas. También es válido el acoplamiento auxiliar indicado en [164, §3].

Se puede ampliar cada intersección no vacía a $q$ filas incluso si toca una punta, pues $q\le j-i$. Al unir intervalos que se tocan o se solapan hay a lo sumo $R$ componentes con $q\le d\le Rq$. En los niveles enteros de entrada y salida de cada componente las posiciones están en (4). Los tramos conservados son comunes a los dos sistemas en esas marcas. Por eso tampoco puede haber un empate temporal al concatenarlos con las nuevas cadenas de la segunda realización. Todas las marcas de la concatenación pertenecen a esa segunda realización.

A los mismos cortes físicos se cancelan los centros y la parábola en (6). Se usa la cota simultánea en las dos familias sin condicionar por los cortes ni por la elección de cadenas. La pérdida total en unidades $s_K$ está acotada por
$$
 C(R E^{-4}+R^{2-29/3}\log^2 R)
      \le C'(R^{-399}+R^{-23/3}\log^2 R)=o(R^{-6}).
$$
Intercambiar los papeles da el otro signo. Para $\mathcal H$ en $\mathcal D_R$ basta $j-i\ge K/R-1$.

## 4. Reinicios y ambos perfiles

Con $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$, los niveles de visitas son $i-1,j$. Las coordenadas de §4 tienen módulo $\le2R+2\ell/w<4R$. Con $M=j-i+1$, la diferencia entre la duración nominal y $M\ell$ es $O(\ell+wR)$ y $M\ge K/R$. Las duraciones, incluso perturbadas, son comparables con $M\ell$ y la ventana es polinómica en $\ell$.

Para [61, (1)](61_bordes_logaritmicos.md) se toman los tiempos nominales $u,v$, el intervalo exterior cerrado $[u-L,v+L]$ y el interior abierto $(u+L,v-L)$, con $L=(B_0+1)\log(2+\ell)$. Los parámetros de [61] admiten $B=2(B_0+1)$. Se encierran a la vez las visitas nominales en el intervalo cerrado y toda altura reiniciada permitida por [59, §§1–2](59_transferencia_osbd.md). El acierto da finitud y error crudo $C_A\log(2+\ell)$ en cada familia. Basta $A>100\nu\rho$ y el error dividido por $\sigma$ es $O(K^{-1/3})=o(R^{-6})$.

La diferencia de centros entre visitas y OSBD es $c_\ell(M-K(t-s))$ en cada familia y se cancela entre ellas. Queda el error de §3 multiplicado por $s_K/\sigma\le2$ y los dos precios de borde. Esto prueba (2) para los factores comunes indicados, sin emplear [87] con esas unidades más generales en el campo físico. El suceso es simultáneo en las selecciones de franjas, extremos y perfiles. La traslación común por un origen determinista conserva estas conclusiones.
