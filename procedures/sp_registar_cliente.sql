USE [GestaoClientes]
GO

/****** Object:  StoredProcedure [dbo].[RegistarTodosCliente]    Script Date: 06/02/2026 10:03:44 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[RegistarTodosCliente]

	@Nome	varchar(100),
	@Email	varchar(100),
	@Telefone	varchar(100),
	@Bairo	varchar(100),
	@Cidade	varchar(100),
	@Provincia	varchar(100)
AS
BEGIN 

	Set NOCOUNT ON;

	declare @NovoIdCliente int;

	if exists(select 1 from Clientes where Email = @Email)
	begin
		print'Cliente ja foi cadastrado'
		return;
	end


	begin tran
	begin try
		INSERT  into Clientes (Nome, Email, Telefone, DataCadrastro)
		values (@Nome, @Email, @Telefone, getdate());

		set @NovoIdCliente = SCOPE_IDENTITY();
	
	if exists(select 1 from endereco where Id_Cliente = @NovoIdCliente)
		begin
			print'O Cliente ja foi cadastrado com este Endereco'
			rollback tran
			return;
		end

		INSERT into Endereco (Id_Cliente,Bairo, Cidade, Provincia)
		values (@NovoIdCliente, @Bairo, @Cidade, @Provincia);

		commit tran

			print'Cliente e Endereco Registados com sucesso!'
	end try
	begin catch
		rollback tran
		print'Erro ao registar o Cliente e endereco' + error_message();
	end catch
END;
GO

