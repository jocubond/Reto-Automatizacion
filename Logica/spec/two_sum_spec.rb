# frozen_string_literal: true

require_relative 'spec_helper'

RSpec.describe 'Reto de suma de dos numeros' do
  describe 'Logic.suma_dos_numeros' do
    it 'encuentra par que suma el objetivo' do
      expect(Logic.suma_dos_numeros([1, 2, 3, 4, 5], 9)).to eq([4, 5])
    end

    it 'retorna nil si no existe par' do
      expect(Logic.suma_dos_numeros([1, 2, 3], 10)).to be_nil
    end

    it 'funciona con numeros negativos' do
      expect(Logic.suma_dos_numeros([-1, 2, 3, 4], 3)).to eq([-1, 4])
    end

    it 'retorna nil para lista vacia' do
      expect(Logic.suma_dos_numeros([], 5)).to be_nil
    end

    it 'retorna nil para nil' do
      expect(Logic.suma_dos_numeros(nil, 5)).to be_nil
    end

    it 'retorna nil para lista con un elemento' do
      expect(Logic.suma_dos_numeros([5], 5)).to be_nil
    end
  end
end
