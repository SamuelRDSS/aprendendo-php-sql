CREATE TABLE autores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    nacionalidade VARCHAR(50)
);

CREATE TABLE livros (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(200),
    autor_id INT,
    ano INT,
    FOREIGN KEY (autor_id) REFERENCES autores(id)
);

INSERT INTO autores (nome, nacionalidade) VALUES ('Machado de Assis', 'Brasileiro');
INSERT INTO autores (nome, nacionalidade) VALUES ('J.K. Rowling', 'Britânica');
INSERT INTO autores (nome, nacionalidade) VALUES ('George Orwell', 'Britânico');
INSERT INTO autores (nome, nacionalidade) VALUES ('Gabriel García Márquez', 'Colombiano');
INSERT INTO autores (nome, nacionalidade) VALUES ('Jane Austen', 'Britânica');
INSERT INTO autores (nome, nacionalidade) VALUES ('F. Scott Fitzgerald', 'Americano');
INSERT INTO autores (nome, nacionalidade) VALUES ('Harper Lee', 'Americana');
INSERT INTO autores (nome, nacionalidade) VALUES ('Stephen King', 'Americano');
INSERT INTO autores (nome, nacionalidade) VALUES ('Agatha Christie', 'Britânica');
INSERT INTO autores (nome, nacionalidade) VALUES ('Herman Melville', 'Americano');

INSERT INTO livros (titulo, autor_id, ano) VALUES ('Dom Casmurro', 1, 1899);
INSERT INTO livros (titulo, autor_id, ano) VALUES ('Harry Potter e a Pedra Filosofal', 2, 1997);
INSERT INTO livros (titulo, autor_id, ano) VALUES ('1984', 3, 1949);
INSERT INTO livros (titulo, autor_id, ano) VALUES ('Cem Anos de Solidão', 4, 1967);
INSERT INTO livros (titulo, autor_id, ano) VALUES ('Orgulho e Preconceito', 5, 1813);
INSERT INTO livros (titulo, autor_id, ano) VALUES ('O Grande Gatsby', 6, 1925);
INSERT INTO livros (titulo, autor_id, ano) VALUES ('O Sol é Para Todos', 7, 1960);
INSERT INTO livros (titulo, autor_id, ano) VALUES ('O Iluminado', 8, 1977);
INSERT INTO livros (titulo, autor_id, ano) VALUES ('Assassinato no Expresso do Oriente', 9, 1934);
INSERT INTO livros (titulo, autor_id, ano) VALUES ('Moby Dick', 10, 1851);
