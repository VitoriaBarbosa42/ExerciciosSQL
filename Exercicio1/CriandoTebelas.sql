CREATE TABLE clientes(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	email VARCHAR(255) NOT NULL UNIQUE,
	data_cadastro DATE DEFAULT CURRENT_DATE,
	cidade VARCHAR(255) NOT NULL
);

ALTER TABLE clientes 
ALTER COLUMN data_cadastro TYPE TIMESTAMP WITH TIME ZONE;


ALTER TABLE clientes 
ALTER COLUMN data_cadastro SET DEFAULT NOW();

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

CREATE TABLE status_pedido(
	id int GENERATED ALWAYS as IDENTITY PRIMARY KEY,
	status VARCHAR(20)
);

CREATE TABLE pedidos(
	id int GENERATED ALWAYS as IDENTITY PRIMARY KEY,
	id_cliente int not null,
	data_pedido DATE not null,
	id_status int not null,
	valor_total DECIMAL(8,2),
	FOREIGN KEY (id_cliente) REFERENCES clientes(id),
	FOREIGN KEY (id_status) REFERENCES status_pedido(id)
);

ALTER TABLE pedidos ALTER COLUMN data_pedido TYPE TIMESTAMP;


CREATE TABLE itens_pedidos(
	id int GENERATED ALWAYS as IDENTITY PRIMARY KEY,
	pedido_id int not null,
	produto_id int not null,
	quantidade int CHECK(quantidade >= 0),
	preco_unitario_na_compra Decimal(8,2) NOT NULL,
	FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
	FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

ALTER TABLE itens_pedidos add UNIQUE (pedido_id, produto_id);
