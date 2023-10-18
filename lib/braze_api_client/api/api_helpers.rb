module BrazeClient
  module ApiHelpers
    private

    def with_logging(end_point_name, with_http_info: false)
      log "Calling API: RestApi.#{end_point_name} ..."
      data, status_code, headers = yield
      log "API called: RestApi##{end_point_name}\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"

      with_http_info ? [data, status_code, headers] : data
    end

    def log(message)
      @api_client.config.logger.debug(message) if @api_client.config.debugging
    end

    def build_options(end_point_name, payloads)
      body = @api_client.object_to_http_body(payloads)
      default_options("RestApi.#{end_point_name}").merge(body: body)
    end

    def default_options(operation)
      {
        operation: operation.to_sym,
        header_params: default_headers,
        auth_names: ['bearerAuth'],
        return_type: 'json'
      }
    end

    def default_headers
      {
        'Accept' => @api_client.select_header_accept(['application/json']),
        'Content-Type' => @api_client.select_header_content_type(['application/json'])
      }
    end
  end
end
