-- CRUD Operations

-- Insertar un nuevo libro

INSERT INTO books(isbn, book_title, category, rental_price, status, author, publisher)
VALUES('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 
	'Harper Lee', 'J.B. Lippincott & Co.')

-- Actualizar dirección de un miembro

UPDATE members SET address = '348 Walnut St'
WHERE member_id = 'C107';

-- Eliminar un registro de la tabla de préstamos

DELETE FROM issued_status 
WHERE issued_id = 'IS121';

-- Registro de todos los préstamos de libros por empelado 'E101'

SELECT * FROM issued_status
WHERE issued_emp_id = 'E101';

-- Lista de empleados que han realizado más de un préstamos

SELECT issued_emp_id, count(*) AS issues_count FROM issued_status
GROUP BY issued_emp_id
HAVING count(*) > 1
ORDER BY issues_count;