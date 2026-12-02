# \PremiumApi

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



## add_webhook_user

> models::PremiumWebhookUserMutationResponse add_webhook_user(premium_webhook_user_add_request)
Add premium webhook user

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**premium_webhook_user_add_request** | [**PremiumWebhookUserAddRequest**](PremiumWebhookUserAddRequest.md) |  | [required] |

### Return type

[**models::PremiumWebhookUserMutationResponse**](PremiumWebhookUserMutationResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## delete_webhook_user

> models::PremiumWebhookDeleteResponse delete_webhook_user(id)
Delete premium webhook user

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | Tracked user MongoDB ObjectId: 24 hexadecimal characters | [required] |

### Return type

[**models::PremiumWebhookDeleteResponse**](PremiumWebhookDeleteResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_webhook_settings

> models::PremiumWebhookGetResponse get_webhook_settings()
Get premium webhook settings

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::PremiumWebhookGetResponse**](PremiumWebhookGetResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_webhook_deliveries

> serde_json::Value list_webhook_deliveries(limit)
List premium webhook deliveries

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**limit** | Option<**u32**> | Number of deliveries to return, newest first. Default 50, maximum 200. |  |

### Return type

[**serde_json::Value**](serde_json::Value.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## redeliver_webhook_user

> serde_json::Value redeliver_webhook_user(id)
Redeliver the latest match for a tracked user

Resets the tracked user's polling state so the latest match is delivered again on the next poll. Only the most recent match is sent.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | Tracked user MongoDB ObjectId: 24 hexadecimal characters | [required] |

### Return type

[**serde_json::Value**](serde_json::Value.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## test_webhook

> serde_json::Value test_webhook()
Send a test event to the configured webhook URL

Sends a signed sample payload with event TEST synchronously and returns the endpoint's HTTP status. Does not require the webhook to be enabled and is not written to the delivery log.

### Parameters

This endpoint does not need any parameter.

### Return type

[**serde_json::Value**](serde_json::Value.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## update_webhook_user

> models::PremiumWebhookUpdateResponse update_webhook_user(id, premium_webhook_user_update_request)
Update premium webhook user

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | Tracked user MongoDB ObjectId: 24 hexadecimal characters | [required] |
**premium_webhook_user_update_request** | [**PremiumWebhookUserUpdateRequest**](PremiumWebhookUserUpdateRequest.md) |  | [required] |

### Return type

[**models::PremiumWebhookUpdateResponse**](PremiumWebhookUpdateResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

