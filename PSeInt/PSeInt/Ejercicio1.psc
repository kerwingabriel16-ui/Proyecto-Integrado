
Algoritmo CHICKEN_HEALTHY

    Definir opcion, edad, cantidadAves, i, totalRegistros Como Entero
    Definir pesoPromedio, porcionObjetivo, alimentoServido Como Real
    Definir diferencia, totalServido, totalObjetivo Como Real
    Definir historialEdad, historialAves Como Entero
    Definir historialObjetivo, historialServido, historialDiferencia Como Real
    Definir tablaNutricional Como Real

    Dimension tablaNutricional[6,3]
    Dimension historialEdad[100]
    Dimension historialAves[100]
    Dimension historialObjetivo[100]
    Dimension historialServido[100]
    Dimension historialDiferencia[100]

    totalRegistros <- 0
    totalServido <- 0
    totalObjetivo <- 0
    edad <- 0
    pesoPromedio <- 0
    cantidadAves <- 0

    // Tabla nutricional: edad, peso de referencia y porcion base
    tablaNutricional[1,1] <- 1
    tablaNutricional[1,2] <- 160
    tablaNutricional[1,3] <- 25

    tablaNutricional[2,1] <- 2
    tablaNutricional[2,2] <- 400
    tablaNutricional[2,3] <- 50

    tablaNutricional[3,1] <- 3
    tablaNutricional[3,2] <- 850
    tablaNutricional[3,3] <- 85

    tablaNutricional[4,1] <- 4
    tablaNutricional[4,2] <- 1400
    tablaNutricional[4,3] <- 120

    tablaNutricional[5,1] <- 5
    tablaNutricional[5,2] <- 2100
    tablaNutricional[5,3] <- 150

    tablaNutricional[6,1] <- 6
    tablaNutricional[6,2] <- 2900
    tablaNutricional[6,3] <- 175

    Repetir
        Escribir "===================================="
        Escribir "          CHICKEN HEALTHY"
        Escribir "     SISTEMA DE ALIMENTACION"
        Escribir "===================================="
        Escribir "1. Registrar datos del lote"
        Escribir "2. Consultar edad y peso"
        Escribir "3. Calcular porcion de alimento"
        Escribir "4. Simular dispensacion"
        Escribir "5. Consultar historial"
        Escribir "6. Mostrar resumen"
        Escribir "7. Finalizar programa"
        Escribir "===================================="
        Escribir "Seleccione una opcion:"
        Leer opcion

        Segun opcion Hacer

            1:
                RegistrarDatos(edad, pesoPromedio, cantidadAves)

            2:
                Si cantidadAves > 0 Entonces
                    Escribir "Edad del lote: ", edad, " semanas"
                    Escribir "Peso promedio: ", pesoPromedio, " gramos"
                    Escribir "Cantidad de aves: ", cantidadAves
                SiNo
                    Escribir "Primero debe registrar los datos."
                FinSi

            3:
                Si cantidadAves > 0 Entonces
                    porcionObjetivo <- CalcularPorcion(edad, pesoPromedio, tablaNutricional)
                    Escribir "Porcion por ave: ", porcionObjetivo, " gramos"
                    Escribir "Porcion total del lote: ", porcionObjetivo * cantidadAves, " gramos"
                SiNo
                    Escribir "Primero debe registrar los datos."
                FinSi

            4:
                Si cantidadAves > 0 Entonces
                    porcionObjetivo <- CalcularPorcion(edad, pesoPromedio, tablaNutricional)
                    Escribir "Porcion objetivo del lote: ", porcionObjetivo * cantidadAves, " gramos"
                    Escribir "Ingrese la cantidad de alimento servido en gramos:"
                    Leer alimentoServido

                    Si alimentoServido >= 0 Entonces
                        diferencia <- alimentoServido - (porcionObjetivo * cantidadAves)

                        Si totalRegistros < 100 Entonces
                            totalRegistros <- totalRegistros + 1
                            historialEdad[totalRegistros] <- edad
                            historialAves[totalRegistros] <- cantidadAves
                            historialObjetivo[totalRegistros] <- porcionObjetivo * cantidadAves
                            historialServido[totalRegistros] <- alimentoServido
                            historialDiferencia[totalRegistros] <- diferencia

                            totalServido <- totalServido + alimentoServido
                            totalObjetivo <- totalObjetivo + (porcionObjetivo * cantidadAves)

                            Escribir "Dispensacion registrada correctamente."
                            Escribir "Diferencia: ", diferencia, " gramos"
                        SiNo
                            Escribir "El historial esta lleno."
                        FinSi
                    SiNo
                        Escribir "La cantidad no puede ser negativa."
                    FinSi
                SiNo
                    Escribir "Primero debe registrar los datos."
                FinSi

            5:
                Si totalRegistros > 0 Entonces
                    Para i <- 1 Hasta totalRegistros Hacer
                        Escribir "Registro numero: ", i
                        Escribir "Edad: ", historialEdad[i], " semanas"
                        Escribir "Cantidad de aves: ", historialAves[i]
                        Escribir "Alimento objetivo: ", historialObjetivo[i], " gramos"
                        Escribir "Alimento servido: ", historialServido[i], " gramos"
                        Escribir "Diferencia: ", historialDiferencia[i], " gramos"
                        Escribir "-----------------------------"
                    FinPara
                SiNo
                    Escribir "Todavia no existen dispensaciones registradas."
                FinSi

            6:
                Escribir "========== RESUMEN =========="
                Escribir "Total de dispensaciones: ", totalRegistros
                Escribir "Alimento total servido: ", totalServido, " gramos"
                Escribir "Alimento objetivo acumulado: ", totalObjetivo, " gramos"
                Escribir "============================="

            7:
                Escribir "Gracias por utilizar CHICKEN HEALTHY."

            De Otro Modo:
                Escribir "Opcion no valida. Intente nuevamente."

        FinSegun

        Escribir ""
    Hasta Que opcion = 7

FinAlgoritmo


SubProceso RegistrarDatos(edad Por Referencia, pesoPromedio Por Referencia, cantidadAves Por Referencia)

    Repetir
        Escribir "Ingrese la edad de las aves (1 a 6 semanas):"
        Leer edad
    Hasta Que edad >= 1 Y edad <= 6

    Repetir
        Escribir "Ingrese el peso promedio por ave en gramos (100 a 3200):"
        Leer pesoPromedio
    Hasta Que pesoPromedio >= 100 Y pesoPromedio <= 3200

    Repetir
        Escribir "Ingrese la cantidad de aves:"
        Leer cantidadAves
    Hasta Que cantidadAves > 0

    Escribir "Datos registrados correctamente."

FinSubProceso


Funcion porcion <- CalcularPorcion(edad, pesoPromedio, tablaNutricional)

    Definir porcion Como Real

    porcion <- tablaNutricional[edad,3] * (pesoPromedio / tablaNutricional[edad,2])

FinFuncion
