# henrikdev_api_client.PremiumApi

All URIs are relative to *https://api.henrikdev.xyz*

Method | HTTP request | Description
------------- | ------------- | -------------
[**add_webhook_user**](PremiumApi.md#add_webhook_user) | **POST** /public/v1/premium/webhook/users | Add premium webhook user
[**delete_webhook_user**](PremiumApi.md#delete_webhook_user) | **DELETE** /public/v1/premium/webhook/users/{id} | Delete premium webhook user
[**get_webhook_settings**](PremiumApi.md#get_webhook_settings) | **GET** /public/v1/premium/webhook | Get premium webhook settings
[**list_webhook_deliveries**](PremiumApi.md#list_webhook_deliveries) | **GET** /public/v1/premium/webhook/deliveries | List premium webhook deliveries
[**redeliver_webhook_user**](PremiumApi.md#redeliver_webhook_user) | **POST** /public/v1/premium/webhook/users/{id}/redeliver | Redeliver the latest match for a tracked user
[**test_webhook**](PremiumApi.md#test_webhook) | **POST** /public/v1/premium/webhook/test | Send a test event to the configured webhook URL
[**update_webhook_user**](PremiumApi.md#update_webhook_user) | **PUT** /public/v1/premium/webhook/users/{id} | Update premium webhook user


# **add_webhook_user**
> PremiumWebhookUserMutationResponse add_webhook_user(premium_webhook_user_add_request)

Add premium webhook user

### Example

* Api Key Authentication (api_key_query):
* Api Key Authentication (api_key_header):

```python
import henrikdev_api_client
from henrikdev_api_client.models.premium_webhook_user_add_request import PremiumWebhookUserAddRequest
from henrikdev_api_client.models.premium_webhook_user_mutation_response import PremiumWebhookUserMutationResponse
from henrikdev_api_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.henrikdev.xyz
# See configuration.py for a list of all supported configuration parameters.
configuration = henrikdev_api_client.Configuration(
    host = "https://api.henrikdev.xyz"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: api_key_query
configuration.api_key['api_key_query'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_query'] = 'Bearer'

# Configure API key authorization: api_key_header
configuration.api_key['api_key_header'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_header'] = 'Bearer'

# Enter a context with an instance of the API client
with henrikdev_api_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = henrikdev_api_client.PremiumApi(api_client)
    premium_webhook_user_add_request = henrikdev_api_client.PremiumWebhookUserAddRequest() # PremiumWebhookUserAddRequest | 

    try:
        # Add premium webhook user
        api_response = api_instance.add_webhook_user(premium_webhook_user_add_request)
        print("The response of PremiumApi->add_webhook_user:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling PremiumApi->add_webhook_user: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **premium_webhook_user_add_request** | [**PremiumWebhookUserAddRequest**](PremiumWebhookUserAddRequest.md)|  | 

### Return type

[**PremiumWebhookUserMutationResponse**](PremiumWebhookUserMutationResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | Tracked user added successfully |  -  |
**400** | Bad Request |  -  |
**401** | Unauthorized |  -  |
**403** | Premium plan required |  -  |
**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **delete_webhook_user**
> PremiumWebhookDeleteResponse delete_webhook_user(id)

Delete premium webhook user

### Example

* Api Key Authentication (api_key_query):
* Api Key Authentication (api_key_header):

```python
import henrikdev_api_client
from henrikdev_api_client.models.premium_webhook_delete_response import PremiumWebhookDeleteResponse
from henrikdev_api_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.henrikdev.xyz
# See configuration.py for a list of all supported configuration parameters.
configuration = henrikdev_api_client.Configuration(
    host = "https://api.henrikdev.xyz"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: api_key_query
configuration.api_key['api_key_query'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_query'] = 'Bearer'

# Configure API key authorization: api_key_header
configuration.api_key['api_key_header'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_header'] = 'Bearer'

# Enter a context with an instance of the API client
with henrikdev_api_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = henrikdev_api_client.PremiumApi(api_client)
    id = 'id_example' # str | Tracked user MongoDB ObjectId: 24 hexadecimal characters

    try:
        # Delete premium webhook user
        api_response = api_instance.delete_webhook_user(id)
        print("The response of PremiumApi->delete_webhook_user:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling PremiumApi->delete_webhook_user: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| Tracked user MongoDB ObjectId: 24 hexadecimal characters | 

### Return type

[**PremiumWebhookDeleteResponse**](PremiumWebhookDeleteResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Tracked user removed successfully |  -  |
**400** | Bad Request |  -  |
**401** | Unauthorized |  -  |
**404** | Tracked user not found |  -  |
**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_webhook_settings**
> PremiumWebhookGetResponse get_webhook_settings()

Get premium webhook settings

### Example

* Api Key Authentication (api_key_query):
* Api Key Authentication (api_key_header):

```python
import henrikdev_api_client
from henrikdev_api_client.models.premium_webhook_get_response import PremiumWebhookGetResponse
from henrikdev_api_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.henrikdev.xyz
# See configuration.py for a list of all supported configuration parameters.
configuration = henrikdev_api_client.Configuration(
    host = "https://api.henrikdev.xyz"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: api_key_query
configuration.api_key['api_key_query'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_query'] = 'Bearer'

# Configure API key authorization: api_key_header
configuration.api_key['api_key_header'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_header'] = 'Bearer'

# Enter a context with an instance of the API client
with henrikdev_api_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = henrikdev_api_client.PremiumApi(api_client)

    try:
        # Get premium webhook settings
        api_response = api_instance.get_webhook_settings()
        print("The response of PremiumApi->get_webhook_settings:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling PremiumApi->get_webhook_settings: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**PremiumWebhookGetResponse**](PremiumWebhookGetResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Returns settings and plan as objects or null, plus enriched tracked users. IDs and dates retain BSON Extended JSON format. User display_name and display_tag are null when account enrichment is unavailable. |  -  |
**401** | Unauthorized |  -  |
**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_webhook_deliveries**
> object list_webhook_deliveries(limit=limit)

List premium webhook deliveries

### Example

* Api Key Authentication (api_key_query):
* Api Key Authentication (api_key_header):

```python
import henrikdev_api_client
from henrikdev_api_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.henrikdev.xyz
# See configuration.py for a list of all supported configuration parameters.
configuration = henrikdev_api_client.Configuration(
    host = "https://api.henrikdev.xyz"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: api_key_query
configuration.api_key['api_key_query'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_query'] = 'Bearer'

# Configure API key authorization: api_key_header
configuration.api_key['api_key_header'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_header'] = 'Bearer'

# Enter a context with an instance of the API client
with henrikdev_api_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = henrikdev_api_client.PremiumApi(api_client)
    limit = 56 # int | Number of deliveries to return, newest first. Default 50, maximum 200. (optional)

    try:
        # List premium webhook deliveries
        api_response = api_instance.list_webhook_deliveries(limit=limit)
        print("The response of PremiumApi->list_webhook_deliveries:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling PremiumApi->list_webhook_deliveries: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| Number of deliveries to return, newest first. Default 50, maximum 200. | [optional] 

### Return type

**object**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Recent delivery attempts with status, error, delivery_id (matches the X-HenrikDev-Delivery header and payload id) and attempt number. |  -  |
**401** | Unauthorized |  -  |
**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **redeliver_webhook_user**
> object redeliver_webhook_user(id)

Redeliver the latest match for a tracked user

Resets the tracked user's polling state so the latest match is delivered again on the next poll. Only the most recent match is sent.

### Example

* Api Key Authentication (api_key_query):
* Api Key Authentication (api_key_header):

```python
import henrikdev_api_client
from henrikdev_api_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.henrikdev.xyz
# See configuration.py for a list of all supported configuration parameters.
configuration = henrikdev_api_client.Configuration(
    host = "https://api.henrikdev.xyz"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: api_key_query
configuration.api_key['api_key_query'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_query'] = 'Bearer'

# Configure API key authorization: api_key_header
configuration.api_key['api_key_header'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_header'] = 'Bearer'

# Enter a context with an instance of the API client
with henrikdev_api_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = henrikdev_api_client.PremiumApi(api_client)
    id = 'id_example' # str | Tracked user MongoDB ObjectId: 24 hexadecimal characters

    try:
        # Redeliver the latest match for a tracked user
        api_response = api_instance.redeliver_webhook_user(id)
        print("The response of PremiumApi->redeliver_webhook_user:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling PremiumApi->redeliver_webhook_user: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| Tracked user MongoDB ObjectId: 24 hexadecimal characters | 

### Return type

**object**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Redelivery scheduled |  -  |
**400** | Bad Request |  -  |
**401** | Unauthorized |  -  |
**404** | Tracked user not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **test_webhook**
> object test_webhook()

Send a test event to the configured webhook URL

Sends a signed sample payload with event TEST synchronously and returns the endpoint's HTTP status. Does not require the webhook to be enabled and is not written to the delivery log.

### Example

* Api Key Authentication (api_key_query):
* Api Key Authentication (api_key_header):

```python
import henrikdev_api_client
from henrikdev_api_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.henrikdev.xyz
# See configuration.py for a list of all supported configuration parameters.
configuration = henrikdev_api_client.Configuration(
    host = "https://api.henrikdev.xyz"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: api_key_query
configuration.api_key['api_key_query'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_query'] = 'Bearer'

# Configure API key authorization: api_key_header
configuration.api_key['api_key_header'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_header'] = 'Bearer'

# Enter a context with an instance of the API client
with henrikdev_api_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = henrikdev_api_client.PremiumApi(api_client)

    try:
        # Send a test event to the configured webhook URL
        api_response = api_instance.test_webhook()
        print("The response of PremiumApi->test_webhook:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling PremiumApi->test_webhook: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

**object**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Result of the test request: success, HTTP status (0 if no response) and error text |  -  |
**401** | Unauthorized |  -  |
**404** | No webhook configured |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **update_webhook_user**
> PremiumWebhookUpdateResponse update_webhook_user(id, premium_webhook_user_update_request)

Update premium webhook user

### Example

* Api Key Authentication (api_key_query):
* Api Key Authentication (api_key_header):

```python
import henrikdev_api_client
from henrikdev_api_client.models.premium_webhook_update_response import PremiumWebhookUpdateResponse
from henrikdev_api_client.models.premium_webhook_user_update_request import PremiumWebhookUserUpdateRequest
from henrikdev_api_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.henrikdev.xyz
# See configuration.py for a list of all supported configuration parameters.
configuration = henrikdev_api_client.Configuration(
    host = "https://api.henrikdev.xyz"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: api_key_query
configuration.api_key['api_key_query'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_query'] = 'Bearer'

# Configure API key authorization: api_key_header
configuration.api_key['api_key_header'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['api_key_header'] = 'Bearer'

# Enter a context with an instance of the API client
with henrikdev_api_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = henrikdev_api_client.PremiumApi(api_client)
    id = 'id_example' # str | Tracked user MongoDB ObjectId: 24 hexadecimal characters
    premium_webhook_user_update_request = henrikdev_api_client.PremiumWebhookUserUpdateRequest() # PremiumWebhookUserUpdateRequest | 

    try:
        # Update premium webhook user
        api_response = api_instance.update_webhook_user(id, premium_webhook_user_update_request)
        print("The response of PremiumApi->update_webhook_user:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling PremiumApi->update_webhook_user: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| Tracked user MongoDB ObjectId: 24 hexadecimal characters | 
 **premium_webhook_user_update_request** | [**PremiumWebhookUserUpdateRequest**](PremiumWebhookUserUpdateRequest.md)|  | 

### Return type

[**PremiumWebhookUpdateResponse**](PremiumWebhookUpdateResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Tracked user updated successfully |  -  |
**400** | Bad Request |  -  |
**401** | Unauthorized |  -  |
**404** | Tracked user not found |  -  |
**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

