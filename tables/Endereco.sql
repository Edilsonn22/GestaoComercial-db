USE [GestaoClientes]
GO

/****** Object:  Table [dbo].[Endereco]    Script Date: 06/02/2026 09:52:50 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Endereco](
	[Id_Endereco] [int] IDENTITY(1,1) NOT NULL,
	[Id_Cliente] [int] NULL,
	[Bairo] [varchar](100) NULL,
	[Cidade] [varchar](100) NULL,
	[Provincia] [varchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id_Endereco] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Endereco]  WITH CHECK ADD FOREIGN KEY([Id_Cliente])
REFERENCES [dbo].[Clientes] ([Id_Cliente])
GO

