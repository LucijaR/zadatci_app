# zadatci_app

## PROVJERA RAZUMIJEVANJA 1:
Što radi build_runner: Automatski generira pomoćni kod na temelju anotacija u kodu (npr. stvara baza.g.dart).

Što bi bilo da ga ne pokrenem: Generirana datoteka ne bi postojala, pa bi kod na part 'baza.g.dart'; i nasljeđivanju _$Baza pucao i aplikacija se ne bi mogla prevesti ni pokrenuti.

Zašto je dobro da se greška u imenu stupca otkrije pri prevođenju: Umjesto da greška iskoči tek kad korisnik pokrene aplikaciju i izvrši upit nad bazom, kompajler odmah upozori prilikom pisanja koda — brže ju je naći i ispraviti.

## PROVJERA RAZUMIJEVANJA 1:
Zašto je zamijeniSve u transakciji: Transakcija osigurava da se brisanje stare kopije i upis nove izvršavaju se kao jedna cjelina, pa ako negdje dođe do greške, sve se poništi i ostaje stara, ispravna kopija.

Što bi korisnik vidio da nije u transakciji: Korisnik bi u aplikaciji vidio samo dio zadataka ili prazan popis dok ne dođe do novog uspješnog sinkroniziranja.