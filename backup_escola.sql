/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: alunos_anapolis
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `alunos_anapolis` (
  `id_aluno` int NOT NULL AUTO_INCREMENT,
  `cpf` varchar(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `sexo` char(1) NOT NULL,
  `campus` varchar(30) NOT NULL,
  PRIMARY KEY (`id_aluno`),
  UNIQUE KEY `cpf` (`cpf`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `chk_campus_ana` CHECK ((`campus` = _utf8mb4 'Anapolis'))
) ENGINE = InnoDB AUTO_INCREMENT = 51 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: alunos_goianesia
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `alunos_goianesia` (
  `id_aluno` int NOT NULL AUTO_INCREMENT,
  `cpf` varchar(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `sexo` char(1) NOT NULL,
  `campus` varchar(30) NOT NULL,
  PRIMARY KEY (`id_aluno`),
  UNIQUE KEY `cpf` (`cpf`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `chk_campus_goi` CHECK ((`campus` = _utf8mb4 'Goianesia'))
) ENGINE = InnoDB AUTO_INCREMENT = 50 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: curso_disciplina
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `curso_disciplina` (
  `id_curso_disciplina` int NOT NULL AUTO_INCREMENT,
  `id_disciplina` int NOT NULL,
  `id_curso` int NOT NULL,
  PRIMARY KEY (`id_curso_disciplina`),
  UNIQUE KEY `id_disciplina` (`id_disciplina`, `id_curso`),
  KEY `id_curso` (`id_curso`),
  CONSTRAINT `curso_disciplina_ibfk_1` FOREIGN KEY (`id_disciplina`) REFERENCES `disciplina` (`id_disciplina`),
  CONSTRAINT `curso_disciplina_ibfk_2` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`)
) ENGINE = InnoDB AUTO_INCREMENT = 6 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: cursos
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `cursos` (
  `id_curso` int NOT NULL AUTO_INCREMENT,
  `nome_curso` varchar(100) NOT NULL,
  `vagas` int DEFAULT '30',
  PRIMARY KEY (`id_curso`),
  CONSTRAINT `chk_vagas` CHECK ((`vagas` >= 0))
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: disciplina
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `disciplina` (
  `id_disciplina` int NOT NULL AUTO_INCREMENT,
  `nomeDisciplina` varchar(50) NOT NULL,
  PRIMARY KEY (`id_disciplina`)
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: matriculas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `matriculas` (
  `id_matricula` int NOT NULL AUTO_INCREMENT,
  `id_aluno` int NOT NULL,
  `id_curso` int NOT NULL,
  `data_matricula` date NOT NULL,
  `semestre` varchar(6) NOT NULL,
  PRIMARY KEY (`id_matricula`),
  UNIQUE KEY `id_aluno` (`id_aluno`, `id_curso`),
  KEY `id_curso` (`id_curso`),
  CONSTRAINT `matriculas_ibfk_1` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`)
) ENGINE = InnoDB AUTO_INCREMENT = 8 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: alunos
# ------------------------------------------------------------

CREATE OR REPLACE VIEW `alunos` AS
select
  `alunos_goianesia`.`id_aluno` AS `id_aluno`,
  `alunos_goianesia`.`cpf` AS `cpf`,
  `alunos_goianesia`.`nome` AS `nome`,
  `alunos_goianesia`.`email` AS `email`,
  `alunos_goianesia`.`data_nascimento` AS `data_nascimento`,
  `alunos_goianesia`.`sexo` AS `sexo`,
  `alunos_goianesia`.`campus` AS `campus`
from
  `alunos_goianesia`
union all
select
  `alunos_anapolis`.`id_aluno` AS `id_aluno`,
  `alunos_anapolis`.`cpf` AS `cpf`,
  `alunos_anapolis`.`nome` AS `nome`,
  `alunos_anapolis`.`email` AS `email`,
  `alunos_anapolis`.`data_nascimento` AS `data_nascimento`,
  `alunos_anapolis`.`sexo` AS `sexo`,
  `alunos_anapolis`.`campus` AS `campus`
from
  `alunos_anapolis`;

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: alunos_anapolis
# ------------------------------------------------------------

INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    2,
    '10293847561',
    'Rafael Gomes',
    'rafael@email.com',
    '2000-11-05',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    4,
    '91827364501',
    'Felipe Pereira',
    'felipe@email.com',
    '1999-09-30',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    6,
    '83746501928',
    'Bruno Ferreira',
    'bruno@email.com',
    '1997-12-01',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    8,
    '29384756102',
    'Thiago Martins',
    'thiago@email.com',
    '1998-03-08',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    10,
    '38475610293',
    'Gabriel Barbosa',
    'gabriel@email.com',
    '2002-10-11',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    12,
    '47561029384',
    'Rodrigo Melo',
    'rodrigo@email.com',
    '2001-05-03',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    14,
    '56102938475',
    'Matheus Cardoso',
    'matheus@email.com',
    '2000-02-20',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    16,
    '10293847563',
    'Gustavo Monteiro',
    'gustavo@email.com',
    '1998-11-30',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    18,
    '29384756104',
    'Lucas Teixeira',
    'lucas@email.com',
    '1999-08-12',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    20,
    '38475610295',
    'Leonardo Vieira',
    'leonardo@email.com',
    '1997-03-17',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    22,
    '47561029386',
    'Diego Moraes',
    'diego@email.com',
    '2003-01-08',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    24,
    '56102938478',
    'Vitor Souza',
    'vitor@email.com',
    '2002-09-14',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    26,
    '29384756108',
    'Eduardo Batista',
    'eduardo@email.com',
    '2001-07-11',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    28,
    '38475610290',
    'Henrique Barros',
    'henrique@email.com',
    '2000-12-07',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    30,
    '47561029381',
    'Marcelo Borges',
    'marcelo@email.com',
    '1998-08-04',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    32,
    '56102938473',
    'Leandro Diniz',
    'leandro@email.com',
    '1999-11-16',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    34,
    '29384756105',
    'Daniel Viana',
    'daniel@email.com',
    '1997-06-13',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    36,
    '38475610297',
    'Guilherme Aragão',
    'guilherme@email.com',
    '2003-08-07',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    38,
    '47561029389',
    'Alexandre Nogueira',
    'alexandre@email.com',
    '2002-12-03',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    40,
    '56102938471',
    'Ricardo Leite',
    'ricardo@email.com',
    '2001-10-27',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    42,
    '29384756103',
    'Fernando Lemos',
    'fernando@email.com',
    '2000-07-21',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    44,
    '38475610288',
    'Samuel Pacheco',
    'samuel@email.com',
    '1998-09-18',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    46,
    '47561029387',
    'André Varela',
    'andre@email.com',
    '1999-06-11',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    48,
    '56102938474',
    'Roberto Dantas',
    'roberto@email.com',
    '1997-11-06',
    'M',
    'Anapolis'
  );
INSERT INTO
  `alunos_anapolis` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    50,
    '99999999999',
    'Vinícius Rocha',
    'vinicius@email.com',
    '2001-10-10',
    'M',
    'Anapolis'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: alunos_goianesia
# ------------------------------------------------------------

INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    1,
    '94857361029',
    'Juliana Lima',
    'juliana@email.com',
    '1998-07-22',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    3,
    '56473829102',
    'Amanda Rocha',
    'amanda@email.com',
    '2002-02-18',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    5,
    '12093847562',
    'Camila Mendes',
    'camila@email.com',
    '2003-04-14',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    7,
    '47586920134',
    'Letícia Ribeiro',
    'leticia@email.com',
    '2001-06-25',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    9,
    '65748392019',
    'Jéssica Carvalho',
    'jessica@email.com',
    '2000-08-19',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    11,
    '74839201564',
    'Fernanda Castro',
    'fernanda@email.com',
    '1999-01-28',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    13,
    '83920174653',
    'Patrícia Alves',
    'patricia@email.com',
    '1997-09-15',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    15,
    '92018374652',
    'Beatriz Dias',
    'beatriz@email.com',
    '2003-07-09',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    17,
    '84756102938',
    'Natália Correia',
    'natalia@email.com',
    '2002-04-06',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    19,
    '75610293847',
    'Mariana Cavalcante',
    'mariana@email.com',
    '2001-12-25',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    21,
    '61029384756',
    'Bruna Farias',
    'bruna@email.com',
    '2000-06-29',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    23,
    '10293847567',
    'Larissa Nunes',
    'larissa@email.com',
    '1998-05-22',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    25,
    '93847561029',
    'Renata Moura',
    'renata@email.com',
    '1999-10-02',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    27,
    '84756102939',
    'Tatiana Freitas',
    'tatiana@email.com',
    '1997-04-26',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    29,
    '75610293840',
    'Vanessa Machado',
    'vanessa@email.com',
    '2003-02-19',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    31,
    '10293847569',
    'Carolina Pires',
    'carolina@email.com',
    '2002-05-31',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    33,
    '93847561024',
    'Aline Peixoto',
    'aline@email.com',
    '2001-03-28',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    35,
    '84756102936',
    'Priscila Marques',
    'priscila@email.com',
    '2000-09-24',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    37,
    '75610293848',
    'Daniela Neves',
    'daniela@email.com',
    '1998-01-20',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    39,
    '10293847560',
    'Bianca Assis',
    'bianca@email.com',
    '1999-04-15',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    41,
    '93847561022',
    'Paula Guedes',
    'paula@email.com',
    '1997-02-09',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    43,
    '84756102934',
    'Gabriela Rezende',
    'gabriela@email.com',
    '2003-05-04',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    45,
    '75610293846',
    'Raquel Cordeiro',
    'raquel@email.com',
    '2002-01-30',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    47,
    '10293847568',
    'Luana Franco',
    'luana@email.com',
    '2001-08-23',
    'F',
    'Goianesia'
  );
INSERT INTO
  `alunos_goianesia` (
    `id_aluno`,
    `cpf`,
    `nome`,
    `email`,
    `data_nascimento`,
    `sexo`,
    `campus`
  )
VALUES
  (
    49,
    '93847561020',
    'Isadora Maia',
    'isadora@email.com',
    '2000-03-19',
    'F',
    'Goianesia'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: curso_disciplina
# ------------------------------------------------------------

INSERT INTO
  `curso_disciplina` (`id_curso_disciplina`, `id_disciplina`, `id_curso`)
VALUES
  (1, 1, 1);
INSERT INTO
  `curso_disciplina` (`id_curso_disciplina`, `id_disciplina`, `id_curso`)
VALUES
  (4, 1, 2);
INSERT INTO
  `curso_disciplina` (`id_curso_disciplina`, `id_disciplina`, `id_curso`)
VALUES
  (2, 2, 1);
INSERT INTO
  `curso_disciplina` (`id_curso_disciplina`, `id_disciplina`, `id_curso`)
VALUES
  (5, 3, 2);
INSERT INTO
  `curso_disciplina` (`id_curso_disciplina`, `id_disciplina`, `id_curso`)
VALUES
  (3, 4, 1);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: cursos
# ------------------------------------------------------------

INSERT INTO
  `cursos` (`id_curso`, `nome_curso`, `vagas`)
VALUES
  (1, 'CC', 29);
INSERT INTO
  `cursos` (`id_curso`, `nome_curso`, `vagas`)
VALUES
  (2, 'Sistemas de Informação', 39);
INSERT INTO
  `cursos` (`id_curso`, `nome_curso`, `vagas`)
VALUES
  (3, 'Engenharia de Software', 30);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: disciplina
# ------------------------------------------------------------

INSERT INTO
  `disciplina` (`id_disciplina`, `nomeDisciplina`)
VALUES
  (1, 'Banco de Dados');
INSERT INTO
  `disciplina` (`id_disciplina`, `nomeDisciplina`)
VALUES
  (2, 'Algoritmos e Lógica');
INSERT INTO
  `disciplina` (`id_disciplina`, `nomeDisciplina`)
VALUES
  (3, 'Redes de Computadores');
INSERT INTO
  `disciplina` (`id_disciplina`, `nomeDisciplina`)
VALUES
  (4, 'Matemática 1');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: matriculas
# ------------------------------------------------------------

INSERT INTO
  `matriculas` (
    `id_matricula`,
    `id_aluno`,
    `id_curso`,
    `data_matricula`,
    `semestre`
  )
VALUES
  (1, 1, 1, '2026-02-01', '2026.1');
INSERT INTO
  `matriculas` (
    `id_matricula`,
    `id_aluno`,
    `id_curso`,
    `data_matricula`,
    `semestre`
  )
VALUES
  (2, 2, 1, '2026-02-02', '2026.1');
INSERT INTO
  `matriculas` (
    `id_matricula`,
    `id_aluno`,
    `id_curso`,
    `data_matricula`,
    `semestre`
  )
VALUES
  (3, 3, 2, '2026-02-03', '2026.1');
INSERT INTO
  `matriculas` (
    `id_matricula`,
    `id_aluno`,
    `id_curso`,
    `data_matricula`,
    `semestre`
  )
VALUES
  (4, 4, 1, '2025-08-10', '2025.2');

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
