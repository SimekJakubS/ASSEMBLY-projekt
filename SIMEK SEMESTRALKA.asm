;Kalkulačka +- 2 cifry

BYTE	0x03	;'0'
BYTE	0x9f	;'1'
BYTE	0x25	;'2'
BYTE	0x0d	;'3'
BYTE	0x99	;'4'
BYTE	0x49	;'5'
BYTE	0x41	;'6'
BYTE	0x1f	;'7'
BYTE	0x01	;'8'
BYTE	0x09	;'9'

BYTE	0x02	;minus
BYTE	0xf1	;plusko z prava
BYTE	0x9d	;plusko z lava
BYTE	0xff	;clear


Uvitanie:
	mvi a,00010001b
	out 0111b,a
	mvi a,10010001b	
	out 1011b,a
	mvi a,00000011b	
	out 1101b,a
	mvi a,10000111b
	out 1110b,a

Zaciatok:	
	cmi B, 0	;B register output (kroky)
	je PrvyVstup	;prve cislo nacitanie
	cmi B,1
	je DruhyVstup	;druhe cislo nacitanie
	cmi B,2
	je Interpunkcia	;nacitvaanie + - znakov
	cmi B,3
	je TretiVstup	;nacitanie tretieho cisla
	cmi B,4
	je StvrtyVstup	;nacitanie stvrteho cisla
	cmi B,5 
	je Vyhodnotenie	;vypocet 
	jmp Zaciatok
	
PrvyVstup:
	inn A,1110b	;aktivacia 0 1 2 3, co sa stlaci ide do A registra

	ani a,00001111b	;logicky sucin aby bity 4-7 boli nuly
	cmi a,0111b	;stlacenie 0
	jzr Nula

	ani a,00001111b
	cmi a,1011b	;stlacenie 1
	jzr Jeden
	
	ani a,00001111b
	cmi a,1101b	;stlacenie 2
	jzr Dva	

	ani a,00001111b
	cmi a,1110b	;stlacenie 3
	jzr Tri
	
	inn a,1101b	;aktivacia 4 5 6 7
	
	ani a,00001111b
	cmi a,0111b	;stlacenie 4
	jzr Styri

	ani a,00001111b
	cmi a,1011b	;stlacenie 5
	jzr Pat
	
	ani a,00001111b
	cmi a,1101b	;stlacenie 6
	jzr Sest

	ani a,00001111b
	cmi a,1110b	;stlacenie7
	jzr Sedem

	inn a,1011b	;aktivacia 8 9
	
	ani a,00001111b
	cmi a,0111b	;stlacenie 8
	jzr Osem

	ani a,00001111b
	cmi a,1011b	;stlacenie 9
	jzr Devat

	jmp PrvyVstup	;caka na stlacenie


DruhyVstup:
	pus A
	pus B
	pus D
	mov D,C		;hodnota z C ide do B 
	mvi B,1

VynasobPrve:		;nasobenie kvoli moznemu vyskytu desiatok ak je nahodou zadane aj 0 tak nevadi a skoci dalej
	add C,D
	inc B
	cmi B,10
	jne VynasobPrve

	pop D
	pop B
	pop A
	pus B

StlacenieDruhehoCisla:
	inn A,1110b
	
	ani A,00001111b
	cmi A,0111b
	jzr DruhaNula

	ani A,00001111b
	cmi A,1011b
	jzr DruhaJednotka
	
	ani A,00001111b
	cmi A,1101b
	jzr DruhaDvojka	

	ani A,00001111b
	cmi A,1110b
	jzr DruhaTrojka
	
	inn A,1101b
	
	ani A,00001111b
	cmi A,0111b
	jzr DruhaStvorka

	ani A,00001111b
	cmi A,1011b
	jzr DruhaPatka
	
	ani A,00001111b
	cmi A,1101b
	jzr DruhaSestka

	ani A,00001111b
	cmi A,1110b
	jzr DruhaSedmicka

	inn A,1011b
	
	ani A,00001111b
	cmi A,0111b
	jzr DruhaOsmicka

	ani A,00001111b
	cmi A,1011b
	jzr DruhaDeviatka

	jmp StlacenieDruhehoCisla

