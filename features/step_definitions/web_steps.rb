require "uri"
require "cgi"
require File.expand_path(File.join(File.dirname(__FILE__), "..", "support", "paths"))

Given(/^(?:|I )am on (.+)$/) do |page_name|
  visit path_to(page_name)
end

When(/^(?:|I )go to (.+)$/) do |page_name|
  visit path_to(page_name)
end

When(/^(?:|I )press "([^"]*)"$/) do |button|
  click_button(button)
end

When(/^(?:|I )fill in "([^"]*)" with "([^"]*)"$/) do |field, value|
  fill_in(field, with: value)
end

When(/^(?:|I )follow "([^"]*)"$/) do |link|
  link_id = {
    "Movie Title" => "title_header",
    "Release Date" => "release_date_header"
  }.fetch(link, link)

  click_link(link_id)
end

When(/^(?:|I )check "([^"]*)"$/) do |field|
  check(field)
end

When(/^(?:|I )uncheck "([^"]*)"$/) do |field|
  uncheck(field)
end

Then(/^(?:|I )should see "([^"]*)"$/) do |text|
  assert page.has_content?(text)
end

Then(/^(?:|I )should not see "([^"]*)"$/) do |text|
  assert page.has_no_content?(text)
end
