USE [GestaoClientes]
GO

/****** Object:  StoredProcedure [dbo].[sp_adicionarProduto]    Script Date: 06/02/2026 10:01:57 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE procedure [dbo].[sp_adicionarProduto]
	@Id_categoria int,
	@Id_fornecedor int,
	@Nome_produto varchar(100),
	@Quantidade int,
	@Preco_fornecedor decimal(10,2),
	@Preco_unitario decimal(10,2)
as 
begin
		set nocount on;
	if exists(select 1 from Produto where Nome_produto = @Nome_produto)
	begin
		print'Produto ja existente'
		return;
	end

	if(@Quantidade <= 0)
	begin
		print'O Estoque deve ser maior que zero!'
		return;
	end

	if(@Preco_fornecedor <= 0 or @Preco_unitario <= 0)
	begin
		print'Precos devem ser maiores que zero!'
		return;
	end

		insert into Produto(Id_categoria, Id_fornecedor, Nome_produto, Quantidade, Preco_fornecedor, Preco_unitario)
		values(@Id_categoria, @Id_fornecedor, @Nome_produto, @Quantidade, @Preco_fornecedor, @Preco_unitario)
		begin
			print'Produto adicionado com sucesso'
			return;
		end

		--update Produto
		--set Estq_actual = Estq_actual + @Quantidade
		--where Id_produto = Id_produto
end
GO

