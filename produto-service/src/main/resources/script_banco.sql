create database if not exists testespring;
use testespring;

drop table if exists ITEM_04;
drop table if exists PEDIDO_02;
drop table if exists PRODUTO_03;
drop table if exists CLIENTE_01;

create table CLIENTE_01(
 A01_codigo int auto_increment primary key,
 A01_nome varchar(50) not null,
 A01_endereco varchar(50) not null,
 A01_telefone varchar(11) not null,
 A01_cpf varchar(11) not null,
 A01_credito decimal(10,2) not null
);

create table PRODUTO_03(
 A03_codigo int auto_increment primary key,
 A03_nome varchar(50) not null,
 A03_valor_unitario decimal(10,2) not null,
 A03_quantidade_estoque int not null
);

create table PEDIDO_02(
 A02_codigo int auto_increment primary key,
 A02_data date not null,
 A02_valor_total decimal(10,2) not null default 0,
 A01_codigo int not null,
 foreign key(A01_codigo) references CLIENTE_01(A01_codigo)
);

create table ITEM_04(
 A04_codigo int auto_increment,
 A02_codigo int not null,
 A03_codigo int not null,
 A04_quantidade_item int not null,
 A04_valor_item decimal(10,2) not null,
 primary key(A04_codigo,A02_codigo,A03_codigo),
 foreign key(A02_codigo) references PEDIDO_02(A02_codigo),
 foreign key(A03_codigo) references PRODUTO_03(A03_codigo)
);

delimiter $$

create procedure PROC_INS_CLIENTE_01(
 in p_a01_nome varchar(50),
 in p_a01_endereco varchar(50),
 in p_a01_telefone varchar(11),
 in p_a01_cpf varchar(11),
 in p_a01_credito decimal(10,2)
)
begin
 insert into CLIENTE_01(A01_nome,A01_endereco,A01_telefone,A01_cpf,A01_credito)
 values(p_a01_nome,p_a01_endereco,p_a01_telefone,p_a01_cpf,p_a01_credito);
 commit;
end $$

create procedure PROC_SEL_CLIENTE_01()
begin
 select A01_codigo,A01_nome,A01_endereco,A01_telefone,A01_cpf,A01_credito
 from CLIENTE_01
 order by A01_codigo;
end $$

create procedure PROC_SEL_CLIENTE_ID_01(in p_a01_codigo int)
begin
 select A01_codigo,A01_nome,A01_endereco,A01_telefone,A01_cpf,A01_credito
 from CLIENTE_01
 where A01_codigo=p_a01_codigo;
end $$

create procedure PROC_UPD_CLIENTE_01(
 in p_a01_codigo int,
 in p_a01_nome varchar(50),
 in p_a01_endereco varchar(50),
 in p_a01_telefone varchar(11),
 in p_a01_cpf varchar(11),
 in p_a01_credito decimal(10,2)
)
begin
 update CLIENTE_01
 set A01_nome=p_a01_nome,
 A01_endereco=p_a01_endereco,
 A01_telefone=p_a01_telefone,
 A01_cpf=p_a01_cpf,
 A01_credito=p_a01_credito
 where A01_codigo=p_a01_codigo;
 commit;
end $$

create procedure PROC_DEL_CLIENTE_01(in p_a01_codigo int)
begin
 delete from CLIENTE_01 where A01_codigo=p_a01_codigo;
 commit;
end $$

create procedure PROC_INS_PRODUTO_03(
 in p_a03_nome varchar(50),
 in p_a03_valor_unitario decimal(10,2),
 in p_a03_quantidade_estoque int
)
begin
 if p_a03_valor_unitario <= 0 then
 signal sqlstate '45000' set message_text='Valor unitario deve ser maior que zero';
 end if;
 if p_a03_quantidade_estoque < 0 then
 signal sqlstate '45000' set message_text='Estoque nao pode ser negativo';
 end if;
 insert into PRODUTO_03(A03_nome,A03_valor_unitario,A03_quantidade_estoque)
 values(p_a03_nome,p_a03_valor_unitario,p_a03_quantidade_estoque);
 commit;
