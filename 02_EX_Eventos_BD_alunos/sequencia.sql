-- Resolução

-- Implementação SQL

-- 1. Criação do Banco de Dados

-- Criação do banco de dados
CREATE DATABASE eventos_db;

-- Seleciona o banco de dados
USE organizacaodeeventos;

-- 2. Criação das Tabelas

-- Tabela de palestrantes
CREATE TABLE palestrantes (
	id INT NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL ,
    especialidade VARCHAR(100),
    email VARCHAR(100) NOT NULL
);
-- Tabela de eventos
CREATE TABLE eventos (
	id INT NOT NULL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL ,
    data_evento DATE NOT NULL ,
    `local` VARCHAR(200) NOT NULL,
    capacidade INT NOT NULL,
    palestrantes_id INT
);


-- Tabela de inscrições
CREATE TABLE inscricoes (
	id INT NOT NULL PRIMARY KEY,
    nome_participante VARCHAR(100) NOT NULL ,
    email VARCHAR(100) NOT NULL ,
    data_inscricao TIMESTAMP NOT NULL,
    presente TINYINT
);

-- 2.5 Relacionamentos

-- Relacionamento entre palestrantes e eventos (muitos para muitos)
ALTER TABLE eventos
ADD CONSTRAINT fk_eventos_palestrantes
FOREIGN KEY (palestrantes_id) REFERENCES palestrantes(id);

-- Relacionamento entre eventos e inscrições (um para muitos)
ALTER TABLE inscricoes
ADD CONSTRAINT fk_inscricoes_eventos
FOREIGN KEY (evento_id) REFERENCES eventos(id);

-- 3. Inserção de Dados Iniciais

-- Inserir palestrantes
6ª digitação aqui


-- Inserir eventos
7ª digitação aqui


-- Inserir algumas inscrições
8ª digitação aqui


-----------------------------------------------------
INSERT INTO palestrantes (nome, especialidade, email)
VALUES ('Maria Silva','Especialista em Inteligência Artificial','maria@exemplo.com');

INSERT INTO palestrantes (nome, especialidade, email)
VALUES ('João','Especialista em Marketing Digital','joão@exemplo.com');

INSERT INTO eventos (titulo, data_evento, `local`, capacidade, palestrante_id)
VALUES ('Workship de IA','15/11/2023','Auditório Principal', '100 pessoas', 'Maria Silva');

INSERT INTO eventos (titulo, data_evento, `local`, capacidade, palestrante_id)
VALUES ('Conferência de Marketing','10/12/2023','Sala de Convenções', '200 pessoas', 'João Santos');
-----------------------------------------------------