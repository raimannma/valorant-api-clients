# \PremiumAPI

All URIs are relative to *https://api.henrikdev.xyz*

Method | HTTP request | Description
------------- | ------------- | -------------
[**AddWebhookUser**](PremiumAPI.md#AddWebhookUser) | **Post** /public/v1/premium/webhook/users | Add premium webhook user
[**DeleteWebhookUser**](PremiumAPI.md#DeleteWebhookUser) | **Delete** /public/v1/premium/webhook/users/{id} | Delete premium webhook user
[**GetWebhookSettings**](PremiumAPI.md#GetWebhookSettings) | **Get** /public/v1/premium/webhook | Get premium webhook settings
[**ListWebhookDeliveries**](PremiumAPI.md#ListWebhookDeliveries) | **Get** /public/v1/premium/webhook/deliveries | List premium webhook deliveries
[**RedeliverWebhookUser**](PremiumAPI.md#RedeliverWebhookUser) | **Post** /public/v1/premium/webhook/users/{id}/redeliver | Redeliver the latest match for a tracked user
[**TestWebhook**](PremiumAPI.md#TestWebhook) | **Post** /public/v1/premium/webhook/test | Send a test event to the configured webhook URL
[**UpdateWebhookUser**](PremiumAPI.md#UpdateWebhookUser) | **Put** /public/v1/premium/webhook/users/{id} | Update premium webhook user



## AddWebhookUser

> PremiumWebhookUserMutationResponse AddWebhookUser(ctx).PremiumWebhookUserAddRequest(premiumWebhookUserAddRequest).Execute()

Add premium webhook user

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/raimannma/valorant-api-clients"
)

func main() {
	premiumWebhookUserAddRequest := *openapiclient.NewPremiumWebhookUserAddRequest() // PremiumWebhookUserAddRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.PremiumAPI.AddWebhookUser(context.Background()).PremiumWebhookUserAddRequest(premiumWebhookUserAddRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `PremiumAPI.AddWebhookUser``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `AddWebhookUser`: PremiumWebhookUserMutationResponse
	fmt.Fprintf(os.Stdout, "Response from `PremiumAPI.AddWebhookUser`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiAddWebhookUserRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **premiumWebhookUserAddRequest** | [**PremiumWebhookUserAddRequest**](PremiumWebhookUserAddRequest.md) |  | 

### Return type

[**PremiumWebhookUserMutationResponse**](PremiumWebhookUserMutationResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## DeleteWebhookUser

> PremiumWebhookDeleteResponse DeleteWebhookUser(ctx, id).Execute()

Delete premium webhook user

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/raimannma/valorant-api-clients"
)

func main() {
	id := "id_example" // string | Tracked user MongoDB ObjectId: 24 hexadecimal characters

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.PremiumAPI.DeleteWebhookUser(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `PremiumAPI.DeleteWebhookUser``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `DeleteWebhookUser`: PremiumWebhookDeleteResponse
	fmt.Fprintf(os.Stdout, "Response from `PremiumAPI.DeleteWebhookUser`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | Tracked user MongoDB ObjectId: 24 hexadecimal characters | 

### Other Parameters

Other parameters are passed through a pointer to a apiDeleteWebhookUserRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**PremiumWebhookDeleteResponse**](PremiumWebhookDeleteResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetWebhookSettings

> PremiumWebhookGetResponse GetWebhookSettings(ctx).Execute()

Get premium webhook settings

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/raimannma/valorant-api-clients"
)

func main() {

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.PremiumAPI.GetWebhookSettings(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `PremiumAPI.GetWebhookSettings``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `GetWebhookSettings`: PremiumWebhookGetResponse
	fmt.Fprintf(os.Stdout, "Response from `PremiumAPI.GetWebhookSettings`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiGetWebhookSettingsRequest struct via the builder pattern


### Return type

[**PremiumWebhookGetResponse**](PremiumWebhookGetResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ListWebhookDeliveries

> map[string]interface{} ListWebhookDeliveries(ctx).Limit(limit).Execute()

List premium webhook deliveries

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/raimannma/valorant-api-clients"
)

func main() {
	limit := int32(56) // int32 | Number of deliveries to return, newest first. Default 50, maximum 200. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.PremiumAPI.ListWebhookDeliveries(context.Background()).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `PremiumAPI.ListWebhookDeliveries``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ListWebhookDeliveries`: map[string]interface{}
	fmt.Fprintf(os.Stdout, "Response from `PremiumAPI.ListWebhookDeliveries`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiListWebhookDeliveriesRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int32** | Number of deliveries to return, newest first. Default 50, maximum 200. | 

### Return type

**map[string]interface{}**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RedeliverWebhookUser

> map[string]interface{} RedeliverWebhookUser(ctx, id).Execute()

Redeliver the latest match for a tracked user



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/raimannma/valorant-api-clients"
)

func main() {
	id := "id_example" // string | Tracked user MongoDB ObjectId: 24 hexadecimal characters

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.PremiumAPI.RedeliverWebhookUser(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `PremiumAPI.RedeliverWebhookUser``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RedeliverWebhookUser`: map[string]interface{}
	fmt.Fprintf(os.Stdout, "Response from `PremiumAPI.RedeliverWebhookUser`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | Tracked user MongoDB ObjectId: 24 hexadecimal characters | 

### Other Parameters

Other parameters are passed through a pointer to a apiRedeliverWebhookUserRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

**map[string]interface{}**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## TestWebhook

> map[string]interface{} TestWebhook(ctx).Execute()

Send a test event to the configured webhook URL



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/raimannma/valorant-api-clients"
)

func main() {

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.PremiumAPI.TestWebhook(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `PremiumAPI.TestWebhook``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `TestWebhook`: map[string]interface{}
	fmt.Fprintf(os.Stdout, "Response from `PremiumAPI.TestWebhook`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiTestWebhookRequest struct via the builder pattern


### Return type

**map[string]interface{}**

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## UpdateWebhookUser

> PremiumWebhookUpdateResponse UpdateWebhookUser(ctx, id).PremiumWebhookUserUpdateRequest(premiumWebhookUserUpdateRequest).Execute()

Update premium webhook user

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/raimannma/valorant-api-clients"
)

func main() {
	id := "id_example" // string | Tracked user MongoDB ObjectId: 24 hexadecimal characters
	premiumWebhookUserUpdateRequest := *openapiclient.NewPremiumWebhookUserUpdateRequest() // PremiumWebhookUserUpdateRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.PremiumAPI.UpdateWebhookUser(context.Background(), id).PremiumWebhookUserUpdateRequest(premiumWebhookUserUpdateRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `PremiumAPI.UpdateWebhookUser``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `UpdateWebhookUser`: PremiumWebhookUpdateResponse
	fmt.Fprintf(os.Stdout, "Response from `PremiumAPI.UpdateWebhookUser`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | Tracked user MongoDB ObjectId: 24 hexadecimal characters | 

### Other Parameters

Other parameters are passed through a pointer to a apiUpdateWebhookUserRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **premiumWebhookUserUpdateRequest** | [**PremiumWebhookUserUpdateRequest**](PremiumWebhookUserUpdateRequest.md) |  | 

### Return type

[**PremiumWebhookUpdateResponse**](PremiumWebhookUpdateResponse.md)

### Authorization

[api_key_query](../README.md#api_key_query), [api_key_header](../README.md#api_key_header)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

