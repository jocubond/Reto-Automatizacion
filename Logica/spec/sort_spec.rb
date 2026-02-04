# frozen_string_literal: true

require_relative 'spec_helper'

RSpec.describe 'Reto de ordenamiento de cadenas' do
  describe 'Logic.ordenar_palabras' do
    it 'ordena palabras alfabeticamente' do
      expect(Logic.ordenar_palabras('perro gato casa')).to eq('casa gato perro')
    end

    it 'maneja mayusculas y minusculas' do
      expect(Logic.ordenar_palabras('Perro GATO casa')).to eq('casa GATO Perro')
    end

    it 'retorna cadena vacia para entrada vacia' do
      expect(Logic.ordenar_palabras('')).to eq('')
    end

    it 'retorna cadena vacia para nil' do
      expect(Logic.ordenar_palabras(nil)).to eq('')
    end

    it 'maneja una sola palabra' do
      expect(Logic.ordenar_palabras('hola')).to eq('hola')
    end
  end
end
