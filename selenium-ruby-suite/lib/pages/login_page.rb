class LoginPage < BasePage
  USERNAME_INPUT  = { id: 'username' }
  PASSWORD_INPUT  = { id: 'password' }
  LOGIN_BUTTON    = { css: 'button[type="submit"]' }
  FLASH_MESSAGE   = { id: 'flash' }
  LOGOUT_BUTTON   = { css: 'a[href="/logout"]' }

  def open
    visit('/login')
    self
  end

  def login(username, password)
    find(USERNAME_INPUT).send_keys(username)
    find(PASSWORD_INPUT).send_keys(password)
    find(LOGIN_BUTTON).click
    self
  end

  def flash_message
    find(FLASH_MESSAGE).text.strip
  end

  def logged_in?
    find(LOGOUT_BUTTON).displayed?
  rescue Selenium::WebDriver::Error::NoSuchElementError
    false
  end
end
