class PricesController < ApplicationController

    def show 
        symbol = price_params[:symbol].downcase
        Rails.cache.fetch("price:#{symbol}", expires_in: 2.minute) do
            @price = Price.where(symbol: symbol).last
        end
         if @price
            render json: { symbol: symbol, price: @price }
        else
         render json: { error: "Price not available" }, status: :not_found
        end
    end 

   
    private 
    def price_params
        #byebug
        params.permit(:symbol, :price)
    end
end
