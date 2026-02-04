# frozen_string_literal: true

# Clase base para todos los Page Objects
# Implementa funcionalidad comun siguiendo el principio DRY
class BasePage < SitePrism::Page
  TIMEOUT = 10

  # Espera a que la pagina cargue completamente
  def esperar_carga
    Capybara.using_wait_time(TIMEOUT) do
      has_no_css?('.loading', wait: 1) rescue true
    end
  end

  # Click seguro con espera de visibilidad
  def click_seguro(elemento)
    esperar_visible(elemento)
    elemento.click
  end

  # Espera hasta que el elemento sea visible
  def esperar_visible(elemento, timeout = TIMEOUT)
    Capybara.using_wait_time(timeout) do
      elemento.visible?
    end
  end

  # Obtiene texto de un elemento de forma segura
  def obtener_texto(elemento)
    esperar_visible(elemento)
    elemento.text.strip
  end

  # Obtiene valor de propiedad CSS
  def obtener_css(elemento, propiedad)
    elemento.native.css_value(propiedad)
  end
end
