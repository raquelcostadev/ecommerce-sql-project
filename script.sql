CREATE DATABASE ecommerce_db;
USE ecommerce_db;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    data_cadastro DATE NOT NULL
);


CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL
);


CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    data_pedido DATE NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);


CREATE TABLE itens_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_produto INT,
    quantidade INT NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);




INSERT INTO clientes (nome, email, data_cadastro) VALUES
('Ana Silva', 'ana.silva@email.com', '2026-01-15'),
('Bruno Costa', 'bruno.costa@email.com', '2026-02-20'),
('Carlos Souza', 'carlos.souza@email.com', '2026-03-10'),
('Diana Martins', 'diana.m@email.com', '2026-04-05'); 


INSERT INTO produtos (nome_produto, preco, estoque) VALUES
('Teclado Mecânico', 250.00, 15),
('Mouse Gamer', 120.00, 30),
('Monitor 24 Polegadas', 850.00, 8),
('Headset Bluetooth', 199.90, 20);

-- Inserindo Pedidos
INSERT INTO pedidos (id_cliente, data_pedido, total) VALUES
(1, '2026-05-10', 370.00), -- Pedido da Ana (Teclado + Mouse)
(2, '2026-05-12', 850.00), -- Pedido do Bruno (Monitor)
(1, '2026-05-15', 199.90); -- Segundo pedido da Ana (Headset)


INSERT INTO itens_pedido (id_pedido, id_produto, quantidade) VALUES
(1, 1, 1), 
(1, 2, 1), 
(2, 3, 1), 
(3, 4, 1); 


SELECT 
    c.nome AS Nome_Cliente, 
    p.id_pedido AS Numero_Pedido, 
    p.total AS Valor_Total
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente;


SELECT 
    c.nome AS Nome_Cliente, 
    p.id_pedido AS Numero_Pedido
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente;


SELECT 
    c.nome AS Cliente,
    pe.id_pedido AS Codigo_Pedido,
    pr.nome_produto AS Produto,
    i.quantidade AS Qtd
FROM itens_pedido i
INNER JOIN pedidos pe ON i.id_pedido = pe.id_pedido
INNER JOIN clientes c ON pe.id_cliente = c.id_cliente
INNER JOIN produtos pr ON i.id_produto = pr.id_produto;