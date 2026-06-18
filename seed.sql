-- Categorias de eventos

INSERT INTO categoria_evento (nome)
VALUES
('Show'),
('Teatro'),
('Cinema'),
('Esporte');

-- Clientes

INSERT INTO cliente (nome, email, cpf)
VALUES
('Daniele Costa', 'daniele@email.com', '12345678901'),
('Maria Silva', 'maria@email.com', '98765432100');

-- Eventos

INSERT INTO evento (
    id_categoria,
    nome,
    data_evento,
    local_evento,
    preco,
    quantidade_disponivel
)
VALUES
(1, 'Show Nacional', '2026-08-15', 'Arena Blumenau', 150.00, 500),
(2, 'Peça Hamlet', '2026-09-10', 'Teatro Carlos Gomes', 80.00, 200),
(3, 'Festival de Cinema', '2026-10-05', 'Cinema Neumarkt', 50.00, 300);

-- Pedidos

INSERT INTO pedido (
    id_cliente,
    data_pedido,
    status
)
VALUES
(1, CURRENT_DATE, 'confirmado'),
(2, CURRENT_DATE, 'pendente');

-- Itens dos pedidos

INSERT INTO item_pedido (
    id_pedido,
    id_evento,
    quantidade,
    preco_unitario
)
VALUES
(1, 1, 2, 150.00),
(2, 2, 1, 80.00);

-- Pagamentos

INSERT INTO pagamento (
    id_pedido,
    data_pagamento,
    forma_pagamento,
    status,
    valor_total
)
VALUES
(1, CURRENT_DATE, 'PIX', 'confirmado', 300.00),
(2, CURRENT_DATE, 'Cartão de Crédito', 'pendente', 80.00);