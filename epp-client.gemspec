# -*- encoding: utf-8 -*-
require File.expand_path('../lib/epp-client/version', __FILE__)

Gem::Specification.new do |gem|
  gem.authors       = ["Geoff Garside"]
  gem.email         = ["geoff@geoffgarside.co.uk"]
  gem.description   = %q{Client for communicating with EPP services}
  gem.summary       = %q{EPP (Extensible Provisioning Protocol) Client}
  gem.homepage      = "https://github.com/m247/epp-client"

  _root             = File.dirname(__FILE__)
  gem.files         = Dir.chdir(_root) { Dir.glob('{lib,bin}/**/*') + Dir.glob('*.{gemspec,md,txt}') + %w(LICENSE) }.select { |f| File.file?(File.join(_root, f)) }
  gem.executables   = gem.files.grep(%r{^bin/}).map{ |f| File.basename(f) }
  gem.test_files    = gem.files.grep(%r{^(test|spec|features)/})
  gem.name          = "epp-client"
  gem.require_paths = ["lib"]
  gem.version       = EPP::VERSION

  gem.extra_rdoc_files = %w(LICENSE README.md)

  gem.add_dependency 'libxml-ruby'
end
