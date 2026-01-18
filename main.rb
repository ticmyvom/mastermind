# frozen_string_literal: true

# Next up:
require_relative 'mastermind'

def within_range?(input, code_bits_range)
  input.split('').all? { |code_bit| code_bits_range.include?(code_bit.to_i) }
end

# return input from the user that are of code_max_length and consists of code_bit within code_bits_range
def prompt_input(code_bits_range, code_max_length)
  input = ''
  loop do
    puts 'Enter your guess here:'
    input = gets.chomp

    break unless input.length != code_max_length || !within_range?(input, code_bits_range)

    puts 'Sorry, your guess is not valid. Please review the information at the beginning and try again.'
  end

  input
end

def display(hint)
  # TODO
  puts hint
end

mm = Mastermind.new

puts 'Welcome to Mastermind!'
puts "Here, you will try to guess a generated code that is of length #{mm.code_max_length} (order matters)."
puts "Each number of the code ranges from #{mm.code_bits.begin} to #{mm.code_bits.end}."
puts "You shall have #{mm.max_turn} turns total and receive a hint on each guess."
puts "Each hint consists of a 'b' if your code has a correct number at the correct location."
puts "Each hint can also consist of a 'r' if your code has a correct number but at the wrong location."
puts "\nReady? Let's play!"

# mm's current turn is 1, so loop until max turn is reached;
# break if the hint received from the guess contains all bs with length of code_max_length and thus won
# if turn == 12 and hint received isn't bbb..., lose
# else, lose

# TODO: 011426 - review the game and commit this draft
mm.max_turn.times do
  puts "--- Turn #{mm.current_turn} of #{mm.max_turn} ---"
  input = prompt_input(mm.code_bits, mm.code_max_length)
  hint = mm.generate_hint(input)
  display(hint)
  if mm.match?(input)
    mm.won = true
    break
  end

  mm.current_turn += 1
end

if mm.won
  puts "Congrats, you won in #{mm.current_turn} turns! The code is indeed #{mm.code}."
else
  puts "Oops, you have not guessed the code (#{mm.code}) within #{mm.max_turn} turns.."
end
