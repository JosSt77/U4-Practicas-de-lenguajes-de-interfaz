; Materia: Lenguajes de Interfaz
; Alumno: Sotelo Izaguirre José Ángel
; Horario: 10-11
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 01 - Manipulación de Color y Texto
; Descripción: Cambia el color de la consola a azul, reescribe ABCD en blanco, reemplaza CD
; por XY en blanco y después regresa al azul para el resto de la consola.

INCLUDE Irvine32.inc

.data
aviso BYTE "Presiona una tecla para avanzar", 0
textoInicial BYTE "ABCD", 0
reemplazo BYTE "XY", 0

.code
main PROC

	;BLOQUE 1: FONDO AZUL Y AVISO
	mov eax, yellow + (blue*16) ; Letras amarillas sobre fondo azul
	call SetTextColor
	call Clrscr

	mov edx, OFFSET aviso
	call WriteString
	call ReadChar

	;BLOQUE 2: ABCD EN AZUL
	mov dl, 64 ; Columna
	mov dh, 2 ; Fila
	call Gotoxy

	mov edx, OFFSET textoInicial
	call WriteString
	call ReadChar

	;BLOQUE 3: ABCD EN BLANCO
	mov eax, black + (white*16) ; Letras negras sobre fondo blanco
	call SetTextColor

	mov dl, 64 ; Se regresa a la misma posición de ABCD
	mov dh, 2
	call Gotoxy

	mov edx, OFFSET textoInicial
	call WriteString ; Se reescribe solo ABCD
	call ReadChar

	;BLOQUE 4: REEMPLAZO DE CD POR XY EN BLANCO
	mov dl, 66 ; Columna de la C (64 + 2)
	mov dh, 2
	call Gotoxy ; El cursor se coloca sobre CD

	mov edx, OFFSET reemplazo
	call WriteString ; XY sobrescribe CD y conserva el color blanco

	;BLOQUE 5: TODO LO DEMÁS EN AZUL
	mov eax, yellow + (blue*16) ; Se restaura el azul
	call SetTextColor ; Lo que se escriba después de XY ya sale en azul
	call ReadChar

	exit

main ENDP
END main