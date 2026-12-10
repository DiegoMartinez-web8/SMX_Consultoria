Write-Host "BIENVENIDO AL SISTEMA DE REGISTRO DE TRIADA SPORT"
Write-Host ""

try {
    $equipo = Read-Host "Nombre del equipo informatico"
    $empleado = Read-Host "Nombre del empleado responsable"
    $departamento = Read-Host "Departamento al que pertenece (Administracion, Comercial o Logistica)"
    [int]$memoriaram = Read-Host "Cantidad de memoria RAM instalada (en GB)"

    if ($equipo -eq "" -or $empleado -eq "") {
        throw "El nombre del equipo y el del empleado no deben de estar vacios"
    }

    if ($memoriaram -le 0) {
        throw "La cantidad de memoria RAM tiene que ser un numero valido y mayor que 0"
    }
    
    if ($memoriaram -lt 8) {
        $estadoRam = "El equipo tiene poca memoria RAM"
    }
    elseif ($memoriaram -ge 8 -and $memoriaram -le 16) {
        $estadoRam = "Memoria RAM adecuada"
    }
    else {
        $estadoRam = "El equipo dispone de una cantidad elevada de memoria RAM"
    }

    Write-Host ""
    Write-Host "REGISTRO DE EQUIPO - TRIADA SPORT"
    Write-Host "Nombre del equipo: $equipo"
    Write-Host "Empleado responsable: $empleado"
    Write-Host "Departamento: $departamento"
    Write-Host "Memoria RAM: $memoriaram GB"
    Write-Host "Estado de memoria: $estadoRam"
}
catch {
    Write-Host ""
    Write-Host "Algun dato no es correcto" -ForegroundColor Red
    Write-Host "Motivo: $_" -ForegroundColor Yellow
}