# Definicion de pasos para pruebas de API

# PASOS DADO

Dado('que tengo acceso a la API') do
  @api = ApiClient.new
end

Dado('que existe un usuario creado') do
  @respuesta = @api.post('/users', { name: 'Test', job: 'QA' })
  @id_usuario_creado = @respuesta['id']
end

# Paso para crear usuario y capturar el ID (flujo completo)
Dado('que creo un usuario con nombre {string} y trabajo {string}') do |nombre, trabajo|
  @datos_enviados = { name: nombre, job: trabajo }
  @respuesta_post = @api.post('/users', @datos_enviados)
  @id_usuario_creado = @respuesta_post['id']
  
  # Verificar que el POST fue exitoso
  expect(@respuesta_post.status).to eq(201),
    "Error al crear usuario. Status: #{@respuesta_post.status}"
  expect(@id_usuario_creado).not_to be_nil,
    "No se obtuvo ID del usuario creado"
    
  puts "  → Usuario creado con ID: #{@id_usuario_creado}"
end

# PASOS CUANDO - Metodos HTTP

# POST
Cuando('envio una solicitud POST a {string} con:') do |endpoint, tabla|
  datos = tabla.rows_hash
  @respuesta = @api.post(endpoint, datos)
end

# POST sin el campo name
Cuando('envio una solicitud POST a {string} sin el campo name:') do |endpoint, tabla|
  datos = tabla.rows_hash
  datos.delete('name')
  @respuesta = @api.post(endpoint, datos)
end

# POST sin el campo job
Cuando('envio una solicitud POST a {string} sin el campo job:') do |endpoint, tabla|
  datos = tabla.rows_hash
  datos.delete('job')
  @respuesta = @api.post(endpoint, datos)
end

# GET
Cuando('envio una solicitud GET a {string}') do |endpoint|
  @respuesta = @api.get(endpoint)
end

# GET con ID capturado del POST anterior
Cuando('intento obtener el usuario con el ID capturado') do
  endpoint = "/users/#{@id_usuario_creado}"
  puts "  → Intentando GET a: #{endpoint}"
  @respuesta = @api.get(endpoint)
  puts "  → Status recibido: #{@respuesta.status}"
  
  # Si recibimos 404, mostrar mensaje sobre la limitacion de reqres
  if @respuesta.status == 404
    puts ""
    puts "  [!] El ID #{@id_usuario_creado} no existe en reqres.in"
    puts "  [!] Esta API solo tiene usuarios con ID del 1 al 12"
    puts ""
  end
end

# GET con ID aleatorio entre 1 y 12
Cuando('envio una solicitud GET a un usuario con ID aleatorio entre {int} y {int}') do |min, max|
  id_aleatorio = rand(min..max)
  endpoint = "/users/#{id_aleatorio}"
  puts "  → ID aleatorio generado: #{id_aleatorio}"
  puts "  → Enviando GET a: #{endpoint}"
  @respuesta = @api.get(endpoint)
end

# PUT
Cuando('envio una solicitud PUT a {string} con:') do |endpoint, tabla|
  datos = tabla.rows_hash
  @respuesta = @api.put(endpoint, datos)
end

# PATCH
Cuando('envio una solicitud PATCH a {string} con:') do |endpoint, tabla|
  datos = tabla.rows_hash
  @respuesta = @api.patch(endpoint, datos)
end

# DELETE
Cuando('envio una solicitud DELETE a {string}') do |endpoint|
  @respuesta = @api.delete(endpoint)
end


# PASOS ENTONCES - Validaciones

# Validacion de codigo de estado
Entonces('el codigo de estado debe ser {int}') do |codigo_esperado|
  expect(@respuesta.status).to eq(codigo_esperado),
    "Esperado: #{codigo_esperado}, Actual: #{@respuesta.status}"
end

# Validacion de campo presente
Entonces('la respuesta debe contener {string}') do |campo|
  expect(@respuesta[campo]).not_to be_nil,
    "La respuesta no contiene '#{campo}'. Body: #{@respuesta.body}"
end

# Validacion de campo con valor especifico
Entonces('la respuesta debe contener {string} con valor {string}') do |campo, valor|
  expect(@respuesta[campo]).to eq(valor),
    "Esperado #{campo}='#{valor}', Actual='#{@respuesta[campo]}'"
end

# Validacion de datos de usuario (estructura de reqres.in)
Entonces('la respuesta debe contener datos del usuario') do
  expect(@respuesta['data']).not_to be_nil,
    "La respuesta no contiene 'data'"
  expect(@respuesta['data']['id']).not_to be_nil,
    "La respuesta no contiene 'data.id'"
  expect(@respuesta['data']['email']).not_to be_nil,
    "La respuesta no contiene 'data.email'"
  expect(@respuesta['data']['first_name']).not_to be_nil,
    "La respuesta no contiene 'data.first_name'"
  expect(@respuesta['data']['last_name']).not_to be_nil,
    "La respuesta no contiene 'data.last_name'"
end

# Validacion de que los datos coinciden con los enviados en el POST
Entonces('los datos deben coincidir con los enviados en el POST') do
  expect(@respuesta['data']['name']).to eq(@datos_enviados[:name]),
    "Nombre no coincide. Esperado: #{@datos_enviados[:name]}, Actual: #{@respuesta['data']['name']}"
  expect(@respuesta['data']['job']).to eq(@datos_enviados[:job]),
    "Trabajo no coincide. Esperado: #{@datos_enviados[:job]}, Actual: #{@respuesta['data']['job']}"
end

# PASOS ENTONCES - Validacion de Contrato

Entonces('la respuesta debe cumplir el contrato {string}') do |nombre_contrato|
  ruta_schema = File.join(__dir__, '../contracts', "#{nombre_contrato}.json")
  schema = JSON.parse(File.read(ruta_schema))
  
  # Eliminar $schema para evitar error de resolucion externa
  schema.delete('$schema')
  
  errores = JSON::Validator.fully_validate(schema, @respuesta.body)
  expect(errores).to be_empty,
    "Contrato '#{nombre_contrato}' no cumplido:\n#{errores.join("\n")}"
end