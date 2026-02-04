# frozen_string_literal: true

# Antes de cada escenario
Before do |scenario|
  @nombre_escenario = scenario.name
  puts "\nIniciando: #{@nombre_escenario}"
end

# Despues de cada escenario
After do |scenario|
  if scenario.failed?
    puts "Fallo: #{@nombre_escenario}"
  else
    puts "Paso: #{@nombre_escenario}"
  end
end