end $$

create procedure PROC_SEL_PRODUTO_03()
begin
 select A03_codigo,A03_nome,A03_valor_unitario,A03_quantidade_estoque
 from PRODUTO_03
 order by A03_codigo;
end $$

create procedure PROC_SEL_PRODUTO_ID_03(in p_a03_codigo int)
begin
 select A03_codigo,A03_nome,A03_valor_unitario,A03_quantidade_estoque
 from PRODUTO_03
 where A03_codigo=p_a03_codigo;
end $$

create procedure PROC_UPD_PRODUTO_03(
 in p_a03_codigo int,
 in p_a03_nome varchar(50),
 in p_a03_valor_unitario decimal(10,2),
 in p_a03_quantidade_estoque int
)
begin
 if p_a03_valor_unitario <= 0 then
 signal sqlstate '45000' set message_text='Valor unitario deve ser maior que zero';
 end if;
 if p_a03_quantidade_estoque < 0 then
 signal sqlstate '45000' set message_text='Estoque nao pode ser negativo';
 end if;
 update PRODUTO_03
 set A03_nome=p_a03_nome,
 A03_valor_unitario=p_a03_valor_unitario,
 A03_quantidade_estoque=p_a03_quantidade_estoque
 where A03_codigo=p_a03_codigo;
 commit;
end $$

create procedure PROC_DEL_PRODUTO_03(in p_a03_codigo int)
begin
 delete from PRODUTO_03 where A03_codigo=p_a03_codigo;
 commit;
end $$

create procedure PROC_INS_PEDIDO_02(
 in p_a02_data date,
 in p_a01_codigo int
)
begin
 insert into PEDIDO_02(A02_data,A02_valor_total,A01_codigo)
 values(p_a02_data,0,p_a01_codigo);
 commit;
end $$

create procedure PROC_SEL_PEDIDO_02()
begin
 select p.A02_codigo,p.A02_data,p.A02_valor_total,p.A01_codigo,c.A01_nome
 from PEDIDO_02 p
 inner join CLIENTE_01 c on p.A01_codigo=c.A01_codigo
 order by p.A02_codigo;
end $$

create procedure PROC_SEL_PEDIDO_ID_02(in p_a02_codigo int)
begin
 select p.A02_codigo,p.A02_data,p.A02_valor_total,p.A01_codigo,c.A01_nome
 from PEDIDO_02 p
 inner join CLIENTE_01 c on p.A01_codigo=c.A01_codigo
 where p.A02_codigo=p_a02_codigo;
end $$

create procedure PROC_UPD_PEDIDO_02(
 in p_a02_codigo int,
 in p_a02_data date,
 in p_a01_codigo int
)
begin
 update PEDIDO_02
 set A02_data=p_a02_data,
 A01_codigo=p_a01_codigo
 where A02_codigo=p_a02_codigo;
 commit;
end $$

create procedure PROC_DEL_PEDIDO_02(in p_a02_codigo int)
begin
 declare v_valor_total decimal(10,2);
 declare v_cliente_codigo int;
 
 -- Buscar o total do pedido e o cliente
 select A02_valor_total, A01_codigo 
 into v_valor_total, v_cliente_codigo 
 from PEDIDO_02 
 where A02_codigo = p_a02_codigo;
 
 -- Devolvemos o estoque de todos os itens do pedido
 update PRODUTO_03 p
 inner join ITEM_04 i on p.A03_codigo = i.A03_codigo
 set p.A03_quantidade_estoque = p.A03_quantidade_estoque + i.A04_quantidade_item
 where i.A02_codigo = p_a02_codigo;
 
 -- Devolvemos o crédito ao cliente
 update CLIENTE_01
 set A01_credito = A01_credito + v_valor_total
 where A01_codigo = v_cliente_codigo;
 
 -- Removemos os itens e o pedido
 delete from ITEM_04 where A02_codigo=p_a02_codigo;
 delete from PEDIDO_02 where A02_codigo=p_a02_codigo;
 commit;
end $$

