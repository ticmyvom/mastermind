# frozen_string_literal: true

require_relative 'mastermind'

# General strategy:
# Keep track of previous guesses and their corresponding hints.
# Ensure new guesses don't contradict previous hints.
# Have a general strategy for choosing a new guess, for now, by generating all possible combination.
#   Then, we test it.
# Note that the run time will get long as the code length or the number of colors increases.
# => Only use that for 6-color and 4-peg game
class ComputerPlayer
  attr_accessor :guess_to_hint
  attr_reader :name, :possible_guesses, :candidate_sample_count

  def initialize(color = 6, code_max_length = 4)
    @guess_to_hint = Hash.new('')
    @code_bits = (1..color) # range
    @code_max_length = code_max_length
    @color_count = color
    @candidate_sample_count = 0

    @name = "Doctor Strange's student"
    @possible_guesses = []
    generate_possible_guesses('')
  end

  # How should the computer pick the next guess?
  # First, it should select a guess randomly from the array of current possible guesses
  # This also removes the guess from the array.
  # Then, it would compare this potential guess against previous selected guesses and their hints,
  # to see if it is consistent.
  # If yes, return
  # If not, back to step 1
  def generate_guess # rubocop:disable Metrics/MethodLength
    i = 1
    loop do
      candidate = @possible_guesses.delete(@possible_guesses.sample)
      # puts "Loop iteration ##{i} with candidate: #{candidate}"
      is_consistent = @guess_to_hint.all? { |guess, hint| Mastermind.generate_hint(guess, candidate) == hint }
      @candidate_sample_count += 1
      if is_consistent
        puts "#{@name} chose #{candidate} after considering #{i} candidates."
        return candidate
      end

      i += 1
    end
  end

  def internalize(guess, hint)
    @guess_to_hint[guess] = hint
  end

  private

  # Recursive function
  def generate_possible_guesses(current_guess)
    # Base case:
    if current_guess.length == @code_max_length
      @possible_guesses.append(current_guess)

    # Sanity check:
    elsif current_guess.length > @code_max_length
      raise "Current guess generated (#{current_guess}) is longer than the allowed length of #{@code_max_length}!"

    # Recursive part:
    else
      @code_bits.each do |bit|
        new_guess = bit.to_s + current_guess
        generate_possible_guesses(new_guess)
      end
    end
  end
end

# cp = ComputerPlayer.new
# p cp.possible_guesses.length
# p cp.possible_guesses
# p Mastermind.generate_hint('14772', '24622')
