# Script de inicio de sesión - Bosque Mare Nostrum
# Se ejecuta automáticamente al iniciar sesión en el dominio

$usuario = $env:USERNAME
$servidor = "MASTER-MARENOST"

# Desconectar unidades previas para evitar conflictos
Net Use F: /delete /y 2>$null
Net Use G: /delete /y 2>$null
Net Use H: /delete /y 2>$null
Net Use I: /delete /y 2>$null

# Obtener los grupos del usuario actual sin necesidad del módulo AD
$grupos = ([System.Security.Principal.WindowsIdentity]::GetCurrent()).Groups | ForEach-Object {
    $_.Translate([System.Security.Principal.NTAccount]).Value
}

# Mapear unidades según el grupo/departamento del usuario
if ($grupos -like "*Dep-Direccion*") {
    Net Use F: \\$servidor\Dep-Direccion /persistent:yes
    Net Use G: \\$servidor\Dep-Logistica /persistent:yes
    Net Use H: \\$servidor\Dep-Investigacion /persistent:yes
    Net Use I: \\$servidor\Dep-SeguridadAdministracion /persistent:yes
    $mensaje = "Usuario $usuario, la unidad F: es tu directorio del departamento Direccion en modo lectura/escritura y las unidades G:, H: e I: corresponden al resto de departamentos en solo lectura."
}
elseif ($grupos -like "*Dep-Logistica*") {
    Net Use F: \\$servidor\Dep-Logistica /persistent:yes
    Net Use G: \\$servidor\Dep-Direccion /persistent:yes
    Net Use H: \\$servidor\Dep-Investigacion /persistent:yes
    Net Use I: \\$servidor\Dep-SeguridadAdministracion /persistent:yes
    $mensaje = "Usuario $usuario, la unidad F: es tu directorio del departamento Logistica en modo lectura/escritura y las unidades G:, H: e I: corresponden al resto de departamentos en solo lectura."
}
elseif ($grupos -like "*Dep-Investigacion*") {
    Net Use F: \\$servidor\Dep-Investigacion /persistent:yes
    Net Use G: \\$servidor\Dep-Direccion /persistent:yes
    Net Use H: \\$servidor\Dep-Logistica /persistent:yes
    Net Use I: \\$servidor\Dep-SeguridadAdministracion /persistent:yes
    $mensaje = "Usuario $usuario, la unidad F: es tu directorio del departamento Investigacion en modo lectura/escritura y las unidades G:, H: e I: corresponden al resto de departamentos en solo lectura."
}
elseif ($grupos -like "*Dep-SeguridadAdministracion*") {
    Net Use F: \\$servidor\Dep-SeguridadAdministracion /persistent:yes
    Net Use G: \\$servidor\Dep-Direccion /persistent:yes
    Net Use H: \\$servidor\Dep-Logistica /persistent:yes
    Net Use I: \\$servidor\Dep-Investigacion /persistent:yes
    $mensaje = "Usuario $usuario, la unidad F: es tu directorio del departamento Seguridad y Administracion en modo lectura/escritura y las unidades G:, H: e I: corresponden al resto de departamentos en solo lectura."
}

# Mostrar mensaje de notificación al usuario
msg * $mensaje
