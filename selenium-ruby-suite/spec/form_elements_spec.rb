require 'spec_helper'

RSpec.describe 'Form Elements' do
  it 'selects an option from dropdown' do
    page = BasePage.new(@driver)
    page.visit('/dropdown')

    dropdown = page.find(id: 'dropdown')
    select = Selenium::WebDriver::Support::Select.new(dropdown)
    select.select_by(:value, '1')

    expect(select.first_selected_option.text).to eq('Option 1')
  end

  it 'toggles checkboxes' do
    page = BasePage.new(@driver)
    page.visit('/checkboxes')

    checkboxes = page.find_all(css: 'input[type="checkbox"]')
    checkboxes[0].click

    expect(checkboxes[0].selected?).to be true
    expect(checkboxes[1].selected?).to be true
  end

  it 'types into input fields' do
    page = BasePage.new(@driver)
    page.visit('/inputs')

    input = page.find(css: 'input[type="number"]')
    input.send_keys('12345')

    expect(input.attribute('value')).to eq('12345')
  end
end
