USE library_system;
START TRANSACTION;

DROP TABLE IF EXISTS university, department, library, library_books, course_books;

CREATE TABLE course_books (
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
course_subject VARCHAR(20),
book_title VARCHAR(100) NOT NULL,
book_description TEXT NOT NULL
);

CREATE TABLE library_books(
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
genre VARCHAR(20),
book_title VARCHAR(100) NOT NULL,
book_author VARCHAR(100) NOT NULL,
book_description TEXT NOT NULL
);

CREATE TABLE library(
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
is_available BOOLEAN NOT NULL DEFAULT 0,
library_book_id INT NOT NULL REFERENCES library_books(id),
course_book_id INT NOT NULL REFERENCES course_books(id)
);

CREATE TABLE department(
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(50) NOT NULL,
department_chair VARCHAR(20)
);

CREATE TABLE university(
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
university_name VARCHAR(50) NOT NULL,
library_book_id INT NOT NULL REFERENCES library_books(id),
course_books_id INT NOT NULL REFERENCES course_books(id),
department_name_id INT NOT NULL REFERENCES department_name(id)
);


INSERT INTO university (university_name) VALUES ('University Named Desire');
INSERT INTO department (department_name, department_chair) VALUES ('History', 'Jacob');
INSERT INTO department (department_name, department_chair) VALUES ('Equine Studies', 'nIcK');

INSERT INTO library_books (genre, book_title, book_author, book_description) VALUES ('SF', 'Neuromancer', 'This is peak 80s Scifi content');



INSERT INTO course_books (course_subject, book_title, book_description) VALUES ('development studies', 'The Great Transformation', 'Heterodox economic history that puts neoclassical orthodoxy in the trashbin of history where it belongs');




ROLLBACK;


