create procedure PROC_CALC_TOTAL_PEDIDO_02(in p_a02_codigo int)
begin
 update PEDIDO_02
 set A02_valor_total = ifnull((
 select sum(A04_valor_item)
 from ITEM_04
 where A02_codigo=p_a02_codigo
 ),0)
 where A02_codigo=p_a02_codigo;
 commit;
end $$

create procedure PROC_INS_ITEM_04(
 in p_a02_codigo int,
 in p_a03_codigo int,
 in p_a04_quantidade_item int
)
begin
 declare v_valor_unitario decimal(10,2);
 declare v_estoque int;
 declare v_valor_item decimal(10,2);
 declare v_cliente_codigo int;
 declare v_credito_cliente decimal(10,2);
 
 if p_a04_quantidade_item <= 0 then
 signal sqlstate '45000' set message_text='Quantidade do item deve ser maior que zero';
 end if;
 
 select A03_valor_unitario,A03_quantidade_estoque
 into v_valor_unitario,v_estoque
 from PRODUTO_03
 where A03_codigo=p_a03_codigo;
 
 if v_estoque < p_a04_quantidade_item then
 signal sqlstate '45000' set message_text='Estoque insuficiente';
 end if;
 
 set v_valor_item = p_a04_quantidade_item * v_valor_unitario;
 
 -- Buscar o cliente e seu crédito
 select A01_codigo into v_cliente_codigo from PEDIDO_02 where A02_codigo = p_a02_codigo;
 select A01_credito into v_credito_cliente from CLIENTE_01 where A01_codigo = v_cliente_codigo;
 
 -- Validar crédito
 if v_credito_cliente < v_valor_item then
 signal sqlstate '45000' set message_text='Credito insuficiente para realizar a compra';
 end if;
 
 insert into ITEM_04(A02_codigo,A03_codigo,A04_quantidade_item,A04_valor_item)
 values(p_a02_codigo,p_a03_codigo,p_a04_quantidade_item,v_valor_item);
 
 update PRODUTO_03
 set A03_quantidade_estoque = A03_quantidade_estoque - p_a04_quantidade_item
 where A03_codigo=p_a03_codigo;
 
 -- Subtrair o crédito do cliente
 update CLIENTE_01
 set A01_credito = A01_credito - v_valor_item
 where A01_codigo = v_cliente_codigo;
 
 call PROC_CALC_TOTAL_PEDIDO_02(p_a02_codigo);
 commit;
end $$

create procedure PROC_SEL_ITEM_04()
begin
 select i.A04_codigo,i.A02_codigo,i.A03_codigo,i.A04_quantidade_item,i.A04_valor_item,p.A03_nome
 from ITEM_04 i
 inner join PRODUTO_03 p on i.A03_codigo=p.A03_codigo
 order by i.A02_codigo,i.A04_codigo;
end $$

create procedure PROC_SEL_ITEM_PEDIDO_04(in p_a02_codigo int)
begin
 select i.A04_codigo,i.A02_codigo,i.A03_codigo,i.A04_quantidade_item,i.A04_valor_item,p.A03_nome
 from ITEM_04 i
 inner join PRODUTO_03 p on i.A03_codigo=p.A03_codigo
 where i.A02_codigo=p_a02_codigo
 order by i.A04_codigo;
end $$

create procedure PROC_SEL_ITEM_ID_04(
 in p_a04_codigo int,
 in p_a02_codigo int,
 in p_a03_codigo int
)
begin
 select A04_codigo,A02_codigo,A03_codigo,A04_quantidade_item,A04_valor_item
 from ITEM_04
 where A04_codigo=p_a04_codigo
 and A02_codigo=p_a02_codigo
 and A03_codigo=p_a03_codigo;
end $$

