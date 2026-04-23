create database loja;
use loja;
create table produtos(
id int auto_increment primary key,
nome varchar (100),
preco decimal(10,2),
quantidade int,
categoria varchar(50)
);
create table clientes(
id int auto_increment primary key,
nome varchar (100),
telefone varchar (20),
email varchar (100)
);
create table vendas(
id int auto_increment primary key,
cliente_id int,
produto_id int,
quantidade int,
data_venda date,

foreign key  (cliente_id) references clientes(id),
foreign key (produto_id) references produtos(id)
);
insert into produtos(nome,preco,quantidade,categoria)
values
('camiseta basica',49.90,20,'roupas'),
('blusa de frio ',89.90,15,'roupas'),
('short jeans',69.90,12,'roupas'),
('meia branca',9.90,50,'acessorios'),
('calcinha algodao',19.90,30,'peça intima');
ALTER TABLE vendas 
ADD valor_unitario DECIMAL(10,2);
insert into clientes(nome,telefone,email)
values
('joão silva','11999999999','joão@email.com'),
('maria souza','11888888888','maria@email.com'),
('carlos oliveira','11777777777','carlos@email.com'),
('ana pereira','11666666666','ana@email.com'),
('beatriz santos','11555555555','beatriz@email.com');

 insert into vendas(cliente_id,produto_id,quantidade,valor_total,data_venda)
values
('joão silva','camiseta basica',2,99.80,'2026-04-22'),
('maria souza','blusa de frio',1,89.90,'2026-04-21'),
('carlos oliveira','short jeans',3,209.70,'2026-04-20'),
('ana pereira','meia branca',5,49.50,'2026-04-19'),
('beatriz santos','calcinha algodão',2,39.80,'2026-04-18');

drop table vendas;
create table vendas(
id int auto_increment primary key,
cliente varchar(100),
produto varchar(100),
quantidade int,
valor_total decimal(10,2),
data_venda date
);
insert into vendas (cliente,produto,quantidade,valor_total,data_venda)
values
('joão silva','camiseta basica',2,99.80,'2026-04-22'),
('maria souza','blusa de frio',1,89.90,'2026-04-21'),
('carlos oliveira','short jeans',3,209.70,'2026-04-20'),
('ana pereira','meia branca',5,49.50,'2026-04-19'),
('beatriz santos','calcinha algodão',2,39.80,'2026-04-18');

SELECT * FROM produtos;
SELECT * FROM clientes;
SELECT * FROM vendas;