USE [GestaoClientes]
GO

/****** Object:  StoredProcedure [dbo].[sp_registarCompras]    Script Date: 06/02/2026 10:05:51 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[sp_registarCompras]
	@Id_Cliente int,
	@Id_Produto int,
	@Quantidade int
AS
BEGIN
		set nocount on;

begin try
begin tran
		declare @Preco_unitario decimal(10,2)
		declare @ValorTotal decimal(10,2)
	
	if not exists(select 1 from Clientes where Id_Cliente = @Id_Cliente)
	begin
		raiserror('O cliente nao esta registado!',16,1)
	end

	if not exists(select 1 from Produto where Id_produto = @Id_Produto)
	begin
		raiserror('O produto nao existe na lista de produtos!',16,1)
	end
	

	if(@Quantidade <= 0)
	begin
		raiserror('Quantidade deve ser maior que zero!',16,1)
	end

	select	@Preco_unitario = Preco_unitario
	from Produto
	where Id_produto = @Id_Produto;

	set @ValorTotal = @Quantidade * @Preco_unitario;

	insert into Compras(Id_Cliente, Id_Produto,DataCompra, Quantidade, ValorTotal)
	values(@Id_Cliente, @Id_Produto, Getdate(), @Quantidade, @ValorTotal)

		update Produto
	set Quantidade = Quantidade - @Quantidade
	where Id_produto = @Id_Produto
	

	insert into Movimentacoes(Id_produto, Tipo, Quantidade, Preco, Obs)
	values(@Id_Produto,'Venda', @Quantidade, @ValorTotal, 'Produto vendido!');

		commit;

		Print'Compra registada com sucesso!'
	
end try
begin catch
		rollback;
		print'Erro ao adicionar a compra' + error_message();
end catch
end;
GO

