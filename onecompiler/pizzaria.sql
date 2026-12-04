CREATE TABLE pizzas (
  id_pizza INT PRIMARY KEY AUTO_INCREMENT , 
  sabor VARCHAR(20) NOT NULL, 
  tamanho VARCHAR(20),
  preco DECIMAL(10,2)
);

CREATE TABLE pedidos (
  id_pedido INT PRIMARY KEY AUTO_INCREMENT,
  pizza_id INT,
  cliente VARCHAR(20) NOT NULL,
  quantidade INT,
  FOREIGN KEY (pizza_id) REFERENCES pizzas(id_pizza)
  );

  INSERT INTO pizzas(sabor, tamanho , preco)
  VALUES
  ("Pepperoni", "Médio", 25.00),
  ("Calabresa", "Grande", 35.00),
  ("Quatro Queijos", "Pequeno" , 15.00),
  ("Frango com Catupiry", "Médio", 25.00);

  SELECT sabor AS 'Sabor da Pizza', 
  tamanho AS "Tamanho da Pizza",
  preco AS "Preço das pizzas" FROM pizzas ORDER BY preco desc;

  INSERT INTO pedidos(pizza_id , cliente , quantidade)
  VALUES
  (2 , "Kathene", 3),
  (3 , "Cicero", 5),
  (1 , "Osbete", 7);

  SELECT pedidos.cliente , pizzas.sabor , pedidos.quantidade
  FROM pedidos
  INNER JOIN pizzas on pedidos.pizza_id = pizzas.id_pizza;

  SELECT pizzas.sabor , pedidos.cliente
  FROM pizzas 
  LEFT JOIN pedidos on pizzas.id_pizza = pedidos.pizza_id;


  update pizzas SET preco = 50.00 WHERE id_pizza = 1;

  DELETE FROM pedidos WHERE id_pedido = 2;

  SELECT AVG(preco) FROM pizzas;


