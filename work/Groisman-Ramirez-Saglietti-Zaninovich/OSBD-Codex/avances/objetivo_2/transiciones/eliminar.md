# Retirar las restricciones de una entrada auxiliar

Tomamos centros, alturas, destinos y umbrales deterministas, con $m$ centros. Usamos los datos de [malla](malla.md) con las restricciones de sus §§1 y 3. Las alturas $f_i$ son finitas y de máximo cero, sin más restricción por el momento. Los umbrales son arbitrarios finitos. El núcleo es $P=D_T$ o $R_1$. La estimación probada aquí es uniforme en esos datos y en las direcciones interiores de un compacto.

## 1. Una combinación lineal común a ambas leyes

Existen constantes $C,c>0$ y una elección de $B,\Lambda$ en (DatoNodal) y de $\epsilon_0$ en las restricciones de los parámetros, con las siguientes propiedades. Se puede formar una combinación lineal $\mathcal S_P$ de indicadores
$$
                 \mathbf1_{\{P h_k\le g\ {\rm en}\ \mathcal Y\}},
$$
con listas y coeficientes deterministas comunes a las dos leyes, suma de los módulos de los coeficientes $\le e^{C pH}$ y $\sum_q k_q\le C H$ por hueco, tal que
$$
       \left|\mathbb E\mathcal S_P-\mathbb P\{(\mathrm{Centros})\}\right|
                    \le C e^{-cH}.
 \tag{EliminarPerfil}
$$
Aquí cabe la precisión de que $H$ será al menos $C_0\log(2p)$ para un $C_0$ fijo suficientemente grande, además de $H\ge H_0$. En particular $\mathcal S_P$ no tiene por qué ser una probabilidad entre cero y uno en cada realización.

Para las pruebas de un tramo se pide la desigualdad en todos los orígenes del tramo y para todos los destinos de $\mathcal Y$. Un tramo sin nodos de OSBD da una prueba vacía, y si un nodo pertenece a dos tramos se puede repetir su prueba. Escribimos $F_0$ para el indicador de todas las restricciones en los tramos iniciales y las dos prolongaciones, incluyendo siempre las pruebas en los centros. En cada hueco $I$ tomamos $F_I$ el indicador del resto de sus tramos, es decir desde el primer borde fijo al segundo. Se conserva la construcción simultánea de [malla §2](malla.md). Aplicamos (Producto) de [diferencias](diferencias.md) a estos factores, con presupuesto entero $M=M_0 H$ en cada hueco. Se cumple $|\mathcal S_P|\le4^{pM}$ y dicha cota sirve también para la suma de los módulos de los coeficientes. El presupuesto incluyendo los dos bordes fijos es a lo sumo $(M_0+2)H$ por hueco. Falta fijar $M_0$ y controlar el error.


## 2. Fallos por hueco y elección de las constantes

Trabajamos en el éxito de (ControlHoja). Si $F_0=1$ se cumple (Centros), pues el ruido en cada centro es no negativo. Llamaremos bueno a un hueco $I$ cuando
$$
                        \sum_{e\subset I} W_e^2\le J H .
$$
En un hueco bueno, por (SumaLocal) podemos escoger $\Lambda$ suficientemente grande según $J$ para que
$$
             L_e=\max(1,2 Z_e^2/\Lambda^2)
                    \quad\text{satisfaga}\quad
             L_e\le H,\qquad \sum_{e\subset I}L_e\le(C_*+1)H .
$$
En los tramos de $F_I$ no hay extremos en los centros. Por (Suprimir), cuando los índices de sus extremos variables superan o igualan $L_e$, la restricción vale, pues los fijos ya están a nivel $H$. Se aplica (Eliminar), con $M_0$ elegido **antes** que $J,\Lambda$, por ejemplo un entero mayor que $4C_*+12(C_*+1)$. Por tanto si $b$ es la cantidad de huecos malos y $b=0$, $\mathcal S_P=F_0$. Esto incluye $F_0=0$. En cualquier caso $|\mathcal S_P|\le4^{bM}$ en el éxito de (ControlHoja).

