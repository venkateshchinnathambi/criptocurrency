require 'rails_helper'
require 'webmock/rspec'
RSpec.describe StockPrice do
  let(:symbol) { "bitcoin" }

  it "saves price on successful fetch" do
    stub_request(:get, /coingecko/).to_return(
      body: { bitcoin: { usd: 50000 } }.to_json,
      status: 200
    )

    expect { StockPrice.new(symbol).fetch_price }
      .to change { Price.count }.by(1)

    expect(Price.last.price).to eq("50000")
  end

  it "does not raise and keeps last price on API failure" do
    # Create last known price
    last_price = Price.create!(symbol: symbol, price: 48000)

    stub_request(:get, /coingecko/).to_return(status: 500)

    expect { StockPrice.new(symbol).fetch_price }.not_to raise_error
    expect(Price.last.price).to eq(last_price.price)
  end
end
