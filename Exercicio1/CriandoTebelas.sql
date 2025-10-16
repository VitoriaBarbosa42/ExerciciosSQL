CREATE TABLE clientes(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	email VARCHAR(255) NOT NULL UNIQUE,
	data_cadastro DATE DEFAULT CURRENT_DATE,
	cidade VARCHAR(255) NOT NULL
);

CREATE TABLE categoria(
	id int GENERATED ALWAYS as IDENTITY PRIMARY KEY,
	nome VARCHAR(255) not null
);

CREATE TABLE produtos(
	id int GENERATED ALWAYS as IDENTITY PRIMARY KEY,
	nome VARCHAR(255) not null,
	preco decimal(8, 2) CHECK(preco >= 0) not null,
	estoque int CHECK(estoque >= 0) not null,
	id_categoria int not null,
	FOREIGN KEY (id_categoria) REFERENCES categoria(id)
);


select * from clientes;