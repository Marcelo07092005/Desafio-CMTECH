CREATE DATABASE crud_contatos;
USE crud_contatos;

create table contatos (
id int unsigned auto_increment primary key,
nome varchar(80) not null,
telefone varchar(20) default null,
email varchar(80) default null
);

create table usuarios (
    id int unsigned auto_increment primary key,
    nome varchar(80) not null,
    email varchar(80) not null unique,
    senha varchar(255) not null,
    ativo int not null,
    criado_em date not null,
    atualizado_em date not null,

    check (ativo IN (0, 1))
);
