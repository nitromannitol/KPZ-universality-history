# Oscilación del equilibrio ordinario y origen estacionario

**14 de diciembre de 2026.** El control de primera media necesita sólo el flujo exacto del equilibrio y los premios a escala característica. No presupone una cota sobre la susceptibilidad ni una tasa uniforme de mezcla.

## 1. Ley y resultados

Se toman $\ell=c^{-1}\to\infty$, $M=\sqrt\ell$, $r=r(c)=-c_\ell$ de [208, §2], $v=v(r)=b_\ell$. Sean $h_i(t)$ las alturas de la recta, ancladas en $h_0(0)=0$, con gradientes $\eta_i=h_{i-1}-h_i$ en una ley estacionaria en espacio y tiempo que satisface
$$
                \mathbb E\eta_i=r,\qquad
                \mathbb E(1+\eta_i^+)=v .                       \tag{1}
$$
La lectura es en sitio y tiempo ordinarios. En cada corte determinista el perfil de gradientes es independiente de los relojes futuros. Es la evolución de [59, §1] en la recta, de modo que en tiempo finito sólo se consulta un cono finito hacia la izquierda, como en [208, §1]. Basta suponer (1) e integrabilidad de cada gradiente. Indicamos abajo por qué existen tales leyes.

Sea
$$
       X_i(t)=h_i(t)-h_0(t)+ri .
$$
Para $\nu\ge1$ fijo, todo $1\le n\le\ell^\nu$ entero y todo tiempo determinista $t$,
$$
              \mathbb E\max_{|i|\le n}|X_i(t)|
                                          \le C_\nu M\sqrt n .   \tag{2}
$$
También para $K$ entero, $1\le K\le\ell^\nu$, $T=\ell K$, $S=M K^{1/3}$ se tiene
$$
       \mathbb E|h_K(T)-h_0(0)-Tv+rK|\le C_\nu S.               \tag{3}
$$
Los índices o tiempos de anclaje se pueden trasladar determinísticamente.

Para el destino $(K,T)$, denotemos por $\mathcal O$ el conjunto de todos los sitios del corte cero que realizan el máximo estacionario, incluidas todas las posibilidades de empate. Sea $R=K^\epsilon$ de [209] para un grado polinómico suficiente. Si $K\to\infty$, para $1\le A\le R/10$ se tiene
$$
          \Pr\{\exists i\in\mathcal O:\ |i|>2 A K^{2/3}+1\}
                                                   \le C_\nu A^{-3/2}. \tag{4}
$$
El control en (4) es para un destino determinista. En los tres enunciados las constantes valen para cualquier ley como en (1).

## 2. Existencia y fuentes

Se puede usar directamente el argumento del equilibrio de la línea superior con la identificación de [208]. Detallamos esta parte para fijar las hipótesis. En la recta completa se usa $\eta$ en los enteros. En una marca de $i$ se trasladan $f(\eta_i)=1+\eta_i^+$ unidades de $i$ a $i+1$, quedando $\min(\eta_i,0)-1$ en $i$. Por compensación en equilibrio la corriente temporal en cada columna tiene media $v t$ en duración $t$. La regla es Feller en la topología producto. Para cada lista finita de consultas la dependencia del estado inicial se restringe a una lista finita aleatoria de columnas en cada tiempo fijo, con independencia de los valores iniciales. Se aplica convergencia dominada a funciones continuas acotadas, usando el mismo reloj en datos que convergen coordenada a coordenada.

Arrancamos de $h_i(0)=\lfloor-ri+U\rfloor$ con fase uniforme en $[0,1)$ independiente. Las leyes de gradientes son invariantes por traslaciones, de media $r$ en cada tiempo por conservación y finitud de las medias de las corrientes. Esto último se sigue del cono y el conteo de palabras de [208, §1], usando que al cambiar la entrada real por su piso las alturas cambian en a lo sumo uno. La corriente esperada dividida por el tiempo tiende a $v$ por [208, (2)]. Para $\nu_t$ el promedio temporal de las leyes hasta $t$, resulta
$$
 \int [1+(1-c)\eta_0^++c\eta_0^-]\,d\nu_t
         = t^{-1}\mathbb E[h_0(t)-h_0(0)]-cr\longrightarrow G(c).
