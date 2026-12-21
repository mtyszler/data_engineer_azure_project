--  Define the file format

IF NOT EXISTS (SELECT * FROM sys.external_file_formats
               WHERE name = 'commadelimfileformats')
CREATE EXTERNAL FILE FORMAT [commadelimfileformats]
WITH (
    FORMAT_TYPE = DELIMITEDTEXT,
    FORMAT_OPTIONS (
        FIELD_TERMINATOR = ',',
        USE_TYPE_DEFAULT = FALSE,
        FIRST_ROW = 2
    )
);
GO

-- Define the data source
IF NOT EXISTS (SELECT * FROM sys.external_data_sources WHERE name = 'payroll_summary')
    CREATE EXTERNAL DATA SOURCE [payroll_summary]
    WITH (
        LOCATION = 'abfss://mynyccontainer@mtstorageaccount.dfs.core.windows.net/'
    )
GO

SELECT *
FROM OPENROWSET(
    BULK 'dirstaging/*.csv',
    DATA_SOURCE = 'payroll_summary',
    FORMAT = 'CSV',
    PARSER_VERSION = '2.0'
) AS rows;
