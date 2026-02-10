USE [GestaoClientes]
GO

/****** Object:  Table [dbo].[Produto]    Script Date: 06/02/2026 09:53:28 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Produto](
	[Id_produto] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[Id_categoria] [int] NULL,
	[Id_fornecedor] [int] NULL,
	[Nome_produto] [varchar](100) NOT NULL,
	[Quantidade] [int] NOT NULL,
	[Preco_fornecedor] [decimal](10, 2) NOT NULL,
	[Preco_unitario] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id_produto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Produto]  WITH CHECK ADD FOREIGN KEY([Id_categoria])
REFERENCES [dbo].[Categoria] ([Id_categoria])
GO

ALTER TABLE [dbo].[Produto]  WITH CHECK ADD FOREIGN KEY([Id_fornecedor])
REFERENCES [dbo].[Fornecedor] ([id_fornecedor])
GO

