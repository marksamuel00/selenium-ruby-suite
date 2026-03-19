require 'selenium-webdriver'
require 'webdrivers'

Dir[File.join(__dir__, '..', 'lib', '**', '*.rb')].sort.each { |file| require file }

RSpec.configure do |config|
  config.before(:each) do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--start-maximized')

    @driver = Selenium::WebDriver.for(:chrome, options: options)
    @driver.manage.timeouts.implicit_wait = 10
  end

  config.after(:each) do |example|
    if example.exception
      ReportHelper.capture_screenshot(@driver, example.description.gsub(/\s+/, '_'))
    end
    @driver.quit if @driver
  end
end
