# zadatci_app

## PROVJERA RAZUMIJEVANJA 1:
Što radi build_runner: Automatski generira pomoćni kod na temelju anotacija u kodu (npr. stvara baza.g.dart).

Što bi bilo da ga ne pokrenem: Generirana datoteka ne bi postojala, pa bi kod na part 'baza.g.dart'; i nasljeđivanju _$Baza pucao i aplikacija se ne bi mogla prevesti ni pokrenuti.

Zašto je dobro da se greška u imenu stupca otkrije pri prevođenju: Umjesto da greška iskoči tek kad korisnik pokrene aplikaciju i izvrši upit nad bazom, kompajler odmah upozori prilikom pisanja koda — brže ju je naći i ispraviti.

## PROVJERA RAZUMIJEVANJA 2:
Zašto je zamijeniSve u transakciji: Transakcija osigurava da se brisanje stare kopije i upis nove izvršavaju se kao jedna cjelina, pa ako negdje dođe do greške, sve se poništi i ostaje stara, ispravna kopija.

Što bi korisnik vidio da nije u transakciji: Korisnik bi u aplikaciji vidio samo dio zadataka ili prazan popis dok ne dođe do novog uspješnog sinkroniziranja.

## PROVJERA RAZUMIJEVANJA 3:
Zašto PredmemoriraniIzvor izmjenu najprije šalje na mrežu, a tek onda u lokalnu bazu? Povežite odgovor s pitanjem 5 iz vježbe 5: Zato što je udaljeni izvor glavni izvor istine: prvo se osigurava da je promjena uspješno prošla na poslužitelju, a tek se onda ažurira lokalna predmemorija (LokalniIzvor).
To je ista logika kao u vježbi 5: ako mreža padne ili poslužitelj odbije izmjenu, lokalna baza ne dobiva lažnu promjenu i ostaje usklađena sa stvarnim stanjem na poslužitelju umjesto da se podaci raziđu.

## PROVJERA RAZUMIJEVANJA 4:
Što se moralo mijenjati/dodati: baza.dart (i generirani baza.g.dart), lokalni_izvor.dart, predmemorirani_izvor.dart, zadatci_viewmodel.dart, main.dart i test/lokalno_test.dart.

Što se nije moralo mijenjati (FormaEkran, StatistikaEkran, SupabaseIzvor): SupabaseIzvor i dalje radi samo svoj dio komunikacije sa Supabaseom, a FormaEkran i StatistikaEkran ovise o ViewModelu/sučelju ZadatciIzvor, a ne o tome odakle stvarno dolaze podaci (mreža ili lokalna kopija).