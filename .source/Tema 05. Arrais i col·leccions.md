# Tema 5. Arrais i col·leccions

!!! danger "Resultat d'aprenentatge associat"
	<strong>RA6. Escriu programes que manipulin informació seleccionant i utilitzant tipus avançats de dades.</strong>
	### Criteris d'avaluació
	- [x] RA6.1. S'han escrit programes que utilitzin arrais.
	- [x] RA6.2. S'han reconegut les llibreries de classes relacionades amb tipus de dades avançats.
	- [x] RA6.3. S'han utilitzat llistes per emmagatzemar i processar informació.
	- [x] RA6.4. S'han utilitzat iteradors per recórrer els elements de les llistes.
	- [x] RA6.5. S'han reconegut les característiques i avantatges de cadascuna de les col·leccions de dades disponibles.
	- [x] RA6.6. S'han creat classes i mètodes genèrics.
	- [x] RA6.7. S'han utilitzat expressions regulars en la recerca de patrons en cadenes de text.
	- [x] RA6.8. S'han identificat les classes relacionades amb el tractament de documents XML.
	- [x] RA6.9. S'han realitzat programes que realitzin manipulacions sobre documents XML.

## Introducció
Fins ara havíem treballat amb tipus de **dades simples:** int, char, double, float, bool...  però que passa si necessitarem guardar un **conjunt de dades** o informació relativa a una persona? Nom, cognoms, DNI, adreça postal, data de naixement etc? Amb els tipus de dades simples ens seria impossible representar aquesta informació. Es per això que s’utilitzen els **tipus de dades compostos** que ens permetran agrupar de diverses maneres aquesta informació.

Ens podem trobar diversos tipus de dades compostos i en aquest tema veurem: 

- **arrais:** també coneguts com vectors o _arreglos_, contenen elements d'un mateix tipus base o objectes de la mateixa classe i poden tindre vàries dimensions.
- **Estructures:** conjunt d'elements heterogenis, no tenen per què ser del mateix tipus base.
- **Col·leccions:** Objectes predefinits al framework amb múltiples funcionalitats diferents.

## Arrais
!!! success "Criteris d'avaluació associats"
    - [x] RA6.1. S'han escrit programes que utilitzin arrais.

Comencem per veure l'estructura **més simple** de totes, l'arrai. Un **arrai** és una estructura de dades que permet emmagatzemar un nombre fix d'elements del **mateix tipus**. Cada element ocupa una posició determinada i s'hi accedeix mitjançant un **índex**. Amb un únic identificador podem tenir accés a un **conjunt de valors** agrupats. Aquestes agrupacions o arrais poden bé ser de tipus simples o també de tipus compostos.

Per tal d’accedir a cadascun dels elements del arrai s’utilitza un **índex o posició.** La primera posició de tot arrai és la 0 mentre que la segona seria la que té índex 1. Açò pot marejar un poc al principi.

- **Arrai d’enters:** {8,2,14,55,3,7}
- **Arrai de caràcters:** {‘n’,’a’,’t’,’o’}
- **Arrai de cadenes:** {"hola", "ciao", "hi", "allo"}
- **Arrai d'objectes:** PVector [] punts = new PVector[10];
  

### Posició vs valor
És molt important distingir entre **valor i posició.** Mentre que el valor és el contingut de l’arrai en una posició determinada la posició és l’índex que ens permet recorres l’arrai i tot el seu contingut.

<center>
	<img alt="Arrais Posició vs Valor" src="../assets/Tema5/Arrays1.png">
</center>

A l’exemple anterior tenim un arrai de 8 enters, la part superior de color blau ens indica les posicions que van de la 0 a la 7, 8 posicions ens total. Mentre que a la fila inferior trobarem el valor que conté cadascuna de les posicions. Per exemple en la posició 5 (la sisena) de l’arrai tindríem emmagatzemat un valor de 8.

L'índex no és el valor. L'índex indica on està situat un element; el valor és la dada que hi ha en aquella posició.

```java linenums="0"
int [] edats = {18, 20, 19, 21};
// index:  0,  1,  2,  3
// valor: 18, 20, 19, 21
```

Un altre concepte a tenir en compte és la grandària de l’arrai que ens determina el total d’elements que es poden guardar en aquest. En el nostre cas la mida seria de 8.

Però com podem escriure en Java el mateix esquema que es mostra a la figura anterior?

### Declaració i creació
Un arrai en Java és una estructura de dades que ens permet emmagatzemar un conjunt de dades del mateix tipus. La grandària de l’arrai es determina en la seua **creació** i no es permet la seua modificació posterior

```java linenums="1"
tipusBase [] nomArrai;
nomaArrai = new tipusBase[grandària];
```

Alguns exemples:

```java linenums="1"
int [] mes;             // Declarem un arrai mes d'enters (sense espai)
mes = new int [30];     // Creem espai per a 30 elements a l'arrai mes
char [] grups;          // Declarem un arrai de caracters (sense espai assignat)
grups = new char [5];   // Creem espai per a 5 elements
```

Aquesta forma de declarar i inicialitzar arrais es pot fer en una sola línia de la següent forma:

```java linenums="1"
int [] agendaMensual = new int [30];  // Declarem un arrai d'enters i reservem 30 posicions de memòria
```

### Inicialització d'un arrai
Per tal d’accedir a les dades que conté un arrai necessitem l’identificador d’aquest així com també la posició concreta a la qual volem accedir. Per exemple, imaginem un arrai d’enters que es diu números.

```java linenums="1"
int [] parells = new int [5];   // Declarem un arrai d'enters de cinc posicions
parells [] = {2,4,6,8,10};  // Inicialització dels cinc valors

int [] enters = {1, 2, 3, 4, 5};

int [] senars = new int [5];
senars[0] = 1;
senars[1] = 3;
senars[2] = 5;
senars[3] = 7;
senars[4] = 9;
```

A l'exemple anterior hauríem creat un arrai de 5 enters que contindria els nombres parells fins al 10.

!!! danger "Diferència entre declaració creació i inicialització"
	És molt important que coneixeu bé aquests conceptes:

	- **Declaració:** assignació de nom i tipus.
	- **Creació:** reserva d'espai necessari.
	- **Inicialització:** assignació de valors.

Fins ara tots aquests conceptes anaven lligats quan només utilitzavem tipus de dades bàsics, per exemple, quan creavem en un programa nostre una variable de tipus enter, en la mateixa línia anava la declaració (donem nom a la variable), la creació (automaticament es reserva l'espai necessari per al tipus de dades que hem creat) i la inicialització (ja que per defecte i segons el tipus bàsic s'assignava un valor inicial). Però ara amb els arrais la cosa és un poc més complexa. Vegem algun exemple.

```java linenums="1"
int a; 
int [] arrai; 
arrai = new int [10]; 
```

Repassem el codi anterior. A la línia 1 de codi i només amb aquesta línia hem aconseguit:

1. **Declaració:** es declara una variable amb identificador 'a' i de tipus enter
2. **Creació:** automaticament el compilador li reserva l'espai necessari.
3. **Inicialització:** per defecte se li dona valor 0.

Ara si mirem les línies següents podrem observar que:

1. A la línia 2 del codi es produeix la **declaració de l'arrai**. Hem creat l'arrai i li hem assignat identificador però, quants elements pot emmagatzemar?
2. A la línia 3 del codi és on es **crea l'arrai**, és a dir, es reserva espai en memòria.
3. En aquest cas com que el tipus base de l'arrai és enter, la **inicialització** d'aquest vindria implicita en la reserva de memòria assignant-se valor 0 a tots els elements.

Però com poden inicialitzar cadascun dels elements del nostre arrai de forma manual?

### Accés als elements d'un arrai
Una vegada ja tenim la declaració de l’arrai i la seua inicialització, si volem bé accedir al seu contingut o modificar-ho, necessitaríem l’identificador de l’arrai i l’índex al qual volem accedir. És molt important tenir en compte que el primer element d’un arrai en Java està a la posició (índex) 0 i no a la posició 1 com ens indicaria la lògica.

```java linenums="1"
int primerNumero = números [0]; // primerNumero valdria 2
números [0] = 12;  // Canviem el  primer numero de l’arrai
```

I abans de passar al següent apartat introduirem l'atribut **length** dels arrais. En principi com que la declaració i creació dels arrais es fa de forma manual, en tot moment sabem quina és la longitud dels arrais que anem creant però no cal oblidar que també podem accedir a aquesta característica de la segÜent forma:

```java linenums="1"
int [] numeros = new int [10];
println(numeros.length);

for (int i = 0; i < numeros.length; i ++) 
	println(numeros[i]);
```

### Recórrer un arrai
Recórrer un arrai element a element és tan senzill com usar qualsevol de les estructures iteratives que varem veure al Tema 3. Per exemple:

```java linenums="1"
int [] numeros = new int [10];

// Bucle for
for (int i=0; i < 10; i++) {
	println(numeros[i]);
}

// Amb un bucle while
int i = 0;
while (i < 10){
	println(numeros[i]);
	i ++;
}

// Recorrem l'arrai amb un do while
int j = 0;
do {
	arraiEnters[j] = i*10;
	j++;
}
while(j < TAM);
```

??? question "Activitat 501. Declara, crea, inicialitza i consulta"
	=== "Enunciat"
		Escriu un programa en Java utilitzant Processing IDE que cree un arrai 20 enters. Aquest arrai s'inicialitzarà element a element amb el valor retornat per la funció de Processing API, **random**. El valor amb el que s'inicialitzarà cada element de l'arrai estarà entre 0 i 100.

		Has de tindre en compte que la inicialització de l'arrai s'ha de fer al mètode **setup** i no al **draw**.

		Per què creus que la inicialització no s'ha de fer dins de **draw()**?

        Recorre l'arrai i calcula les estadístiques següents:

        - la suma de tots els elements;
        - la mitjana dels valors;
        - el valor màxim;
        - el valor mínim;
        - la quantitat de nombres parells.

        Finalment, mostra per pantalla l'arrai i els resultats obtinguts.

        **Important:** calcula les estadístiques recorrent l'arrai. No utilitzes funcions o mètodes que calculen directament aquests valors.

    === "Rúbrica"
        | Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Creació i inicialització de l'arrai** | Crea un arrai de 20 enters i inicialitza correctament tots els elements amb valors aleatoris entre 0 i 100. | Crea i inicialitza correctament l'arrai, però presenta algun error menor en la grandària o en el rang dels valors. | L'arrai està creat, però només inicialitza una part dels elements o presenta diversos errors en la inicialització. | La creació o inicialització de l'arrai és incorrecta i impedeix el funcionament esperat del programa. | No crea ni inicialitza l'arrai. |
		| **Recorregut de l'arrai** | Recorre correctament tots els elements de l'arrai amb un bucle adequat, sense omissions ni accessos fora dels límits. | Recorre correctament l'arrai, però presenta algun error menor que no afecta significativament el resultat. | Recorre l'arrai de manera parcial o presenta errors en la variable de control o en els límits. | El recorregut és incorrecte i impedeix calcular adequadament les estadístiques. | No recorre l'arrai. |
		| **Càlcul de la suma i la mitjana** | Calcula correctament la suma de tots els elements i la mitjana, utilitzant un tipus de dada adequat per conservar els decimals. | Calcula correctament la suma i la mitjana, però presenta algun error menor en el tipus de dada o en la presentació del resultat. | Calcula correctament només una de les dues estadístiques o presenta errors en el càlcul de la mitjana. | Els càlculs són incorrectes i els resultats obtinguts no són coherents amb l'arrai. | No calcula ni la suma ni la mitjana. |
		| **Càlcul del màxim i el mínim** | Determina correctament el valor màxim i el valor mínim de l'arrai mitjançant el seu recorregut. | Determina correctament el màxim i el mínim, però presenta algun error menor en la implementació. | Calcula correctament només un dels dos valors o necessita modificacions per funcionar en tots els casos. | El càlcul del màxim i el mínim és incorrecte. | No calcula el màxim ni el mínim. |
		| **Comptatge dels nombres parells** | Compta correctament tots els nombres parells de l'arrai mitjançant una condició adequada. | Compta correctament els nombres parells, però presenta algun error menor en la implementació. | El comptatge funciona només en alguns casos o presenta errors en la condició utilitzada. | El comptatge és incorrecte i no reflecteix la quantitat real de nombres parells. | No compta els nombres parells. |
		| **Visualització dels resultats** | Mostra de manera clara l'arrai i totes les estadístiques calculades, identificant cada resultat. | Mostra l'arrai i les estadístiques, però alguna informació no està clarament identificada o presentada. | Mostra només una part de l'arrai o de les estadístiques calculades. | La visualització és incorrecta o no permet identificar adequadament els resultats. | No mostra els resultats. |
		| **Organització i comentaris del codi** | El codi està ben estructurat, és llegible i incorpora comentaris útils per explicar les parts més rellevants. | El codi està ben organitzat i és llegible, encara que els comentaris podrien millorar-se. | El codi presenta certa desorganització o manca comentaris en parts rellevants. | El codi és difícil de seguir per una organització deficient i/o per la manca de comentaris. | El codi és desorganitzat, incoherent o pràcticament incomprensible. |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act501.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

### Arrais de caracters
Un arrai que conté caràcters en lloc de números funciona d’una forma molt semblant al que s’ha explicat en els apartats anteriors. Es pot veure de forma senzilla a l’exemple que vos mostrem a continuació.

```java linenums="1"
// Declaració de l’arrai vocals que contindrà un total de 5 posicions en memòria
char vocals = new char [5];

// Inicialització de l'arrai amb les vocals de l'alfabet.
vocals [] = {‘a’,’e’,’i’,’o’,’u’} 

// Accés a l'element primer (0) de l'arrai per modificar el seu valor
vocals [0] = ‘z’;
```

??? question "Activitat 502. Arrai de caracters"
	=== "Enunciat"
		Partint d'un arrai de 10 nombres enters i un arrai de 5 caràcters ja creats i inicialitzats al teu programa:

    	1. **Visualització dels arrais:** Utilitzant bucles for directament al teu codi principal (dins de setup()), recorre ambdós arrais i mostra'ls per pantalla (o per consola utilitzant print() / println()) de manera clara i ordenada. Si ho prefereixes, pots emprar les coordenades x i y al canvas per dibuixar visualment cada element.

    	2. **Traça i depuració pas a pas:** Dins del mateix bucle de recorregut, afig instruccions println() de depuració per fer un seguiment detallat del comportament del bucle. Assegura't de mostrar a la consola:

        - El valor actual de la variable de control (per exemple, i) a cada iteració.
	    - Quin element exacte de l'arrai s'està consultant en eixe moment (array[i]).
        - Com s'arriba a la condició de finalització del bucle.

    	3. **Documentació i Conclusió:** Escriu un comentari de documentació al codi on expliques breument les teues conclusions sobre com s'han de gestionar els límits d'un arrai per evitar errors de tipus ArrayIndexOutOfBoundsException.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Declaració i ús lineal dels arrais** | Declara i utilitza correctament tant l'arrai d'enters com el de caràcters de manera lineal al codi principal, sense necessitat de crear mètodes externs. | Utilitza correctament els arrais, amb algun petit detall menor en la declaració o estructura. | Utilitza només un dels arrais o presenta errors en la seua manipulació bàsica. | La manipulació dels arrais és incorrecta. | No empra arrais. |
		| **Recorregut i visualització** | Recorre amb precisió i sense errors de límits ambdós arrais mitjançant bucles, mostrant-los de forma clara. | Recorre i mostra els arrais correctament, tot i que la presentació o format és millorable. | El recorregut és parcial o només mostra un dels arrais. | El recorregut és incorrecte o genera errors d'execució. | No recorre els arrais. |
		| **Traça i ús de println()** | Utilitza println() de manera molt eficaç per reflectir el valor de i, l'element consultat i la condició de finalització. | Utilitza println() per fer la traça, però li falta algun detall menor de seguiment. | Fa algun intent d'emprar println(), però la traça és molt incompleta o confusa. | Utilitza missatges de depuració inadequats o sense relació amb el bucle. |  No utilitza println() per a la traça.|
		| **Comentaris i conclusió** | Aporta un comentari de documentació clar i ben estructurat amb conclusions tècniques correctes sobre els límits dels arrais. | Aporta una conclusió correcta, encara que podria estar més desenvolupada. | La conclusió és superficial o presenta alguna interpretació poc precisa. | La conclusió és incorrecta o no guarda relació amb la traça realitzada. | No inclou cap conclusió ni comentari. |
		| **Organització i format del codi (.pde)** | Codi net, ben estructurat, amb identació impecable i lliurat en el format correcte. | Codi llegible amb algun petit error estètic o de format menor. | Codi poc estructurat o difícil de seguir en algunes parts. | Codi molt desordenat o amb problemes greus de sintaxi. | Codi incomplet o incoherent. |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act502.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

### Arrais com a paràmetres
Un arrai es pot passar com a paràmetre d'un mètode. El mètode rep una referència al mateix array, de manera que pot consultar-ne o modificar-ne els elements.

```java linenums="1"
void mostraArray(int[] dades) {

    for (int i = 0; i < dades.length; i++) {
        println(dades[i]);
    }
}
```

```java linenums="1"
int[] numeros = {4, 8, 15, 16, 23, 42};

mostraArray(numeros);
```

No passa el mateix si passem un element concret de l’arrai, en aquest cas a l’igual que amb els altres paràmetres, aquests es passen per valor, per tant les  modificacions o canvis que es produeixen dins del mètode no afectaran fora d’aquest.

??? question "Activitat 503. El joc del penjat"
	=== "Enunciat"
		L'objectiu d'aquesta activitat és tancar el bloc d'arrais unidimensionals posant en pràctica la manipulació de vectors, bucles i estructures condicionals mitjançant la creació d'una versió simplificada del clàssic Joc del Penjat a Processing IDE.

		Pots estructurar el teu programa seguint aquests passos:

	    **Definició dels Arrais de Caràcters:**

        - Declara un arrai de caràcters (char[]) que emmagatzeme la paraula secreta que l'usuari ha d'endevinar (per exemple: char[] paraulaSecreta = {'p', 'r', 'o', 'g', 'r', 'a', 'm', 'a'};).
        - Declara un segon arrai de caràcters de la mateixa longitud que representarà l'estat actual de la paraula que es va mostrant per pantalla, inicialitzat completament amb guions baixos ('_') (per exemple: char[] estatActual = {'_', '_', '_', '_', '_', '_', '_', '_'};).

    	**Simulació d'Intents i Cerca:**

        - Defineix una variable que simule una lletra provada per l'usuari (p. ex., char lletraProvada = 'r';).
        - Recorre l'arrai de la paraula secreta mitjançant un bucle for per comprovar si la lletraProvada coincideix amb algun dels caràcters.
        - Si hi ha coincidència, actualitza l'arrai estatActual substituint el guió baix corresponent per la lletra encertada en eixa mateixa posició.

    	**Control d'Errors i Visualització:**

        - Incorpora un comptador d'intents fallits o vides restants.
        - Mostra per la consola (print() / println()) o dibuixa de forma clara al llenç l'evolució de l'arrai estatActual a cada pas.
        - Mostra un missatge final si l'usuari ha completat tota la paraula (victòria) o si s'han esgotat els intents (derrota).

    	**Documentació:**

        - Inclou una capçalera formal Javadoc al començament del fitxer .pde amb el teu nom (@author), la versió i la data, així com comentaris explicatius dins del codi que detallen com s'actualitzen els arrais a cada iteració.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Estructura i creació dels arrais** | Declara i inicialitza correctament tant l'arrai de la paraula secreta com l'arrai d'estat (estatActual) amb la longitud adequada i guions baixos. | Declara els arrais correctament, però amb algun petit error menor en la inicialització o tipus. | Crea els arrais de manera incompleta o amb dimensions incorrectes que no coincideixen. | La declaració dels arrais de caràcters presenta errors greus. | No utilitza arrais de caràcters. |
		| **Recorregut i comprovació de lletres** | Recorre eficaçment l'arrai amb un bucle per comprovar si la lletra introduïda existeix a la paraula secreta, sense errors de límits. | Recorre l'arrai i comprova la lletra amb algun error menor en la lògica del bucle. | El recorregut o la comprovació de la lletra funciona només de manera parcial. |  La lògica de recorregut i cerca és incorrecta.| No recorre cap arrai. |
		| **Actualització de l'estat del joc** | Actualitza correctament l'arrai d'estat substituint els guions baixos per la lletra encertada a les posicions correctes. | Actualitza l'estat, però amb algun petit error d'índex o visualització. | Actualitza l'estat de manera incorrecta o només en algun cas aïllat. | No aconsegueix actualitzar l'arrai d'estat de la paraula. | No realitza l'actualització. |
		| **Control de flux, vides i missatges** | Gestiona adequadament els intents/errors, comprova les condicions de victòria/derrota i mostra missatges clars per consola o pantalla. | Gestiona els intents i missatges amb algun petit detall de control millorable. | El control de flux o d'errors és molt bàsic i presenta fallades en les condicions de finalització. | El control del joc és incorrecte o no contempla victòria/derrota. | No controla el flux del joc. |
		| **Comentaris i qualitat del codi (.pde)** | Codi net, ben indentat, amb capçalera Javadoc completa (@author, @version, @since) i comentaris útils explicatius. | Codi net i llegible, amb comentaris correctes però mancat d'alguna etiqueta Javadoc. | Codi poc estructurat, amb escassos comentaris o desorganitzat. | Codi molt desordenat, difícil de seguir i sense comentaris rellevants. | Codi incomplet o sense cap mena de comentari. |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act503.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

## Arrais multidimensionals

!!! success "Criteris d'avaluació associats"
    - [x] RA6.1. S'han escrit programes que utilitzin arrais.

Fins ara hem estan utilitzant arrais d’una sola dimensió, coneguts també com vectors. Aquests arrais es recorren amb ajuda d’un sol índex (tenen una sola dimensió). En aquest apartat estudiarem arrais de més d’una dimensió per als que necessitarem més d’un índex a l’hora de ser recorreguts. 

Els arrais multidimensionals més comuns són els de dues dimensions o bidimensionals, també coneguts com matrius. És comú representar aquest tipus de dades com una taula composta per una sèrie de files i columnes:

|     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- |
| 0,0 | 0,1 | 0,2 | 0,3 | ... | 0,N |
| 1,0 | 1,1 | 1,2 | 1,3 | ... | 1,N |
| 2,0 | 2,1 | 2,2 | 2,3 | ... | 2,N |
| ... | ... | ... | ... | ... | ... |
| N,0 | N,1 | N,2 | N,3 | ... | N,N |

Al contrari del que passava amb els arrais d’una sola dimensió on només necessitavem un índex per accedir al valor, en els arrais de dues dimensions com el de l’exemple anterior, necessitarem dos índex per accedir al valor de l’arrai.

Les matrius, com es coneixen els arrais bidimensionals es forme per files i columnes.

### Declaració i creació d'un arrai multidimensional

Per tal de declarar una matriu en java, és a dir, un arrai de dues dimensions, ho farem de la següent forma:Ç

```java linenums="1"
tipusBase [][] matriu;
```

Si es fixeu, mentre quan declaravem un arrai d’una sola dimensió utilitzavem només un parell de claudàtors: 

```java linenums="1"
tipusBase [] arrai;
```
Ara que volem crear una matriu (arrai de dues dimensions) utilitzarem dos parells de claudàtors.

És fàcil deduir que si volguerem declarar un arrai de tres dimensions, hauriem d’utilitzar tres parells de claudàtors.

Amb aquesta instrucció el que estem fent es declarar la matriu però no li hem dit quina grandària tindrà. Eixa és la diferència entre declaració i creació. Per tal de crear, és a dir, reservar espai per a la nostra matriu, hem de fer el següent:
Codi incomplet o sense cap mena de comentari.
```java linenums="1"
tipusBase [][] matriu = new tipusBase[n][m];
```

On n i m són valors enters que ens indiquen la grandària de cada dimensió. 
Per exemple, per declarar i crear una matriu d’enters de 5 files i 10 columnes fariem el següent:

```java linenums="1"
int [][] matriuEnters;
matriuEnters = new int [5][10];
// També ho podriem fer en una sola instrucció
int [][] matriuEnters = new int [5][10];
```

!!! warning "Què és cada índex?"
	Quan fem una declaració com la següent en Java:

	```java linenums="1"
	int [] matriu = new int [3][9];
	```

	El primer índex, el 3, indica el nombre total de files mentre que el 9 ens indica el nombre total de columnes que té la nostra matriu.

### Inicialització d'un arrai multidimensional
El procés d’inicialització d’un arrai, dona igual les dimensions que tinga, consisteix en donar-li valor a les cel·les que inicialment estarien inicialitzades amb tipus per defecte del tipus base escollit. Per exemple, amb les matrius que estem declarant i creant, que són matrius amb tipus base **enter**, el seu valor inicial seria zero i no buit.

Per tal d’inicialitzar-la element a element hauriem d’executar les següents sentències:

```java linenums="1"
for (int i = 0; i < FILES; i ) {
	for (int j=0; j< COLUMNES; j++ ) {
		arrai [i][j] = 0;
	}
}
```

### Accés als elements d'un arrai multidimensional
Per accedir a una dada en un arrai multidimensional hem de coneixer els índex de posició d’aquest. En un arrai de dues dimensions, per accedir a una dada s’ha d’indicar la fila i la columna d’on es troba aquesta informació.

Per exemple, imaginem que tenim la següent taula (arrai de dues dimensions)

|    |    |    |    |    |    |
|----|----|----|----|----|----|
| 12 | 13 |  5 |  9 | 22 | 14 |
| 21 | 11 |  8 | 56 | 23 |  7 |
|  6 | 10 | 32 | 36 | 24 | 99 |
| 78 | 55 | 57 | 79 | 18 | 14 |

I volem que em mostre per pantalla els elements que formen part de la segona fila. Mira el següent codi:

```java linenums="1"
for (int i=0; i < COLUMNES; i ++)
	println(matriuEnters[1][i]);
```

### Recórrer un arrai multidimensional
Si et fixes en el codi anterior, veuràs que existeix una constant **COLUMNES** que ens indicaria el total de columnes amb el que hem inicialitzat la matriu d'enters, però igual que passava amb els arrais d'una sola dimensió, seria més professional usar l'atribut **length** com es mostra a continuació:

```java linenums="1"
for (int i=0; i < matriu[1].length; i ++)
	println(matriuEnters[1][i]);
```

Finalment si volem usar l'atribut **length** per recórrer tota la matriu de dues dimensions, també podriem fer el següent:

```java linenums="1"
for (int i=0; i < matriu.length; i ++)
	for (int j=0; j < matriu[i].length; j ++)
		println(matriuEnters[i][i]);
```

Igual que varem fer amb els arrais d'una dimensió, farem una traça per consolidar coneixements i abans de passar a activitats amb més entitat.

