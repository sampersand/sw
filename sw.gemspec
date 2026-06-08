# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = 'sw'
  spec.version = File.read('lib/sw.rb')[/SW_VERSION = (['"])(.*?)\1/, 2]
  spec.authors = ['SamW']
  spec.email = ['mail@sampersand.me']

  spec.summary = 'Private utilities for Sam Westerman'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.1.0'

  gemspec = File.basename(__FILE__)
  spec.files = %w[lib/sw.rb]
  spec.require_paths = ['lib']
end
