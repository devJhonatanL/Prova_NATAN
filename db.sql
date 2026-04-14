
-- BANCO DE DADOS

CREATE DATABASE escola;
USE escola;

-- TABELAS INDEPENDENTES

CREATE TABLE CURSOS (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nome_curso VARCHAR(100) NOT NULL,
    vagas INT DEFAULT 30,
    CONSTRAINT chk_vagas CHECK (vagas >= 0)
);

CREATE TABLE DISCIPLINA (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nomeDisciplina VARCHAR(50) NOT NULL
);


-- TABELA ORIGINAL DE ALUNOS 

CREATE TABLE ALUNOS_ORIGINAL (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    cpf VARCHAR(11) UNIQUE NOT NULL,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    data_nascimento DATE,
    sexo CHAR(1) NOT NULL,
    campus VARCHAR(30) NOT NULL
);

-- Inserindo os 50 alunos  -  Goianésia e Anápolis
INSERT INTO ALUNOS_ORIGINAL (cpf, nome, email, data_nascimento, sexo, campus) VALUES
('94857361029', 'Juliana Lima', 'juliana@email.com', '1998-07-22', 'F', 'Goianesia'),
('10293847561', 'Rafael Gomes', 'rafael@email.com', '2000-11-05', 'M', 'Anapolis'),
('56473829102', 'Amanda Rocha', 'amanda@email.com', '2002-02-18', 'F', 'Goianesia'),
('91827364501', 'Felipe Pereira', 'felipe@email.com', '1999-09-30', 'M', 'Anapolis'),
('12093847562', 'Camila Mendes', 'camila@email.com', '2003-04-14', 'F', 'Goianesia'),
('83746501928', 'Bruno Ferreira', 'bruno@email.com', '1997-12-01', 'M', 'Anapolis'),
('47586920134', 'Letícia Ribeiro', 'leticia@email.com', '2001-06-25', 'F', 'Goianesia'),
('29384756102', 'Thiago Martins', 'thiago@email.com', '1998-03-08', 'M', 'Anapolis'),
('65748392019', 'Jéssica Carvalho', 'jessica@email.com', '2000-08-19', 'F', 'Goianesia'),
('38475610293', 'Gabriel Barbosa', 'gabriel@email.com', '2002-10-11', 'M', 'Anapolis'),
('74839201564', 'Fernanda Castro', 'fernanda@email.com', '1999-01-28', 'F', 'Goianesia'),
('47561029384', 'Rodrigo Melo', 'rodrigo@email.com', '2001-05-03', 'M', 'Anapolis'),
('83920174653', 'Patrícia Alves', 'patricia@email.com', '1997-09-15', 'F', 'Goianesia'),
('56102938475', 'Matheus Cardoso', 'matheus@email.com', '2000-02-20', 'M', 'Anapolis'),
('92018374652', 'Beatriz Dias', 'beatriz@email.com', '2003-07-09', 'F', 'Goianesia'),
('10293847563', 'Gustavo Monteiro', 'gustavo@email.com', '1998-11-30', 'M', 'Anapolis'),
('84756102938', 'Natália Correia', 'natalia@email.com', '2002-04-06', 'F', 'Goianesia'),
('29384756104', 'Lucas Teixeira', 'lucas@email.com', '1999-08-12', 'M', 'Anapolis'),
('75610293847', 'Mariana Cavalcante', 'mariana@email.com', '2001-12-25', 'F', 'Goianesia'),
('38475610295', 'Leonardo Vieira', 'leonardo@email.com', '1997-03-17', 'M', 'Anapolis'),
('61029384756', 'Bruna Farias', 'bruna@email.com', '2000-06-29', 'F', 'Goianesia'),
('47561029386', 'Diego Moraes', 'diego@email.com', '2003-01-08', 'M', 'Anapolis'),
('10293847567', 'Larissa Nunes', 'larissa@email.com', '1998-05-22', 'F', 'Goianesia'),
('56102938478', 'Vitor Souza', 'vitor@email.com', '2002-09-14', 'M', 'Anapolis'),
('93847561029', 'Renata Moura', 'renata@email.com', '1999-10-02', 'F', 'Goianesia'),
('29384756108', 'Eduardo Batista', 'eduardo@email.com', '2001-07-11', 'M', 'Anapolis'),
('84756102939', 'Tatiana Freitas', 'tatiana@email.com', '1997-04-26', 'F', 'Goianesia'),
('38475610290', 'Henrique Barros', 'henrique@email.com', '2000-12-07', 'M', 'Anapolis'),
('75610293840', 'Vanessa Machado', 'vanessa@email.com', '2003-02-19', 'F', 'Goianesia'),
('47561029381', 'Marcelo Borges', 'marcelo@email.com', '1998-08-04', 'M', 'Anapolis'),
('10293847569', 'Carolina Pires', 'carolina@email.com', '2002-05-31', 'F', 'Goianesia'),
('56102938473', 'Leandro Diniz', 'leandro@email.com', '1999-11-16', 'M', 'Anapolis'),
('93847561024', 'Aline Peixoto', 'aline@email.com', '2001-03-28', 'F', 'Goianesia'),
('29384756105', 'Daniel Viana', 'daniel@email.com', '1997-06-13', 'M', 'Anapolis'),
('84756102936', 'Priscila Marques', 'priscila@email.com', '2000-09-24', 'F', 'Goianesia'),
('38475610297', 'Guilherme Aragão', 'guilherme@email.com', '2003-08-07', 'M', 'Anapolis'),
('75610293848', 'Daniela Neves', 'daniela@email.com', '1998-01-20', 'F', 'Goianesia'),
('47561029389', 'Alexandre Nogueira', 'alexandre@email.com', '2002-12-03', 'M', 'Anapolis'),
('10293847560', 'Bianca Assis', 'bianca@email.com', '1999-04-15', 'F', 'Goianesia'),
('56102938471', 'Ricardo Leite', 'ricardo@email.com', '2001-10-27', 'M', 'Anapolis'),
('93847561022', 'Paula Guedes', 'paula@email.com', '1997-02-09', 'F', 'Goianesia'),
('29384756103', 'Fernando Lemos', 'fernando@email.com', '2000-07-21', 'M', 'Anapolis'),
('84756102934', 'Gabriela Rezende', 'gabriela@email.com', '2003-05-04', 'F', 'Goianesia'),
('38475610288', 'Samuel Pacheco', 'samuel@email.com', '1998-09-18', 'M', 'Anapolis'),
('75610293846', 'Raquel Cordeiro', 'raquel@email.com', '2002-01-30', 'F', 'Goianesia'),
('47561029387', 'André Varela', 'andre@email.com', '1999-06-11', 'M', 'Anapolis'),
('10293847568', 'Luana Franco', 'luana@email.com', '2001-08-23', 'F', 'Goianesia'),
('56102938474', 'Roberto Dantas', 'roberto@email.com', '1997-11-06', 'M', 'Anapolis'),
('93847561020', 'Isadora Maia', 'isadora@email.com', '2000-03-19', 'F', 'Goianesia'),
('99999999999', 'Vinícius Rocha', 'vinicius@email.com', '2001-10-10', 'M', 'Anapolis');


