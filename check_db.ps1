$connString = 'Server=tcp:servidor-proyecto.database.windows.net,1433;Initial Catalog=Huellitas;Persist Security Info=False;User ID=AdminProyecto;Password=Admin123;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'
$connection = New-Object System.Data.SqlClient.SqlConnection($connString)
try {
    $connection.Open()
    $command = $connection.CreateCommand()
    $command.CommandText = "SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS ORDER BY TABLE_NAME, ORDINAL_POSITION"
    $reader = $command.ExecuteReader()
    while ($reader.Read()) {
        Write-Output "$($reader.GetString(0)).$($reader.GetString(1)) ($($reader.GetString(2)))"
    }
} catch {
    Write-Error $_.Exception.Message
} finally {
    if ($connection -and $connection.State -eq 'Open') { $connection.Close() }
}
