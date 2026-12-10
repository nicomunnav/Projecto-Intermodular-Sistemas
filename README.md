# Projecto-Intermodular-Sistemas
# Registro de equipos - TRIADA SPORT

Grupo: Julián Gaviria y Nicolás Muñoz

## Variables que hemos usado
- $equipo: guarda el nombre del equipo.
- $empleado: guarda el nombre del empleado responsable.
- $departamento: guarda el departamento (Administración, Comercial o Logística).
- $ramTexto: la RAM que escribe el usuario. Como Read-Host siempre devuelve texto, la guardamos así primero.
- $ram: la RAM ya pasada a número para poder compararla.
- $estado: guarda el mensaje que sale según la RAM.

## Condiciones
- Si el nombre del equipo o del empleado está vacío, da error.
- Si el departamento no es uno de los tres, da error.
- Si la RAM es 0 o menor, da error.
- Para el mensaje de la RAM usamos if, elseif y else:
- Menos de 8 GB: poca memoria RAM.
- Entre 8 y 16 GB: memoria RAM adecuada.
- Más de 16 GB: cantidad elevada de memoria RAM.

## Gestión de errores
Hemos metido todo el programa dentro de un try/catch. Cuando algún dato está
mal usamos throw para lanzar un error con un mensaje, y el catch de abajo lo
enseña en rojo y dice que el equipo no se ha registrado.
Además, la conversión de la RAM a número tiene su propio try/catch, porque si
el usuario escribe letras en vez de un número la conversión falla. Y todo esto lo sabemos gracias a la asginatura de Sonia SOR
