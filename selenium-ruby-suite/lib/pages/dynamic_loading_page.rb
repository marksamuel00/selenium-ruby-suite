class DynamicLoadingPage < BasePage
  START_BUTTON      = { css: '#start button' }
  LOADING_INDICATOR = { id: 'loading' }
  FINISH_TEXT       = { id: 'finish' }

  def open(example_number = 1)
    visit("/dynamic_loading/#{example_number}")
    self
  end

  def click_start
    find(START_BUTTON).click
    self
  end

  def loading_visible?
    find(LOADING_INDICATOR).displayed?
  rescue Selenium::WebDriver::Error::NoSuchElementError
    false
  end

  def finish_text
    WaitHelper.wait_for_element(@driver, FINISH_TEXT)
    find(FINISH_TEXT).text
  end
end
