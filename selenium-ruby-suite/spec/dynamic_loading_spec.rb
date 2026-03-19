require 'spec_helper'

RSpec.describe 'Dynamic Loading' do
  let(:dynamic_page) { DynamicLoadingPage.new(@driver) }

  it 'loads hidden element after clicking start' do
    dynamic_page.open(1)
    dynamic_page.click_start

    expect(dynamic_page.finish_text).to eq('Hello World!')
  end

  it 'renders element after clicking start' do
    dynamic_page.open(2)
    dynamic_page.click_start

    expect(dynamic_page.finish_text).to eq('Hello World!')
  end
end
