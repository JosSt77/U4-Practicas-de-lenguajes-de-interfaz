; Materia: Lenguajes de Interfaz
; Alumno: Sotelo Izaguirre José Ángel
; Horario: 10-11
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 2. Programación Híbrida
; Descripción: Procedimiento en ensamblador que suma dos enteros con signo recibidos como
; parámetros. Se llama desde un programa en C (main.c) y regresa el resultado en EAX.

.model flat, stdcall ; Modelo de memoria plano y convención stdcall (la misma que declara el C)

.data
option casemap:none ; Distingue mayúsculas y minúsculas para que el nombre coincida con el de C

.code

; Procedimiento Sumar
; Recibe: primero y segundo (SDWORD) por la pila
; Devuelve: EAX = primero + segundo
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD ; PUBLIC lo hace visible para el programa en C
	mov eax, primero ; EAX = primer número
	add eax, segundo ; EAX = EAX + segundo número

	ret ; Regresa a C; el resultado queda en EAX
Sumar ENDP

END