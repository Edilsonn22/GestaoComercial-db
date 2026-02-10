USE [GestaoClientes]
GO

/****** Object:  StoredProcedure [dbo].[sp_movimentacoes]    Script Date: 06/02/2026 10:07:09 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE procedure [dbo].[sp_movimentacoes]
	@Id_produto int,
	@Tipo varchar(100),
	@Quantidade int,
	@Preco	decimal(10,2),
	@Obs	varchar(225)
as 
begin
	set nocount on;

begin try
begin tran
	if @Tipo in ('Saida','Venda') and 
	(select Quantidade from Produto where Id_produto = @Id_produto) < @Quantidade
	begin 
		raiserror('Estoque insuficiente',16, 1);
		return;
	end

	if @Tipo in ('Saida','Venda') 
	begin
		update Produto
		set Quantidade = Quantidade - @Quantidade
		where Id_produto = @Id_produto;
	end

	else if (@Tipo = 'Entrada')
	begin
		update Produto
		set Quantidade = Quantidade + @Quantidade
		where Id_produto = @Id_produto;
	end
	else
	begin
		raiserror('Tipo de Movimentacao invalida',16, 1);
		return;
	end

	insert into Movimentacoes (Id_produto, Tipo, Quantidade, Preco, obs)
	values(@Id_produto, @Tipo, @Quantidade, @Preco,@Obs);

		commit tran;
end try
begin catch
	rollback tran;
	declare @Msg nvarchar(4000) = error_message();
	raiserror('Erro ao registar a movimentacao: %s',16, 1,@Msg);
end catch
end;

exec sp_movimentacoes
	@Id_produto = 3,
	@Tipo = 'Saida',
	@Quantidade = 50,
	@preco = 500,
	@Obs = 'SOLD'
GO

