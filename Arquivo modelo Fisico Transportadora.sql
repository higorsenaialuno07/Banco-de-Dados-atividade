create database bd1;
use bd1;
create table motorista(
id int not null auto_increment, nome varchar(45), fone varchar(45),

constraint pkid primary key (id));
show tables;
describe motorista;



create table cliente(
id int not null auto_increment, nome varchar(45), fone varchar(45),
endereco varchar(45),

constraint pkid primary key (id));
show tables;
describe cliente;



CREATE TABLE veiculo (
    id INT NOT NULL AUTO_INCREMENT,
    placa VARCHAR(45),
    modelo VARCHAR(45),
    cor VARCHAR(45),
    ano INT,
    idmotorista INT,
    CONSTRAINT pkid PRIMARY KEY (id),
    CONSTRAINT fk_motorista FOREIGN KEY (idmotorista) REFERENCES motorista(id));
    show tables;
    describe veiculo;


    


create table viagem (
	id int not null auto_increment,
    dataviagem DATE,
    horarioviagem TIME,
    valor float,
    origem varchar(45),
    destino varchar(45),
    idcliente int not null,
    idmotorista int not null,
    
    constraint pkid primary key (id),
    constraint fkidcliente foreign key (idcliente) references cliente(id),
    constraint fkidmotoristaviagem foreign key (idmotorista) references motorista(id));
    show tables;
    describe viagem;

	
INSERT INTO motorista (id, nome, fone) VALUES (1, 'Higor', '32-95425-0892');
INSERT INTO motorista (id, nome, fone) VALUES (2, 'Rayla', '32-94242-9053');
INSERT INTO motorista (id, nome, fone) VALUES (3, 'Reinaldo', '32-98532-0507');
INSERT INTO motorista (id, nome, fone) VALUES (4, 'Ana Luiza', '32-93415-1793');
INSERT INTO motorista (id, nome, fone) VALUES (5, 'Ellen', '32-93385-8051');
INSERT INTO motorista (id, nome, fone) VALUES (6, 'Rodrigo', '32-96198-0423');
INSERT INTO motorista (id, nome, fone) VALUES (7, 'Pedro', '32-99356-79248');
INSERT INTO motorista (id, nome, fone) VALUES (8, 'Maria', '32-98839-6403');

    
select * from motorista;
    
INSERT INTO cliente (id, nome, fone, endereco) VALUES (1, 'Gabriel', '32-95425-0892', 'Rua A');
INSERT INTO cliente (id, nome, fone, endereco) VALUES (2, 'Fernando', '32-94242-9053', 'Rua B');
INSERT INTO cliente (id, nome, fone, endereco) VALUES (3, 'Paulo', '32-98532-0507', 'Rua C');
INSERT INTO cliente (id, nome, fone, endereco) VALUES (4, 'Lucas', '32-93415-1793', 'Rua D');
INSERT INTO cliente (id, nome, fone, endereco) VALUES (5, 'Verônica', '32-98543-0865', 'Rua D10');
INSERT INTO cliente (id, nome, fone, endereco) VALUES (6, 'Carlos', '32-98742-9061', 'Rua D20');
INSERT INTO cliente (id, nome, fone, endereco) VALUES (7, 'Daniel', '32-94312-0729', 'Rua D30');
INSERT INTO cliente (id, nome, fone, endereco) VALUES (8, 'Sérgio', '32-93344-5463', 'Rua D40');
INSERT INTO cliente (id, nome, fone, endereco) VALUES (9, 'Rogério', '32-98843-5638', 'Rua D50');
INSERT INTO cliente (id, nome, fone, endereco) VALUES (10, 'João', '32-95473-3362', 'Rua J');

select * from cliente;
    
INSERT INTO veiculo (id, placa, modelo, cor, ano, idmotorista) VALUES (1, '9FH-6935', 'Hilux', 'Cinza', 2016, 1);
INSERT INTO veiculo (id, placa, modelo, cor, ano, idmotorista) VALUES (2, 'LPC-3728', 'Gol', 'Branco', 2015, 2);
INSERT INTO veiculo (id, placa, modelo, cor, ano, idmotorista) VALUES (3, 'KAV-2363', 'Corolla', 'Cinza', 2019, 3);
INSERT INTO veiculo (id, placa, modelo, cor, ano, idmotorista) VALUES (4, 'UPM-9540', 'Uno', 'Azul', 2006, 4);
INSERT INTO veiculo (id, placa, modelo, cor, ano, idmotorista) VALUES (5, 'MSF-4832', 'Onix', 'Vermelho', 2014, 5);
INSERT INTO veiculo (id, placa, modelo, cor, ano, idmotorista) VALUES (6, 'DMP-6840', 'Golf', 'Cinza', 2018, 6);
INSERT INTO veiculo (id, placa, modelo, cor, ano, idmotorista) VALUES (7, 'GLF-5202', 'Civic', 'Cinza', 2017, 7);
INSERT INTO veiculo (id, placa, modelo, cor, ano, idmotorista) VALUES (8, 'XRG-3453', 'Ranger', 'Azul', 2022, 8);


select * from veiculo;



insert into viagem (dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista)
values ('2025-12-29', '06:00', 300.00, 'Muriaé', 'Juiz de Fora', 1, 1);

insert into viagem (dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista)
values ('2025-12-30', '08:30', 250.00, 'Muriaé', 'Belo Horizonte', 3, 5);

insert into viagem (dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista)
values ('2026-01-05', '14:15', 180.00, 'Itaperuna', 'Muriaé', 2, 4);

insert into viagem (dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista)
values ('2026-01-10', '19:45', 350.00, 'Juiz de Fora', 'Rio de Janeiro', 6, 8);

insert into viagem (dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista)
values ('2026-01-12', '05:20', 220.00, 'Muriaé', 'Viçosa', 4, 7);

select * from viagem;
DESCRIBE viagem;
