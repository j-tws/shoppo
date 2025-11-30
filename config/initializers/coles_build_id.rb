require_relative "../../app/models/application_record"
require_relative "../../app/models/coles_build_id"

return if Rails.env.test?
return if ENV["SECRET_KEY_BASE_DUMMY"]

if ColesBuildId.all.blank?
  puts "Coles Build ID does not exist in database."
  puts "Proceeding to scrape and create one..."
else
  puts "Coles Build ID already exist."
  return
end

connection = Faraday.new(
  url: "https://www.coles.com.au",
  headers: {
    # some fabricated user agent :-)
    "User-Agent": "Mozilla/5.0 (Windows NT 6.1; WOW64; Trident/7.0; rv:11.0) like Gecko",
    "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"
  }
)

response = connection.get("/")
doc = Nokogiri::HTML5.parse(response.body)
content = doc.at_css("script#__NEXT_DATA__").content
build_id = JSON.parse(content)["buildId"]

ColesBuildId.create(value: build_id)