TretiVstup:
	
	inn A,1110b	

	ani a,00001111b	
	cmi a,0111b
	jzr Nula

	ani a,00001111b
	cmi a,1011b
	jzr Jeden
	
	ani a,00001111b
	cmi a,1101b
	jzr Dva	

	ani a,00001111b
	cmi a,1110b
	jzr Tri
	
	inn a,1101b	
	
	ani a,00001111b
	cmi a,0111b
	jzr Styri

	ani a,00001111b
	cmi a,1011b
	jzr Pat
	
	ani a,00001111b
	cmi a,1101b
	jzr Sest

	ani a,00001111b
	cmi a,1110b
	jzr Sedem

	inn a,1011b
	
	ani a,00001111b
	cmi a,0111b
	jzr Osem

	ani a,00001111b
	cmi a,1011b
	jzr Devat
	jmp TretiVstup


StvrtyVstup:
	pus A
	pus B
	pus D
	mov D,C
	mvi B,1
VynasobDruhe:
	add C,D
	inc B
	cmi B,10
	jne VynasobDruhe

	pop D
	pop B
	pop A
	pus B

StlacenieStvrtehoCisla:
	inn A,1110b
	
	ani A,00001111b
	cmi A,0111b
	jzr DruhaNula

	ani A,00001111b
	cmi A,1011b
	jzr DruhaJednotka
	
	ani A,00001111b
	cmi A,1101b
	jzr DruhaDvojka

	ani A,00001111b
	cmi A,1110b
	jzr DruhaTrojka
	
	inn A,1101b
	
	ani A,00001111b
	cmi A,0111b
	jzr DruhaStvorka

	ani A,00001111b
	cmi A,1011b
	jzr DruhaPatka
	
	ani A,00001111b
	cmi A,1101b
	jzr DruhaSestka

	ani A,00001111b
	cmi A,1110b
	jzr DruhaSedmicka

	inn A,1011b
	
	ani A,00001111b
	cmi A,0111b
	jzr DruhaOsmicka

	ani A,00001111b
	cmi A,1011b
	jzr DruhaDeviatka

	jmp StlacenieStvrtehoCisla

Nula:
	mvi d, 0xff	; do D dame prazdny display a prve 3 displaye vycistime
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,0		;do C sa nacita hodnota stlaceneho cisla tu teda 0
	mvi d, 0x03
	out 1110b,d	;vykreslenie stlaceneho cisla tu je 0
	pus d		;pushnem do zasobnika lebo budem stym dalej pracovat
	jmp DalsiKrok

Jeden:
	mvi d, 0xff
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,1
	mvi d,0x9f
	out 1110b,d
	pus d
	jmp DalsiKrok

Dva:	
	mvi d, 0xff
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,2
	mvi d,0x25
	out 1110b,d
	pus d
	jmp DalsiKrok

Tri:
	mvi d, 0xff
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,3
	mvi d,0x0D
	out 1110b,d
	pus d
	jmp DalsiKrok

Styri:	
	mvi d, 0xff
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,4
	mvi d,0x99
	out 1110b,d
	pus d
	jmp DalsiKrok

Pat:
	mvi d, 0xff
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,5
	mvi d,0x49
	out 1110b,d
	pus d
	jmp DalsiKrok

Sest:
	mvi d, 0xff
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,6
	mvi d,0x41
	out 1110b,d
	mvi C,6
	pus d
	jmp DalsiKrok

Sedem:
	mvi d, 0xff
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,7
	mvi d,0x1f
	out 1110b,d
	pus d
	jmp DalsiKrok

Osem:
	mvi d, 0xff
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,8
	mvi d,0x01
	out 1110b,d
	pus d
	jmp DalsiKrok

Devat:
	mvi d, 0xff
	out 0111b,d
	out 1011b,d
	out 1101b,d
	mvi C,9
	mvi d,0x09
	out 1110b,d
	pus d
	jmp DalsiKrok

	;/////////////////////////////
	;TOTO JE PREDEL, DRUHY DISPLAY
