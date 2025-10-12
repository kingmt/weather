require 'rails_helper'

RSpec.describe "temps/index", type: :view do
  before(:each) do
    assign(:temps, [
      Temp.create!(
        zip_code: "Zip Code"
      ),
      Temp.create!(
        zip_code: "Zip Code"
      )
    ])
  end

  it "renders a list of temps" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Zip Code".to_s), count: 2
  end
end
