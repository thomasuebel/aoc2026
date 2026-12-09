# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/robot'

# Test for container ids
class RobotTest < Minitest::Test
  def test_travels_1_to_find_o
    robot = Robot.new('roygbv')
    total_distance_traveled = robot.distance_to_char_in_waypoint_pattern(0, 'o', 'roygbv')

    assert_equal [1, 1], total_distance_traveled
  end

  def test_travels_2_to_find_y
    robot = Robot.new('roygbv')
    total_distance_traveled = robot.distance_to_char_in_waypoint_pattern(0, 'y', 'roygbv')

    assert_equal [2, 2], total_distance_traveled
  end

  def test_travels_2_to_find_y
    robot = Robot.new('roygbv')
    total_distance_traveled = robot.distance_to_char_in_waypoint_pattern(0, 'r', 'roygbv')

    assert_equal [0, 6], total_distance_traveled
  end

  def test_subsequent_travels_1_to_find_g
    robot = Robot.new('roygbv')
    total_distance_traveled = robot.distance_to_char_in_waypoint_pattern(0, 'y', 'roygbv')
    assert_equal [2, 2], total_distance_traveled

    total_distance_traveled = robot.distance_to_char_in_waypoint_pattern(total_distance_traveled[0], 'g', 'roygbv')
    assert_equal [3, 1], total_distance_traveled
  end

  def test_subsequent_travels_1_to_find_r_with_wraparound
    robot = Robot.new('roygbv')
    total_distance_traveled = robot.distance_to_char_in_waypoint_pattern(0, 'y', 'roygbv')
    total_distance_traveled = robot.distance_to_char_in_waypoint_pattern(total_distance_traveled[0], 'r', 'roygbv')
    assert_equal [0, 4], total_distance_traveled
  end



  def test_travels_16_for_obbvb_sample
    robot = Robot.new('roygbv')
    total_distance_traveled = robot.run_program('obbvb')

    assert_equal 16, total_distance_traveled
  end

  def test_travels_11_for_roygbv_sample
    robot = Robot.new('roygbv')
    total_distance_traveled = robot.run_program('roygbv')

    assert_equal 11, total_distance_traveled
  end

  def test_travels_30_for_vbgyor_sample
    robot = Robot.new('roygbv')
    total_distance_traveled = robot.run_program('vbgyor')

    assert_equal 30, total_distance_traveled
  end

  def test_travels_35_for_vvvvvv_sample
    robot = Robot.new('roygbv')
    total_distance_traveled = robot.run_program('vvvvvv')

    assert_equal 35, total_distance_traveled
  end

end