-- FRAGMENTAÇÃO HORIZONTAL POR CAMPUS


-- Criando o fragmento de Goianésia
CREATE TABLE ALUNOS_GOIANESIA AS
SELECT * FROM ALUNOS_ORIGINAL WHERE campus = 'Goianesia';


ALTER TABLE ALUNOS_GOIANESIA 
    ADD PRIMARY KEY (id_aluno),
    MODIFY id_aluno INT AUTO_INCREMENT,
    ADD UNIQUE (cpf),
    ADD UNIQUE (email),
    ADD CONSTRAINT chk_campus_goi CHECK (campus = 'Goianesia');

-- Criando o fragmento de Anápolis
CREATE TABLE ALUNOS_ANAPOLIS AS
SELECT * FROM ALUNOS_ORIGINAL WHERE campus = 'Anapolis';


ALTER TABLE ALUNOS_ANAPOLIS 
    ADD PRIMARY KEY (id_aluno),
    MODIFY id_aluno INT AUTO_INCREMENT,
    ADD UNIQUE (cpf),
    ADD UNIQUE (email),
    ADD CONSTRAINT chk_campus_ana CHECK (campus = 'Anapolis');

-- Removendo a tabela original  
DROP TABLE ALUNOS_ORIGINAL;


-- VIEW GLOBAL

