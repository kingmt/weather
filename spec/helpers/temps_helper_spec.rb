require 'rails_helper'

# Specs in this file have access to a helper object that includes
# the TempsHelper. For example:
#
# describe TempsHelper do
#   describe "string concat" do
#     it "concats two strings with spaces" do
#       expect(helper.concat_strings("this","that")).to eq("this that")
#     end
#   end
# end
RSpec.describe TempsHelper, type: :helper do
  it 'expands small icon' do
    expect(helper.small_icon('icon_name')).to eq "#{AppConfig.weather_api.icon_url}icon_name#{AppConfig.weather_api.icon_small}"
  end

  it 'expands medium icon' do
    expect(helper.medium_icon('icon_name')).to eq "#{AppConfig.weather_api.icon_url}icon_name#{AppConfig.weather_api.icon_medium}"
  end

  it 'expands large icon' do
    expect(helper.large_icon('icon_name')).to eq "#{AppConfig.weather_api.icon_url}icon_name#{AppConfig.weather_api.icon_large}"
  end
end
