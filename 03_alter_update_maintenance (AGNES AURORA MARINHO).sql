alter table Funcionarios
add column email_funcionario varchar(45) unique;

alter table Contas
modify column saldo decimal(10,2) default 0;

UPDATE Contas AS c
INNER JOIN (
    SELECT
        id_conta,
        SUM(CASE WHEN tt.natureza_transacao = 'C' or 'D' THEN t.valor ELSE -t.valor END) AS novo_saldo
    FROM
        Transacoes AS t
    JOIN
        TiposTransacao AS tt ON t.id_tipo_transacao = tt.id_tipo_transacao
    GROUP BY
        id_conta
) AS calculo ON c.id_conta = calculo.id_conta
SET
    c.saldo = calculo.novo_saldo;
    
Update Cartoes as ca
Inner join 
	Contas as co
on ca.id_conta = co.id_conta
inner join 
	Clientes as cl
on co.id_cliente = cl.id_cliente
set 
	ca.limite_credito = ca.limite_credito * 1.25
where 
	cl.renda_mensal > 2200;

Update Cartoes set status_cartao = 'Ativo'
where status_cartao = 'Pendente' and data_validade = '2025-12-15';

Update Funcionarios set salario = salario * 1.05
where cargo = 'Caixa Pleno';