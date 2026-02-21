# frozen_string_literal: true

# Next up:
require_relative 'mastermind'
require_relative 'computer_player'

# does the input consist of code bits that are all within code_bits_range?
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

def prompt_secret_code(code_bits_range, code_max_length)
  secret_code = ''
  loop do
    puts 'Enter your secret code here:'
    secret_code = gets.chomp

    break unless secret_code.length != code_max_length || !within_range?(secret_code, code_bits_range)

    puts 'Sorry, your secret code is not valid. Please review the information at the beginning and try again.'
  end

  secret_code
end

mm = Mastermind.new(12, 6, 4)

puts 'Welcome to Mastermind!'
puts "This is a game about guessing the secret code of length #{mm.code_max_length} (order matters)."
puts "Each number of the code ranges from #{mm.code_bits.begin} to #{mm.code_bits.end}."
puts "Let's begin. Would you like to be a code maker (1) or breaker (2)?"
input = 0
loop do
  input = gets.chomp.to_i
  break if [1, 2].include?(input)

  puts 'Sorry, your input is not valid. Please enter either 1 or 2.'
end

if input == 1
  puts "\nAlright, let's make a code of length #{mm.code_max_length}."
  secret_code = prompt_secret_code(mm.code_bits, mm.code_max_length)
  mm.change_code_manually(secret_code)

  cp = ComputerPlayer.new(mm.code_bits.end, mm.code_max_length)

  # Perhaps use the same loop as the code guessing one. Copy paste is fine for now.
  # Instead of asking the user for input, we will ask the computer_player instead
  # TODO: add like 1s wait time between each guess
  mm.max_turn.times do
    puts "--- Turn #{mm.current_turn} of #{mm.max_turn} ---"
    guess = cp.generate_guess
    puts guess
    hint = mm.generate_hint(guess)
    cp.internalize(guess, hint)
    display(hint)

    if mm.match?(guess)
      mm.won = true
      break
    end

    mm.current_turn += 1
  end

  if mm.won
    puts "Congrats! #{cp.name} won in #{mm.current_turn} turns. The code is indeed #{mm.code}."
  else
    puts "Uh oh, #{cp.name} has not guessed the code (#{mm.code}) within #{mm.max_turn} turns."
  end
  puts "Fun fact: #{cp.name} has considered a total of #{cp.candidate_sample_count} candidates."

elsif input == 2
  puts "\nAlright, let's guess the code."
  puts "You shall have #{mm.max_turn} turns total and receive a hint on each guess."
  puts "Each hint consists of a 'b' if your code has a correct number at the correct location."
  puts "Each hint can also consist of a 'r' if your code has a correct number but at the wrong location."
  puts "\nReady? Let's play!"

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
end
