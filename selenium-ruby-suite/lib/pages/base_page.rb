class BasePage
  BASE_URL = 'https://the-internet.herokuapp.com'

  def initialize(driver)
    @driver = driver
  end

  def visit(path = '')
    @driver.navigate.to("#{BASE_URL}#{path}")
  end

  def find(locator)
    @driver.find_element(locator)
  end

  def find_all(locator)
    @driver.find_elements(locator)
  end

  def page_title
    @driver.title
  end

  def current_url
    @driver.current_url
  end
end
