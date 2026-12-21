CREATE EXTERNAL TABLE [dbo].[NYC_Payroll_Summary](
[AgencyName] [varchar](50) NULL,
[FiscalYear] [int] NULL,
[TotalPaid] [float] NULL
)
WITH (
LOCATION = 'dirstaging/',
DATA_SOURCE = [payroll_summary],
FILE_FORMAT = [commadelimfileformats]
)
GO