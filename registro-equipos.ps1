# Actividad 3 - Registro de equipos de TRIADA SPORT
# Autores: Julián Gaviria y Nicolás Muñoz
# 2º SMX

try {

    # Mensaje de bienvenida
    Write-Host "======================================"
    Write-Host " Bienvenido al sistema de registro de"
    Write-Host " equipos de TRIADA SPORT"
    Write-Host "======================================"
    Write-Host ""

    # Pedimos los datos y los guardamos en variables
    $equipo = Read-Host "Nombre del equipo"
    $empleado = Read-Host "Nombre del empleado responsable"
    $departamento = Read-Host "Departamento (Administración, Comercial o Logística)"
    $ramTexto = Read-Host "Memoria RAM instalada (en GB)"

    # Comprobamos que el equipo y el empleado no estén vacíos
    if ($equipo -eq "") {
        throw "No has escrito el nombre del equipo"
    }

    if ($empleado -eq "") {
        throw "No has escrito el nombre del empleado"
    }

    # Comprobamos que el departamento sea uno de los tres
    if ($departamento -ne "Administración" -and $departamento -ne "Comercial" -and $departamento -ne "Logística") {
        throw "El departamento tiene que ser Administración, Comercial o Logística"
    }

    # Pasamos la RAM de texto a número. Si escriben letras da error
    try {
        $ram = [int]$ramTexto
    }
    catch {
        throw "La RAM tiene que ser un número"
    }

    # La RAM tiene que ser mayor que 0
    if ($ram -le 0) {
        throw "La RAM tiene que ser mayor que 0"
    }

    # Mensaje según la RAM
    if ($ram -lt 8) {
        $estado = "Poca memoria RAM."
    }
    elseif ($ram -le 16) {
        $estado = "Memoria RAM adecuada."
    }
    else {
        $estado = "Cantidad elevada de memoria RAM."
    }

    # Ficha final
    Write-Host ""
    Write-Host "REGISTRO DE EQUIPO - TRIADA SPORT"
    Write-Host "Nombre del equipo: $equipo"
    Write-Host "Empleado responsable: $empleado"
    Write-Host "Departamento: $departamento"
    Write-Host "Memoria RAM: $ram GB"
    Write-Host "Estado de memoria: $estado"

}
catch {
    # Si algo falla sale este mensaje
    Write-Host ""
    Write-Host "ERROR: " $_.Exception.Message -ForegroundColor Red
    Write-Host "El equipo no se ha registrado, vuelve a ejecutar el programa."
}