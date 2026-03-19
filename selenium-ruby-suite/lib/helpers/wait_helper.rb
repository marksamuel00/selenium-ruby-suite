module WaitHelper
  def self.wait_for_element(driver, locator, timeout: 15)
    wait = Selenium::WebDriver::Wait.new(timeout: timeout)
    wait.until { driver.find_element(locator).displayed? }
    driver.find_element(locator)
  end

  def self.wait_for_text(driver, locator, expected_text, timeout: 15)
    wait = Selenium::WebDriver::Wait.new(timeout: timeout)
    wait.until { driver.find_element(locator).text.include?(expected_text) }
  end

  def self.wait_for_url_contains(driver, text, timeout: 10)
    wait = Selenium::WebDriver::Wait.new(timeout: timeout)
    wait.until { driver.current_url.include?(text) }
  end
end
