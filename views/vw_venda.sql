USE [GestaoClientes]
GO

/****** Object:  View [dbo].[vw_Vendas]    Script Date: 06/02/2026 10:12:47 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create view [dbo].[vw_Vendas]
as
select c.Nome, p.Nome_produto, co.Quantidade, co.ValorTotal
from Compras as co
inner join Clientes c on c.Id_Cliente = co.Id_Cliente
inner join Produto p on p.Id_produto = co.Id_Produto;
GO