??? question "Activitat 504. Representació gràfica, estadístiques i anàlisi de matrius"
	=== "Enunciat"
		En aquesta activitat integrarem la visualització gràfica d'una matriu, el processament analític de les seues dades i la depuració del seu recorregut mitjançant bucles imbricats.

		**Creació i Inicialització de la Matriu:** Declara, crea i inicialitza una matriu bidimensional d'enters amb valors aleatoris o fixos.

		**Representació Gràfica Elegants:** Utilitzant bucles imbricats for i funcions de Processing, representa cada element de la matriu de forma visual al llenç (per exemple, com una graella de quadrats on el color canvie segons el valor de la cel·la o si el nombre és parell/senar).
		
		**Càlcul Estadístic i de Columnes:** Durant el recorregut de la matriu, calcula de manera transparent (o mostrant-ho per consola):
		
		- La suma total de tots els elements.
		- El valor màxim de la matriu.
		- El comptatge dels nombres parells.
		- La suma individual dels elements de cada columna.
		
		**Traça de Depuració i Conclusió (println):** Afig instruccions println() dins dels bucles per fer un seguiment dels índexs i (files) i j (columnes), mostrant exactament quin element matriu[i][j] s'està consultant a cada iteració i observant com finalitzen els bucles. Escriu un comentari de documentació final al codi amb les teues conclusions sobre el comportament dels bucles imbricats en matrius bidimensionals.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Estructura i recorregut de la matriu** | Declara, inicialitza i recorre correctament la matriu mitjançant bucles imbricats adequats, sense errors de límits. | Recorre correctament la matriu amb algun petit error menor en els índexs. | Recorre la matriu de manera parcial o confon els límits de files i columnes. | El recorregut de la matriu és incorrecte. | No recorre la matriu. |
		| **Representació gràfica** | Representa la matriu de manera clara, elegant i coherent al llenç (usant quadrats, colors dinàmics, posicions ben calculades). | Representa la matriu correctament, amb algun aspecte visual o estètic millorable. | La representació permet veure la graella però presenta errors de posició o colors poc clars. | La representació gràfica és incorrecta o confusa. | No representa la matriu gràficament. |
		| **Càlculs estadístics i de columnes** | Calcula amb precisió la suma total, el màxim, els parells i la suma independent de cada columna. | Calcula la majoria d'estadístiques amb algun error menor en alguna columna o tipus de dada. | Calcula només una part de les operacions sol·licitades. | Els càlculs realitzats són majoritàriament incorrectes. | No calcula cap estadística. |
		| **Traça i ús de println()** | Utilitza println() eficaçment per reflectir els valors de i, j, l'element matriu[i][j] consultat i la finalització dels bucles. | Realitza la traça i depuració amb algun detall menor omès. | La traça és molt incompleta o confusa quant als índexs. | Utilitza missatges de depuració inadequats. | No realitza cap traça. |
		| **Comentaris i qualitat del codi (.pde)** | Codi net, ben estructurat, indentat i amb un comentari de documentació formal i conclusions clares. | Codi net i llegible, amb comentaris suficients però conclusions simples. | Codi desordenat o amb escassos comentaris explicatius. | Codi molt desordenat i difícil de seguir. | Codi incomplet o sense comentaris. |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act504.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}
		
## Arrays de tres dimensions

!!! success "Criteris d'avaluació associats"
    - [x] RA6.1. S'han escrit programes que utilitzin arrais.

Fins ara hem treballat amb arrays d'una i dues dimensions. En un array d'una dimensió necessitàvem un índex per accedir a cada element, mentre que en un array de dues dimensions necessitàvem dos índexs: un per indicar la fila i un altre per indicar la columna.

També podem crear arrays de més dimensions. En aquest apartat veurem breument els **arrays de tres dimensions**, que necessiten tres índexs per accedir a cadascun dels seus elements.

Podem imaginar un array de tres dimensions com un conjunt de matrius bidimensionals superposades. Per exemple, podríem tenir diverses taules, i cada taula estaria formada per files i columnes.

En un array de tres dimensions, els tres índexs poden representar:

* la matriu o capa,
* la fila,
* la columna.

Per exemple, en `dades[2][3][4]`:

* `2` indica la tercera capa o matriu;
* `3` indica la quarta fila;
* `4` indica la cinquena columna.

Recorda que, igual que en els arrays d'una i dues dimensions, els índexs comencen sempre en `0`.

### Declaració i creació

Per declarar un array de tres dimensions utilitzarem tres parells de claudàtors:

```java linenums="1"
tipusBase[][][] nomArray;

// Per exemple:

int[][][] dades;
```

Aquesta instrucció declara la variable `dades`, però encara no crea l'array. Per crear-lo, hem d'indicar la grandària de cadascuna de les tres dimensions:

```java linenums="1"
int[][][] dades = new int[3][4][5];
```

En aquest cas tenim:

* `3` capes o matrius;
* `4` files en cada capa;
* `5` columnes en cada fila.

Per tant, l'array conté:

```text
3 × 4 × 5 = 60 elements
```

També podem separar la declaració i la creació:

```java linenums="1"
int[][][] dades;
dades = new int[3][4][5];
```

### Inicialització i accés

Podem inicialitzar un array de tres dimensions indicant els seus valors directament:

```java linenums="1"
int[][][] dades = {
    {
        {1, 2, 3},
        {4, 5, 6}
    },
    {
        {7, 8, 9},
        {10, 11, 12}
    }
};
```

En aquest exemple tenim:

* 2 capes;
* 2 files en cada capa;
* 3 columnes en cada fila.

Per accedir a un element necessitem tres índexs:

```java linenums="1"
int valor = dades[0][1][2];
```

En aquest cas estem accedint a:

* la capa `0`;
* la fila `1`;
* la columna `2`.

El valor obtingut és `6`.

També podem modificar un element de la mateixa manera:

```java linenums="1"
dades[1][0][1] = 20;
```

Ara el valor de la posició `[1][0][1]` serà `20`.

### Recorregut d'un array de tres dimensions

Per recórrer tots els elements d'un array de tres dimensions necessitarem tres bucles, un per cadascuna de les dimensions:

```java linenums="1"
for (int i = 0; i < dades.length; i++) {
    for (int j = 0; j < dades[i].length; j++) {
        for (int k = 0; k < dades[i][j].length; k++) {
            println(dades[i][j][k]);
        }
    }
}
```

El primer bucle recorre les capes, el segon les files i el tercer les columnes.

Podem representar el recorregut de la manera següent:

```text
i → capa
 j → fila
  k → columna

dades[i][j][k]
```

Per exemple, per a:

```java
int[][][] dades = new int[2][3][4];
```

el recorregut serà:

```text
capa 0
    fila 0 → columnes 0, 1, 2, 3
    fila 1 → columnes 0, 1, 2, 3
    fila 2 → columnes 0, 1, 2, 3

capa 1
    fila 0 → columnes 0, 1, 2, 3
    fila 1 → columnes 0, 1, 2, 3
    fila 2 → columnes 0, 1, 2, 3
```

### Grandària de les dimensions
Igual que en els arrays bidimensionals, podem utilitzar la propietat `length` per conèixer la grandària de cada dimensió.

```java linenums="1"
dades.length; // Indica el nombre de capes.
dades[i].length // Indica el nombre de files de la capa `i`.
dades[i][j].length // Indica el nombre de columnes de la fila `j` de la capa `i`.
```

Per això, quan recorrem un array de tres dimensions, és preferible utilitzar `length`:

```java linenums="1"
for (int i = 0; i < dades.length; i++) {
    for (int j = 0; j < dades[i].length; j++) {
        for (int k = 0; k < dades[i][j].length; k++) {
            println(dades[i][j][k]);
        }
    }
}
```

D'aquesta manera, els bucles s'adapten a la grandària real de l'array.

!!! danger "Important" 
	Els arrays de tres dimensions són una extensió del mateix concepte que ja coneixem. La diferència principal és que ara necessitem **tres índexs** i, per recórrer-los, normalment utilitzarem **tres bucles niats**.

??? question "Activitat 505. Un sudoku simple"
	=== "Enunciat"
		El següent codi és un mètode que s'encarrega d'emplenar una matriu de 9x9 seguint la lògica del sudoku

		```java linenums="1"
		void inicialitzaArraiSudoku (int [][] arraiSudoku ) {
			// Primera fase: inicialitzem la matriu
			for(int fil=0; fil < 9; fil ++) {
				for(int col=0; col < 9; col ++) {
				if (fil == 0 || fil == 3 || fil == 6) 
					arraiSudoku[fil][col] = (col + fil/3)%9+1;
				else if ((fil > 0 && fil < 3) || (fil > 3 && fil < 6) || (fil > 6 && fil < 9))
					arraiSudoku[fil][col] = (arraiSudoku[(fil/3)*3][col]+3*fil-1)%9+1;
				}
			}
			
			// Segona fase: barallem files
			for(int fil = 0; fil < 9; fil += 3) {
				int f1, f2;
				do {
				f1 = (int)random(fil,fil+3);
				f2 = (int)random(fil,fil+3);
				}
				while(f1 == f2);
				
				for (int col=0; col < 9; col ++) {
				int aux = arraiSudoku[f1][col];
				arraiSudoku[f1][col] = arraiSudoku[f2][col];
				arraiSudoku[f2][col] = aux;
				}
			}
			
			// Tercera fase: barallem les columnes
			for(int col = 0; col < 9; col += 3) {
				int c1, c2;
				do {
				c1 = (int)random(col,col+3);
				c2 = (int)random(col,col+3);
				}
				while(c1 == c2);
				
				for (int fil=0; fil < 9; fil ++) {
				int aux = arraiSudoku[fil][c1];
				arraiSudoku[fil][c1] = arraiSudoku[fil][c2];
				arraiSudoku[fil][c2] = aux;
				}
			}
			
			// Quarta fase: intercanviem dues files de submatrius 
			int sm1, sm2;
			do {
				sm1 = (int)random(0,3);
				sm2 = (int)random(0,3);
			}
			while(sm1 == sm2);
			
			for (int i = 0; i < 3; i ++) {
				for(int j = 0; j < 9; j ++) {
				int val1 = 3*sm1+i;
				int val2 = 3*sm2+i;
				int aux = arraiSudoku[val1][j];
				arraiSudoku[val1][j] = arraiSudoku[val2][j];
				arraiSudoku[val2][j] = aux;
				}
			}
		}
		```

		Escriu un programa utilitzant Processing IDE que et mostre un Sudoku per pantalla, que permeta al jugador emplenar les cel·les buides i que comprove si el número escollit es vàlid o no.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
        |---|---|---|---|---|---|
        | **Ús correcte de la matriu 9x9** | Utilitza correctament la matriu bidimensional, amb recorreguts eficients i sense errors d’índex | La matriu funciona correctament amb petits errors no crítics | Hi ha errors puntuals en accessos o recorreguts | La matriu presenta errors greus de funcionament | No utilitza correctament una matriu 9x9 |
		| **Generació del Sudoku** | El Sudoku es genera correctament i sempre compleix les regles | El Sudoku funciona quasi sempre correctament | La generació és parcialment funcional | El Sudoku presenta errors freqüents | No genera un Sudoku vàlid |
		| **Representació gràfica** | El tauler és clar, alineat i fàcil d’utilitzar | La representació és funcional amb detalls millorables | La interfície és poc clara però usable | La representació dificulta el joc | No hi ha representació funcional |
		| **Interacció amb l'usuari** | Permet seleccionar i editar cel·les correctament amb bona resposta visual | La interacció funciona amb errors menors | Només permet algunes interaccions bàsiques | La interacció és incorrecta o molt limitada | No hi ha interacció funcional |
		| **Validació de moviments** | Comprova correctament files, columnes i submatrius | Detecta la majoria d’errors | La validació és incompleta | La validació és incorrecta | No valida moviments |
		| **Modularització del codi** | El programa està ben estructurat en funcions reutilitzables i coherents | Existeix una estructura acceptable amb certa modularitat | La modularització és limitada | El codi està poc organitzat | Tot el codi és incoherent o desorganitzat |
		| **Resultat final** | Excel·lent | Notable | Bé | Insuficient | Inexistent o Incoherent |
		| **Qualitat i legibilitat** | Variables clares, comentaris útils i bona indentació | El codi és majoritàriament llegible | El codi és difícil de seguir en alguns punts | El codi és confús i poc llegible | El codi és incomprensible o incorrecte |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act505.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

## Collections Framework
!!! success "Criteris d'avaluació associats"
    - [x] RA6.2. S'han reconegut les llibreries de classes relacionades amb tipus de dades avançats.
	- [X] RA6.5. S'han reconegut les característiques i avantatges de cadascuna de les col·leccions de dades disponibles.

Java Collections Framework es el framework de Java que s'encarrega de gestionar tots els tipus de col·leccions que suporta el llenguatge Java. A les seues primeres versions tenia una estructura bastant senzilla però amb el pas del temps s'han anat ampliant els elements. 

En aquest apartat veurem una part significativa del framework.

### Dels arrays a les col·leccions
Fins ara hem treballat amb **arrais**, una estructura de dades que ens permet emmagatzemar diversos elements del mateix tipus.  Els arrays són molt útils quan coneixem per endavant la quantitat d'elements que necessitem. Per exemple:

```java linenums="1"
int[] temperatures = new int[7];
```

En aquest cas hem creat un array amb espai per a 7 valors enters. Però què passa si **no sabem quants elements necessitarem?.** Una de les principals característiques dels arrays és que la seua **grandària queda determinada quan es creen**. Per exemple:

```java linenums="1"
int[] numeros = new int[10];  // Aquest arrai pot contenir 10 elements.
```

Una vegada creat, no podem simplement ampliar-lo perquè necessitem 11 elements:

```java
numeros.length = 11; // Això no és possible
```

Si necessitem un array més gran, hem de crear-ne un de nou i copiar-hi els elements de l'antic.

```java linenums="1"
int[] numeros = new int[10];

// ... tenim els 10 elements ocupats ...

int[] nousNumeros = new int[20];

for (int i = 0; i < numeros.length; i++) {
    nousNumeros[i] = numeros[i];
}
```

Aquesta operació és possible, però resulta poc còmoda si necessitem afegir o eliminar elements sovint. Però, **i si necessitem afegir i eliminar elements?**

Imaginem un programa que manté una llista de persones inscrites a una activitat. Al principi podem tenir:

```text
Anna
Pau
Maria
```

Posteriorment s'hi pot afegir Joan i també pot abandonar l'activitat Maria. Doncs amb un array, la grandària està fixada i hem de gestionar nosaltres aquestes situacions. Necessitem, per tant, estructures de dades que ens permeten treballar de manera més flexible amb conjunts d'elements i és ací on apareixen les **col·leccions**.

### Què és una col·lecció?

Una col·lecció és una estructura que permet **agrupar i gestionar diversos objectes**. Les col·leccions de Java proporcionen operacions per treballar amb els elements que contenen, com ara:

* Afegir elements;
* Eliminar elements;
* Consultar elements;
* Comprovar si contenen un determinat element;
* Conèixer quants elements contenen;
* Recórrer els elements.

A diferència dels arrays, moltes col·leccions poden **canviar de grandària durant l'execució del programa**. Per exemple, conceptualment podem tenir una col·lecció que comença buida:

```text
[]                  // Creem una llista buida
[Anna]              // Afegim a Anna a la llista
[Anna, Pau]         // Afegim a Pau a la llista
[Anna, Pau, Maria]  // I a Maria a la llista
```

No hem hagut de decidir inicialment quants elements tindrà.

### Arrays i col·leccions

Els arrays i les col·leccions no són exactament el mateix i cadascun té les seues característiques.

| Arrays                                   | Col·leccions                                           |
| ---------------------------------------- | ------------------------------------------------------ |
| Grandària fixa                           | Normalment grandària variable                          |
| Poden contenir tipus primitius           | Treballen amb objectes                                 |
| Sintaxi pròpia de Java                   | Formen part del Collections Framework                  |
| Accés mitjançant índex                   | Depén del tipus de col·lecció                          |
| Molt adequats quan coneixem la grandària | Molt adequades quan la quantitat d'elements pot variar |

!!! danger "Important"
	Les col·leccions no substitueixen sempre els arrays. Hi ha situacions en què un array és una opció adequada.

### Una qüestió important: els tipus primitius
Les col·leccions de Java treballen amb **objectes**, no directament amb tipus primitius com `int`, `double` o `char`. Per això, quan necessitem emmagatzemar enters en una col·lecció, utilitzarem la classe `Integer` en lloc del tipus primitiu `int`.

Per exemple:

```java linenums="1"
int numero = 10;
Integer altreNumero = 20;
```

Java facilita aquesta conversió automàticament en molts casos mitjançant l'**autoboxing** i l'**unboxing**. No aprofundirem encara en aquest mecanisme. El treballarem quan comencem a utilitzar les col·leccions. Però sembla prou intuitiu el que fa.

### Per què necessitem diferents tipus de col·leccions?
No totes les dades s'organitzen de la mateixa manera ja que en alguns casos ens interessa mantenir els elements **en un ordre determinat** i poder accedir-hi segons la seua posició mentre que en altres casos ens interessa principalment evitar elements duplicats. També podem necessitar una estructura on cada element estiga associat a una **clau**. Per això Java no proporciona una única col·lecció, sinó diferents estructures amb característiques i comportaments diferents. En el següent apartat veurem com Java organitza aquestes estructures.

### Col·leccions disponibles a Java
Java proporciona un conjunt de classes i interfícies per treballar amb col·leccions d'objectes. Aquest conjunt rep el nom de **Java Collections Framework**. El Collections Framework proporciona estructures de dades preparades per emmagatzemar, consultar i manipular grups d'elements. Entre les estructures més importants trobem:

```mermaid
classDiagram
	Iterable <|-- Collection
	Collection <|-- List
	Collection <|-- Queue
	Collection <|-- Set
	List <|.. ArrayList
	List <|.. LinkedList
	List <|.. Vector
	List <|.. Stack
	Queue <|--Deque
	Queue <|..PriorityQueue
	Set <|-- SortedSet
	Set <|.. HashSet
    Set <|.. LinkedHashSet
	SortedSet <|.. TreeSet
	Deque <|.. arraiDeque
```

Aquesta representació és només una aproximació per entendre les principals famílies. El Collections Framework conté moltes més interfícies i implementacions. Cada tipus respon a unes necessitats diferents.

### List
Una `List` representa una col·lecció **ordenada** d'elements. Els elements mantenen una posició i poden existir elements repetits. Per exemple:

```text
[Anna, Pau, Maria, Pau]
```

En aquesta llista `Pau` apareix dues vegades. Una de les implementacions més utilitzades de `List` és `ArrayList`. Més endavant treballarem aquesta estructura amb detall.

### Set

Un `Set` representa una col·lecció en què **no es permeten elements duplicats**. Per exemple, si intentem afegir:

```text
Anna
Pau
Anna
Maria
```

el conjunt contindrà:

```text
Anna
Pau
Maria
```

Els `Set` són útils quan ens interessa treballar amb elements únics. Algunes implementacions de `Set` són `HashSet` i `TreeSet`. No les estudiarem encara en profunditat.

### Queue

Una `Queue` representa una estructura pensada per gestionar elements que esperen ser processats. Un exemple habitual és una cua de persones:

```text
[Anna, Pau, Maria, Joan]
```

Anna és la primera persona de la cua i Joan l'última. Les cues són especialment útils en situacions en què els elements s'han de processar seguint un determinat ordre. Entre les implementacions i interfícies relacionades amb les cues trobem `Queue` i `Deque`.

### Map

Un `Map` és diferent de les col·leccions anteriors. En lloc de treballar simplement amb una seqüència d'elements, un `Map` associa **claus amb valors**. Per exemple:

```text
"DNI001" → "Anna"
"DNI002" → "Pau"
"DNI003" → "Maria"
```

Podem utilitzar la clau per localitzar el valor associat. Una implementació molt habitual és `HashMap`.

!!! danger "Important" 
	`Map` forma part del Collections Framework, però no és una subinterfície de `Collection`. Té una estructura basada en parelles **clau-valor**.

### Quina col·lecció utilitzarem?

No existeix una col·lecció que siga la millor per a totes les situacions. La decisió depèn de les operacions que necessitem fer.

| Necessitat                                  | Estructura |
| ------------------------------------------- | ---------- |
| Elements ordenats i amb posició             | `List`     |
| Elements sense duplicats                    | `Set`      |
| Elements que s'han de processar com una cua | `Queue`    |
| Relacionar claus i valors                   | `Map`      |

En aquest tema començarem per les `List` i, concretament, per `ArrayList`. A partir d'aquest moment aprendrem a crear una `ArrayList`, afegir-hi elements, consultar-los, modificar-los, eliminar-los i recórrer-la.

