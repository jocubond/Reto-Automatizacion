# frozen_string_literal: true

# Definicion de pasos para Login

def login_page
  @login_page ||= LoginPage.new
end

def dashboard_page
  @dashboard_page ||= DashboardPage.new
end

# Pasos DADO

Dado('que estoy en la pagina de login') do
  login_page.load
  expect(login_page).to be_displayed
end

# Pasos CUANDO

Cuando('ingreso el usuario {string}') do |usuario|
  login_page.ingresar_usuario(usuario)
end

Cuando('ingreso la contrasena {string}') do |contrasena|
  login_page.ingresar_contrasena(contrasena)
end

Cuando('hago clic en iniciar sesion') do
  login_page.hacer_clic_login
end

Cuando('dejo el campo usuario vacio') do
  login_page.campo_usuario.set('')
end

Cuando('dejo el campo contrasena vacio') do
  login_page.campo_contrasena.set('')
end

# Pasos ENTONCES

Entonces('debo ser redirigido al dashboard') do
  expect(dashboard_page).to be_displayed
end

Entonces('la URL debe contener {string}') do |url_parte|
  expect(page.current_url).to include(url_parte)
end

Entonces('debo ver un mensaje de error') do
  tiene_error = login_page.error_visible? || 
                page.has_css?(':invalid') || 
                page.has_css?('.is-invalid')
  expect(tiene_error).to be true
end
