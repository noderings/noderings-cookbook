# frozen_string_literal: true

# Developer tasks. They need Cinc or Chef Workstation, which supplies Ruby, rake,
# cookstyle and rspec:
#
#   make check        (or: cinc exec rake check, chef exec rake check)
#
# The commands and tool versions are the ones CI runs (.github/workflows/ci.yml).

YAMLLINT_VERSION = '1.38.0'
MARKDOWNLINT_CLI2_VERSION = '0.24.2'

def on_path?(tool)
  system("command -v #{tool} > /dev/null 2>&1")
end

desc 'Run Cookstyle'
task :style do
  sh 'cookstyle', '--display-cop-names', '--extra-details'
end

namespace :style do
  desc 'Auto-correct Cookstyle offenses'
  task :autocorrect do
    sh 'cookstyle', '--autocorrect'
  end
end

desc 'Lint the YAML files'
task :yamllint do
  if on_path?('yamllint')
    sh 'yamllint', '.'
  elsif on_path?('uvx')
    sh 'uvx', "yamllint@#{YAMLLINT_VERSION}", '.'
  else
    abort "yamllint is not installed. Run: pip install yamllint==#{YAMLLINT_VERSION}"
  end
end

desc 'Lint the Markdown files'
task :markdownlint do
  if on_path?('markdownlint-cli2')
    sh 'markdownlint-cli2', '**/*.md'
  else
    sh 'npx', '--yes', "markdownlint-cli2@#{MARKDOWNLINT_CLI2_VERSION}", '**/*.md'
  end
end

# ChefSpec caps rspec-expectations. When a newer RSpec is also installed in the
# Workstation's gems (for example by a `bundle install` of another project), plain
# `rspec` activates it and ChefSpec cannot load, so pick the release ChefSpec allows.
def chefspec_rspec_version
  cap = Gem::Specification.find_by_name('chefspec').runtime_dependencies.find { |d| d.name == 'rspec-expectations' }
  return unless cap

  expectations = Gem::Specification.find_all_by_name('rspec-expectations').map(&:version).select { |v| cap.requirement.satisfied_by?(v) }.max
  return unless expectations

  minor = Gem::Requirement.new("~> #{expectations.segments.first(2).join('.')}.0")
  Gem::Specification.find_all_by_name('rspec-core').map(&:version).select { |v| minor.satisfied_by?(v) }.max
rescue Gem::MissingSpecError
  nil
end

desc 'Run the ChefSpec unit tests'
task :spec do
  version = chefspec_rspec_version
  sh(*['rspec', version && "_#{version}_"].compact)
end

desc 'Run every lint: Cookstyle, yamllint and markdownlint'
task lint: %i(style yamllint markdownlint)

desc 'Auto-correct Cookstyle offenses'
task fmt: 'style:autocorrect'

desc 'Run every check CI runs: lint, then the unit tests (changes no files)'
task check: %i(lint spec)

task default: :check
