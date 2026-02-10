USE [GestaoClientes]
GO

/****** Object:  Table [dbo].[Audit_clientes]    Script Date: 06/02/2026 09:58:21 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Audit_clientes](
	[Id_log] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[Modifica_por] [varchar](100) NULL,
	[Data_hora] [datetime] NULL,
	[accao] [varchar](225) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id_log] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

