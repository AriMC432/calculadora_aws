-- ==============================
-- CREAR BASE DE DATOS
-- ==============================
CREATE DATABASE IF NOT EXISTS BD_IAAWS;
USE BD_IAAWS;

-- ==============================
-- TABLA PARA LAS OPERACIONES
-- ==============================
CREATE TABLE IF NOT EXISTS OPERACIONES (
  OPE_ID INT AUTO_INCREMENT PRIMARY KEY,
  OPE_IP_CLIENTE VARCHAR(45) NOT NULL,
  OPE_OPERACION VARCHAR(255) NOT NULL,
  OPE_RESULTADO VARCHAR(100) NOT NULL,
  OPE_FECHA_HORA DATETIME NOT NULL
);

-- ==============================
-- STORED PROCEDURE DE INSERCIÓN
-- ==============================
DELIMITER //
CREATE PROCEDURE spInsOperacion(
  IN p_ip_cliente   VARCHAR(45),
  IN p_operacion    VARCHAR(255),
  IN p_resultado    VARCHAR(100)
)
BEGIN
  INSERT INTO OPERACIONES (OPE_IP_CLIENTE, OPE_OPERACION, OPE_RESULTADO, OPE_FECHA_HORA)
  VALUES (p_ip_cliente, p_operacion, p_resultado, NOW());

  -- devolver el id del registro insertado
  SELECT LAST_INSERT_ID() AS id_registro;
END //
DELIMITER ;





USE BD_IAAWS;

CALL spInsOperacion('1.1.1.1', '5+3*2', '11');
CALL spInsOperacion('95.153.32.34', '89+8-7', '90');


SELECT * FROM OPERACIONES; 
SELECT * FROM OPERACIONES ORDER BY OPE_ID DESC;
