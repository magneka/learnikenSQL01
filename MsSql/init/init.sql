USE [master];
GO

IF NOT EXISTS (SELECT * FROM sys.sql_logins WHERE name = 'newuser')
BEGIN
    CREATE LOGIN [newuser] WITH PASSWORD = '#password123sdJwnwlk', CHECK_POLICY = OFF;
    ALTER SERVER ROLE [sysadmin] ADD MEMBER [newuser];
END
GO

IF NOT EXISTS (SELECT * FROM sys.sql_logins WHERE name = 'learnikenuser')
BEGIN
    PRINT 'Creating LearnikenUser login';    
    PRINT %LEARNIKEN_USER%;
    PRINT 'LEARNIKEN_PASSWORD = %LEARNIKEN_PASSWORD%';
    CREATE LOGIN [%LEARNIKEN_USER%] WITH PASSWORD = '%LEARNIKEN_PASSWORD%', CHECK_POLICY = OFF;
    ALTER SERVER ROLE [sysadmin] ADD MEMBER [LearnikenUser];
END
GO

CREATE TABLE MyTable(
  Id nvarchar(max),
  Value nvarchar(max)
);
GO