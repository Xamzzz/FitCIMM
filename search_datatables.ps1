$files = Get-ChildItem -Path C:\Users\Lenovo\Downloads\AppHuellitasAlRescateProyectoo\AppHuellitasAlRescateProyecto -Recurse -Include *.cs, *.aspx
foreach ($f in $files) {
    $lines = Get-Content $f.FullName
    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($lines[$i] -match 'DataTable') {
            Write-Output "$($f.FullName.Replace('C:\Users\Lenovo\Downloads\AppHuellitasAlRescateProyectoo\AppHuellitasAlRescateProyecto\', '')):$($i+1): $($lines[$i].Trim())"
        }
    }
}