DruhaNula:
	pop B
	adi C,0
	mvi a,0x03
	out 1110b,a
	pop d
	out 1101b,d
	jmp DalsiKrok

DruhaJednotka:
	pop B
	adi C,1
	mvi a,0x9f
	out 1110b,a
	pop d
	out 1101b,d
	jmp DalsiKrok

DruhaDvojka:
	pop B
	adi C,2
	mvi a,0x25
	out 1110b,a
	pop d	
	out 1101b,d
	jmp DalsiKrok

DruhaTrojka:
	pop B
	adi C,3
	mvi a,0x0D
	out 1110b,a
	pop d
	out 1101b,d
	jmp DalsiKrok

DruhaStvorka:	
	pop B
	adi C,4
	mvi a,0x99
	out 1110b,a
	pop d
	out 1101b,d
	jmp DalsiKrok

DruhaPatka:
	pop B
	adi C,5
	mvi a,0x49
	out 1110b,a
	pop d
	out 1101b,d
	jmp DalsiKrok

DruhaSestka:
	pop B
	adi C,6
	mvi a,0x41
	out 1110b,a
	pop d
	out 1101b,d
	jmp DalsiKrok

DruhaSedmicka:
	pop B
	adi C,7
	mvi a,0x1f
	out 1110b,a
	pop d
	out 1101b,d
	jmp DalsiKrok

DruhaOsmicka:
	pop B
	adi C,8
	mvi a,0x01
	out 1110b,a
	pop d
	out 1101b,d
	jmp DalsiKrok

DruhaDeviatka:
	pop B
	adi C,9
	mvi a,0x09
	out 1110b,a
	pop d
	out 1101b,d
	jmp DalsiKrok


;ZNAKY TU

Interpunkcia:		;po zadaní dvojciferného čísla sa bude zadávať znamienko
	inn a,1011b	;aktivacia C D E F teraz nas bude znamenat len E a F
	;inn a,0111b	;aktivacia C D E F teraz nas bude znamenat len E a F

	ani a,00001111b
	cmi a,1101b	;ak E tak plus
	jzr Plus

	ani a,00001111b
	cmi a,1110b
	jzr Minus	;ak F tak minus
	jmp Interpunkcia
Plus:
	mvi a,0xf1	
	out 1110b,a	;vykreslenie pluska na display prava strana
	mvi a,0x9d
	out 1101b,a	;vykreslenie pluska na display lava strana
	mvi a,1		;do A registra si zadam 1 ku znamena to pre mna ze bolo plusko
	pus a		;dam ju do zasobnika lebo budem snim este robit
	pus C		;do zasobnika nahodim doposial nacitanu hodnotu
	jmp DalsiKrok
	
Minus:
	mvi a,0xff	
	out 1101b,a	; vykreslenie minuska
	mvi a,0xfd
	out 1110b,a
	mvi a,0		;pre minus si dam znamenie 0 ze som stlacil minus
	pus a		;dam ju do zasobnika lebo budem snim este robit
	pus C		;do zasobnika nahodim doposial nacitanu hodnotu
	jmp DalsiKrok
DalsiKrok:				;navestie aby sa mohlo pokracovat 
PripocitajKrok:
	inc B				;pripocitam B aby som vedel ze je dalsi krok
Pokracovanie:			;skontroluje ci su vsetky displaye vypnute aby mohol ist dalej ak nie tak caka
	inn a,1110b
	ani a,00001111b	
	cmi a,1111b
	jne Pokracovanie

	inn a,1101b
	ani a,00001111b	
	cmi a,1111b
	jne Pokracovanie

	inn a,1011b
	ani a,00001111b	
	cmi a,1111b
	jne Pokracovanie

	jmp Zaciatok
Vyhodnotenie:	;ak som v 5tom kroku teda B je uz 5 tak idem na vysledok
	mov D,C		;do D registra nahodim hodnotu 2 heho cisla
	pop C		; do C registra dam nazad hodnotu 1 veho cisla
	pop A		;zo zasobnika do A vlozim informaciu 1 alebo 0 teda plus alebo minus
	cmi A,1		;ak 1 tak plus
	je Scitanie
	cmi A,0		;ak 0 tak minus
	je Odcitanie
	jmp Vyhodnotenie
