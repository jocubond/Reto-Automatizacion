# frozen_string_literal: true

require 'httparty'
require 'json'
require 'json-schema'
require 'rspec/expectations'

# Cargar el cliente de API
require_relative 'api_client'

# Incluir expectativas de RSpec
World(RSpec::Matchers)
