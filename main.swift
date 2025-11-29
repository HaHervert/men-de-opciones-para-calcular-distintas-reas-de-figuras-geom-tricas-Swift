import Foundation
// Importé Foundation porque trae funciones y tipos básicos que uso en el programa,
// por ejemplo Double.pi (π), pow() y la lectura por consola con readLine().


// Ahora voy a crear las funciones para calcular las áreas.
// Definí una función por cada figura para mantener el código ordenado y fácil de probar.
// Cada función recibe parámetros (números) y devuelve un Double para permitir decimales.

func areaCuadrado(lado: Double) -> Double {
    // Fórmula: lado * lado
    // Devuelve el área del cuadrado como Double.
    return lado * lado
}

func areaRectangulo(base: Double, altura: Double) -> Double {
    // Fórmula: base * altura
    return base * altura
}

func areaTriangulo(base: Double, altura: Double) -> Double {
    // Fórmula: (base * altura) / 2
    return (base * altura) / 2
}

func areaCirculo(radio: Double) -> Double {
    // Uso Double.pi para el valor de π y pow(radio, 2) para elevar al cuadrado.
    return Double.pi * pow(radio, 2)
}


// Función que muestra el menú en pantalla.
// Uso un string multilínea para que el menú se vea claro en consola.
func mostrarMenu() {
    print("""
========================================
       MENÚ DE ÁREAS GEOMÉTRICAS
========================================
1. Área del Cuadrado
2. Área del Rectángulo
3. Área del Triángulo
4. Área del Círculo
5. Salir
Seleccione una opción:
""")
}


// ----------------------- Programa principal -----------------------

// Creo una variable para guardar la opción del usuario.
// La inicializo en 0; el usuario elegirá un número del 1 al 5.
var opcion = 0

// Uso repeat-while para que el menú se muestre al menos una vez
// y se repita hasta que el usuario elija salir (opción 5).
repeat {
    mostrarMenu()

    // Leo la entrada del usuario con readLine().
    // Si hay entrada y se puede convertir a Int, la asigno a opcion.
    if let entrada = readLine(), let valor = Int(entrada) {
        opcion = valor
    } else {
        // Si no se pudo leer o convertir a entero, aviso y vuelvo a mostrar el menú.
        print("opción inválida. Intenta de nuevo.\n")
        continue // Vuelvo al inicio del bucle para mostrar el menú otra vez.
    }

    // Manejo cada caso del menú con switch.
    switch opcion {

    case 1:
        // Área del cuadrado
        print("\n--- Área del Cuadrado ---")
        print("Ingresa el valor del lado:")

        // Valido que lo ingresado pueda convertirse a Double.
        if let text = readLine(), let lado = Double(text) {
            let resultado = areaCuadrado(lado: lado)
            // Muestro el resultado. Uso interpolación para insertar el número en el texto.
            print("el área del cuadrado es: \(resultado)\n")
        } else {
            // Si no es un número válido, le digo al usuario que lo intente otra vez.
            print("entrada inválida para el lado. Asegúrate de ingresar un número.\n")
        }

    case 2:
        // Área del rectángulo
        print("\n--- Área del Rectángulo ---")
        print("Ingresa la base:")
        // Uso Double(readLine() ?? "") ?? 0 para evitar que el programa falle si la entrada es nil
        // (esto convierte a 0 cuando la entrada no es válida; lo acepto para no interrumpir el flujo).
        let base = Double(readLine() ?? "") ?? 0
        print("Ingresa la altura:")
        let altura = Double(readLine() ?? "") ?? 0

        let resultado = areaRectangulo(base: base, altura: altura)
        print("el área del rectángulo es: \(resultado)\n")

    case 3:
        // Área del triángulo
        print("\n--- Área del Triángulo ---")
        print("Ingresa la base:")
        let baseTri = Double(readLine() ?? "") ?? 0
        print("Ingresa la altura:")
        let alturaTri = Double(readLine() ?? "") ?? 0

        let resultadoTri = areaTriangulo(base: baseTri, altura: alturaTri)
        print("el área del triángulo es: \(resultadoTri)\n")

    case 4:
        // Área del círculo
        print("\n--- Área del Círculo ---")
        print("Ingresa el radio:")
        let radio = Double(readLine() ?? "") ?? 0

        let resultado = areaCirculo(radio: radio)
        print("el área del círculo es: \(resultado)\n")

    case 5:
        // Salir del programa
        print("\n Saliendo del programa...")

    default:
        // Cualquier número fuera del 1-5 se considera inválido.
        print(" opción no válida. Intenta nuevamente.\n")
    }

// El bucle continuará hasta que opcion sea igual a 5.
} while opcion != 5
