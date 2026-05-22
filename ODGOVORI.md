# Zadatak 1

## Koji port Cassandra koristi?
Cassandra koristi port 9042.

## Čemu služi port 9042?
Port 9042 služi za CQL komunikaciju između Cassandra baze i klijenata poput cqlsh ili aplikacija.

## Zašto Cassandra nema web browser sučelje kao Neo4j?
Cassandra nema ugrađeno web sučelje poput Neo4j jer je fokusirana na distribuirani rad i komunikaciju preko CQL jezika i drivera.
# Zadatak 2

Partition key određuje na kojem čvoru Cassandra sprema podatke. Pravilan izbor omogućuje ravnomjernu raspodjelu podataka i brze upite. Ako svi zapisi koriste isti partition key nastaje hot partition problem gdje jedan čvor postaje preopterećen dok ostali skoro ne rade ništa.
# Zadatak 4

Cassandra je optimizirana za unaprijed poznate query obrasce i brze upite po partition key-u. Upiti po kolonama koje nisu dio primary key-a zahtijevaju ALLOW FILTERING i mogu biti spori jer Cassandra mora pregledavati veliki broj podataka.
# Zadatak 5

Cassandra nema klasični UPDATE kao relacijske baze nego novi zapis prepisuje postojeće podatke za isti primary key. DELETE operacije označavaju podatke tombstone zapisima koji se kasnije uklanjaju tijekom compaction procesa.
# Zadatak 6

TTL omogućuje automatsko brisanje podataka nakon određenog vremena. Cassandra koristi TTL za privremene podatke poput cache zapisa, sesija ili logova bez potrebe za ručnim DELETE operacijama.
# Zadatak 7

## Zašto je tablica narudzbe modelirana po korisniku?

Tablica narudzbe koristi korisnik_id kao partition key kako bi sve narudžbe jednog korisnika bile spremljene zajedno. Time Cassandra može vrlo brzo dohvatiti podatke za određenog korisnika.

## Zašto Cassandra koristi query-based modeliranje?

Cassandra modelira tablice prema unaprijed poznatim upitima. Cilj nije normalizacija kao u SQL bazama nego što brži dohvat podataka za konkretne query obrasce.

## Razlika između Cassandre i relacijskih baza

Relacijske baze koriste JOIN operacije i normalizaciju podataka, dok Cassandra preferira denormalizaciju i optimizaciju za velike distribuirane sustave i visoku skalabilnost.
# Zavrsni zadatak — UFC platforma

Cassandra bi bila dobar izbor za UFC platformu kada bi sustav imao veliki broj korisnika, statistika borbi i događaja koji se stalno ažuriraju. Posebno je korisna kod visokog write throughput-a, globalne distribucije podataka i brzog dohvata statistika po borcu ili kategoriji. Query-based modeliranje omogućuje optimizaciju za unaprijed poznate upite poput dohvata svih borbi određenog borca ili svih boraca određene kategorije. Relacijske baze poput PostgreSQL-a bolje su za kompleksne JOIN operacije, ali Cassandra pruža bolju horizontalnu skalabilnost i otpornost kod distribuiranih sustava velikog opterećenja.