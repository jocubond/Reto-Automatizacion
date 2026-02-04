# frozen_string_literal: true

require_relative 'spec_helper'

RSpec.describe 'Reto de palindromos' do
  describe 'Logic.es_palindromo' do
    context 'palindromos validos' do
      it 'retorna Verdadero para radar' do
        expect(Logic.es_palindromo('radar')).to eq('Verdadero')
      end

      it 'retorna Verdadero para anilina' do
        expect(Logic.es_palindromo('anilina')).to eq('Verdadero')
      end

      it 'ignora mayusculas' do
        expect(Logic.es_palindromo('Radar')).to eq('Verdadero')
      end
    end

    context 'no palindromos' do
      it 'retorna Falso para hola' do
        expect(Logic.es_palindromo('hola')).to eq('Falso')
      end

      it 'retorna Falso para casa' do
        expect(Logic.es_palindromo('casa')).to eq('Falso')
      end
    end

    context 'casos limite' do
      it 'retorna Falso para cadena vacia' do
        expect(Logic.es_palindromo('')).to eq('Falso')
      end

      it 'retorna Falso para nil' do
        expect(Logic.es_palindromo(nil)).to eq('Falso')
      end
    end
  end
end
