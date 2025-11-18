CREATE TABLE usuario (
    nombre_de_usuario VARCHAR(50) PRIMARY KEY, -- El tipo de dato para la clave primaria debe estar especificado--
    nombre VARCHAR(50) NOT NULL,              -- Se añade NOT NULL para asegurar que haya un nombre--
    mail VARCHAR(100) UNIQUE NOT NULL          -- Se aumenta el tamaño de mail, se añade UNIQUE y NOT NULL--
);

CREATE TABLE review (
    id_review INT PRIMARY KEY AUTO_INCREMENT, -- Se añade AUTO_INCREMENT para que la clave primaria se genere automáticamente--
    reseña VARCHAR(300),                      -- Se aumenta el tamaño para permitir reseñas más largas--
    puntuacion TINYINT CHECK (puntuacion >= 1 AND puntuacion <= 5), -- Se usa TINYINT (1 byte) y una restricción CHECK para la puntuación (ej. de 1 a 5)--
    nombre_de_usuario VARCHAR(50) NOT NULL,   -- Debe tener el mismo tipo de dato que la columna referenciada--
    FOREIGN KEY (nombre_de_usuario) REFERENCES usuario(nombre_de_usuario)
);


CREATE TABLE personaje (
    id_personaje INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);


-- Tabla de relación M:N (muchos a muchos) entre review y personaje --
CREATE TABLE review_personaje (
    id_review INT NOT NULL,
    id_personaje INT NOT NULL,
    PRIMARY KEY (id_review, id_personaje),     -- Clave primaria compuesta para asegurar unicidad--
    FOREIGN KEY (id_review) REFERENCES review(id_review),
    FOREIGN KEY (id_personaje) REFERENCES personaje(id_personaje)
);

INSERT INTO personaje(nombre) VALUES ('Aglaea');
INSERT INTO personaje(nombre) VALUES ('Boothil');
INSERT INTO personaje(nombre) VALUES ('Argenti');
INSERT INTO personaje(nombre) VALUES ('Hyacine');
INSERT INTO personaje(nombre) VALUES ('Anaxa');
INSERT INTO personaje(nombre) VALUES ('Castorice');
INSERT INTO personaje(nombre) VALUES ('Tribbie');
INSERT INTO personaje(nombre) VALUES ('Ratio');
INSERT INTO personaje(nombre) VALUES ('Mydei');
INSERT INTO personaje(nombre) VALUES ('Sunday');

