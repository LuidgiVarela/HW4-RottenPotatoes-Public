require "simplecov"

SimpleCov.command_name "Cucumber"
SimpleCov.start "rails" do
  enable_coverage :branch
  add_filter "/features/"
  add_filter "/spec/"
  add_filter "/test/"
end

require "cucumber/rails"

ActionController::Base.allow_rescue = false

DatabaseCleaner.strategy = :transaction
Cucumber::Rails::Database.javascript_strategy = :truncation
