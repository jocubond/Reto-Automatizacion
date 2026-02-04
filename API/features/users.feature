                  # language: es
                  @api
                  Característica: API de Usuarios
                  Como desarrollador
                  Quiero interactuar con la API de usuarios
                  Para gestionar usuarios en el sistema

                  Antecedentes:
                  Dado que tengo acceso a la API

                  
                  #Crear usuario y extraer ID
                  
                  @crear_usuario
                  Escenario: Crear un nuevo usuario
                  Cuando envio una solicitud POST a "/users" con:
                  | name | Test User           |
                  | job  | Automation Engineer |
                  Entonces el codigo de estado debe ser 201
                  Y la respuesta debe contener "id"
                  Y la respuesta debe contener "name" con valor "Test User"
                  Y la respuesta debe contener "job" con valor "Automation Engineer"
                  Y la respuesta debe contener "createdAt"

                  
                  #Obtener usuario recien creado con ID capturado
                  # NOTA: Este escenario demuestra la limitacion de reqres.in
                  
                  @obtener_usuario_creado
                  Escenario: Obtener usuario recien creado por ID
                  Dado que creo un usuario con nombre "Test User" y trabajo "Automation Engineer"
                  Cuando intento obtener el usuario con el ID capturado
                  Entonces el codigo de estado debe ser 200
                  Y la respuesta debe contener datos del usuario
                  Y los datos deben coincidir con los enviados en el POST

                  
                  # VALIDACION DE CONTRATOS
                 
                  @contrato_post
                  Escenario: Validar contrato de respuesta POST /users
                  Cuando envio una solicitud POST a "/users" con:
                  | name | Contract User   |
                  | job  | Contract Tester |
                  Entonces el codigo de estado debe ser 201
                  Y la respuesta debe cumplir el contrato "create_user"

                  @contrato_get
                  Escenario: Validar contrato de respuesta GET /users/{id}
                  Cuando envio una solicitud GET a "/users/2"
                  Entonces el codigo de estado debe ser 200
                  Y la respuesta debe cumplir el contrato "get_user"

                  
                  # CASOS DE PRUEBA ADICIONALES
                  
                  @crear_usuario_sin_nombre
                  Escenario: Crear usuario con nombre vacio
                  Cuando envio una solicitud POST a "/users" con:
                  | name |                     |
                  | job  | Automation Engineer |
                  Entonces el codigo de estado debe ser 201
                  Y la respuesta debe contener "id"
                  Y la respuesta debe contener "createdAt"

                  @crear_usuario_sin_trabajo
                  Escenario: Crear usuario con trabajo vacio
                  Cuando envio una solicitud POST a "/users" con:
                  | name | Test User |
                  | job  |           |
Entonces el codigo de estado debe ser 201
Y la respuesta debe contener "id"
Y la respuesta debe contener "createdAt"

@obtener_usuario_aleatorio
Escenario: Obtener usuario existente con ID aleatorio
Cuando envio una solicitud GET a un usuario con ID aleatorio entre 1 y 12
Entonces el codigo de estado debe ser 200
Y la respuesta debe contener datos del usuario
