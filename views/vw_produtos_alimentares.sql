USE [GestaoClientes]
GO

/****** Object:  View [dbo].[vw_Alimentares]    Script Date: 06/02/2026 10:13:55 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create view [dbo].[vw_Alimentares]
as 
select * from Produto as p
where p.Id_categoria = 2
GO

