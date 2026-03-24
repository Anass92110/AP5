-- =========================================
-- Table type_materiel
-- =========================================
CREATE TABLE type_equipement (
                                            id INT AUTO_INCREMENT PRIMARY KEY,
                                            libelle VARCHAR(50) NOT FULL
);

-- =========================================
-- Table equipement
-- =========================================
CREATE TABLE equipement (
                                            id INT AUTO_INCREMENT PRIMARY KEY,
                                            nom VARCHAR(100) NOT NULL,
                                            annee YEAR,
                                            details TEXT,
                                            type_id INT NOT NULL,
                                            parent_id INT DEFAULT NULL,
                                            FOREIGN KEY (type_id) REFERENCES type_equipement(id),
                                            FOREIGN KEY (parent_id) REFERENCES equipement(id) ON DELETE SET NULL
 );

-- =========================================
-- Table equipement
-- =========================================
CREATE TABLE utilisateur (
                                            id INT AUTO_INCREMENT PRIMARY KEY,
                                            login VARCHAR(50) NOT NULL UNIQUE,
                                            mot_de_passe VARCHAR(255) NOT NULL
);

-- =========================================
--Inseration
-- =========================================
