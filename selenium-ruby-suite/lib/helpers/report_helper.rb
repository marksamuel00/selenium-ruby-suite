require 'fileutils'

module ReportHelper
  def self.capture_screenshot(driver, name)
    timestamp = Time.now.strftime('%Y%m%d_%H%M%S')
    filename = "screenshots/#{name}_#{timestamp}.png"
    FileUtils.mkdir_p('screenshots')
    driver.save_screenshot(filename)
    puts "  Screenshot saved: #{filename}"
    filename
  end

  def self.log_test_result(test_name, status, duration)
    result = {
      test: test_name,
      status: status,
      duration: "#{duration.round(2)}s",
      timestamp: Time.now.iso8601
    }
    puts "  [#{status.upcase}] #{test_name} (#{result[:duration]})"
    result
  end
end
