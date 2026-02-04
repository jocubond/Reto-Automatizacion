# frozen_string_literal: true

require 'httparty'
require 'json'

# Cliente para peticiones HTTP a la API
class ApiClient
  include HTTParty
  
  base_uri ENV.fetch('API_BASE_URL', 'https://reqres.in/api')
  
  # CORREGIDO: Agregado x-api-key requerido por reqres.in
  HEADERS = {
    'Content-Type' => 'application/json',
    'Accept' => 'application/json',
    'x-api-key' => 'reqres_5decc103f38842ae9b8505c01a6690ca'
  }.freeze

  def initialize
    @headers = HEADERS.dup
    @timeout = 30
  end

  # Peticion GET
  def get(endpoint, params = {})
    response = self.class.get(endpoint, headers: @headers, query: params, timeout: @timeout)
    construir_respuesta(response)
  end

  # Peticion POST
  def post(endpoint, body = {})
    response = self.class.post(endpoint, headers: @headers, body: body.to_json, timeout: @timeout)
    construir_respuesta(response)
  end

  # Peticion PUT
  def put(endpoint, body = {})
    response = self.class.put(endpoint, headers: @headers, body: body.to_json, timeout: @timeout)
    construir_respuesta(response)
  end

  # Peticion PATCH
  def patch(endpoint, body = {})
    response = self.class.patch(endpoint, headers: @headers, body: body.to_json, timeout: @timeout)
    construir_respuesta(response)
  end

  # Peticion DELETE
  def delete(endpoint)
    response = self.class.delete(endpoint, headers: @headers, timeout: @timeout)
    construir_respuesta(response)
  end

  private

  def construir_respuesta(response)
    ApiResponse.new(
      status: response.code,
      body: parsear_body(response.body),
      headers: response.headers
    )
  end

  def parsear_body(body)
    return {} if body.nil? || body.empty?
    JSON.parse(body)
  rescue JSON::ParserError
    { raw: body }
  end
end

# Wrapper para la respuesta de la API
class ApiResponse
  attr_reader :status, :body, :headers

  def initialize(status:, body:, headers:)
    @status = status
    @body = body
    @headers = headers
  end

  def exitoso?
    status.between?(200, 299)
  end

  def [](key)
    body[key.to_s]
  end
end
