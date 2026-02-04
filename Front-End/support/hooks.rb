# frozen_string_literal: true

require 'fileutils'

# Antes de cada escenario
Before do |scenario|
  @nombre_escenario = scenario.name
  puts "\nIniciando: #{@nombre_escenario}"
  Capybara.reset_sessions!
end

# Despues de cada escenario
After do |scenario|
  if scenario.failed?
    puts "Fallo: #{@nombre_escenario}"
    capturar_pantalla(scenario)
  else
    puts "Paso: #{@nombre_escenario}"
  end
end

# Captura de pantalla en caso de fallo
def capturar_pantalla(scenario)
  timestamp = Time.now.strftime('%Y%m%d_%H%M%S')
  nombre = "#{timestamp}_#{scenario.name.gsub(/\s+/, '_')[0..50]}.png"
  ruta = "reports/screenshots/#{nombre}"
  
  FileUtils.mkdir_p('reports/screenshots')
  page.save_screenshot(ruta)
  
  puts "Captura guardada: #{ruta}"
rescue StandardError => e
  puts "Error al capturar pantalla: #{e.message}"
end
