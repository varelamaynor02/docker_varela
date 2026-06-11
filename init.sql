CREATE TABLE IF NOT EXISTS mensajes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    texto VARCHAR(100)
);


CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    email VARCHAR(100)
);

INSERT INTO mensajes (texto) VALUES ('¡Hola! La base de datos se configuró sola.');
INSERT INTO mensajes (texto) VALUES ('El Nivel 1 está funcionando perfectamente.');
INSERT IGNORE INTO usuarios (nombre, email) VALUES ('alumno1', 'alumno1@lab.com');
