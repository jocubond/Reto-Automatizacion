# language: es

@dashboard
Característica: Dashboard de Gastos
Como usuario autenticado
Quiero ver mi tabla de transacciones y balances
Para gestionar mis finanzas

Antecedentes:
Dado que estoy logueado en la aplicacion

@transacciones
Escenario: Verificar cantidad de transacciones
Entonces debo ver exactamente 6 transacciones en la tabla

@transacciones_negativo
Escenario: Verificar que no hay mas de 6 transacciones
Entonces no debo ver mas de 6 transacciones en la tabla

@balance
Escenario: Verificar balance total
Entonces el balance total debe ser "350"

@balance_negativo
Escenario: Verificar que el balance no es cero
Entonces el balance total no debe ser "0"

@credito
Escenario: Verificar credito disponible
Entonces el credito disponible debe ser "17,800"

@credito_negativo
Escenario: Verificar que el credito disponible no es cero
Entonces el credito disponible no debe ser "0"

@colores
Escenario: Verificar valores positivos en verde
Entonces los valores positivos deben mostrarse en color verde

@colores
Escenario: Verificar valores negativos en rojo
Entonces los valores negativos deben mostrarse en color rojo

