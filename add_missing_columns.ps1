$connString = 'Server=tcp:servidor-proyecto.database.windows.net,1433;Initial Catalog=Huellitas;Persist Security Info=False;User ID=AdminProyecto;Password=Admin123;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'
$connection = New-Object System.Data.SqlClient.SqlConnection($connString)
try {
    $connection.Open()
    $command = $connection.CreateCommand()
    $command.CommandText = @"
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'Horario')
    ALTER TABLE Persona ADD Horario VARCHAR(250) NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'Titulo1')
    ALTER TABLE Persona ADD Titulo1 VARCHAR(250) NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'Titulo2')
    ALTER TABLE Persona ADD Titulo2 VARCHAR(250) NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'Titulo3')
    ALTER TABLE Persona ADD Titulo3 VARCHAR(250) NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'Titulo4')
    ALTER TABLE Persona ADD Titulo4 VARCHAR(250) NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'Habilidad1')
    ALTER TABLE Persona ADD Habilidad1 VARCHAR(250) NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'Habilidad2')
    ALTER TABLE Persona ADD Habilidad2 VARCHAR(250) NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'Habilidad3')
    ALTER TABLE Persona ADD Habilidad3 VARCHAR(250) NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'Habilidad4')
    ALTER TABLE Persona ADD Habilidad4 VARCHAR(250) NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'ManejaCanino')
    ALTER TABLE Persona ADD ManejaCanino BIT NULL;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[Persona]') AND name = 'ManejaFelino')
    ALTER TABLE Persona ADD ManejaFelino BIT NULL;
"@
    $command.ExecuteNonQuery()
    Write-Output "Successfully added missing columns to Persona table."
} catch {
    Write-Error $_.Exception.Message
} finally {
    if ($connection -and $connection.State -eq 'Open') { $connection.Close() }
}
