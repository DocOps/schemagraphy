# frozen_string_literal: true

require 'bundler/setup'
require 'schemagraphy'
require 'yaml'
require 'json'
require 'tempfile'
require 'tmpdir'

RSpec.configure do |config|
  # Enable flags like --only-failures and --next-failure
  config.example_status_persistence_file_path = '.rspec_status'

  # Disable RSpec exposing methods globally on `main`
  config.disable_monkey_patching!

  config.expect_with :rspec do |c|
    c.syntax = :expect
  end
end

# Helper methods for tests
def create_temp_yaml_file content
  file = Tempfile.new(['test', '.yml'])
  if content.is_a?(Hash)
    file.write(YAML.dump(content))
  else
    file.write(content)
  end
  file.close
  file.path
end

def create_temp_json_file content
  file = Tempfile.new(['test', '.json'])
  if content.is_a?(Hash) || content.is_a?(Array)
    file.write(JSON.pretty_generate(content))
  else
    file.write(content)
  end
  file.close
  file.path
end

def create_temp_dir
  Dir.mktmpdir('schemagraphy_test_')
end
