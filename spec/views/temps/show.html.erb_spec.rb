require 'rails_helper'

RSpec.describe "temps/show", type: :view do
  before(:each) do
    assign(:temp, Temp.create!(
      zip_code: "Zip Code"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Zip Code/)
  end
end
