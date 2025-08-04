--create the table:

CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    year_published INT,
    isAvailable BOOLEAN,
    price DECIMAL(10, 2),
    publication VARCHAR(255)
);

--Insert data:

INSERT INTO books (title, author, year_published, isAvailable, price, publication) VALUES
('1984', 'George Orwell', 1949, TRUE, 450.00, 'Secker & Warburg'),
('To Kill a Mockingbird', 'Harper Lee', 1960, TRUE, 399.99, 'J.B. Lippincott & Co.'),
('The Great Gatsby', 'F. Scott Fitzgerald', 1925, FALSE, 620.00, 'Charles Scribner''s Sons'),
('Brave New World', 'Aldous Huxley', 1932, TRUE, 589.00, 'Chatto & Windus'),
('The Silent Patient', 'Alex Michaelides', 2019, FALSE, 799.00, 'Celadon Books'),
('Sapiens', 'Yuval Noah Harari', 2011, TRUE, 499.00, 'Harvill Secker'),
('Atomic Habits', 'James Clear', 2018, TRUE, 699.00, 'Avery Publishing'),
('Educated', 'Tara Westover', 2018, TRUE, 579.50, 'Random House'),
('The Alchemist', 'Paulo Coelho', 1988, FALSE, 349.00, 'HarperOne'),
('The Midnight Library', 'Matt Haig', 2020, TRUE, 675.00, 'Canongate Books'),
('The Power of Habit', 'Charles Duhigg', 2012, TRUE, 550.00, 'Random House'),
('Thinking, Fast and Slow', 'Daniel Kahneman', 2011, TRUE, 800.00, 'Farrar, Straus and Giroux'),
('Dune', 'Frank Herbert', 1965, FALSE, 850.00, 'Chilton Books'),
('Pride and Prejudice', 'Jane Austen', 1813, TRUE, 300.00, 'T. Egerton'),
('Normal People', 'Sally Rooney', 2018, TRUE, 610.00, 'Faber & Faber');

SELECT * FROM books;

--Select all books published after 2000:

SELECT * FROM books
WHERE year_published > 2000;

--Select books with a price less than 599.00, ordered by price in descending order:

SELECT * FROM books
WHERE price < 599.00
ORDER BY price DESC;

--Select the top 3 most expensive books:

SELECT * FROM books
ORDER BY price DESC
LIMIT 3;

--Select 2 books, skipping the first 2, ordered by year_published in descending order:

SELECT * FROM books
ORDER BY year_published DESC
OFFSET 2 LIMIT 2;

--Select all books of the publication “XYZ” ordered alphabetically by title:

SELECT * FROM books
WHERE publication = 'Random House'
ORDER BY title ASC;