??? question "Activitat 506. Array o col·lecció? Decidint l'estructura de dades adequada"
	=== "Enunciat"
		Fins ara has treballat a fons amb vectors i matrius (arrays) i acabes de coneixer les principals famílies del Collections Framework en Java (List, Set, Queue, Map). En programació real, triar l'estructura de dades correcta és una de les decisions més importants per garantir l'eficiència i la neteja del codi.

		En aquesta activitat hauràs d'analitzar diferents situacions reals i decidir quina estructura s'adapta millor a cada escenari.

		**Part 1. Analisi de casos pràctics"
		Per a cadascun dels següents casos, respon de manera raonada:
		1. La quantitat d'elements és fixa o pot variar?
		2. Necessitem accedir als elements mitjançant una posició/índex?
		3. Es poden repetir els elements?
		4. Necessitem associar una clau amb un valor?
		5. Quina estructura utilitzaries? (Tria entre: Array, List, Set, Queue o Map)

		Explica breument el motiu de la teua elecció.

		| Situació | |  |
		|---|---|---|
		| **Cas** | **Descripció** | |
		| 1 | Una classe té exactament 25 alumnes i volem guardar la nota de cadascun d'ells en una mida tancada. |  |
		| 2 | Un torneig permet inscriure participants fins al moment de començar. Els participants es poden afegir i també poden cancel·lar la inscripció en qualsevol moment. |  |
		| 3 | Una botiga necessita guardar els codis dels productes disponibles. Cada codi ha de ser únic i no es poden repetir sota cap concepte. |  |
		| 4 | Una aplicació ha de gestionar una cua de persones que esperen per ser ateses. La primera persona que arriba és la primera que s'atén (FIFO). |  |
		| 5 | Una agenda ha de relacionar el nom d'una persona amb el seu número de telèfon per a consultes ràpides. |  |
		| 6 | Un programa permet introduir paraules mentre l'usuari vulga. Posteriorment les ha de mostrar en el mateix ordre en què han estat introduïdes i admetent repeticions. |  |
		| 7 | Un programa realitza 100 llançaments d'un dau i vol guardar tots els resultats obtinguts (on els valors es poden repetir lliurement). |  |
		| 8 | Un programa rep una seqüència de paraules i vol conservar únicament les paraules diferents, eliminant automàticament les repetides. |  |	

		**Part 2: Reflexió Teòrica Final**
		
		Respon de manera clara i argumentada a les tres qüestions següents:
		
		- Quina és la principal diferència estructural i de funcionament entre un Array natiu i una Collection de Java?
		- Per què Java no proporciona una única col·lecció universal que servisca absolutament per a tots els casos possibles?
		- En l'actualitat, quins serien els casos pràctics on continuaries preferint l'ús d'un Array tradicional per davant d'una col·lecció?	

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Anàlisi de les situacions** | Identifica amb precisió absoluta les necessitats de mida, ordre, unicitat i accés de cada cas. | Identifica correctament la majoria de les necessitats plantejades. | Identifica només algunes necessitats o presenta errors de concepte importants. | L'anàlisi de les situacions presenta nombroses errades greus. | No analitza les situacions proposades. |
		| **Elecció de l'estructura** | Tria sempre l'estructura òptima (Array, List, Set, Queue, Map) justificant-la amb propietat. | La gran majoria de les eleccions d'estructures són correctes i adequades. | Algunes eleccions són correctes però d'altres mostren confusió entre col·leccions. | La majoria de les eleccions d'estructures són totalment incorrectes. | No realitza l'elecció d'estructures. |
		| **Justificació de les decisions** | Justifica de manera clara, tècnica i rigorosa, relacionant-ho directament amb les propietats de cada estructura. | Les justificacions són correctes i coherents, tot i que podrien ser més desenvolupades. | Les justificacions són molt bàsiques, parcials o poc precises. | Les justificacions són clarament insuficients o errònies. | No justifica cap de les decisions preses. |
		| **Reflexió teòrica final** | Explica amb profunditat i claredat les diferències conceptuals, els motius de la diversitat de col·leccions i els avantatges dels arrays. | Explica correctament les diferències principals i els conceptes clau sol·licitats. | L'explicació teòrica és molt superficial o presenta confusions notables. | Presenta errors greus de comprensió en els conceptes teòrics de Java. | No respon a la part de reflexió teòrica. |
		| **Presentació i ordre** | Treball complet, impecablement ordenat, amb redacció clara i format net. | Treball correcte, ben estructurat i amb bona presència. | Presentació millorable, amb cert desordre o redacció poc acurada. | Presentació molt confusa o difícil de llegir. | Treball incomplet o incoherent. |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		**Orientació de les respostes:**

		| Cas | Mida | Accés índex | Repeticions | Clau/valor | Estructura | Justificació |
		|---|---|---|---|---|---|---|
		| 1 | Fixa (25) | Sí | Sí | No | Array | El nombre d'elements és exacte i conegut des del principi (25), sense insercions ni eliminacions dinàmiques. |
		| 2 | Variable | Sí, per ordre | Sí (o no si és únic) | No | List (ArrayList) | Els participants entren i ixen en qualsevol moment, per la qual cosa cal una estructura dinàmica i indexada. |
		| 3 | Variable | No cal índex | No | No | Set (Hashset) | Garanteix per definició que no hi haja duplicats i ofereix comprovació ràpida de pertinença. |
		| 4 | Variable | No (ordre d'arribada) | Sí | No | Queue (LinkedList/ArrayDeque) | Respecta l'ordre d'arribada FIFO: entra per un extrem i s'atén/ix pel principi. | `Queue` |
		| 5 | Variable | No (accés per nom) | Clau única, valor repetible | Sí | Map (HashMap) | Associa directament cada nom (clau) amb el seu telèfon (valor) per a consultes ràpides. |
		| 6 | Variable | Sí, seqüencial | Sí | No | List (ArrayList) | Conserva l'ordre d'inserció i admet elements repetits mentre creix dinàmicament. |
		| 7 | Fixa (100) o dinàmica | Sí | Sí | No | Array int [100] | Són exactament 100 resultats coneguts amb antelació i admeten repeticions lliures. |
		| 8 | Variable | No | No | No | Set (HashSet) | Elimina automàticament les paraules repetides i deixa només els valors únics. |

		**Part 2: Reflexió teòrica final**

    	- Diferència principal entre un Array natiu i una Collection de Java:
    	Un array té una longitud fixa des del moment en què es crea, pot emmagatzemar tipus primitius directament i accedeix als elements per índex numèric de manera molt directa. Una Collection (com List, Set o Map) té mida dinàmica (creix i decreix segons cal), treballa amb objectes i ofereix diferents models d'organització i operacions d'alt nivell.

    	- Per què Java no té una única col·lecció universal per a tots els casos:
    	Perquè cada problema té requisits diferents (evitar duplicats, mantindre l'ordre d'inserció o un ordre natural, accedir per clau, inserir/eliminar pels extrems o buscar ràpid) i cada estructura optimitza unes operacions a costa d'altres (temps, memòria, ordenació). Una estructura única per a tot seria menys eficient o més complexa d'usar en la majoria d'escenaris.

    	- Quan continuar preferint un Array tradicional:
    	Quan la quantitat d'elements és fixa i coneguda des de l'inici (per exemple, dies de la setmana, taulers de mida tancada o sèries de mida constant) i es busca màxima simplicitat o eficiència directa en l'accés indexat sense necessitat d'afegir o eliminar elements dinàmicament.

		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

## ArrayList

!!! success "Criteris d'avaluació associats"
    - [x] RA6.3. S'han utilitzat llistes per emmagatzemar i processar informació.

En l'apartat anterior hem vist que les col·leccions permeten gestionar conjunts d'elements de manera més flexible que els arrais. Ara estudiarem una de les col·leccions més utilitzades de Java: `ArrayList`.

Un `ArrayList` és una implementació de la interfície `List` que permet emmagatzemar una seqüència d'elements i modificar-ne la grandària durant l'execució del programa. A diferència d'un arrai, no cal conèixer per endavant quants elements tindrà la llista.

### Crear un ArrayList

Per utilitzar `ArrayList` hem d'importar la classe del paquet `java.util`:

```java linenums="1"
import java.util.ArrayList;

// Per crear un `ArrayList` indiquem entre `< >` el tipus d'elements que volem emmagatzemar:
ArrayList<String> noms = new ArrayList<String>();

// També podem utilitzar la sintaxi més compacta amb l'operador diamant:
ArrayList<String> noms = new ArrayList<>();
```

En aquest exemple, `noms` és una llista que només pot contenir objectes de tipus `String`. Podem crear llistes d'altres tipus:

```java
ArrayList<Integer> edats = new ArrayList<>();
ArrayList<Double> preus = new ArrayList<>();
ArrayList<Boolean> respostes = new ArrayList<>();
```

#### Tipus primitius i classes embolcalladores
Les col·leccions treballen amb objectes, no amb tipus primitius. Per això no escrivim:

```java
ArrayList<int> numeros;       // ❌
ArrayList<Integer> numeros;   // ✅
```

Java facilita aquesta conversió mitjançant l'**autoboxing** i l'**unboxing**:

```java
ArrayList<Integer> numeros = new ArrayList<>();

numeros.add(10);      // int → Integer
int n = numeros.get(0); // Integer → int
```

De moment no és necessari aprofundir en el funcionament intern de l'autoboxing. Ens interessa saber que podem treballar amb `Integer`, `Double`, `Boolean`, etc., de manera pràcticament transparent.

### Afegir elements
Per afegir un element utilitzem `add()`:

```java
ArrayList<String> noms = new ArrayList<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");
```

La llista contindrà:

```text
[Anna, Pau, Joan]
```

Cada element ocupa una posició i els índexs comencen en `0`, igual que en els arrays. Podem afegir també un element en una posició concreta:

```java
noms.add(1, "Maria");
```

Ara tindrem:

```text
[Anna, Maria, Pau, Joan]
```

Quan inserim un element en una posició, els elements que hi havia a partir d'aquella posició es desplacen.

??? example "Practica-ho tu mateix!"
	### La meua primera llista
	Crea un programa que:

	1. Cree un `ArrayList<String>` anomenat `fruites`.
	2. Afegisca les fruites:

	* `"Poma"`
	* `"Plàtan"`
	* `"Taronja"`
	3. Mostre la llista per pantalla.
	4. Afegisca `"Maduixa"` al final.
	5. Afegisca `"Kiwi"` en la posició `1`.
	6. Torne a mostrar la llista.

	**Pregunta:** Quina diferència observes entre afegir un element al final i inserir-lo en una posició determinada?

### Consultar la grandària
En un array utilitzàvem la propietat `length` mentre que en un `ArrayList` utilitzem el mètode `size()`:

```java
numeros.length
noms.size()

// Per exemple
ArrayList<String> noms = new ArrayList<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

println(noms.size());

// El resultat serà: 3
```

### Accedir als elements
Per consultar un element utilitzem `get()`:

```java linenums="1"
String nom = noms.get(0);

// Per exemple:

ArrayList<String> noms = new ArrayList<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

println(noms.get(0));
println(noms.get(1));
println(noms.get(2));
```

Obtindrem:

```text
Anna
Pau
Joan
```

Per tant, podem establir aquesta correspondència:

| Array          | ArrayList       |
| -------------- | --------------- |
| `array.length` | `llista.size()` |
| `array[i]`     | `llista.get(i)` |


??? example "Practica-ho tu mateix!"
	### Consultem una llista
	Crea un `ArrayList<Integer>` amb deu nombres.

	El programa haurà de mostrar:

	* el primer element;
	* l'últim element;
	* el nombre d'elements;
	* l'element que ocupa la posició `4`.

	**Pregunta:** Què passaria si intentàrem consultar una posició que no existeix?

### Modificar elements
Per substituir un element d'una posició concreta utilitzem `set()`:

```java
noms.set(1, "Maria");

//Per exemple:
ArrayList<String> noms = new ArrayList<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

noms.set(1, "Maria");
```

La llista passa de:

```text
[Anna, Pau, Joan]
```

a:

```text
[Anna, Maria, Joan]
```

`set()` substitueix l'element que ja existia en aquella posició; no n'afegeix un de nou.

??? example "Practica-ho tu mateix!"
	### Corregim dades
	Crea una llista amb els noms de cinc alumnes.

	Després:

	1. Mostra la llista.
	2. Substitueix el nom que ocupa la posició `2`.
	3. Torna a mostrar la llista.
	4. Comprova que el nombre d'elements no ha canviat.


### Eliminar elements
Podem eliminar un element indicant-ne la posició:

```java
noms.remove(2);

// També podem eliminar un element indicant el seu valor:
noms.remove("Pau");

// Per exemple:
ArrayList<String> noms = new ArrayList<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

noms.remove(1);
```

La llista quedarà:

```text
[Anna, Joan]
```

També podem fer:

```java
noms.remove("Joan");
```

En aquest cas s'elimina la primera aparició del valor indicat.

??? danger "Una qüestió important amb ArrayList<Integer>"
	Amb `Integer`, la sobrecàrrega de `remove()` pot provocar confusió:

	```java
	ArrayList<Integer> numeros = new ArrayList<>();

	numeros.add(10);
	numeros.add(20);
	numeros.add(30);

	numeros.remove(1);
	```

	Ací s'elimina **l'element de la posició 1**, és a dir, `20`.

	Si volem eliminar el valor `1`, podem utilitzar:

	```java
	numeros.remove(Integer.valueOf(1));
	```

	Aquesta qüestió és interessant com a curiositat, però no cal aprofundir-hi en la primera activitat.

??? example "Practica-ho tu mateix!"
	### Afegim i eliminem
	Crea una llista amb els noms de sis ciutats.

	El programa haurà de:

	1. Mostrar la llista.
	2. Afegir una ciutat nova.
	3. Eliminar una ciutat indicant-ne la posició.
	4. Eliminar una altra ciutat pel seu nom.
	5. Mostrar la llista final.
	6. Mostrar quants elements conté.

### Comprovar si un element existeix
El mètode `contains()` permet comprovar si un element forma part de la llista:

```java linenums="1"
if (noms.contains("Anna")) {
    println("Anna està en la llista");
}

// El resultat de `contains()` és un `boolean`:
boolean existeix = noms.contains("Anna");

// També podem utilitzar `indexOf()` per saber en quina posició apareix un element:
int posicio = noms.indexOf("Anna");
```

Si l'element no existeix, `indexOf()` retorna `-1`.

??? example "Practica-ho tu mateix!"
	### Cerca d'un nom
	Crea una llista amb els noms de deu persones.

	Demana a l'usuari un nom i indica:

	* si el nom apareix en la llista;
	* en quina posició apareix, si existeix.

	**Ampliació:** comprova què passa quan el nom apareix més d'una vegada.


### Recórrer un ArrayList
Com que un `ArrayList` té índexs, podem recórrer-lo amb un bucle `for`.

```java
ArrayList<String> noms = new ArrayList<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

for (int i = 0; i < noms.size(); i++) {
    println(noms.get(i));
}
```

Observa que utilitzem:

```java
i < noms.size()

// i no:

i <= noms.size()

// L'últim índex sempre és:

noms.size() - 1
```

??? example "Practica-ho tu mateix!"
	###  Recorregut i estadístiques
	Crea un `ArrayList<Integer>` amb 20 nombres aleatoris entre `0` i `100`.

	Recorre la llista i calcula:

	* la suma;
	* la mitjana;
	* el valor màxim;
	* el valor mínim;
	* quants nombres són parells;
	* quants nombres són majors que `50`.

	Mostra tots els resultats.

	**Condició:** no pots utilitzar funcions que calculen directament aquestes estadístiques. Has de recórrer la llista amb un bucle.

### ArrayList i mètodes
Un `ArrayList` es pot passar com a paràmetre d'un mètode.

Per exemple:

```java linenums="1"
void mostraNoms(ArrayList<String> noms) {
    for (int i = 0; i < noms.size(); i++) {
        println(noms.get(i));
    }
}
```

Podem cridar el mètode així:

```java linenums="1"
ArrayList<String> alumnes = new ArrayList<>();

alumnes.add("Anna");
alumnes.add("Pau");
alumnes.add("Joan");

mostraNoms(alumnes);
```

Això permet separar el programa en mètodes amb responsabilitats diferents.

??? example "Practica-ho tu mateix!"
	###  Mètodes per gestionar una llista
	Crea un programa amb un `ArrayList<Integer>` i els mètodes següents:

	```java
	void mostraLlista(ArrayList<Integer> numeros)
	```

	Mostra tots els elements.

	```java
	int suma(ArrayList<Integer> numeros)
	```

	Retorna la suma dels elements.

	```java
	int comptaParells(ArrayList<Integer> numeros)
	```

	Retorna quants elements són parells.

	```java
	int maxim(ArrayList<Integer> numeros)
	```

	Retorna el valor màxim.

	Prova els quatre mètodes amb una mateixa llista.

### Eliminar tots els elements
El mètode `clear()` elimina tots els elements:

```java
noms.clear();

// Després d'executar-lo:
noms.size() // retornarà `0`.

// També podem comprovar si la llista està buida amb:
noms.isEmpty()
```

??? example "Practica-ho tu mateix!"
	### Gestionem una llista
	Crea una llista de tasques pendents.

	El programa haurà de permetre:

	1. Afegir una tasca.
	2. Eliminar una tasca.
	3. Mostrar totes les tasques.
	4. Indicar quantes tasques queden.
	5. Comprovar si no queda cap tasca.

### ArrayList i bucles
Una de les principals utilitats d'`ArrayList` és combinar-lo amb les estructures de control que ja coneixem.

Per exemple:

```java
ArrayList<Integer> numeros = new ArrayList<>();

for (int i = 0; i < 10; i++) {
    numeros.add((int) random(1, 101));
}

// Després podem recórrer la llista:
for (int i = 0; i < numeros.size(); i++) {
    println(numeros.get(i));
}
```

D'aquesta manera, el nombre d'elements no està determinat necessàriament en el moment de declarar la llista.

??? question "Activitat 507. Gestor de tasques"
	=== "Enunciat"
		Crea un programa que gestione una llista de tasques pendents utilitzant:

		```java
		ArrayList<String>
		```

		El programa haurà d'oferir un menú:

		1. Afegir una tasca
		2. Mostrar les tasques
		3. Completar una tasca
		4. Buscar una tasca
		5. Eliminar una tasca
		6. Eliminar totes les tasques
		0. Eixir

		#### Requisits

		**1. Afegir una tasca:**  Demana el text de la tasca i afegeix-la a la llista.

		**2. Mostrar les tasques:** Mostra cada tasca amb la seua posició:

		0. Fer els exercicis
		1. Estudiar Java
		2. Preparar l'examen

		**3. Completar una tasca:** Demana la posició de la tasca i elimina-la de la llista.

		**4. Buscar una tasca:** Demana un text i indica si apareix en la llista.

		**5. Eliminar una tasca:** Permet eliminar una tasca indicant-ne el nom.

		**6. Eliminar totes les tasques:** Buida completament la llista.

		**0. Eixir:** Finalitza el programa.

		#### Condicions

		* Utilitza `ArrayList<String>`.
		* Utilitza mètodes per organitzar el programa.
		* Utilitza un bucle per mantenir el menú actiu.
		* Utilitza `add()`, `get()`, `size()`, `remove()`, `contains()` i `clear()`.
		* Evita repetir codi.
		* Controla les situacions en què la llista està buida.
		* Comprova que els índexs introduïts siguen vàlids.

		#### Ampliació

		Afegeix les següents opcions:

		7. Inserir una tasca en una posició concreta

		8. Modificar una tasca

		Per a això hauràs d'utilitzar:

		```java linenums="1"
		add(index, element)
		
		set(index, element)
		```

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Creació i ús de `ArrayList<String>`** | Crea i utilitza correctament una `ArrayList<String>` com a estructura principal del gestor de tasques. | Utilitza correctament una `ArrayList<String>`, amb algun error menor que no afecta significativament el funcionament. | Utilitza una `ArrayList`, però presenta errors en la declaració, el tipus o la gestió de les dades. | L'ús de l'`ArrayList` és incorrecte i dificulta el funcionament del programa. | No utilitza `ArrayList<String>`. |
		| **Menú i control del programa** | Implementa un menú complet, clar i funcional, manté el programa actiu amb un bucle i gestiona correctament l'opció d'eixida. | El menú funciona correctament i manté el programa actiu, amb algun error menor. | El menú funciona parcialment, però presenta errors en alguna opció o en el control del bucle. | El menú presenta errors importants i no permet utilitzar correctament el programa. | No implementa el menú ni el control principal del programa. |
		| **Afegir i mostrar tasques** | Afegeix correctament les tasques i mostra totes les tasques amb la seua posició i en un format clar. | Afegeix i mostra correctament les tasques, amb algun error menor de presentació. | Afegeix o mostra les tasques parcialment, o presenta errors en les posicions mostrades. | Les operacions d'afegir o mostrar són majoritàriament incorrectes. | No implementa aquestes funcionalitats. |
		| **Completar i eliminar tasques** | Implementa correctament l'eliminació per posició i per nom, diferenciant adequadament les dues operacions i utilitzant `remove()` de manera apropiada. | Implementa correctament les dues formes d'eliminació, amb algun error menor. | Només una de les dues formes d'eliminació funciona correctament o presenta diversos errors. | Les operacions d'eliminació són majoritàriament incorrectes. | No permet eliminar tasques. |
		| **Buscar i buidar la llista** | Implementa correctament la cerca amb `contains()` i l'eliminació de totes les tasques amb `clear()`, informant adequadament de cada resultat. | Implementa correctament la cerca i el buidatge, amb algun error menor. | Una de les dues operacions funciona correctament o presenta errors en alguns casos. | Les operacions de cerca o buidatge són incorrectes. | No implementa aquestes funcionalitats. |
		| **Ús dels mètodes de `ArrayList`** | Utilitza adequadament `add()`, `get()`, `size()`, `remove()`, `contains()` i `clear()` en les operacions corresponents, entenent la funció de cadascun. | Utilitza correctament la majoria dels mètodes, amb algun error menor. | Utilitza alguns dels mètodes, però confon o aplica incorrectament diversos mètodes. | Fa un ús inadequat dels mètodes i no aconsegueix implementar correctament les operacions requerides. | No utilitza els mètodes requerits. |
		| **Validació i gestió de la llista buida** | Controla correctament les situacions en què la llista està buida i valida els índexs abans d'accedir o eliminar elements. | Controla adequadament la majoria de situacions, amb algun cas límit no contemplat. | Controla només algunes situacions i permet algun accés o operació no vàlida. | No controla adequadament les situacions d'error i el programa pot fallar durant l'execució. | No implementa cap validació ni control d'errors. |
		| **Organització mitjançant mètodes** | Divideix el programa en mètodes coherents per gestionar les diferents funcionalitats, evitant repetir codi. | Utilitza mètodes adequadament i evita la major part de les repeticions. | Utilitza alguns mètodes, però manté funcionalitats massa grans o repeteix part del codi. | Concentra pràcticament tota la funcionalitat en un únic bloc o repeteix molt de codi. | No utilitza mètodes per organitzar el programa. |
		| **Ampliació: inserir i modificar tasques** | Implementa correctament les opcions d'inserir i modificar, utilitzant `add(index, element)` i `set(index, element)` i validant els índexs corresponents. | Implementa correctament les dues ampliacions, amb algun error menor. | Implementa només una ampliació o presenta errors en la gestió de les posicions. | Les ampliacions són majoritàriament incorrectes o provoquen errors en el programa. | No implementa cap de les ampliacions. |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act507.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}


### Array o ArrayList?
Ara que coneixem `ArrayList`, podem comparar-lo amb els arrays.

| Característica                | Array            | ArrayList       |
| ----------------------------- | ---------------- | --------------- |
| Grandària                     | Fixa             | Variable        |
| Índexs                        | Sí               | Sí              |
| Accés per posició             | `array[i]`       | `llista.get(i)` |
| Grandària                     | `length`         | `size()`        |
| Afegir elements               | No directament   | `add()`         |
| Eliminar elements             | No directament   | `remove()`      |
| Substituir elements           | `array[i] = ...` | `set()`         |
| Comprovar si conté un element | Cal programar-ho | `contains()`    |
| Tipus primitius               | Sí               | No directament  |
| Objectes                      | Sí               | Sí              |

??? question "Activitat 508. Disseny, Justificació i Implementació d'un Gestor Dinàmic"
	=== "Enunciat"
		Abans de començar a programar un sistema de dades real, un programador ha de decidir quina estructura s'adapta millor a les necessitats de l'aplicació (mida fixa o variable, necessitat d'inserir/eliminar elements, etc.).

		En aquesta activitat pràctica, treballarem en dues fases: l'anàlisi de decisió i la implementació del codi.

		**Part 1: Anàlisi i Justificació de l'Estructura** 

		Abans de codificar el gestor de puntuacions, respon breument als següents punts relacionats amb l'escenari:

		1. Raó del canvi: Per a un sistema on les dades s'han d'afegir i eliminar constantment sense límit preestablert, per què descartaries l'ús d'un Array tradicional i triaries un ArrayList?
		2. Anàlisi prèvia: Indica per al gestor de puntuacions:
			- Si la grandària inicial és fixa o variable.
			- Si es requereixen operacions d'inserció i eliminació dinàmica.

		**Part 2: Implementació del Gestor de Puntuacions (ArrayList)**

		Crea un programa en Processing que gestione les puntuacions d'un joc utilitzant obligatòriament una llista dinàmica:

		```java linenums="1"
		ArrayList<Integer> puntuacions;
		```

		El programa ha d'oferir un menú interactiu a la consola amb les opcions següents:

		1. Afegir puntuació
		2. Mostrar puntuacions
		3. Mostrar puntuació màxima
		4. Mostrar puntuació mínima
		5. Calcular mitjana
		6. Buscar una puntuació
		7. Eliminar una puntuació
		8. Ordenar puntuacions de menor a major (utilitzant sort() de List)
		0. Eixir
		
		Requisits tècnics:

		- El programa ha d'estar estrictament dividit en mètodes amb responsabilitats clares (per exemple: afegeixPuntuacio(), mostraPuntuacions(), calculaMaxim(), etc.).
		- Control de casos límit: El codi ha de gestionar correctament què passa si la llista està buida, si s'introdueixen puntuacions negatives, si s'intenta eliminar un element inexistent o si l'usuari tria una opció de menú errònia.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Justificació i elecció de l'estructura** | Justifica amb precisió per què s'utilitza un ArrayList en lloc d'un array tradicional, analitzant correctament la grandària variable i les operacions. | Justifica correctament l'elecció amb algun petit detall menor omès. | La justificació és molt bàsica o presenta alguna confusió menor sobre les estructures. | La justificació és incorrecta o no distingeix entre array i col·lecció. | No justifica res. |
		| **Creació i ús de ArrayList<Integer>** | Declara i utilitza correctament l'ArrayList<Integer> gestionant de forma impecable els elements enters. | Utilitza correctament l'ArrayList, amb algun petit error menor que no afecta el funcionament. | Utilitza l'estructura però presenta errors en la declaració o tipus. | L'ús de la col·lecció és incorrecte. | No utilitza ArrayList. |
		| **Menú i modularització per mètodes** | Implementa un menú complet i estructurat exclusivament mitjançant mètodes independents i ben modularitzats. | Implementa el menú correctament amb una modularització acceptable. | Utilitza algun mètode però concentra massa codi al flux principal. | Organització molt deficient sense mètodes. | No implementa menú ni mètodes. |
		| **Gestió de dades i operacions CRUD** | Permet afegir, mostrar, buscar, eliminar i ordenar correctament les puntuacions (amb sort()). | Realitza les operacions principals correctament amb algun error menor. | Algunes operacions funcionen però presenten fallades importants. | Operacions majoritàriament incorrectes. | No gestiona les dades. |
		| **Control de casos límit i validacions** |  Controla de manera robusta la llista buida, elements negatius, elements inexistents i opcions de menú invàlides.| Controla la majoria de casos límit amb alguna excepció menor. | Controla només part dels errors de validació. | Validació molt pobre o inexistent. | No contempla cap control d'errors. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act508.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

### Resum
Els mètodes fonamentals d'`ArrayList` que hem treballat són:

| Mètode        | Funció                                   |
| ------------- | ---------------------------------------- |
| `add(e)`      | Afig un element al final                 |
| `add(i, e)`   | Insereix un element en una posició       |
| `get(i)`      | Consulta un element                      |
| `set(i, e)`   | Substitueix un element                   |
| `remove(i)`   | Elimina l'element de la posició indicada |
| `remove(e)`   | Elimina la primera aparició d'un element |
| `size()`      | Retorna el nombre d'elements             |
| `contains(e)` | Comprova si un element existeix          |
| `indexOf(e)`  | Busca la posició d'un element            |
| `clear()`     | Elimina tots els elements                |
| `isEmpty()`   | Comprova si la llista està buida         |

La idea fonamental és que un `ArrayList` manté una seqüència d'elements amb índexs, però permet modificar-ne la grandària durant l'execució.

A partir d'ací ja podem estudiar altres tipus de col·leccions, com `HashSet`, `HashMap` i `Queue`, i veure quin problema resol cadascuna.

## Hashset

!!! success "Criteris d'avaluació associats"
    - [x] RA6.5. S'han reconegut les característiques i avantatges de cadascuna de les col·leccions de dades disponibles.

En l'apartat anterior hem estudiat `ArrayList`, una col·lecció que manté els elements en una seqüència i permet accedir-hi mitjançant una posició.

Ara estudiarem una altra col·lecció: `HashSet`.

Un `HashSet` implementa la interfície `Set` i s'utilitza quan volem emmagatzemar elements **sense duplicats**.

La diferència fonamental és:

!!! info "Diferència fonamental"
	Un `ArrayList` permet elements repetits i manté una posició per a cada element. Un `HashSet` no permet elements duplicats i no està pensat per accedir als elements mitjançant un índex.

### Crear un HashSet
Per utilitzar `HashSet` hem d'importar la classe:

```java linenums="1"
import java.util.HashSet;

// Per crear un `HashSet` indiquem entre `< >` el tipus d'elements que volem emmagatzemar:
HashSet<String> noms = new HashSet<>();
```

També podem crear conjunts d'altres tipus:

```java linenums="1"
HashSet<Integer> numeros = new HashSet<>();
HashSet<Double> preus = new HashSet<>();
HashSet<Character> lletres = new HashSet<>();
```

Com en el cas d'`ArrayList`, les col·leccions utilitzen tipus objecte, no tipus primitius. Per exemple:

```java linenums="1"
HashSet<int> numeros;       // ❌
HashSet<Integer> numeros;   // ✅
```

Java s'encarrega de fer automàticament les conversions entre `int` i `Integer` quan és necessari.

### Afegir elements
Per afegir elements utilitzem `add()`:

```java linenums="1"
HashSet<String> noms = new HashSet<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");
```

Podem afegir tots els elements que necessitem, però hi ha una diferència fonamental respecte d'`ArrayList`.

Si intentem afegir un element que ja existeix:

```java linenums="1"
noms.add("Anna");
```

el conjunt continuarà contenint una única aparició d`"Anna"`.

A més, `add()` retorna un `boolean` que indica si l'element s'ha afegit realment:

```java linenums="1"
boolean afegit = noms.add("Anna");
```

Si `"Anna"` no estava en el conjunt, `afegit` serà `true`.

Si ja hi estava, serà `false`.

Aquesta característica ens permet saber si un element ja existia.

??? example "Practica-ho tu mateix!"
	###  Elements sense repetir
	Crea un `HashSet<String>` anomenat `colors`.

	Afegeix els colors següents:

	```text
	roig
	verd
	blau
	groc
	roig
	blau
	negre
	verd
	```

	Després mostra:

	* tots els elements;
	* el nombre d'elements del conjunt.

	**Preguntes:**

	1. Quants elements hi ha?
	2. Per què no coincideix el nombre d'elements amb el nombre de crides a `add()`?
	3. Què passa quan intentem afegir un element que ja existeix?

### La grandària d'un HashSet
Igual que en `ArrayList`, utilitzem `size()` per saber quants elements conté:

```java linenums="1"
HashSet<String> noms = new HashSet<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

println(noms.size());

// El resultat serà: 3
// Si intentem afegir `"Anna"` de nou:

noms.add("Anna");

// la grandària continuarà sent: 3

// Això ens permet comprovar una de les característiques principals de HashSet: no conté elements duplicats.
// També podem comprovar si està buit:

noms.isEmpty()
```

### Comprovar si existeix un element

El mètode `contains()` també està disponible en `HashSet`:

```java linenums="1"
if (noms.contains("Anna")) {
    println("Anna està en el conjunt");
}

// Podem guardar el resultat en una variable:

boolean existeix = noms.contains("Anna");
```

Aquesta operació és especialment important en un `HashSet`, perquè sovint utilitzarem els conjunts precisament per saber si un element ja existeix.

??? example "Practica-ho tu mateix!"
	###  El control d'accés
	Crea un `HashSet<String>` amb els noms de les persones que tenen autorització per entrar a una activitat.

	Demana a l'usuari un nom i comprova si està autoritzat.

	El programa haurà de mostrar:

	```text
	Accés autoritzat
	```

	o:

	```text
	Accés denegat
	```

	**Ampliació:** fes que el programa permeta afegir nous noms a la llista d'autoritzats.

### Eliminar elements

Per eliminar un element utilitzem `remove()`:

```java linenums="1"
noms.remove("Pau");

// Si `"Pau"` existeix, serà eliminat.
// Si no existeix, el conjunt no canviarà.
// També podem comprovar si l'eliminació s'ha produït realment:

boolean eliminat = noms.remove("Pau");
```

El resultat serà:

* `true` si l'element existia i s'ha eliminat;
* `false` si l'element no existia.

Podem eliminar tots els elements amb:

```java linenums="1"
noms.clear();
```

??? example "Practica-ho tu mateix!"
	###  Gestionem un conjunt
	Crea un `HashSet<String>` amb els noms de deu ciutats.

	El programa haurà de:

	1. Mostrar el nombre de ciutats.
	2. Afegir una ciutat.
	3. Intentar afegir una ciutat que ja existeix.
	4. Eliminar una ciutat.
	5. Comprovar si una ciutat concreta existeix.
	6. Mostrar el nombre final de ciutats.

	Utilitza el valor retornat per `add()` i `remove()` per informar l'usuari del que ha passat.

### Recórrer un HashSet

Com que un `HashSet` no utilitza índexs, no podem fer:

```java linenums="1"
noms.get(0);       // ❌
noms[0];           // ❌
```

Per recórrer tots els elements podem utilitzar un bucle `for-each`:

```java linenums="1"
for (String nom : noms) {
    println(nom);
}
```

Aquest tipus de bucle és especialment útil per treballar amb conjunts.

Per exemple:

```java linenums="1"
HashSet<String> noms = new HashSet<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

for (String nom : noms) {
    println(nom);
}
```

!!! danger "Important"
	No hem d'assumir que els elements apareixeran en l'ordre en què els hem introduït.

Un `HashSet` no garanteix un ordre determinat dels seus elements.

Per tant, si afegim:

```text
Anna
Pau
Joan
```

no hem de suposar que en mostrar el conjunt obtindrem exactament:

```text
Anna
Pau
Joan
```

??? example "Practica-ho tu mateix!"
	###  Recorrem un conjunt
	Crea un `HashSet<Integer>` amb 20 nombres.

	Recorre'l i mostra tots els elements.

	Després calcula:

	* la suma dels elements;
	* el nombre d'elements parells;
	* el nombre d'elements majors que `50`.

	**Pregunta:** Per què no podem utilitzar `get(i)` per recórrer el conjunt?

### HashSet i duplicats

La principal utilitat de `HashSet` és evitar elements repetits.

Això és especialment interessant quan les dades inicials poden contenir duplicats.

Per exemple, imagina que tenim els resultats d'una activitat:

```java linenums="1"
ArrayList<String> paraules = new ArrayList<>();

paraules.add("casa");
paraules.add("arbre");
paraules.add("casa");
paraules.add("cotxe");
paraules.add("arbre");
```

La llista conté:

```text
casa
arbre
casa
cotxe
arbre
```

Si volem obtindre les paraules diferents, podem utilitzar un `HashSet`:

```java linenums="1"
HashSet<String> paraulesUnica = new HashSet<>(paraules);
```

Ara el conjunt només contindrà una vegada cada paraula. Aquesta és una de les situacions en què un `Set` resulta especialment útil.

??? example "Practica-ho tu mateix!"
	###  Paraules repetides
	Crea un `ArrayList<String>` amb una frase formada per diverses paraules, incloent-hi algunes repetides.
	Per exemple:

	```text
	java és fàcil i java és potent
	```

	Converteix la llista en un `HashSet<String>` i mostra les paraules diferents.

	Calcula també quantes paraules diferents hi ha.

	**Ampliació:** compara el nombre total de paraules amb el nombre de paraules diferents.

### ArrayList o HashSet?

Ara podem comparar les dues col·leccions que coneixem.

| Característica                       | `ArrayList`           | `HashSet`      |
| ------------------------------------ | --------------------- | -------------- |
| Permet duplicats                     | Sí                    | No             |
| Té índexs                            | Sí                    | No             |
| Accés per posició                    | `get(i)`              | No             |
| Grandària                            | Variable              | Variable       |
| Afegir                               | `add()`               | `add()`        |
| Eliminar                             | `remove()`            | `remove()`     |
| Comprovar existència                 | `contains()`          | `contains()`   |
| Recorregut                           | Sí                    | Sí             |
| Manté un ordre d'inserció determinat | Sí                    | No             |
| Ús principal                         | Seqüències d'elements | Elements únics |

!!! info "La pregunta principal que ens de fer és"
	Necessite conservar els elements com una seqüència o necessite assegurar que no hi haja duplicats?

Si necessitem una seqüència on els elements puguen repetir-se, `ArrayList` és una opció adequada. Si pel contrari necessitem un conjunt d'elements únics i no ens importa la posició, `HashSet` és una opció adequada.

### Convertir entre ArrayList i HashSet

Podem crear un `HashSet` a partir d'un `ArrayList`:

```java linenums="1"
ArrayList<String> noms = new ArrayList<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Anna");
noms.add("Joan");

HashSet<String> nomsUnics = new HashSet<>(noms);
```

Ara:

```text
noms
[Anna, Pau, Anna, Joan]
```

i:

```text
nomsUnics
[Anna, Pau, Joan]
```

Aquesta conversió és útil quan volem eliminar duplicats.

També podem convertir un `HashSet` en un `ArrayList`:

```java linenums="1"
ArrayList<String> llista = new ArrayList<>(nomsUnics);
```

Ara disposem d'una estructura amb índexs.

??? example "Practica-ho tu mateix!"
	### Eliminem duplicats
	Crea una llista de números que continga diversos elements repetits. Per exemple:

	```text
	4, 7, 2, 4, 9, 7, 2, 2, 8, 9
	```

	El programa haurà de:

	1. Mostrar la llista original.
	2. Crear un `HashSet` a partir de la llista.
	3. Mostrar els elements diferents.
	4. Mostrar quants elements diferents hi ha.
	5. Tornar a convertir el conjunt en un `ArrayList`.

	**Pregunta:** Quina informació hem perdut en convertir l'`ArrayList` en `HashSet`?

### Conjunts d'elements generats aleatòriament

Els `HashSet` són especialment interessants quan volem generar valors sense repetir.

Per exemple:

```java linenums="1"
HashSet<Integer> numeros = new HashSet<>();

while (numeros.size() < 10) {
    int numero = (int) random(1, 101);
    numeros.add(numero);
}
```

El bucle continua fins que el conjunt té deu elements diferents.

Observa que no necessitem comprovar manualment si el número ja existia:

```java
if (!numeros.contains(numero)) {
    numeros.add(numero);
}
```

`HashSet` ja s'encarrega de no introduir duplicats.

??? example "Practica-ho tu mateix!"
	###  Deu nombres diferents
	Genera deu nombres aleatoris entre `1` i `50`.

	Els deu nombres han de ser diferents.

	Utilitza un:

	```java
	HashSet<Integer>
	```

	i un bucle `while`.

	Quan el conjunt tinga deu elements, mostra els nombres.

	**Pregunta:** Per què el nombre d'iteracions del `while` pot ser superior a deu?

### ArrayList i HashSet en un mateix programa

Ara podem utilitzar les dues estructures per resoldre un mateix problema. Imagina un programa que rep les puntuacions obtingudes en un joc.

Volem conservar:

1. totes les puntuacions i el seu ordre d'arribada;
2. les puntuacions diferents.

Podem utilitzar:

```java linenums="1"
ArrayList<Integer> puntuacions;
HashSet<Integer> puntuacionsDiferents;
```

Cada vegada que rebem una puntuació:

```java linenums="1"
int puntuacio = 75;

puntuacions.add(puntuacio);
puntuacionsDiferents.add(puntuacio);
```

L'`ArrayList` conserva totes les puntuacions mentre que el `HashSet` conserva només els valors diferents.

??? question "Activitat 509. Puntuacions"
	=== "Enunciat"
		Crea un programa que genere 30 puntuacions aleatòries entre `0` i `10`.

		Guarda les puntuacions en:

		```java
		ArrayList<Integer>
		```

		i, al mateix temps, en:

		```java
		HashSet<Integer>
		```

		El programa haurà de mostrar:

		* totes les puntuacions;
		* les puntuacions diferents;
		* quantes puntuacions s'han generat;
		* quantes puntuacions diferents hi ha;
		* quantes vegades s'ha obtingut cada puntuació.

		**Ampliació:** determina quina puntuació s'ha obtingut més vegades.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Generació de les puntuacions** | Genera exactament 30 puntuacions aleatòries enteres dins del rang `0`–`10` i les processa correctament. | Genera 30 puntuacions dins del rang indicat, amb algun error menor en la implementació. | Genera una quantitat incorrecta de puntuacions o presenta errors en el rang dels valors. | La generació és majoritàriament incorrecta i no compleix les condicions de l'activitat. | No genera les puntuacions. |
		| **Ús d'`ArrayList<Integer>`** | Emmagatzema correctament totes les puntuacions generades en una `ArrayList<Integer>` i conserva les repeticions. | Utilitza correctament l'`ArrayList`, amb algun error menor. | Utilitza l'`ArrayList`, però presenta errors en l'emmagatzematge o no conserva correctament totes les repeticions. | L'ús de l'`ArrayList` és incorrecte i no permet obtenir totes les puntuacions generades. | No utilitza `ArrayList<Integer>`. |
		| **Ús de `HashSet<Integer>`** | Emmagatzema correctament les puntuacions en un `HashSet<Integer>`, eliminant automàticament les repeticions. | Utilitza correctament el `HashSet`, amb algun error menor. | Utilitza el `HashSet`, però presenta errors en l'emmagatzematge o en la interpretació dels elements únics. | L'ús del `HashSet` és incorrecte i no permet obtenir les puntuacions diferents. | No utilitza `HashSet<Integer>`. |
		| **Comparació entre `ArrayList` i `HashSet`** | Mostra correctament totes les puntuacions i les puntuacions diferents, fent evident la diferència entre conservar repeticions i eliminar-les. | Mostra correctament les dues col·leccions, amb algun error menor de presentació o interpretació. | Mostra només una de les col·leccions correctament o presenta confusions entre els seus continguts. | La comparació és majoritàriament incorrecta. | No mostra ni compara les dues col·leccions. |
		| **Comptatge de puntuacions** | Mostra correctament el nombre total de puntuacions generades i el nombre de puntuacions diferents. | Calcula correctament els dos comptatges, amb algun error menor. | Calcula correctament només un dels dos comptatges o presenta errors en algun cas. | Els comptatges són incorrectes i no reflecteixen les dades generades. | No calcula els comptatges. |
		| **Comptatge de cada puntuació** | Determina correctament quantes vegades apareix cadascuna de les puntuacions possibles i mostra els resultats de manera clara. | Determina correctament la majoria de les freqüències, amb algun error menor. | Calcula només part de les freqüències o presenta diversos errors en els comptatges. | Els comptatges són majoritàriament incorrectes. | No determina quantes vegades apareix cada puntuació. |
		| **Ampliació: puntuació més repetida** | Determina correctament quina puntuació s'ha obtingut més vegades i gestiona adequadament possibles empats. | Determina correctament la puntuació més repetida, però no contempla algun cas d'empat. | Intenta determinar la puntuació més repetida, però presenta errors en el càlcul o en la comparació. | El resultat obtingut és incorrecte. | No implementa l'ampliació. |
		| **Organització i qualitat del codi** | El codi està molt ben estructurat, és llegible, utilitza mètodes adequats i separa clarament la generació, l'emmagatzematge i el processament de les dades. | El codi està ben organitzat i és llegible, amb algun aspecte menor millorable. | El codi funciona però presenta certa desorganització, repeticions o poca separació de responsabilitats. | El codi és difícil de seguir per una organització deficient o per errors estructurals. | El codi és desorganitzat, incoherent o pràcticament incomprensible. |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act509.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

??? question "Activitat 510. Control d'assistència"
	=== "Enunciat"
		Crea un programa que gestione l'assistència d'un grup d'alumnes.

		Utilitza:

		```java linenums="1"
		HashSet<String> assistents;
		```

		Cada vegada que un alumne entra a classe, el seu nom s'afegeix al conjunt.

		El programa haurà d'oferir un menú:

		```text
		1. Registrar alumne
		2. Comprovar assistència
		3. Mostrar assistents
		4. Mostrar nombre d'assistents
		5. Eliminar alumne
		6. Esborrar l'assistència
		0. Eixir
		```

		### Requisits

		**1. Registrar alumne**

		Demana el nom i intenta afegir-lo.

		Si ja estava registrat, informa l'usuari:

		```text
		L'alumne ja estava registrat.
		```

		Si és nou:

		```text
		Alumne registrat correctament.
		```

		**2. Comprovar assistència**

		Demana un nom i comprova si està en el conjunt.

		**3. Mostrar assistents**

		Recorre el `HashSet` i mostra tots els noms.

		**4. Mostrar nombre d'assistents**

		Utilitza `size()`.

		**5. Eliminar alumne**

		Demana el nom i utilitza `remove()`.

		**6. Esborrar l'assistència**

		Utilitza `clear()`.

		### Condicions

		* Utilitza un `HashSet<String>`.
		* Utilitza mètodes per organitzar el programa.
		* Utilitza un bucle per mantenir el menú actiu.
		* Utilitza `add()`, `remove()`, `contains()`, `size()` i `clear()`.
		* Controla els casos en què el conjunt està buit.
		* Informa l'usuari quan intenta registrar una persona que ja està registrada.

		### Ampliació

		Afig una segona estructura:

		```java
		ArrayList<String> ordreEntrada;
		```

		Utilitza-la per conservar l'ordre en què els alumnes han anat arribant.

		Ara el programa podrà mostrar:

		* els alumnes presents;
		* els alumnes en l'ordre d'arribada.

		Reflexiona sobre per què necessitem dues estructures de dades diferents.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Creació i ús de `HashSet<String>`** | Crea i utilitza correctament un `HashSet<String>` per emmagatzemar els noms dels alumnes, evitant duplicats. | Utilitza correctament el `HashSet`, amb algun error menor que no afecta significativament el funcionament. | Utilitza un `HashSet`, però presenta errors en la declaració o en la gestió dels noms. | L'ús del `HashSet` és incorrecte i no permet gestionar adequadament els assistents. | No utilitza `HashSet<String>`. |
		| **Menú i control del programa** | Implementa un menú complet i funcional amb totes les opcions sol·licitades, manté el programa actiu amb un bucle i gestiona correctament l'eixida. | El menú funciona correctament, amb algun error menor en alguna opció. | El menú funciona parcialment o presenta errors en diverses opcions. | El menú presenta errors importants i dificulta l'ús del programa. | No implementa el menú ni el control principal del programa. |
		| **Registre d'alumnes i control de duplicats** | Registra correctament els alumnes i informa adequadament si el nom ja estava registrat o si s'ha afegit correctament. | Registra els alumnes i controla els duplicats, amb algun error menor en els missatges o en la implementació. | El registre funciona, però el control dels duplicats o els missatges són incomplets o incorrectes en alguns casos. | El registre presenta errors importants o no detecta adequadament els duplicats. | No permet registrar alumnes. |
		| **Consulta i visualització dels assistents** | Comprova correctament l'assistència amb `contains()` i mostra tots els alumnes registrats de manera clara. | Implementa correctament la consulta i la visualització, amb algun error menor. | Una de les dues funcionalitats és parcial o presenta errors en alguns casos. | Les consultes o la visualització són majoritàriament incorrectes. | No implementa aquestes funcionalitats. |
		| **Recompte, eliminació i buidatge** | Utilitza correctament `size()`, `remove()` i `clear()` per comptar els assistents, eliminar un alumne i esborrar tot el conjunt. | Implementa correctament les tres operacions, amb algun error menor. | Només algunes operacions funcionen correctament o presenten errors en casos concrets. | Les operacions són majoritàriament incorrectes i no gestionen adequadament el conjunt. | No implementa aquestes operacions. |
		| **Gestió del conjunt buit** | Detecta i gestiona adequadament les situacions en què no hi ha assistents, evitant missatges confusos o operacions inadequades. | Gestiona correctament la majoria de situacions en què el conjunt està buit, amb algun cas no contemplat. | Controla algunes situacions, però presenta errors quan el conjunt no conté elements. | No gestiona adequadament el conjunt buit i dificulta l'ús del programa. | No contempla aquesta situació. |
		| **Organització mitjançant mètodes** | Divideix el programa en mètodes amb responsabilitats clares, evita repetir codi i facilita el manteniment. | Utilitza mètodes adequadament i evita la major part de les repeticions. | Utilitza alguns mètodes, però manté funcionalitats massa grans o repeteix part del codi. | Organitza deficientment el programa i concentra o repeteix massa funcionalitat. | No utilitza mètodes per organitzar el programa. |
		| **Ampliació: ordre d'arribada amb `ArrayList<String>`** | Utilitza correctament una `ArrayList<String>` addicional per conservar i mostrar l'ordre d'arribada, mantenint la coherència amb els alumnes presents quan es registra o elimina algú. | Conserva i mostra correctament l'ordre d'arribada, amb algun error menor en la sincronització de les dues estructures. | Implementa l'ordre d'arribada, però presenta errors en la sincronització o en la visualització de les dades. | L'ampliació és majoritàriament incorrecta i no conserva adequadament l'ordre d'arribada. | No implementa l'ampliació. |
		| **Reflexió sobre les estructures de dades** | Explica clarament per què el `HashSet` evita duplicats i l'`ArrayList` conserva l'ordre d'arribada, relacionant les característiques de cada estructura amb la seua funció. | Explica correctament la funció de les dues estructures, amb algun aspecte poc desenvolupat. | Identifica alguna diferència entre les estructures, però la justificació és parcial o imprecisa. | La reflexió mostra confusions importants sobre les característiques de les estructures. | No presenta cap reflexió o aquesta és incoherent. |
		| **Qualitat i llegibilitat del codi** | El codi està molt ben estructurat, utilitza noms significatius i presenta una lògica clara i fàcil de seguir. | El codi està ben organitzat i és llegible, amb algun aspecte menor millorable. | El codi funciona, però presenta certa desorganització, noms poc clars o repeticions innecessàries. | El codi és difícil de seguir per una organització deficient o per errors estructurals. | El codi és desorganitzat, incoherent o pràcticament incomprensible. |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act510.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

### Resum

Els mètodes fonamentals de `HashSet` que hem treballat són:

| Mètode        | Funció                           |
| ------------- | -------------------------------- |
| `add(e)`      | Afig un element si no existeix   |
| `remove(e)`   | Elimina un element               |
| `contains(e)` | Comprova si existeix             |
| `size()`      | Retorna el nombre d'elements     |
| `isEmpty()`   | Comprova si el conjunt està buit |
| `clear()`     | Elimina tots els elements        |

!!! info "Característica fonamental"
	Un `HashSet` no permet elements duplicats.

Per això és especialment útil quan volem representar un conjunt d'elements únics i no necessitem accedir-hi mitjançant una posició.

En canvi, quan necessitem conservar una seqüència, accedir als elements per índex o permetre duplicats, podem utilitzar `ArrayList`.

La comparació fonamental és:

```text
ArrayList → seqüència d'elements
HashSet   → conjunt d'elements únics
```

La següent col·lecció que estudiarem serà `HashMap`, que ens permetrà relacionar **una clau amb un valor**.

## HashMap

!!! success "Criteris d'avaluació associats"
    - [x] RA6.5. S'han reconegut les característiques i avantatges de cadascuna de les col·leccions de dades disponibles.

Un **HashMap** permet emmagatzemar informació en forma de **parelles clau-valor**.

Cada element del `HashMap` està format per:

```text
clau → valor
```

Per exemple:

```text
DNI → nom
```

```text
12345678A → Anna
87654321B → Pau
```

La clau permet identificar unívocament el valor associat. A diferència d'un `ArrayList`, no accedim als elements mitjançant una posició. En un `HashMap`, utilitzem la **clau**.

### Crear un HashMap

Per utilitzar `HashMap` hem d'importar la classe:

```java linenums="1"
import java.util.HashMap;
```

Per crear un `HashMap` indiquem dos tipus:

```java linenums="1"
HashMap<String, String> agenda = new HashMap<>();
```

El primer tipus correspon a la **clau** i el segon al **valor**.

En aquest cas:

```text
String → clau
String → valor
```

Podem crear `HashMap` amb diferents tipus:

```java linenums="1"
HashMap<String, Integer> edats = new HashMap<>();
HashMap<Integer, String> alumnes = new HashMap<>();
HashMap<String, Double> productes = new HashMap<>();
```

Per exemple `edats` podria contenir:

```text
Anna → 18
Pau  → 19
Joan → 18
```

### Afegir elements

Per afegir una parella clau-valor utilitzem `put()`:

```java linenums="1"
HashMap<String, Integer> edats = new HashMap<>();

edats.put("Anna", 18);
edats.put("Pau", 19);
edats.put("Joan", 18);
```

Ara tenim:

```text
Anna → 18
Pau  → 19
Joan → 18
```

La clau identifica el valor.

Podem pensar en `put()` com:

```text
put(clau, valor)
```

Per exemple:

```java linenums="1"
edats.put("Anna", 18);
```

!!! info "Què significa"
	Associa la clau `"Anna"` amb el valor `18`.

### Les claus no es poden repetir

En un `HashMap`, les claus han de ser úniques.

Podem fer:

```java linenums="1"

edats.put("Anna", 18);
edats.put("Pau", 19);
```

Però si tornem a utilitzar la clau `"Anna"`:

```java linenums="1"
edats.put("Anna", 20);
```

no tindrem dues Annas. El valor associat a `"Anna"` passarà a ser `20`. Per tant:

```text
Anna → 18
es converteix en:
Anna → 20
```

Això és diferent d'`ArrayList` i `HashSet`. En un `HashMap`, la clau identifica el valor associat.

??? example "Practica-ho tu mateix!"
	###  La meua primera taula d'associacions
	Crea un:

	```java linenums="1"
	HashMap<String, Integer>
	```

	que associe el nom d'una persona amb la seua edat.

	Afegeix:

	```text
	Anna → 18
	Pau → 20
	Joan → 19
	Maria → 21
	```

	Després:

	1. Mostra el nombre de parelles.
	2. Canvia l'edat de `"Anna"` a `19`.
	3. Torna a mostrar el nombre de parelles.
	4. Explica per què no hi ha dues entrades amb la clau `"Anna"`.

### Consultar un valor amb get()
Per obtenir el valor associat a una clau utilitzem `get()`:

```java linenums="1"
int edat = edats.get("Anna");
```

Si tenim:

```text
Anna → 18
Pau → 20
Joan → 19
```

podem fer:

```java linenums="1"
println(edats.get("Pau"));
```

i obtindrem:

```text
20
```

La diferència respecte d'`ArrayList` és important:

```java linenums="1"
llista.get(2);
```

utilitza una **posició**.

En canvi:

```java linenums="1"
edats.get("Pau");
```

utilitza una **clau**.

Podem resumir-ho així:

```text
ArrayList → índex → element
HashMap   → clau → valor
```

### Comprovar si existeix una clau

Abans de consultar una dada pot ser interessant comprovar si la clau existeix. Utilitzem:

```java linenums="1"
edats.containsKey("Anna");
```

El resultat és un `boolean`. Per exemple:

```java linenums="1"
if (edats.containsKey("Anna")) {
    println("Anna està en el mapa");
}
```

També podem comprovar si existeix un valor:

```java linenums="1"
edats.containsValue(18);
```

Però és important distingir les dues operacions:

```text
containsKey()   → busca una clau
containsValue() → busca un valor
```

Normalment, en un `HashMap`, la clau és l'element que utilitzem per identificar una dada.

??? example "Practica-ho tu mateix!"
	###  Busquem una persona
	Crea un `HashMap<String, Integer>` amb els noms i edats de diversos alumnes.

	Demana a l'usuari un nom.

	El programa haurà de:

	1. Comprovar si el nom existeix.
	2. Si existeix, mostrar la seua edat.
	3. Si no existeix, informar l'usuari.

	**Ampliació:** comprova també si existeix algun alumne amb una edat determinada.

### Modificar un valor
Per modificar el valor associat a una clau tornem a utilitzar `put()`. Si tenim:

```java linenums="1"
edats.put("Anna", 18);
```

podem modificar-lo:

```java linenums="1"
edats.put("Anna", 19);
```

Ara:

```text
Anna → 19
```

Per tant, `put()` té dos comportaments:

* si la clau no existeix, crea una nova associació;
* si la clau ja existeix, substitueix el valor associat.

??? example "Practica-ho tu mateix!"
	###  Actualitzem dades
	Crea un `HashMap<String, Double>` que associe el nom d'un producte amb el seu preu.

	Afegeix cinc productes.

	Després:

	1. Mostra el preu d'un producte concret.
	2. Modifica el preu d'un producte.
	3. Torna a mostrar el preu.
	4. Intenta modificar un producte que no existisca.

	**Pregunta:** Què passa en l'últim cas?

### Eliminar elements

Per eliminar una parella clau-valor utilitzem `remove()`:

```java linenums="1"
edats.remove("Anna");
```

S'eliminarà la clau `"Anna"` i el seu valor associat.

Podem comprovar si una clau existeix abans d'eliminar-la:

```java linenums="1"
if (edats.containsKey("Anna")) {
    edats.remove("Anna");
}
```

També podem utilitzar el valor retornat per `remove()`:

```java linenums="1"
Integer edat = edats.remove("Anna");
```

Si la clau existia, obtindrem el valor que hi havia associat.

Podem eliminar totes les associacions amb:

```java linenums="1"
edats.clear();
```

??? example "Practica-ho tu mateix!"
	###  Afegim i eliminem
	Crea un `HashMap<String, String>` que associe:

	```text
	codi de producte → nom del producte
	```

	Per exemple:

	```text
	A01 → Teclat
	A02 → Ratolí
	A03 → Monitor
	```

	El programa haurà de permetre:

	1. Afegir un producte.
	2. Consultar un producte pel seu codi.
	3. Modificar un producte.
	4. Eliminar un producte.
	5. Comprovar si existeix un codi.

### Grandària del HashMap

Utilitzem `size()` per saber quantes parelles clau-valor conté:

```java linenums="1"
println(edats.size());
```	

Si tenim:

```text
Anna → 18
Pau → 20
Joan → 19
```

el resultat serà:

```text
3
```

També podem comprovar si està buit:

```java
edats.isEmpty();
```

Recorda que `size()` compta **parelles clau-valor**, no només claus o només valors.

### Recórrer un HashMap
Un `HashMap` no té índexs, de manera que no podem fer:

```java linenums="1"
edats.get(0);       // ❌
```

Per recórrer totes les parelles podem utilitzar `entrySet()`:

```java linenums="1"
for (Map.Entry<String, Integer> entrada : edats.entrySet()) {
    println(entrada.getKey() + " → " + entrada.getValue());
}
```

Per utilitzar `Map.Entry` necessitem importar `Map`:

```java linenums="1"
import java.util.Map;
```

El mètode `entrySet()` ens permet obtenir totes les parelles clau-valor.

Cada `Entry` conté:

```text
getKey()   → clau
getValue() → valor
```

També podem recórrer només les claus:

```java linenums="1"
for (String nom : edats.keySet()) {
    println(nom);
}
```

O només els valors:

```java linenums="1"
for (Integer edat : edats.values()) {
    println(edat);
}
```

En aquesta primera aproximació, però, recomanaria centrar-se sobretot en `entrySet()`, perquè mostra clarament la naturalesa del `HashMap`: **parelles clau-valor**.

??? example "Practica-ho tu mateix!"
	###  Recorrem el mapa
	Crea un `HashMap<String, Integer>` amb el nom i l'edat de deu persones.

	Recorre el `HashMap` i mostra:

	```text
	Anna → 18
	Pau → 20
	Joan → 19
	...
	```

	Després calcula:

	* quantes persones hi ha;
	* la suma de les edats;
	* l'edat mitjana;
	* l'edat màxima;
	* l'edat mínima.

### keySet() i values()
A més d'`entrySet()`, tenim:

```java linenums="1"
keySet()
```

que retorna el conjunt de claus.

Per exemple:

```java linenums="1"
for (String nom : edats.keySet()) {
    println(nom);
}
```

També tenim:

```java linenums="1"
values()
```

que permet recórrer els valors:

```java linenums="1"
for (Integer edat : edats.values()) {
    println(edat);
}
```

Finalment:

```java linenums="1"
entrySet()
```

permet treballar amb les dues parts simultàniament:

```java linenums="1"
for (Map.Entry<String, Integer> entrada : edats.entrySet()) {
    println(entrada.getKey());
    println(entrada.getValue());
}
```

??? example "Practica-ho tu mateix!"
	###  Claus, valors i parelles
	Crea un `HashMap<String, Double>` amb productes i preus.

	Mostra tres informes diferents:

	1. Només els noms dels productes.
	2. Només els preus.
	3. Producte i preu junts.

	Utilitza en cada cas:

	* `keySet()`;
	* `values()`;
	* `entrySet()`.

### HashMap i mètodes
Podem passar un `HashMap` com a paràmetre d'un mètode.

Per exemple:

```java linenums="1"
void mostraMapa(HashMap<String, Integer> dades) {
    for (Map.Entry<String, Integer> entrada : dades.entrySet()) {
        println(entrada.getKey() + " → " + entrada.getValue());
    }
}
```

Podem cridar-lo:

```java linenums="1"
mostraMapa(edats);
```

També podem crear mètodes que retornen informació del mapa.

Per exemple:

```java linenums="1"
boolean existeix(HashMap<String, Integer> dades, String nom) {
    return dades.containsKey(nom);
}
```

??? example "Practica-ho tu mateix!"
	###  Mètodes per gestionar un HashMap
	Crea un `HashMap<String, Integer>` i implementa aquests mètodes:

	```java linenums="1"
	void mostraDades(HashMap<String, Integer> dades)
	```

	Mostra totes les parelles.

	```java linenums="1"
	boolean existeix(HashMap<String, Integer> dades, String clau)
	```

	Indica si existeix la clau.

	```java linenums="1"
	int consulta(HashMap<String, Integer> dades, String clau)
	```

	Retorna el valor associat.

	```java linenums="1"
	void elimina(HashMap<String, Integer> dades, String clau)
	```

	Elimina l'associació.

	Utilitza els quatre mètodes des del programa principal.

### Un HashMap per comptar elements
Una aplicació molt interessant de `HashMap` és utilitzar-lo per comptar quantes vegades apareix cada element.

Suposem que tenim:

```text
poma
pera
poma
taronja
pera
poma
```

Podem guardar:

```text
poma → 3
pera → 2
taronja → 1
```

El programa pot comprovar si la paraula ja existeix:

```java linenums="1"
if (comptador.containsKey(paraula)) {
    int quantitat = comptador.get(paraula);
    comptador.put(paraula, quantitat + 1);
} else {
    comptador.put(paraula, 1);
}
```

Aquesta és una aplicació molt habitual dels `HashMap`.

??? example "Practica-ho tu mateix!"
	###  Comptador de paraules
	Demana a l'usuari una sèrie de paraules fins que escriga:

	```text
	fi
	```

	Utilitza:

	```java linenums="1"
	HashMap<String, Integer>
	```

	per comptar quantes vegades apareix cada paraula.

	Per exemple, si l'usuari introdueix:

	```text
	casa
	arbre
	casa
	cotxe
	casa
	arbre
	fi
	```

	el programa haurà de mostrar:

	```text
	casa → 3
	arbre → 2
	cotxe → 1
	```

	**Ampliació:** ignora les diferències entre majúscules i minúscules.

#### getOrDefault()
El problema de l'activitat anterior es pot simplificar utilitzant `getOrDefault()`.

Aquest mètode permet obtenir el valor associat a una clau o un valor per defecte si la clau encara no existeix.

Per exemple:

```java
int quantitat = comptador.getOrDefault(paraula, 0);
comptador.put(paraula, quantitat + 1);
```

Si la paraula no existia:

```text
getOrDefault() → 0
```

Si ja existia:

```text
getOrDefault() → nombre actual
```
??? example "Practica-ho tu mateix!"
	###  Comptador simplificat
	Reescriu l'activitat anterior utilitzant:

	```java linenums="1"
	getOrDefault()
	```

	El comportament del programa ha de ser el mateix.

	Compara les dues solucions i explica quina et sembla més senzilla i per què.

### HashMap amb dades generades
Els `HashMap` també poden combinar-se amb les estructures de control que ja coneixem.

Per exemple, podem generar les puntuacions de diversos jugadors:

```java linenums="1"
HashMap<String, Integer> puntuacions = new HashMap<>();

puntuacions.put("Anna", (int) random(0, 101));
puntuacions.put("Pau", (int) random(0, 101));
puntuacions.put("Joan", (int) random(0, 101));
```

Després podem recórrer el mapa i analitzar les dades.

??? example "Practica-ho tu mateix!"
	###  Puntuacions dels jugadors
	Crea un `HashMap<String, Integer>` amb deu jugadors.

	Genera una puntuació aleatòria entre `0` i `100` per a cada jugador.

	El programa haurà de mostrar:

	* totes les puntuacions;
	* la puntuació més alta;
	* la puntuació més baixa;
	* la puntuació mitjana;
	* els jugadors que han aprovat (`>= 50`).

	**Ampliació:** indica el nom del jugador que ha obtingut la puntuació més alta.

### ArrayList, HashSet o HashMap?
Ara ja coneixem tres estructures de dades.

| Necessitat                       | Estructura  |
| -------------------------------- | ----------- |
| Seqüència d'elements             | `ArrayList` |
| Elements sense duplicats         | `HashSet`   |
| Relacionar una clau amb un valor | `HashMap`   |

Per exemple:

#### Llista de tasques

```java linenums="1"
ArrayList<String> tasques;
```

#### Conjunt de codis de producte

```java linenums="1"
HashSet<String> codis;
```

#### Codi de producte i nom

```java linenums="1"
HashMap<String, String> productes;
```

??? question "Activitat 511. Quina estructura necessites?"
	=== "Enunciat"
		Indica si utilitzaries `ArrayList`, `HashSet` o `HashMap` en cadascun dels casos:

		1. Noms dels alumnes ordenats per ordre d'arribada.
		2. Codis de producte que no es poden repetir.
		3. DNI associat al nom d'una persona.
		4. Llista de tasques pendents.
		5. Paraules diferents d'un text.
		6. Matrícula associada a la nota final.
		7. Resultats de 50 tirades de dau.
		8. Usuaris d'una aplicació identificats pel seu nom d'usuari.

		En cada cas, justifica la resposta.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Elecció de l'estructura de dades** | Selecciona correctament `ArrayList`, `HashSet` o `HashMap` en els huit casos, d'acord amb les necessitats de cada situació. | Selecciona correctament l'estructura en set casos. | Selecciona correctament l'estructura en cinc o sis casos. | Selecciona correctament l'estructura en un, dos, tres o quatre casos. | No selecciona cap estructura adequada o no respon. |
		| **Comprensió de les característiques de cada estructura** | Diferencia clarament les llistes ordenades, els conjunts sense duplicats i les associacions entre claus i valors. | Comprèn les diferències principals, amb alguna imprecisió menor. | Identifica algunes característiques, però confon parcialment les estructures. | Mostra una comprensió molt limitada de les característiques de les estructures. | No demostra comprendre les característiques de les estructures. |
		| **Justificació de les respostes** | Justifica tots els casos relacionant l'estructura triada amb les necessitats de guardar, ordenar, evitar repeticions o associar dades. | Justifica adequadament la majoria dels casos, amb alguna explicació poc precisa. | Justifica alguns casos, però les explicacions són incompletes o massa generals. | Dona justificacions mínimes, incorrectes o que no expliquen l'elecció. | No justifica les respostes. |
		| **Identificació de claus i valors en `HashMap`** | Identifica correctament quina dada actua com a clau i quina com a valor en els casos d'associació, com ara DNI i nom, matrícula i nota, o nom d'usuari i dades associades. | Identifica correctament les claus i els valors en la majoria dels casos. | Identifica algunes claus i valors, però presenta confusions. | Confón habitualment les claus i els valors o no explica l'associació. | No identifica les claus ni els valors. |
		| **Precisió i claredat de les respostes** | Presenta les huit respostes de manera ordenada, clara i amb terminologia adequada. | Les respostes són comprensibles, amb alguna imprecisió menor. | La presentació és irregular o algunes respostes són ambigües. | Les respostes són difícils d'entendre o estan desordenades. | No presenta respostes comprensibles. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		**Orientació de resolució**

		| Situació | Estructura | Justificació | 
		|---|---|---|
		| 1 | Arrai | La quantitat d'elements és fixa i coneguda des de l'inici (7 valors), sense insercions ni eliminacions dinàmiques. |
		| 2 | List | El nombre d'usuaris varia dinàmicament a mesura que es connecten o es desconnecten, i cal afegir i eliminar elements amb facilitat. |
		| 3 | Set | Impedeix per definició que un mateix nom aparega més d'una vegada dins del conjunt. |
		| 4 | Queue | Gestiona l'atenció seguint l'ordre d'arribada: el primer que entra és el primer que s'atén. |
		| 5 | Map | Permet associar directament cada clau (DNI) amb el seu valor corresponent (nom) per a consultes immediates. |
		| 6 | Array | Són exactament 30 notes en una mida tancada, idònies per a un accés directe i senzill per índex. |
		| 7 | Set | Filtra automàticament els duplicats i conserva únicament les paraules diferents. |
		| 8 | List | Permet inserir i esborrar productes dinàmicament i conserva elements repetits (com diverses unitats d'un mateix article). |
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

??? question "Activitat 512. Inventari d'una botiga"
	=== "Enunciat"
		Crea un programa per gestionar l'inventari d'una botiga.

		Utilitza:

		```java linenums="1"
		HashMap<String, Integer> inventari;
		```

		La clau serà el **codi del producte** i el valor serà la **quantitat disponible**.

		Per exemple:

		```text
		A001 → 15
		A002 → 7
		A003 → 23
		```

		El programa haurà d'oferir:

		```text
		1. Afegir producte
		2. Consultar existències
		3. Reposar producte
		4. Vendre producte
		5. Eliminar producte
		6. Mostrar inventari
		7. Mostrar productes sense existències
		8. Mostrar nombre de productes
		0. Eixir
		```

		### 1. Afegir producte

		Demana:

		* codi;
		* quantitat inicial.

		No permetes crear un producte amb un codi que ja existisca.

		### 2. Consultar existències

		Demana un codi i mostra la quantitat disponible.

		### 3. Reposar producte

		Demana un codi i una quantitat.

		Augmenta les existències.

		### 4. Vendre producte

		Demana un codi i una quantitat.

		Abans de fer la venda comprova que hi haja prou existències.

		### 5. Eliminar producte

		Elimina el producte del mapa.

		### 6. Mostrar inventari

		Mostra totes les parelles:

		```text
		A001 → 15 unitats
		A002 → 7 unitats
		A003 → 23 unitats
		```

		### 7. Productes sense existències

		Recorre el mapa i mostra els productes amb quantitat `0`.

		### 8. Nombre de productes

		Mostra el nombre de codis diferents emmagatzemats.

		### Condicions

		El programa haurà d'utilitzar:

		* `put()`;
		* `get()`;
		* `getOrDefault()`;
		* `containsKey()`;
		* `remove()`;
		* `size()`;
		* `clear()`;
		* `entrySet()`.

		A més, haurà d'utilitzar mètodes per separar les diferents operacions.

		### Ampliació

		Modifica el programa perquè utilitze dues estructures:

		```java linenums="1"
		HashMap<String, String> productes;
		HashMap<String, Integer> existencies;
		```

		La primera associarà:

		```text
		codi → nom
		```

		i la segona:

		```text
		codi → quantitat
		```

		D'aquesta manera, un codi de producte permetrà consultar tant el seu nom com les existències.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Funcionament de l'inventari i opcions** | Implementa correctament totes les opcions del menú de gestió de l'inventari, incloent-hi validacions (com evitar codis duplicats o comprovar existències abans de vendre). | Implementa la majoria de les opcions i validacions requerides, amb errors menors de lògica. | Implementa algunes opcions bàsiques, però falla en validacions clau o en operacions importants. | Presenta moltes opcions incompletes o amb errors greus de funcionament. | No implementa pràcticament cap opció del programa o no respon. |
		| **Ús de mètodes de `HashMap`** | Utilitza correctament i de manera rigorosa tots els mètodes requerits (`put`, `get`, `getOrDefault`, `containsKey`, `remove`, `size`, `clear`, `entrySet`). | Utilitza la majoria dels mètodes de manera adequada, amb alguna petita errada en la sintaxi o lògica. | Utilitza alguns mètodes de `HashMap`, però comet errors freqüents o en deixa molts sense emprar. | Utilitza de manera molt limitada o incorrecta els mètodes del mapa. | No utilitza els mètodes de `HashMap` sol·licitats. |
		| **Modularitat i estructura del codi** | Organitza el codi de manera exemplar mitjançant mètodes independents per separar cada operació i responsabilitat. | El codi empra mètodes per separar les operacions, tot i que podria estar millor modularitzat en algun punt. | La modularitat és escassa; concentra massa lògica en el mètode principal o pocs mètodes. | Estructura el codi sense gaire criteri modular, amb codi repetitiu o excessivament llarg. | No utilitza mètodes per estructurar el programa. |
		| **Gestió de l'ampliació** | Resol correctament l'ampliació utilitzant de forma coherent les dues estructures (`productes` i `existencies`) sincronitzades. | Intenta l'ampliació amb bon criteri, tot i presentar algun petit desajust en la sincronització de les dades. | Implementa parcialment l'ampliació però amb confusions importants en el maneig dels dos mapes. | Intenta l'ampliació però no aconsegueix relacionar correctament ambdós mapes. | No realitza l'ampliació ni demostra comprendre-la. |
		| **Qualitat, neteja i llegibilitat** | El codi és net, ben comentat, amb noms de variables/mètodes clars i segueix les bones pràctiques de programació en Java. | El codi és clar i entenedor, amb detalls menors millorables quant a format o nomenclatura. | Presenta problemes de llegibilitat, nomenclatures poc descriptives o absència de comentaris útils. | El codi és desorganitzat, difícil d'entendre i presenta errors greus d'estil. | El codi no és funcional o no presenta un format acceptable. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act512.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

### Resum
Els principals mètodes de `HashMap` que hem treballat són:

| Mètode                      | Funció                                |
| --------------------------- | ------------------------------------- |
| `put(clau, valor)`          | Afig o modifica una associació        |
| `get(clau)`                 | Obtén el valor associat a una clau    |
| `getOrDefault(clau, valor)` | Obtén el valor o un valor per defecte |
| `containsKey(clau)`         | Comprova si existeix una clau         |
| `containsValue(valor)`      | Comprova si existeix un valor         |
| `remove(clau)`              | Elimina una associació                |
| `size()`                    | Retorna el nombre de parelles         |
| `isEmpty()`                 | Comprova si està buit                 |
| `clear()`                   | Elimina totes les associacions        |
| `keySet()`                  | Permet recórrer les claus             |
| `values()`                  | Permet recórrer els valors            |
| `entrySet()`                | Permet recórrer les parelles          |

La idea fonamental és:

```text
ArrayList → índex → element

HashSet   → element únic

HashMap   → clau → valor
```

Un `HashMap` és especialment útil quan tenim una dada que serveix per **identificar** una altra dada.

Per exemple:

```text
DNI       → persona
matrícula → nota
codi      → producte
usuari    → contrasenya
paraula   → freqüència
jugador   → puntuació
```

A partir d'ací ja tenim les tres estructures fonamentals treballades:

```text
ArrayList
    ↓
seqüències

HashSet
    ↓
elements únics

HashMap
    ↓
relacions clau → valor
```
### TreeSet i LinkedList
Ja coneixem les principals col·leccions de Java:

* `ArrayList`: llista d'elements amb accés per índex.
* `HashSet`: conjunt d'elements sense duplicats.
* `HashMap`: associació entre claus i valors.

Ara estudiarem dues col·leccions més:

* `TreeSet`: un conjunt que, a més de no permetre duplicats, manté els elements ordenats.
* `LinkedList`: una llista que també pot utilitzar-se com a cua o com a doble cua.

Aquestes dues col·leccions ens permetran veure que diferents implementacions poden oferir comportaments diferents encara que compartisquen una mateixa interfície.

## TreeSet

!!! success "Criteris d'avaluació associats"
    - [x] RA6.5. S'han reconegut les característiques i avantatges de cadascuna de les col·leccions de dades disponibles.

Un `TreeSet` és una implementació de `Set` que **no permet elements duplicats i manté els elements ordenats**.

A diferència de `HashSet`, que no garanteix cap ordre d'iteració, `TreeSet` manté els elements segons el seu ordre natural o segons un `Comparator` proporcionat en crear-lo.

Per exemple:

```java linenums="1"
HashSet<Integer> numeros = new HashSet<>();

numeros.add(40);
numeros.add(10);
numeros.add(30);
numeros.add(20);
```

No hem de suposar cap ordre concret en recórrer el `HashSet`.

Amb un `TreeSet`:

```java linenums="1"
TreeSet<Integer> numeros = new TreeSet<>();

numeros.add(40);
numeros.add(10);
numeros.add(30);
numeros.add(20);
```

en recórrer-lo obtindrem els elements ordenats:

```text
10
20
30
40
```

Per tant:

```text
HashSet → elements únics
TreeSet → elements únics i ordenats
```

??? example "Practica-ho tu mateix!"
	###  HashSet o TreeSet?
	Crea dos conjunts:

	```java
	HashSet<Integer> hashSet = new HashSet<>();
	TreeSet<Integer> treeSet = new TreeSet<>();
	```

	Afig als dos conjunts els nombres:

	```text
	45, 12, 78, 3, 45, 21, 12, 90, 34
	```

	Recorre els dos conjunts i mostra els seus elements.

	Després respon:

	1. Quants elements conté cada conjunt?
	2. Què ha passat amb els duplicats?
	3. Quina diferència observes en l'ordre dels elements?
	4. En quin cas seria més interessant utilitzar `TreeSet`?

### Crear un TreeSet
Importem la classe:

```java linenums="1"
import java.util.TreeSet;
```

Podem crear un conjunt de nombres:

```java linenums="1"
TreeSet<Integer> numeros = new TreeSet<>();
```

O de cadenes:

```java linenums="1"
TreeSet<String> noms = new TreeSet<>();
```

Per exemple:

```java linenums="1"
TreeSet<String> noms = new TreeSet<>();

noms.add("Joan");
noms.add("Anna");
noms.add("Pau");
noms.add("Maria");
```

Quan recorrem el conjunt, els noms apareixen ordenats segons l'ordre natural de `String`.

```text
Anna
Joan
Maria
Pau
```

L'ordre natural depèn del tipus d'element. En tipus com `Integer` o `String`, Java ja disposa d'un criteri d'ordenació natural. Per a un `TreeSet` sense `Comparator`, els elements han de ser comparables entre ells.

### Afegir i eliminar elements

Els mètodes bàsics són molt semblants als de `HashSet`:

```java linenums="1"
TreeSet<String> noms = new TreeSet<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

noms.remove("Pau");
```

També podem comprovar si existeix un element:

```java linenums="1"
noms.contains("Anna");
```

I consultar la grandària:

```java linenums="1"
noms.size();
```

Per tant:

| `HashSet`          | `TreeSet`                   |
| ------------------ | --------------------------- |
| `add()`            | `add()`                     |
| `remove()`         | `remove()`                  |
| `contains()`       | `contains()`                |
| `size()`           | `size()`                    |
| `clear()`          | `clear()`                   |
| No garanteix ordre | Manté els elements ordenats |

??? example "Practica-ho tu mateix!"
	###  Conjunt ordenat de noms
	Crea un `TreeSet<String>` que continga els noms de deu alumnes.

	Afig els noms en un ordre qualsevol.

	Després:

	1. Mostra tots els noms.
	2. Comprova si existeix un alumne concret.
	3. Elimina un alumne.
	4. Mostra la grandària.
	5. Afig un alumne nou.
	6. Torna a mostrar el conjunt.

	**Pregunta:** Per què no necessitem implementar nosaltres un algorisme d'ordenació?

### Primer i últim element
Una de les principals diferències respecte de `HashSet` és que `TreeSet` coneix l'ordre dels seus elements.

Per això podem consultar el primer i l'últim:

```java linenums="1"
numeros.first();
numeros.last();
```

Per exemple:

```java linenums="1"
TreeSet<Integer> numeros = new TreeSet<>();

numeros.add(40);
numeros.add(10);
numeros.add(30);
numeros.add(20);

println(numeros.first());
println(numeros.last());
```

Obtindrem:

```text
10
40
```

També disposem de:

```java
numeros.pollFirst();
numeros.pollLast();
```

que obtenen i eliminen, respectivament, el primer i l'últim element.

??? example "Practica-ho tu mateix!"
	###  Extrems d'un conjunt
	Genera un `TreeSet<Integer>` amb 20 nombres aleatoris entre `1` i `100`.

	Mostra:

	* el nombre més menut;
	* el nombre més gran;
	* el nombre d'elements diferents.

	Després elimina el més menut i el més gran i torna a mostrar els resultats.

### Buscar elements propers
`TreeSet` ofereix algunes operacions especialment interessants perquè els elements estan ordenats.

Les principals són:

```java linenums="1"
lower()
floor()
ceiling()
higher()
```

Suposem que tenim:

```text
10  20  30  40  50
```

Si busquem el `30`:

```text
lower(30)   → 20
floor(30)   → 30
ceiling(30) → 30
higher(30)  → 40
```

La diferència és:

| Mètode       | Significat                                                     |
| ------------ | -------------------------------------------------------------- |
| `lower(x)`   | Major que? No: el major element **estrictament menor** que `x` |
| `floor(x)`   | Element menor o igual que `x`                                  |
| `ceiling(x)` | Element major o igual que `x`                                  |
| `higher(x)`  | Element estrictament major que `x`                             |

Aquestes operacions formen part de `NavigableSet`, que amplia les possibilitats de navegació d'un conjunt ordenat.

??? example "Practica-ho tu mateix!"
	###  El nombre més pròxim
	Crea un `TreeSet<Integer>` amb les puntuacions d'una competició.

	Demana una puntuació de referència.

	El programa haurà de mostrar:

	* la puntuació immediatament inferior;
	* la puntuació inferior o igual;
	* la puntuació superior o igual;
	* la puntuació immediatament superior.

	Controla els casos en què no existeix un element que complisca la condició.

### Recorregut en ordre invers
Podem recórrer un `TreeSet` en ordre descendent amb:

```java linenums="1"
for (Integer numero : numeros.descendingSet()) {
    println(numero);
}
```

També existeix:

```java linenums="1"
descendingIterator()
```

però de moment ens quedarem amb `descendingSet()` perquè resulta més senzill d'entendre.

??? example "Practica-ho tu mateix!"
	###  Classificació
	Crea un `TreeSet<String>` amb els noms dels participants d'una activitat.

	Mostra:

	1. els participants en ordre alfabètic;
	2. els participants en ordre alfabètic invers.

### Ordenació personalitzada
Fins ara hem utilitzat l'ordre natural dels elements.

Però podem indicar un criteri d'ordenació diferent mitjançant un `Comparator`.

Per exemple, podem ordenar nombres de major a menor:

```java linenums="1"
TreeSet<Integer> numeros =
    new TreeSet<>((a, b) -> b - a);
```

Ara els elements apareixeran:

```text
90
70
50
20
10
```

En aquesta primera aproximació no és necessari aprofundir en la sintaxi de les expressions lambda. L'objectiu és entendre que un `TreeSet` pot rebre un criteri que determine l'ordre.

??? example "Practica-ho tu mateix!"
	###  De major a menor
	Crea un `TreeSet<Integer>` que mantinga els nombres de major a menor.

	Afig:

	```text
	12, 45, 7, 89, 34, 45, 12, 3
	```

	Mostra el resultat.

	Després respon:

	1. Hi ha duplicats?
	2. Quin és el primer element?
	3. Quin és l'últim?
	4. Quin criteri d'ordenació s'està utilitzant?

### TreeSet i rangs
Com que els elements estan ordenats, podem treballar amb intervals.

Per exemple:

```java linenums="1"
TreeSet<Integer> numeros = new TreeSet<>();

numeros.add(10);
numeros.add(20);
numeros.add(30);
numeros.add(40);
numeros.add(50);
numeros.add(60);
```

Podem obtenir els elements menors que `40`:

```java linenums="1"
numeros.headSet(40);
```

Els elements majors o iguals que `40`:

```java linenums="1"
numeros.tailSet(40);
```

I també podem treballar amb un interval:

```java linenums="1"
numeros.subSet(20, 50);
```

Aquesta última operació inclou `20` però no `50` en la forma de dos arguments.

??? example "Practica-ho tu mateix!"
	###  Classifiquem puntuacions
	Crea un `TreeSet<Integer>` amb les puntuacions obtingudes en una prova.

	Mostra:

	* puntuacions inferiors a `50`;
	* puntuacions entre `50` i `80`;
	* puntuacions superiors o iguals a `80`.

	**Ampliació:** permet que els límits els introduïsca l'usuari.

## LinkedList

!!! success "Criteris d'avaluació associats"
    - [x] RA6.3. S'han utilitzat llistes per emmagatzemar i processar informació.
	- [X] RA6.5. S'han reconegut les característiques i avantatges de cadascuna de les col·leccions de dades disponibles.

`LinkedList` és una implementació de `List` basada en una estructura d'enllaços entre elements. En Java també implementa `Queue` i `Deque`, per la qual cosa es pot utilitzar com una llista, una cua o una doble cua.

Això fa que `LinkedList` siga especialment interessant per estudiar diferents formes de gestionar una seqüència d'elements.

Podem crear-la així:

```java linenums="1"
import java.util.LinkedList;

LinkedList<String> noms = new LinkedList<>();
```

A diferència de `HashSet` i `TreeSet`, una `LinkedList`:

* permet elements repetits;
* manté l'ordre dels elements;
* permet accedir als elements mitjançant índex;
* permet treballar fàcilment amb el principi i el final de la llista.

La documentació de Java defineix `LinkedList` com una llista doblement enllaçada.

### Operacions bàsiques
Podem utilitzar molts dels mètodes que ja coneixem d'`ArrayList`:

```java linenums="1"
LinkedList<String> noms = new LinkedList<>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

println(noms.get(1));
println(noms.size());

noms.set(1, "Maria");
noms.remove(0);
```

Per tant, `LinkedList` implementa `List` i comparteix moltes operacions amb `ArrayList`.

??? example "Practica-ho tu mateix!"
	###  La meua primera LinkedList
	Crea una `LinkedList<String>` amb cinc noms.

	El programa haurà de:

	1. Mostrar la llista.
	2. Mostrar el primer element.
	3. Mostrar l'últim element.
	4. Substituir un element.
	5. Eliminar un element.
	6. Mostrar la grandària final.

	Compara el codi amb el que utilitzaries amb `ArrayList`.

### Afegir al principi i al final
Una de les característiques més interessants de `LinkedList` és que podem afegir elements directament al principi o al final.

```java linenums="1"
noms.addFirst("Anna");
noms.addLast("Pau");
```

També podem utilitzar:

```java linenums="1"
noms.getFirst();
noms.getLast();
```

i:

```java linenums="1"
noms.removeFirst();
noms.removeLast();
```

Aquestes operacions formen part de les funcionalitats de `Deque` que proporciona `LinkedList`.

??? example "Practica-ho tu mateix!"
	###  Principi i final
	Crea una `LinkedList<Integer>` buida.

	Realitza les operacions següents:

	1. Afig `10` al final.
	2. Afig `20` al final.
	3. Afig `5` al principi.
	4. Afig `1` al principi.
	5. Mostra la llista.
	6. Elimina el primer element.
	7. Elimina l'últim element.
	8. Mostra la llista final.

	Fes una traça de totes les modificacions.

### LinkedList com a Queue
Una cua segueix habitualment el principi:

!!! info "FIFO"
	**FIFO — First In, First Out**

És a dir, el primer element que entra és el primer que ix.

Podem utilitzar una `LinkedList` com a cua:

```java linenums="1"
LinkedList<String> cua = new LinkedList<>();

cua.addLast("Anna");
cua.addLast("Pau");
cua.addLast("Joan");
```

Ara tenim:

```text
Anna → Pau → Joan
```

Per traure el primer:

```java linenums="1"
cua.removeFirst();
```

Ara:

```text
Pau → Joan
```

També podem utilitzar els mètodes de `Queue`:

```java linenums="1"
cua.offer("Maria");
String persona = cua.poll();
```

`poll()` retorna i elimina el primer element de la cua, o retorna `null` si la cua està buida.

??? example "Practica-ho tu mateix!"
	###  La cua del menjador
	Crea una cua de persones que esperen per entrar al menjador.

	El programa haurà de permetre:

	1. Afegir una persona al final de la cua.
	2. Atendre la primera persona.
	3. Mostrar la persona que està esperant primera.
	4. Mostrar totes les persones que esperen.
	5. Indicar quantes persones hi ha a la cua.

	Utilitza:

	```java linenums="1"
	offer()
	peek()
	poll()
	size()
	```

	**Pregunta:** Per què una `Queue` no s'hauria de gestionar accedint arbitràriament als índexs?

### LinkedList com a Deque
Una `Deque` és una cua de doble extrem.

Això significa que podem afegir i eliminar elements tant pel principi com pel final.

Amb `LinkedList` podem utilitzar:

```java linenums="1"
addFirst()
addLast()

removeFirst()
removeLast()
```

Per exemple:

```java linenums="1"
LinkedList<String> deque = new LinkedList<>();

deque.addFirst("A");
deque.addLast("B");
deque.addFirst("C");
deque.addLast("D");
```

Tenim:

```text
C → A → B → D
```

Podem eliminar pels dos extrems:

```java linenums="1"
deque.removeFirst();
deque.removeLast();
```

Ara queda:

```text
A → B
```

??? example "Practica-ho tu mateix!"
	### Cua de doble extrem
	Simula una cua de persones que poden entrar tant per la porta principal com per una porta lateral.

	El programa haurà de permetre:

	* afegir una persona al principi;
	* afegir una persona al final;
	* eliminar la primera persona;
	* eliminar l'última persona;
	* mostrar totes les persones.

	Utilitza una `LinkedList<String>`.

### LinkedList com a pila
Una pila segueix el principi:

!!! info "LIFO"
	**LIFO — Last In, First Out**

L'últim element que entra és el primer que ix.

Amb `LinkedList` podem utilitzar:

```java linenums="1"
push()
pop()
peek()
```

Per exemple:

```java linenums="1"
LinkedList<String> pila = new LinkedList<>();

pila.push("A");
pila.push("B");
pila.push("C");
```

La pila serà:

```text
C
B
A
```

Si fem:

```java linenums="1"
pila.pop();
```

obtindrem `"C"`.

??? example "Practica-ho tu mateix!"
	###  Historial d'accions
	Crea una pila d'accions utilitzant:

	```java
	LinkedList<String>
	```

	Cada vegada que l'usuari realitze una acció, afegeix-la amb `push()`.

	El programa haurà de permetre:

	1. Registrar una acció.
	2. Consultar l'última acció.
	3. Desfer l'última acció.
	4. Mostrar les accions pendents.

	Utilitza:

	```java
	push()
	peek()
	pop()
	```

	**Pregunta:** Per què aquest comportament és LIFO?

### ArrayList o LinkedList?
Ara podem comparar les dues implementacions de `List`.

```text
ArrayList
    ↓
llista basada en un array redimensionable

LinkedList
    ↓
llista doblement enllaçada
```

Les dues permeten:

* duplicats;
* índexs;
* `get()`;
* `set()`;
* `add()`;
* `remove()`;
* recorregut.

Però `LinkedList` ofereix, a més, operacions específiques per treballar amb els extrems i amb les interfícies `Queue` i `Deque`.

Per a l'alumnat és important no transmetre la idea que `LinkedList` és simplement «una `ArrayList` més ràpida».

En realitat són implementacions diferents de `List` i tenen característiques de rendiment diferents. La documentació de Java assenyala que les operacions indexades d'una `LinkedList` recorren la llista des de l'extrem més proper, mentre que `ArrayList` proporciona accés directe per índex.

## Comparativa

!!! success "Criteris d'avaluació associats"
    - [x] RA6.5. S'han reconegut les característiques i avantatges de cadascuna de les col·leccions de dades disponibles.

Ja coneixem cinc estructures importants:

| Estructura   | Característica principal                        |
| ------------ | ----------------------------------------------- |
| `ArrayList`  | Llista redimensionable amb accés per índex      |
| `LinkedList` | Llista que també funciona com `Queue` i `Deque` |
| `HashSet`    | Conjunt sense duplicats i sense ordre garantit  |
| `TreeSet`    | Conjunt sense duplicats i ordenat               |
| `HashMap`    | Relació entre claus i valors                    |

Podem representar-les així:

```mermaid
classDiagram
	Iterable <|-- Collection
	Collection <|-- List
	Collection <|-- Set
	Collection <|-- Map
	List <|.. ArrayList
	List <|.. LinkedList
	Set <|.. HashSet
    Set <|.. TreeSet
	Map <|.. HashMap
```

Recorda que `HashMap` és diferent de les altres perquè no implementa `Collection`: representa associacions entre claus i valors. `List` és una col·lecció ordenada amb accés posicional; `Set` representa elements sense duplicats.

??? question "Activitat 513. Tria la col·lecció"
	=== "Enunciat"
		Per a cada situació, escull una estructura:

		* `ArrayList`
		* `LinkedList`
		* `HashSet`
		* `TreeSet`
		* `HashMap`

		#### Situacions

		1. Guardar els alumnes d'una classe i consultar-los per posició.
		2. Guardar codis de producte sense permetre duplicats.
		3. Guardar els codis de producte sense duplicats i sempre ordenats.
		4. Relacionar el DNI d'una persona amb el seu nom.
		5. Gestionar una cua de persones que esperen.
		6. Guardar les paraules d'un text sense repeticions i ordenades.
		7. Gestionar una pila d'accions que es poden desfer.
		8. Guardar una llista de tasques on poden apareixer tasques repetides.
		9. Associar cada jugador amb la seua puntuació.
		10. Gestionar una estructura on necessitem inserir i eliminar elements pels dos extrems.

		Per a cada resposta, escriu una justificació d'una o dues frases.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Elecció de l'estructura de dades** | Selecciona correctament l'estructura (`ArrayList`, `LinkedList`, `HashSet`, `TreeSet` o `HashMap`) en els deu casos d'acord amb la seua eficiència i característiques. | Selecciona correctament l'estructura en vuit o nou casos. | Selecciona correctament l'estructura entre sis i set casos. | Selecciona correctament l'estructura en cinc casos o menys. | No selecciona cap estructura adequada o no respon. |
		| **Diferenciació entre conjunts i llistes** | Distingeix amb total claredat quan cal utilitzar col·leccions lineals amb elements repetits o ordenats per posició enfront de conjunts sense duplicats. | Distingeix correctament la majoria de vegades, amb alguna imprecisió menor. | Confon ocasionalment l'ús de llistes i conjunts segons les necessitats de la situació. | Mostra una confusió generalitzada entre llistes i conjunts. | No distingeix entre estructures lineals i conjunts. |
		| **Diferenciació entre elements ordenats i no ordenats** | Identifica a la perfecció quan s'exigeix un ordre específic (com `TreeSet`) en comparació amb conjunts o mapes no ordenats (`HashSet`, `HashMap`). | Identifica l'ordenació adequadament en la majoria de casos. | Té dubtes o confon l'ús d'estructures ordenades (`TreeSet`) amb les no ordenades. | No té en compte el requisit d'ordenació en cap dels casos pertinents. | No comprèn el concepte d'ordenació d'elements. |
		| **Ús de mapes i cues/piles** | Assigna amb precisió els mapes per a associacions clau-valor i les estructures adequades per a cues, piles o insercions per extrems (`LinkedList`). | Assigna correctament mapes i cues/piles en la majoria dels casos. | Presenta errades en la distinció entre mapes i altres estructures lineals especials. | Confon greument l'ús de mapes o estructures de tipus FIFO/LIFO. | No identifica l'ús de mapes ni estructures especials. |
		| **Justificació de les respostes** | Justifica de manera concisa (1-2 frases) tots els casos relacionant l'estructura triada amb les propietats tècniques necessàries. | Justifica adequadament la majoria dels casos amb explicacions breus i correctes. | Les justificacions són incompletes, massa generals o poc precises. | Dona justificacions mínimes o incorrectes que no avalen l'elecció. | No justifica les respostes. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		| Situació | Estructura | Justificació |
		|---|---|---|
		| 1 | ArrayList | Permet emmagatzemar elements ordenats indexadament i accedir-hi de manera ràpida per posició (get(i)). |
		| 2 | HashSet | Impedeix automàticament els elements repetits i comprova l'existència d'un codi de forma àgil. |
		| 3 | TreeSet | Combina l'absència de duplicats pròpia d'un conjunt amb el manteniment automàtic de l'ordre natural. |
		| 4 | HashMap | Associa cada clau única (DNI) amb un valor (nom) per recuperar la informació directament a partir del DNI. |
		| 5 | LinkedList | Facilita inserir al final i extraure/atendre pel principi seguint l'ordre d'arribada. |
		| 6 | TreeSet | Elimina les paraules repetides i les manté ordenades alfabèticament sense necessitat d'ordenar-les manualment. |
		| 7 | LinkedList | Permet apilar i desapilar elements fàcilment per un mateix extrem (últim a entrar, primer a eixir). |
		| 8 | ArrayList | Manté l'ordre d'inserció i permet duplicats mentre creix o decreix dinàmicament. |
		| 9 | HashMap | Relaciona directament cada jugador (clau) amb la puntuació corresponent (valor) per consultar-la o actualitzar-la fàcilment. |
		| 10 | LinkedList | Està dissenyada per operar de manera eficient tant pel principi com pel final de l'estructura. |

		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

??? question "Activitat 514. Gestor de cua"
	=== "Enunciat"
		Crea un programa per gestionar una cua d'atenció al públic.

		Utilitza:

		```java
		LinkedList<String> cua;
		```

		El menú serà:

		```text
		1. Afegir persona
		2. Atendre persona
		3. Consultar qui serà la següent
		4. Mostrar cua
		5. Mostrar nombre de persones
		6. Afegir persona amb prioritat
		7. Atendre l'última persona
		0. Eixir
		```

		### Funcionament

		**1. Afegir persona**

		Afig la persona al final.

		**2. Atendre persona**

		Elimina la primera persona de la cua.

		**3. Consultar**

		Mostra la primera persona sense eliminar-la.

		**4. Mostrar cua**

		Mostra totes les persones en ordre.

		**5. Nombre**

		Mostra quantes persones estan esperant.

		**6. Prioritat**

		Afig la persona al principi.

		**7. Atendre l'última**

		Elimina la persona que està al final.

		### Mètodes

		Utilitza les operacions adequades de `LinkedList`:

		```java
		addLast()
		addFirst()

		getFirst()
		getLast()

		removeFirst()
		removeLast()

		size()
		```

		### Condicions

		Controla:

		* cua buida;
		* intents d'atendre quan no hi ha ningú;
		* consulta de la primera persona quan la cua està buida.

		### Ampliació

		Implementa el programa utilitzant les referències de tipus:

		```java
		Queue<String> cua;
		```

		i després:

		```java
		Deque<String> cua;
		```

		Explica què guanyem i què perdem en declarar la variable amb cadascun d'aquests tipus.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Implementació de la cua amb `LinkedList`** | Utilitza correctament el `LinkedList<String>` i implementa de manera impecable totes les operacions bàsiques de tipus cua (FIFO) i afegits especials. | Implementa la cua i les operacions bàsiques amb alguna errada menor o menyspreable. | Presenta dificultats en l'ús de les operacions o en la gestió general de la llista enllaçada com a cua. | Mostra un ús molt deficient o erroni de les operacions de la `LinkedList`. | No utilitza el `LinkedList` ni implementa la cua. |
		| **Ús de mètodes específics d'extrems** | Empra amb total precisió els mètodes requerits (`addLast()`, `addFirst()`, `getFirst()`, `getLast()`, `removeFirst()`, `removeLast()`, `size()`) per gestionar ambdós extrems. | Utilitza correctament la majoria dels mètodes de la llista per als extrems, amb alguna confusió puntual. | Confon algun mètode d'inserció o eliminació entre el principi i el final. | Utilitza els mètodes d'extrems de manera totalment errònia o no els empra. | No empra cap mètode específic d'extrems. |
		| **Control de casos límit (Errors i cua buida)** | Controla de manera robusta i elegant tots els casos límit (cua buida, intents d'atendre o consultar sense ningú esperant) evitant excepcions incontrolades. | Controla la majoria de casos límit, tot i que algun pot fallar o mostrar missatges poc clars. | Controla de manera molt bàsica o incompleta algunes situacions de cua buida. | No comprova si la cua està buida abans de consultar o eliminar elements. | No implementa cap control de límits ni errors. |
		| **Ampliació amb `Queue` i `Deque`** | Implementa correctament l'ampliació declarant la variable amb `Queue` i `Deque`, i explica amb rigor i claredat què es guanya i es perd amb cadascun d'aquests tipus (restricció d'interfícies). | Implementa l'ampliació de tipus i raona les diferències de manera acceptable, amb alguna imprecisió menor. | Intenta l'ampliació o la reflexió teòrica però amb errors conceptuals o explicacions molt vagues. | Mostra una comprensió molt limitada de les interfícies `Queue` i `Deque`. | No realitza l'ampliació ni respon a la reflexió final. |
		| **Estructura del programa i modularitat** | Presenta un codi net, ben estructurat, amb un menú funcional i una bona separació en mètodes per a cada operació. | El programa funciona correctament i està ordenat, tot i que podria millorar la modularitat. | El codi té problemes d'estructura, falta de modularitat o algunes opcions no funcionen del tot. | El programa presenta errors greus de compilació o lògica en múltiples opcions. | No presenta un programa funcional o no respon. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act514.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

??? question "Activitat 515. Les col·leccions davant d'un problema"
	=== "Enunciat"
		Ara hauràs de resoldre un problema utilitzant més d'una col·lecció.

		Una aplicació rep informació dels participants d'un torneig.

		De cada participant tenim:

		* nom;
		* puntuació.

		El programa haurà de permetre:

		1. Registrar participants.
		2. Evitar que un mateix participant es registre dues vegades.
		3. Consultar la puntuació d'un participant.
		4. Mostrar tots els participants.
		5. Mostrar les puntuacions diferents.
		6. Mostrar les puntuacions ordenades.
		7. Actualitzar la puntuació d'un participant.

		### Proposta

		Utilitza almenys dues de les estructures següents:

		```java linenums="1"
		HashMap<String, Integer>
		HashSet<Integer>
		TreeSet<Integer>
		ArrayList<String>
		```

		Decideix quina estructura utilitzes per a cada necessitat i justifica la decisió.

		**Important:** no hi ha una única combinació obligatòria. El més important és justificar per què cada estructura resol la necessitat concreta.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Selecció de les estructures de dades** | Tria i combina amb total encert almenys dues estructures de les proposades (`HashMap`, `HashSet`, `TreeSet`, `ArrayList`) per cobrir totes les funcionalitats del torneig amb màxima eficiència. | Selecciona i combina estructures adequades per a la majoria de necessitats, amb alguna opció millorable. | Utilitza algunes estructures correctes, però la combinació o elecció presenta ineficiències evidents. | Tria estructures totalment inadequades per al problema plantejat. | No utilitza les estructures de dades demanades o no respon. |
		| **Implementació de registres i evasió de duplicats** | Resol impecablement el registre de participants evitant duplicats (per exemple, emprant les claus d'un `HashMap` o un conjunt auxiliar) i permet consultar puntuacions ràpidament. | Implementa el registre i l'evasió de duplicats correctament, amb alguna petita imperfecció lògica. | Presenta dificultats per evitar registres repetits o per associar correctament els participants amb les dades. | L'evasió de duplicats o el registre fallen de manera recurrent. | No implementa el registre ni controla els duplicats. |
		| **Gestió de puntuacions (diferents i ordenades)** | Aprofita amb precisió col·leccions com `HashSet` o `TreeSet` per mostrar les puntuacions úniques i ordenades, i manté actualitzades les dades davant dels canvis. | Mostra les puntuacions diferents i ordenades de manera correcta, tot i que la gestió de l'actualització podria ser més neta. | Té problemes per ordenar les puntuacions o per filtrar les puntuacions úniques. | No aconsegueix ordenar ni filtrar les puntuacions de la competició. | No implementa la gestió de puntuacions. |
		| **Justificació de les decisions d'allotjament** | Justifica de manera rigorosa i coherent per què s'ha triat cada estructura per a cada necessitat específica, demostrant un domini profund de les col·leccions. | Justifica adequadament la combinació d'estructures, amb alguna explicació poc precisa o general. | Les justificacions són molt bàsiques, incompletes o no relacionen bé l'estructura amb el problema. | Dona justificacions errònies o que no avalen l'elecció de les col·leccions. | No justifica les decisions preses. |
		| **Estructura del programa i modularitat** | Presenta un codi net, ben estructurat, amb un menú funcional i una bona separació en mètodes per a cada operació del torneig. | El programa funciona correctament i està ordenat, tot i que podria millorar la modularitat. | El codi té problemes d'estructura, falta de modularitat o algunes opcions no funcionen del tot. | El programa presenta errors greus de compilació o lògica en múltiples opcions. | No presenta un programa funcional o no respon. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act515.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

### Resum final de les col·leccions

Ja coneixem les principals col·leccions treballades en aquest tema:

#### ArrayList

```text
Seqüència d'elements
        +
Accés per índex
        +
Grandària variable
```

#### LinkedList

```text
Seqüència d'elements
        +
Accés per índex
        +
Operacions pels extrems
        +
Queue / Deque
```

#### HashSet

```text
Elements únics
        +
No depèn d'un ordre determinat
```

#### TreeSet

```text
Elements únics
        +
Elements ordenats
        +
Operacions de navegació
```

#### HashMap

```text
Clau → Valor
        +
Una clau identifica una dada
```

La pregunta que ens hem de fer davant d'un problema és:

```text
Necessite una seqüència?
        ↓
    ArrayList / LinkedList

Necessite elements únics?
        ↓
    HashSet

Necessite elements únics i ordenats?
        ↓
    TreeSet

Necessite relacionar una clau amb una dada?
        ↓
    HashMap
```

No existeix una col·lecció que siga «la millor» en tots els casos. L'estructura adequada depèn de les operacions que necessitem fer amb les dades.

## Recórrer col·leccions

!!! success "Criteris d'avaluació associats"
    - [x] RA6.3. S'han utilitzat llistes per emmagatzemar i processar informació.
	- [x] RA6.4. S'han utilitzat iteradors per recórrer els elements de les llistes.
	- [x] RA6.5. S'han reconegut les característiques i avantatges de cadascuna de les col·leccions de dades disponibles.

Una vegada coneixem les principals col·leccions de Java, necessitem saber com podem **recórrer els elements que contenen** per consultar-los, mostrar-los o modificar-los.

La manera de recórrer una col·lecció depèn del tipus de col·lecció i de l'operació que vulguem realitzar. Les formes més habituals són:

* el bucle `for` tradicional;
* el bucle `for-each`;
* els **iteradors** (`Iterator`).

En aquest apartat veurem aquestes tres possibilitats i quan és convenient utilitzar cadascuna.

### Recórrer una `List` amb `for`
Quan treballem amb una `List`, com ara un `ArrayList`, podem utilitzar un bucle `for` tradicional i accedir als elements mitjançant la seua posició.

A diferència dels arrays, les col·leccions utilitzen el mètode `size()` per conèixer el nombre d'elements.

```java linenums="1"
ArrayList<String> noms = new ArrayList<String>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");
noms.add("Maria");

for (int i = 0; i < noms.size(); i++) {
  println(noms.get(i));
}
```

En aquest cas:

* `noms.size()` retorna el nombre d'elements de la llista.
* `i` representa la posició de l'element.
* `noms.get(i)` permet obtindre l'element que ocupa aquella posició.

Aquesta forma de recorregut és especialment útil quan **necessitem conéixer la posició de cada element**.

!!! info "length vs size"
	En els arrays utilitzem `length`, mentre que en les col·leccions utilitzem habitualment `size()`.

| Estructura  | Nombre d'elements |
| ----------- | ----------------- |
| Array       | `array.length`    |
| `ArrayList` | `llista.size()`   |


### Recórrer una col·lecció amb `for-each`
Quan no necessitem conèixer la posició dels elements, podem utilitzar el bucle `for-each`.

Per exemple:

```java linenums="1"
ArrayList<String> noms = new ArrayList<String>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");
noms.add("Maria");

for (String nom : noms) {
  println(nom);
}
```

Aquest bucle recorre tots els elements de la col·lecció i, en cada iteració, assigna l'element actual a la variable `nom`.

La sintaxi general és:

```java
for (Tipus element : col·leccio) {
  // instruccions
}
```

Per exemple, amb una col·lecció d'enters:

```java
ArrayList<Integer> numeros = new ArrayList<Integer>();

numeros.add(10);
numeros.add(25);
numeros.add(7);
numeros.add(18);

for (Integer numero : numeros) {
  println(numero);
}
```

El `for-each` és habitualment la forma **més senzilla i llegible** de recórrer una col·lecció quan només necessitem consultar els seus elements.

### Comparació entre `for` i `for-each`

```java linenums="1"
for (int i = 0; i < noms.size(); i++) {
  println(i + ": " + noms.get(i));
}
```

Ací tenim accés tant a la posició com a l'element.

Amb `for-each`:

```java linenums="1"
for (String nom : noms) {
  println(nom);
}
```

tenim directament l'element, però no disposem de la seua posició.

Per tant:

| Necessitat                                        | Recorregut recomanat |
| ------------------------------------------------- | -------------------- |
| Necessitem la posició                             | `for`                |
| Només necessitem l'element                        | `for-each`           |
| Necessitem eliminar elements durant el recorregut | `Iterator`           |


### Iteradors
Java proporciona la interfície `Iterator` per recórrer els elements d'una col·lecció.

Un iterador funciona com un **cursor que va avançant pels elements de la col·lecció**.

Per utilitzar-lo, podem obtenir un iterador a partir de la col·lecció mitjançant el mètode `iterator()`.

```java linenums="1"
ArrayList<String> noms = new ArrayList<String>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

Iterator<String> it = noms.iterator();
```

Ara `it` és un iterador que ens permet recórrer la llista.

### `hasNext()` i `next()`

Els dos mètodes fonamentals que utilitzarem són:

* `hasNext()` indica si encara queda algun element per recórrer.
* `next()` retorna el següent element.

Per exemple:

```java linenums="1"
Iterator<String> it = noms.iterator();

while (it.hasNext()) {
  String nom = it.next();
  println(nom);
}
```

El funcionament és:

1. `hasNext()` comprova si queda algun element.
2. `next()` obté el següent element.
3. El cos del `while` treballa amb aquest element.
4. El procés es repeteix fins que no queden elements.

Visualment:

```text
Col·lecció

[Anna] [Pau] [Joan] [Maria]
   ↑
   |
Iterator

hasNext() → sí
next()    → Anna

hasNext() → sí
next()    → Pau

hasNext() → sí
next()    → Joan

hasNext() → sí
next()    → Maria

hasNext() → no
```

#### Eliminar elements amb un iterador
Una situació especialment interessant és quan volem **eliminar elements mentre recorrem una col·lecció**.

Per exemple, suposem que volem eliminar de la llista totes les persones anomenades `"Pau"`.

```java linenums="1"
Iterator<String> it = noms.iterator();

while (it.hasNext()) {
  String nom = it.next();

  if (nom.equals("Pau")) {
    it.remove();
  }
}
```

El mètode `remove()` de l'iterador elimina de la col·lecció l'últim element retornat per `next()`.

Això permet eliminar elements de manera controlada durant el recorregut.

!!! danger "Eliminació controlada"
	Quan necessitem eliminar elements mentre recorrem una col·lecció, és important utilitzar l'iterador de manera adequada i evitar modificar directament la col·lecció durant un `for-each`.

### Recórrer diferents tipus de col·leccions
Les diferents col·leccions que hem estudiat poden recórrer-se amb `for-each` i, quan és apropiat, amb `Iterator`.

Per exemple, un `HashSet`:

```java linenums="1"
HashSet<String> noms = new HashSet<String>();

noms.add("Anna");
noms.add("Pau");
noms.add("Joan");

for (String nom : noms) {
  println(nom);
}
```

En aquest cas no podem utilitzar un `for` basat en posicions perquè un `HashSet` **no proporciona accés als elements mitjançant un índex**.

També podem utilitzar un iterador:

```java linenums="1"
Iterator<String> it = noms.iterator();

while (it.hasNext()) {
  println(it.next());
}
```

Amb un `TreeSet`, el recorregut respectarà l'ordre que proporciona el conjunt:

```java linenums="1"
TreeSet<Integer> numeros = new TreeSet<Integer>();

numeros.add(25);
numeros.add(7);
numeros.add(18);
numeros.add(12);

for (Integer numero : numeros) {
  println(numero);
}
```

El recorregut mostrarà els elements ordenats segons l'ordre del `TreeSet`.

### Recórrer un `HashMap`
Els `Map` són una mica diferents de les altres col·leccions que hem vist perquè emmagatzemen **parelles clau-valor**.

Per això, podem decidir si volem recórrer les claus, els valors o les parelles.

Per recórrer les claus:

```java linenums="1"
HashMap<String, Integer> edats = new HashMap<String, Integer>();

edats.put("Anna", 20);
edats.put("Pau", 21);
edats.put("Joan", 19);

for (String nom : edats.keySet()) {
  println(nom);
}
```

Per recórrer els valors:

```java linenums="1"
for (Integer edat : edats.values()) {
  println(edat);
}
```

I si necessitem tant la clau com el valor, podem recórrer les entrades amb `entrySet()`:

```java linenums="1"
for (Map.Entry<String, Integer> entrada : edats.entrySet()) {
  println(entrada.getKey() + " → " + entrada.getValue());
}
```

Aquesta última forma és especialment útil quan necessitem treballar amb la informació completa de cada parella.

### Resum dels recorreguts

| Estructura   | Recorregut habitual                    | Observacions                        |
| ------------ | -------------------------------------- | ----------------------------------- |
| `ArrayList`  | `for` / `for-each`                     | Pot accedir per posició             |
| `LinkedList` | `for-each`                             | També permet treballar pels extrems |
| `HashSet`    | `for-each`                             | No té índex                         |
| `TreeSet`    | `for-each`                             | Recorregut ordenat                  |
| `HashMap`    | `keySet()` / `values()` / `entrySet()` | Treballem amb claus i valors        |

En general, podem seguir aquesta idea:

```mermaid
graph LR
	A[Recórrer una col·lecció] --> B{Necessitem la posició?}
	B -->|Sí| C[for tradicional]
	B -->|No| D{Només consultar elements?}
	D -->|Sí| E[for-each]
	D -->|No| F[Iterator]
```

L'objectiu no és memoritzar diferents formes de fer el mateix, sinó **saber triar la forma de recorregut més adequada segons el problema**.

??? question "Activitat 516. Recorreguts avançats i Iteradors"
	=== "Enunciat"
		En aquesta pràctica de laboratori aprendràs a explotar les diferents tècniques per recórrer col·leccions a Java de manera eficient i segura, evitant errors comuns d'execució.

		El programa pràctic constarà de tres parts:

		1. Recorregut lineal amb for-each: Partint d'una llista de cadenes o enters, aplica un bucle for-each per mostrar els elements i realitzar càlculs bàsics.
		2. El problema de la modificació concurrent i l'ús de l'Iterator:
			- Intenta eliminar elements d'una llista mentre la recorres amb un bucle for-each tradicional i observa com salta l'excepció ConcurrentModificationException.
			- Soluciona-ho implementant correctament un objecte Iterator amb el seu mètode .next() i .remove() de manera segura.
		3. Recorregut de Mapes (HashMap): Utilitza un mapa clau-valor amb dades d'una botiga o agenda i practica les dues tècniques principals de recorregut:
			- Recorregut per claus mitjançant keySet().
			- Recorregut directe per parelles mitjançant entrySet().
		
	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Ús del bucle for-each** | Aplica amb total correcció el bucle for-each per processar col·leccions lineals de manera neta. | Utilitza correctament el for-each, amb algun detall menor. | Utilitza el bucle però presenta errades en el tipus de dades o el recorregut. | El recorregut amb for-each és incorrecte. | No l'utilitza. |
		| **Gestió de l'Iterator** | Implementa perfectament l'Iterator i comprèn la necessitat d'emprar-lo per modificar col·leccions de manera segura. | Utilitza l'iterador correctament amb alguna imprecisió menor en la lògica. | Fa intents d'emprar l'iterador però no aconsegueix evitar l'error de modificació concurrent. | L'ús de l'iterador és erroni. | No l'utilitza. |
		| **Recorregut de Mapes (keySet / entrySet)** | Recorre eficaçment els mapes aprofitant tant keySet() com entrySet() segons convinga. | Recorre els mapes correctament amb una de les dues opcions. | Presenta dificultats en el recorregut de parelles clau-valor. | El recorregut del mapa és incorrecte. | No recorre mapes. |
		| **Qualitat i estructura del codi** | Codi net, modularitzat, ben indentat i amb comentaris explicatius útils. | Codi correcte i llegible, amb aspectes menors millorables. | Codi poc organitzat o difícil de seguir. | Codi molt desordenat o amb errors greus. | Codi no funcional. |
				
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act516.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

## Generics

!!! success "Criteris d'avaluació associats"
    - [x] RA6.2. CA3. S'han reconegut les llibreries de classes relacionades amb tipus de dades avançats.
	- [X] RA6..6. S'han creat classes i mètodes genèrics.

Fins ara hem treballat amb col·leccions com `ArrayList`, `HashSet` i `HashMap`. En els exemples hem escrit expressions com:

```java linenums="1"
ArrayList<String> noms;
HashSet<Integer> numeros;
HashMap<String, Integer> edats;
```

Però, què significa el tipus que apareix entre els símbols `<` i `>`?

Aquesta sintaxi forma part dels **generics** de Java.

Els generics permeten indicar **quin tipus de dades pot contenir una classe o col·lecció**, de manera que el compilador puga comprovar que els elements que hi afegim són del tipus correcte.

### Per què són necessaris?

Imaginem que tenim una llista sense especificar el tipus dels seus elements:

```java linenums="1"
ArrayList llista = new ArrayList();

llista.add("Anna");
llista.add("Pau");
llista.add(25);
```

Aquesta llista pot contenir dades de tipus diferents.

Això pot provocar problemes quan recuperem els elements:

```java linenums="1"
String nom = (String) llista.get(0);
```

Hem hagut d'indicar explícitament que l'element recuperat és un `String`.

Però:

```java linenums="1"
String nom = (String) llista.get(2);
```

provocaria un error en temps d'execució, perquè l'element que ocupa la posició 2 és un `Integer`.

Els generics permeten evitar aquest tipus de situació.


### Especificar el tipus d'una col·lecció

Podem indicar el tipus d'elements que volem emmagatzemar entre `<` i `>`.

Per exemple:

```java linenums="1"
ArrayList<String> noms = new ArrayList<String>();
```

Aquesta declaració indica que `noms` és una llista que només pot contenir objectes de tipus `String`.

Per tant:

```java linenums="1"
noms.add("Anna");
noms.add("Pau");
noms.add("Joan");
```

és correcte.

En canvi:

```java linenums="1"
noms.add(25);
```

no és correcte.

El compilador detectarà que estem intentant afegir un `Integer` a una col·lecció que només admet `String`.

Això ens permet detectar errors **durant la compilació**, abans d'executar el programa.

### Avantatges dels generics

L'ús de generics proporciona principalment tres avantatges:

#### Seguretat de tipus

Indiquem quin tipus d'elements pot contenir una col·lecció.

```java linenums="1"
ArrayList<Integer> notes = new ArrayList<Integer>();
```

Aquesta llista només pot contenir `Integer`.

#### Detecció d'errors durant la compilació

Si intentem afegir un tipus incorrecte:

```java linenums="1"
notes.add("nou");
```

el compilador ens indicarà que l'operació no és correcta.

#### No cal fer conversions explícites

Quan recuperem un element, Java ja coneix el seu tipus:

```java linenums="1"
Integer nota = notes.get(0);
```

No necessitem fer:

```java linenums="1"
Integer nota = (Integer) notes.get(0);
```

Per tant, els generics fan que el codi siga **més segur, més clar i més fàcil de mantenir**.

### Tipus genèrics i col·leccions

Hem estat utilitzant generics sense haver-los estudiat explícitament.

Per exemple:

```java linenums="1"
ArrayList<String> noms = new ArrayList<String>();
HashSet<String> ciutats = new HashSet<String>();
TreeSet<Integer> puntuacions = new TreeSet<Integer>();
```

En tots aquests casos, `<String>` o `<Integer>` indica el tipus d'elements que pot contenir la col·lecció.

Amb un `HashMap` tenim dos tipus:

```java linenums="1"
HashMap<String, Integer> edats = new HashMap<String, Integer>();
```

El primer tipus correspon a la **clau** i el segon al **valor**.

Per tant:

```text
HashMap<String, Integer>
        │          │
        │          └── tipus del valor
        │
        └───────────── tipus de la clau
```

En aquest cas:

```java linenums="1"
edats.put("Anna", 20);
```

`"Anna"` és un `String` i `20` és un `Integer`.

### Els generics treballen amb classes

Una qüestió important és que els generics no poden utilitzar directament els tipus primitius de Java.

Per exemple, això **no és correcte**:

```java linenums="1"
ArrayList<int> numeros;
```

En canvi, utilitzem la classe equivalent:

```java linenums="1"
ArrayList<Integer> numeros;
```

Algunes equivalències habituals són:

| Tipus primitiu | Classe equivalent |
| -------------- | ----------------- |
| `int`          | `Integer`         |
| `double`       | `Double`          |
| `float`        | `Float`           |
| `boolean`      | `Boolean`         |
| `char`         | `Character`       |
| `long`         | `Long`            |
| `short`        | `Short`           |
| `byte`         | `Byte`            |

Aquestes classes s'anomenen habitualment **classes embolcalladores** (*wrapper classes*).

### Autoboxing i unboxing

Encara que les col·leccions utilitzen classes com `Integer`, Java ens permet treballar de manera còmoda amb valors primitius.

Per exemple:

```java linenums="1"
ArrayList<Integer> numeros = new ArrayList<Integer>();

numeros.add(10);
numeros.add(20);
numeros.add(30);
```

El valor `10` és un `int`, però Java el converteix automàticament en un `Integer` quan l'afegim a la col·lecció.

Aquest procés s'anomena **autoboxing**.

També podem recuperar un `Integer` i assignar-lo a una variable `int`:

```java linenums="1"
int numero = numeros.get(0);
```

Java realitza automàticament la conversió inversa. Aquest procés s'anomena **unboxing**.

En aquest nivell no és necessari aprofundir en el funcionament intern d'aquestes conversions. És suficient saber que Java les realitza automàticament en moltes situacions.

### La sintaxi diamant `<>`

Quan creem una col·lecció, sovint podem evitar repetir el tipus.

Per exemple:

```java linenums="1"
ArrayList<String> noms = new ArrayList<String>();
```

es pot escriure com:

```java linenums="1"
ArrayList<String> noms = new ArrayList<>();
```

Els símbols `<>` buits s'anomenen **operador diamant**.

Java pot deduir el tipus a partir de la declaració de la variable.

Per exemple:

```java linenums="1"
ArrayList<Integer> numeros = new ArrayList<>();
HashSet<String> noms = new HashSet<>();
TreeSet<Double> temperatures = new TreeSet<>();
```

Aquesta és la forma que utilitzarem habitualment en els nostres programes.

??? example "Practica-ho tu!\n El diamant `<>`"
	Transforma les declaracions següents perquè utilitzen l'operador diamant:

	```java linenums="1"
	ArrayList<String> noms = new ArrayList<String>();

	HashSet<Integer> numeros = new HashSet<Integer>();

	TreeSet<Double> temperatures = new TreeSet<Double>();

	HashMap<String, Integer> edats =
		new HashMap<String, Integer>();
	```

	Després explica quin tipus dedueix Java en cada cas.

### Classes genèriques

Els generics no són exclusius de les col·leccions.

Una classe pot estar definida perquè treballe amb un tipus que es determinarà quan la utilitzem.

Per exemple, podem imaginar una classe `Capsa` que puga contenir qualsevol tipus d'objecte:

```java linenums="1"
Capsa<String> capsaText = new Capsa<>();
Capsa<Integer> capsaNumero = new Capsa<>();
```

En aquest cas, `Capsa` és una **classe genèrica** i el tipus concret s'indica quan creem l'objecte.

No és necessari que en aquest tema l'alumnat aprenga encara a crear classes genèriques. L'objectiu és entendre que **les classes i interfícies de Java poden utilitzar tipus genèrics** i que les col·leccions que hem estudiat en són un exemple molt habitual.

### Mètodes genèrics

De la mateixa manera que una classe pot ser genèrica, també podem trobar mètodes que treballen amb tipus genèrics.

Per exemple, algunes funcionalitats de les biblioteques de Java estan dissenyades per poder treballar amb diferents tipus de dades.

En aquest curs no és necessari aprofundir en la sintaxi per crear mètodes genèrics. Ens centrarem en saber **utilitzar correctament les classes i mètodes genèrics que proporciona Java**.

### Resum

Els generics permeten indicar el tipus de dades amb què treballarà una classe, interfície o mètode.

En les col·leccions, els utilitzem constantment:

```java linenums="1"
ArrayList<String> noms;
HashSet<Integer> numeros;
TreeSet<Double> temperatures;
HashMap<String, Integer> edats;
```

Els principals avantatges són:

* permeten indicar el tipus d'elements que admet una col·lecció;
* ajuden el compilador a detectar errors de tipus;
* eviten moltes conversions explícites;
* fan que el codi siga més clar i segur;
* permeten reutilitzar classes i mètodes amb diferents tipus.

!!! info "Idea fonamental"
	**Un tipus genèric permet indicar amb quin tipus de dades volem treballar.**

??? question "Activitat 517. Del casting als genèrics en col·leccions"
	=== "Enunciat"
		L'objectiu d'aquesta activitat és comprendre per què van aparèixer els genèrics a Java i aplicar-los de manera pràctica per garantir la seguretat de tipus en les col·leccions (ArrayList, HashSet i HashMap). 
		
		**Part 1: Anàlisi — Abans i després dels genèrics**
		
		Analitza el següent fragment de codi escrit sense tipus genèrics:

		```java linenums="1"
		ArrayList llista = new ArrayList();

		llista.add("Anna");
		llista.add("Pau");
		llista.add(25);

		String nom = (String) llista.get(0);
		println(nom);
		```

		Respon de manera raonada a les següents qüestions:

		Quin tipus d'elements pot contenir llista?

		1. Per què el compilador permet afegir tant un String com un Integer a la mateixa estructura?
		2. Per què és necessari realitzar una conversió explícita (String) quan recuperem un element amb .get(0)?
		3. Què ocorreria en temps d'execució si intentàrem recuperar i convertir el tercer element (llista.get(2)) en un String?

		**Modificació:** Reescriu aquest mateix fragment utilitzant genèrics perquè la llista només permeta emmagatzemar noms (String), eliminant la necessitat de fer casting.

		**Part 2: Pràctica — Gestió d'una acadèmia amb col·leccions tipades**
		Una acadèmia vol gestionar les dades i les notes dels seus alumnes. Crea un programa en Processing que utilitze obligatòriament aquestes tres estructures tipades amb genèrics:

		- Un ArrayList<String> per emmagatzemar els noms dels alumnes.
		- Un HashSet<Integer> per emmagatzemar les notes obtingudes (sense duplicats).
		- Un HashMap<String, Double> per associar cada alumne amb la seua nota.

		El programa haurà de realitzar les següents operacions:

		1. Inicialització de dades: Crear les tres col·leccions i afegir-hi almenys 10 alumnes amb les seues respectives notes (tant al mapa com al conjunt).

		2. Visualització:
			- Mostrar tots els noms dels alumnes recorrent l'ArrayList amb un bucle for-each.
			- Mostrar totes les notes diferents obtingudes recorrent el HashSet amb un bucle for-each.
			- Mostrar el nom de cada alumne juntament amb la seua nota recorrent el HashMap mitjançant entrySet() i un bucle for-each.
			
		3. Estadístiques i resultats:
			- Calcular i mostrar la nota mitjana del grup.
			- Determinar i mostrar la nota més alta i la més baixa.
			- Comptar i mostrar quants alumnes han aprovat (nota $\ge 5.0$).
		
	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Anàlisi de l'absència de genèrics (Part 1)** | Respon amb total precisió tècnica sobre l'ús de Object, la heterogeneïtat de tipus, la necessitat de casting i l'excepció ClassCastException. | Respon correctament a les quatre preguntes, amb algun matís tècnic menor millorable. | Respon només una part de les preguntes o presenta confusions conceptuals sobre el casting o les excepcions. |  Les respostes són majoritàriament incorrectes o superficials. | No respon a l'anàlisi teòrica. |
		| **Refactorització amb genèrics (Part 1)** | Reescriu el codi utilitzant ArrayList<String>, elimina el casting i evita que es puguen afegir enters en temps de compilació. | Aplica els genèrics correctament, amb algun detall menor en la sintaxi. | Intenta aplicar els genèrics però manté el casting o comet errors de tipat. | La modificació amb genèrics és incorrecta. | No modifica el codi. |
		| **Tipat i sincronització de col·leccions (Part 2)** | Declara i ompli impecablement l'ArrayList<String>, el HashSet<Integer> i el HashMap<String, Double> amb almenys 10 registres coherents. | Crea i ompli les tres col·leccions correctament, amb alguna petita imperfecció en la sincronització de dades. | Presenta errors en el tipat genèric d'alguna estructura o en l'ompliment de les dades. | L'ús o tipat de les col·leccions és majoritàriament erroni. | No crea les col·leccions demanades. |
		| **Recorreguts amb for-each i entrySet() (Part 2)** | Utilitza rigorosament el bucle for-each per a la llista i el conjunt, i entrySet() amb for-each per al mapa. | Realitza els recorreguts correctament, amb alguna imprecisió menor de sintaxi. | Té dificultats per recórrer el mapa amb entrySet() o confon els tipus en els bucles. | Utilitza mètodes de recorregut inadequats o incorrectes. | No realitza els recorreguts. |
		| **Càlculs estadístics i qualitat del codi (Part 2)** | Calcula amb precisió la mitjana, el màxim, el mínim i el recompte d'aprovats dins d'un codi net, llegible i ben organitzat. | Realitza els càlculs i presenta un codi ordenat, amb algun error menor de format o presentació. | Calcula només una part de les estadístiques o presenta un codi desorganitzat. | Els càlculs són erronis i el codi és difícil de seguir. | No calcula estadístiques ni presenta un codi funcional. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act517.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

#### Reflexiona

Una vegada finalitzat el programa, respon les preguntes següents:

* Per què utilitzem un `ArrayList` per als noms?
* Per què el `HashSet` no conserva les notes repetides?
* Per què necessitem un `HashMap` per relacionar cada alumne amb la seua nota?
* Què passaria si intentàrem guardar els noms en un `HashSet`?
* Quina informació perdríem si només utilitzàrem el `HashSet` de notes?

??? question "Activitat 518. Autoboxing i unboxing"
	=== "Enunciat"
		Analitza el següent codi:

		```java linenums="1"
		ArrayList<Integer> numeros = new ArrayList<>();

		int a = 10;
		numeros.add(a);

		Integer b = numeros.get(0);

		int c = numeros.get(0);
		```

		Indica:

		1. Quin valor es converteix automàticament en `Integer`?
		2. En quina instrucció es produeix l'autoboxing?
		3. En quina instrucció es produeix l'unboxing?
		4. Per què podem escriure `numeros.add(a)` encara que `a` siga un `int`?

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Identificació del valor convertit** | Identifica amb total claredat que el valor primitiu `int` (el nombre 10 assignat a `a`) és el que es converteix automàticament a l'objecte `Integer`. | Identifica correctament el valor convertit, amb alguna petita imprecisió en la descripció. | Dona una resposta parcial o vaga sobre quin element experimenta la transformació. | Respon de manera errònia o confon els valors. | No respon a la primera pregunta. |
		| **Reconeixement de l'*autoboxing*** | Assenyala amb precisió i justifica que l'*autoboxing* es produeix en la instrucció `numeros.add(a);` en passar de tipus primitiu a objecte. | Localitza correctament la instrucció d'autoboxing, amb algun matís breu o millorable. | Confon la instrucció on s'amaga l'*autoboxing* o dona una explicació incompleta. | Assenyala una instrucció completament errònia. | No respon a la segona pregunta. |
		| **Reconeixement de l'*unboxing*** | Identifica amb exactitud on es produeix l'*unboxing* (tant en l'assignació a `int c` com de manera implícita segons el context) en passar d'objecte `Integer` a primitiu. | Localitza correctament l'*unboxing*, amb alguna explicació poc precisa dels casos possibles. | Presenta dubtes o confon la instrucció on s'inicia l'*unboxing*. | Assenyala una instrucció errònia per a l'*unboxing*. | No respon a la tercera pregunta. |
		| **Explicació tècnica de la compatibilitat** | Explica amb rigor conceptual per què Java permet `numeros.add(a)` gràcies a la conversió automàtica que realitza el compilador entre tipus primitius i la seua classe embolcall (*wrapper*). | Explica correctament la compatibilitat gràcies a l'embolcall, amb alguna imprecisió menor en el terme. | Dona una explicació molt superficial o incompleta de per què no dona error de tipus. | Ofereix una justificació errònia o incoherent. | No respon a la quarta pregunta. |
		| **Precisió i claredat en el vocabulari** | Utilitza correctament i amb propietat els termes tècnics de Java (*autoboxing*, *unboxing*, tipus primitius i classes *wrapper*). | Utilitza els termes tècnics adequadament, amb algun petit error menor de vocabularis. | Mostra una comprensió confusa o barreja els conceptes d'*autoboxing* i *unboxing*. | Utilitza un vocabulari incorrecte o demostra desconeixement dels termes. | Les respostes són incoherents. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act518.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

??? question "Activitat 519. Dissenya una col·lecció"
	=== "Enunciat"
		Crea un programa que gestione la informació d'un grup d'alumnes.

		Per a cada alumne necessitem emmagatzemar:

		* el seu nom;
		* la seua edat;
		* la seua nota final.

		Utilitza les col·leccions i els tipus genèrics que consideres adequats.

		El programa haurà de permetre:

		1. Afegir alumnes.
		2. Mostrar-los.
		3. Consultar la informació d'un alumne.
		4. Modificar la seua nota.
		5. Calcular la nota mitjana.
		6. Mostrar els alumnes aprovats.

		Finalment, indica quins tipus genèrics has utilitzat i què representa cadascun.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Disseny i elecció de les col·leccions** | Selecciona i dissenya de manera òptima i rigorosa l'estructura de dades (com ara un `HashMap<String, Alumne>` o combinació equivalent amb tipus genèrics) per emmagatzemar nom, edat i nota sense redundàncies. | Tria una estructura i tipus genèrics adequats per al problema, amb alguna petita imperfecció menor. | Proposa una estructura parcialment correcta però poc eficient o mal tipada. | Tria estructures i genèrics totalment inadequats per al problema plantejat. | No selecciona cap col·lecció ni tipus genèric. |
		| **Implementació de les operacions (Afegir, Consultar, Modificar)** | Implementa de manera impecable l'afegit d'alumnes, la consulta ràpida per nom i la modificació de la nota final actualitzant les dades correctament. | Realitza les operacions bàsiques de gestió de manera correcta, amb alguna errada menor en la modificació o consulta. | Presenta dificultats en la modificació de dades o en l'accés a la informació de l'alumne. | El funcionament de les operacions és erroni o incomplet. | No implementa les operacions de gestió. |
		| **Càlculs estadístics i filtratge d'aprovats** | Calcula amb total precisió la nota mitjana de la classe i filtra/mostra correctament només els alumnes aprovats recorrent les dades de manera eficient. | Realitza la mitjana i el filtratge d'aprovats correctament, amb alguna imprecisió menor en el format o càlcul. | Intenta calcular la mitjana o filtrar aprovats però comet errors de lògica o en el recorregut. | Els càlculs i filtratges són totalment erronis. | No calcula ni mostra cap estadística ni aprovats. |
		| **Explicació dels tipus genèrics** | Justifica i descriu amb total claredat quins tipus genèrics s'han utilitzat (per exemple, classes *wrapper* com `Integer` o `Double`, o classes pròpies) i què representa cadascun en el programa. | Explica correctament els tipus genèrics emprats, amb algun matís breu o millorable. | Dona una explicació molt superficial o incompleta dels tipus genèrics utilitzats. | Ofereix una justificació errònia o confon els tipus genèrics. | No explica els tipus genèrics utilitzats. |
		| **Qualitat, neteja i estructura del codi** | Presenta un codi net, ben estructurat, amb un menú funcional complet i una excel·lent modularitat que separa clarament cada operació. | El programa funciona correctament i està ordenat, tot i que podria millorar la modularitat de les funcions. | El codi té problemes d'estructura, falta de modularitat o algunes opcions del menú fallen. | El programa presenta errors greus de compilació o lògica en múltiples opcions. | No presenta un programa funcional o no respon. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act519.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

??? question "Activitat 520. Error de tipus"
	=== "Enunciat"
		El següent programa conté diversos errors relacionats amb els tipus genèrics:

		```java linenums="1"
		ArrayList<String> noms = new ArrayList<>();

		noms.add("Anna");
		noms.add("Pau");

		Integer numero = noms.get(0);

		noms.add(25);

		HashMap<String, Integer> edats = new HashMap<>();

		edats.put("Anna", "20");
		edats.put(25, 30);
		```

		Localitza tots els errors i explica **quin tipus espera Java en cada cas**.

		Després escriu una versió corregida del programa.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Localització i explicació dels errors** | Identifica amb total precisió tots els errors del codi (assignació de `String` a `Integer`, addició d'un `int` a un `ArrayList<String>`, i tipus incorrectes de clau/valor al `HashMap`) i explica encertadament quin tipus esperava Java en cada cas. | Localitza la majoria dels errors i explica els tipus esperats correctament, amb alguna petita imprecisió menor. | Identifica només alguns errors o no explica amb claredat quin tipus esperava el compilador. | Dona una explicació molt superficial o errònia dels errors de tipus. | No localitza els errors ni explica res. |
		| **Correcció del codi** | Reescriu el programa de manera impecable corregint tots els errors de tipus genèric i assegurant la compilació correcta sense advertències. | Proposa un codi corregit adequadament, amb alguna petita imperfecció menor en la sintaxi. | Intenta corregir el programa però manté algun error de tipus o de sintaxi. | El codi corregit continua presentant errors greus de compilació. | No presenta el programa corregit. |
		| **Comprensió de la seguretat de tipus (*Type Safety*)** | Mostra un domini profund de com el compilador de Java garanteix la seguretat de tipus gràcies als genèrics i bloqueja incompatibilitats en temps de compilació. | Comprèn la seguretat de tipus correctament, amb algun matís breu o millorable. | Mostra una comprensió incompleta o confusa de per què saltarien aquests errors al compilar. | Ofereix una justificació errònia sobre la comprovació de tipus. | No explica res sobre la seguretat de tipus. |
		| **Precisió en els tipus de dades** | Distingeix amb claredat absoluta entre tipus primitius, classes *wrapper* (`Integer`) i tipus d'objectes (`String`). | Utilitza i distingeix els tipus de dades correctament, amb algun petit error menor de vocabulari. | Presenta confusió ocasional entre els tipus de dades bàsics i les col·leccions. | Utilitza un vocabulari o tipus incorrectes de manera sistemàtica. | No mostra cap domini dels tipus de dades. |
		| **Claredat i estructura de la resposta** | Presenta les explicacions i el codi corregit de forma ordenada, clara i amb una estructura de text molt fàcil de llegir. | Presenta les respostes de manera correcta, tot i que podria millorar l'organització visual. | L'estructura de la resposta és una mica desordenada o difícil de seguir. | Les respostes són desordenades i poc comprensibles. | No presenta respostes comprensibles. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act520.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

## Expressions regulars en Java

!!! success "Criteris d'avaluació associats"
    - [x] RA6.7. S'han utilitzat expressions regulars en la recerca de patrons en cadenes de text.

Les **expressions regulars** són patrons que permeten descriure determinats formats de text.

En Java podem utilitzar-les, entre altres coses, per:

* comprovar si un text compleix un format determinat;
* buscar una part d'un text que compleix un patró;
* substituir parts d'un text que compleixen un patró.

Per exemple, podem utilitzar una expressió regular per comprovar si un text té el format d'un codi concret:

```text
12345678A
```

o per buscar dins d'un text totes les seqüències que contenen tres dígits consecutius.

Les expressions regulars són especialment útils quan treballem amb **textos que segueixen patrons previsibles**.

#### Metacaràcters bàsics

Les expressions regulars utilitzen alguns caràcters amb un significat especial.

| Expressió | Significat                                     |
| --------- | ---------------------------------------------- |
| `[ ]`     | Conjunt de caràcters                           |
| `[^ ]`    | Qualsevol caràcter que no estiga en el conjunt |
| `( )`     | Agrupar una part de l'expressió                |
| `{n}`     | Exactament `n` repeticions                     |
| `{n,m}`   | Entre `n` i `m` repeticions                    |
| `?`       | Zero o una aparició                            |
| `+`       | Una o més aparicions                           |
| `*`       | Zero o més aparicions                          |
| `.`       | Qualsevol caràcter                             |
| `^`       | Inici del text                                 |
| `$`       | Final del text                                 |
| `\|`      | Una alternativa o una altra                    |
| `\`       | Caràcter d'escapament                          |

Per exemple:

```text
[AEIOU]
```

indica qualsevol vocal majúscula.

```text
[0-9]
```

indica qualsevol dígit.

```text
[0-9]{4}
```

indica quatre dígits consecutius.

```text
[A-Z]+
```

indica una o més lletres majúscules consecutives.

```text
(DAW|DAM)
```

indica que ha d'aparèixer `DAW` o `DAM`.

#### Classes de caràcters predefinides

Les expressions regulars també proporcionen algunes classes de caràcters habituals:

| Expressió | Significat                       |
| --------- | -------------------------------- |
| `\d`      | Un dígit                         |
| `\D`      | Un caràcter que no és un dígit   |
| `\s`      | Un espai o caràcter d'espaiat    |
| `\S`      | Un caràcter que no és d'espaiat  |
| `\w`      | Un caràcter de paraula           |
| `\W`      | Un caràcter que no és de paraula |

Per exemple:

```text
\d{8}
```

representa una seqüència de vuit dígits.

```text
\d{3}-\d{3}-\d{3}
```

representa un format com:

```text
123-456-789
```

### Expressions regulars en Java

Java proporciona el paquet `java.util.regex` per treballar amb expressions regulars.

Les classes principals que utilitzarem són:

* `Pattern`: representa una expressió regular compilada.
* `Matcher`: permet aplicar aquesta expressió sobre un text.

Per exemple:

```java linenums="1"
import java.util.regex.Pattern;
import java.util.regex.Matcher;

String regex = "\\d{8}[A-Z]";
Pattern pattern = Pattern.compile(regex);

String nif = "12345678A";

Matcher matcher = pattern.matcher(nif);

if (matcher.matches()) {
  println("El format és correcte.");
} else {
  println("El format no és correcte.");
}
```

En aquest exemple:

```text
\d{8}[A-Z]
```

significa:

* `\d` → un dígit;
* `{8}` → exactament vuit vegades;
* `[A-Z]` → una lletra majúscula.

Per tant, l'expressió espera un text amb **vuit dígits seguits d'una lletra majúscula**.

### Escapament en Java
Quan escrivim una expressió regular dins d'un `String` de Java, hem de tindre en compte que intervenen **dos nivells d'escapament**:

1. l'escapament dels `String` de Java;
2. l'escapament propi de les expressions regulars.

Per això, una expressió regular que conté:

```text
\d
```

s'escriu en un `String` de Java com:

```java
"\\d"
```

De la mateixa manera, per buscar un punt literal:

```text
\.
```

escrit dins d'un `String` de Java serà:

```java
"\\."
```

Aquesta diferència és important perquè és una de les principals dificultats inicials quan treballem amb expressions regulars en Java.

### Validar un text

El mètode `matches()` permet comprovar si **tot el text** compleix l'expressió regular.

Per exemple:

```java
String regex = "\\d{4}";
Pattern pattern = Pattern.compile(regex);

String text = "1234";

if (pattern.matcher(text).matches()) {
  println("Correcte");
} else {
  println("Incorrecte");
}
```

En aquest cas només serà vàlid un text format exactament per quatre dígits.

Així:

```text
1234    → correcte
123     → incorrecte
12345   → incorrecte
12A4    → incorrecte
```

Aquesta diferència és important: **no és el mateix buscar un patró dins d'un text que comprovar que tot el text compleix el patró**.

### Buscar un patró dins d'un text

També podem utilitzar `find()` del `Matcher` per buscar coincidències dins d'un text.

Per exemple:

```java
String regex = "\\d{3}";
Pattern pattern = Pattern.compile(regex);

String text = "El codi és 123 i el número és 456.";

Matcher matcher = pattern.matcher(text);

while (matcher.find()) {
  println("Trobada: " + matcher.group());
}
```

En aquest cas es buscaran totes les seqüències de tres dígits que apareguen dins del text.

El mètode:

```java
matcher.group()
```

permet obtindre el text que ha coincidit amb el patró.

### Substituir coincidències

Les expressions regulars també es poden utilitzar per substituir parts d'un text.

Per exemple:

```java
String text = "Java és un llenguatge. Java és multiplataforma.";

String resultat = text.replaceAll("Java", "Java SE");

println(resultat);
```

El resultat serà:

```text
Java SE és un llenguatge. Java SE és multiplataforma.
```

`replaceAll()` substitueix totes les coincidències del patró.

També podem utilitzar `replaceFirst()` quan només volem substituir la primera coincidència:

```java
String resultat = text.replaceFirst("Java", "Java SE");
```

### Exemple complet

Podem combinar aquestes possibilitats per validar un codi amb el format:

```text
AB-1234
```

on:

* les dues primeres posicions són lletres majúscules;
* després apareix un guió;
* finalment apareixen quatre dígits.

```java linenums="1"
import java.util.regex.Pattern;

String regex = "[A-Z]{2}-\\d{4}";

Pattern pattern = Pattern.compile(regex);

String[] codis = {
  "AB-1234",
  "XY-9876",
  "A-1234",
  "abc-1234",
  "AB1234"
};

for (String codi : codis) {

  if (pattern.matcher(codi).matches()) {
    println(codi + " és vàlid.");
  } else {
    println(codi + " no és vàlid.");
  }
}
```

Aquest exemple és més interessant per a l'alumnat que un patró complex de correu electrònic perquè permet entendre clarament **com es construeix una expressió regular a partir de les característiques del format**.

??? question "Activitat 521. Construir expressions regulars"
	=== "Enunciat"
		Escriu una expressió regular per a cadascun dels formats següents:

		1. Exactament cinc dígits.
		2. Una lletra majúscula seguida de tres dígits.
		3. Entre 4 i 6 lletres minúscules.
		4. Exactament dues lletres majúscules, un guió i quatre dígits.
		5. Una paraula que comence per `A`.
		6. Una paraula que acabe en `java`.
		7. El text `DAW` o `DAM`.

		Per a cada cas, indica quina part de l'expressió representa cada element del format.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Construcció d'expressions regulars** | Escriu amb total precisió i rigor les expressions regulars per als set formats sol·licitats, utilitzant correctament els quantificadors, classes de caràcters i límits. | Construeix correctament les expressions regulars per a la majoria dels casos, amb alguna errada menor o menyspreable. | Presenta dificultats en l'ús de quantificadors o classes de caràcters en diversos casos. | Les expressions regulars construïdes són majoritàriament errònies. | No respon ni construeix cap expressió regular. |
		| **Utilització de quantificadors i classes** | Domina i aplica de forma impecable els quantificadors exactes (`{n}`), rangs (`{min,max}`), i classes de caràcters (`\d`, `[a-z]`, `[A-Z]`). | Utilitza els quantificadors i classes adequadament, amb alguna imprecisió puntual. | Té problemes per acotar quantitats o seleccionar correctament els conjunts de caràcters. | Utilitza els quantificadors i classes de manera totalment incorrecta. | No empra quantificadors ni classes de caràcters. |
		| **Gestió d'àncores i alternatives** | Utilitza encertadament les àncores d'inici/final de cadena o paraula (com `^`, `$`, `\b`) així com l'operador d'alternativa (`\|`) en els casos que ho requereixen. | Aplica les àncores i alternatives correctament, amb algun petit error menor en la sintaxi. | Presenta confusió en l'ús d'àncores o en l'operador d'alternativa. | Utilitza les àncores i alternatives de forma errònia. | No utilitza àncores ni alternatives. |
		| **Justificació i desglossament de l'expressió** | Desglossa i explica amb total claredat quina part de cada expressió regular representa cada element del format sol·licitat. | Explica el desglossament de manera correcta en la majoria dels casos, amb alguna explicació poc precisa. | Les explicacions dels components de les expressions són incompletes o massa generals. | Dona explicacions mínimes o que no corresponen a l'expressió. | No desglossa ni explica les expressions. |
		| **Precisió formal i sintaxi** | Presenta les expressions regulars amb una sintaxi formalment impecable i llesta per ser utilitzada en mètodes de Java (com `matches()`). | Presenta la sintaxi correcta en general, amb algun petit error tipogràfic. | El format o la sintaxi presenten errors d'escrits que dificulten la seva validació. | La sintaxi és completament errònia. | No presenta expressions vàlides. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act521.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

??? question "Activitat 522. Buscar i substituir informació"
	=== "Enunciat"
		Donat el text:

		```text
		"Els codis 123, 456 i 789 són vàlids."
		```

		utilitza una expressió regular per trobar totes les seqüències de tres dígits.

		El programa haurà de mostrar:

		```text
		123
		456
		789
		```

		```text
		"El curs DAW és interessant. DAW és un cicle de programació."
		```

		utilitza una expressió regular per substituir totes les aparicions de `DAW` per `1DAW`.

		Després modifica el programa perquè només es substituïsca la primera aparició.

		Utilitza:
		* `Matcher` i `find()`.
		* `replaceAll()`;
		* `replaceFirst()`.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Cerca de patrons amb `find()`** | Construeix l'expressió regular adequada i utilitza impecablement `Pattern`, `Matcher` i el mètode `find()` en un bucle per extreure i mostrar totes les seqüències de tres dígits. | Utilitza `find()` i l'expressió regular correctament per trobar els dígits, amb alguna petita imprecisió menor. | Presenta dificultats en l'ús del bucle amb `find()` o en l'extracció de les coincidències. | L'ús del `find()` o de l'expressió regular és totalment erroni. | No implementa la cerca amb `find()`. |
		| **Substitució global amb `replaceAll()`** | Aplica correctament `replaceAll()` per substituir totes les aparicions de `DAW` per `1DAW` en el text proporcionat, mostrant el resultat esperat. | Realitza la substitució global correctament, amb alguna imprecisió menor en la impressió del resultat. | Intenta utilitzar `replaceAll()` però comet errors en la sintaxi del patró o del mètode. | Utilitza mètodes incorrectes per a la substitució global. | No empra `replaceAll()`. |
		| **Substitució puntual amb `replaceFirst()`** | Utilitza encertadament `replaceFirst()` per modificar exclusivament la primera aparició de `DAW` per `1DAW`, justificant la diferència respecte al mètode global. | Aplica `replaceFirst()` de manera correcta, amb algun petit detall millorable en la comparació de resultats. | Presenta problemes per distingir el comportament de `replaceFirst()` front a `replaceAll()`. | Utilitza `replaceFirst()` de manera errònia. | No implementa `replaceFirst()`. |
		| **Domini dels mètodes de Regex en Java** | Demana i demostra un domini profund de les classes i mètodes de l'API de Java per a expressions regulars (`Pattern`, `Matcher`, `find()`, `replaceAll()`, `replaceFirst()`). | Utilitza els mètodes de l'API adequadament, amb algun matís menor o explicació breu. | Mostra una comprensió parcial de com interactuen el `Matcher` i els mètodes de substitució de cadenes. | Confon els mètodes i el seu funcionament bàsic. | No mostra cap domini de l'API de regex. |
		| **Qualitat, neteja i estructura del codi** | Presenta un codi net, ben estructurat, dividit clarament en els dos blocs demanats (cerca i substitució) i amb una sintaxi impecable. | El programa funciona correctament i està ordenat, tot i que podria presentar una millor organització general. | El codi té problemes d'estructura, desordre o dificultats de compilació parcials. | El programa presenta errors greus de compilació o lògica en múltiples parts. | No presenta un programa funcional o no respon. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act522.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

??? question "Activitat 523. Validador de contrasenyes"
	=== "Enunciat"
		Crea una expressió regular per validar una contrasenya que complisca les condicions següents:

		* tinga entre 8 i 12 caràcters;
		* comence per una lletra;
		* continga almenys un dígit;
		* només utilitze lletres i dígits.

		Prova-la amb diferents contrasenyes.

		En aquesta activitat l'objectiu és practicar la construcció de patrons. No es pretén crear un sistema de seguretat real.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Disseny de l'expressió regular** | Construeix amb total precisió i rigor l'expressió regular que integra totes les condicions sol·licitades (longitud, inici amb lletra, presència d'almenys un dígit i caràcters exclusivament alfanumèrics). | Construeix una expressió regular correcta que compleix la majoria de condicions, amb alguna imprecisió menor. | Presenta una expressió regular parcialment correcta però amb errors en alguna de les restriccions (com el control de dígits o l'inici). | L'expressió regular és totalment errònia o incompleta. | No defineix cap expressió regular. |
		| **Control de longitud i caràcters permesos** | Aplica correctament els quantificadors de longitud (`{8,12}`) i restringeix el conjunt de caràcters exclusivament a lletres i dígits sense errors. | Controla la longitud i els caràcters permesos adequadament, amb alguna petita imperfecció en els límits. | Té dificultats per acotar correctament el rang de longitud o permet caràcters no autoritzats. | El control de longitud o caràcters és totalment incorrecte. | No valida la longitud ni els caràcters. |
		| **Restriccions d'inici i presència de dígits** | Resol de manera impecable l'inici amb lletra i l'obligatorietat de contenir almenys un dígit (emprant àncores o *lookaheads* adequats). | Resol les restriccions d'inici i dígits de manera correcta, amb algun matís breu millorable. | Presenta problemes per obligar a la presència d'almenys un dígit o per restringir el primer caràcter a una lletra. | No aconseguix implementar aquestes restriccions específiques. | No té en compte aquestes condicions. |
		| **Proves amb casos d'ús variats** | Implementa un conjunt de proves exhaustiu amb contrasenyes vàlides i invàlides que comproven cadascuna de les restriccions de l'enunciat. | Inclou proves adequades per a la majoria dels casos d'ús, amb algun cas oblidat. | Les proves són escasses o no comproven correctament tots els criteris de validació. | Realitza proves molt limitades o incorrectes. | No inclou cap prova ni exemples d'execució. |
		| **Qualitat, neteja i estructura del codi** | Presenta un codi net, ben estructurat, modular i amb una sintaxi impecable que executa les validacions de manera eficient. | El programa funciona correctament i està ordenat, tot i que podria presentar una millor organització general. | El codi té problemes d'estructura, desordre o dificultats de compilació parcials. | El programa presenta errors greus de compilació o lògica en múltiples parts. | No presenta un programa funcional o no respon. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema4/act523.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}


## Tractament de documents XML

!!! success "Criteris d'avaluació associats"
    - [x] RA6.8. S'han identificat les classes relacionades amb el tractament de documents XML. 
	- [x] RA6.9. S'han realitzat programes que realitzin manipulacions sobre documents XML.

XML és un format de text que permet **emmagatzemar i intercanviar informació estructurada**. Per exemple, podem representar la informació d'un alumne mitjançant:

```xml
<alumne>
    <nom>Anna</nom>
    <edat>20</edat>
    <nota>8.5</nota>
</alumne>
```

En aquest cas:

* `alumne` és l'element principal;
* `nom`, `edat` i `nota` són elements fills;
* el contingut dels elements és informació que podem consultar i modificar.

Java proporciona diverses API per treballar amb documents XML. En aquest apartat utilitzarem principalment **DOM (Document Object Model)**.

DOM representa el document XML com una **estructura d'arbre** formada per nodes. Això permet recórrer els elements del document, consultar-ne la informació, modificar-la i crear-ne de nous.

### Classes principals

Les classes que utilitzarem formen part principalment dels paquets:

```java linenums="1"
javax.xml.parsers
org.w3c.dom
javax.xml.transform
```

Les més importants són:

| Classe                   | Funció                                                              |
| ------------------------ | ------------------------------------------------------------------- |
| `DocumentBuilderFactory` | Crea una fàbrica de constructors de documents XML                   |
| `DocumentBuilder`        | Analitza un XML i obté un `Document`                                |
| `Document`               | Representa tot el document XML                                      |
| `Node`                   | Representa un node de l'arbre XML                                   |
| `Element`                | Representa un element XML                                           |
| `NodeList`               | Representa una col·lecció de nodes                                  |
| `TransformerFactory`     | Crea objectes per transformar o guardar documents                   |
| `Transformer`            | Permet escriure el document XML en un fitxer o una altra destinació |

`DocumentBuilderFactory` permet obtenir un `DocumentBuilder`, que és el responsable de construir un objecte `Document` a partir d'un document XML.

Per guardar les modificacions podem utilitzar `TransformerFactory` i `Transformer`.

### Llegir un document XML

Suposem que tenim el fitxer `alumnes.xml`:

```xml
<?xml version="1.0" encoding="UTF-8"?>

<alumnes>
    <alumne>
        <nom>Anna</nom>
        <edat>20</edat>
        <nota>8.5</nota>
    </alumne>

    <alumne>
        <nom>Pau</nom>
        <edat>19</edat>
        <nota>6.75</nota>
    </alumne>
</alumnes>
```

Per llegir-lo podem crear un `DocumentBuilderFactory`, obtenir un `DocumentBuilder` i utilitzar-lo per analitzar el fitxer.

```java linenums="1"
import java.io.File;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import org.w3c.dom.Document;

File fitxer = new File("alumnes.xml");

DocumentBuilderFactory factory =
    DocumentBuilderFactory.newInstance();

DocumentBuilder builder =
    factory.newDocumentBuilder();

Document document = builder.parse(fitxer);
```

Després d'executar:

```java linenums="1"
document = builder.parse(fitxer);
```

tenim en memòria una representació DOM de tot el document XML.

Podem imaginar-la com un arbre:

```text
Document
   │
   └── alumnes
        │
        ├── alumne
        │    ├── nom
        │    │    └── Anna
        │    ├── edat
        │    │    └── 20
        │    └── nota
        │         └── 8.5
        │
        └── alumne
             ├── nom
             │    └── Pau
             ├── edat
             │    └── 19
             └── nota
                  └── 6.75
```

A partir d'aquest arbre podem consultar i modificar els diferents nodes.

### Obtenir elements
La classe `Document` proporciona diferents mètodes per accedir als elements del document. Per exemple:

```java linenums="1"
NodeList alumnes = document.getElementsByTagName("alumne");
```

`getElementsByTagName()` retorna una `NodeList` amb els elements que tenen el nom indicat.

Podem recórrer aquesta llista amb un `for`:

```java linenums="1"
for (int i = 0; i < alumnes.getLength(); i++) {

    Node node = alumnes.item(i);

    println(node.getNodeName());
}
```

En aquest cas:

* `getLength()` indica quants nodes hi ha;
* `item(i)` permet obtindre el node que ocupa la posició `i`;
* `getNodeName()` retorna el nom del node.

### Treballar amb elements

Quan sabem que un node és un element XML, podem convertir-lo a `Element`.

Per exemple:

```java
Node node = alumnes.item(0);

Element alumne = (Element) node;
```

A partir d'ací podem buscar els seus elements fills:

```java
NodeList noms =
    alumne.getElementsByTagName("nom");

String nom =
    noms.item(0).getTextContent();

println(nom);
```

El resultat serà:

```text
Anna
```

Podem fer el mateix amb l'edat i la nota:

```java
String edat =
    alumne.getElementsByTagName("edat")
          .item(0)
          .getTextContent();

String nota =
    alumne.getElementsByTagName("nota")
          .item(0)
          .getTextContent();

println(edat);
println(nota);
```

Cal recordar que el contingut obtingut d'un XML és **text**. Si necessitem utilitzar-lo com un número, haurem de convertir-lo:

```java linenums="1"
int edat = Integer.parseInt(
    alumne.getElementsByTagName("edat")
          .item(0)
          .getTextContent()
);

double nota = Double.parseDouble(
    alumne.getElementsByTagName("nota")
          .item(0)
          .getTextContent()
);
```

### Recórrer tots els elements
Podem combinar el que hem après amb els bucles per mostrar tota la informació dels alumnes:

```java linenums="1"
NodeList alumnes =
    document.getElementsByTagName("alumne");

for (int i = 0; i < alumnes.getLength(); i++) {

    Element alumne =
        (Element) alumnes.item(i);

    String nom =
        alumne.getElementsByTagName("nom")
              .item(0)
              .getTextContent();

    String edat =
        alumne.getElementsByTagName("edat")
              .item(0)
              .getTextContent();

    String nota =
        alumne.getElementsByTagName("nota")
              .item(0)
              .getTextContent();

    println(nom + " - " + edat + " anys - " + nota);
}
```

Aquesta és una de les operacions més habituals quan treballem amb documents XML: **llegir el document i convertir-ne la informació en dades que el programa puga utilitzar**.

### Modificar un document XML

DOM no només permet consultar informació. També podem modificar els nodes de l'arbre.

Per exemple, podem canviar la nota d'Anna:

```java
Element alumne =
    (Element) alumnes.item(0);

Element nota =
    (Element) alumne
        .getElementsByTagName("nota")
        .item(0);

nota.setTextContent("9.5");
```

El document que tenim en memòria passarà a representar:

```xml
<alumne>
    <nom>Anna</nom>
    <edat>20</edat>
    <nota>9.5</nota>
</alumne>
```

És important entendre que aquesta modificació s'ha fet **sobre el document que tenim en memòria**.

Perquè el canvi quede guardat al fitxer XML, haurem d'escriure posteriorment el document.

### Crear nous elements

També podem crear nous elements mitjançant el mètode `createElement()` del `Document`.

Per exemple, per crear un nou alumne:

```java linenums="1"
Element nouAlumne =
    document.createElement("alumne");

Element nom =
    document.createElement("nom");

nom.setTextContent("Maria");

Element edat =
    document.createElement("edat");

edat.setTextContent("21");

Element nota =
    document.createElement("nota");

nota.setTextContent("7.8");
```

Ara hem creat els elements, però encara no formen part de l'arbre.

Hem d'afegir-los mitjançant `appendChild()`:

```java linenums="1"
nouAlumne.appendChild(nom);
nouAlumne.appendChild(edat);
nouAlumne.appendChild(nota);
```

I finalment afegim el nou alumne a l'element `alumnes`:

```java linenums="1"
document
    .getDocumentElement()
    .appendChild(nouAlumne);
```

Ara el document conté un nou alumne.

### Eliminar elements

També podem eliminar un element de l'arbre.

Per exemple:

```java
Element alumne =
    (Element) alumnes.item(0);

alumne.getParentNode()
      .removeChild(alumne);
```

En aquest cas s'elimina el primer alumne del document.

Per tant, amb DOM podem realitzar les principals operacions sobre un document:

```text
             DOCUMENT XML
                  │
        ┌─────────┼─────────┐
        ↓         ↓         ↓
     Consultar  Modificar  Crear
                            │
                            ↓
                         Eliminar
```

### Guardar els canvis

Les modificacions que fem amb DOM es realitzen en memòria. Si volem conservar-les, hem d'escriure el document en un fitxer.

Per fer-ho podem utilitzar `TransformerFactory` i `Transformer`.

```java linenums="1"
import java.io.File;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;

TransformerFactory transformerFactory =
    TransformerFactory.newInstance();

Transformer transformer =
    transformerFactory.newTransformer();

DOMSource source =
    new DOMSource(document);

StreamResult result =
    new StreamResult(new File("alumnes_modificat.xml"));

transformer.transform(source, result);
```

En aquest cas:

* `DOMSource` representa el document DOM que volem guardar;
* `StreamResult` indica on volem escriure'l;
* `Transformer` realitza l'operació.

La `TransformerFactory` és precisament la fàbrica que proporciona els objectes `Transformer` utilitzats per a aquestes transformacions.

### Esquema general de treball

Quan treballem amb un document XML mitjançant DOM, el procés habitual és:

```text
       Fitxer XML
           │
           ↓
DocumentBuilderFactory
           │
           ↓
    DocumentBuilder
           │
           ↓
        Document
           │
      ┌────┼────┐
      ↓    ↓    ↓
   Llegir Modificar Crear
           │
           ↓
       Document
           │
           ↓
   Transformer
           │
           ↓
    Fitxer XML
```

Per tant, podem resumir el procés en quatre passos:

1. **Llegir** el document XML.
2. **Consultar o recórrer** els seus elements.
3. **Modificar** l'arbre DOM.
4. **Guardar** el document modificat.

### Activitats

??? question "Activitat 524. Introducció al DOM: Lectura, Consultes i Modificació d'un XML"
	=== "Enunciat"
		En aquesta pràctica aprendràs a manipular documents XML utilitzant l'API DOM de Java.

		**Part 1: Lectura i Consultes Bàsiques**

		Crea primer el fitxer alumnes.xml amb la següent estructura:

		```xml
		<?xml version="1.0" encoding="UTF-8"?>
		<alumnes>
			<alumne>
				<nom>Anna</nom>
				<edat>20</edat>
				<nota>8.5</nota>
			</alumne>
			<alumne>
				<nom>Pau</nom>
				<edat>19</edat>
				<nota>6.75</nota>
			</alumne>
			<alumne>
				<nom>Maria</nom>
				<edat>21</edat>
				<nota>9.0</nota>
			</alumne>
		</alumnes>
		```

		Crea un programa Java que llegeixi el document XML, obtingui tots els elements alumne i realitzi les següents tasques (assegura't de convertir les notes de text a double abans de operar):

		1. Mostra el nom, l'edat i la nota de cada alumne.
		2. Mostra només els noms dels alumnes.
		3. Filtra i mostra només els alumnes amb una nota superior o igual a 5.
		4. Calcule i mostri la nota mitjana del grup i l'alumne amb la nota més alta.	
		5. Mostri el recompte total d'alumnes.

		**Part 2: Modificació i Persistència**

		Partint del mateix programa anterior, afegeix la lògica necessària perquè:
		
		1. Busque un alumne pel seu nom (per exemple, "Anna").
		2. Modifique la seua nota assignant-li un nou valor (per exemple, 9.5).
		3. Mostre per pantalla el document XML complet actualitzat.
		4. Guarda el resultat en un nou fitxer en disc anomenat alumnes_modificat.xml utilitzant les eines de transformació de Java (com Transformer).

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Estructura i lectura de l'XML** | Construeix correctament el fitxer XML i llegeix el document utilitzant l'API DOM obtenint amb precisió els nodes alumne. | Llegeix el fitxer i extreu els elements correctament, amb alguna imprecisió menor. | Presenta dificultats en la càrrega del fitxer o en la selecció dels nodes. | L'accés i lectura del document XML és erroni. | No llegeix ni processa l'XML. |
		| **Consultes, filtres i conversió de tipus** | Converteix rigorosament les notes a double i resol amb exactitud totes les consultes: llistats, filtratge d'aprovats, mitjana i màxims. | Realitza les consultes i conversions correctament, amb alguna petita imperfecció menor. | Presenta errors en algun dels càlculs estadístics o en la conversió de tipus. | Els filtres i càlculs fets sobre l'XML són majoritàriament erronis. | No realitza cap consulta. |
		| **Modificació de dades (Nota)** | Modifica amb exactitud la nota de l'alumne seleccionat actualitzant correctament el valor del node corresponent en l'arbre DOM. | Modifica la nota correctament, amb alguna petita imperfecció en la selecció del node. | Intenta modificar la dada però comet errors en l'assignació. | La modificació de la nota és totalment incorrecta. | No modifica cap dada. |
		| **Escriptura i emmagatzematge en disc** | Serialitza i guarda rigorosament el resultat en un nou fitxer alumnes_modificat.xml mitjançant l'ús de Transformer. | Guarda el fitxer modificat correctament, amb alguna imprecisió menor en el transformador. | Presenta problemes en l'escriptura o en la creació del nou fitxer en disc. | L'emmagatzematge del nou fitxer és erroni. | No desa el fitxer resultant. |
		| **Qualitat i neteja del codi** | Presenta un codi net, modular, ben estructurat i amb una gestió adequada de les excepcions pròpies de l'API DOM/JAXP. | El programa funciona correctament i està ordenat, amb algun detall menor millorable. | El codi té problemes d'estructura o gestió deficient d'excepcions. | El programa presenta errors greus de compilació. | No presenta un codi funcional. |

	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema5/act524.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

??? question "Activitat 525. Gestor de dades XML"
	=== "Enunciat"
		Desenvolupa una aplicació completa que utilitze XML com a sistema d'emmagatzematge.

		Pots utilitzar, per exemple, un catàleg de videojocs:

		```xml
		<videojocs>
			<videojoc>
				<titol>...</titol>
				<genere>...</genere>
				<preu>...</preu>
				<valoracio>...</valoracio>
			</videojoc>
		</videojocs>
		```

		L'aplicació haurà de permetre:

		1. Mostrar tots els videojocs.
		2. Buscar un videojoc.
		3. Afegir un videojoc.
		4. Modificar-ne les dades.
		5. Eliminar un videojoc.
		6. Calcular estadístiques.
		7. Guardar els canvis en el document XML.

		El programa haurà d'utilitzar DOM per manipular el document.

		L'objectiu final és que l'alumnat siga capaç de passar de:

		```text
		XML → Document DOM → dades del programa
		```

		i també de fer el camí invers:

		```text
		dades del programa → Document DOM → XML
		```

		Aquesta activitat permet demostrar conjuntament els criteris **RA6.8** i **RA6.9**.

	=== "Rúbrica"
		| Ítem d'avaluació | 4 - Excel·lent | 3 - Correcte | 2 - Parcial | 1 - Incorrecte | 0 - Inexistent o incoherent |
		|---|---|---|---|---|---|
		| **Estructura i disseny del document XML** | Construeix i utilitza un fitxer XML impecable i ben estructurat (com el catàleg de videojocs o similar) amb totes les etiquetes i jerarquies necessàries. | Crea l'estructura XML correctament, amb algun petit error menor en el nom o organització d'etiquetes. | L'estructura XML és parcialment correcta però presenta inconsistències en els camps o dades. | L'estructura XML és errònia o no s'ajusta al model demanat. | No crea ni utilitza cap document XML. |
		| **Càrrega i mapeig bidireccional (XML $\leftrightarrow$ DOM $\leftrightarrow$ Dades)** | Implementa amb total precisió el flux complet de lectura del fitxer a l'arbre DOM, així com la conversió i sincronització bidireccional entre les dades del programa i els nodes DOM. | Realitza la càrrega i el mapeig correctament, amb alguna imprecisió menor en el recorregut o transformació. | Presenta dificultats en la conversió o en la sincronització entre l'arbre DOM i les estructures de dades. | El mapeig i la càrrega de dades són majoritàriament erronis. | No realitza la càrrega ni la conversió de dades. |
		| **Operacions CRUD completes sobre el DOM** | Desenvolupa de manera robusta i impecable totes les operacions de gestió (CRUD): llistat complet, cerca eficient, creació, modificació i eliminació de nodes al DOM. | Implementa la majoria d'operacions CRUD correctament, amb algun petit error puntual en alguna d'elles. | Té dificultats en operacions complexes com l'eliminació o la creació de nous elements fills al DOM. | Les operacions de gestió són molt incompletes o errònies. | No implementa les operacions CRUD. |
		| **Càlcul d'estadístiques** | Converteix rigorosament les dades de text a tipus numèrics (`double` / `int`) i calcula amb total precisió les estadístiques del catàleg (mitjanes, extrems, etc.). | Realitza els càlculs estadístics correctament, amb alguna petita imprecisió en el format o conversió de tipus. | Intenta calcular les estadístiques però comet errors de tipus o aritmètics durant el processament. | Els càlculs estadístics són totalment erronis. | No calcula cap estadística. |
		| **Persistència i escriptura final del document XML** | Serialitza i desa eficaçment els canvis realitzats en el fitxer XML en disc mitjançant l'API de transformació JAXP de manera impecable i neta. | Desa el fitxer XML correctament, amb alguna imprecisió menor en la configuració del transformador o la ruta. | Presenta problemes en l'escriptura o en la persistència final dels canvis en disc. | L'emmagatzematge del fitxer resultant és erroni o inexistent. | No desa els canvis al document XML. |
		
	=== "Solució"
		{% if mostrar_solucions_tema5 %}
		<center>📦 **Fitxer ZIP amb la solució completa**</center>

		<center>[📥   Descarrega la solució](./assets/Tema4/act5xx.zip){ .md-button .md-button--secondary }</center>
		{% else %}
		Aquesta solució s'activarà **quan acabem el tema**.

        👉 Ara és el moment de:
    
        - Pensar 🧠  
        - Provar 💻  
        - Equivocar-se (i aprendre!) 🔁  

        Quan dominem el contingut, **el bloqueig desapareixerà** 🚀
		{% endif %}

## Enumeracions (Extra)

Una enumeració és un tipus especial de ‘classe’ que representa un grup de constants. Cada element d’aquesta estructura està associada a un valor de un tipus de dades concret (normalment enter) on el primer element de l’enumeració sol agafar el valor 0

```java linenums="1"
// Exemple 1. Dies de la setmana
enum Dies {
	Dilluns,
	Dimarts,
	Dimecres,
	Dijous,
	Divendres,
	Dissabte,
	Diumenge
}

// Exemple 2. Talles de roba
enum Talles {
	XXL,
	XL,
	L,
	M,
	S,
	XS
}
```

??? example "Com usar una enumeració"

	```java linenums="1"
		enum Colors {
      		RED,
      		BLUE,
      		YELLOW,
      		GREEN
		}

		Colors myColor = Colors.YELLOW;

		switch(myColor) {
			case RED:
				System.out.println("The color is red");
			break;

			case BLUE:
				System.out.println("The color is blue");
			break;

			case YELLOW:
				System.out.println("The color is yellow");
			break;

			case GREEN:
				System.out.println("The color is green");
			break;
		}
	```