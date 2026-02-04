# frozen_string_literal: true

require_relative 'base_page'

# Page Object para el Dashboard de gastos
class DashboardPage < BasePage
  set_url '/hackathonAppV2.html'
  set_url_matcher %r{/hackathonAppV2\.html}

  # Elementos de la tabla
  element :tabla_transacciones, '#transactionsTable'
  elements :filas_transacciones, '#transactionsTable tbody tr'
  elements :celdas_monto, '#transactionsTable tbody tr td:last-child span'
  element :credito_disponible_elemento, '#creditAvailable .balance-value'

  # Elementos de balance
  elements :valores_balance, '.balance-value'

  # Espera a que la tabla este cargada
  def esperar_tabla
    esperar_visible(tabla_transacciones)
    Capybara.using_wait_time(TIMEOUT) do
      has_css?('#transactionsTable tbody tr', minimum: 1)
    end
  end

  # Obtiene el numero total de transacciones
  def contar_transacciones
    esperar_tabla
    filas_transacciones.count
  end

  # Obtiene el valor de Total Balance
  def obtener_balance_total
    buscar_valor_por_etiqueta('Total Balance')
  end

  # Obtiene el valor de Credit Available
  def obtener_credito_disponible
    esperar_tabla
    credito_disponible_elemento.text.strip
  end

  # Obtiene los montos con sus colores
  def obtener_montos_con_colores
    esperar_tabla
    celdas_monto.map do |celda|
      {
        texto: celda.text.strip,
        color: celda.native.css_value('color'),
        es_negativo: celda.text.include?('-')
      }
    end
  end 


  # Valida que los valores positivos esten en verde
  def valores_positivos_verdes?
    montos = obtener_montos_con_colores.reject { |m| m[:es_negativo] }
    montos.all? { |m| color_verde?(m[:color]) }
  end

  # Valida que los valores negativos esten en rojo
  def valores_negativos_rojos?
    montos = obtener_montos_con_colores.select { |m| m[:es_negativo] }
    montos.all? { |m| color_rojo?(m[:color]) }
  end

  # Verifica si estamos en el dashboard
  def en_dashboard?
    has_tabla_transacciones? && current_url.include?('hackathonApp')
  end

  private

  # Busca un valor de balance por su etiqueta
  def buscar_valor_por_etiqueta(etiqueta)
    contenedores = all('.element-balances, .element-box-tp')
    
    contenedores.each do |contenedor|
      next unless contenedor.text.include?(etiqueta)
      
      valor = contenedor.find('.balance-value', match: :first) rescue nil
      return valor&.text&.strip if valor
    end
    
    nil
  end

  # Verifica si un color RGB es verde
  def color_verde?(rgb)
    match = rgb.match(/rgba?\((\d+),\s*(\d+),\s*(\d+)/)
    return false unless match

    r, g, b = match[1..3].map(&:to_i)
    g > r && g > b && g > 100
  end

  # Verifica si un color RGB es rojo
  def color_rojo?(rgb)
    match = rgb.match(/rgba?\((\d+),\s*(\d+),\s*(\d+)/)
    return false unless match

    r, g, b = match[1..3].map(&:to_i)
    r > g && r > b && r > 100
  end
end
