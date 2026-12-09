# frozen_string_literal: true

# A representation of the robot as discussed in puzzle 2
class Robot
  def initialize(waypoint_pattern)
    @waypoint_pattern = waypoint_pattern
  end

  def run_program(command)
    total_distance = 0
    index = 0
    command.chars do |char|
      distance_tuple = distance_to_char_in_waypoint_pattern(index, char, @waypoint_pattern)
      index = distance_tuple[0]
      total_distance += distance_tuple[1]
    end

    total_distance
  end

  # find the total distance and the index of a character in a repeating pattern of strings
  #
  # @param from [Integer] index from where to start
  # @param character [character] character to look for
  # @param pattern [pattern] the repeating pattern
  # @return [index, distance]
  def distance_to_char_in_waypoint_pattern(from, character, pattern)
    index = from
    distance = 0
    found = false
    until found
      index += 1
      distance += 1

      index = 0 if pattern[index].nil?
      found = true if pattern[index] == character

    end
    [index, distance]
  end
end
