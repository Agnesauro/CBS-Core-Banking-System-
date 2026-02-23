select a.nome, round(sum(saldo)) as soma_total
from
	Agencias as a
inner join
	Contas as co
on a.id_agencia = co.id_agencia
group by a.nome;

SELECT cl.nome_completo, i.valor_aplicado as maior_investimento
from
    Clientes as cl
inner join
    Contas as co 
on cl.id_cliente = co.id_cliente
inner join Investimentos as i 
on co.id_conta = i.id_conta
order by i.valor_aplicado desc limit 1;

select valor from Transacoes as t
inner join
	Contas as co
on t.id_conta = co.id_conta
where valor > 10000
and saldo < 1000;

select f.nome_completo, a.nome, f.cargo
from
	Funcionarios as f
inner join
	Agencias as a
on f.id_agencia = a.id_agencia
order by a.nome, f.cargo;

select bandeira, round(avg(limite_credito)) as valor_medio
from Cartoes
group by bandeira;

select cl.nome_completo, count(t.id_transacao) as total_transacoes
from
	Clientes as cl
inner join 
	Contas as co
on cl.id_cliente = co.id_cliente
inner join
	Transacoes as t
on t.id_conta = co.id_conta
where t.data_hora between '2024-12-02 14:00:00' and '2024-12-31 13:15:00' 
group by cl.nome_completo
having count(t.id_transacao) >= 10;

select cl.nome_completo, co.numero_conta, i.tipo_investimento
from
	Clientes as cl
inner join
	Contas as co
on cl.id_cliente = co.id_cliente
inner join
	Investimentos as i
on co.id_conta = i.id_conta
where co.status = 'Ativa';

select tt.nome_tipo, sum(t.valor) as soma_total_por_tipo
from
    Transacoes as t
inner join
    TiposTransacao as tt 
on t.id_tipo_transacao = tt.id_tipo_transacao
group by tt.nome_tipo
having sum(t.valor) > (select avg(valor)
from Transacoes)
order by soma_total_por_tipo desc;
        