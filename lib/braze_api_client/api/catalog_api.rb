module BrazeClient
  module CatalogApi
    def list_catalogs
      data, _status_code, _headers = list_catalogs_with_http_info
      data[:catalogs]
    end

    def list_catalogs_with_http_info(opts = {})
      log 'Calling API: RestApi.list_catalogs ...'

      options = default_options('RestApi.list_catalogs')
      data, status_code, headers = @api_client.call_api(:GET, '/catalogs', options)

      log "API called: RestApi#list_catalogs\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"

      return data, status_code, headers
    end

    def list_catalog_items(catalog_name)
      data, _status_code, _headers = list_catalog_items_with_http_info(catalog_name)
      data[:items]
    end

    def list_catalog_items_with_http_info(catalog_name, opts = {})
      log 'Calling API: RestApi.list_catalog_items ...'

      options = default_options('RestApi.list_catalog_items')
      data, status_code, headers = @api_client.call_api(:GET, "/catalogs/#{catalog_name}/items", options)

      log "API called: RestApi#list_catalog_items\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"

      return data, status_code, headers
    end

    def list_catalog_item(catalog_name, item_id)
      data, _status_code, _headers = list_catalog_item_with_http_info(catalog_name, item_id)
      data[:items]
    end

    def list_catalog_item_with_http_info(catalog_name, item_id)
      log 'Calling API: RestApi.list_catalog_item ...'

      options = default_options('RestApi.list_catalog_item')
      data, status_code, headers = @api_client.call_api(:GET, "/catalogs/#{catalog_name}/items/#{item_id}", options)

      log "API called: RestApi#list_catalog_item\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      
      return data, status_code, headers      
    end

    def delete_catalog_item(catalog_name, item_id)
      data, _status_code, _headers = delete_catalog_item_with_http_info(catalog_name, item_id)
      data
    end

    def delete_catalog_item_with_http_info(catalog_name, item_id)
      log 'Calling API: RestApi.delete_catalog_item ...'

      options = default_options('RestApi.delete_catalog_item')
      data, status_code, headers = @api_client.call_api(:DELETE, "/catalogs/#{catalog_name}/items/#{item_id}", options)
      
      log "API called: RestApi#delete_catalog_item\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      
      return data, status_code, headers
    end

    def update_catalog_item(catalog_name, item_id, item)
      data, _status_code, _headers = update_catalog_item_with_http_info(catalog_name, item_id, item)
      data
    end

    def update_catalog_item_with_http_info(catalog_name, item_id, item)
      log 'Calling API: RestApi.update_catalog_item ...'

      body = @api_client.object_to_http_body({ items: [item] })
      options = default_options('RestApi.update_catalog_item').merge(body: body)
      data, status_code, headers = @api_client.call_api(:PUT, "/catalogs/#{catalog_name}/items/#{item_id}", options)
      
      log "API called: RestApi#update_catalog_item\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      
      return data, status_code, headers
    end

    def log(message)
      @api_client.config.logger.debug(message) if @api_client.config.debugging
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
