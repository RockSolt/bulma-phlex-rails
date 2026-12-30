# frozen_string_literal: true

SimpleCov.configure do
  skip "/test/"
  skip "/version.rb"
  skip "/engine.rb"
  skip "/lib/bulma-phlex-rails.rb"
  skip "/lib/bulma_phlex/rails.rb"

  enable_coverage :branch

  cover "#{__dir__}/lib/**/*.rb"
end
