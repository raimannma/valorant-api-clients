//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

import 'package:henrikdev_api_client/api.dart';
import 'package:test/test.dart';


/// tests for PremiumApi
void main() {
  // final instance = PremiumApi();

  group('tests for PremiumApi', () {
    // Add premium webhook user
    //
    //Future<PremiumWebhookUserMutationResponse> addWebhookUser(PremiumWebhookUserAddRequest premiumWebhookUserAddRequest) async
    test('test addWebhookUser', () async {
      // TODO
    });

    // Delete premium webhook user
    //
    //Future<PremiumWebhookDeleteResponse> deleteWebhookUser(String id) async
    test('test deleteWebhookUser', () async {
      // TODO
    });

    // Get premium webhook settings
    //
    //Future<PremiumWebhookGetResponse> getWebhookSettings() async
    test('test getWebhookSettings', () async {
      // TODO
    });

    // List premium webhook deliveries
    //
    //Future<Object> listWebhookDeliveries({ int limit }) async
    test('test listWebhookDeliveries', () async {
      // TODO
    });

    // Redeliver the latest match for a tracked user
    //
    // Resets the tracked user's polling state so the latest match is delivered again on the next poll. Only the most recent match is sent.
    //
    //Future<Object> redeliverWebhookUser(String id) async
    test('test redeliverWebhookUser', () async {
      // TODO
    });

    // Send a test event to the configured webhook URL
    //
    // Sends a signed sample payload with event TEST synchronously and returns the endpoint's HTTP status. Does not require the webhook to be enabled and is not written to the delivery log.
    //
    //Future<Object> testWebhook() async
    test('test testWebhook', () async {
      // TODO
    });

    // Update premium webhook user
    //
    //Future<PremiumWebhookUpdateResponse> updateWebhookUser(String id, PremiumWebhookUserUpdateRequest premiumWebhookUserUpdateRequest) async
    test('test updateWebhookUser', () async {
      // TODO
    });

  });
}
