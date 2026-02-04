# frozen_string_literal: true

require 'bundler/setup'
Bundler.require(:default)

require 'capybara'
require 'capybara/cucumber'
require 'selenium-webdriver'
require 'site_prism'

# Cargar todos los Page Objects
Dir[File.join(File.dirname(__FILE__), '../pages/**/*.rb')].sort.each { |file| require file }

# Configuracion de Capybara
Capybara.configure do |config|
  config.default_driver = :selenium_chrome
  config.default_max_wait_time = 10
  config.app_host = ENV.fetch('BASE_URL', 'https://demo.applitools.com')
  config.ignore_hidden_elements = true
  config.automatic_reload = true
end

# Configuracion de Selenium Chrome
Capybara.register_driver :selenium_chrome do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument('--headless') if ENV['HEADLESS'] == 'true'
  options.add_argument('--no-sandbox')
  options.add_argument('--disable-dev-shm-usage')
  options.add_argument('--disable-gpu')
  options.add_argument('--window-size=1920,1080')

  Capybara::Selenium::Driver.new(
    app,
    browser: :chrome,
    options: options
  )
end

World(Capybara::DSL)