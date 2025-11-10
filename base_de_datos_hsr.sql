CREATE TABLE usuario (
    nombre_de_usuario VARCHAR(50) PRIMARY KEY, 
    nombre VARCHAR(50) NOT NULL,              
    mail VARCHAR(100) UNIQUE NOT NULL         
);

CREATE TABLE review (
    id_review INT PRIMARY KEY AUTO_INCREMENT, 
    reseña VARCHAR(300),                    
    puntuacion TINYINT CHECK (puntuacion >= 1 AND puntuacion <= 5), 
    nombre_de_usuario VARCHAR(50) NOT NULL,  
    FOREIGN KEY (nombre_de_usuario) REFERENCES usuario(nombre_de_usuario)
);

CREATE TABLE personaje (
    id_personaje INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    año INT                                 
);

CREATE TABLE review_personaje (
    id_review INT NOT NULL,
    id_personaje INT NOT NULL,
    PRIMARY KEY (id_review, id_personaje),     
    FOREIGN KEY (id_review) REFERENCES review(id_review),
    FOREIGN KEY (id_personaje) REFERENCES personaje(id_personaje)
);
