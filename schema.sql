USE marmitaria_db;
CREATE TABLE IF NOT exists categoria (
	id INT auto_increment PRIMARY key,
    nome varchar(100) not NUll,
    descricao varchar(255),
    ativo BOOLEAN NOT NULL default TRUE
);
CREATE TABLE IF NOT exists produto(
	id int auto_increment PRIMARY KEY,
    nome varchar(100) NOT NULL,
    descricao VARCHAR(255),
    preco decimal (10,2) NOT NULL,
    categoria_id INT NOT NULL,
    ativo boolean NOT NULL DEFAULT true,
    controla_estoque boolean not null default false,
    quantidade_estoque int default 0,

    constraint fk_produto_categoria
		foreign key (categoria_id)
        references categoria (id)
    );
CREATE TABLE IF NOT exists pedido(
pedido_id int auto_increment PRIMARY KEY,
data_hora timestamp default current_timestamp,
status_pedido varchar (20),
valor_total decimal (10,2) NOt NULL,
forma_pagamento varchar (20)
);
CREATE TABLE IF NOT exists item_pedido(
	item_id int auto_increment PRIMARY KEY,
    pedido_id int not null,
    produto_id int not null,
    quantidade int default 1,
    preco_unitario decimal (10,2) NOT NULL,
    subtotal decimal (10,2) NOT NULL,

    constraint fk_pedido_id
		foreign key (pedido_id)
        references pedido(pedido_id)
        ON DELETE cascade,

	constraint fk_produto_id
		foreign key (produto_id)
        references produto(id)
);
CREATE TABLE IF NOT exists horario_disponibilidade(
	id int auto_increment PRIMARY KEY,
    produto_id int NOT NULL,
    hora_inicio time NOT NULL,
    hora_fim time NOT NULL,
    dia_semana int NOT NULL,

    constraint fk_horario_produto
		foreign key (produto_id)
        references produto(id)
        ON delete cascade
);
CREATE TABLE IF NOT exists oferta(
    id int auto_increment PRIMARY KEY,
    produto_id INT NOT NULL,
    tipo_desconto enum('PERCENTUAL','VALOR'),
    valor_desconto decimal(10,2),
    data_inicio date,
    data_fim date,
    hora_inicio time,
    hora_fim time,
    ativa boolean default false,

    constraint fk_oferta_id
        foreign key (produto_id)
        references produto(id)
        ON delete cascade
);
show tables;