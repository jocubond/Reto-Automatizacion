# frozen_string_literal: true

# Modulo con soluciones a los retos de logica
module Logic
  # Reto 1: Numeros Primos
  # Determina si un numero es primo
  # Complejidad: O(raiz de n)
  def self.es_primo(numero)
    return 'Falso' if numero <= 1
    return 'Verdadero' if numero <= 3
    return 'Falso' if numero.even? || (numero % 3).zero?

    i = 5
    while i * i <= numero
      return 'Falso' if (numero % i).zero? || (numero % (i + 2)).zero?
      i += 6
    end
    'Verdadero'
  end

  # Reto 2: Ordenamiento de cadenas
  # Ordena palabras alfabeticamente (ignora mayusculas)
  def self.ordenar_palabras(cadena)
    return '' if cadena.nil? || cadena.strip.empty?

    cadena.split(/\s+/).sort_by(&:downcase).join(' ')
  end

  # Reto 3: Palindromos
  # Determina si una cadena es palindromo
  def self.es_palindromo(cadena)
    return 'Falso' if cadena.nil? || cadena.empty?

    limpia = cadena.downcase.gsub(/[^a-z0-9]/, '')
    return 'Falso' if limpia.empty?

    limpia == limpia.reverse ? 'Verdadero' : 'Falso'
  end

  # Reto 4: Fibonacci
  # Genera los primeros n numeros de la secuencia
  def self.fibonacci(n)
    return [] if n <= 0
    return [0] if n == 1
    return [0, 1] if n == 2

    secuencia = [0, 1]
    (2...n).each do |i|
      secuencia << secuencia[i - 1] + secuencia[i - 2]
    end
    secuencia
  end

  # Reto 5: Suma de dos numeros
  # Encuentra par que suma el objetivo
  # Complejidad: O(n)
  def self.suma_dos_numeros(lista, objetivo)
    return nil if lista.nil? || lista.length < 2

    vistos = {}
    lista.each do |num|
      complemento = objetivo - num
      return [complemento, num].sort if vistos.key?(complemento)
      vistos[num] = true
    end
    nil
  end
end
