# frozen_string_literal: true


class Mastermind
  attr_reader :current_turn, :max_turn, :code_bits, :code_max_length

  def initialize(max_turn = 12, color = 6, code_max_length = 4)
    @current_turn = 0
    @max_turn = max_turn
    @code_bits = (1..color) # range
    @code_max_length = code_max_length
    @hints_given = []
    @code = generate_a_code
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

end

m = Mastermind.new
# p m.current_turn
# p m.max_turn
# p m.code_bits
p m.generate_a_code