Sea $K_1>2+M_0\log4$ una constante grande. Para cualquier familia determinista de $j$ huecos distintos, por (Oscilaciones) sin condicionar en el éxito global, la probabilidad de que todos sean malos es
$$
                  \le C^{j C_* H}\exp(-\lambda J H j)
                  \le e^{-K_1 H j}
$$
si $J$ es suficientemente grande. Al sumar por subfamilias, para $H\ge C_0\log(2p)$ con $C_0$ grande,
$$
     \mathbb E[(1+4^{bM})\mathbf1_{\{b\ge1\}}]
          \le 2\sum_{j=1}^p\binom pj e^{-(K_1-M_0\log4)H j}
          \le C e^{-cH}.
$$
En el fallo global aplicamos la cota cruda $1+4^{pM}$ y usamos (ControlHoja) con $K=K_1$, eligiendo su constante de deriva antes de $B$. Las constantes de (Oscilaciones) y de (SumaLocal) se pueden usar con estas elecciones. Queda
$$
                       |\mathbb E\mathcal S_P-\mathbb E F_0|
                                           \le C e^{-cH}.
$$


## 3. Tramos iniciales y semirrectas

Queda comparar $F_0$ con (Centros). Esto se hace sin el factor de los coeficientes, ya pagado en §2. Sean
$$
              M_*=\max_{i,y}(f_i+P(u_i;y)-g_y),
                   \qquad \epsilon_H=C_2\sqrt{\rho H}.
$$
En el éxito de (ControlHoja), si $M_*\le-\epsilon_H$ y todos los huecos son buenos, en los tramos iniciales las restricciones se cumplen para $C_2$ suficientemente grande. En efecto aplicamos (Suprimir) con $g_y-\epsilon_H$ en lugar de $g_y$ y descartamos el término negativo. Estos tramos tienen longitud $<2\rho$ y $Z_e\le C\sqrt{JH}$. Por (IntervaloGrande), incluyendo la unión ya realizada en esa cota,
$$
            \mathbb P\{-\epsilon_H\le M_*\le0\}
                   \le C(1+L)^2(\epsilon_H+T^{-1/3})^{1/2}
                   \le C e^{-cH}.
$$
Se tomó $H\ge C_0\log(2p)$ con $C_0$ grande. Los bonos aquí son deterministas y la probabilidad de fallo de los huecos y del control global se acota como en §2.

Por (PisoCaja) y (TechoRecta) de [techos](../cuantitativo/techos.md) con parámetro $L$, salvo costo $C e^{-d L^3}$, el centro de altura $f_i=0$ da un precio al menos $-C_3 L^2$ para todos los destinos. Además, para $|x|=L+z$ con $z\ge0$ y $|y|\le L/2$,
$$
                        P(x;y)\le C_4 L^2-k L z .
$$
En el extremo respectivo de $[-L,L]$, el valor del perfil es a lo sumo $-B L^2/2+\sqrt{2L}$ por la distancia al centro vecino y $l\le0$. Las prolongaciones tienen incrementos acotados por $L^2+(k/2)L z$ simultáneamente, salvo costo $C e^{-d' L^3}$ por la martingala exponencial browniana. Tomando $B$ además suficientemente grande según $C_3,C_4$, toda opción de las dos prolongaciones queda debajo de la de ese centro con su altura prescrita, a la vez para todos los destinos. Se obtiene la cota exterior para las dos orientaciones sin prolongar desde las inmediaciones de los centros.

Si (Centros) falla entonces $F_0=0$, por las pruebas en los centros. Las cotas precedentes dan
$$
                    |\mathbb E F_0-\mathbb P(M_*\le0)|\le C e^{-cH}.
$$
Esto completa (EliminarPerfil). En particular la reducción se obtuvo antes de detallar el costo de representar cada evaluación de $P h_k$ por integrales del browniano con Lebesgue vertical.

