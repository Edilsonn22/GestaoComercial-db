USE [GestaoClientes]
GO

/****** Object:  View [dbo].[vw_Stoquebaixo]    Script Date: 06/02/2026 10:12:01 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create view [dbo].[vw_Stoquebaixo]
as 
select p.Nome_produto, c.Id_categoria, f.id_fornecedor, p.Quantidade
from Produto p
inner join Categoria c on c.Id_categoria = p.Id_categoria
inner join Fornecedor f on f.id_fornecedor = p.Id_fornecedor
where Quantidade <10;
GO

