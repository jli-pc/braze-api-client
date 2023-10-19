module BrazeClient
  module SubscriptionGroupsApi

    def set_subscription_status(payloads, with_http_info: false)
      with_logging(__method__, with_http_info:) do
        options = build_options(__method__, payloads)
        @api_client.call_api(:POST, '/subscription/status/set', options)
      end
    end

    def set_subscription_status_with_http_info(payloads)
      set_subscription_status(payloads, with_http_info: true)
    end
  end
end
