require "net/http"

module Typicode
  class SyncService
    

    def initialize(userId)
      @userId = userId
      @url = URI("https://jsonplaceholder.typicode.com/users/#{userId}")
    end

    def call
      response = Net::HTTP.get(@url)
      data = JSON.parse(response)

      Rails.logger.info("Syncing user #{@userId} with data: #{data}")

      # @task.update!(
      #   external_user_name: data["name"],
      #   external_company: data.dig("company", "name"),
      #   external_city: data.dig("address", "city")
      # )

      @task
    end
  end
end
