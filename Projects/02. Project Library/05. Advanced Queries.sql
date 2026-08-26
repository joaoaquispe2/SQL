
SELECT * FROM issued_status;
SELECT * FROM return_status;
SELECT * FROM books;
SELECT * FROM members;

-- Miembros con libros atrasados

SELECT m.member_id, m.member_name, ist.issued_book_name, ist.issued_date, 
'2024-05-01'::date - issued_date - 30 AS over_dues_days 
FROM issued_status AS ist
INNER JOIN members AS m on ist.issued_member_id = m.member_id
LEFT JOIN return_status AS rst ON ist.issued_id = rst.issued_id
WHERE rst.return_id IS NULL AND extract(month from issued_date) < 4
ORDER BY issued_date;

-- Actualizar estado de libro cuando se ingrese en la tabla de retornos

CREATE FUNCTION update_state() RETURNS TRIGGER AS
$$
BEGIN
	UPDATE books SET status = 'yes'
	WHERE isbn = NEW.return_book_isbn;

	RETURN NEW;
END
$$
LANGUAGE plpgsql;

CREATE TRIGGER trg_update_book_state
AFTER INSERT ON return_status
FOR EACH ROW
EXECUTE FUNCTION update_state();

UPDATE books SET status = 'no'
WHERE isbn = '978-0-330-25864-8'

INSERT INTO return_status(return_id, issued_id, return_book_name, return_date, 
	return_book_isbn)
VALUES ('RS119', 'IS106', 'Animal Farm', '2024-05-10','978-0-330-25864-8');

/*
Reporte por sucursales, mostrando número de libros prestados, devueltos y total 
de ingresos generados por préstamos de libros
*/

SELECT e.branch_id, count(ist.issued_id) AS total_issues, 
	count(rst.return_id) AS total_returns, sum(rental_price) AS total_income
FROM issued_status AS ist
INNER JOIN employees AS e ON ist.issued_emp_id = e.emp_id
INNER JOIN books AS b ON ist.issued_book_isbn = b.isbn
LEFT JOIN return_status AS rst ON ist.issued_id = rst.issued_id
GROUP BY e.branch_id
ORDER BY total_income DESC;

-- Empleados con mayor cantidad de libros prestados

SELECT e.emp_id, e.emp_name, e.branch_id, count(*) AS total_issues FROM employees AS e
INNER JOIN issued_status AS ist ON ist.issued_emp_id = e.emp_id
GROUP BY e.emp_id
ORDER BY total_issues DESC
LIMIT 5;

-- Cambiar estado de libro cuando se preste y rechazar préstamo si no está activo

CREATE FUNCTION issued_book() RETURNS TRIGGER AS
$$
DECLARE
	b_status VARCHAR(10);

BEGIN
	SELECT status INTO b_status FROM books
	WHERE isbn = NEW.issued_book_isbn;

	IF b_status = 'yes' THEN
		UPDATE books SET status = 'no'
		WHERE isbn = NEW.issued_book_isbn;
	
		RETURN NEW;
	ELSE
		RAISE NOTICE 'Sorry to inform you the book is unavailable now';
	END IF;
END
$$
LANGUAGE plpgsql;

CREATE TRIGGER trg_check_book_avaliability
BEFORE INSERT ON issued_status
FOR EACH ROW
EXECUTE FUNCTION issued_book();

INSERT INTO issued_status(issued_id, issued_member_id, issued_book_name, issued_date,
	issued_book_isbn, issued_emp_id)
VALUES ('IS141', 'C107', 'The Catcher in the Rye', '2024-05-10','978-0-553-29698-2', 
	'E106');

INSERT INTO issued_status(issued_id, issued_member_id, issued_book_name, issued_date,
	issued_book_isbn, issued_emp_id)
VALUES ('IS142', 'C107', 'Sapiens: A Brief History of Humankind', '2024-05-10',
	'978-0-307-58837-1', 'E106');