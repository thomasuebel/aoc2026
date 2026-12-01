#!/usr/bin/env ruby

require_relative "./lib/container_ids"

input_path = File.expand_path("input.txt", __dir__)
lines = File.readlines(input_path, chomp: true)

container_ids = ContainerIds.new(lines)
puts container_ids.product_of_three_most_common_ids

puts container_ids.product_of_three_least_common_ids
