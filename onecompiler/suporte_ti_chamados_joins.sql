CREATE TABLE usuarios(
  id_usuario INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(25),
  setor VARCHAR(25)
);

CREATE TABLE tecnicos(
  id_tecnico INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(25),
  especialidade VARCHAR(25)
);

CREATE TABLE chamados(
  id_chamado INT PRIMARY KEY AUTO_INCREMENT,
  titulo_chamado VARCHAR(30),
  status_atendimento VARCHAR(25),
  retorno_suporte VARCHAR(100),
  id_usuario INT,
  id_tecnico INT,
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
  FOREIGN KEY (id_tecnico) REFERENCES tecnicos(id_tecnico)
);

INSERT INTO usuarios(nome, setor) VALUES
('Kathene Andrade', 'Design'),
('Luiz Melo', 'Vendas'),
('Pedro Chaves', 'Logistica');

INSERT INTO tecnicos(nome, especialidade) VALUES
('Joao', 'Hardware'),
('Matheus', 'Cyber'),
('Wisney', 'Redes');

INSERT INTO chamados(titulo_chamado, status_atendimento, retorno_suporte, id_usuario, id_tecnico) VALUES
('Rede caiu', 'Pendente', 'Sem retorno', 1, 3),
('Computador Quebrado', 'Pendente', 'Sem retorno', 2, 1),
('Rede Hackeada', 'Pendente', 'Sem retorno', 3, 2);

SELECT
  chamados.id_chamado,
  chamados.titulo_chamado,
  usuarios.nome AS quem_abriu, 
  usuarios.setor, 
  tecnicos.nome AS tecnico_responsavel,
  chamados.status_atendimento
FROM chamados
INNER JOIN usuarios ON chamados.id_usuario = usuarios.id_usuario
INNER JOIN tecnicos ON chamados.id_tecnico = tecnicos.id_tecnico;
