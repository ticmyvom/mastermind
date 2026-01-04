color = ['R', 'G', 'B', 'P', 'Y', 'O'] # map the number to color

class Mastermind
  attr_reader :turn, :max_turn, :code_bits, :code_max_length

  def initialize(max_turn=12, color=6, code_max_length=4)
    @turn = 0
    @max_turn = max_turn
    @code_bits = (1..color) # range
    @code_max_length = code_max_length
    @hints_given = []

  end

  def generate_a_code
    prng = Random.new(Random.seed)
    code = ''
    code_max_length.times {
      random_code_bit = prng.rand(code_bits)
      code += random_code_bit.to_s
    }
    code
  end

end

m = Mastermind.new
# p m.turn
# p m.max_turn
# p m.code_bits
p m.generate_a_code