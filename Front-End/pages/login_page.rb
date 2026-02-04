# frozen_string_literal: true

require_relative 'base_page'

# Page Object para la pagina de Login
class LoginPage < BasePage
  set_url '/hackathonV2.html'
  set_url_matcher %r{/hackathonV2\.html}

  # Elementos del formulario
  element :campo_usuario,    '#username'
  element :campo_contrasena, '#password'
  element :boton_login,      '#log-in'
  element :mensaje_alerta,   '.alert-warning'

  # Acciones principales
  def login(usuario, contrasena)
    ingresar_usuario(usuario)
    ingresar_contrasena(contrasena)
    hacer_clic_login
  end

  def ingresar_usuario(usuario)
    esperar_visible(campo_usuario)
    campo_usuario.set(usuario)
  end

  def ingresar_contrasena(contrasena)
    esperar_visible(campo_contrasena)
    campo_contrasena.set(contrasena)
  end

  def hacer_clic_login
    click_seguro(boton_login)
  end

  # Validaciones
  def error_visible?
    has_mensaje_alerta?(visible: true)
  end
end