CREATE VIEW ALUNOS AS
SELECT * FROM ALUNOS_GOIANESIA
UNION ALL
SELECT * FROM ALUNOS_ANAPOLIS;

-- TABELAS DEPENDENTES (Com chaves estrangeiras)

CREATE TABLE MATRICULAS (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_curso INT NOT NULL,
    UNIQUE(id_aluno, id_curso),
    data_matricula DATE NOT NULL,
    semestre VARCHAR(6) NOT NULL,
    

    FOREIGN KEY (id_curso) REFERENCES CURSOS(id_curso)
);

CREATE TABLE CURSO_DISCIPLINA (
    id_curso_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    id_disciplina INT NOT NULL,
    id_curso INT NOT NULL,
    UNIQUE (id_disciplina, id_curso),
    FOREIGN KEY (id_disciplina) REFERENCES DISCIPLINA(id_disciplina),
    FOREIGN KEY (id_curso) REFERENCES CURSOS(id_curso)
);

-- INSERÇÃO DE DADOS (Cursos, Disciplinas, Matrículas)

INSERT INTO CURSOS (nome_curso, vagas) VALUES
('CC', 30),
('Sistemas de Informação', 40),
('Engenharia de Software', 30);

INSERT INTO DISCIPLINA (nomeDisciplina) VALUES
('Banco de Dados'),
('Algoritmos e Lógica'),
('Redes de Computadores'),
('Matemática 1');

INSERT INTO CURSO_DISCIPLINA (id_disciplina, id_curso) VALUES
(1, 1), (2, 1), (4, 1), 
(1, 2), (3, 2);

INSERT INTO MATRICULAS (id_aluno, id_curso, data_matricula, semestre) VALUES
(1, 1, '2026-02-01', '2026.1'),
(2, 1, '2026-02-02', '2026.1'),
(3, 2, '2026-02-03', '2026.1'),
(4, 1, '2025-08-10', '2025.2');

-- CONSULTAS (LISTA 2 COM A ATUALIZAÇÂO DOS FRAGMENTOS)


-- Testando fragmentos diretos
SELECT * FROM ALUNOS_GOIANESIA;
SELECT * FROM ALUNOS_ANAPOLIS;

--  Nomes dos alunos do curso CC
SELECT a.nome FROM ALUNOS as a
INNER JOIN MATRICULAS m ON a.id_aluno = m.id_aluno
INNER JOIN CURSOS c ON m.id_curso = c.id_curso
WHERE c.nome_curso = 'CC' AND a.sexo = 'M';

-- Nomes das alunas do curso CC
SELECT a.nome FROM ALUNOS as a
INNER JOIN MATRICULAS as m ON a.id_aluno = m.id_aluno
INNER JOIN CURSOS as c ON m.id_curso = c.id_curso
WHERE c.nome_curso = 'CC' AND a.sexo = 'F';

-- (Nome do aluno, Nome do curso)
SELECT a.nome, c.nome_curso FROM ALUNOS as a
INNER JOIN MATRICULAS as m ON a.id_aluno = m.id_aluno
INNER JOIN CURSOS as c ON m.id_curso = c.id_curso;

-- Alunos matriculados no semestre 2026.1
SELECT a.nome FROM ALUNOS as a
INNER JOIN MATRICULAS as m ON a.id_aluno = m.id_aluno
WHERE m.semestre = '2026.1';

-- (Nome do aluno, Disc) das matrículas em 2026.1
SELECT a.nome, d.nomeDisciplina FROM ALUNOS AS a 
INNER JOIN MATRICULAS AS m ON a.id_aluno = m.id_aluno
INNER JOIN CURSO_DISCIPLINA as cd ON m.id_curso = cd.id_curso
INNER JOIN DISCIPLINA AS d ON d.id_disciplina = cd.id_disciplina
WHERE m.semestre = '2026.1';

-- USUÁRIOS E PERMISSÕES

CREATE USER 'aluno'@'localhost' IDENTIFIED BY 'senha_aluno123';
CREATE USER 'professor'@'localhost' IDENTIFIED BY 'senha_prof123';

GRANT SELECT ON escola.* TO 'aluno'@'localhost';
GRANT SELECT, UPDATE ON escola.* TO 'professor'@'localhost';

FLUSH PRIVILEGES;