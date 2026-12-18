# Precio negativo y casi máximos en las dos puntas

**15 de diciembre de 2026. Objetivo B.** Cuantificamos la comparación de la semirrecta con la semilla en el lado de precio no positivo. Para el acoplamiento se dispone de [413]. El costo de suprimir las otras entradas se puede estimar directamente en cada ley con [383].

## 1. Resultado

Tomamos las coordenadas, la ley ordinaria y el rango exterior de direcciones $0<c\le c_0<1$ y fases deterministas de [413, §1], con $K=cT$ grande, $B=K^{1/3}$. Fijamos un compacto $\mathcal C$ de $s<t$ y $0<\delta_0\le1$. Para cada $z=(x,s;y,t)$, en el modelo discreto se toman desplazamientos $u=m/w_T$, $v=l/w_T$ con $m,l\in\mathbb Z$. Para el paisaje se toman $u,v\in\mathbb R$. En ambos restringimos a
$$
                D=|u|+|v|,\qquad |u-v|\ge\delta_0 D .
$$
Sea $P_z(u,v)=A(x+u,s;y+v,t)$ en el discreto, con semilla cruda, y $\mathcal L(x+u,s;y+v,t)$ en el paisaje. Para $\lambda\ge0$ se permite cualquier pago $f$ sobre los desplazamientos permitidos, con $f(0,0)=0$ y $f(u,v)\le-\lambda D$, incluido $-\infty$. El discreto cobra $r(l-m)+a_T f(u,v)$ en unidades físicas como en [413]. Escribimos $V_f$ para el supremo de $P_z+f$, agregando en el discreto la opción de altura física cero con el centro del par nominal. Sea $V_*$ el valor de la semilla en $(0,0)$ con la misma opción si corresponde.

Para $0<\epsilon<1$ fijo existe, en cada ley, una variable $Z\ge1$ de todas las normas fijas acotadas uniformemente para $K$ grande, tal que simultáneamente en $z\in\mathcal C$, las convenciones de inclusión, $\lambda,f$ y $h\ge0$,
$$
 \boxed{\begin{aligned}
  0\le V_f-V_*&\le Z(1+\lambda)^{-1+\epsilon},\\
  P_z(u,v)+f(u,v)\ge V_f-h
             &\ \Longrightarrow\
     D\le Z(1+\lambda)^{-2+\epsilon}+\frac{C h}{1+\lambda}.
 \end{aligned}}                                                       \tag{1}
$$
$h$ está en unidades de $a_T$ en la primera ley. Para retirar el piso basta el acceso de la semilla nominal en todo el compacto, con fallo $C\exp(-dT)$ por [383, §1]. No se requiere acceso en todos los puntos desplazados. En sentido exterior se permiten pagos según la realización. Las constantes pueden depender de $\mathcal C,c_0,\delta_0,\epsilon$ y del orden del momento.

## 2. Módulo hasta la primera celda

Sea $\alpha\in(1/4,1/2)$ próximo a $1/2$ según $\epsilon$. En $0<D\le1$ se tiene, para un control $Z_0$ de todas las normas acotadas,
$$
                    P_z(u,v)-V_*\le Z_0 D^\alpha.                    \tag{2}
$$
En efecto en el discreto mayoramos la semilla trasladada por su versión con piso. Para $2^{-j-1}<D\le 2^{-j}$ con $j\ge0$ entero usamos [383, (1)] en un dominio fijo ampliado, con parámetro $0<\beta<1/4$ tal que $(1-\beta)/2>\alpha$. El centro de [383, (2)] varía en $O(D)$ y en cada norma fija el módulo de la otra parte está acotado por
$$
                   C\big(B^{-1+\beta}+2^{-j(1-\beta)/2}\big).
$$
Si hay puntos discretos en esa corona, $2^{-j}\ge1/w_T\ge d_1 B^{-2}$ por [381, (1)]. Así se absorbe el primer término. Para el paisaje se aplica el mismo lema con la parábola y sin ese término. Tras multiplicar por $2^{(j+1)\alpha}$ las cotas suman geométricamente. Se puede tomar el mismo control para todos los órdenes, por los supremos correspondientes y las convenciones de [383].

Para $D\ge1$ tenemos
$$
                       P_z(u,v)-V_*\le Z_1 D^\alpha-d_2D            \tag{3}
$$
con $d_2>0$ y otro control del mismo tipo. En efecto aplicamos [361, (1)] en una losa trasladada que cubre los tiempos, como en [413, §2] pero a radio fijo. Para $D$ mayor que una constante según $\mathcal C,\delta_0$, la distancia transversal en esa nota es al menos $d_3D$, la contribución positiva es $\le C Z' D^{1/20}$ y $\min(D^2,BD)\ge D$. Se acota $|V_*|$ por [383, (1)–(2)]. Para el paisaje se obtiene descuento cuadrático por el paso en compactos de [413, §2], a radio fijo. En el rango acotado restante basta [383] en un compacto mayor.

