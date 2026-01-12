/* TASK 2 */
/* DDL */

CREATE TABLE `categoria` (
  `ID_CATEGORIA` varchar(10) NOT NULL,
  `NOME_CATEGORIA` varchar(100) NOT NULL,
  PRIMARY KEY (`ID_CATEGORIA`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `fornitore` (
  `ID_FORNITORE` varchar(10) NOT NULL,
  `ID_NEGOZIO` varchar(10) NOT NULL,
  `NOME_FORNITORE` varchar(100) NOT NULL,
  `RECAPITO` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_FORNITORE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `nazione` (
  `ID_STATO` varchar(10) NOT NULL,
  `ID_ZONA` varchar(10) NOT NULL,
  `NOME_STATO` varchar(100) NOT NULL,
  `RESPONSABILE` varchar(100) DEFAULT NULL,
  `RECAPITO` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_STATO`),
  KEY `fk_zona_idx` (`ID_ZONA`),
  CONSTRAINT `fk_zona` FOREIGN KEY (`ID_ZONA`) REFERENCES `zona` (`ID_ZONA`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `negozio` (
  `ID_NEGOZIO` varchar(10) NOT NULL,
  `ID_STATO` varchar(10) NOT NULL,
  `NOME_NEGOZIO` varchar(100) NOT NULL,
  `INDIRIZZO` varchar(100) NOT NULL,
  `RESPONSABILE` varchar(100) DEFAULT NULL,
  `RECAPITO` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_NEGOZIO`),
  KEY `fk_stato_idx` (`ID_STATO`),
  CONSTRAINT `fk_nazione` FOREIGN KEY (`ID_STATO`) REFERENCES `nazione` (`ID_STATO`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `prodotto` (
  `ID_PRODOTTO` varchar(10) NOT NULL,
  `ID_FORNITORE` varchar(10) NOT NULL,
  `NOME_ARTICOLO` varchar(100) NOT NULL,
  `PREZZO` decimal(16,2) NOT NULL,
  `ID_CATEGORIA` varchar(100) NOT NULL,
  PRIMARY KEY (`ID_PRODOTTO`),
  KEY `fk_categoria_idx` (`ID_CATEGORIA`),
  KEY `fk_fornitore_idx` (`ID_FORNITORE`),
  CONSTRAINT `fk_categoria` FOREIGN KEY (`ID_CATEGORIA`) REFERENCES `categoria` (`ID_CATEGORIA`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_fornitore` FOREIGN KEY (`ID_FORNITORE`) REFERENCES `fornitore` (`ID_FORNITORE`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `vendite` (
  `ID_TRANSAZIONE` varchar(10) NOT NULL,
  `ID_PRODOTTO` varchar(10) NOT NULL,
  `ID_FORNITORE` varchar(10) NOT NULL,
  `ID_NEGOZIO` varchar(10) NOT NULL,
  `ID_NAZIONE` varchar(10) NOT NULL,
  `ID_ZONA` varchar(10) NOT NULL,
  `ID_CATEGORIA` varchar(10) NOT NULL,
  `DATA_TRANSAZIONE` datetime NOT NULL,
  `IMPORTO` decimal(16,2) NOT NULL,
  PRIMARY KEY (`ID_TRANSAZIONE`),
  KEY `fk_prodotto_vendita_idx` (`ID_PRODOTTO`),
  KEY `fk_nazione_vendita_idx` (`ID_NAZIONE`),
  KEY `fk_zona_vendita_idx` (`ID_ZONA`),
  KEY `fk_categoria_vendita_idx` (`ID_CATEGORIA`),
  KEY `fk_fornitore_vendita_idx` (`ID_FORNITORE`),
  KEY `fk_negozio_vendita_idx` (`ID_NEGOZIO`),
  CONSTRAINT `fk_categoria_vendita` FOREIGN KEY (`ID_CATEGORIA`) REFERENCES `categoria` (`ID_CATEGORIA`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_fornitore_vendita` FOREIGN KEY (`ID_FORNITORE`) REFERENCES `fornitore` (`ID_FORNITORE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_nazione_vendita` FOREIGN KEY (`ID_NAZIONE`) REFERENCES `nazione` (`ID_STATO`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_negozio_vendita` FOREIGN KEY (`ID_NEGOZIO`) REFERENCES `negozio` (`ID_NEGOZIO`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_prodotto_vendita` FOREIGN KEY (`ID_PRODOTTO`) REFERENCES `prodotto` (`ID_PRODOTTO`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_zona_vendita` FOREIGN KEY (`ID_ZONA`) REFERENCES `zona` (`ID_ZONA`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `zona` (
  `ID_ZONA` varchar(10) NOT NULL,
  `NOME_ZONA` varchar(100) NOT NULL,
  `RESPONSABILE` varchar(100) DEFAULT NULL,
  `RECAPITO` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_ZONA`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



/* TASK 3 */
/* DML */

INSERT INTO toysgroup.ZONA (ID_ZONA, NOME_ZONA, RESPONSABILE, RECAPITO) VALUES 
('Z1', 'AmericaNord', 'James Jamy', '+1 123 456 789'),
('Z2', 'AmericaSud', 'Pedro Hernandez', '+55 123 456 789'),
('Z3', 'Asia', 'Jiale Zhou', '+86 123 456 789'),
('Z4', 'Oceania', 'Carol White', '+61 123 456 789'),
('Z5', 'Africa', 'Youcef Hadded', '+20 123 456 789'),
('Z6', 'EuropaNord', 'Jonas Schweber', '+49 123 456 789'),
('Z7', 'EuropaSud', 'Mario Rossi', '+39 123 456 789'),
('Z8', 'EuropaEst', 'Conrad Gonnor', '+48 123 456 789');

INSERT INTO toysgroup.NAZIONE (ID_STATO, ID_ZONA, NOME_STATO, RESPONSABILE, RECAPITO) VALUES 
('S1', 'Z6', 'Germania', 'Anna Schmidt', '+49 641989359'),
('S2', 'Z4', 'Nuova Zelanda', 'Oliver Brown', '+64 542885063'),
('S3', 'Z7', 'Spagna', 'Miguel Garcia', '+34 689561827'),
('S4', 'Z3', 'Cina', 'Wei Zhang', '+86 681275754'),
('S5', 'Z5', 'Nigeria', 'Ade Okafor', '+234 252043292'),
('S6', 'Z5', 'Egitto', 'Omar Hassan', '+20 127697961'),
('S7', 'Z2', 'Brasile', 'Carlos Silva', '+55 614412602'),
('S8', 'Z1', 'Stati Uniti', 'John Miller', '+1 173907424'),
('S9', 'Z4', 'Australia', 'Jack Wilson', '+61 140676866'),
('S10', 'Z7', 'Italia', 'Luca Bianchi', '+39 046893950'),
('S11', 'Z3', 'Giappone', 'Haruto Tanaka', '+81 605152121'),
('S12', 'Z5', 'Kenya', 'Brian Mwangi', '+254 581724416'),
('S13', 'Z3', 'India', 'Rahul Sharma', '+91 241579079'),
('S14', 'Z8', 'Polonia', 'Piotr Kowalski', '+48 990657469'),
('S15', 'Z2', 'Argentina', 'Mateo Gonzalez', '+54 823010298');


INSERT INTO toysgroup.NEGOZIO (ID_NEGOZIO, ID_STATO, NOME_NEGOZIO, INDIRIZZO, RESPONSABILE, RECAPITO) VALUES 
('N1', 'S1', 'Germania Shop 1', 'Market Road 141, Germania', 'Anna Schmidt', '+49 641989359'),
('N2', 'S1', 'Germania Shop 2', 'Market Road 17, Germania', 'Franz Schmidt', '+49 641989359'),
('N3', 'S2', 'Nuova Zelanda Shop 1', 'Via Centrale 115, Nuova Zelanda', 'Ester Brown', '+64 542885063'),
('N4', 'S2', 'Nuova Zelanda Shop 2', 'Avenida Central 63, Nuova Zelanda', 'Oliver Brown', '+64 542885063'),
('N5', 'S3', 'Spagna Shop 1', 'Rue Principale 21, Spagna', 'Clara Garcia', '+34 689561827'),
('N6', 'S3', 'Spagna Shop 2', 'Market Road 15, Spagna', 'Miguel Garcia', '+34 689561827'),
('N7', 'S4', 'Cina Shop 1', 'Rue Principale 27, Cina', 'Lin Zhang', '+86 681275754'),
('N8', 'S4', 'Cina Shop 2', 'Rue Principale 24, Cina', 'Wei Zhang', '+86 681275754'),
('N9', 'S5', 'Nigeria Shop 1', 'Via Centrale 146, Nigeria', 'Malika Okafor', '+234 252043292'),
('N10', 'S5', 'Nigeria Shop 2', 'Main Street 121, Nigeria', 'Ade Okafor', '+234 252043292'),
('N11', 'S6', 'Egitto Shop 1', 'Avenida Central 65, Egitto', 'Jeni Hassan', '+20 127697961'),
('N12', 'S6', 'Egitto Shop 2', 'Main Street 128, Egitto', 'Omar Hassan', '+20 127697961'),
('N13', 'S7', 'Brasile Shop 1', 'Market Road 113, Brasile', 'Ramona Silva', '+55 614412602'),
('N14', 'S7', 'Brasile Shop 2', 'Market Road 42, Brasile', 'Carlos Silva', '+55 614412602'),
('N15', 'S8', 'Stati Uniti Shop 1', 'Avenida Central 67, Stati Uniti', 'Misty Miller', '+1 173907424'),
('N16', 'S8', 'Stati Uniti Shop 2', 'Avenida Central 196, Stati Uniti', 'John Miller', '+1 173907424'),
('N17', 'S9', 'Australia Shop 1', 'Market Road 197, Australia', 'Amanda Wilson', '+61 140676866'),
('N18', 'S9', 'Australia Shop 2', 'Market Road 118, Australia', 'Jack Wilson', '+61 140676866'),
('N19', 'S10', 'Italia Shop 1', 'Avenida Central 9, Italia', 'Lucia Bianchi', '+39 046893950'),
('N20', 'S10', 'Italia Shop 2', 'Market Road 40, Italia', 'Luca Bianchi', '+39 046893950'),
('N21', 'S11', 'Giappone Shop 1', 'Via Centrale 164, Giappone', 'Eli Tanaka', '+81 605152121'),
('N22', 'S11', 'Giappone Shop 2', 'Avenida Central 30, Giappone', 'Haruto Tanaka', '+81 605152121'),
('N23', 'S12', 'Kenya Shop 1', 'Main Street 69, Kenya', 'Jana Mwangi', '+254 581724416'),
('N24', 'S12', 'Kenya Shop 2', 'Rue Principale 56, Kenya', 'Brian Mwangi', '+254 581724416'),
('N25', 'S13', 'India Shop 1', 'Rue Principale 152, India', 'Sami Sharma', '+91 241579079'),
('N26', 'S13', 'India Shop 2', 'Market Road 165, India', 'Rahul Sharma', '+91 241579079'),
('N27', 'S14', 'Polonia Shop 1', 'Main Street 158, Polonia', 'Elina Kowalski', '+48 990657469'),
('N28', 'S14', 'Polonia Shop 2', 'Market Road 191, Polonia', 'Piotr Kowalski', '+48 990657469'),
('N29', 'S15', 'Argentina Shop 1', 'Main Street 187, Argentina', 'Susana Gonzalez', '+54 823010298'),
('N30', 'S15', 'Argentina Shop 2', 'Avenida Central 127, Argentina', 'Mateo Gonzalez', '+54 823010298');


INSERT INTO toysgroup.FORNITORE (ID_FORNITORE, ID_NEGOZIO, NOME_FORNITORE, RECAPITO) VALUES 
('F1', 'N1', 'Germania Supplier 1', '+49 641989359'),
('F2', 'N1', 'Germania Supplier 2', '+49 641989359'),
('F3', 'N2', 'Germania Supplier 3', '+49 641989359'),
('F4', 'N2', 'Germania Supplier 4', '+49 641989359'),
('F5', 'N3', 'Nuova Zelanda Supplier 1', '+64 542885063'),
('F6', 'N3', 'Nuova Zelanda Supplier 2', '+64 542885063'),
('F7', 'N4', 'Nuova Zelanda Supplier 3', '+64 542885063'),
('F8', 'N4', 'Nuova Zelanda Supplier 4', '+64 542885063'),
('F9', 'N5', 'Spagna Supplier 1', '+34 689561827'),
('F10', 'N5', 'Spagna Supplier 2', '+34 689561827'),
('F11', 'N6', 'Spagna Supplier 3', '+34 689561827'),
('F12', 'N6', 'Spagna Supplier 4', '+34 689561827'),
('F13', 'N7', 'Cina Supplier 1', '+86 681275754'),
('F14', 'N7', 'Cina Supplier 2', '+86 681275754'),
('F15', 'N8', 'Cina Supplier 3', '+86 681275754'),
('F16', 'N8', 'Cina Supplier 4', '+86 681275754'),
('F17', 'N9', 'Nigeria Supplier 1', '+234 252043292'),
('F18', 'N9', 'Nigeria Supplier 2', '+234 252043292'),
('F19', 'N10', 'Nigeria Supplier 3', '+234 252043292'),
('F20', 'N10', 'Nigeria Supplier 4', '+234 252043292'),
('F21', 'N11', 'Egitto Supplier 1', '+20 127697961'),
('F22', 'N11', 'Egitto Supplier 2', '+20 127697961'),
('F23', 'N12', 'Egitto Supplier 3', '+20 127697961'),
('F24', 'N12', 'Egitto Supplier 4', '+20 127697961'),
('F25', 'N13', 'Brasile Supplier 1', '+55 614412602'),
('F26', 'N13', 'Brasile Supplier 2', '+55 614412602'),
('F27', 'N14', 'Brasile Supplier 3', '+55 614412602'),
('F28', 'N14', 'Brasile Supplier 4', '+55 614412602'),
('F29', 'N15', 'Stati Uniti Supplier 1', '+1 173907424'),
('F30', 'N15', 'Stati Uniti Supplier 2', '+1 173907424'),
('F31', 'N16', 'Stati Uniti Supplier 3', '+1 173907424'),
('F32', 'N16', 'Stati Uniti Supplier 4', '+1 173907424'),
('F33', 'N17', 'Australia Supplier 1', '+61 140676866'),
('F34', 'N17', 'Australia Supplier 2', '+61 140676866'),
('F35', 'N18', 'Australia Supplier 3', '+61 140676866'),
('F36', 'N18', 'Australia Supplier 4', '+61 140676866'),
('F37', 'N19', 'Italia Supplier 1', '+39 046893950'),
('F38', 'N19', 'Italia Supplier 2', '+39 046893950'),
('F39', 'N20', 'Italia Supplier 3', '+39 046893950'),
('F40', 'N20', 'Italia Supplier 4', '+39 046893950'),
('F41', 'N21', 'Giappone Supplier 1', '+81 605152121'),
('F42', 'N21', 'Giappone Supplier 2', '+81 605152121'),
('F43', 'N22', 'Giappone Supplier 3', '+81 605152121'),
('F44', 'N22', 'Giappone Supplier 4', '+81 605152121'),
('F45', 'N23', 'Kenya Supplier 1', '+254 581724416'),
('F46', 'N23', 'Kenya Supplier 2', '+254 581724416'),
('F47', 'N24', 'Kenya Supplier 3', '+254 581724416'),
('F48', 'N24', 'Kenya Supplier 4', '+254 581724416'),
('F49', 'N25', 'India Supplier 1', '+91 241579079'),
('F50', 'N25', 'India Supplier 2', '+91 241579079'),
('F51', 'N26', 'India Supplier 3', '+91 241579079'),
('F52', 'N26', 'India Supplier 4', '+91 241579079'),
('F53', 'N27', 'Polonia Supplier 1', '+48 990657469'),
('F54', 'N27', 'Polonia Supplier 2', '+48 990657469'),
('F55', 'N28', 'Polonia Supplier 3', '+48 990657469'),
('F56', 'N28', 'Polonia Supplier 4', '+48 990657469'),
('F57', 'N29', 'Argentina Supplier 1', '+54 823010298'),
('F58', 'N29', 'Argentina Supplier 2', '+54 823010298'),
('F59', 'N30', 'Argentina Supplier 3', '+54 823010298'),
('F60', 'N30', 'Argentina Supplier 4', '+54 823010298');


INSERT INTO toysgroup.CATEGORIA (ID_CATEGORIA, NOME_CATEGORIA) VALUES 
('C1', 'scienza'),
('C2', 'puzzle'),
('C3', 'rompicapo'),
('C4', 'prima infanzia'),
('C5', 'action figures-bambole'),
('C6', 'outdoor');


INSERT INTO toysgroup.PRODOTTO (ID_PRODOTTO, ID_FORNITORE, ID_CATEGORIA, NOME_ARTICOLO, PREZZO) VALUES 
('P1', 'F1', 'C3', 'Serratura Magica', 24.99),
('P2', 'F2', 'C1', 'Microscopio Ottico', 89.50),
('P3', 'F3', 'C2', 'Puzzle 1000 Dolomiti', 19.90),
('P4', 'F4', 'C5', 'Action Figure Eroe', 15.00),
('P5', 'F5', 'C6', 'Bicicletta Bambino', 120.00),
('P6', 'F6', 'C4', 'Treno dei Numeri', 29.99),
('P7', 'F7', 'C1', 'Kit Chimica', 34.50),
('P8', 'F8', 'C3', 'Torre di Hanoi', 12.00),
('P9', 'F9', 'C5', 'Bambola da Collezione', 45.00),
('P10', 'F10', 'C6', 'Pattini in Linea', 55.00),
('P11', 'F11', 'C1', 'Sistema Solare 3D', 42.00),
('P12', 'F12', 'C2', 'Cubo di Rubik 4x4', 18.00),
('P13', 'F13', 'C4', 'Palestrina Musicale', 65.00),
('P14', 'F14', 'C1', 'Robot Programmabile', 99.00),
('P15', 'F15', 'C6', 'Trampolino Elastico', 149.00),
('P16', 'F16', 'C3', 'Scatola Segreta Giapponese', 22.00),
('P17', 'F29', 'C1', 'Set Magnetismo', 27.00),
('P18', 'F30', 'C2', 'Puzzle 3D Colosseo', 25.00),
('P19', 'F31', 'C5', 'Drago Articolato', 14.00),
('P20', 'F32', 'C4', 'Libro Cartonato', 9.99),
('P21', 'F33', 'C6', 'Piscina Gonfiabile', 35.00),
('P22', 'F34', 'C3', 'Tangram in Legno', 10.50),
('P23', 'F35', 'C2', 'Mappa Antica Puzzle', 21.00),
('P24', 'F36', 'C5', 'Astronauta Toy', 18.50),
('P25', 'F37', 'C4', 'Costruzioni Morbide', 32.00),
('P26', 'F38', 'C6', 'Set Racchette Tennis', 28.00),
('P27', 'F39', 'C3', 'Rompicapo in Metallo', 11.00),
('P28', 'F40', 'C1', 'Kit Biologia', 34.50),
('P29', 'F41', 'C4', 'Sonaglio Peluche', 12.50),
('P30', 'F42', 'C2', 'Puzzle Gradient', 20.00);

INSERT INTO toysgroup.VENDITE (ID_TRANSAZIONE, ID_PRODOTTO, ID_FORNITORE, ID_NEGOZIO, ID_NAZIONE, ID_ZONA, ID_CATEGORIA, DATA_TRANSAZIONE, IMPORTO) VALUES 
('T1', 'P4', 'F4', 'N2', 'S1', 'Z6', 'C5', '2025-05-12 10:15:30', 19.90), 
('T2', 'P14', 'F14', 'N7', 'S4', 'Z3', 'C1', '2025-05-12 11:45:12', 99.00), 
('T3', 'P25', 'F37', 'N19', 'S10', 'Z7', 'C4', '2024-05-12 14:20:00', 32.00), 
('T4', 'P1', 'F1', 'N1', 'S1', 'Z6', 'C3', '2023-05-13 09:30:45', 24.99), 
('T5', 'P10', 'F10', 'N5', 'S3', 'Z7', 'C6', '2023-05-13 16:10:22', 55.00), 
('T6', 'P19', 'F31', 'N16', 'S8', 'Z1', 'C5', '2024-05-14 11:05:00', 14.00), 
('T7', 'P7', 'F7', 'N4', 'S2', 'Z4', 'C1', '2023-05-14 17:40:15', 34.50), 
('T8', 'P12', 'F12', 'N6', 'S3', 'Z7', 'C2', '2023-05-15 10:00:33', 18.00), 
('T9', 'P30', 'F42', 'N21', 'S11', 'Z3', 'C2', '2024-05-15 12:55:40', 20.00), 
('T10', 'P5', 'F5', 'N3', 'S2', 'Z4', 'C6', '2023-05-16 08:22:11', 120.00), 
('T11', 'P16', 'F16', 'N8', 'S4', 'Z3', 'C3', '2024-05-16 15:30:00', 22.00), 
('T12', 'P2', 'F2', 'N1', 'S1', 'Z6', 'C1', '2024-05-17 11:12:45', 89.50), 
('T13', 'P22', 'F34', 'N17', 'S9', 'Z4', 'C3', '2023-05-17 14:05:19', 10.50), 
('T14', 'P9', 'F9', 'N5', 'S3', 'Z7', 'C5', '2024-05-18 18:20:30', 45.00), 
('T15', 'P28', 'F40', 'N20', 'S10', 'Z7', 'C1', '2023-05-19 10:45:12', 34.50), 
('T16', 'P4', 'F4', 'N2', 'S1', 'Z6', 'C5', '2025-05-19 13:15:00', 15.00), 
('T17', 'P21', 'F33', 'N17', 'S9', 'Z4', 'C6', '2025-05-20 16:50:44', 35.00), 
('T18', 'P13', 'F13', 'N7', 'S4', 'Z3', 'C4', '2023-05-21 09:10:22', 65.00), 
('T19', 'P27', 'F39', 'N20', 'S10', 'Z7', 'C3', '2023-05-21 11:30:55', 11.00), 
('T20', 'P8', 'F8', 'N4', 'S2', 'Z4', 'C3', '2023-05-22 14:22:10', 12.00), 
('T21', 'P15', 'F15', 'N8', 'S4', 'Z3', 'C6', '2023-05-23 10:05:33', 149.00), 
('T22', 'P20', 'F32', 'N16', 'S8', 'Z1', 'C4', '2023-05-23 17:40:00', 9.99), 
('T23', 'P24', 'F36', 'N18', 'S9', 'Z4', 'C5', '2023-05-24 12:15:22', 18.50), 
('T24', 'P11', 'F11', 'N6', 'S3', 'Z7', 'C1', '2023-05-24 15:55:10', 42.00), 
('T25', 'P26', 'F38', 'N19', 'S10', 'Z7', 'C6', '2025-05-25 09:30:00', 28.00), 
('T26', 'P6', 'F6', 'N3', 'S2', 'Z4', 'C4', '2024-05-26 11:45:12', 29.99), 
('T27', 'P18', 'F30', 'N15', 'S8', 'Z1', 'C2', '2023-05-26 16:20:30', 25.00), 
('T28', 'P29', 'F41', 'N21', 'S11', 'Z3', 'C4', '2023-05-27 10:10:45', 12.50), 
('T29', 'P17', 'F29', 'N15', 'S8', 'Z1', 'C1', '2023-05-27 14:50:00', 27.00), 
('T30', 'P23', 'F35', 'N18', 'S9', 'Z4', 'C2', '2025-05-28 09:05:11', 21.00), 
('T31', 'P14', 'F14', 'N7', 'S4', 'Z3', 'C1', '2023-05-28 15:30:22', 99.00), 
('T32', 'P2', 'F2', 'N1', 'S1', 'Z6', 'C1', '2024-05-29 11:20:00', 89.50), 
('T33', 'P10', 'F10', 'N5', 'S3', 'Z7', 'C6', '2023-05-30 13:40:15', 55.00), 
('T34', 'P1', 'F1', 'N1', 'S1', 'Z6', 'C3', '2023-05-31 10:55:30', 24.99), 
('T35', 'P15', 'F15', 'N8', 'S4', 'Z3', 'C6', '2024-06-01 16:15:44', 149.00), 
('T36', 'P13', 'F13', 'N7', 'S4', 'Z3', 'C4', '2023-06-02 09:40:12', 65.00), 
('T37', 'P19', 'F31', 'N16', 'S8', 'Z1', 'C5', '2023-06-02 14:20:00', 14.00), 
('T38', 'P30', 'F42', 'N21', 'S11', 'Z3', 'C2', '2023-06-03 11:05:33', 20.00), 
('T39', 'P25', 'F37', 'N19', 'S10', 'Z7', 'C4', '2023-06-04 15:50:10', 32.00), 
('T40', 'P5', 'F5', 'N3', 'S2', 'Z4', 'C6', '2023-06-05 10:30:22', 120.00), 
('T41', 'P22', 'F34', 'N17', 'S9', 'Z4', 'C3', '2024-06-06 12:15:00', 10.50), 
('T42', 'P4', 'F4', 'N2', 'S1', 'Z6', 'C5', '2023-06-07 09:45:12', 15.00), 
('T43', 'P12', 'F12', 'N6', 'S3', 'Z7', 'C2', '2024-06-08 14:20:30', 18.00), 
('T44', 'P9', 'F9', 'N5', 'S3', 'Z7', 'C5', '2023-06-09 11:10:45', 45.00), 
('T45', 'P16', 'F16', 'N8', 'S4', 'Z3', 'C3', '2024-06-10 16:55:00', 22.00), 
('T46', 'P27', 'F39', 'N20', 'S10', 'Z7', 'C3', '2024-06-11 10:05:11', 11.00), 
('T47', 'P11', 'F11', 'N6', 'S3', 'Z7', 'C1', '2024-06-12 15:30:22', 42.00), 
('T48', 'P21', 'F33', 'N17', 'S9', 'Z4', 'C6', '2023-06-13 09:20:00', 35.00), 
('T49', 'P6', 'F6', 'N3', 'S2', 'Z4', 'C4', '2025-12-14 11:45:15', 29.99), 
('T50', 'P4', 'F4', 'N2', 'S1', 'Z6', 'C5', '2023-06-15 14:10:30', 19.90);

