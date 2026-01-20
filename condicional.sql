use restaurante;

-- Selecioando os pedidos que do id funcionário igual a 4 e status é igual a ‘Pendente’
select * from pedidos
where id_funcionario = 4
and status_pedido = 'Pendente';

-- Selecionando os pedidos que o status não é igual a ‘Concluído’
select * from pedidos where not status_pedido = 'Concluído';

-- Selecionando os pedidos que contenham os id produtos: 1, 3, 5, 7 ou 8
select * from  pedidos where id_produto in (1, 3, 5, 7 or 8);

-- Selecionando os clientes que começam com a letra c
select * from clientes where nome_completo like 'C%';

--  Selecionando as informações de produtos que contenham nos ingredientes ‘carne’ ou ‘frango’
select * from info_produtos where ingredientes like '%Carne%' or ingredientes like '%Frango%';

-- Selecionando os produtos com o preço entre 20 a 30
select * from produtos where preço between 20 and 30;

-- Atualizando id pedido 6 da tabela pedidos para status = NULL
update pedidos
set status_pedido = null
where id_pedido = 6;

-- Selecionando os pedidos com status nulos
select * from pedidos where status_pedido is null;

-- Selecionando o id pedido e o status da tabela pedidos, porém para todos os status nulos, mostrar 'Cancelado'
select id_produto, status_pedido, coalesce(status_pedido, 'Cancelado') as info_status from pedidos;

-- Selecionando o nome, cargo, salário dos funcionários e adicione um campo chamado media_salario, que irá mostrar ‘Acima da média’, para o salário > 3000, senão 'Abaixo da média'
select 
	nome_completo, cargo, salario,
	case
		when salario > 3000 then 'Acima da média'
        else 'Abaixo da média'
	end as media_salario
    from restaurante;






    

    



	