Scitanie:	
	add C,D		;scitanie prveho cisla s druhym
	jmp Plusuj
Odcitanie:
	sub C,D		;ocitam prve a druhe
	cmi C,155	;ak je zaporne tak je niekde v tychto hodnotach (156-255)
	jg Minusuj
	jmp Plusuj	
Minusuj:
	mvi A,0		;do registra A nahodime 0 aby som vedel ze vysledok je minusovy
	pus A		;ulozime do zasobnika
	mvi D,255	;do registra D dame vrchnu hranicu cize 255
	sub D,C		;zaporne cisla teda medzi 156-255 mtak odcitame od vrchnej hranice 255
	adi D,1		;po vypocitani musime zaratat aj 0 takze +1
	mov C,D		;do registru C nahodim vypocitane z D cka
	mvi a,0xfd	;do A registra znak pre minus
	out 1011b,a	; na druhy display teda A2 vypisem minus 
	jmp DvojCiferneCislo	;nieje to ako pri plusku kde moze byt aj 3jciferne tu je to 2j ciferne max lebo 0-99 je -99 
Plusuj:	
	mvi A,1		;do A registra nahodim 1 teda ze je vysledok plusovy
	pus A
	cmi C,100	;zistujem ci je vacsie ako 100 ak je tak je to 3jciferne cislo ak nie tak 2jciferne
	jge TrojCiferneCislo	
	jmp DvojCiferneCislo
DvojCiferneCislo:
	mvi B,0		;register B ako pocitadlo desiatok
	jmp NajdiDesiatky
TrojCiferneCislo:
	mvi d,1		;do D registra dam 1 ku ako znak ze je trojciferne
	pus d
	mvi a,0x9f	;rovno vypisem 1ku na A2 lebo viem ze 3jciferne je v intervale max do 199
	out 1011b,a
	mvi B,0		;do B 0 aby som zacal s prazdnym registrom na napocitavanie
	sbi C,100	;odcitam 100ku pre zistenie desiatok
	jmp NajdiDesiatky
NajdiDesiatky:
	cmi C,10	;porovnam C s 10 ak je viac tak ide zaznamenavat 10ky
	jge NapocitavajDesiatky
	jl KolkoJeDesiatok
	
NapocitavajDesiatky:
	inc B		;ak som zistil ze je tam nejaka 10ka tak do B pridam +1 ako +1 desiatka
	sbi C,10
	jmp NajdiDesiatky
KolkoJeDesiatok:
	cmi B,0		;porovnávam naspocitavane desiatky a prejdem na navestie kde sa vykreslia 
	je NulaDesiatok
	cmi B,1
	je JednaDesiatka
	cmi B,2
	je DveDesiatky
	cmi B,3
	je TriDesiatky
	cmi B,4
	je StyriDesiatky
	cmi B,5
	je PatDesiatok
	cmi B,6
	je SestDesiatok
	cmi B,7
	je SedemDesiatok
	cmi B,8
	je OsemDesiatok
	cmi B,9
	je DevatDesiatok
	jmp KolkoJeDesiatok

NulaDesiatok:			;tu vykreslujem na A3 display danu desiatku a idem hladat jednotky
	mvi a, 0x03	
	out 1101b,a
	jmp NajdiJednotky
JednaDesiatka:
	mvi a, 0x9f
	out 1101b,a
	jmp NajdiJednotky
DveDesiatky:	
	mvi a, 0x25
	out 1101b,a
	jmp NajdiJednotky
TriDesiatky:
	mvi a, 0x0d
	out 1101b,a
	jmp NajdiJednotky
StyriDesiatky:	
	mvi a, 0x99
	out 1101b,a
	jmp NajdiJednotky
PatDesiatok:
	mvi a, 0x49
	out 1101b,a
	jmp NajdiJednotky
SestDesiatok:
	mvi a, 0x41
	out 1101b,a
	jmp NajdiJednotky
SedemDesiatok:
	mvi a, 0x1f
	out 1101b,a
	jmp NajdiJednotky
