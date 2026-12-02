USE vendas_lab2_db;

SELECT pedidos.id_pedido, pedidos.id_produto, pedidos.quantidade, pedidos.total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto - produtos.id_produto
WHERE produtos.preco > 25
ORDER BY pedidos.id_produto;   --- nao sei o porque ta dando errado ---

SELECT clientes.nome_cliente, SUM(pedidos.quantidade) AS quantidade_total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
GROUP BY clientes.id_cliente, clientes.nome_cliente
ORDER BY quantidade_total DESC;

SELECT produtos.nome_produto, SUM(pedidos.total) AS total_vendas,
    CASE 
        WHEN SUM(pedidos.total) > 300 THEN 'Receita Alta'
        ELSE 'Receita Baixa'
    END AS categoria_receita
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.id_produto, produtos.nome_produto
ORDER BY produtos.id_produto;

SELECT clientes.nome_cliente, COUNT(pedidos.id_pedido) AS total_pedidos
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
WHERE pedidos.data_pedido >= '2023-12-01' 
  AND pedidos.data_pedido < '2023-12-31'
GROUP BY clientes.id_cliente, clientes.nome_cliente
ORDER BY clientes.id_cliente;