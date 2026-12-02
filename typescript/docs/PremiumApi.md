# PremiumApi

All URIs are relative to *https://api.henrikdev.xyz*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**addWebhookUser**](#addwebhookuser) | **POST** /public/v1/premium/webhook/users | Add premium webhook user|
|[**deleteWebhookUser**](#deletewebhookuser) | **DELETE** /public/v1/premium/webhook/users/{id} | Delete premium webhook user|
|[**getWebhookSettings**](#getwebhooksettings) | **GET** /public/v1/premium/webhook | Get premium webhook settings|
|[**listWebhookDeliveries**](#listwebhookdeliveries) | **GET** /public/v1/premium/webhook/deliveries | List premium webhook deliveries|
|[**redeliverWebhookUser**](#redeliverwebhookuser) | **POST** /public/v1/premium/webhook/users/{id}/redeliver | Redeliver the latest match for a tracked user|
|[**testWebhook**](#testwebhook) | **POST** /public/v1/premium/webhook/test | Send a test event to the configured webhook URL|
|[**updateWebhookUser**](#updatewebhookuser) | **PUT** /public/v1/premium/webhook/users/{id} | Update premium webhook user|

# **addWebhookUser**
> PremiumWebhookUserMutationResponse addWebhookUser(premiumWebhookUserAddRequest)


### Example

```typescript
import {
    PremiumApi,
    Configuration,
    PremiumWebhookUserAddRequest
} from 'henrikdev_api_client';

const configuration = new Configuration();
const apiInstance = new PremiumApi(configuration);

let premiumWebhookUserAddRequest: PremiumWebhookUserAddRequest; //

const { status, data } = await apiInstance.addWebhookUser(
    premiumWebhookUserAddRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **premiumWebhookUserAddRequest** | **PremiumWebhookUserAddRequest**|  | |


### Return type

**PremiumWebhookUserMutationResponse**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**201** | Tracked user added successfully |  -  |
|**400** | Bad Request |  -  |
|**401** | Unauthorized |  -  |
|**403** | Premium plan required |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWebhookUser**
> PremiumWebhookDeleteResponse deleteWebhookUser()


### Example

```typescript
import {
    PremiumApi,
    Configuration
} from 'henrikdev_api_client';

const configuration = new Configuration();
const apiInstance = new PremiumApi(configuration);

let id: string; //Tracked user MongoDB ObjectId: 24 hexadecimal characters (default to undefined)

const { status, data } = await apiInstance.deleteWebhookUser(
    id
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | Tracked user MongoDB ObjectId: 24 hexadecimal characters | defaults to undefined|


### Return type

**PremiumWebhookDeleteResponse**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Tracked user removed successfully |  -  |
|**400** | Bad Request |  -  |
|**401** | Unauthorized |  -  |
|**404** | Tracked user not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebhookSettings**
> PremiumWebhookGetResponse getWebhookSettings()


### Example

```typescript
import {
    PremiumApi,
    Configuration
} from 'henrikdev_api_client';

const configuration = new Configuration();
const apiInstance = new PremiumApi(configuration);

const { status, data } = await apiInstance.getWebhookSettings();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**PremiumWebhookGetResponse**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Returns settings and plan as objects or null, plus enriched tracked users. IDs and dates retain BSON Extended JSON format. User display_name and display_tag are null when account enrichment is unavailable. |  -  |
|**401** | Unauthorized |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWebhookDeliveries**
> object listWebhookDeliveries()


### Example

```typescript
import {
    PremiumApi,
    Configuration
} from 'henrikdev_api_client';

const configuration = new Configuration();
const apiInstance = new PremiumApi(configuration);

let limit: number; //Number of deliveries to return, newest first. Default 50, maximum 200. (optional) (default to undefined)

const { status, data } = await apiInstance.listWebhookDeliveries(
    limit
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **limit** | [**number**] | Number of deliveries to return, newest first. Default 50, maximum 200. | (optional) defaults to undefined|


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
|**200** | Recent delivery attempts with status, error, delivery_id (matches the X-HenrikDev-Delivery header and payload id) and attempt number. |  -  |
|**401** | Unauthorized |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **redeliverWebhookUser**
> object redeliverWebhookUser()

Resets the tracked user\'s polling state so the latest match is delivered again on the next poll. Only the most recent match is sent.

### Example

```typescript
import {
    PremiumApi,
    Configuration
} from 'henrikdev_api_client';

const configuration = new Configuration();
const apiInstance = new PremiumApi(configuration);

let id: string; //Tracked user MongoDB ObjectId: 24 hexadecimal characters (default to undefined)

const { status, data } = await apiInstance.redeliverWebhookUser(
    id
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | Tracked user MongoDB ObjectId: 24 hexadecimal characters | defaults to undefined|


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
|**200** | Redelivery scheduled |  -  |
|**400** | Bad Request |  -  |
|**401** | Unauthorized |  -  |
|**404** | Tracked user not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **testWebhook**
> object testWebhook()

Sends a signed sample payload with event TEST synchronously and returns the endpoint\'s HTTP status. Does not require the webhook to be enabled and is not written to the delivery log.

### Example

```typescript
import {
    PremiumApi,
    Configuration
} from 'henrikdev_api_client';

const configuration = new Configuration();
const apiInstance = new PremiumApi(configuration);

const { status, data } = await apiInstance.testWebhook();
```

### Parameters
This endpoint does not have any parameters.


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
|**200** | Result of the test request: success, HTTP status (0 if no response) and error text |  -  |
|**401** | Unauthorized |  -  |
|**404** | No webhook configured |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWebhookUser**
> PremiumWebhookUpdateResponse updateWebhookUser(premiumWebhookUserUpdateRequest)


### Example

```typescript
import {
    PremiumApi,
    Configuration,
    PremiumWebhookUserUpdateRequest
} from 'henrikdev_api_client';

const configuration = new Configuration();
const apiInstance = new PremiumApi(configuration);

let id: string; //Tracked user MongoDB ObjectId: 24 hexadecimal characters (default to undefined)
let premiumWebhookUserUpdateRequest: PremiumWebhookUserUpdateRequest; //

const { status, data } = await apiInstance.updateWebhookUser(
    id,
    premiumWebhookUserUpdateRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **premiumWebhookUserUpdateRequest** | **PremiumWebhookUserUpdateRequest**|  | |
| **id** | [**string**] | Tracked user MongoDB ObjectId: 24 hexadecimal characters | defaults to undefined|


### Return type

**PremiumWebhookUpdateResponse**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Tracked user updated successfully |  -  |
|**400** | Bad Request |  -  |
|**401** | Unauthorized |  -  |
|**404** | Tracked user not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