$$
A $c$ fijo los dos coeficientes son positivos. Hay ajuste en el producto por el control de cada coordenada y la elección de umbrales con probabilidades sumables. Todo límite subsecuencial es invariante por el promedio y la propiedad Feller, e integrable por Fatou.

En toda ley invariante integrable con media $r'$ y corriente media $v'$ (en este párrafo $v'$ es un número), Jensen condicional a los relojes futuros da $tv'\ge\mathbb E W_t(r')$. En efecto, anclada la entrada en el sitio de observación, la media condicional del máximo domina el máximo para la entrada afín media. Por [208] su costo $v'-cr'$ es al menos $v(r')-cr'\ge G(c)$. Por lo tanto en el límite anterior hay igualdad y convergencia de las medias del integrando no negativo. Truncando, se obtiene integrabilidad uniforme del costo por la subsucesión y se conserva la media $r$. El flujo es $v$ y se cumple (1). La construcción bilateral se obtiene por consistencia iniciando en la ley invariante al borde izquierdo de cualquier intervalo de tiempo y usando relojes independientes hacia adelante.

Esta es la adaptación de [A] de la carpeta superior, `../notas/A/OSBD_integrabilidad_bulk.md` §3.1, SHA-256 abreviado `0ee03802ef56c913`. La consulta del 14 de diciembre incluye `../avances/revision.md`, `1714334f4b805f09`, §83, favorable a esos insumos. El tomo III `../avances/objetivo_2/manuscrito_forma.md` caps. 55 y 60 con la revisión citada en [208, §4] permite además hablar del único equilibrio de densidad determinista $r$ para cada $c$, sin exigir uniformidad en su construcción. Para (2)–(4) no se necesita esa identificación. No hay dependencia de una estimación de oscilación en la prueba anterior. En particular el límite temporal se tomó a $c$ fijo y no se ha pasado un error dependiente de un compacto al régimen $c\to0$.

## 3. Un corte y una semilla

Trabajamos primero con $K$ entero grande, $K\le\ell^{2\nu+2}$, con $T,S$ de §1. Para $a,b$ enteros pongamos
$$
              C(a,b)=H_{0,T}(a,b)-Tv+r(b-a)
$$
y $C^+(a,b)$ con el piso cero en $H$ antes de centrar. Para $|i|\le K^{2/3}$, las familias de $C^+(i,K)$ y $C^+(-K,i)$ tienen la primera media del supremo de los módulos acotada por $C_\nu S$. Esto vale en realidad en cada orden fijo con la norma correspondiente, por [60, §3]. En la segunda familia trasladamos conjuntamente todas las columnas en $K$ unidades, de modo que $(-K,i)$ se convierte en $(0,K+i)$. Se conserva la ley del supremo de esa familia y el centro por avance. Ahora, por separado en cada familia, el cambio exacto de [209, §1] lleva esas puntas a un compacto fijo en las coordenadas de [59], con el mismo centro y altura. El control uniforme para $K$ y $\ell$ suficientemente grandes se sigue por sucesiones. La falta de acceso para cualquiera de esos pares tiene probabilidad $\le C e^{-c_0 T}$ por [208, §1], pues el avance es $\le 2K$ y $\ell$ grande.

Escribamos $Y=h_K(T)-h_0(0)-Tv+rK$, de media cero por (1). Por la composición de la evolución,
$$
         Y\ge X_i(0)+C(i,K)
$$
para cada $i$ de la ventana. En el evento de acceso simultáneo tomamos el máximo de $X_i(0)$ y acotamos la pérdida por el supremo de $|C^+(i,K)|$. Ese evento depende sólo de los relojes futuros y es independiente de todo el perfil de entrada. En el complemento usamos $Y\ge X_K(0)-Tv$ por monotonía temporal, con $X_K(0)$ de media cero independiente del evento. Así
$$
   \Pr\{\text{acceso simultáneo}\}\,
     \mathbb E \max_{|i|\le K^{2/3}} X_i(0)
                         \le C_\nu S+ C T e^{-c_0 T}.
$$
La misma comparación con $i=0$, usando en el complemento $\mathbb E|X_K(0)|\le C MK$ por (1) y [208, (4)], da $\mathbb E Y^-\le C_\nu S$. Como $\mathbb E Y=0$ se obtiene (3).

Para el otro signo de la oscilación usamos el mismo origen $-K$ y todos los destinos $i$ de la ventana. Escribamos
$$
           Z_i=h_i(T)-h_{-K}(0)-Tv+r(i+K).
$$
Se tiene $\mathbb E Z_0=0$, $Z_i-Z_0=X_i(T)$. En acceso simultáneo $\min_i Z_i\ge-\max_i|C^+(-K,i)|$. En el complemento
$$
       \min_i Z_i\ge -X_{-K}(0)+\min_i X_i(0)-Tv .
$$
La esperanza del costo en el complemento está acotada en módulo para esta cota inferior por $C(T+MK)e^{-c_0 T}$, usando independencia y
$\mathbb E|\eta_i|=2(v-1)-r\le C M$ para sumar sobre toda la ventana. En consecuencia
$$
         \mathbb E\max_{|i|\le K^{2/3}}(-X_i(T))\le C_\nu S .
$$
Por estacionariedad esta desigualdad vale también en tiempo cero. Tomando $K=\lceil n^{3/2}\rceil$ resulta (2). Para tamaños acotados basta en (2) el primer momento de cada gradiente. En (3) se usa $Y\ge X_K(0)+N_K(0,T]-Tv$, pues siempre se pueden cobrar todas las marcas de la columna $K$. Aquí $N_K$ es el conteo de un reloj de tasa uno y, para $K$ acotado, $\sqrt T+T(v-1)+MK=O(M)$.

## 4. Un comparador determinista para cada lado

Para $a=\lceil 2 A K^{2/3}\rceil$ y $j=K$, supongamos que gana en $j$ algún origen $i\ge a$. Compárese con un camino de $a$ a $j+a$. Se tocan por orden de los extremos, ya que las trayectorias avanzan de una en una y no hay marcas simultáneas. Se pueden intercambiar sus partes finales en un contacto, asignando a los prefijos los cobros hasta el contacto inclusive. Así
$$
 H(i,j)+H(a,j+a)\le H(a,j)+H(i,j+a),
$$
donde se sobreentienden los tiempos. La misma desigualdad con la misma orientación vale si $i\le a$ y $a$ es negativo, usando ahora $j+a<j$. Si las parejas de comparación tienen acceso se sigue, para uno u otro signo con su correspondiente hipótesis,
$$
       h_{j+a}(T)-h_j(T)+ra\ \ge\ C(a,j+a)-C(a,j).               \tag{5}
$$
No hace falta usar las probabilidades de las parejas con origen $i$ elegido.

En [209, (2)] las dos parejas del lado derecho de (5) tienen posiciones reescaladas $a/W,a/W$ y $a/W,0$ en tiempos cero y uno, con $W=2K^{2/3}$. Para el signo negativo se usa $a=-\lceil A W\rceil$. En ambos casos, con fallo $\le C R^{-100}+C e^{-d_0 A^3}$, el lado derecho es al menos $A^2 S/2$ por la parábola y las colas puntuales de [87, §6]. En efecto cada residuo parabólico tiene cola en nivel $u$ acotada por $C\exp(-d u^{3/2})$ uniformemente en las posiciones a duración uno. La primera media del módulo del lado izquierdo es $\le C_\nu M\sqrt{|a|}\le C'_\nu S\sqrt A$ por (2) y traslación, ampliando el grado polinómico si hace falta. Markov y la unión en los dos signos dan (4).

Esta prueba sólo consulta el paisaje a duración uno en cuatro puntos deterministas y la oscilación a la salida. El intercambio controla la existencia de **cualquier** ganador lejano, sin elegir una ley sesgada de orígenes.
