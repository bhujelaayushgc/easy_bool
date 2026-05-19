# frozen_string_literal: true

require_relative "lib/easy_bool/version"

Gem::Specification.new do |spec|
  spec.name = "easy_bool"
  spec.version = EasyBool::VERSION
  spec.authors = ["Aayush GC Bhujel"]
  spec.email = ["aayushgc.dev@gmail.com"]

  spec.summary = "Tiny boolean casting utility for Ruby."
  spec.description = "A small, not-so-serious Ruby gem for converting boolean-like values such as strings, numbers, and nil into real booleans."
  spec.homepage = "https://github.com/bhujelaayushgc/easy_bool"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["rubygems_mfa_required"] = "true"

  gemspec = File.basename(__FILE__)

  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[
          bin/
          test/
          spec/
          features/
          .git
          .github
          appveyor
          Gemfile
        ])
    end
  end

  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]
end