OsemDesiatok:
	mvi a, 0x01
	out 1101b,a
	jmp NajdiJednotky
DevatDesiatok:
	mvi a, 0x09
	out 1101b,a
	jmp NajdiJednotky
NajdiJednotky:		;zas pocitadlo B kde budem ratat jednotky
	mvi B,0
PocitajJednotky:
	cmi C,0		;ak je vacsie ako nula tak este sa nejaka jednotka nachadza ak nie tak uz je dopocitane
	jg KolkoJeJednotiek	
	jle Dopocitane
	
KolkoJeJednotiek:
	inc B		;ratam do B registra kolko je jednotiek a z hodnoty v C odcitavam postupne 1
	sbi C,1
	jmp PocitajJednotky
Dopocitane:			;ked dopocitane tak podla B zisti kolko je jednotiek a moze prejst na navestia kde sa vykresli 
	cmi B,0
	je NulaJednotiek
	cmi B,1
	je JednaJednotka
	cmi B,2
	je DveJednotky
	cmi B,3
	je TriJednotky
	cmi B,4
	je StyriJednotky
	cmi B,5
	je PatJednotiek
	cmi B,6
	je SestJednotiek
	cmi B,7
	je SedemJednotiek
	cmi B,8
	je OsemJednotiek
	cmi B,9
	je DevatJednotiek
	jmp Dopocitane

NulaJednotiek:				;vykreslujem na posledny display A4 prislusny pocet jednotiek 
	mvi a, 0x03
	out 1110b,a
	jmp VykresliInterpunkciu	;pride na rad vykreslenie znamienka
JednaJednotka:
	mvi a, 0x9f
	out 1110b,a
	jmp VykresliInterpunkciu
DveJednotky:	
	mvi a, 0x25
	out 1110b,a
	jmp VykresliInterpunkciu
TriJednotky:
	mvi a, 0x0d
	out 1110b,a
	jmp VykresliInterpunkciu
StyriJednotky:	
	mvi a, 0x99
	out 1110b,a
	jmp VykresliInterpunkciu
PatJednotiek:
	mvi a, 0x49
	out 1110b,a
	jmp VykresliInterpunkciu
SestJednotiek:
	mvi a, 0x41
	out 1110b,a
	jmp VykresliInterpunkciu
SedemJednotiek:
	mvi a, 0x1f
	out 1110b,a
	jmp VykresliInterpunkciu
OsemJednotiek:
	mvi a, 0x01
	out 1110b,a
	jmp VykresliInterpunkciu
DevatJednotiek:
	mvi a, 0x09
	out 1110b,a
	jmp VykresliInterpunkciu

VykresliInterpunkciu:
	pop A		;popnem zo zasobnika A cko a tam ak bola uz 0 tak som predtym vykresloval minuske cize uz nemusim znovu
	cmi A,0		;ak nieje nula tak je urcite 1 cize plus 
	je Koniec	
	pop d		;popnem D ak je 1 tak to je trojciferny vysledok ak nie tak dvojciferny
	cmi d,1
	je VykresliPlusCezJedenDisplay
	jmp VykresliPlusCezDvaDisplaye
	
VykresliPlusCezJedenDisplay:
	mvi a,0xf1	
	out 0111b,a	;ak je trojciferne tak plusko len na prvom displayi A1
	jmp Koniec
VykresliPlusCezDvaDisplaye:
	mvi a,0xf1	
	out 1011b,a	;ak je dvojciferne tak plus cez oba displaye A1 A2
	mvi a,0x9d
	out 0111b,a
	jmp Koniec
Koniec:
	scall key
	cmi d,0
	czr VypisCAU
VypisCAU:
	mvi a,01100011b	;do A dam znak C v binarnej
	out 0111b,a	;vykreslim C
	mvi a,0010001b	;do A dam znak A v binarnej
	out 1011b,a	;vykreslim A
	mvi a,10000011b	;do A dam znak U v binarnej
	out 1101b,a	;vykreslim U
	mvi a,11111111b	;do A dam znak prazdneho v binarnej
	out 1110b,a	;vykreslim prazdne
