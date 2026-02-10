USE [GestaoClientes]
GO

/****** Object:  Table [dbo].[Movimentacoes]    Script Date: 06/02/2026 09:56:39 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Movimentacoes](
	[Id_Mov] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[Id_produto] [int] NULL,
	[Tipo] [varchar](12) NULL,
	[Quantidade] [int] NULL,
	[Preco] [decimal](10, 2) NULL,
	[Obs] [varchar](225) NULL,
	[Status] [varchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id_Mov] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Movimentacoes] ADD  DEFAULT ('Concluido') FOR [Status]
GO

ALTER TABLE [dbo].[Movimentacoes]  WITH CHECK ADD FOREIGN KEY([Id_produto])
REFERENCES [dbo].[Produto] ([Id_produto])
GO

ALTER TABLE [dbo].[Movimentacoes]  WITH CHECK ADD CHECK  (([tipo]='Venda' OR [tipo]='Saida' OR [tipo]='Entrada'))
GO

