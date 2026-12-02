# PremiumApi

All URIs are relative to *https://api.henrikdev.xyz*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**addWebhookUser**](PremiumApi.md#addWebhookUser) | **POST** /public/v1/premium/webhook/users | Add premium webhook user |
| [**deleteWebhookUser**](PremiumApi.md#deleteWebhookUser) | **DELETE** /public/v1/premium/webhook/users/{id} | Delete premium webhook user |
| [**getWebhookSettings**](PremiumApi.md#getWebhookSettings) | **GET** /public/v1/premium/webhook | Get premium webhook settings |
| [**listWebhookDeliveries**](PremiumApi.md#listWebhookDeliveries) | **GET** /public/v1/premium/webhook/deliveries | List premium webhook deliveries |
| [**redeliverWebhookUser**](PremiumApi.md#redeliverWebhookUser) | **POST** /public/v1/premium/webhook/users/{id}/redeliver | Redeliver the latest match for a tracked user |
| [**testWebhook**](PremiumApi.md#testWebhook) | **POST** /public/v1/premium/webhook/test | Send a test event to the configured webhook URL |
| [**updateWebhookUser**](PremiumApi.md#updateWebhookUser) | **PUT** /public/v1/premium/webhook/users/{id} | Update premium webhook user |


<a id="addWebhookUser"></a>
# **addWebhookUser**
> PremiumWebhookUserMutationResponse addWebhookUser(premiumWebhookUserAddRequest)

Add premium webhook user

### Example
```kotlin
// Import classes:
//import henrikdevApiClient.infrastructure.*
//import henrikdevApiClient.models.*

val apiInstance = PremiumApi()
val premiumWebhookUserAddRequest : PremiumWebhookUserAddRequest =  // PremiumWebhookUserAddRequest | 
try {
    val result : PremiumWebhookUserMutationResponse = apiInstance.addWebhookUser(premiumWebhookUserAddRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling PremiumApi#addWebhookUser")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling PremiumApi#addWebhookUser")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **premiumWebhookUserAddRequest** | [**PremiumWebhookUserAddRequest**](PremiumWebhookUserAddRequest.md)|  | |

### Return type

[**PremiumWebhookUserMutationResponse**](PremiumWebhookUserMutationResponse.md)

### Authorization


Configure api_key_query:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""
Configure api_key_header:
    ApiClient.apiKey["Authorization"] = ""
    ApiClient.apiKeyPrefix["Authorization"] = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="deleteWebhookUser"></a>
# **deleteWebhookUser**
> PremiumWebhookDeleteResponse deleteWebhookUser(id)

Delete premium webhook user

### Example
```kotlin
// Import classes:
//import henrikdevApiClient.infrastructure.*
//import henrikdevApiClient.models.*

val apiInstance = PremiumApi()
val id : kotlin.String = id_example // kotlin.String | Tracked user MongoDB ObjectId: 24 hexadecimal characters
try {
    val result : PremiumWebhookDeleteResponse = apiInstance.deleteWebhookUser(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling PremiumApi#deleteWebhookUser")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling PremiumApi#deleteWebhookUser")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| Tracked user MongoDB ObjectId: 24 hexadecimal characters | |

### Return type

[**PremiumWebhookDeleteResponse**](PremiumWebhookDeleteResponse.md)

### Authorization


Configure api_key_query:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""
Configure api_key_header:
    ApiClient.apiKey["Authorization"] = ""
    ApiClient.apiKeyPrefix["Authorization"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="getWebhookSettings"></a>
# **getWebhookSettings**
> PremiumWebhookGetResponse getWebhookSettings()

Get premium webhook settings

### Example
```kotlin
// Import classes:
//import henrikdevApiClient.infrastructure.*
//import henrikdevApiClient.models.*

val apiInstance = PremiumApi()
try {
    val result : PremiumWebhookGetResponse = apiInstance.getWebhookSettings()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling PremiumApi#getWebhookSettings")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling PremiumApi#getWebhookSettings")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**PremiumWebhookGetResponse**](PremiumWebhookGetResponse.md)

### Authorization


Configure api_key_query:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""
Configure api_key_header:
    ApiClient.apiKey["Authorization"] = ""
    ApiClient.apiKeyPrefix["Authorization"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listWebhookDeliveries"></a>
# **listWebhookDeliveries**
> kotlin.Any listWebhookDeliveries(limit)

List premium webhook deliveries

### Example
```kotlin
// Import classes:
//import henrikdevApiClient.infrastructure.*
//import henrikdevApiClient.models.*

val apiInstance = PremiumApi()
val limit : kotlin.Int = 56 // kotlin.Int | Number of deliveries to return, newest first. Default 50, maximum 200.
try {
    val result : kotlin.Any = apiInstance.listWebhookDeliveries(limit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling PremiumApi#listWebhookDeliveries")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling PremiumApi#listWebhookDeliveries")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **kotlin.Int**| Number of deliveries to return, newest first. Default 50, maximum 200. | [optional] |

### Return type

[**kotlin.Any**](kotlin.Any.md)

### Authorization


Configure api_key_query:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""
Configure api_key_header:
    ApiClient.apiKey["Authorization"] = ""
    ApiClient.apiKeyPrefix["Authorization"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="redeliverWebhookUser"></a>
# **redeliverWebhookUser**
> kotlin.Any redeliverWebhookUser(id)

Redeliver the latest match for a tracked user

Resets the tracked user&#39;s polling state so the latest match is delivered again on the next poll. Only the most recent match is sent.

### Example
```kotlin
// Import classes:
//import henrikdevApiClient.infrastructure.*
//import henrikdevApiClient.models.*

val apiInstance = PremiumApi()
val id : kotlin.String = id_example // kotlin.String | Tracked user MongoDB ObjectId: 24 hexadecimal characters
try {
    val result : kotlin.Any = apiInstance.redeliverWebhookUser(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling PremiumApi#redeliverWebhookUser")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling PremiumApi#redeliverWebhookUser")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| Tracked user MongoDB ObjectId: 24 hexadecimal characters | |

### Return type

[**kotlin.Any**](kotlin.Any.md)

### Authorization


Configure api_key_query:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""
Configure api_key_header:
    ApiClient.apiKey["Authorization"] = ""
    ApiClient.apiKeyPrefix["Authorization"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="testWebhook"></a>
# **testWebhook**
> kotlin.Any testWebhook()

Send a test event to the configured webhook URL

Sends a signed sample payload with event TEST synchronously and returns the endpoint&#39;s HTTP status. Does not require the webhook to be enabled and is not written to the delivery log.

### Example
```kotlin
// Import classes:
//import henrikdevApiClient.infrastructure.*
//import henrikdevApiClient.models.*

val apiInstance = PremiumApi()
try {
    val result : kotlin.Any = apiInstance.testWebhook()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling PremiumApi#testWebhook")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling PremiumApi#testWebhook")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**kotlin.Any**](kotlin.Any.md)

### Authorization


Configure api_key_query:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""
Configure api_key_header:
    ApiClient.apiKey["Authorization"] = ""
    ApiClient.apiKeyPrefix["Authorization"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="updateWebhookUser"></a>
# **updateWebhookUser**
> PremiumWebhookUpdateResponse updateWebhookUser(id, premiumWebhookUserUpdateRequest)

Update premium webhook user

### Example
```kotlin
// Import classes:
//import henrikdevApiClient.infrastructure.*
//import henrikdevApiClient.models.*

val apiInstance = PremiumApi()
val id : kotlin.String = id_example // kotlin.String | Tracked user MongoDB ObjectId: 24 hexadecimal characters
val premiumWebhookUserUpdateRequest : PremiumWebhookUserUpdateRequest =  // PremiumWebhookUserUpdateRequest | 
try {
    val result : PremiumWebhookUpdateResponse = apiInstance.updateWebhookUser(id, premiumWebhookUserUpdateRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling PremiumApi#updateWebhookUser")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling PremiumApi#updateWebhookUser")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| Tracked user MongoDB ObjectId: 24 hexadecimal characters | |
| **premiumWebhookUserUpdateRequest** | [**PremiumWebhookUserUpdateRequest**](PremiumWebhookUserUpdateRequest.md)|  | |

### Return type

[**PremiumWebhookUpdateResponse**](PremiumWebhookUpdateResponse.md)

### Authorization


Configure api_key_query:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""
Configure api_key_header:
    ApiClient.apiKey["Authorization"] = ""
    ApiClient.apiKeyPrefix["Authorization"] = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

