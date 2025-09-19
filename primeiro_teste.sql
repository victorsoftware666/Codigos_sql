#Criando banco de dados

create database supermercado;
create database estoque;
create database restaurante;
create database controle_vendas;
create database biblioteca;
create database lojavirtual;

#Excluindo banco de dados

drop database supermercado;
drop database estoque;
drop database restaurante;
drop database controle_vendas;
drop database biblioteca;
drop database lojavirtual;

#Criando banco de dados, visualizar banco de dados e criar tabelas

create database teste;
use teste;

create table cliente(
      codigo integer,
    nome varchar(50),
    endereco varchar(50)
);

#Visualizando a tabela:
describe cliente;

#Excluindo a tabela e BD:

drop table cliente;
drop database teste;

#formativa processo de transformação:

#Criando bd:
create database escolafeliz;

#Selecionando o banco criado:
use escolafeliz;

#criando as tabelas sala, turma e construir chave estrangeira:
create table sala(
      id_sala integer primary key auto_increment,
    nome varchar(50)
);
create table turma(
      id_turma integer primary key auto_increment,
    nome varchar(50),
    id_sala integer,
    foreign key(id_sala) references sala(id_sala)
);

#Atividade 1
create database gerenciamento;
use gerenciamento;
create table produtos(
      cod_prod integer primary key auto_increment,
    nome varchar(30),
    preco decimal(10,2)
);
create table pedidos(
      cod_pedidos integer primary key auto_increment,
    quantidade integer,
    cod_prod integer,
    foreign key(cod_prod) references produtos(id_prod)
);

#Atividade 2

create database empresa_xpto;
use empresa_xpto;
create table departamento(
      depcodigo integer primary key auto_increment,
    depnome varchar(50)
);
create table funcionario(
      funcodigo integer primary key auto_increment,
    funnome varchar(100),
    funnascimento date,
    funsalario numeric(10,2),
    depcodigo integer,
    foreign key(depcodigo) references departamento(depcodigo)
);
create table dependente(
      depencodigo integer primary key auto_increment,
    depennome varchar(100),
    funcodigo integer,
    foreign key(funcodigo) references funcionario(funcodigo)
);









