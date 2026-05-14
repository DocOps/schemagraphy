# frozen_string_literal: true

# begin
#   require_relative 'lib/releasehx/generated'
# rescue LoadError
#   warn 'WARNING: Generated metadata file missing. Run `rake prebuild` first.'
#   module ReleaseHx
#     ATTRIBUTES = { globals: {} }.freeze
#   end
# end

# attrs = ReleaseHx::ATTRIBUTES[:globals]

require_relative 'lib/schemagraphy/version'

attrs = {
  'tagline' => 'Schema-driven configuration and data validation library',
  'description' => 'A YAML-based schema system for validating and transforming configuration data'
}

Gem::Specification.new do |spec|
  spec.name          = 'schemagraphy'
  spec.version       = SchemaGraphy::VERSION
  spec.authors       = ['DocOpsLab']
  spec.email         = ['docopslab@protonmail.com']

  spec.summary       = attrs['tagline'] || 'No summary available'
  spec.description   = attrs['description'] || 'No description available'
  spec.homepage      = 'https://github.com/DocOps/schemagraphy'
  spec.license       = 'MIT'

  spec.required_ruby_version = '>= 3.2.0'

  spec.metadata['allowed_push_host'] = 'https://rubygems.org'
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir['lib/**/*.rb'] +
               Dir['lib/**/templates/**/*.liquid'] +
               ['README.adoc']
  # spec.bindir        = 'bin'
  # spec.executables   = %w[graphy]
  spec.require_paths = ['lib']

  # Development dependencies are in Gemfile per RuboCop best practices

  spec.add_dependency 'asciisourcerer', '~> 0.4'
  spec.add_dependency 'prism', '>= 0.20'
  spec.add_dependency 'psych', '>= 3.3.0'
  spec.add_dependency 'tilt', '~> 2.3'
  spec.add_dependency 'to_regexp', '~> 0.2'
  spec.add_dependency 'yaml', '~> 0.4'
end
