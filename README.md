# Advent of Code 2026

Ruby workspace for solving one puzzle per day. Day 1 lives in `day01/`; each day's tests and implementation stay together.

## Setup

homebrew installation of Ruby and the Ruby dependencies once from this directory:

```shell
brew install rbenv
rbenv install 3.4.13
rbenv local 3.4.13
gem install bundler
bundle install
```

## TDD loop

1. Add one behavior test under `day01/test/` (for example, `day01/test/container_ids_test.rb`).
2. Run `bundle exec rake test` and confirm the new test fails for the expected reason.
3. Add the smallest implementation under `day01/lib/` that makes it pass.
4. Repeat the red/green cycle. Run `bundle exec rake` for the full check: Ruby syntax checks followed by all tests.

`bundle exec rake build` checks Ruby syntax (`bundle exec rake check` is an alias); Ruby does not produce compiled artifacts here. `bundle exec rake` runs the build check and test suite. Until a test exists, the test task fails rather than treating an empty suite as green.
