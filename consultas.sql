-- 1. Listar todos os clientes

SELECT *
FROM cliente;

-- 2. Listar todos os eventos

SELECT *
FROM evento;

-- 3. Listar eventos com suas categorias

SELECT
    e.id_evento,
    e.nome AS evento,
    c.nome AS categoria,
    e.data_evento,
    e.local_evento,
    e.preco
FROM evento e
INNER JOIN categoria_evento c
    ON c.id_categoria = e.id_categoria;

-- 4. Listar pedidos com clientes

SELECT
    p.id_pedido,
    cl.nome AS cliente,
    p.data_pedido,
    p.status
FROM pedido p
INNER JOIN cliente cl
    ON cl.id_cliente = p.id_cliente;

-- 5. Listar itens dos pedidos

SELECT
    ip.id_pedido,
    e.nome AS evento,
    ip.quantidade,
    ip.preco_unitario
FROM item_pedido ip
INNER JOIN evento e
    ON e.id_evento = ip.id_evento;

-- 6. Total vendido por pedido

SELECT
    id_pedido,
    SUM(quantidade * preco_unitario) AS valor_total
FROM item_pedido
GROUP BY id_pedido;

-- 7. Quantidade de eventos por categoria

SELECT
    c.nome AS categoria,
    COUNT(*) AS quantidade_eventos
FROM evento e
INNER JOIN categoria_evento c
    ON c.id_categoria = e.id_categoria
GROUP BY c.nome;

-- 8. Pagamentos confirmados

SELECT *
FROM pagamento
WHERE status = 'confirmado';