create database Atividade1;
use Atividade1;
create table titulo (
    codigo INT(10),
    nome VARCHAR(45),
    tipo VARCHAR(45),
    locado BIT(1),
    CONSTRAINT pkcodigo PRIMARY KEY (codigo)
);
show tables;
describe titulo;

create table cliente (
	codigo int(10),
    nome varchar(45),
    endereco varchar(45),
    bairro varchar(45),
    cidade varchar(45),
    uf varchar(2),
    telefone varchar(45),
    constraint pkcodigo primary key (codigo));
    show tables;
    describe cliente;
    
create table locacoes (
	codigo INT(10),
    codigocliente INT(10),
    codigotitulo INT(10),
    datasaida DATE,
    dataretorno DATE,

    CONSTRAINT pk_locacoes PRIMARY KEY (codigo),

    CONSTRAINT fk_locacoes_cliente
        FOREIGN KEY (codigocliente) REFERENCES cliente(codigo),

    CONSTRAINT fk_locacoes_titulo
        FOREIGN KEY (codigotitulo) REFERENCES titulo(codigo)
);

show tables;
describe locacoes;


INSERT INTO titulo (codigo, nome, tipo, locado) VALUES (1, 'O Exterminador do Futuro', 'Ação', 0);
INSERT INTO titulo (codigo, nome, tipo, locado) VALUES (2, 'As Branquelas', 'Comédia', 1);
INSERT INTO titulo (codigo, nome, tipo, locado) VALUES (3, 'Velozes e Furiosos', 'Ação', 0);
INSERT INTO titulo (codigo, nome, tipo, locado) VALUES (4, 'A Procura da Felicidade', 'Drama', 0);

select * from titulo;


INSERT INTO cliente (codigo, nome, endereco, bairro, cidade, uf, telefone)
VALUES (1, 'Higor', 'Rua A', 'Barra', 'Muriaé', 'MG', '3299999-0000');

INSERT INTO cliente (codigo, nome, endereco, bairro, cidade, uf, telefone)
VALUES (2, 'Ana Paula', 'Rua B', 'Centro', 'Muriaé', 'MG', '3298888-1111');

INSERT INTO cliente (codigo, nome, endereco, bairro, cidade, uf, telefone)
VALUES (3, 'Lucas Souza', 'Rua C', 'Prefeitura', 'Muriaé', 'MG', '3297777-2222');

INSERT INTO cliente (codigo, nome, endereco, bairro, cidade, uf, telefone)
VALUES (4, 'Marcos Silva', 'Rua D', 'Porto', 'Muriaé', 'MG', '3296666-3333');

INSERT INTO cliente (codigo, nome, endereco, bairro, cidade, uf, telefone)
VALUES (5, 'Carla Mendes', 'Rua E', 'Safira', 'Muriaé', 'MG', '3295555-4444');

select * from cliente;


INSERT INTO locacoes (codigo, codigocliente, codigotitulo, datasaida, dataretorno)
VALUES (1, 1, 1, '2025-01-10', '2025-01-12');

INSERT INTO locacoes (codigo, codigocliente, codigotitulo, datasaida, dataretorno)
VALUES (2, 2, 3, '2025-01-11', '2025-01-14');

INSERT INTO locacoes (codigo, codigocliente, codigotitulo, datasaida, dataretorno)
VALUES (3, 3, 2, '2025-01-12', '2025-01-13');

INSERT INTO locacoes (codigo, codigocliente, codigotitulo, datasaida, dataretorno)
VALUES (4, 4, 4, '2025-01-13', '2025-01-15');

INSERT INTO locacoes (codigo, codigocliente, codigotitulo, datasaida, dataretorno)
VALUES (5, 5, 1, '2025-01-14', '2025-01-16');

select * from locacoes;

