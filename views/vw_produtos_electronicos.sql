USE [GestaoClientes]
GO

/****** Object:  View [dbo].[vw_Electronicos]    Script Date: 06/02/2026 10:13:28 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create view [dbo].[vw_Electronicos]
as 
select * from Produto p
where p.Id_categoria = 1
GO

