# frozen_string_literal: true

# Definicion de pasos para Dashboard

# Pasos DADO

Dado('que estoy logueado en la aplicacion') do
  login_page.load
  login_page.login('testuser', 'testpassword')
  sleep 1
  expect(dashboard_page).to be_displayed
  dashboard_page.esperar_tabla
end

# Pasos ENTONCES - Transacciones

Entonces('debo ver exactamente {int} transacciones en la tabla') do |esperadas|
  dashboard_page.esperar_tabla
  actual = dashboard_page.contar_transacciones
  expect(actual).to eq(esperadas),
    "Se esperaban #{esperadas} transacciones pero se encontraron #{actual}"
end

Entonces('no debo ver mas de {int} transacciones en la tabla') do |maximo|
  dashboard_page.esperar_tabla
  actual = dashboard_page.contar_transacciones
  expect(actual).to be <= maximo,
    "Se encontraron #{actual} transacciones, maximo permitido: #{maximo}"
end

# Pasos ENTONCES - Balances

Entonces('el balance total debe ser {string}') do |esperado|
  dashboard_page.esperar_tabla
  actual = dashboard_page.obtener_balance_total
  
  expect(actual).not_to be_nil, "No se encontro el balance total"
  
  actual_num = actual.gsub(/[^\d]/, '')
  esperado_num = esperado.gsub(/[^\d]/, '')
  
  expect(actual_num).to include(esperado_num),
    "Se esperaba balance '#{esperado}' pero se encontro '#{actual}'"
end

Entonces('el balance total no debe ser {string}') do |no_esperado|
  dashboard_page.esperar_tabla
  actual = dashboard_page.obtener_balance_total
  
  expect(actual).not_to be_nil, "No se encontro el balance total"
  
  actual_num = actual.gsub(/[^\d]/, '')
  no_esperado_num = no_esperado.gsub(/[^\d]/, '')
  
  expect(actual_num).not_to eq(no_esperado_num),
    "El balance no deberia ser '#{no_esperado}' pero lo es"
end

Entonces('el credito disponible debe ser {string}') do |esperado|
  dashboard_page.esperar_tabla
  actual = dashboard_page.obtener_credito_disponible
  
  expect(actual).not_to be_nil, "No se encontro el credito disponible"
  
  actual_num = actual.gsub(/[^\d]/, '')
  esperado_num = esperado.gsub(/[^\d]/, '')
  
  expect(actual_num).to include(esperado_num),
    "Se esperaba credito '#{esperado}' pero se encontro '#{actual}'"
end

Entonces('el credito disponible no debe ser {string}') do |no_esperado|
  dashboard_page.esperar_tabla
  actual = dashboard_page.obtener_credito_disponible
  
  expect(actual).not_to be_nil, "No se encontro el credito disponible"
  
  actual_num = actual.gsub(/[^\d]/, '')
  no_esperado_num = no_esperado.gsub(/[^\d]/, '')
  
  expect(actual_num).not_to eq(no_esperado_num),
    "El credito no deberia ser '#{no_esperado}' pero lo es"
end

# Pasos ENTONCES - Colores

Entonces('los valores positivos deben mostrarse en color verde') do
  dashboard_page.esperar_tabla
  montos = dashboard_page.obtener_montos_con_colores
  positivos = montos.reject { |m| m[:es_negativo] }
  
  expect(positivos).not_to be_empty, "No se encontraron valores positivos"
  expect(dashboard_page.valores_positivos_verdes?).to be(true),
    "Algunos valores positivos no estan en verde"
end

Entonces('los valores negativos deben mostrarse en color rojo') do
  dashboard_page.esperar_tabla
  montos = dashboard_page.obtener_montos_con_colores
  negativos = montos.select { |m| m[:es_negativo] }
  
  expect(negativos).not_to be_empty, "No se encontraron valores negativos"
  expect(dashboard_page.valores_negativos_rojos?).to be(true),
    "Algunos valores negativos no estan en rojo"
end
