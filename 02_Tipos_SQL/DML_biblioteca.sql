-- Operações CRUD

-- CREATE (C) - INSERT

-- Inserção de dados nas tabelas:

-- Inserindo categorias

INSERT INTO categorias (nome, descricao)
VALUES ('Romance', 'Narrativas centradas em relações amorosas');

INSERT INTO categorias (nome, descricao)
VALUES ('Fantasia', 'Histórias ambientadas em mundos imaginários com magia, criaturas míticas e aventuras épicas.');

INSERT INTO categorias (nome, descricao)
VALUES ('Mistério / Suspense', 'Narrativas que envolvem enigmas, crimes ou situações de tensão que prendem o leitor');

INSERT INTO categorias (nome, descricao)
VALUES ('História', 'Obras que analisam e relatam eventos, sociedades e transformações do passado humano');

INSERT INTO categorias (nome, descricao)
VALUES ('Biografia / Autobiografia', 'Relatos da vida de pessoas reais, escritos por elas mesmas ou por terceiros');

INSERT INTO categorias (nome, descricao)
VALUES ('Terror / Horror', 'Livros que exploram o medo, o sobrenatural ou situações perturbadoras para causar impacto');

-- Inserindo livros
INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Fundação', '9788576572664', '1951', '1');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Orgulho e Preconceito', '9788544001820', '1813', '2');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('O Senhor dos Anéis: A Sociedade do Anel', '9788533613379', '1954', '2');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Harry Potter e a Pedra Filosofal', '9788532530783', '1997', '2');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('O Silêncio dos Inocentes', '9788532511973', '1988', '3');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('O Código Da Vinci', '9788575421132', '2003', '3');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Sapiens: Uma Breve História da Humanidade', '9788535925692', '2011', '4');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Armas, Germes e Aço', '9788537813645', '1997', '4');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Minha História (Michelle Obama)', '9788535931488', '2018', '5');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Diário de Anne Frank', '9788572326973', '1947', '5');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('t: A Coisa', '9788532530782', '1986', '6');

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('O Exorcista', '9788573025646', '1971', '6');

-- READ (R) - SELECT
SELECT * FROM livros
WHERE ano > 1900;

-- Consultas ao banco de dados:

-- Selecionar todos os livros
SELECT * FROM livros;

-- Selecionar livros com informações de categoria
SELECT titulo, isbn FROM livros;

SELECT * FROM livros 
WHERE ano >= 1950
ORDER BY ano DESC;
-- ORDER BY ano;

SELECT id AS codigo, titulo AS livro, ano AS lançamento FROM livros;

SELECT categorias.nome, livros.titulo
FROM livros, categorias
WHERE categorias.id = livros.categoria_id;

SELECT C.nome, L.titulo
FROM livros AS L, categorias AS C
WHERE C.id = L.categoria_id;

SELECT C.nome, L.titulo, L.ano
FROM livros AS L
JOIN categorias AS C
ON C.id = L.categoria_id
WHERE L.ano >= 1950;

-- UPDATE (U)
UPDATE livros
SET ano = 1952
WHERE id = 1;

-- Atualização de registros:

-- Atualizando o ano de um livro

-- DELETE (D)

-- Exclusão de registros:

-- Removendo um livro específico
DELETE FROM livros
WHERE id = 1;

-- outros


UPDATE categorias
SET nome = 'Filosofia', descricao = 'Livros que exploram questões existenciais, éticas, lógicas e reflexões sobre a vida e o conhecimento'
WHERE id = 3;