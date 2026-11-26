; Materia: Lenguajes de Interfaz
; Alumno: Sotelo Izaguirre José Ángel
; Horario: 10-11
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 03 - Detección de USB
; Descripción: Muestra las unidades lógicas disponibles (A: a Z:) usando la función GetLogicalDrives
; de Windows. Cada vez que se presiona una tecla se actualiza la lista, por lo que se puede conectar
; o quitar una USB y ver el cambio. Si la función falla se muestra un mensaje de error. El programa
; termina al presionar ESC.

INCLUDE Irvine32.inc
GetLogicalDrives PROTO STDCALL ; Función de Windows que devuelve en EAX una máscara de bits de unidades

.data
titulo BYTE "Unidades Disponibles", 0
aviso BYTE "Conecta o quita la usb y presiona una tecla", 0
salir BYTE "Presione ESC para terminar el programa", 0
mensajeError BYTE "No se encontro ningun dispositivo", 0
unidad BYTE "A:\", 0 ; Se modifica la primera letra para recorrer de A a Z
mascara DWORD ? ; Guarda la máscara de unidades (bit 0 = A, bit 1 = B, ...)

.code
main PROC

	Actualizar:
	;BLOQUE 1: TÍTULO
	call Clrscr
	mov edx, OFFSET titulo
	call WriteString
	call Crlf

	;BLOQUE 2: CONSULTA DE UNIDADES
	INVOKE GetLogicalDrives ; EAX = máscara de unidades; 0 si la función falló
	cmp eax, 0
	je ErrorLectura ; Si EAX = 0 salta al mensaje de error

	mov mascara, eax
	mov unidad, 'A' ; Se empieza a revisar desde la unidad A

	;BLOQUE 3: RECORRIDO DE LA MÁSCARA
	Revisar:
	test mascara, 1 ; Revisa el bit 0: 1 = la unidad existe
	jz Siguiente ; Si es 0, no se imprime

	mov edx, OFFSET unidad
	call WriteString ; Imprime la unidad, por ejemplo C:\
	call Crlf

	Siguiente:
		shr mascara, 1 ; Recorre la máscara para revisar la siguiente unidad
		inc unidad ; Pasa a la siguiente letra

		cmp unidad, 'Z'
		jbe Revisar ; Repite mientras la letra sea menor o igual a Z

		jmp Esperar ; Salta el mensaje de error porque la consulta fue correcta

	;BLOQUE 4: MENSAJE DE ERROR
	ErrorLectura:
		mov edx, OFFSET mensajeError
		call WriteString
		call Crlf

	;BLOQUE 5: ESPERA DE TECLA
	Esperar:
		mov edx, OFFSET aviso
		call WriteString
		call Crlf

		mov edx, OFFSET salir
		call WriteString
		call Crlf

		call ReadChar ; Espera una tecla; AL contiene su código

		cmp al, 27 ; 27 = ESC
		jne Actualizar ; Si no es ESC, vuelve a consultar las unidades

	exit

main ENDP
END main