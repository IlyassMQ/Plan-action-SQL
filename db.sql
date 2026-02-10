-- Active: 1770673693833@@127.0.0.1@3306

use plan_action;
CREATE TABLE Conseiller (
    id INT AUTO_INCREMENT PRIMARY KEY,
    matricule VARCHAR(20) UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE Client (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20),
    cons_id INT,
    FOREIGN KEY (cons_id) REFERENCES Conseiller(id)
);

CREATE TABLE Compte (
    id INT AUTO_INCREMENT PRIMARY KEY,
    iban VARCHAR(30) UNIQUE NOT NULL,
    solde DECIMAL(10,2) NOT NULL,
    type ENUM('Courant', 'Epargne') NOT NULL,
    client_id INT NOT NULL,
    FOREIGN KEY (client_id) REFERENCES Client(id)
);

CREATE TABLE Transaction (
    id INT AUTO_INCREMENT PRIMARY KEY,
    montant DECIMAL(10,2) NOT NULL,
    date_transaction DATE NOT NULL,
    compte_id INT NOT NULL,
    FOREIGN KEY (compte_id) REFERENCES Compte(id)
);

-- insert

INSERT INTO Conseiller (matricule,nom) VALUES ('1111','ILYASS');

INSERT INTO Client (nom, prenom, telephone, cons_id) VALUES ('Messi','Leo','0666666666',1);

INSERT into Compte (iban,solde,type,client_id) VALUES ('111111111111',2000.00,'Courant',1);




------------SELECT ------------------------------

SELECT * from Transaction ;

SELECT nom from client;

SELECT * from Compte WHERE type = 'Epargne';

------------UPDATE ------------------------------

UPDATE Client SET telephone='06444444444' WHERE id = 3;

UPDATE Compte set solde='6500.99' WHERE id = 4;

UPDATE Conseiller set nom ='ahmed' WHERE matricule = 'CONS005';

------------DELETE ------------------------------
DELETE from Transaction WHERE id = 4 ;

DELETE from Compte WHERE iban = 'MA6400099999999999999999';

DELETE from Client WHERE id = 2 ;

------------ALTER ------------------------------

ALTER TABLE Client ADD Adresse VARCHAR(50);

Alter TABLE Compte MODIFY solde DECIMAL(11,2);

ALTER TABLE Compte ADD Statut ENUM('Actif','Bloque') DEFAULT 'Actif';

---------------------DELETE table -----------------------------
DROP TABLE Conseiller ;
---------------------B. Requêtes Spécifiques  (Sélection et Filtre)  -----------------------------
--1
SELECt nom,prenom from client ORDER BY nom;
--2
select * from compte WHERE solde > 5000 ;
--3
SELECT iban from compte WHERE `type` = 'Epargne';
--4
SELECT * FROM transaction WHERE date_transaction BETWEEN '2025-01-01' AND '2025-12-31';
--5
SELECT telephone from client WHERE id = 10 ;


---------------------Niveau Moyen (Jointures) :  -----------------------------
--1
SELECT client.nom, compte.iban FROM Client JOIN Compte ON client.id = compte.client_id;
--2
SELECT Transaction.montant, Transaction.date_transaction FROM Transaction
JOIN Compte
ON Transaction.compte_id = Compte.id JOIN Client ON Compte.client_id = Client.id
WHERE Client.nom = 'Messi' AND Client.prenom = 'Leo';

--3
SELECT client.nom ,client.prenom from client
join Conseiller on client.cons_id = Conseiller.id
WHERE conseiller.matricule = 'CONS001';
--4
SELECT compte.iban FROM compte
JOIN transaction on compte.id = transaction.compte_id
WHERE transaction.montant >1000;
--5
SELECT CLIENT.nom , CLIENT.prenom FROM client
JOIN compte on client.id = compte.client_id
WHERE compte.`type` = 'Courant';

---------------------Niveau Avancé (Calculs et Agrégations) :  -----------------------------
--1
SELECT SUM(solde) as total from compte;
--2
SELECT AVG(montant) from transaction JOIN compte on transaction.compte_id = compte.id
where compte.iban = "MA6400066666666666666666";

--3
select client.nom , client.prenom , COUNT(compte.id) as nb_compte
from client  JOIN compte on client.id = compte.client_id
GROUP BY client.id;
--4
select client.nom,SUM(compte.solde) as solde_total
from client join compte on client.id = compte.client_id
GROUP BY client.id
ORDER BY solde_total DESC
LIMIT 1;

--5
SELECT MONTH(date_transaction) as mois , sum(montant) from Transaction
WHERE YEAR(date_transaction) = YEAR(CURRENT_DATE) --current date doesnt work because i hev the transaction 2025 not 2026
GROUP BY MONTH(date_transaction);

------------------------------------Fake data -----------------------------------
-- Conseillers
INSERT INTO Conseiller (matricule, nom) VALUES
('CONS001', 'El Amrani'),
('CONS002', 'Bennani'),
('CONS003', 'Zahraoui'),
('CONS004', 'Rahmani'),
('CONS005', 'Touhami');

-- Clients
INSERT INTO Client (nom, prenom, telephone, cons_id) VALUES
('Alami', 'Youssef', '0612345678', 1),
('Benjelloun', 'Sara', '0623456789', 1),
('Ouazzani', 'Hamza', '0634567890', 2),
('Cherkaoui', 'Imane', '0645678901', 3),
('Ait Lahcen', 'Nabil', '0656789012', 2),
('Kabbaj', 'Hajar', '0667890123', 3),
('Skalli', 'Omar', '0678901234', 4),
('El Fassi', 'Salma', '0689012345', 5),
('Amine', 'Rachid', '0690123456', 4);

-- Comptes
INSERT INTO Compte (iban, solde, type, client_id) VALUES
('MA6400011111111111111111', 8500.50, 'Courant', 1),
('MA6400022222222222222222', 12000.00, 'Epargne', 1),
('MA6400033333333333333333', 4300.75, 'Courant', 2),
('MA6400044444444444444444', 9800.00, 'Epargne', 3),
('MA6400055555555555555555', 1500.25, 'Courant', 4),
('MA6400066666666666666666', 2200.00, 'Courant', 5),
('MA6400077777777777777777', 17500.90, 'Epargne', 6),
('MA6400088888888888888888', 6400.40, 'Courant', 7),
('MA6400099999999999999999', 30000.00, 'Epargne', 8),
('MA6400101010101010101010', 520.75, 'Courant', 9);

-- Transactions
INSERT INTO Transaction (montant, date_transaction, compte_id) VALUES
(500.00, '2025-01-10', 1),
(-200.00, '2025-01-12', 1),
(1000.00, '2025-01-15', 2),
(-150.50, '2025-01-18', 3),
(300.00, '2025-01-20', 4),
(-50.00, '2025-01-22', 5),
(1200.00, '2025-02-01', 6),
(-300.00, '2025-02-03', 6),
(2500.00, '2025-02-05', 7),
(-1000.00, '2025-02-06', 7),
(450.75, '2025-02-08', 8),
(-200.00, '2025-02-10', 8),
(5000.00, '2025-02-12', 9),
(-750.00, '2025-02-14', 9),
(90.00, '2025-02-16', 10),
(-40.00, '2025-02-17', 10);



