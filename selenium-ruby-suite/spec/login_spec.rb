require 'spec_helper'

RSpec.describe 'Login Page' do
  let(:login_page) { LoginPage.new(@driver) }

  before(:each) do
    login_page.open
  end

  it 'logs in with valid credentials' do
    login_page.login('tomsmith', 'SuperSecretPassword!')

    expect(login_page.flash_message).to include('You logged into a secure area!')
    expect(login_page.logged_in?).to be true
  end

  it 'displays error for invalid username' do
    login_page.login('invalid_user', 'SuperSecretPassword!')

    expect(login_page.flash_message).to include('Your username is invalid!')
  end

  it 'displays error for invalid password' do
    login_page.login('tomsmith', 'wrong_password')

    expect(login_page.flash_message).to include('Your password is invalid!')
  end
end