create procedure PROC_DEL_ITEM_04(
 in p_a04_codigo int,
 in p_a02_codigo int,
 in p_a03_codigo int
)
begin
 declare v_quantidade int;
 declare v_valor_item decimal(10,2);
 declare v_cliente_codigo int;
 
 select A04_quantidade_item, A04_valor_item
 into v_quantidade, v_valor_item
 from ITEM_04
 where A04_codigo=p_a04_codigo
 and A02_codigo=p_a02_codigo
 and A03_codigo=p_a03_codigo;
 
 -- Buscar o cliente
 select A01_codigo into v_cliente_codigo from PEDIDO_02 where A02_codigo = p_a02_codigo;
 
 delete from ITEM_04
 where A04_codigo=p_a04_codigo
 and A02_codigo=p_a02_codigo
 and A03_codigo=p_a03_codigo;
 
 update PRODUTO_03
 set A03_quantidade_estoque = A03_quantidade_estoque + v_quantidade
 where A03_codigo=p_a03_codigo;
 
 -- Devolver o crédito ao cliente
 update CLIENTE_01
 set A01_credito = A01_credito + v_valor_item
 where A01_codigo = v_cliente_codigo;
 
 call PROC_CALC_TOTAL_PEDIDO_02(p_a02_codigo);
 commit;
end $$

create procedure PROC_UPD_ITEM_04(
 in p_a04_codigo int,
 in p_a02_codigo int,
 in p_a03_codigo int,
 in p_a04_quantidade_item int
)
begin
 declare v_quantidade_antiga int;
 declare v_estoque_atual int;
 declare v_valor_unitario decimal(10,2);
 declare v_valor_item decimal(10,2);
 declare v_diferenca int;
 declare v_diferenca_valor decimal(10,2);
 declare v_cliente_codigo int;
 declare v_credito_cliente decimal(10,2);
 
 if p_a04_quantidade_item <= 0 then
 signal sqlstate '45000' set message_text='Quantidade do item deve ser maior que zero';
 end if;
 
 select A04_quantidade_item
 into v_quantidade_antiga
 from ITEM_04
 where A04_codigo=p_a04_codigo
 and A02_codigo=p_a02_codigo
 and A03_codigo=p_a03_codigo;
 
 select A03_valor_unitario,A03_quantidade_estoque
 into v_valor_unitario,v_estoque_atual
 from PRODUTO_03
 where A03_codigo=p_a03_codigo;
 
 set v_diferenca = p_a04_quantidade_item - v_quantidade_antiga;
 
 if v_diferenca > v_estoque_atual then
 signal sqlstate '45000' set message_text='Estoque insuficiente para atualizar item';
 end if;
 
 set v_diferenca_valor = v_diferenca * v_valor_unitario;
 
 -- Buscar o cliente e seu crédito
 select A01_codigo into v_cliente_codigo from PEDIDO_02 where A02_codigo = p_a02_codigo;
 select A01_credito into v_credito_cliente from CLIENTE_01 where A01_codigo = v_cliente_codigo;
 
 -- Validar crédito se o valor aumentar
 if v_diferenca_valor > 0 and v_credito_cliente < v_diferenca_valor then
 signal sqlstate '45000' set message_text='Credito insuficiente para atualizar item';
 end if;
 
 set v_valor_item = p_a04_quantidade_item * v_valor_unitario;
 
 update ITEM_04
 set A04_quantidade_item=p_a04_quantidade_item,
 A04_valor_item=v_valor_item
 where A04_codigo=p_a04_codigo
 and A02_codigo=p_a02_codigo
 and A03_codigo=p_a03_codigo;
 
 update PRODUTO_03
 set A03_quantidade_estoque = A03_quantidade_estoque - v_diferenca
 where A03_codigo=p_a03_codigo;
 
 -- Atualizar crédito do cliente
 update CLIENTE_01
 set A01_credito = A01_credito - v_diferenca_valor
 where A01_codigo = v_cliente_codigo;
 
 call PROC_CALC_TOTAL_PEDIDO_02(p_a02_codigo);
 commit;
end $$

delimiter ;

insert into CLIENTE_01(A01_nome,A01_endereco,A01_telefone,A01_cpf,A01_credito)
values('Maria Silva','Rua A','11999999999','12345678901',1000.00);

insert into PRODUTO_03(A03_nome,A03_valor_unitario,A03_quantidade_estoque)
values('Teclado',120.00,10),('Mouse',80.00,15),('Monitor',900.00,5);

commit;
