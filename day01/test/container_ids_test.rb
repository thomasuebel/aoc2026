# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/container_ids'

# Test for container ids
class ContainerIdsTest < Minitest::Test
  def test_most_common_items_in_fixture
    fixture_path = File.join(__dir__, 'fixtures', 'example.txt')
    lines = File.readlines(fixture_path, chomp: true)

    container_ids = ContainerIds.new(lines)
    assert_equal [43, 57, 76], container_ids.three_most_common_ids.sort
  end

  def test_product_of_three_most_common_ids
    fixture_path = File.join(__dir__, 'fixtures', 'example.txt')
    lines = File.readlines(fixture_path, chomp: true)

    container_ids = ContainerIds.new(lines)
    assert_equal 186276, container_ids.product_of_three_most_common_ids
  end

end
