#!/usr/bin/env ruby

require_relative "./lib/robot"

input_path = File.expand_path("input.txt", __dir__)
waypoints = File.readlines(input_path, chomp: true)

robot = Robot.new(waypoints)

puts robot

puts container_ids.product_of_three_least_common_ids
