require 'rails_helper'
require 'sidekiq/testing'

Sidekiq::Testing.fake!

RSpec.describe StockPriceJob, type: :job do
  let(:symbol) { "bitcoin" }

  before do
    StockPriceJob.clear   # Clear queued jobs for this class
  end

  it "enqueues the job" do
    expect {
      StockPriceJob.perform_async(symbol)
    }.to change(StockPriceJob.jobs, :size).by(1)
  end

  it "calls StockPrice service" do
    service = instance_double("StockPrice")
    allow(StockPrice).to receive(:new).with(symbol).and_return(service)
    allow(service).to receive(:fetch_price)

    StockPriceJob.new.perform(symbol)

    expect(service).to have_received(:fetch_price)
  end
end
