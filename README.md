# Selenium Ruby Test Suite

This repository contains an automated web testing framework utilizing **Ruby**, **Selenium WebDriver**, and **RSpec**.

## 🚀 Setup
1. **Install Ruby:** Ensure you have Ruby installed (`ruby -v`).
2. **Install Bundler:** `gem install bundler`
3. **Clone the Repo:** `git clone https://github.com`
4. **Install Dependencies:** `bundle install`
5. **WebDrivers:** Ensure `chromedriver` or `geckodriver` is in your PATH.

## 🏃 Running Tests
* **Run all tests:** `bundle exec rspec`
* **Run a specific spec:** `bundle exec rspec spec/your_test_spec.rb`

## 📊 Test Reporting
By default, RSpec outputs to the console. To generate an HTML report:
`bundle exec rspec --format html --out reports/test_report.html`
