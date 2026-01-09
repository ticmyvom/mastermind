# frozen_string_literal: true


class Mastermind
  attr_reader :current_turn, :max_turn, :code_bits, :code_max_length
  attr_accessor :code, :code_bits_frequency # may be set to writable only?

  def initialize(max_turn = 12, color = 6, code_max_length = 4)
    @current_turn = 0
    @max_turn = max_turn
    @code_bits = (1..color) # range
    @code_max_length = code_max_length
    @hints_given = []
    @code = generate_a_code
    @code_bits_frequency = calculate_frequency(@code)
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

  def generate_hint(input)
    # if a code bit in input exists in the secret code, that's a red
    # if a code_bit in input exists in the secret code, at the right location, that's a black
    # if a code_bit in input does not exist in the secret code, that's white
    #
    # Assume input's length is the same as @code_max_length
    # Assume input is a string of digits in range @code_bits, with no space.

    frequency_helper = code_bits_frequency # we shall modify this value and not the original one

    hint, counted, frequency_helper = generate_black_hint(input, frequency_helper)

    # generate_red_hint
    input.split('').each_with_index do |code_bit, index|
      next unless (counted[index] != true) && (frequency_helper[code_bit] >= 1)

      hint += 'r'
      counted[index] = true
      frequency_helper[code_bit] -= 1
    end
    hint
  end

  private

  def calculate_frequency(input)
    freq = Hash.new(0)
    input.each_char { |char| freq[char] += 1 }
    freq
  end

  def generate_black_hint(input, frequency_helper)
    hint = ''
    counted = Array.new(input.length, false)

    input.split('').each_with_index do |code_bit, index|
      next unless code_bit == code[index]

      hint += 'b'
      counted[index] = true
      frequency_helper[code_bit] -= 1
    end
    [hint, counted, frequency_helper]
  end
end

m = Mastermind.new
# p m.current_turn
# p m.max_turn
# p m.code_bits
p m.code
p "1122 #{m.generate_hint('1122')}"
p "3344 #{m.generate_hint('3344')}"
p "6655 #{m.generate_hint('6655')}"
