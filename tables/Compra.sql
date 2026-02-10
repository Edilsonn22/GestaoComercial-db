USE [GestaoClientes]
GO

/****** Object:  Table [dbo].[Compras]    Script Date: 06/02/2026 09:55:37 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Compras](
	[Id_Compra] [int] IDENTITY(1,1) NOT NULL,
	[Id_Cliente] [int] NULL,
	[Id_Produto] [int] NULL,
	[DataCompra] [varchar](100) NULL,
	[Quantidade] [int] NULL,
	[ValorTotal] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id_Compra] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Compras]  WITH CHECK ADD FOREIGN KEY([Id_Cliente])
REFERENCES [dbo].[Clientes] ([Id_Cliente])
GO

ALTER TABLE [dbo].[Compras]  WITH CHECK ADD FOREIGN KEY([Id_Produto])
REFERENCES [dbo].[Produto] ([Id_produto])
GO

