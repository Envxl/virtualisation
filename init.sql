CREATE DATABASE IF NOT EXISTS `myrames-prod-db`;
USE `myrames-prod-db`;

CREATE TABLE IF NOT EXISTS Voie (
    num_voie INT(11) NOT NULL PRIMARY KEY,
    interdite TINYINT(1) NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS Rame (
    num_serie VARCHAR(12) NOT NULL PRIMARY KEY,
    type_rame VARCHAR(50) NOT NULL,
    voie INT(11) UNIQUE,
    conducteur_entrant VARCHAR(50) NOT NULL,
    CONSTRAINT fk_voie FOREIGN KEY (voie) REFERENCES Voie(num_voie)
);

CREATE TABLE IF NOT EXISTS Tache (
    num_serie_rame VARCHAR(12) NOT NULL,
    num_tache INT(11) NOT NULL,
    tache TEXT NOT NULL,
    PRIMARY KEY (num_serie_rame, num_tache),
    CONSTRAINT fk_rame FOREIGN KEY (num_serie_rame) REFERENCES Rame(num_serie) ON DELETE CASCADE
);