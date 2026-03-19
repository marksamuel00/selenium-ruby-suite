# Selenium Ruby Healthcare Suite

![Selenium](https://img.shields.io/badge/Selenium-4.10-43B02A?logo=selenium&logoColor=white)
![Ruby](https://img.shields.io/badge/Ruby-3.x-CC342D?logo=ruby&logoColor=white)
![RSpec](https://img.shields.io/badge/RSpec-3.12-red)

A Selenium WebDriver + Ruby automation framework demonstrating the **Page Object Model**, reusable helper libraries, and structured RSpec test suites. Built against [The Internet](https://the-internet.herokuapp.com) — a public test application.

## What This Demonstrates

- **Page Object Model (POM):** Clean separation between test logic and page interactions
- **Reusable Helper Library:** Shared wait utilities and reporting helpers used across all specs
- **Framework Architecture:** Modular design with coding standards suitable for team adoption
- **Auto-screenshot on Failure:** Automatic screenshot capture when tests fail for faster debugging

## Project Structure

```
selenium-ruby-healthcare-suite/
├── Gemfile                          # Dependencies
├── .rspec                           # RSpec configuration
├── spec/
│   ├── spec_helper.rb               # Global test setup & teardown
│   ├── login_spec.rb                # Authentication tests
│   ├── dynamic_loading_spec.rb      # Async/wait pattern tests
│   └── form_elements_spec.rb        # Form interaction tests
├── lib/
│   ├── pages/
│   │   ├── base_page.rb             # Base page with shared methods
│   │   ├── login_page.rb            # Login page object
│   │   └── dynamic_loading_page.rb  # Dynamic loading page object
│   └── helpers/
│       ├── wait_helper.rb           # Explicit wait utilities
│       └── report_helper.rb         # Screenshot & logging helpers
└── screenshots/                     # Auto-captured failure screenshots
```

## Setup

```bash
# Install dependencies
bundle install

# Run all tests
bundle exec rspec

# Run a specific spec
bundle exec rspec spec/login_spec.rb

# Run with verbose output
bundle exec rspec --format documentation
```

## Test Coverage

| Spec File             | Scenarios                                        |
|-----------------------|--------------------------------------------------|
| `login_spec.rb`       | Valid login, invalid username, invalid password   |
| `dynamic_loading_spec.rb` | Hidden element reveal, element render after load |
| `form_elements_spec.rb`   | Dropdown selection, checkbox toggle, text input  |

## Professional Context

This framework reflects patterns used in enterprise healthcare and marketing automation environments — specifically the use of reusable test repositories, shared automation function libraries, and framework architecture designed for team-wide adoption and maintainability.
