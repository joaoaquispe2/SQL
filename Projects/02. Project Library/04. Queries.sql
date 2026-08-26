SELECT * FROM members;
SELECT * FROM employees;
SELECT * FROM issued_status;
SELECT * FROM branch;
SELECT * FROM books;
SELECT * FROM return_status;

-- Todos los libros de una categoría específica

SELECT isbn, book_title, category FROM books
WHERE category = 'Fantasy';

-- Ingreso total por préstamos por categoría

SELECT category, sum(rental_price) AS total_income, count(*) AS total_issued
FROM issued_status AS ist
INNER JOIN books AS b ON ist.issued_book_isbn = b.isbn
GROUP BY category
ORDER BY total_income DESC;

-- Lista de miembros registrados en los últimos 3 años

SELECT * FROM members
WHERE extract(year from reg_date) > (extract(year from now()) - 3)

-- Lista de empleados con sus managers y detalles de manager

SELECT e1.emp_id, e1.emp_name, b.manager_id, e2.emp_name AS manager_name, 
	b.branch_address, b.contact_no
FROM employees AS e1
INNER JOIN branch AS b ON e1.branch_id = b.branch_id
INNER JOIN employees AS e2 ON b.manager_id = e2.emp_id;

-- Tabla de libros con precio de renta superior a 7

SELECT * FROM books
WHERE rental_price > 7
ORDER BY rental_price;

-- Lista de libros que no han sido devueltos aún

SELECT b.* FROM issued_status AS ist
INNER JOIN books AS b on ist.issued_book_isbn = b.isbn
LEFT JOIN return_status AS rst ON ist.issued_id = rst.issued_id
WHERE rst.return_id IS NULL;