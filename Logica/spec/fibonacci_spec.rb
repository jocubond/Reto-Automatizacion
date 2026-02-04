# frozen_string_literal: true

require_relative 'spec_helper'

RSpec.describe 'Reto de Fibonacci' do
  describe 'Logic.fibonacci' do
    it 'genera los primeros 5 numeros' do
      expect(Logic.fibonacci(5)).to eq([0, 1, 1, 2, 3])
    end

    it 'genera los primeros 10 numeros' do
      expect(Logic.fibonacci(10)).to eq([0, 1, 1, 2, 3, 5, 8, 13, 21, 34])
    end

    it 'retorna [0] para n=1' do
      expect(Logic.fibonacci(1)).to eq([0])
    end

    it 'retorna [0, 1] para n=2' do
      expect(Logic.fibonacci(2)).to eq([0, 1])
    end

    it 'retorna arreglo vacio para n=0' do
      expect(Logic.fibonacci(0)).to eq([])
    end

    it 'retorna arreglo vacio para n negativo' do
      expect(Logic.fibonacci(-5)).to eq([])
    end
  end
end
