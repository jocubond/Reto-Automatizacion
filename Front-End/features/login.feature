# language: es

@login
Característica: Funcionalidad de Login
Como usuario de la aplicacion financiera
Quiero poder iniciar sesion con mis credenciales
Para acceder a mi dashboard de gastos

Antecedentes:
Dado que estoy en la pagina de login

@login_exitoso
Escenario: Login exitoso con credenciales validas
Cuando ingreso el usuario "testuser"
Y ingreso la contrasena "testpassword"
Y hago clic en iniciar sesion
Entonces debo ser redirigido al dashboard
Y la URL debe contener "hackathonAppV2.html"

@login_usuario_vacio
Escenario: Login con usuario vacio
Cuando dejo el campo usuario vacio
Y ingreso la contrasena "testpassword"
Y hago clic en iniciar sesion
Entonces no debo ingresar al dashboard

@login_contrasena_vacia
Escenario: Login con contrasena vacia
Cuando ingreso el usuario "testuser"
Y dejo el campo contrasena vacio
Y hago clic en iniciar sesion
Entonces no debo ingresar al dashboard