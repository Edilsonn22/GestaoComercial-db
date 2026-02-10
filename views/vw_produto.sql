USE [GestaoClientes]
GO

/****** Object:  View [dbo].[vw_Produtos]    Script Date: 06/02/2026 10:11:24 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create view [dbo].[vw_Produtos]
as
select p.Nome_produto, c.Nome, p.Quantidade
from Produto as p
inner join Categoria c on c.Id_categoria = p.Id_categoria
inner join Fornecedor f on f.id_fornecedor = p.Id_fornecedor;
GO

