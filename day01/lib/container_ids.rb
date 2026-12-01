# frozen_string_literal: true

# A representation of the list of Container IDs for the Elves.
class ContainerIds
  def initialize(lines)
    @lines = lines
  end

  def three_most_common_ids
    # find the three most common items in the list of lines.
    sorted_counts = @lines.map { |line| Integer(line) }.tally.sort_by { |_id, count| -count }
    sorted_counts.first(3).map { |id, _count| id }
  end

  def three_least_common_ids
    sorted_counts = @lines.map { |line| Integer(line) }.tally.sort_by { |_id, count| -count }
    sorted_counts.last(3).map { |id, _count| id }
  end

  def product_of_three_most_common_ids
    three_most_common_ids.reduce(1, :*)
  end

  def product_of_three_least_common_ids
    three_least_common_ids.reduce(1, :*)
  end

end
