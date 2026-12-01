require "rake"
require "rake/testtask"
require "rbconfig"

Rake::TestTask.new(:test) do |task|
  task.libs.concat FileList["day*/lib"]
  task.pattern = "day*/test/**/*_test.rb"
end

task :ensure_tests do
  abort "No tests found. Add a failing test before implementing the solution." if FileList["day*/test/**/*_test.rb"].empty?
end

Rake::Task[:test].enhance([:ensure_tests])

task :check do
  ruby_files = FileList["day*/**/*.rb"]
  if ruby_files.empty?
    puts "No Ruby files to check yet."
  else
    ruby_files.each { |file| sh RbConfig.ruby, "-c", file }
  end
end

task build: :check
task default: [:build, :test]
