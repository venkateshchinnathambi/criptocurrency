class StockPrice
  
    def initialize(symbol="bitcoin") 
         @url = URI("https://api.coingecko.com/api/v3/simple/price?vs_currencies=usd&ids=bitcoin&names=Bitcoin&symbols=#{symbol}")
         @http = Net::HTTP.new(@url.host, @url.port)
         @http.use_ssl = true
    end 

    def fetch_price  
            request = Net::HTTP::Get.new(@url)
            request["x-cg-demo-api-key"] = Rails.application.credentials.dig(:coingecko, :api_key)
            response = @http.request(request)
            puts response.body
            if response.is_a?(Net::HTTPSuccess)
                result =  JSON.parse response.read_body 
                result.each{|key, value|
                Price.create(symbol: key, price: value['usd'])}
            end 
    end

end