require "rails_helper"

RSpec.describe Components::Ui::Icon do
  it "renders SVG file" do
    html = described_class.new(:dashboard).call

    expect(html).to include("<svg")
    expect(html).to include("class=\"size-full\"")
  end

  it "raises when the icon file does not exist" do
    expect { described_class.new(:thisdoesntexistatall).call }.to raise_error(Errno::ENOENT)
  end
end
