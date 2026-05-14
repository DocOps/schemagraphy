# frozen_string_literal: true

require 'rake'
require 'bundler/gem_tasks'

# Load DocOps Lab development tasks
begin
  require 'docopslab/dev'
rescue LoadError
  # Skip if not available (e.g., production environment)
end

# Only require rspec when running spec tasks
begin
  require 'rspec/core/rake_task'

  RSpec::Core::RakeTask.new(:rspec) do |t|
    t.pattern = 'specs/tests/rspec/**/*_spec.rb'
  end

  task default: :rspec
rescue LoadError
  # RSpec not available - skip test tasks
end

desc 'Run all tests (default)'
task test: :rspec
