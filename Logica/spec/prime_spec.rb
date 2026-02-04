# frozen_string_literal: true

require_relative 'spec_helper'

RSpec.describe 'Reto de numeros primos' do
  describe 'Logic.es_primo' do
    context 'numeros primos' do
      it 'retorna Verdadero para 2' do
        expect(Logic.es_primo(2)).to eq('Verdadero')
      end

      it 'retorna Verdadero para 3' do
        expect(Logic.es_primo(3)).to eq('Verdadero')
      end

      it 'retorna Verdadero para 7' do
        expect(Logic.es_primo(7)).to eq('Verdadero')
      end

      it 'retorna Verdadero para 97' do
        expect(Logic.es_primo(97)).to eq('Verdadero')
      end
    end

    context 'numeros no primos' do
      it 'retorna Falso para 1' do
        expect(Logic.es_primo(1)).to eq('Falso')
      end

      it 'retorna Falso para 4' do
        expect(Logic.es_primo(4)).to eq('Falso')
      end

      it 'retorna Falso para 100' do
        expect(Logic.es_primo(100)).to eq('Falso')
      end
    end

    context 'casos limite' do
      it 'retorna Falso para 0' do
        expect(Logic.es_primo(0)).to eq('Falso')
      end

      it 'retorna Falso para numeros negativos' do
        expect(Logic.es_primo(-5)).to eq('Falso')
      end
    end
  end
end
