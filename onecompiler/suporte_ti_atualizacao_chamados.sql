CREATE TABLE chamados (
  id_chamado INT PRIMARY KEY AUTO_INCREMENT,
  titulo_problema VARCHAR(25),
  setor_solicitante VARCHAR(25),
  prioridade VARCHAR(25),
  status_atendimento VARCHAR(25)
);

INSERT INTO chamados(
titulo_problema,
setor_solicitante,
prioridade,
status_atendimento
)
VALUES 
("Computador travando","Produção","Baixo","Aberto"),
("Liberar acesso","RH","Médio","Aberto"),
("Sistema Vulnerável","CQ","Alto","Aberto");

ALTER TABLE chamados ADD retorno_suporte VARCHAR(50);

UPDATE chamados 
SET retorno_suporte = "Reiniciar Computador" , status_atendimento = "Resolvido"
WHERE id_chamado = 1;

UPDATE chamados
SET retorno_suporte = "Abrir chamado" , status_atendimento = "Resolvido"
WHERE id_chamado = 2;

UPDATE chamados
SET retorno_suporte = "Baixar antivírus do site oficial" , status_atendimento = "Resolvido"
WHERE id_chamado = 3;

SELECT * FROM chamados;








