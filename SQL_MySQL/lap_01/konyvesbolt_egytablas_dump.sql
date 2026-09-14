-- MySQL dump (egytáblás gyakorlóadatbázis)

CREATE DATABASE IF NOT EXISTS konyvesbolt;
USE konyvesbolt;

DROP TABLE IF EXISTS konyvek;

CREATE TABLE konyvek (
    id INT PRIMARY KEY,
    cim VARCHAR(255) NOT NULL,
    szerzo VARCHAR(255) NOT NULL,
    ar INT NOT NULL,
    ev INT NOT NULL
);

INSERT INTO konyvek (id, cim, szerzo, ar, ev) VALUES
(1, 'SQL alapok', 'Kovács Anna', 4500, 2022),
(2, 'MySQL kezdőknek', 'Nagy Béla', 5200, 2023),
(3, 'Python programozás', 'Kiss Éva', 6100, 2021),
(4, 'JavaScript haladóknak', 'Tóth Péter', 6900, 2024),
(5, 'C# lépésről lépésre', 'Farkas Gábor', 5800, 2020),
(6, 'Django gyakorlatban', 'Varga Júlia', 7300, 2024),
(7, 'React alapok', 'Horváth Ádám', 6400, 2023),
(8, 'Adatbázis-tervezés', 'Szabó Katalin', 5600, 2019),
(9, 'Algoritmusok', 'Molnár Zoltán', 8100, 2018),
(10, 'Webfejlesztés', 'Papp András', 6700, 2025);
