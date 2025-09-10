create table clientes(
    id SERIAL PRIMARY KEY, 
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    email VARCHAR(100) NOT NULL,
    data_nasc DATE,
    data_cadastro TIMESTAMP DEFAULT NOW(),
); 

create table enderecos(
    id SERIAL PRIMARY KEY,
    logradouro VARCHAR(100) NOT NULL,
    cep VARCHAR(8) NOT NULL,
    bairro VARCHAR(50) NOT NULL,
    complemento VARCHAR(100),
    referencia VARCHAR(200),
    cidade VARCHAR(100) NOT NULL,
    uf VARCHAR(2) NOT NULL 
)

create table enderecos_cliente(
    cliente_id INTEGER NOT NULL,
    endereco_id INTEGER NOT NULL,
    tipo VARCHAR(30) NOT NULL,

    CONSTRAINT fk_cliente FOREIGN KEY (cliente_id)
        REFERENCES clientes(id)

    CONSTRAINT pk_enderecos_cliente PRIMARY KEY (cliente_id, endereco_id)
    
    CONSTRAINT fk_cliente FOREIGN KEY (endereco_id)
        REFERENCES enderecos(id)
)

create table pedidos(
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER NOT NULL,
    descricao VARCHAR(500),
    data_pedido TIMESTAMP NOT NULL, 
    data_entrega TIMESTAMP NOT NULL,

    CONSTRAINT fk_cliente_pedido FOREIGN KEY (cliente_id)
        REFERENCES clientes(id)
)

create table itens(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(500),
    valor NUMERIC(10,2) NOT NULL CHECK(valor >= 0),
    tempo_preparo INTERVAL,
    imagem VARCHAR(200) 
)

create table item_pedido(
    item_id INTEGER NOT NULL,
    pedido_id INTEGER NOT NULL,
    quantidade INTEGER NOT NULL CHECK(quantidade > 0),

    CONSTRAINT pk_item_pedido PRIMARY KEY (item_id, pedido_id)
    CONSTRAINT fk_item FOREIGN KEY (item_id)
        REFERENCES itens(id),
    CONSTRAINT fk_pedidos FOREIGN KEY (pedido_id)
        REFERENCES pedido (id)
)