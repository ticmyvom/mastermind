# frozen_string_literal: true

# Store most if not all information required to play the game
# Intended to be a model in the MVC pattern
class Mastermind
  attr_reader :max_turn, :code_bits, :code_max_length, :code
  attr_accessor :current_turn, :won

  def initialize(max_turn = 12, color = 6, code_max_length = 4)
    @current_turn = 1
    @max_turn = max_turn
    @code_bits = (1..color) # range
    @code_max_length = code_max_length
    @hints_given = []
    @code = generate_a_code
    @won = false
  end

  def change_code_manually(new_code)
    @code = new_code
  end

  def generate_a_code
    prng = Random.new(Random.seed)
    code = ''
    code_max_length.times do
      random_code_bit = prng.rand(code_bits)
      code += random_code_bit.to_s
    end
    code
  end

  def self.generate_hint(input, secret_code)
    # if a code bit in input exists in the secret code, that's a red
    # if a code_bit in input exists in the secret code, at the right location, that's a black
    # if a code_bit in input does not exist in the secret code, that's white
    #
    # Assume input's length is the same as @code_max_length
    # Assume input is a string of digits in range @code_bits, with no space.

    frequency_helper = calculate_frequency(secret_code)

    hint, counted, frequency_helper = generate_black_hint(input, frequency_helper, secret_code)

    # generate_red_hint
    input.split('').each_with_index do |code_bit, index|
      next unless (counted[index] != true) && (frequency_helper[code_bit] >= 1)

      hint += 'r'
      counted[index] = true
      frequency_helper[code_bit] -= 1
    end
    hint
  end

  def generate_hint(input)
    Mastermind.generate_hint(input, @code)
  end

  def match?(input)
    input == @code
  end

  class << self
    private

    def calculate_frequency(input)
      freq = Hash.new(0)
      input.each_char { |char| freq[char] += 1 }
      freq
    end

    def generate_black_hint(input, frequency_helper, secret_code)
      hint = ''
      counted = Array.new(input.length, false)

      input.split('').each_with_index do |code_bit, index|
        next unless code_bit == secret_code[index]

        hint += 'b'
        counted[index] = true
        frequency_helper[code_bit] -= 1
      end
      [hint, counted, frequency_helper]
    end
  end
end

# m = Mastermind.new
# p m.current_turn
# p m.max_turn
# p m.code_bits
# p m.change_code_manually('6652')
# p "1122 #{m.generate_hint('1122')}" # should be 'b'
# p "2211 #{m.generate_hint('2211')}" # should be 'r'
# p "2566 #{m.generate_hint('2566')}" # should be 'rrrr'
# p "3344 #{m.generate_hint('3344')}" # should be ''
# p "6655 #{m.generate_hint('6655')}" # should be 'bbb'
# p "6621 #{m.generate_hint('6621')}" # should be 'bbr'
# p "6625 #{m.generate_hint('6625')}" # should be 'bbrr'
# p "5662 #{m.generate_hint('5662')}" # should be 'bbrr'
# p "6652 #{m.generate_hint('6652')}" # should be 'bbbb'
