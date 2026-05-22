-- =========================================
-- ZADATAK 1 — PROVJERA OKRUŽENJA
-- =========================================

SELECT now() FROM system.local;

-- =========================================
-- ZADATAK 2 — KEYSPACE I TABLICE
-- =========================================

CREATE KEYSPACE IF NOT EXISTS vjezba
WITH replication = {
  'class': 'SimpleStrategy',
  'replication_factor': 1
};

USE vjezba;

-- Tablica narudzbe

CREATE TABLE narudzbe (
  korisnik_id UUID,
  created_at TIMESTAMP,
  narudzba_id UUID,
  ukupno DECIMAL,
  status TEXT,
  grad TEXT,
  PRIMARY KEY (korisnik_id, created_at)
) WITH CLUSTERING ORDER BY (created_at DESC);

-- Tablica proizvodi

CREATE TABLE proizvodi (
  id UUID PRIMARY KEY,
  naziv TEXT,
  cijena DECIMAL,
  kategorija TEXT,
  dostupnost BOOLEAN
);

-- Tablica recenzije

CREATE TABLE recenzije (
  proizvod_id UUID,
  korisnik_id UUID,
  ocjena INT,
  komentar TEXT,
  created_at TIMESTAMP,
  PRIMARY KEY (proizvod_id, korisnik_id)
);

-- Dodatna tablica po vlastitom izboru

CREATE TABLE pregledi_proizvoda (
  korisnik_id UUID,
  datum TIMESTAMP,
  proizvod_id UUID,
  naziv_proizvoda TEXT,
  PRIMARY KEY (korisnik_id, datum)
);

-- Provjera tablica

DESCRIBE TABLES;

DESCRIBE TABLE narudzbe;
 

 -- =========================================
-- ZADATAK 3 — UNOS PODATAKA
-- =========================================

-- INSERT proizvodi

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Laptop Pro 15', 1299.99, 'elektronika', true);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Bezicne slusalice', 149.99, 'elektronika', true);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Ergonomska stolica', 349.00, 'namjestaj', true);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Mehanicka tipkovnica', 89.99, 'elektronika', false);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Monitor 27', 499.00, 'elektronika', true);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Radni stol', 279.00, 'namjestaj', true);

-- Provjera proizvoda

SELECT * FROM proizvodi;

-- INSERT narudzbe

INSERT INTO narudzbe (korisnik_id, created_at, narudzba_id, ukupno, status, grad)
VALUES (uuid(), toTimestamp(now()), uuid(), 1499.99, 'isporuceno', 'Mostar');

INSERT INTO narudzbe (korisnik_id, created_at, narudzba_id, ukupno, status, grad)
VALUES (uuid(), toTimestamp(now()), uuid(), 249.99, 'obrada', 'Sarajevo');

INSERT INTO narudzbe (korisnik_id, created_at, narudzba_id, ukupno, status, grad)
VALUES (uuid(), toTimestamp(now()), uuid(), 799.00, 'poslano', 'Tuzla');

-- Provjera narudzbi

SELECT * FROM narudzbe;

-- INSERT recenzije

INSERT INTO recenzije (proizvod_id, korisnik_id, ocjena, komentar, created_at)
VALUES (uuid(), uuid(), 5, 'Odlican proizvod', toTimestamp(now()));

INSERT INTO recenzije (proizvod_id, korisnik_id, ocjena, komentar, created_at)
VALUES (uuid(), uuid(), 4, 'Vrlo dobar omjer cijene i kvalitete', toTimestamp(now()));

INSERT INTO recenzije (proizvod_id, korisnik_id, ocjena, komentar, created_at)
VALUES (uuid(), uuid(), 3, 'Prosjecan proizvod', toTimestamp(now()));

-- Provjera recenzija

SELECT * FROM recenzije;
-- =========================================
-- ZADATAK 4 — QUERY I FILTRIRANJE
-- =========================================

-- Svi proizvodi

SELECT * FROM proizvodi;

-- Proizvodi iz kategorije elektronika

SELECT * FROM proizvodi
WHERE kategorija = 'elektronika'
ALLOW FILTERING;

-- Dostupni proizvodi

SELECT * FROM proizvodi
WHERE dostupnost = true
ALLOW FILTERING;

-- Sve recenzije

SELECT * FROM recenzije;

-- Sve narudzbe

SELECT * FROM narudzbe;
-- =========================================
-- ZADATAK 5 — UPDATE I DELETE
-- =========================================

-- UPDATE proizvod

UPDATE proizvodi
SET cijena = 1199.99
WHERE id = 11111111-1111-1111-1111-111111111111;

-- Provjera UPDATE

SELECT * FROM proizvodi;

-- DELETE proizvod

DELETE FROM proizvodi
WHERE id = 11111111-1111-1111-1111-111111111111;

-- Provjera DELETE

SELECT * FROM proizvodi;
-- =========================================
-- ZADATAK 6 — TTL I VREMENSKI PODACI
-- =========================================

-- INSERT sa TTL

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Privremeni proizvod', 99.99, 'test', true)
USING TTL 60;

-- Provjera prije isteka TTL

SELECT * FROM proizvodi;

-- Provjera vremena

SELECT now() FROM system.local;

-- Nakon 60 sekundi ponovo provjeriti

SELECT * FROM proizvodi;
-- =========================================
-- ZADATAK 7 — MODELIRANJE I ANALIZA
-- =========================================

-- Analiza tablice narudzbe

DESCRIBE TABLE narudzbe;

-- Zavrsni pregled tablica

DESCRIBE TABLES;
