# coding: utf-8
lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'kaminari/active_graph/version'

Gem::Specification.new do |spec|
  spec.name          = 'kaminari-activegraph'
  spec.version       = Kaminari::ActiveGraph::VERSION
  spec.authors       = %w(waynels)
  spec.email         = ["clover_0304@163.com"]
  spec.summary       = 'ActiveGraph support for kaminari'
  spec.description   = 'Adds ActiveGraph (Neo4j.rb 11+) support to kaminari'
  spec.homepage      = 'https://github.com/waynels/kaminari-activegraph'
  spec.license       = 'MIT'

  spec.required_ruby_version = '>= 2.7'

  spec.files         = `git ls-files -z`.split("\x0").reject { |f| f.match(%r{^(test|spec|features)/}) }
  spec.executables   = spec.files.grep(%r{^bin/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.add_dependency 'activesupport', ['>= 6.0', '< 7.1']
  spec.add_dependency 'activegraph',   '>= 11.0'
  spec.add_dependency 'kaminari',      '>= 1.2.1'

  spec.add_development_dependency 'bundler',   '>= 2.0'
  spec.add_development_dependency 'rake',      '>= 13.0'
  spec.add_development_dependency 'rspec',     '~> 3.0'
end
