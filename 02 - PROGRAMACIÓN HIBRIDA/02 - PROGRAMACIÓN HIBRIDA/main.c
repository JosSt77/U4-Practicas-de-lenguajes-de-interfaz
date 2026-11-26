// Materia: Lenguajes de Interfaz
// Alumno: Sotelo Izaguirre José Ángel
// Horario: 10-11
// Docente: Dr. José Luis Medina Jiménez
// Práctica: 2. Programación Híbrida
// Descripción: Programa en C que llama al procedimiento Sumar escrito en ensamblador
// y muestra el resultado en consola.

#include <stdio.h>

// Llamado del procedimiento de ensamblador
int _stdcall Sumar(int primero, int segundo);

int main(void) {
    int primero = 40;  // Primer número a sumar
    int segundo = 20;  // Segundo número a sumar

    int resultado = Sumar(primero, segundo); // Llama a Sumar; el resultado llega desde EAX

    printf("Resultado: %d", resultado); // Imprime 60

    return 0;
}