De (2)–(3) se deduce en todo el dominio, aumentando la variable de control,
$$
             P_z(u,v)+f(u,v)-V_*
                      \le Z_2 D^\alpha-d_4(1+\lambda)D
$$
con $d_4>0$. La opción de piso tampoco puede superar $V_*$. Por Young el lado derecho se mayora por
$$
        C Z_2^{1/(1-\alpha)}(1+\lambda)^{-\alpha/(1-\alpha)}
                                  -\tfrac12 d_4(1+\lambda)D .
$$
Se toma $\alpha$ con $1/(1-\alpha)>2-\epsilon$. Usando que el candidato de referencia con su eventual piso está permitido, se concluyen las dos cotas de (1).

## 3. Aplicación al plano en semirrecta

En $[i,j]$ de [413], reiniciando en $Ts$, tomamos $P_0=0$ y $P_m\le0$ para $1\le m\le j-i$, con semilla si todos son $-\infty$ y plano si todos son cero. Sea $r=-G'(c)\le0$. Con
$$
               \lambda=-r w_T/a_T
$$
la condición de §1 se cumple en $u=m/w_T\ge0$, $v=0$ para el pago $f(u,0)=(P_m+r m)/a_T$. En los demás desplazamientos se pone $-\infty$. Así en la misma realización y en toda norma fija, el supremo sobre todos estos perfiles y consultas de su ventaja con piso frente a la semilla en unidades de $a_T$ es $O_\epsilon((1+\lambda)^{-1+\epsilon})$. El origen de cualquier candidato óptimo que alcance el valor con piso tiene
$$
              0\le m\le Z w_T (1+\lambda)^{-2+\epsilon}.
$$
Por [399, (2)] la comparación con el paisaje de semilla en el acoplamiento cuesta
$$
       C_{p,\epsilon,\mathcal C}
              \left\{K^{-\rho_p}+(1+\lambda)^{-1+\epsilon}\right\}
$$
en norma $p$ del supremo, con $\rho_p$ de allí. Por [208, (4)] y [325, (9)], al tender $c$ a cero $\lambda\sim2B$, de modo que se obtiene $m\le Z' K^\epsilon$ aun para todo el compacto y las elecciones simultáneas de perfil. La regla de candidatos se refiere a filas de partida permitidas, incluso si la primera marca se recoge al avanzar.

Para ver la transición en la misma parametrización consideremos el plano, con $\nu=r w_T/a_T$ acotado en módulo, permitiendo ambos signos. En [413] se usa el pago continuo $\nu u$ en $u\ge0$, $v=0$, y $-\infty$ en las demás posiciones. En cada celda el máximo o supremo del pago introduce sólo $\nu^+/w_T$ frente a la lectura del plano en la malla, antes del piso. Si $\nu_0$ es otro número del mismo intervalo acotado, los supremos continuos para $\nu,\nu_0$ difieren en el compacto en a lo sumo $Z_3|\nu-\nu_0|$ con $Z_3$ de todas las normas finitas. En efecto por [362, (3)] el descuento cuadrático limita todos los candidatos a distancia uno del supremo a $u\le Z_3$ en el intervalo de pendientes. Por [413, (3)] el campo normalizado del plano con piso dista de
$$
                  \sup_{u\ge0}\{\mathcal L(x+u,s;y,t)+\nu_0 u\}
$$
en norma $p$ del supremo a lo sumo $C_{p,\mathcal C}(K^{-\rho_p}+|\nu-\nu_0|)$, con constante también según la cota de pendientes. Se absorbió $1/w_T$. En ambas comparaciones se puede trabajar con crudos en el evento de acceso común de la semilla.

Se volvieron a contrastar, en sólo lectura el 15 de diciembre, `../avances/auditoria_kpz/OTROS_DATOS.md`, 9abccf00f28cf5d9 §4, y `lecturas/cierre_datos.md`, a0fdf2e34b47845a §5 en la misma carpeta. Allí se verifican las implicaciones cualitativas en compactos interiores y se señala la condición de precio cero para la rama plana interior. En `alternativas/critica_colas.md`, 525b9b25b9283aa3 §§1, 7 y 9, se dan criterios sobre el extremo. No se usa aquí el signo del precio extremo ni se asegura la existencia de una sucesión de direcciones con $\nu$ acotado. Las tasas provienen de los lemas del eje, que ya incluyen la verificación del rango interior en [360, §2] y [383, §1]. $\square$
