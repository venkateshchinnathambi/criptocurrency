class StockPriceJob 
    include Sidekiq::Job
    
    def perform(symbol="bitcoin")   
        begin            
        price = StockPrice.new(symbol).fetch_price
        Rails.cache.write("price:#{symbol}", price, expires_in: 2.minutes)
        rescue => e
            Rails.logger.error "Failed to fetch stock price for #{symbol}: #{e.message}"
        end    
    end
end 